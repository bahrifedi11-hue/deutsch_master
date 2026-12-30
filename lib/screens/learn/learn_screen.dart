import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:material_ui/material_ui.dart';

import '../../data/course.dart';
import '../../l10n/l10n.dart';
import '../../models/challenge.dart';
import '../../models/conversation.dart';
import '../../models/exam.dart';
import '../../models/journey.dart';
import '../../models/lesson.dart';
import '../../models/lesson_status.dart';
import '../../models/listening.dart';
import '../../models/writing.dart';
import '../../state/account_controller.dart';
import '../../state/progress_controller.dart';
import '../../state/subscription_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/daily_section.dart';
import '../../widgets/dev_tools_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';
import '../../widgets/tab_page.dart';
import '../../widgets/translation_gate.dart';
import '../ai/ai_tiles.dart';
import '../battle/battles_screen.dart';
import '../challenge/challenge_screen.dart';
import '../conversation/conversation_list_screen.dart';
import '../exams/exam_screen.dart';
import '../lesson/lesson_screen.dart';
import '../listening/listening_list_screen.dart';
import '../onboarding/onboarding_preview.dart';
import '../reading/reading_list_screen.dart';
import '../subscription/plus_gate.dart';
import '../vocabulary/vocabulary_screen.dart';
import '../writing/writing_list_screen.dart';
import '../../widgets/whole_words.dart';

