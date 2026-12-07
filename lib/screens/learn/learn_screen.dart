import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:material_ui/material_ui.dart';

import '../../data/course.dart';
import '../../models/exam.dart';
import '../../models/lesson.dart';
import '../../models/lesson_status.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import '../exams/exam_screen.dart';
import '../lesson/lesson_screen.dart';
import '../reading/reading_list_screen.dart';
import '../vocabulary/vocabulary_screen.dart';

/// تبويب «تعلّم»: المستويات المفتوحة بدروسها ومفرداتها وامتحاناتها
/// الشاملة، ومن بعدها المستويات المقفلة.
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = ProgressScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('تعلّم')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          if (kDebugMode) ...[
            _DeveloperCard(progress: progress),
            const SizedBox(height: 16),
          ],
          for (final level in progress.levelDefinitions)
            if (progress.isLevelUnlocked(level.code))
              _UnlockedLevel(level: level, progress: progress)
            else ...[
              _LockedLevel(
                level: level,
                previousCode: progress.previousLevelCode(level.code),
              ),
              const SizedBox(height: 12),
            ],
        ],
      ),
    );
  }
}

/// أدوات المطوّر: تظهر في نسخة debug فقط.
class _DeveloperCard extends StatelessWidget {
  const _DeveloperCard({required this.progress});

  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final code = progress.currentLevel.code;
    final done = progress.currentLevel.lessons.every(progress.isCompleted);
    return Card(
      color: AppColors.secondarySoft,
      child: Column(
        children: [
          SwitchListTile(
            key: const ValueKey('debug-developer-mode'),
            secondary: const Icon(Icons.bug_report_outlined),
            title: const Text('وضع المطوّر'),
            subtitle: const Text(
              'يتجاوز حدّ الدرسين في اليوم ويفتح كل الامتحانات التدريبية.',
            ),
            value: progress.developerMode,
            onChanged: (v) => progress.developerMode = v,
          ),
          ListTile(
            title: Text('إكمال كل دروس ${GermanText.isolate(code)}'),
            subtitle: const Text('يظهر في نسخة debug فقط، ويُحفظ كتقدّم عادي.'),
            trailing: FilledButton(
              key: const ValueKey('debug-complete-lessons'),
              onPressed: done ? null : () => progress.completeAllLessons(code),
              child: const Text('إكمال'),
            ),
          ),
        ],
      ),
    );
  }
}

/// «أسبوع» بالعربية حسب العدد.
String weeksLabel(int n) => switch (n) {
  1 => 'أسبوع واحد',
  2 => 'أسبوعان',
  >= 3 && <= 10 => '$n أسابيع',
  _ => '$n أسبوعاً',
};

class _UnlockedLevel extends StatelessWidget {
  const _UnlockedLevel({required this.level, required this.progress});

  final LevelDefinition level;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final lessons = level.lessons;
    final done = lessons.where(progress.isCompleted).length;
    final week = progress.levelWeek(level);

