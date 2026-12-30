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
import 'effects_card.dart';
import 'language_tile.dart';
import 'name_tile.dart';
import 'notifications_tile.dart';

/// «حسابي»: بطاقة الطالب والحساب، الخطة والمستوى، ومن بعد الإعدادات.
/// النتائج في «تقدّمي».
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TabPage(
      title: context.l10n.navProfile,
      icon: Icons.person_outline,
      children: [
        const NameTile(),
        const SizedBox(height: 12),
        const AccountTile(),
        const SubscriptionTile(),
        const SizedBox(height: 12),
        SectionHeading(title: context.l10n.profilePlanTitle),
        const SizedBox(height: 12),
        const StudyPlanTile(),
        const SizedBox(height: 12),
        const PlacementTile(),
        const SizedBox(height: 24),
        SectionHeading(title: context.l10n.settingsTitle),
        const SizedBox(height: 12),
        const NotificationsTile(),
        const SizedBox(height: 12),
        const LanguageTile(),
        const SizedBox(height: 12),
        const EffectsCard(),
        const SizedBox(height: 12),
        const AiConsentTile(),
        const AboutTile(),
        if (kDebugMode) ...const [SizedBox(height: 12), ComebackDevCard()],
      ],
    );
  }
}
