import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/lesson.dart';
import '../../models/daily_tasks.dart';
import '../../models/writing.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/reward_motion.dart';
import '../../widgets/german_text.dart';
import '../../widgets/speak_button.dart';
import '../../widgets/skill_page.dart';
import '../../widgets/step_layout.dart';
import '../../widgets/translation_gate.dart';
import '../lesson/exercise_view.dart';
import '../subscription/plus_gate.dart';
import 'writing_assessment.dart';
import 'writing_editor.dart';
import 'writing_exercises.dart';
import 'writing_form.dart';
import 'writing_list_screen.dart';
import '../../models/journey.dart';
import '../../widgets/cheer.dart';
import '../../widgets/page_width.dart';

enum _Step { task, phrases, exercises, model, write }

/// مهمّة كتابة: المطلوب ← الجمل الجاهزة ← تمارين موجّهة ← نص نموذجي ← الكتابة.
/// الطالب ينجم ينقّز لأيّ خطوة. في الاستمارة ما فماش نموذج (هو الحلّ).
class WritingScreen extends StatefulWidget {
  const WritingScreen({
    super.key,
    required this.levelCode,
    required this.unitId,
  });

  final String levelCode;
  final String unitId;

  static Route<void> _route(WritingPart part, WritingUnit unit) =>
      MaterialPageRoute<void>(
        builder: (_) =>
            WritingScreen(levelCode: part.levelCode, unitId: unit.id),
      );

  static Future<void> open(
    BuildContext context,
    WritingPart part,
    WritingUnit unit,
  ) async {
    if (!ensurePlus(context, part.levelCode)) return;
    if (!ensureTranslated(context, unit.id)) return;
    await Navigator.of(context).push(_route(part, unit));
  }

  /// المهمّة الجاية في بلاصة هذي: «رجوع» يرجّع للقائمة ديما.
  static void replaceWith(
    BuildContext context,
    WritingPart part,
    WritingUnit unit,
  ) {
    if (!ensurePlus(context, part.levelCode)) return;
    if (!ensureTranslated(context, unit.id)) return;
    Navigator.of(context).pushReplacement(_route(part, unit));
  }

  @override
  State<WritingScreen> createState() => _WritingScreenState();
}

class _WritingScreenState extends State<WritingScreen> {
  _Step _step = _Step.task;
  int _exercise = 0;

  /// الوقت يقعد يمشي كي يرجع الطالب للجمل ولا للمطلوب.
  final _timer = WritingTimer();

  /// النص (ولا نتيجة الاستمارة) كي يكمّل.
  String? _finishedText;
  int _earnedXp = 0;

  @override
  void dispose() {
    _timer.dispose();
    super.dispose();
  }

  void _go(_Step step) => setState(() {
    _step = step;
    _exercise = 0;
    _finishedText = null;
  });

  Future<void> _finish(WritingUnit unit, String text) async {
    _timer.stop();
    final progress = ProgressScope.of(context);
    final before = progress.xpToday;
    // الـ XP يتزاد في الحين، والانتظار للحفظ برك.
    final saved = progress.completeWriting(unit);
    setState(() {
      _finishedText = text;
      _earnedXp = progress.xpToday - before;
    });
    await saved;
  }

  @override
  Widget build(BuildContext context) {
    final part = ProgressScope.of(context)
        .writingParts(widget.levelCode)
        .firstWhere((p) => p.units.any((u) => u.id == widget.unitId));
    final unit = part.units.firstWhere((u) => u.id == widget.unitId);
    final steps = [
      for (final s in _Step.values)
        if (s != _Step.model || unit.model.isNotEmpty) s,
    ];
    // الكلافيي في هاتف بالعرض: البلاصة الباقية للخانة، موش للخطوات.
    MediaQuery.viewInsetsOf(context);
    final typing = PageWidth.shortKeyboard(context);
    return Scaffold(
      appBar: SkillAppBar(title: Text(unit.title), levelCode: part.levelCode),
      body: _finishedText != null
          ? _Finished(
              part: part,
              unit: unit,
              text: _finishedText!,
              earnedXp: _earnedXp,
              onBackToText: () => _go(_Step.write),
            )
          : Column(
              children: [
                if (!typing)
                  SkillStepBar(
                    iconsOnly: true,
                    current: _step,
                    onSelect: _go,
                    steps: [for (final s in steps) _stepOf(context, s)],
                  ),
                Expanded(child: _content(context, part, unit)),
              ],
            ),
    );
  }

