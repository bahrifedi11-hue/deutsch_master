import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';

/// في الرئيسية: نفسّرو التذكيرات قبل ما نطلبو إذن الهاتف، بعد أوّل درس
/// ومرّة وحدة. نافذة النظام ما تظهرش كان ما وافقش هنا.
class NotificationsOfferCard extends StatelessWidget {
  const NotificationsOfferCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    return AppCard(
      key: const ValueKey('notifications-offer'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const IconBubble(icon: Icons.notifications_outlined),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.notificationsOfferTitle,
                  style: textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(l10n.notificationsOfferBody, style: textTheme.bodyMedium),
          const SizedBox(height: 12),
          OutlinedButton(
            key: const ValueKey('notifications-offer-accept'),
            onPressed: progress.requestReminderPermission,
            child: Text(
              l10n.notificationsOfferAccept,
              textAlign: TextAlign.center,
            ),
          ),
          TextButton(
            key: const ValueKey('notifications-offer-later'),
            onPressed: progress.dismissReminderOffer,
            style: TextButton.styleFrom(foregroundColor: AppColors.black),
            child: Text(l10n.notificationsOfferLater),
          ),
        ],
      ),
    );
  }
}
