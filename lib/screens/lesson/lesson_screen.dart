import 'package:material_ui/material_ui.dart';

import '../../data/lesson_exercises.dart';
import '../../l10n/l10n.dart';
import '../../models/lesson.dart';
import '../../models/lesson_status.dart';
import '../../services/screen_guard.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/brand.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';
import '../../widgets/skill_page.dart';
import '../../widgets/tab_page.dart';
import '../../widgets/translation_gate.dart';
import '../subscription/plus_gate.dart';
import '../vocabulary/word_match_screen.dart';
import 'quiz_screen.dart';
import 'study_screen.dart';

/// صفحة الدرس: مراحلو بالترتيب وحالة كل وحدة.
///
/// 1. القواعد: الشرح والتمارين ← (تمارين الدعم) ← اختبار القواعد.
/// 2. المفردات: الكلمات وتمارينها ← (تمارين الدعم) ← اختبار المفردات.
///
/// الدرس يكمل كي ينجح في الاختبارين.
class LessonScreen extends StatelessWidget {
  const LessonScreen({super.key, required this.lesson});

  final Lesson lesson;

  /// يفتح [lesson]، كان مترجم للغة الشرح (وإلا تنبيه، شوف
  /// [ensureTranslated]).
  static Future<void> open(BuildContext context, Lesson lesson) async {
    if (!ensurePlus(context, lesson.levelCode)) return;
    if (!ensureTranslated(context, lesson.id)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => LessonScreen(lesson: lesson)),
    );
  }

  /// يفتح [lesson] بلاصة الشاشة الحالية («الدرس التالي»).
  static void replaceWith(BuildContext context, Lesson lesson) {
    if (!ensurePlus(context, lesson.levelCode)) return;
    if (!ensureTranslated(context, lesson.id)) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => LessonScreen(lesson: lesson)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final progress = ProgressScope.of(context);
    final review = progress.needsReview(lesson);
    final done = progress.isCompleted(lesson) && !review;
    final next = progress.lessonAfter(lesson);
    final nextStatus = next == null ? null : progress.statusOf(next);

    return SecureScreen(
      child: Scaffold(
        appBar: SkillAppBar(
          closeTooltip: l10n.lessonClose,
          levelCode: lesson.levelCode,
          // العنوان الكامل في اللوحة تحت: هنا يتقصّ على الشاشات الصغار.
          title: Text(l10n.lessonNumber(progress.lessonNumber(lesson))),
        ),
        body: JourneyBackdrop(
          levelCode: lesson.levelCode,
          child: ListView(
            // تحت: مسافة أزرار الهاتف، باش آخر عنصر ما يتغطّاش.
            padding: EdgeInsets.only(
              bottom: 24 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              BrandPanel(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      lesson.title,
                      style: textTheme.headlineSmall?.copyWith(
                        color: AppColors.onDark,
                      ),
                    ),
                    GermanText(
                      lesson.titleGerman,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.rewardOnDark,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.pageHorizontal,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 16),
                    if (review)
                      _Banner(
                        key: const ValueKey('lesson-review-banner'),
                        icon: Icons.replay,
                        color: AppColors.reward,
                        background: AppColors.goldSoft,
                        text: l10n.lessonReviewBanner,
                      ),
                    if (done) ...[
                      _Banner(
                        key: const ValueKey('lesson-done-banner'),
                        icon: Icons.check_circle,
                        color: AppColors.done,
                        background: AppColors.doneSoft,
                        text: l10n.lessonDoneBanner,
                      ),
                      if (nextStatus == LessonStatus.unlocked) ...[
                        FilledButton(
                          key: const ValueKey('lesson-next'),
                          onPressed: () =>
                              LessonScreen.replaceWith(context, next!),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                          ),
                          child: Text(l10n.lessonNext),
                        ),
                        const SizedBox(height: 12),
                      ] else if (nextStatus == LessonStatus.tomorrow)
                        _Banner(
                          icon: Icons.bedtime_outlined,
                          color: AppColors.locked,
                          background: AppColors.lockedSurface,
                          text: l10n.lessonNextTomorrow,
                        ),
                    ],
                    for (final part in LessonPart.values)
                      _PartCard(lesson: lesson, part: part, progress: progress),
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

class _Banner extends StatelessWidget {
  const _Banner({
    super.key,
    required this.icon,
    required this.color,
    required this.background,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final Color background;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.tileAll,
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}

/// جزء من الدرس (القواعد ولا المفردات) بمراحلو.
class _PartCard extends StatelessWidget {
  const _PartCard({
    required this.lesson,
    required this.part,
    required this.progress,
  });

  final Lesson lesson;
  final LessonPart part;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final track = progress.track(lesson, part);
    final grammar = part == LessonPart.grammar;
    // المفردات تتفتح بعد النجاح في القواعد.
    final open = grammar || progress.track(lesson, LessonPart.grammar).passed;
    final quizCount = LessonExercises.quiz(
      lesson,
      part,
      0,
      context.l10n,
    ).length;
    final name = part.name;

    final String quizLabel;
    if (!open) {
      quizLabel = l10n.quizAfterGrammar;
    } else if (track.passed) {
      quizLabel = track.bestPercent == null
          ? l10n.quizPassed
          : l10n.quizPassedBest(track.bestPercent!);
    } else if (track.mustRestudy) {
      quizLabel = l10n.attemptsLeft(0, maxAttempts);
    } else if (track.supportPending) {
      quizLabel = l10n.quizSupportFirst(track.attemptsLeft, maxAttempts);
    } else if (!track.studied) {
      quizLabel = grammar
          ? l10n.quizAfterGrammarStudy
          : l10n.quizAfterVocabularyStudy;
    } else {
      quizLabel = l10n.quizInfo(
        l10n.countQuestions(quizCount),
        part.passPercent,
        track.attemptsLeft,
        maxAttempts,
      );
    }

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeading(
            title: grammar
                ? l10n.lessonPartGrammar
                : l10n.lessonPartVocabulary(
                    l10n.countWords(lesson.words.length),
                  ),
          ),
          const SizedBox(height: 10),
          if (track.mustRestudy)
            _Banner(
              key: ValueKey('restudy-$name'),
              icon: Icons.replay,
              color: AppColors.wrong,
              background: AppColors.wrongSoft,
              text: grammar
                  ? l10n.restudyGrammar(l10n.countAttemptsOblique(maxAttempts))
                  : l10n.restudyVocabulary(
                      l10n.countAttemptsOblique(maxAttempts),
                    ),
            ),
          _StageTile(
            key: ValueKey('stage-$name-study'),
            icon: grammar ? Icons.menu_book_outlined : Icons.translate,
            title: grammar ? l10n.stageGrammarStudy : l10n.stageVocabularyStudy,
            subtitle: grammar
                ? l10n.stageGrammarStudyInfo(
                    l10n.countExercises(lesson.exercises.length),
                  )
                : l10n.stageVocabularyStudyInfo,
            done: track.studied || track.passed,
            onTap: open
                ? () => StudyScreen.openStudy(context, lesson, part)
                : null,
          ),
          if (track.supportPending)
            _StageTile(
              key: ValueKey('stage-$name-support'),
              icon: Icons.fitness_center,
              title: l10n.stageSupport,
              subtitle: l10n.stageSupportInfo,
              highlight: true,
              onTap: () => StudyScreen.openSupport(context, lesson, part),
            ),
          _StageTile(
            key: ValueKey('stage-$name-quiz'),
            icon: Icons.quiz_outlined,
            title: grammar ? l10n.grammarQuiz : l10n.vocabularyQuiz,
            subtitle: quizLabel,
            done: track.passed,
            highlight: open && track.canTakeQuiz && !track.passed,
            onTap: open && track.canTakeQuiz
                ? () => QuizScreen.open(context, lesson, part)
                : null,
          ),
          // تمرين إضافي بلا نتيجة: يظهر بعد ما يتعلّم الكلمات.
          if (!grammar && open && (track.studied || track.passed))
            _StageTile(
              key: const ValueKey('stage-word-match'),
              icon: Icons.join_inner,
              title: l10n.wordMatchTitle,
              subtitle: l10n.wordMatchInfo,
              onTap: () => WordMatchScreen.open(context, lesson),
            ),
        ],
      ),
    );
  }
}

class _StageTile extends StatelessWidget {
  const _StageTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.done = false,
    this.highlight = false,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool done;
  final bool highlight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final enabled = onTap != null;
    final (Color bg, Color fg, IconData shown) = done
        ? (AppColors.doneSoft, AppColors.done, Icons.check)
        : !enabled
        ? (AppColors.neutralGray, AppColors.locked, Icons.lock_outline)
        : highlight
        ? (AppColors.primary, AppColors.white, icon)
        : (AppColors.primarySoft, AppColors.primary, icon);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AppCard(
        tone: enabled ? CardTone.white : CardTone.locked,
        padding: const EdgeInsets.all(14),
        onTap: onTap,
        child: Row(
          children: [
            IconBubble(icon: shown, background: bg, foreground: fg, size: 48),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.titleMedium?.copyWith(
                      color: enabled ? null : AppColors.locked,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: textTheme.bodySmall?.copyWith(
                      color: done
                          ? AppColors.done
                          : highlight
                          ? AppColors.primary
                          : AppColors.textSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            if (enabled) const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