  Widget _content(BuildContext context, WritingPart part, WritingUnit unit) {
    final l10n = context.l10n;
    switch (_step) {
      case _Step.task:
        return StepLayout(
          key: const ValueKey('writing-task'),
          header: '${l10n.writingStepTask} · ${writingTarget(context, part)}',
          bottom: StepButton(
            label: l10n.writingToPhrases,
            onPressed: () => _go(_Step.phrases),
          ),
          child: WritingTaskCard(unit: unit),
        );
      case _Step.phrases:
        return StepLayout(
          key: const ValueKey('writing-phrases'),
          header: l10n.writingStepPhrases,
          bottom: StepButton(
            label: l10n.writingToExercises,
            onPressed: () => _go(_Step.exercises),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (title, phrases) in [
                (l10n.writingPhrasesOpening, part.opening),
                (
                  part.kind == WritingKind.form
                      ? l10n.writingPhrasesForm
                      : l10n.writingPhrasesBody,
                  part.body,
                ),
                (l10n.writingPhrasesClosing, part.closing),
              ])
                if (phrases.isNotEmpty)
                  _Phrases(title: title, phrases: phrases),
            ],
          ),
        );
      case _Step.exercises:
        return _exerciseContent(context, part, unit);
      case _Step.model:
        return StepLayout(
          key: const ValueKey('writing-model'),
          header: l10n.writingStepModel,
          bottom: StepButton(
            label: l10n.writingToWrite,
            onPressed: () => _go(_Step.write),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.writingModelHint),
              const SizedBox(height: 12),
              WritingModelCard(unit: unit),
            ],
          ),
        );
      case _Step.write:
        return part.kind == WritingKind.form
            ? WritingForm(
                key: const ValueKey('writing-form'),
                part: part,
                unit: unit,
                onDone: (text) => _finish(unit, text),
              )
            : WritingEditor(
                key: const ValueKey('writing-editor'),
                part: part,
                unit: unit,
                timer: _timer,
                onDone: (text) => _finish(unit, text),
              );
    }
  }

  Widget _exerciseContent(
    BuildContext context,
    WritingPart part,
    WritingUnit unit,
  ) {
    final choices = unit.choices.length;
    final total =
        choices + (unit.gaps.isEmpty ? 0 : 1) + (unit.model.isEmpty ? 0 : 1);
    final i = _exercise;
    final header = context.l10n.exerciseOf(i + 1, total);
    void next() => i + 1 < total
        ? setState(() => _exercise++)
        : _go(unit.model.isEmpty ? _Step.write : _Step.model);
    if (i < choices) {
      return ExerciseView(
        key: ValueKey('writing-choice-$i'),
        exercise: unit.choices[i],
        header: header,
        showExplanation: true,
        cheer: context.l10n.cheer(
          JourneyStage.of(part.levelCode),
          CheerKind.exercise,
          i,
        ),
        onDone: (_) => next(),
      );
    }
    return i == choices
        ? WritingGapsView(
            key: const ValueKey('writing-gaps'),
            unit: unit,
            header: header,
            onDone: next,
          )
        : WritingOrderView(
            key: const ValueKey('writing-order'),
            parts: unit.model,
            rule: part.orderRule ?? '',
            header: header,
            onDone: next,
          );
  }
}

/// الخطوات أيقونات (خمسة ما يتساوعوش بنصوصهم على شاشة صغيرة): الحالية
/// بالأحمر، واسمها في رأس الخطوة.
(_Step, Key, IconData, String) _stepOf(BuildContext context, _Step step) {
  final l10n = context.l10n;
  final (icon, label) = switch (step) {
    _Step.task => (Icons.assignment_outlined, l10n.writingStepTask),
    _Step.phrases => (Icons.format_quote, l10n.writingStepPhrases),
    _Step.exercises => (Icons.extension_outlined, l10n.writingStepExercises),
    _Step.model => (Icons.article_outlined, l10n.writingStepModel),
    _Step.write => (Icons.edit_outlined, l10n.writingStepWrite),
  };
  return (step, ValueKey('writing-step-${step.name}'), icon, label);
}

