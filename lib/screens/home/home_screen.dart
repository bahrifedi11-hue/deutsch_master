import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../state/account_controller.dart';
import '../../state/progress_controller.dart';
import '../../state/subscription_controller.dart';
import '../../widgets/brand.dart';
import '../../widgets/continue_card.dart';
import '../../widgets/level_map.dart';
import '../../widgets/tab_page.dart';
import '../account/account_offer_card.dart';
import '../exams/exam_screen.dart';
import '../leaderboard/leaderboard_tile.dart';
import '../lesson/lesson_screen.dart';
import '../motivation/motivation_cards.dart';
import '../placement/placement_cards.dart';
import 'notifications_offer_card.dart';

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
      header: const BrandPanel(
        child: Center(child: BrandLogo(size: 28, onDark: true)),
      ),
      children: [
        const MotivationBar(),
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
        if (AccountScope.maybeOf(context)?.leaderboard != null) ...[
          const SizedBox(height: 16),
          const LeaderboardTile(),
        ],
        const SizedBox(height: 32),
        SectionHeading(
          title: context.l10n.homeLevelMapTitle,
          subtitle: context.l10n.homeLevelMapSubtitle,
          icon: Icons.map_outlined,
        ),
        const SizedBox(height: 14),
        LevelMap(levels: progress.levels),
      ],
    );
  }
}