    return Column(
      key: ValueKey('level-${level.code}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              level.code,
              textDirection: TextDirection.ltr,
              style: textTheme.headlineSmall?.copyWith(
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(level.title, style: textTheme.titleLarge)),
            if (lessons.isNotEmpty)
              Text(
                '$done / ${lessons.length}',
                textDirection: TextDirection.ltr,
                style: textTheme.titleMedium,
              ),
          ],
        ),
        const SizedBox(height: 4),
        Text(level.description, style: textTheme.bodySmall),
        if (week != null) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.flag_outlined,
                size: 18,
                color: AppColors.secondary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  week <= level.targetWeeks
                      ? 'الأسبوع $week من ${level.targetWeeks}'
                      : 'الأسبوع $week · المدة المقترحة '
                            '${weeksLabel(level.targetWeeks)}',
                  key: ValueKey('level-week-${level.code}'),
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          Text(
            'درسان جديدان في اليوم على الأكثر'
            '${progress.lessonsCompletedToday > 0 ? ' · أكملت اليوم ${progress.lessonsCompletedToday}' : ''}',
            style: textTheme.bodySmall,
          ),
        ],
        const SizedBox(height: 16),
        if (lessons.isEmpty)
          Card(
            color: AppColors.primarySoft,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'دروس هذا المستوى قيد الإعداد، وستُضاف قريباً. ويمكنك الآن '
                'التدرّب على امتحانات ${GermanText.isolate(level.code)} في '
                'تبويب «امتحانات».',
                style: textTheme.bodyMedium,
              ),
            ),
          )
        else ...[
          _VocabularyTile(level: level, progress: progress),
          const SizedBox(height: 12),
          if (level.readings.isNotEmpty) ...[
            _ReadingsTile(level: level, progress: progress),
            const SizedBox(height: 12),
          ],
        ],
        for (var i = 0; i < lessons.length; i++) ...[
          _LessonTile(
            lesson: lessons[i],
            number: i + 1,
            status: progress.statusOf(lessons[i]),
            bestScore: progress.bestScore(lessons[i]),
            review: progress.needsReview(lessons[i]),
          ),
          const SizedBox(height: 12),
        ],
        if (level.levelExams.isNotEmpty)
          _LevelExamsCard(level: level, progress: progress),
        const SizedBox(height: 28),
      ],
    );
  }
}

/// بطاقة المفردات: الكلمات المحفوظة والمراجعة اليومية.
class _VocabularyTile extends StatelessWidget {
  const _VocabularyTile({required this.level, required this.progress});

  final LevelDefinition level;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final due = progress.dueWords(level).length;
    return Card(
      key: ValueKey('vocab-${level.code}'),
      color: AppColors.primarySoft,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => VocabularyScreen.open(context, level),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.primary,
                child: Icon(Icons.style_outlined, color: Colors.white),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('المفردات', style: textTheme.titleMedium),
                    Text(
                      'حفظت ${progress.masteredCount(level)} من '
                      '${level.words.length} كلمة',
                      style: textTheme.bodyMedium,
                    ),
                    Text(
                      due == 0
                          ? 'لا مراجعة اليوم'
                          : 'المراجعة اليومية: $due بطاقة',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

/// بطاقة القراءة: النصوص الناجحة والنص الجاي.
class _ReadingsTile extends StatelessWidget {
  const _ReadingsTile({required this.level, required this.progress});

  final LevelDefinition level;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final readings = level.readings;
    final open = readings.where(progress.isReadingUnlocked).length;
    final next = readings
        .where(
          (r) => progress.isReadingUnlocked(r) && !progress.isReadingPassed(r),
        )
        .firstOrNull;
    return Card(
      key: ValueKey('readings-${level.code}'),
      color: AppColors.secondarySoft,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => ReadingListScreen.open(context, level),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.secondary,
                child: Icon(Icons.menu_book_outlined, color: Colors.white),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('القراءة', style: textTheme.titleMedium),
                    Text(
                      'نجحت في ${progress.passedReadings(level)} من '
                      '${readings.length} نصاً',
                      style: textTheme.bodyMedium,
                    ),
                    Text(
                      next != null
                          ? 'النص التالي: ${GermanText.isolate(next.title)}'
                          : open == 0
                          ? 'تُفتح النصوص بعد إكمال الدروس'
                          : 'لا نص جديد الآن',
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class _LockedLevel extends StatelessWidget {
  const _LockedLevel({required this.level, required this.previousCode});

  final LevelDefinition level;
  final String? previousCode;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      key: ValueKey('level-${level.code}'),
      color: AppColors.lockedSurface,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Text(
              level.code,
              textDirection: TextDirection.ltr,
              style: textTheme.titleLarge?.copyWith(color: AppColors.locked),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    level.title,
                    style: textTheme.titleMedium?.copyWith(
                      color: AppColors.locked,
                    ),
                  ),
                  if (previousCode != null)
                    Text(
                      'يُفتح بعد النجاح في الامتحانات الشاملة لمستوى '
                      '${GermanText.isolate(previousCode!)}',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.locked,
                      ),
                    ),
                ],
              ),
            ),
            const Icon(
              Icons.lock_outline,
              color: AppColors.locked,
              semanticLabel: 'مقفل',
            ),
          ],
        ),
      ),
    );
  }
}