class _Phrases extends StatelessWidget {
  const _Phrases({required this.title, required this.phrases});

  final String title;
  final List<Phrase> phrases;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final p in phrases) ...[
            AppCard(
              padding: const EdgeInsetsDirectional.fromSTEB(6, 10, 14, 10),
              child: Row(
                children: [
                  SpeakButton(text: p.german.replaceAll('…', ' ')),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GermanText(p.german, style: textTheme.titleMedium),
                        const SizedBox(height: 2),
                        Text(p.translation, style: textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

/// آخر المهمّة: ذهبي مع ✓، الـ XP، نص الطالب بجنب النموذج، والمهمّة الجاية.
class _Finished extends StatelessWidget {
  const _Finished({
    required this.part,
    required this.unit,
    required this.text,
    required this.earnedXp,
    required this.onBackToText,
  });

  final WritingPart part;
  final WritingUnit unit;
  final String text;
  final int earnedXp;
  final VoidCallback onBackToText;

  /// مهمّة ناقصة من مهام اليوم (في A1: الرسالة بعد الاستمارة)، ومترجمة.
  (WritingPart, WritingUnit)? _next(
    DailyTasks<WritingSet> tasks,
    ProgressController progress,
  ) => tasks.today
      .expand((set) => set)
      .where(
        (e) =>
            e.$2.id != unit.id &&
            !progress.isWritingDone(e.$2) &&
            progress.isTranslated(e.$2.id),
      )
      .firstOrNull;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final tasks = progress.dailyWriting(part.levelCode);
    final next = _next(tasks, progress);
    return PageBody(
      // موش ListView: التصحيح ما يتمسحش كي يهبّط الطالب لتحت.
      child: SingleChildScrollView(
        key: const ValueKey('writing-finished'),
        padding: AppSpacing.page,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            const Center(
              child: IconBubble(
                icon: Icons.check,
                background: AppColors.gold,
                foreground: AppColors.black,
                size: 72,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              l10n.writingFinished(unit.title),
              textAlign: TextAlign.center,
              style: textTheme.titleLarge,
            ),
            if (earnedXp > 0) ...[
              const SizedBox(height: 8),
              Center(
                child: EarnedXp(
                  xp: earnedXp,
                  key: const ValueKey('writing-xp'),
                  style: textTheme.headlineSmall?.copyWith(
                    color: AppColors.reward,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
            if (next == null) ...[
              const SizedBox(height: 8),
              Text(
                tasks.remaining == 0 ? l10n.writingAllDone : l10n.dailyTomorrow,
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 16),
            CheerBanner(
              levelCode: part.levelCode,
              kind: CheerKind.exercise,
              seed: CheerBanner.seedOf(unit.id),
            ),
            const SizedBox(height: 20),
            if (unit.model.isNotEmpty) ...[
              Text(l10n.writingYourText, style: textTheme.titleLarge),
              const SizedBox(height: 8),
              AppCard(child: GermanText(text, style: textTheme.bodyLarge)),
              const SizedBox(height: 16),
              WritingAssessment(unitId: unit.id, text: text),
              Text(l10n.writingStepModel, style: textTheme.titleLarge),
              const SizedBox(height: 8),
              WritingModelCard(unit: unit),
              const SizedBox(height: 20),
            ],
            if (next case (final p, final u)?) ...[
              StepButton(
                key: const ValueKey('writing-next-task'),
                label: l10n.writingNext(u.title),
                onPressed: () => WritingScreen.replaceWith(context, p, u),
              ),
              const SizedBox(height: 8),
            ],
            if (unit.model.isNotEmpty)
              TextButton(
                key: const ValueKey('writing-back-to-text'),
                onPressed: onBackToText,
                child: Text(l10n.writingBackToText),
              ),
            TextButton(
              key: const ValueKey('writing-back-to-list'),
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.writingBackToList),
            ),
          ],
        ),
      ),
    );
  }
}