/// تبويب «تعلّم»: المستويات المفتوحة بدروسها ومفرداتها وامتحاناتها
/// الشاملة، ومن بعدها المستويات المقفلة.
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = ProgressScope.of(context);

    return TabPage(
      title: context.l10n.navLearn,
      icon: Icons.menu_book,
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
    return DevToolsCard(
      rows: [
        DevToolRow(
          icon: Icons.settings_outlined,
          title: context.l10n.devModeTitle,
          subtitle: context.l10n.devModeSubtitle,
          trailing: Switch(
            key: const ValueKey('debug-developer-mode'),
            value: progress.developerMode,
            onChanged: (v) => progress.developerMode = v,
          ),
        ),
        DevToolRow(
          icon: Icons.done_all,
          title: context.l10n.devCompleteTitle(GermanText.isolate(code)),
          subtitle: context.l10n.devCompleteSubtitle,
          trailing: FilledButton(
            key: const ValueKey('debug-complete-lessons'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.black,
              disabledBackgroundColor: AppColors.onDarkFaint,
              disabledForegroundColor: AppColors.onDarkMuted,
            ),
            onPressed: done ? null : () => progress.completeAllLessons(code),
            child: Text(context.l10n.devComplete),
          ),
        ),
        DevToolRow(
          icon: Icons.person_add_alt_outlined,
          title: context.l10n.devPreviewTitle,
          subtitle: context.l10n.devPreviewSubtitle,
          trailing: FilledButton(
            key: const ValueKey('debug-onboarding'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.black,
            ),
            onPressed: () => OnboardingPreview.open(context),
            child: Text(context.l10n.devPreviewStart),
          ),
        ),
      ],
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
    final week = progress.levelWeek(level);

    return Column(
      key: ValueKey('level-${level.code}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        JourneyStageBanner(levelCode: level.code),
        const SizedBox(height: 16),
        Row(
          children: [
            Text(
              level.code,
              textDirection: TextDirection.ltr,
              style: textTheme.headlineMedium?.copyWith(
                color: AppColors.red,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(level.title, style: textTheme.headlineSmall)),
            if (lessons.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$done / ${lessons.length}',
                    textDirection: TextDirection.ltr,
                    style: textTheme.titleLarge,
                  ),
                  const SizedBox(height: 2),
                  SizedBox(
                    width: 56,
                    child: AppProgressBar(
                      value: done / lessons.length,
                      height: 4,
                    ),
                  ),
                ],
              ),
          ],
        ),
        const SizedBox(height: 4),
        Text(level.description, style: textTheme.bodySmall),
        if (week != null) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.flag, size: 18, color: AppColors.red),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  week <= level.targetWeeks
                      ? context.l10n.weekOf(week, level.targetWeeks)
                      : context.l10n.weekOver(
                          week,
                          context.l10n.countWeeks(level.targetWeeks),
                        ),
                  key: ValueKey('level-week-${level.code}'),
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.red,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          Text(
            progress.lessonsCompletedToday > 0
                ? context.l10n.dailyLimitDone(progress.lessonsCompletedToday)
                : context.l10n.dailyLimit,
            style: textTheme.bodySmall,
          ),
        ],
        const SizedBox(height: 16),
        if (!SubscriptionScope.isLevelOpen(context, level.code)) ...[
          PlusNeededCard.level(
            level.code,
            key: ValueKey('plus-needed-${level.code}'),
          ),
          const SizedBox(height: 12),
        ],
        if (lessons.isNotEmpty) ...[
          _VocabularyTile(level: level, progress: progress),
          const SizedBox(height: 12),
          if (level.readings.isNotEmpty) ...[
            _ReadingsTile(level: level, progress: progress),
            const SizedBox(height: 12),
          ],
          if (listeningLevels.contains(level.code)) ...[
            _ListeningTile(levelCode: level.code, progress: progress),
            const SizedBox(height: 12),
          ],
          if (conversationLevels.contains(level.code)) ...[
            _ConversationTile(levelCode: level.code, progress: progress),
            const SizedBox(height: 12),
          ],
          if (writingLevels.contains(level.code)) ...[
            _WritingTile(levelCode: level.code, progress: progress),
            const SizedBox(height: 12),
          ],
          if (challengeLevels.contains(level.code)) ...[
            _ChallengeTile(level: level, progress: progress),
            const SizedBox(height: 12),
            // بلا حسابات في النسخة هذي (release توّا): ما فماش معارك.
            if (AccountScope.maybeOf(context) case final account?
                when account.battles != null) ...[
              _BattleTile(
                levelCode: level.code,
                open: progress.battleQuarters(level.code).isNotEmpty,
                signedIn: account.user != null,
              ),
              const SizedBox(height: 12),
            ],
          ],
          AiLearnTiles(levelCode: level.code),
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
    return AppCard(
      key: ValueKey('vocab-${level.code}'),
      tone: CardTone.red,
      onTap: () => VocabularyScreen.open(context, level),
      child: Row(
        children: [
          const IconBubble(icon: Icons.style_outlined),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.skillVocabulary,
                  style: textTheme.titleMedium,
                ),
                Text(
                  context.l10n.vocabularyMastered(
                    progress.masteredCount(level),
                    context.l10n.countWordsOblique(level.words.length),
                  ),
                  style: textTheme.bodyMedium,
                ),
                Text(
                  due == 0
                      ? context.l10n.noReviewToday
                      : context.l10n.dailyReviewColon(
                          context.l10n.countCards(due),
                        ),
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
    return AppCard(
      key: ValueKey('readings-${level.code}'),
      tone: CardTone.gold,
      onTap: () => ReadingListScreen.open(context, level),
      child: Row(
        children: [
          const IconBubble(
            icon: Icons.menu_book_outlined,
            background: AppColors.gold,
            foreground: AppColors.black,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.skillReading, style: textTheme.titleMedium),
                Text(
                  context.l10n.readingsPassed(
                    progress.passedReadings(level),
                    context.l10n.countTextsOblique(readings.length),
                  ),
                  style: textTheme.bodyMedium,
                ),
                Text(
                  dailySummary(
                    context,
                    progress.dailyReadings(level),
                    title: (r) => GermanText.isolate(r.title),
                    lockedBy: (r) => readingLockedBy(context, r),
                    allDone: context.l10n.readingNoneNew,
                  ),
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
    );
  }
}

/// بطاقة المحادثة: المواضيع المكتملة والموضوع الجاي.
class _ChallengeTile extends StatelessWidget {
  const _ChallengeTile({required this.level, required this.progress});

  final LevelDefinition level;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final open = progress.openChallengeSets(level.code).isNotEmpty;
    final best = progress.bestChallenge(level.code);
    return AppCard(
      key: ValueKey('challenge-${level.code}'),
      tone: open ? CardTone.dark : CardTone.locked,
      onTap: open ? () => ChallengeScreen.open(context, level.code) : null,
      child: Row(
        children: [
          IconBubble(
            icon: open ? Icons.timer_outlined : Icons.lock_outline,
            background: open ? AppColors.gold : AppColors.neutralGray,
            foreground: open ? AppColors.black : AppColors.locked,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.challengeName,
                  style: textTheme.titleMedium?.copyWith(
                    color: open ? AppColors.onDark : AppColors.locked,
                  ),
                ),
                Text(
                  open
                      ? l10n.challengeSummary(
                          l10n.countQuestions(challengeQuestionCount),
                          l10n.countSeconds(challengeQuestionTime.inSeconds),
                        )
                      : l10n.challengeLocked(
                          l10n.countLessonsOblique(
                            challengeQuarterEnd(level.lessons.length, 1),
                          ),
                        ),
                  style: textTheme.bodyMedium?.copyWith(
                    color: open ? AppColors.onDark : AppColors.locked,
                  ),
                ),
                if (open && best != null)
                  Text(
                    l10n.challengeBest(best.points, challengeMaxPoints),
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.rewardOnDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),
          if (open) const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

/// بطاقة المعارك بين الطلبة، حذا التحدّي ضدّ الوقت.
class _BattleTile extends StatelessWidget {
  const _BattleTile({
    required this.levelCode,
    required this.open,
    required this.signedIn,
  });

  final String levelCode;

  /// كمّل دروس ربع على الأقل.
  final bool open;
  final bool signedIn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      key: ValueKey('battles-$levelCode'),
      tone: open ? CardTone.dark : CardTone.locked,
      onTap: open ? () => BattlesScreen.open(context, levelCode) : null,
      child: Row(
        children: [
          IconBubble(
            icon: open ? Icons.sports_kabaddi : Icons.lock_outline,
            background: open ? AppColors.red : AppColors.neutralGray,
            foreground: open ? AppColors.white : AppColors.locked,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.battleName,
                  style: textTheme.titleMedium?.copyWith(
                    color: open ? AppColors.onDark : AppColors.locked,
                  ),
                ),
                Text(
                  l10n.battleTileBody,
                  style: textTheme.bodyMedium?.copyWith(
                    color: open ? AppColors.onDark : AppColors.locked,
                  ),
                ),
                if (open && !signedIn)
                  Text(
                    l10n.battleSignIn,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.rewardOnDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),
          if (open) const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({required this.levelCode, required this.progress});

  final String levelCode;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final topics = progress.conversationsFor(levelCode);
    return AppCard(
      key: ValueKey('conversation-$levelCode'),
      tone: CardTone.dark,
      onTap: () => ConversationListScreen.open(context, levelCode),
      child: Row(
        children: [
          const IconBubble(icon: Icons.forum_outlined),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.conversationName,
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
                Text(
                  context.l10n.conversationDoneOf(
                    progress.conversationsDone(levelCode),
                    context.l10n.countTopicsOblique(topics.length),
                  ),
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
                Text(
                  dailySummary(
                    context,
                    progress.dailyConversations(levelCode),
                    title: (t) => progress.isTranslated(t.id) ? t.title : null,
                    allDone: context.l10n.conversationAllDone,
                  ),
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.rewardOnDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

class _ListeningTile extends StatelessWidget {
  const _ListeningTile({required this.levelCode, required this.progress});

  final String levelCode;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      key: ValueKey('listening-$levelCode'),
      tone: CardTone.dark,
      onTap: () => ListeningListScreen.open(context, levelCode),
      child: Row(
        children: [
          const IconBubble(icon: Icons.headphones_outlined),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.listeningName,
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
                Text(
                  l10n.conversationDoneOf(
                    progress.listeningDone(levelCode),
                    l10n.countExercisesOblique(
                      progress.listeningFor(levelCode).length,
                    ),
                  ),
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
                Text(
                  dailySummary(
                    context,
                    progress.dailyListening(levelCode),
                    title: (u) => progress.isTranslated(u.id) ? u.title : null,
                    allDone: l10n.listeningAllDone,
                  ),
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.rewardOnDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

class _WritingTile extends StatelessWidget {
  const _WritingTile({required this.levelCode, required this.progress});

  final String levelCode;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final units = [
      for (final p in progress.writingParts(levelCode)) ...p.units,
    ];
    return AppCard(
      key: ValueKey('writing-$levelCode'),
      tone: CardTone.dark,
      onTap: () => WritingListScreen.open(context, levelCode),
      child: Row(
        children: [
          const IconBubble(icon: Icons.edit_outlined),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.writingName,
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
                Text(
                  l10n.conversationDoneOf(
                    progress.writingDone(levelCode),
                    l10n.countTasksOblique(units.length),
                  ),
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
                Text(
                  dailySummary(
                    context,
                    progress.dailyWriting(levelCode),
                    title: (set) {
                      final (_, unit) = set.firstWhere(
                        (e) => !progress.isWritingDone(e.$2),
                        orElse: () => set.first,
                      );
                      return progress.isTranslated(unit.id) ? unit.title : null;
                    },
                    allDone: l10n.writingAllDone,
                  ),
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.rewardOnDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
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
    return AppCard(
      key: ValueKey('level-${level.code}'),
      tone: CardTone.locked,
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
                Text(
                  context.l10n.journeyStage(JourneyStage.of(level.code)),
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.locked,
                  ),
                ),
                if (previousCode != null)
                  Text(
                    context.l10n.levelUnlocksAfter(
                      GermanText.isolate(previousCode!),
                    ),
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.locked,
                    ),
                  ),
              ],
            ),
          ),
          Icon(
            Icons.lock_outline,
            color: AppColors.locked,
            semanticLabel: context.l10n.locked,
          ),
        ],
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

    return AppCard(
      key: ValueKey('level-exams-${level.code}'),
      tone: unlocked ? CardTone.white : CardTone.locked,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconBubble(
                icon: levelPassed
                    ? Icons.emoji_events_outlined
                    : unlocked
                    ? Icons.assignment_outlined
                    : Icons.lock_outline,
                // المستوى الناجح إنجاز: ذهبي.
                background: levelPassed
                    ? AppColors.gold
                    : unlocked
                    ? AppColors.red
                    : AppColors.neutralGray,
                foreground: levelPassed
                    ? AppColors.black
                    : unlocked
                    ? AppColors.white
                    : AppColors.locked,
                size: 40,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  context.l10n.levelExamsTitle,
                  style: textTheme.titleMedium?.copyWith(
                    color: unlocked ? null : AppColors.locked,
                  ),
                ),
              ),
              if (levelPassed)
                Text(
                  context.l10n.levelPassed,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.reward,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          if (!unlocked)
            Text(
              context.l10n.levelExamsLocked(done, level.lessons.length),
              style: textTheme.bodySmall?.copyWith(color: AppColors.locked),
            )
          else ...[
            Text(
              context.l10n.levelExamsRules(
                levelExamPassPercent,
                examPassPercent,
                levelAveragePercent,
                context.l10n.countAttempts(maxExamAttempts),
              ),
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            // الخانات بنفس العرض والطول، تعبّي البطاقة (موش ملصوقين في جهة).
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  Expanded(
                    child: _Stat(
                      key: const ValueKey('exams-passed'),
                      label: context.l10n.examsPassedLabel,
                      value: '${standing.passedCount} / ${standing.available}',
                    ),
                  ),
                  Expanded(
                    child: _Stat(
                      key: const ValueKey('exams-average'),
                      label: context.l10n.averageLabel,
                      value: average == null ? '—' : '$average%',
                      good: average != null && average >= levelAveragePercent,
                    ),
                  ),
                  if (attemptsLeft != null)
                    Expanded(
                      child: _Stat(
                        key: const ValueKey('exams-attempts'),
                        label: context.l10n.attemptsLeftLabel,
                        value: '$attemptsLeft / $maxExamAttempts',
                      ),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 10),
          for (final exam in level.levelExams)
            _LevelExamRow(
              levelCode: level.code,
              number: exam.number,
              exam: exam,
              progress: progress,
              unlocked: unlocked,
            ),
        ],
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
        color: AppColors.lightGray,
        borderRadius: AppRadius.tileAll,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            textDirection: TextDirection.ltr,
            style: textTheme.titleMedium?.copyWith(
              color: good ? AppColors.reward : AppColors.textPrimary,
            ),
          ),
          WholeWords(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// سطر امتحان شامل: جاهز / ناجح / مراجعة مطلوبة.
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
  final LevelExam exam;
  final ProgressController progress;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final exam = this.exam;
    final String label;
    Color color = AppColors.primary;
    var tappable = false;
    if (!unlocked) {
      label = context.l10n.locked;
      color = AppColors.locked;
    } else if (!progress.isTranslated(exam.id)) {
      label = context.l10n.inTranslation;
      color = AppColors.locked;
      tappable = true; // التنبيه «لم يُترجم بعد» في ExamScreen.open.
    } else {
      final best = progress.bestExamResult(exam.id);
      final review = progress.pendingReview(exam);
      tappable = progress.canTakeLevelExam(exam);
      if (progress.isExamPassed(exam)) {
        final percent = progress.bestExamPercent(exam);
        label = percent == null
            ? context.l10n.examPassedEarlierVersion
            : context.l10n.quizPassedBest(percent);
        color = AppColors.correct;
      } else if (review.isNotEmpty) {
        label = context.l10n.reviewFirst(
          review
              .map((l) => context.l10n.lessonNumber(progress.lessonNumber(l)))
              .join(context.l10n.listSeparator),
        );
        color = AppColors.wrong;
      } else {
        final left = progress.attemptsLeft(exam);
        label = best == null
            ? context.l10n.examReady(left, maxExamAttempts)
            : context.l10n.examLastAttempt(
                progress.examResult(exam.id)!.percent,
                left,
                maxExamAttempts,
              );
      }
    }

    return Material(
      key: ValueKey('level-exam-$levelCode-$number'),
      color: AppColors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: tappable ? () => ExamScreen.open(context, exam) : null,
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
    // الدرس اللي ما تترجمش للغة الشرح ما يتعرضش بنص لغة.
    final translated = ProgressScope.of(context).isTranslated(lesson.id);
    final locked =
        !translated ||
        status == LessonStatus.locked ||
        status == LessonStatus.tomorrow;
    final muted = locked ? AppColors.locked : null;

    final (
      IconData icon,
      Color iconBg,
      Color iconFg,
      String label,
      Color labelColor,
    ) = !translated
        ? (
            Icons.translate,
            AppColors.lockedSurface,
            AppColors.locked,
            context.l10n.inTranslation,
            AppColors.locked,
          )
        : review
        ? (
            Icons.replay,
            AppColors.gold,
            AppColors.black,
            context.l10n.lessonReviewNeeded,
            AppColors.wrong,
          )
        : switch (status) {
            LessonStatus.completed => (
              Icons.check,
              AppColors.doneSoft,
              AppColors.done,
              bestScore == null
                  ? context.l10n.lessonCompleted
                  : context.l10n.lessonCompletedScore(bestScore!),
              AppColors.done,
            ),
            LessonStatus.unlocked => (
              Icons.play_arrow_rounded,
              AppColors.primary,
              AppColors.white,
              context.l10n.lessonAvailable,
              AppColors.primary,
            ),
            LessonStatus.tomorrow => (
              Icons.bedtime_outlined,
              AppColors.lockedSurface,
              AppColors.locked,
              context.l10n.lessonTomorrow,
              AppColors.locked,
            ),
            LessonStatus.locked => (
              Icons.lock_outline,
              AppColors.lockedSurface,
              AppColors.locked,
              context.l10n.lessonLocked,
              AppColors.locked,
            ),
          };

    return AppCard(
      key: ValueKey('lesson-${lesson.id}'),
      tone: locked ? CardTone.locked : CardTone.white,
      onTap: !translated
          ? () => ensureTranslated(context, lesson.id)
          : locked
          ? null
          : () => LessonScreen.open(context, lesson),
      child: Row(
        children: [
          IconBubble(icon: icon, background: iconBg, foreground: iconFg),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.continueLesson(number, lesson.title),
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
    );
  }
}
