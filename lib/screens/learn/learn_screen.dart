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

/// تبويب «تعلّم»: المستويات المفتوحة بدروسها وامتحانها الشامل، ومن بعدها
/// المستويات المقفلة.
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
      child: ListTile(
        leading: const Icon(Icons.bug_report_outlined),
        title: Text('وضع المطوّر: إكمال كل دروس ${GermanText.isolate(code)}'),
        subtitle: const Text('يظهر في نسخة debug فقط، ويُحفظ كتقدّم عادي.'),
        trailing: FilledButton(
          key: const ValueKey('debug-complete-lessons'),
          onPressed: done ? null : () => progress.completeAllLessons(code),
          child: const Text('إكمال'),
        ),
      ),
    );
  }
}

class _UnlockedLevel extends StatelessWidget {
  const _UnlockedLevel({required this.level, required this.progress});

  final LevelDefinition level;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final lessons = level.lessons;
    final done = lessons.where(progress.isCompleted).length;
    final exam = level.levelExam;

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
          ),
        for (var i = 0; i < lessons.length; i++) ...[
          _LessonTile(
            lesson: lessons[i],
            number: i + 1,
            status: progress.statusOf(lessons[i]),
            bestScore: progress.bestScore(lessons[i]),
          ),
          const SizedBox(height: 12),
        ],
        if (exam != null)
          _LevelExamTile(
            exam: exam,
            unlocked: progress.isLevelExamUnlocked(level),
            passed: progress.isLevelExamPassed(level.code),
            last: progress.examResult(exam.id),
            best: progress.bestExamResult(exam.id),
            done: done,
            total: lessons.length,
          ),
        const SizedBox(height: 28),
      ],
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
                      'يُفتح بعد النجاح في الامتحان الشامل لمستوى '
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

/// بطاقة الامتحان الشامل تحت دروس المستوى.
class _LevelExamTile extends StatelessWidget {
  const _LevelExamTile({
    required this.exam,
    required this.unlocked,
    required this.passed,
    required this.last,
    required this.best,
    required this.done,
    required this.total,
  });

  final LevelExam exam;
  final bool unlocked;
  final bool passed;
  final ExamResult? last;

  /// أحسن محاولة: النجاح يتحسب عليها، موش على آخر محاولة.
  final ExamResult? best;
  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final last = this.last;
    final best = this.best;

    final (IconData icon, Color bg, Color fg, String label) = !unlocked
        ? (
            Icons.lock_outline,
            AppColors.lockedSurface,
            AppColors.locked,
            'مقفل · أكمل الدروس كلها أولاً ($done / $total)',
          )
        : passed
        ? (
            Icons.emoji_events_outlined,
            AppColors.successSoft,
            AppColors.success,
            // بيانات قديمة ما فيهاش أحسن نتيجة ناجحة: «ناجح» برك.
            best != null && best.passed
                ? 'ناجح · أحسن نتيجة ${best.percent}%'
                : 'ناجح',
          )
        : (
            Icons.assignment_outlined,
            AppColors.secondary,
            Colors.white,
            last == null
                ? 'جاهز · النجاح بـ ${exam.minTotalPercent}% في المجموع'
                : 'آخر محاولة ${last.percent}% · أعد المحاولة',
          );

    return Card(
      key: ValueKey('level-exam-${exam.levelCode}'),
      color: unlocked ? AppColors.secondarySoft : AppColors.lockedSurface,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: unlocked ? () => ExamScreen.open(context, exam) : null,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: bg,
                child: Icon(icon, color: fg),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MixedText(
                      exam.title,
                      style: textTheme.titleMedium?.copyWith(
                        color: unlocked ? null : AppColors.locked,
                      ),
                      germanStyle: const TextStyle(),
                    ),
                    const SizedBox(height: 2),
                    GermanText(
                      [for (final s in exam.sections) s.kind.germanName]
                          .join(' · '),
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      label,
                      style: textTheme.bodySmall?.copyWith(
                        color: unlocked
                            ? (passed ? AppColors.success : AppColors.primary)
                            : AppColors.locked,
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

class _LessonTile extends StatelessWidget {
  const _LessonTile({
    required this.lesson,
    required this.number,
    required this.status,
    required this.bestScore,
  });

  final Lesson lesson;
  final int number;
  final LessonStatus status;
  final int? bestScore;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final locked = status == LessonStatus.locked;
    final muted = locked ? AppColors.locked : null;

    final (
      IconData icon,
      Color iconBg,
      Color iconFg,
      String label,
    ) = switch (status) {
      LessonStatus.completed => (
        Icons.check,
        AppColors.successSoft,
        AppColors.success,
        bestScore == null ? 'مكتمل' : 'مكتمل · $bestScore%',
      ),
      LessonStatus.unlocked => (
        Icons.play_arrow_rounded,
        AppColors.primary,
        Colors.white,
        bestScore == null ? 'متاح' : 'متاح · أحسن نتيجة $bestScore%',
      ),
      LessonStatus.locked => (
        Icons.lock_outline,
        AppColors.lockedSurface,
        AppColors.locked,
        'مقفل · أكمل الدرس السابق',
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
                        color: switch (status) {
                          LessonStatus.completed => AppColors.success,
                          LessonStatus.unlocked => AppColors.primary,
                          LessonStatus.locked => AppColors.locked,
                        },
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