/// بطاقة الامتحانات الشاملة تحت دروس المستوى: الامتحانات اللي نجح فيها،
/// المعدّل، والمحاولات الباقية، ومن بعد الامتحانات العشرة.
class _LevelExamsCard extends StatelessWidget {
  const _LevelExamsCard({required this.level, required this.progress});

  final LevelDefinition level;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final unlocked = progress.isLevelExamUnlocked(level);
    final standing = progress.levelStanding(level);
    final levelPassed = progress.isLevelPassed(level.code);
    final done = level.lessons.where(progress.isCompleted).length;
    final average = standing.average;

    final open = [
      for (final e in level.levelExams)
        if (!progress.isExamPassed(e) && progress.canTakeLevelExam(e)) e,
    ];
    final attemptsLeft = open.isEmpty
        ? null
        : progress.attemptsLeft(open.first);

    return Card(
      key: ValueKey('level-exams-${level.code}'),
      color: unlocked ? AppColors.secondarySoft : AppColors.lockedSurface,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  levelPassed
                      ? Icons.emoji_events_outlined
                      : unlocked
                      ? Icons.assignment_outlined
                      : Icons.lock_outline,
                  color: levelPassed
                      ? AppColors.success
                      : unlocked
                      ? AppColors.secondary
                      : AppColors.locked,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'الامتحانات الشاملة',
                    style: textTheme.titleMedium?.copyWith(
                      color: unlocked ? null : AppColors.locked,
                    ),
                  ),
                ),
                if (levelPassed)
                  Text(
                    'المستوى ناجح',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.success,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            if (!unlocked)
              Text(
                'مقفلة · أكمل الدروس كلها أولاً ($done / ${level.lessons.length})',
                style: textTheme.bodySmall?.copyWith(color: AppColors.locked),
              )
            else ...[
              Text(
                'الامتحان ينجح بـ $levelExamPassPercent% في المجموع '
                'و$examPassPercent% في كل قسم. المستوى ينجح بالنجاح في كل '
                'الامتحانات ومعدّل $levelAveragePercent% على الأقل. لكل امتحان '
                '$maxExamAttempts محاولات.',
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _Stat(
                    key: const ValueKey('exams-passed'),
                    label: 'نجحت في',
                    value: '${standing.passedCount} / ${standing.available}',
                  ),
                  _Stat(
                    key: const ValueKey('exams-average'),
                    label: 'المعدّل',
                    value: average == null ? '—' : '$average%',
                    good: average != null && average >= levelAveragePercent,
                  ),
                  if (attemptsLeft != null)
                    _Stat(
                      key: const ValueKey('exams-attempts'),
                      label: 'المحاولات المتبقية',
                      value: '$attemptsLeft / $maxExamAttempts',
                    ),
                ],
              ),
            ],
            const SizedBox(height: 10),
            for (var n = 1; n <= levelExamsPerLevel; n++)
              _LevelExamRow(
                levelCode: level.code,
                number: n,
                exam: level.levelExams.where((e) => e.number == n).firstOrNull,
                progress: progress,
                unlocked: unlocked,
              ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    super.key,
    required this.label,
    required this.value,
    this.good = false,
  });

  final String label;
  final String value;
  final bool good;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            textDirection: TextDirection.ltr,
            style: textTheme.titleMedium?.copyWith(
              color: good ? AppColors.success : AppColors.primary,
            ),
          ),
          Text(label, style: textTheme.bodySmall),
        ],
      ),
    );
  }
}

/// سطر امتحان شامل: جاهز / ناجح / مراجعة مطلوبة / قريباً.
class _LevelExamRow extends StatelessWidget {
  const _LevelExamRow({
    required this.levelCode,
    required this.number,
    required this.exam,
    required this.progress,
    required this.unlocked,
  });

