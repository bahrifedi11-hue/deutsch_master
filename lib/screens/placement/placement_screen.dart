import '../../l10n/arabic_count.dart';

import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../data/course.dart';
import '../../data/placement_bank.dart';
import '../../models/placement.dart';
import '../../services/screen_guard.dart';
import '../../services/speaker.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import '../../widgets/step_layout.dart';
import '../exams/exam_screen.dart';

/// اختبار تحديد المستوى: مقدّمة، 40 سؤال يتكيّفو، ومن بعد «مستواك …».
class PlacementScreen extends StatefulWidget {
  const PlacementScreen({super.key});

  /// في التستات يتعوّض بـ Random ثابت.
  static Random Function() createRandom = Random.new;

  /// أقصى عدد مرّات سماع تسجيل.
  static const maxPlays = 2;

  static Route<void> route() => MaterialPageRoute<void>(
    builder: (_) => const SecureScreen(child: PlacementScreen()),
  );

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(route());

  @override
  State<PlacementScreen> createState() => _PlacementScreenState();
}

class _PlacementScreenState extends State<PlacementScreen> {
  PlacementSession? _session;
  PlacementResult? _result;
  int? _selected;
  int _plays = 0;
  bool _playing = false;
  late final Speaker _speaker = ExamScreen.createSpeaker();

  @override
  void dispose() {
    _speaker.stop();
    super.dispose();
  }

  void _start() {
    setState(() {
      _session = PlacementSession(
        levelCodes: [for (final l in placementLevels()) l.code],
        bank: placementBank(),
        random: PlacementScreen.createRandom(),
      );
    });
  }

  Future<void> _skip() async {
    final progress = ProgressScope.of(context);
    final navigator = Navigator.of(context);
    await progress.skipPlacement();
    navigator.pop();
  }

  Future<void> _next() async {
    final session = _session!;
    session.answer(_selected!);
    _speaker.stop();
    setState(() {
      _selected = null;
      _plays = 0;
      _playing = false;
    });
    if (session.isFinished) {
      final progress = ProgressScope.of(context);
      final result = session.result(progress.today);
      setState(() => _result = result);
      await progress.recordPlacement(result);
    }
  }

  Future<void> _play(PlacementItem item) async {
    if (_playing || _plays >= PlacementScreen.maxPlays) return;
    setState(() {
      _playing = true;
      _plays++;
    });
    try {
      await _speaker.speakLines(
        [for (final l in item.listening!) l.text],
        voices: [for (final l in item.listening!) l.voice],
      );
    } on Object {
      // الصوت ما خدمش: الطالب يجاوب كيف ما ينجم.
    } finally {
      if (mounted) setState(() => _playing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = _session;
    final result = _result;
    return Scaffold(
      appBar: AppBar(
        title: const Text('تحديد المستوى'),
        bottom: session == null || result != null
            ? null
            : PreferredSize(
                preferredSize: const Size.fromHeight(6),
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 20,
                  ),
                  child: LinearProgressIndicator(
                    value: session.answered / session.questionCount,
                    minHeight: 6,
                  ),
                ),
              ),
      ),
      body: result != null
          ? _buildResult(context, result)
          : session == null
          ? _buildIntro(context)
          : _buildQuestion(context, session),
    );
  }

