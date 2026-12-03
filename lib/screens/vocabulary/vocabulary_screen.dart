import 'package:material_ui/material_ui.dart';

import '../../data/course.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import '../lesson/study_screen.dart';
import 'review_screen.dart';

/// قائمة كلمات مستوى، حسب الدروس، مع عدد الكلمات المحفوظة وزرّ المراجعة
/// اليومية.
class VocabularyScreen extends StatelessWidget {
  const VocabularyScreen({super.key, required this.level});

  final LevelDefinition level;

  static Future<void> open(BuildContext context, LevelDefinition level) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => VocabularyScreen(level: level)),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final learned = progress.learnedWords(level);
    final due = progress.dueWords(level);
    final mastered = progress.masteredCount(level);
    final total = level.words.length;

    return Scaffold(
      appBar: AppBar(title: Text('مفردات ${GermanText.isolate(level.code)}')),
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
                    'حفظت $mastered من $total كلمة',
                    key: const ValueKey('vocab-mastered'),
                    style: textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'تعلّمت ${learned.length} كلمة في الدروس. الكلمة تُحسب '
                    'محفوظة بعد أن تتذكّرها في المراجعة ثلاث مرات متتالية.',
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    key: const ValueKey('start-review'),
                    onPressed: due.isEmpty
                        ? null
                        : () => ReviewScreen.open(context, level),
                    icon: const Icon(Icons.style_outlined),
                    label: Text(
                      due.isEmpty
                          ? 'لا مراجعة اليوم'
                          : 'المراجعة اليومية · ${due.length} بطاقة',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          for (final lesson in level.lessons) ...[
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'الدرس ${progress.lessonNumber(lesson)}: '
                      '${lesson.titleArabic}',
                      style: textTheme.titleMedium,
                    ),
                  ),
                  if (!progress.track(lesson, LessonPart.vocabulary).passed)
                    Text('لم تُدرس بعد', style: textTheme.bodySmall),
                ],
              ),
            ),
            for (final word in lesson.words)
              WordCard(
                word: word,
                trailing: (progress.wordReview(word)?.isMastered ?? false)
                    ? const Icon(
                        Icons.verified,
                        color: AppColors.success,
                        semanticLabel: 'محفوظة',
                      )
                    : null,
              ),
          ],
        ],
      ),
    );
  }
}
