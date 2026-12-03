import 'package:material_ui/material_ui.dart';

import '../../models/lesson.dart';
import '../../models/lesson_status.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import '../lesson/lesson_screen.dart';

/// تبويب «تعلّم»: دروس المستوى الحالي وحالة كل درس.
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final level = progress.currentLevel;
    final done = level.lessons.where(progress.isCompleted).length;

    return Scaffold(
      appBar: AppBar(title: const Text('تعلّم')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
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
              Text(
                '$done / ${level.lessons.length}',
                textDirection: TextDirection.ltr,
                style: textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(level.description, style: textTheme.bodySmall),
          const SizedBox(height: 16),
          for (var i = 0; i < level.lessons.length; i++) ...[
            _LessonTile(
              lesson: level.lessons[i],
              number: i + 1,
              status: progress.statusOf(level.lessons[i]),
              bestScore: progress.bestScore(level.lessons[i]),
            ),
            const SizedBox(height: 12),
          ],
        ],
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
        bestScore == null ? 'متاح' : 'متاح · آخر محاولة $bestScore%',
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
