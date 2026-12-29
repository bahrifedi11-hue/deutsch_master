import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/exam.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/step_layout.dart';
import '../lesson/lesson_screen.dart';
import '../../models/journey.dart';
import '../../widgets/cheer.dart';

/// شاشة النتيجة: نقاط كل قسم والمجموع، وفي الامتحان الشامل التوجيه حسب
/// النتيجة.
class ExamResultView extends StatelessWidget {
  const ExamResultView({
    super.key,
    required this.exam,
    required this.result,
    this.answers = const {},
    this.writings = const {},
    required this.onRetry,
  });

  final Exam exam;
  final ExamResult result;

  /// أجوبة المحاولة (للاستمارة)، ونصوص الكتابة بـ`id` المهمّة.
  final Map<String, Object> answers;
  final Map<String, String> writings;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final exam = this.exam;
    final isLevelExam = exam is LevelExam;
    final canRetry =
        exam is! LevelExam || ProgressScope.of(context).canTakeLevelExam(exam);

    final l10n = context.l10n;
    return StepLayout(
      header: l10n.result,
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (canRetry) ...[
            StepButton(
              label: isLevelExam ? l10n.examRetry : l10n.practiceRetry,
              onPressed: onRetry,
            ),
            const SizedBox(height: 8),
          ],
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            child: Text(isLevelExam ? l10n.back : l10n.backToExams),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (exam is LevelExam) ...[
            _LevelVerdict(result: result),
            if (result.passed) ...[
              const SizedBox(height: 16),
              CheerBanner(
                levelCode: exam.levelCode,
                kind: CheerKind.exam,
                seed: exam.number,
              ),
            ],
            // النصيحة قبل الجدول باش الطالب يقراها من غير ما يسكرول.
            _Guidance(exam: exam, result: result),
          ] else
            _PracticeVerdict(result: result),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Column(
                children: [
                  for (final s in exam.sections) ...[
                    _row(context, s),
                    const Divider(height: 1, color: AppColors.divider),
                  ],
                  _TotalRow(result: result),
                ],
              ),
            ),
          ),
          if (exam is LevelExam) ...[
            const SizedBox(height: 12),
            Text(
              l10n.levelExamResultRules(
                exam.minTotalPercent,
                exam.minSectionPercent,
                levelAveragePercent,
              ),
              style: textTheme.bodySmall,
            ),
          ] else if (exam.sections.any((s) => !s.isScored)) ...[
            const SizedBox(height: 12),
            Text(l10n.practiceUnscoredNote, style: textTheme.bodySmall),
            for (final s in exam.sections.whereType<WritingSection>())
              for (final task in s.tasks)
                if (task.fields.isNotEmpty || task.model != null) ...[
                  const SizedBox(height: 16),
                  _WritingReview(
                    task: task,
                    answers: answers,
                    text: writings[task.id]?.trim() ?? '',
                  ),
                ],
          ],
        ],
      ),
    );
  }

  Widget _row(BuildContext context, ExamSection section) {
    final score = result.scores
        .where((s) => s.kind == section.kind)
        .firstOrNull;
    final textTheme = Theme.of(context).textTheme;

    final Widget trailing;
    if (score != null) {
      final sectionRule = exam.minSectionPercent > 0;
      final color = !sectionRule
          ? AppColors.textPrimary
          : score.passed
          ? AppColors.correct
          : AppColors.wrong;
      trailing = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${score.score} / ${score.max}',
            key: ValueKey('score-${section.kind.name}'),
            textDirection: TextDirection.ltr,
            style: textTheme.titleMedium,
          ),
          const SizedBox(width: 10),
          Text(
            '${score.percent}%',
            textDirection: TextDirection.ltr,
            style: textTheme.titleMedium?.copyWith(color: color),
          ),
          if (sectionRule) ...[
            const SizedBox(width: 6),
            Icon(
              score.passed ? Icons.check_circle : Icons.cancel,
              color: color,
              size: 20,
            ),
          ],
        ],
      );
    } else {
      trailing = Text(
        section is SpeakingSection
            ? context.l10n.speakingUnscored
            : context.l10n.savedUnscored,
        textAlign: TextAlign.end,
        style: textTheme.bodySmall,
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OneLineGermanText(
                  section.kind.germanName,
                  style: textTheme.titleMedium,
                ),
                Text(
                  context.l10n.sectionKind(section.kind),
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          trailing,
        ],
      ),
    );
  }
}

class _PracticeVerdict extends StatelessWidget {
  const _PracticeVerdict({required this.result});

  final ExamResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final passed = result.passed;
    final color = passed ? AppColors.correct : AppColors.wrong;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(
          passed ? Icons.emoji_events_outlined : Icons.refresh,
          size: 64,
          color: passed ? AppColors.reward : AppColors.wrong,
        ),
        const SizedBox(height: 8),
        Text(
          passed ? context.l10n.quizPassed : context.l10n.notPassedYet,
          key: const ValueKey('exam-verdict'),
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          passed
              ? context.l10n.practicePassedNote(examPassPercent)
              : context.l10n.practiceFailedNote(examPassPercent),
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium,
        ),
      ],
    );
  }
}

/// العنوان الكبير في الامتحان الشامل: متفوّق / ناجح / مقبول / غير ناجح.
class _LevelVerdict extends StatelessWidget {
  const _LevelVerdict({required this.result});

