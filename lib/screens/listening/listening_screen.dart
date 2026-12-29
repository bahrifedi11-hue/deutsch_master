import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/listening.dart';
import '../../services/screen_guard.dart';
import '../../services/speaker.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/answer_option.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/speak_button.dart';
import '../../widgets/step_layout.dart';
import '../../widgets/task_finished.dart';
import '../../widgets/translation_gate.dart';
import '../conversation/dialogue_view.dart';
import '../exams/exam_widgets.dart';
import '../subscription/plus_gate.dart';

enum _Step { questions, transcript, finished }

/// تمرين استماع: الأسئلة والتسجيل ← التصحيح بالتفسير ← النص المكتوب
/// (جملة بجملة) ← النهاية كي ينجح، ولا يعاود.
class ListeningScreen extends StatefulWidget {
  const ListeningScreen({super.key, required this.unitId});

  final String unitId;

  static Route<void> _route(ListeningUnit unit) => MaterialPageRoute<void>(
    builder: (_) => SecureScreen(child: ListeningScreen(unitId: unit.id)),
  );

  static Future<void> open(BuildContext context, ListeningUnit unit) async {
    if (!ensurePlus(context, unit.levelCode)) return;
    if (!ensureTranslated(context, unit.id)) return;
    await Navigator.of(context).push(_route(unit));
  }

  /// التمرين الجاي في بلاصة هذا: «رجوع» يرجّع للقائمة ديما.
  static void replaceWith(BuildContext context, ListeningUnit unit) {
    if (!ensurePlus(context, unit.levelCode)) return;
    if (!ensureTranslated(context, unit.id)) return;
    Navigator.of(context).pushReplacement(_route(unit));
  }

  @override
  State<ListeningScreen> createState() => _ListeningScreenState();
}

class _ListeningScreenState extends State<ListeningScreen> {
  _Step _step = _Step.questions;
  late final Speaker _speaker = SpeakButton.createSpeaker();

  /// الهاتف ما فيهوش صوت ألماني: نقولو للطالب كيفاش يثبّتو.
  bool _noVoice = false;
  bool _playing = false;
  int _played = 0;

  /// تشغيل جديد (ولا خروج من الخطوة) يلغي اللي قبلو.
  int _run = 0;
  final Map<int, int> _answers = {};
  bool _checked = false;
  int _earnedXp = 0;

  @override
  void initState() {
    super.initState();
    _speaker.isGermanAvailable().then((available) {
      if (mounted && !available) setState(() => _noVoice = true);
    }).ignore();
  }

  @override
  void dispose() {
    _run++;
    _speaker.stop();
    super.dispose();
  }

