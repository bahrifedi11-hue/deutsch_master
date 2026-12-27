import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/leaderboard.dart';
import '../../state/account_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import 'leaderboard_screen.dart';

/// في الرئيسية: باب الترتيب، و«طالب 4821 فاتك، ارجع!». الترتيب نفسو يتحمّل
/// كي تتحلّ الشاشة برك (القراءات محدودة في خطة Spark).
class LeaderboardTile extends StatelessWidget {
  const LeaderboardTile({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AccountScope.maybeOf(context)?.leaderboard;
    if (controller == null) return _tile(context, null);
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => _tile(context, controller.overtakenBy),
    );
  }

  Widget _tile(BuildContext context, LeaderboardEntry? overtakenBy) {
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
                  overtakenBy == null
                      ? l10n.leaderboardTileBody
                      : l10n.leaderboardOvertaken(
                          leaderboardName(
                            l10n,
                            overtakenBy.uid,
                            overtakenBy.name,
                          ),
                        ),
                  key: const ValueKey('leaderboard-tile-body'),
                  style: textTheme.bodySmall?.copyWith(
                    color: overtakenBy == null
                        ? AppColors.onDarkMuted
                        : AppColors.rewardOnDark,
                    fontWeight: overtakenBy == null ? null : FontWeight.w700,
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
