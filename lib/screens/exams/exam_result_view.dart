import 'package:material_ui/material_ui.dart';

import '../../l10n/arabic_count.dart';
import '../../models/exam.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import '../../widgets/step_layout.dart';
import '../lesson/lesson_screen.dart';

/// شاشة النتيجة: نقاط كل قسم والمجموع، وفي الامتحان الشامل التوجيه حسب
/// النتيجة.
class ExamResultView extends StatelessWidget {
  const ExamResultView({
    super.key,
    required this.exam,
    required this.result,
    required this.onRetry,
  });

  final Exam exam;
  final ExamResult result;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final exam = this.exam;
    final isLevelExam = exam is LevelExam;
    final canRetry =
        exam is! LevelExam || ProgressScope.of(context).canTakeLevelExam(exam);

    return StepLayout(
      header: 'النتيجة',
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (canRetry) ...[
            StepButton(
              label: isLevelExam ? 'أعد الامتحان' : 'أعد التدريب',
              onPressed: onRetry,
            ),
            const SizedBox(height: 8),
          ],
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            child: Text(isLevelExam ? 'رجوع' : 'رجوع إلى الامتحانات'),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (exam is LevelExam) ...[
            _LevelVerdict(result: result),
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
              'النجاح في الامتحان: ${exam.minTotalPercent}% على الأقل في '
              'المجموع و${exam.minSectionPercent}% على الأقل في كل قسم. '
              'النجاح في المستوى: النجاح في كل الامتحانات الشاملة، بمعدّل '
              '$levelAveragePercent% على الأقل.',
              style: textTheme.bodySmall,
            ),
          ] else if (exam.sections.any((s) => !s.isScored)) ...[
            const SizedBox(height: 12),
            Text(
              'الكتابة محفوظة على هاتفك ولا تُصحَّح حالياً، والمحادثة قريباً؛ '
              'لذلك لا تدخلان في المجموع.',
              style: textTheme.bodySmall,
            ),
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
        section is SpeakingSection ? 'قريباً' : 'محفوظة\nبدون تصحيح',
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
                Text(section.kind.arabicName, style: textTheme.bodySmall),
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
          passed ? 'ناجح' : 'غير ناجح بعد',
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
              ? 'حصلت على $examPassPercent% أو أكثر في كل قسم.'
              : 'تحتاج إلى $examPassPercent% على الأقل في كل قسم للنجاح.',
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
          guidance.label,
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
    final String message = switch (guidance) {
      LevelExamGuidance.excellent => 'نتيجة ممتازة! أتقنت محتوى هذا الامتحان.',
      LevelExamGuidance.passed => 'أحسنت! نجحت في هذا الامتحان.',
      LevelExamGuidance.acceptable =>
        'نجحت في هذا الامتحان، لكن نتيجتك تحت المعدّل المطلوب '
            '($levelAveragePercent%). يمكنك إعادته لرفع معدّلك.',
      LevelExamGuidance.failed when review.isNotEmpty =>
        'استنفدت المحاولات الثلاث. راجع هذه الدروس (الشرح والتمارين '
            'والاختبارين)، ثم تحصل على '
            '${countOf(maxExamAttempts, Nouns.attempt, oblique: true)} جديدة:',
      LevelExamGuidance.failed =>
        'تحتاج إلى $levelExamPassPercent% على الأقل في المجموع '
            'و$examPassPercent% في كل قسم. بقيت لك $left من '
            '${countOf(maxExamAttempts, Nouns.attempt, oblique: true)}.',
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
                      'نجحت في مستوى $code! فُتح مستوى '
                      '${GermanText.isolate(nextCode)} في «تعلّم»، وفُتحت '
                      'امتحاناته التدريبية في «امتحانات».',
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
            'في مستوى $code: نجحت في ${standing.passedCount} من '
            '${countOf(standing.available, Nouns.readyExam, oblique: true)}، والمعدّل '
            '${standing.average ?? 0}% (المطلوب $levelAveragePercent%).',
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
                'الدرس ${progress.lessonNumber(lesson)}: ${lesson.titleArabic}',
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
          Expanded(child: Text('المجموع', style: textTheme.titleMedium)),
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
