import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/daily_goal.dart';
import '../../models/motivation.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/brand.dart';
import '../../widgets/german_text.dart';
import '../../widgets/speak_button.dart';
import '../../widgets/tab_page.dart';
import '../conversation/conversation_list_screen.dart';
import '../listening/listening_list_screen.dart';
import '../motivation/mistakes_screen.dart';
import '../reading/reading_list_screen.dart';
import '../subscription/plus_gate.dart';
import '../vocabulary/review_screen.dart';
import '../writing/writing_list_screen.dart';

/// رأس الرئيسية: اللوغو، وصورة الحساب (أيقونة: ما عندناش صور)، والتحيّة
/// بالاسم كان كتبو، والمستوى الحالي.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.onProfile});

  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final level = progress.currentLevel;
    final name = progress.studentName;
    return BrandPanel(
      waveHeight: 54,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: BrandLogo(size: 22, onDark: true),
                ),
              ),
              const SizedBox(width: 12),
              IconButton(
                key: const ValueKey('home-avatar'),
                tooltip: l10n.navProfile,
                onPressed: onProfile,
                style: IconButton.styleFrom(
                  fixedSize: const Size.square(48),
                  backgroundColor: AppColors.blackRaised,
                  foregroundColor: AppColors.white,
                  side: const BorderSide(color: AppColors.gold, width: 2),
                ),
                icon: const Icon(Icons.person),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            name == null
                ? l10n.homeGreeting
                // الاسم ينجم يكون لاتيني وسط جملة عربية، ولا العكس.
                : l10n.homeGreetingNamed('\u2068$name\u2069'),
            key: const ValueKey('home-greeting'),
            style: textTheme.headlineMedium?.copyWith(color: AppColors.onDark),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              LevelCodeBadge(code: level.code, onDark: true),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  level.title,
                  key: const ValueKey('home-level'),
                  style: textTheme.bodyLarge?.copyWith(
                    color: AppColors.onDarkMuted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// هدف اليوم: الحوايج اللي كمّلها اليوم بالحق ([DailyGoal]). دقايق الخطة
/// كتيبة برك: التطبيق ما يقيسش الوقت.
class DailyGoalCard extends StatelessWidget {
  const DailyGoalCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final goal = progress.dailyGoal;
    final minutes = progress.studyPlan?.dailyMinutes;
    if (goal.items.isEmpty) return const SizedBox.shrink();
    return AppCard(
      key: const ValueKey('daily-goal'),
      child: Row(
        children: [
          ProgressRing(
            value: goal.doneCount / goal.items.length,
            child: Text(
              '${goal.doneCount}/${goal.items.length}',
              textDirection: TextDirection.ltr,
              textScaler: TextScaler.noScaling,
              style: textTheme.titleLarge,
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.dailyGoalTitle, style: textTheme.titleMedium),
                if (goal.isComplete)
                  Text(
                    l10n.dailyGoalAllDone,
                    key: const ValueKey('daily-goal-complete'),
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.reward,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                else if (minutes != null)
                  Text(
                    l10n.dailyGoalPlan(l10n.countMinutes(minutes)),
                    style: textTheme.bodySmall,
                  ),
                const SizedBox(height: 8),
                for (final (item, done) in goal.items)
                  _GoalRow(
                    key: ValueKey('daily-goal-${item.name}'),
                    label: switch (item) {
                      DailyGoalItem.lesson => l10n.dailyGoalLesson,
                      DailyGoalItem.review => l10n.dailyGoalReview,
                      DailyGoalItem.task => l10n.dailyGoalTask,
                    },
                    done: done,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalRow extends StatelessWidget {
  const _GoalRow({super.key, required this.label, required this.done});

  final String label;
  final bool done;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          done ? Icons.task_alt : Icons.radio_button_unchecked,
          size: 20,
          color: done ? AppColors.done : AppColors.locked,
          semanticLabel: done
              ? context.l10n.dailyGoalItemDone
              : context.l10n.dailyGoalItemOpen,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    ),
  );
}

/// مفردات اليوم: أوّل كلمة تستنّى المراجعة، وقدّاش من بطاقة.
class DailyVocabularyCard extends StatelessWidget {
  const DailyVocabularyCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final due = progress.nextReview;
    final word = due?.words.first;
    return AppCard(
      key: const ValueKey('home-vocabulary'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(
            icon: Icons.style_outlined,
            title: l10n.homeVocabularyTitle,
            subtitle: due == null
                ? null
                : l10n.dailyReviewColon(l10n.countCards(due.words.length)),
          ),
          const SizedBox(height: 12),
          if (due == null || word == null)
            Text(
              progress.learnedWordCount == 0
                  ? l10n.homeVocabularyEmpty
                  : l10n.noReviewToday,
              style: textTheme.bodyMedium,
            )
          else ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.goldSoft,
                borderRadius: AppRadius.tileAll,
              ),
              child: Row(
                children: [
                  // المعنى يتخبّى: يشوفو في المراجعة، بعد ما يتفكّر.
                  Expanded(
                    child: GermanText(
                      word.display,
                      key: const ValueKey('home-word'),
                      style: textTheme.headlineSmall,
                    ),
                  ),
                  SpeakButton(text: word.display),
                ],
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              key: const ValueKey('home-review'),
              onPressed: () => ReviewScreen.open(context, due.level),
              child: Text(
                l10n.homeVocabularyStart,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// تمارين مقترحة: مهامّ اليوم المفتوحة في مستواه، وأضعف مهارة في تقرير
/// الأسبوع تجي الأولى، ودفتر الأخطاء كان فيه حاجة. ما يظهر شي كان ما فماش.
class RecommendedExercises extends StatelessWidget {
  const RecommendedExercises({super.key});

  static const _shown = 3;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final progress = ProgressScope.of(context);
    final level = progress.currentLevel;
    final code = level.code;
    final mistakes = openMistakes(context).length;
    final weakest = progress.weeklyReport.weakestSkill;

    String? named(bool translated, String title) =>
        translated ? l10n.dailyTodayNamed(title) : null;

    final reading = progress.dailyReadings(level).today.firstOrNull;
    final listening = progress.dailyListening(code).today.firstOrNull;
    final conversation = progress.dailyConversations(code).today.firstOrNull;
    final writing = progress
        .dailyWriting(code)
        .today
        .firstOrNull
        ?.where((e) => !progress.isWritingDone(e.$2))
        .firstOrNull
        ?.$2;

    final items = <(Skill?, _Suggestion)>[
      if (mistakes > 0)
        (
          Skill.grammar,
          _Suggestion(
            id: 'mistakes',
            icon: Icons.edit_note,
            title: l10n.mistakesTitle,
            subtitle: l10n.mistakesToReview(l10n.countQuestions(mistakes)),
            onTap: () => MistakesScreen.open(context),
          ),
        ),
      if (listening != null)
        (
          Skill.listening,
          _Suggestion(
            id: 'listening',
            icon: Icons.headphones_outlined,
            title: l10n.listeningName,
            subtitle: named(
              progress.isTranslated(listening.id),
              listening.title,
            ),
            onTap: () => ListeningListScreen.open(context, code),
          ),
        ),
      if (reading != null)
        (
          Skill.reading,
          _Suggestion(
            id: 'reading',
            icon: Icons.menu_book_outlined,
            title: l10n.skillReading,
            subtitle: named(true, GermanText.isolate(reading.title)),
            onTap: () => ReadingListScreen.open(context, level),
          ),
        ),
      if (conversation != null)
        (
          null,
          _Suggestion(
            id: 'conversation',
            icon: Icons.forum_outlined,
            title: l10n.conversationName,
            subtitle: named(
              progress.isTranslated(conversation.id),
              conversation.title,
            ),
            onTap: () => ConversationListScreen.open(context, code),
          ),
        ),
      if (writing != null)
        (
          null,
          _Suggestion(
            id: 'writing',
            icon: Icons.edit_outlined,
            title: l10n.writingName,
            subtitle: named(progress.isTranslated(writing.id), writing.title),
            onTap: () => WritingListScreen.open(context, code),
          ),
        ),
    ];
    if (items.isEmpty) return const SizedBox.shrink();
    final sorted = [
      ...items.where((e) => weakest != null && e.$1 == weakest),
      ...items.where((e) => weakest == null || e.$1 != weakest),
    ];
    return Column(
      key: const ValueKey('home-recommended'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.section),
        SectionHeading(
          title: l10n.homeRecommendedTitle,
          subtitle: l10n.homeRecommendedSubtitle(GermanText.isolate(code)),
        ),
        const SizedBox(height: 14),
        for (final (i, (_, item)) in sorted.take(_shown).indexed) ...[
          if (i > 0) const SizedBox(height: 10),
          item,
        ],
      ],
    );
  }
}

class _Suggestion extends StatelessWidget {
  _Suggestion({
    required String id,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  }) : super(key: ValueKey('recommended-$id'));

  final IconData icon;
  final String title;

  /// null: المهمّة ما تترجمتش بعد.
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          IconBubble(
            icon: icon,
            background: AppColors.black,
            foreground: AppColors.gold,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.titleMedium),
                Text(
                  subtitle ?? context.l10n.inTranslation,
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
