import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../state/account_controller.dart';
import 'account_screen.dart';

/// «عندي حساب» في البداية: اللي عندو حساب يدخل ويرجعلو تقدّمو بلا أسئلة
/// وبلا اختبار. ما يظهرش كي الحسابات موش متاحة.
class HaveAccountButton extends StatelessWidget {
  const HaveAccountButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (AccountScope.maybeOf(context)?.sync == null) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: TextButton(
        key: const ValueKey('have-account'),
        onPressed: () => AccountScreen.open(context, restoring: true),
        child: Text(
          context.l10n.accountHaveProgress,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
