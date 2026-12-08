import 'package:material_ui/material_ui.dart';

import '../../l10n/arabic_count.dart';
import '../../data/course.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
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
        // تحت: مسافة أزرار الهاتف، باش آخر عنصر ما يتغطّاش.
        padding: EdgeInsets.fromLTRB(
          20,
          8,
          20,
          24 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          AppCard(
            tone: CardTone.dark,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'حفظت $mastered من ${countOf(total, Nouns.word, oblique: true)}',
                  key: const ValueKey('vocab-mastered'),
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.rewardOnDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'تعلّمت ${countOf(learned.length, Nouns.word, oblique: true)} في الدروس. الكلمة تُحسب '
                  'محفوظة بعد أن تتذكّرها في المراجعة ثلاث مرات متتالية.',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.onDarkMuted,
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  key: const ValueKey('start-review'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    disabledBackgroundColor: AppColors.onDarkFaint,
                    disabledForegroundColor: AppColors.onDarkMuted,
                  ),
                  onPressed: due.isEmpty
                      ? null
                      : () => ReviewScreen.open(context, level),
                  icon: const Icon(Icons.style_outlined),
                  label: Text(
                    due.isEmpty
                        ? 'لا مراجعة اليوم'
                        : 'المراجعة اليومية · ${countOf(due.length, Nouns.card)}',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final lesson in level.lessons) ...[
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 22,
                    margin: const EdgeInsetsDirectional.only(end: 10),
                    decoration: BoxDecoration(
                      color: AppColors.red,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                  ),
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
                        color: AppColors.done,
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
