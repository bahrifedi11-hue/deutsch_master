import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../widgets/tab_page.dart';
import '../account/account_tile.dart';
import '../ai/ai_tiles.dart';
import '../comeback/comeback_dev_card.dart';
import '../onboarding/study_plan_tile.dart';
import '../placement/placement_cards.dart';
import '../subscription/paywall_screen.dart';
import 'about_screen.dart';
import 'intro_tile.dart';
import 'sound_tile.dart';
import 'language_tile.dart';
import 'name_tile.dart';
import 'notifications_tile.dart';

/// «حسابي»: الاسم، الحساب، الخطة، والإعدادات. النتائج في «تقدّمي».
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TabPage(
      title: context.l10n.navProfile,
      icon: Icons.person_outline,
      children: const [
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
        IntroTile(),
        SizedBox(height: 12),
        SoundTile(),
        SizedBox(height: 12),
        PlacementTile(),
        SizedBox(height: 12),
        AboutTile(),
        if (kDebugMode) ...[SizedBox(height: 12), ComebackDevCard()],
      ],
    );
  }
}
