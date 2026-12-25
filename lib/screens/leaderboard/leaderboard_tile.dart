import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import 'leaderboard_screen.dart';

/// في الرئيسية: باب الترتيب. ما يقرا حتى حاجة من الخادم (القراءات محدودة في
/// خطة Spark): الترتيب يتحمّل كي تتحلّ الشاشة.
class LeaderboardTile extends StatelessWidget {
  const LeaderboardTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      key: const ValueKey('leaderboard-tile'),
      tone: CardTone.dark,
      onTap: () => LeaderboardScreen.open(context),
      child: Row(
        children: [
          const IconBubble(
            icon: Icons.emoji_events,
            background: AppColors.gold,
            foreground: AppColors.black,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.leaderboardTitle,
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
                Text(
                  l10n.leaderboardTileBody,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.onDarkMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.arrow_forward,
            color: AppColors.gold,
            semanticLabel: l10n.leaderboardOpen,
          ),
        ],
      ),
    );
  }
}