  Widget _buildIntro(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    return StepLayout(
      header: 'اختبار تحديد المستوى',
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StepButton(
            key: const ValueKey('placement-start'),
            label: 'ابدأ الاختبار',
            onPressed: _start,
          ),
          if (!progress.placementDecided) ...[
            const SizedBox(height: 8),
            TextButton(
              key: const ValueKey('placement-skip'),
              onPressed: _skip,
              child: Text(
                'أتخطّى الاختبار وأبدأ من ${GermanText.isolate('A0')}',
              ),
            ),
          ],
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(
            Icons.explore_outlined,
            size: 56,
            color: AppColors.primary,
          ),
          const SizedBox(height: 12),
          Text(
            'هل تعرف شيئاً من الألمانية؟ أجب عن '
            '${countOf(placementQuestionCount, Nouns.question, oblique: true)} '
            'في القواعد والمفردات والقراءة والاستماع (نحو 20 دقيقة).',
            style: textTheme.bodyLarge,
          ),
          const SizedBox(height: 10),
          Text(
            'يبدأ الاختبار من مستوى ${GermanText.isolate(placementStartLevel)}: '
            'إذا أجبت إجابة صحيحة صارت الأسئلة أصعب، وإذا أخطأت صارت أسهل. '
            'لا تظهر الإجابات الصحيحة أثناء الاختبار.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 10),
          Text(
            'في النهاية تعرف مستواك وتبدأ منه. المستويات التي قبله تبقى '
            'مفتوحة للمراجعة، لكن دروسها لا تُحسب مكتملة. يمكنك إعادة الاختبار '
            'مرّة كل ${countOf(placementRetakeDays, Nouns.day, oblique: true)}.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 10),
          Text(
            'أجب وحدك ومن غير مساعدة، حتى يكون المستوى مناسباً لك.',
            style: textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildQuestion(BuildContext context, PlacementSession session) {
    final textTheme = Theme.of(context).textTheme;
    final item = session.current!;
    final listening = item.listening;
    return StepLayout(
      key: ValueKey('placement-q${session.answered}'),
      header:
          'السؤال ${session.answered + 1} من ${session.questionCount} · '
          '${item.skill.arabicName}',
      bottom: StepButton(
        key: const ValueKey('placement-next'),
        label: 'التالي',
        onPressed: _selected == null ? null : _next,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MixedText(item.instruction, style: textTheme.bodyMedium),
          const SizedBox(height: 12),
          if (item.text case final text?) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: GermanText(
                  text,
                  style: textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (listening != null) ...[
            Center(
              child: IconButton.filled(
                key: const ValueKey('placement-play'),
                tooltip: 'استمع',
                onPressed: _plays >= PlacementScreen.maxPlays || _playing
                    ? null
                    : () => _play(item),
                padding: const EdgeInsets.all(18),
                icon: Icon(
                  _playing ? Icons.graphic_eq : Icons.volume_up,
                  size: 36,
                ),
              ),
            ),
            Text(
              'يمكنك الاستماع مرّتين (${PlacementScreen.maxPlays - _plays} متبقية).',
              textAlign: TextAlign.center,
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
          ],
          if (item.promptIsGerman)
            GermanText(item.prompt, style: textTheme.titleMedium)
          else
            Text(item.prompt, style: textTheme.titleMedium),

          const SizedBox(height: 8),
          for (var o = 0; o < item.options.length; o++)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: _Option(
                key: ValueKey('placement-o$o'),
                label: item.options[o],
                german: item.optionsAreGerman,
                selected: _selected == o,
                onTap: () => setState(() => _selected = o),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResult(BuildContext context, PlacementResult result) {
    final textTheme = Theme.of(context).textTheme;
    return StepLayout(
      header: 'النتيجة',
      bottom: StepButton(
        key: const ValueKey('placement-done'),
        label: 'ابدأ التعلّم',
        onPressed: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(
            Icons.emoji_events_outlined,
            size: 64,
            color: AppColors.reward,
          ),
          const SizedBox(height: 8),
          Text(
            'مستواك ${GermanText.isolate(result.levelCode)}',
            key: const ValueKey('placement-level'),
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium?.copyWith(color: AppColors.primary),
          ),
          Text(
            'أجبت إجابة صحيحة عن ${result.percent}% من الأسئلة.',
            key: const ValueKey('placement-percent'),
            textAlign: TextAlign.center,
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: 20),
          for (final e in result.skillPercents.entries) ...[
            Row(
              children: [
                Expanded(child: Text(e.key.arabicName)),
                Text('${e.value}%', textDirection: TextDirection.ltr),
              ],
            ),
            const SizedBox(height: 4),
            LinearProgressIndicator(value: e.value / 100, minHeight: 6),
            const SizedBox(height: 12),
          ],
          Text(
            placementResultNote(result.levelCode, [
              for (final l in Course.levels) l.code,
            ]),
            key: const ValueKey('placement-note'),
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    super.key,
    required this.label,
    required this.german,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool german;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyLarge;
    return Material(
      color: selected ? AppColors.selectedSoft : AppColors.surface,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: selected ? AppColors.selected : AppColors.divider,
          width: selected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: german
              ? GermanText(label, style: style)
              : Text(label, style: style),
        ),
      ),
    );
  }
}
