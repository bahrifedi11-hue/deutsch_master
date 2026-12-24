import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../state/account_controller.dart';
import '../../widgets/app_card.dart';
import 'account_screen.dart';
import 'sync_card.dart';

/// في «حسابي»: الدخول للحساب ولا إدارتو. ما يظهرش كان الحسابات موش متاحة.
class AccountTile extends StatelessWidget {
  const AccountTile({super.key});

  @override
  Widget build(BuildContext context) {
    final account = AccountScope.maybeOf(context);
    if (account == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final user = account.user;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: AppCard(
        key: const ValueKey('account-tile'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CardTitle(
              icon: Icons.account_circle_outlined,
              title: l10n.accountTitle,
            ),
            const SizedBox(height: 10),
            if (user == null)
              Text(l10n.accountOptional, style: textTheme.bodyMedium)
            else ...[
              Text(
                user.email,
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.start,
                style: textTheme.bodyLarge,
              ),
              if (account.sync case final sync?) ...[
                const SizedBox(height: 8),
                SyncStatusLine(sync: sync),
              ],
            ],
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                key: const ValueKey('account-open'),
                onPressed: () => AccountScreen.open(context),
                icon: Icon(
                  user == null ? Icons.login : Icons.manage_accounts_outlined,
                ),
                label: Text(
                  user == null ? l10n.accountSignInOrUp : l10n.accountManage,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
