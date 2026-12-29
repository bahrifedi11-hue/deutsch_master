import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../state/account_controller.dart';
import '../../state/progress_controller.dart';
import '../../state/subscription_controller.dart';
import '../../widgets/continue_card.dart';
import '../../widgets/journey_map.dart';
import '../../widgets/tab_page.dart';
import '../account/account_offer_card.dart';
import '../exams/exam_screen.dart';
import '../leaderboard/leaderboard_tile.dart';
import '../lesson/lesson_screen.dart';
import '../main_shell.dart';
import '../motivation/motivation_cards.dart';
import '../placement/placement_cards.dart';
import 'home_cards.dart';
import 'notifications_offer_card.dart';
import '../../models/journey.dart';
import '../../widgets/cheer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = ProgressScope.of(context);
    final next = progress.nextLesson;
    final exam = progress.pendingLevelExam;
    final id = next?.lesson.id ?? exam?.id;
    final level = next?.lesson.levelCode ?? exam?.levelCode;

    return TabPage(
      header: HomeHeader(onProfile: () => MainShell.openProfile(context)),
      children: [
        const MotivationBar(),
        if (progress.activeToday && progress.streak >= 2) ...[
          const SizedBox(height: 12),
          CheerBanner(
            levelCode: progress.currentLevel.code,
            kind: CheerKind.streak,
            seed: progress.streak,
          ),
        ],
        const SizedBox(height: 16),
        if (PlacementOfferCard.shouldShow(progress)) ...[
          const PlacementOfferCard(),
          const SizedBox(height: 16),
        ],
        ContinueCard(
          next: next,
          pendingExam: exam,
          translated: id == null || progress.isTranslated(id),
          needsPlus:
              level != null && !SubscriptionScope.isLevelOpen(context, level),
          onContinue: next != null
              ? (next.availableToday
                    ? () => LessonScreen.open(context, next.lesson)
                    : null)
              : exam != null
              ? () => ExamScreen.open(context, exam)
              : null,
        ),
        // اقتراح واحد في المرّة: التذكيرات، ومن بعد الحساب.
        if (progress.offersReminders) ...[
          const SizedBox(height: 16),
          const NotificationsOfferCard(),
        ] else if (AccountOfferCard.shouldShow(
          AccountScope.maybeOf(context),
          progress,
        )) ...[
          const SizedBox(height: 16),
          const AccountOfferCard(),
        ],
        const SizedBox(height: 24),
        SectionHeading(
          title: context.l10n.homeLevelMapTitle,
          subtitle: context.l10n.homeLevelMapSubtitle,
          icon: Icons.map_outlined,
        ),
        const SizedBox(height: 14),
        JourneyMap(
          levels: progress.levels,
          current: progress.currentLevel.code,
        ),
        const SizedBox(height: 8),
        const DailyGoalCard(),
        const SizedBox(height: 16),
        const DailyVocabularyCard(),
        const RecommendedExercises(),
        if (AccountScope.maybeOf(context)?.leaderboard != null) ...[
          const SizedBox(height: 16),
          const LeaderboardTile(),
        ],
      ],
    );
  }
}
