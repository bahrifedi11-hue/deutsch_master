import 'package:material_ui/material_ui.dart';

import '../../data/course.dart';
import '../../models/reading.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import 'reading_screen.dart';

/// نصوص القراءة في مستوى، من الأسهل للأصعب. النص يتفتح بعد الدرس متاعو.
class ReadingListScreen extends StatelessWidget {
  const ReadingListScreen({super.key, required this.level});

  final LevelDefinition level;

  static Future<void> open(BuildContext context, LevelDefinition level) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ReadingListScreen(level: level),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final readings = level.readings;

    return Scaffold(
      appBar: AppBar(title: Text('القراءة ${GermanText.isolate(level.code)}')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Card(
            color: AppColors.primarySoft,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'نجحت في ${progress.passedReadings(level)} من '
                    '${readings.length} نصاً',
                    key: const ValueKey('readings-passed'),
                    style: textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'استمع إلى النص واقرأه، ثم أجب عن أسئلة الفهم '
                    '($readingQuizPassPercent% للنجاح)، ثم اقرأه بصوتك '
                    '($readAloudPassPercent% للنجاح). يُفتح كل نص بعد إكمال '
                    'الدرس الذي يسبقه.',
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < readings.length; i++) ...[
            _ReadingTile(
              passage: readings[i],
              number: i + 1,
              progress: progress,
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _ReadingTile extends StatelessWidget {
  const _ReadingTile({
    required this.passage,
    required this.number,
    required this.progress,
  });

  final ReadingPassage passage;
  final int number;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final unlocked = progress.isReadingUnlocked(passage);
    final result = progress.readingResult(passage);
    final passed = result?.passed ?? false;
    final lesson = progress.readingLesson(passage);

    final String status;
    if (!unlocked) {
      status = lesson == null
          ? 'مقفل'
          : 'يُفتح بعد الدرس ${progress.lessonNumber(lesson)}';
    } else if (result == null) {
      status = '${passage.wordCount} كلمة';
    } else {
      final aloud = result.readAloudSkipped
          ? 'القراءة بالصوت: تُجووزت'
          : 'القراءة بالصوت: ${result.readAloudPercent ?? 0}%';
      status = 'الفهم: ${result.quizPercent}% · $aloud';
    }

    return Card(
      key: ValueKey('reading-${passage.id}'),
      color: unlocked ? AppColors.surface : AppColors.lockedSurface,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: unlocked ? () => ReadingScreen.open(context, passage) : null,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: passed
                    ? AppColors.done
                    : unlocked
                    ? AppColors.primary
                    : AppColors.locked,
                child: passed
                    ? const Icon(Icons.check, color: AppColors.white)
                    : unlocked
                    ? Text(
                        '$number',
                        style: const TextStyle(color: AppColors.white),
                      )
                    : const Icon(Icons.lock_outline, color: AppColors.white),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GermanText(passage.title, style: textTheme.titleMedium),
                    Text(passage.titleArabic, style: textTheme.bodyMedium),
                    Text(
                      status,
                      style: textTheme.bodySmall?.copyWith(
                        color: passed ? AppColors.done : null,
                      ),
                    ),
                  ],
                ),
              ),
              if (unlocked) const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