  final String levelCode;
  final int number;
  final LevelExam? exam;
  final ProgressController progress;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final exam = this.exam;
    final String label;
    Color color = AppColors.primary;
    var tappable = false;
    if (exam == null) {
      label = 'قريباً';
      color = AppColors.locked;
    } else if (!unlocked) {
      label = 'مقفل';
      color = AppColors.locked;
    } else {
      final best = progress.bestExamResult(exam.id);
      final review = progress.pendingReview(exam);
      tappable = progress.canTakeLevelExam(exam);
      if (progress.isExamPassed(exam)) {
        final percent = progress.bestExamPercent(exam);
        label = percent == null
            ? 'ناجح (في نسخة سابقة من التطبيق)'
            : 'ناجح · أحسن نتيجة $percent%';
        color = AppColors.success;
      } else if (review.isNotEmpty) {
        label =
            'راجع أولاً: '
            '${review.map((l) => 'الدرس ${progress.lessonNumber(l)}').join('، ')}';
        color = AppColors.error;
      } else {
        final left = progress.attemptsLeft(exam);
        label = best == null
            ? 'جاهز · المحاولات المتبقية $left من $maxExamAttempts'
            : 'آخر محاولة ${progress.examResult(exam.id)!.percent}% · '
                  'المحاولات المتبقية $left من $maxExamAttempts';
      }
    }

    return Material(
      key: ValueKey('level-exam-$levelCode-$number'),
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: tappable ? () => ExamScreen.open(context, exam!) : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          child: Row(
            children: [
              SizedBox(
                width: 28,
                child: Text(
                  '$number',
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium?.copyWith(color: color),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: textTheme.bodyMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (tappable)
                const Icon(Icons.chevron_right, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _LessonTile extends StatelessWidget {
  const _LessonTile({
    required this.lesson,
    required this.number,
    required this.status,
    required this.bestScore,
    required this.review,
  });

  final Lesson lesson;
  final int number;
  final LessonStatus status;
  final int? bestScore;

  /// لازم يعاودو بعد 3 رسوبات في امتحان شامل.
  final bool review;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final locked =
        status == LessonStatus.locked || status == LessonStatus.tomorrow;
    final muted = locked ? AppColors.locked : null;

    final (
      IconData icon,
      Color iconBg,
      Color iconFg,
      String label,
      Color labelColor,
    ) = review
        ? (
            Icons.replay,
            AppColors.secondary,
            Colors.white,
            'مراجعة مطلوبة للامتحان الشامل',
            AppColors.error,
          )
        : switch (status) {
            LessonStatus.completed => (
              Icons.check,
              AppColors.successSoft,
              AppColors.success,
              bestScore == null ? 'مكتمل' : 'مكتمل · $bestScore%',
              AppColors.success,
            ),
            LessonStatus.unlocked => (
              Icons.play_arrow_rounded,
              AppColors.primary,
              Colors.white,
              'متاح',
              AppColors.primary,
            ),
            LessonStatus.tomorrow => (
              Icons.bedtime_outlined,
              AppColors.lockedSurface,
              AppColors.secondary,
              'يُفتح غداً · درسان جديدان في اليوم',
              AppColors.secondary,
            ),
            LessonStatus.locked => (
              Icons.lock_outline,
              AppColors.lockedSurface,
              AppColors.locked,
              'مقفل · أكمل الدرس السابق',
              AppColors.locked,
            ),
          };

    return Card(
      key: ValueKey('lesson-${lesson.id}'),
      color: locked ? AppColors.lockedSurface : AppColors.surface,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: locked ? null : () => LessonScreen.open(context, lesson),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: iconBg,
                child: Icon(icon, color: iconFg),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'الدرس $number: ${lesson.titleArabic}',
                      style: textTheme.titleMedium?.copyWith(color: muted),
                    ),
                    const SizedBox(height: 2),
                    GermanText(
                      lesson.titleGerman,
                      style: textTheme.bodyMedium?.copyWith(
                        color: muted ?? AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      label,
                      style: textTheme.bodySmall?.copyWith(
                        color: labelColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