  Future<void> _play(ListeningUnit unit) async {
    final run = ++_run;
    setState(() {
      _playing = true;
      _played++;
    });
    try {
      await _speaker.speakLines([
        for (final l in unit.lines) l.german,
      ], voices: unit.voices);
    } on Object {
      if (mounted && run == _run) {
        // ما سمع شي: المرّة ما تتحسبش.
        _played--;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.speakFailed)));
      }
    } finally {
      if (mounted && run == _run) setState(() => _playing = false);
    }
  }

  void _stop() {
    _run++;
    _speaker.stop();
    _playing = false;
  }

  void _check(ListeningUnit unit) {
    ProgressScope.of(context)
        .recordListening(unit, unit.percent(_answers))
        .ignore();
    setState(() {
      _stop();
      _checked = true;
    });
  }

  void _retry() => setState(() {
    _step = _Step.questions;
    _answers.clear();
    _checked = false;
    _played = 0;
  });

  Future<void> _finish(ListeningUnit unit) async {
    final progress = ProgressScope.of(context);
    final before = progress.xpToday;
    // الـ XP يتزاد في الحين، والانتظار للحفظ برك.
    final saved = progress.completeListening(unit);
    setState(() {
      _step = _Step.finished;
      _earnedXp = progress.xpToday - before;
    });
    await saved;
  }

  @override
  Widget build(BuildContext context) {
    final unit = ProgressScope.of(context).listeningUnits
        .firstWhere((u) => u.id == widget.unitId);
    return Scaffold(
      appBar: AppBar(
        // عنوان طويل يصغر، ما يتقصّش بـ«…».
        title: FittedBox(fit: BoxFit.scaleDown, child: Text(unit.title)),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 16),
            child: LevelCodeBadge(code: unit.levelCode),
          ),
        ],
      ),
      body: KeyedSubtree(
        key: ValueKey((_step, _checked)),
        child: switch (_step) {
          _Step.questions => _questions(context, unit),
          _Step.transcript => _transcript(context, unit),
          _Step.finished => _finished(context, unit),
        },
      ),
    );
  }

  Widget _questions(BuildContext context, ListeningUnit unit) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final percent = unit.percent(_answers);
    final passed = percent >= listeningPassPercent;
    final left = unit.plays - _played;
    return StepLayout(
      header: l10n.listeningKind(unit.kind),
      bottom: _checked
          ? StepButton(
              key: const ValueKey('listening-to-transcript'),
              label: l10n.listeningToTranscript,
              onPressed: () => setState(() => _step = _Step.transcript),
            )
          : StepButton(
              key: const ValueKey('listening-check'),
              label: l10n.check,
              onPressed: _answers.length == unit.questions.length && _played > 0
                  ? () => _check(unit)
                  : null,
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_checked)
            ResultBanner(
              good: passed,
              textKey: const ValueKey('listening-result'),
              text: passed
                  ? l10n.listeningPassed(percent)
                  : l10n.listeningFailed(percent, listeningPassPercent),
            )
          else ...[
            Text(
              l10n.listeningInstruction(unit.plays),
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            ListeningPlayer(
              key: const ValueKey('listening-play'),
              playsLeft: left,
              maxPlays: unit.plays,
              isPlaying: _playing,
              onPlay: _playing || left == 0 ? null : () => _play(unit),
            ),
            if (_noVoice) ...[
              const SizedBox(height: 10),
              Text(
                l10n.noGermanVoice,
                key: const ValueKey('listening-no-voice'),
                style: textTheme.bodySmall,
              ),
            ],
          ],
          const SizedBox(height: 16),
          for (final (i, q) in unit.questions.indexed) ...[
            _QuestionCard(
              index: i,
              question: q,
              selected: _answers[i],
              checked: _checked,
              onSelect: (o) => setState(() => _answers[i] = o),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }

  Widget _transcript(BuildContext context, ListeningUnit unit) {
    final l10n = context.l10n;
    final passed = unit.percent(_answers) >= listeningPassPercent;
    return StepLayout(
      key: const ValueKey('listening-transcript'),
      header: l10n.listeningTranscriptHint,
      bottom: passed
          ? StepButton(
              key: const ValueKey('listening-finish'),
              label: l10n.finish,
              onPressed: () => _finish(unit),
            )
          : StepButton(
              key: const ValueKey('listening-retry'),
              label: l10n.tryAgain,
              onPressed: _retry,
            ),
      child: DialogueView(
        lines: unit.lines,
        playLabel: l10n.listeningPlayTranscript,
      ),
    );
  }

  Widget _finished(BuildContext context, ListeningUnit unit) {
    final l10n = context.l10n;
    final progress = ProgressScope.of(context);
    final tasks = progress.dailyListening(unit.levelCode);
    final next = tasks.today
        .where((u) => u.id != unit.id && progress.isTranslated(u.id))
        .firstOrNull;
    return TaskFinished(
      name: 'listening',
      levelCode: unit.levelCode,
      id: unit.id,
      text: l10n.listeningFinished(unit.title),
      earnedXp: _earnedXp,
      tasks: tasks,
      allDone: l10n.listeningAllDone,
      back: l10n.listeningBack,
      next: next == null ? null : l10n.listeningNext(next.title),
      onNext: next == null
          ? null
          : () => ListeningScreen.replaceWith(context, next),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
    required this.index,
    required this.question,
    required this.selected,
    required this.checked,
    required this.onSelect,
  });

  final int index;
  final ListeningQuestion question;
  final int? selected;
  final bool checked;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (question.isTrueFalse)
            Text(context.l10n.trueOrFalse, style: textTheme.bodySmall),
          GermanText(
            '${index + 1}. ${question.text}',
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (final (o, label) in question.options.indexed)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: AnswerOption(
                key: ValueKey('listening-q$index-o$o'),
                label: label,
                selected: selected == o,
                state: !checked
                    ? null
                    : o == question.answer
                    ? true
                    : selected == o
                    ? false
                    : null,
                onTap: checked ? null : () => onSelect(o),
              ),
            ),
          if (checked) ...[
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.lightbulb_outline,
                  size: 20,
                  color: AppColors.reward,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: MixedText(
                    question.explanation,
                    key: ValueKey('listening-q$index-explanation'),
                    style: textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
