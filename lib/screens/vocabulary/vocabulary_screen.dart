import 'package:material_ui/material_ui.dart';

import '../../data/course.dart';
import '../../l10n/l10n.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';
import '../lesson/study_screen.dart';
import '../subscription/plus_gate.dart';
import 'review_screen.dart';

/// قائمة كلمات مستوى، حسب الدروس، مع عدد الكلمات المحفوظة وزرّ المراجعة
/// اليومية.
class VocabularyScreen extends StatelessWidget {
  const VocabularyScreen({super.key, required this.level});

  final LevelDefinition level;

  static Future<void> open(BuildContext context, LevelDefinition level) async {
    if (!ensurePlus(context, level.code)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => VocabularyScreen(level: level)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final learned = progress.learnedWords(level);
    final due = progress.dueWords(level);
    final mastered = progress.masteredCount(level);
    final total = level.words.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.l10n.vocabularyTitle(GermanText.isolate(level.code)),
        ),
      ),
      body: JourneyBackdrop(
        levelCode: level.code,
        child: ListView(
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
                    context.l10n.vocabularyMastered(
                      mastered,
                      context.l10n.countWordsOblique(total),
                    ),
                    key: const ValueKey('vocab-mastered'),
                    style: textTheme.titleLarge?.copyWith(
                      color: AppColors.rewardOnDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.vocabularyLearned(
                      context.l10n.countWordsOblique(learned.length),
                    ),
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
                          ? context.l10n.noReviewToday
                          : context.l10n.dailyReviewCards(
                              context.l10n.countCards(due.length),
                            ),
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
                        context.l10n.continueLesson(
                          progress.lessonNumber(lesson),
                          lesson.title,
                        ),
                        style: textTheme.titleMedium,
                      ),
                    ),
                    if (!progress.isTranslated(lesson.id))
                      Text(
                        context.l10n.inTranslation,
                        style: textTheme.bodySmall,
                      )
                    else if (!progress
                        .track(lesson, LessonPart.vocabulary)
                        .passed)
                      Text(
                        context.l10n.notStudiedYet,
                        style: textTheme.bodySmall,
                      ),
                  ],
                ),
              ),
              // كلمات درس ما تترجمش: المعاني مازالت بالعربية، ما تتعرضش.
              if (progress.isTranslated(lesson.id))
                for (final word in lesson.words)
                  WordCard(
                    word: word,
                    trailing: (progress.wordReview(word)?.isMastered ?? false)
                        ? Icon(
                            Icons.verified,
                            color: AppColors.done,
                            semanticLabel: context.l10n.mastered,
                          )
                        : null,
                  ),
            ],
          ],
        ),
      ),
    );
  }
}
