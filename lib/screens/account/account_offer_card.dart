import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../state/account_controller.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import 'account_screen.dart';

/// في الرئيسية: اقتراح الحساب بعد أوّل درس، مرّة وحدة («لاحقاً» تنحّيه).
class AccountOfferCard extends StatelessWidget {
  const AccountOfferCard({super.key});

  static bool shouldShow(
    AccountController? account,
    ProgressController progress,
  ) =>
      account != null &&
      account.sync != null &&
      account.user == null &&
      progress.offersAccount;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      key: const ValueKey('account-offer'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const IconBubble(icon: Icons.cloud_outlined),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.accountOfferTitle,
                  style: textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(l10n.accountOfferBody, style: textTheme.bodyMedium),
          const SizedBox(height: 12),
          OutlinedButton(
            key: const ValueKey('account-offer-open'),
            onPressed: () => AccountScreen.open(context),
            child: Text(l10n.accountSignInOrUp, textAlign: TextAlign.center),
          ),
          TextButton(
            key: const ValueKey('account-offer-later'),
            onPressed: ProgressScope.of(context).dismissAccountOffer,
            style: TextButton.styleFrom(foregroundColor: AppColors.black),
            child: Text(l10n.accountOfferLater),
          ),
        ],
      ),
    );
  }
}
