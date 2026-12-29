import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../widgets/tab_page.dart';
import '../account/account_tile.dart';
import '../ai/ai_tiles.dart';
import '../motivation/motivation_cards.dart';
import '../onboarding/study_plan_tile.dart';
import '../placement/placement_cards.dart';
import '../subscription/paywall_screen.dart';
import 'about_screen.dart';
import 'language_tile.dart';
import 'name_tile.dart';
import 'notifications_tile.dart';

/// «حسابي»: إعدادات الطالب ونتائجه.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TabPage(
      title: context.l10n.navProfile,
      icon: Icons.person_outline,
      children: const [
        WeeklyReportCard(),
        SizedBox(height: 12),
        BadgesCard(),
        SizedBox(height: 12),
        MistakesTile(),
        SizedBox(height: 12),
        AccountTile(),
        SubscriptionTile(),
        NameTile(),
        SizedBox(height: 12),
        StudyPlanTile(),
        SizedBox(height: 12),
        NotificationsTile(),
        SizedBox(height: 12),
        AiConsentTile(),
        LanguageTile(),
        SizedBox(height: 12),
        PlacementTile(),
        SizedBox(height: 12),
        AboutTile(),
      ],
    );
  }
}