  final ExamResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final guidance = LevelExamGuidance.of(result);
    final (IconData icon, Color color) = switch (guidance) {
      LevelExamGuidance.excellent => (
        Icons.workspace_premium,
        AppColors.reward,
      ),
      LevelExamGuidance.passed => (
        Icons.emoji_events_outlined,
        AppColors.correct,
      ),
      LevelExamGuidance.acceptable => (
        Icons.check_circle_outline,
        AppColors.reward,
      ),
      LevelExamGuidance.failed => (Icons.replay, AppColors.wrong),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(icon, size: 64, color: color),
        const SizedBox(height: 8),
        Text(
          context.l10n.guidance(guidance),
          key: const ValueKey('exam-verdict'),
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            color: guidance == LevelExamGuidance.excellent
                ? AppColors.correct
                : color,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${result.percent}%',
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
          style: textTheme.titleLarge,
        ),
      ],
    );
  }
}

/// ماذا يفعل الطالب بعد امتحان شامل: المحاولات الباقية، وضعو في المستوى،
/// والدروس اللي يرجعلها بعد 3 رسوبات.
class _Guidance extends StatelessWidget {
  const _Guidance({required this.exam, required this.result});

  final LevelExam exam;
  final ExamResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final levels = progress.levelDefinitions;
    final i = levels.indexWhere((l) => l.code == exam.levelCode);
    final level = i == -1 ? null : levels[i];
    final nextCode = i != -1 && i + 1 < levels.length
        ? levels[i + 1].code
        : null;
    final code = GermanText.isolate(exam.levelCode);
    final standing = level == null ? null : progress.levelStanding(level);
    final levelPassed = progress.isLevelPassed(exam.levelCode);
    final review = progress.pendingReview(exam);
    final left = progress.attemptsLeft(exam);

    final guidance = LevelExamGuidance.of(result);
    final l10n = context.l10n;
    final String message = switch (guidance) {
      LevelExamGuidance.excellent => l10n.guidanceExcellentMessage,
      LevelExamGuidance.passed => l10n.guidancePassedMessage,
      LevelExamGuidance.acceptable => l10n.guidanceAcceptableMessage(
        levelAveragePercent,
      ),
      LevelExamGuidance.failed when review.isNotEmpty =>
        l10n.guidanceReviewMessage(l10n.countAttemptsOblique(maxExamAttempts)),
      LevelExamGuidance.failed => l10n.guidanceFailedMessage(
        levelExamPassPercent,
        examPassPercent,
        left,
        l10n.countAttemptsOblique(maxExamAttempts),
      ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        if (levelPassed && nextCode != null)
          Card(
            key: const ValueKey('next-level-unlocked'),
            color: AppColors.goldSoft,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  const Icon(Icons.lock_open, color: AppColors.reward),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.nextLevelUnlocked(
                        code,
                        GermanText.isolate(nextCode),
                      ),
                      style: textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 8),
        Text(
          message,
          key: const ValueKey('exam-guidance'),
          style: textTheme.bodyLarge,
        ),
        if (standing != null && !levelPassed) ...[
          const SizedBox(height: 8),
          Text(
            l10n.levelStanding(
              code,
              standing.passedCount,
              l10n.countReadyExamsOblique(standing.available),
              standing.average ?? 0,
              levelAveragePercent,
            ),
            key: const ValueKey('level-standing'),
            style: textTheme.bodyMedium,
          ),
        ],
        for (final lesson in review) ...[
          const SizedBox(height: 8),
          Card(
            key: ValueKey('review-${lesson.id}'),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: const Icon(
                Icons.menu_book_outlined,
                color: AppColors.primary,
              ),
              title: Text(
                l10n.continueLesson(
                  progress.lessonNumber(lesson),
                  lesson.title,
                ),
              ),
              subtitle: GermanText(lesson.titleGerman),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => LessonScreen.open(context, lesson),
            ),
          ),
        ],
      ],
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({required this.result});

  final ExamResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Text(context.l10n.total, style: textTheme.titleMedium),
          ),
          Text(
            '${result.total} / ${result.max}',
            key: const ValueKey('score-total'),
            textDirection: TextDirection.ltr,
            style: textTheme.titleLarge,
          ),
          const SizedBox(width: 10),
          Text(
            '${result.percent}%',
            textDirection: TextDirection.ltr,
            // ناجح ذهبي، راسب أحمر.
            style: textTheme.titleLarge?.copyWith(
              color: result.passed ? AppColors.correct : AppColors.wrong,
            ),
          ),
        ],
      ),
    );
  }
}

/// الكتابة بعد الامتحان: الاستمارة مصحّحة، ونص الطالب جنب النموذج.
class _WritingReview extends StatelessWidget {
  const _WritingReview({
    required this.task,
    required this.answers,
    required this.text,
  });

  final WritingTask task;
  final Map<String, Object> answers;
  final String text;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Text(text, style: textTheme.titleSmall),
    );
    return AppCard(
      key: ValueKey('writing-review-${task.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GermanText('Schreiben · ${task.title}', style: textTheme.titleMedium),
          for (final f in task.fields) _field(context, f),
          if (task.model case final model?) ...[
            if (text.isNotEmpty) ...[
              label(l10n.writingYourText),
              GermanText(text, style: textTheme.bodyMedium),
            ],
            label(l10n.modelAnswer),
            GermanText(model, style: textTheme.bodyMedium),
          ],
        ],
      ),
    );
  }

  Widget _field(BuildContext context, TextQuestion f) {
    final textTheme = Theme.of(context).textTheme;
    final given = answers[f.id];
    final right = f.isCorrect(given);
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        textDirection: TextDirection.ltr,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            right ? Icons.check_circle : Icons.cancel,
            color: right ? AppColors.correct : AppColors.wrong,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: GermanText(
              right || given is! String || given.trim().isEmpty
                  ? '${f.question}: ${f.accepted.first}'
                  : '${f.question}: $given → ${f.accepted.first}',
              style: textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
