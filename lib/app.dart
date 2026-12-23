import 'package:material_ui/material_ui.dart';

import 'l10n/l10n.dart';
import 'screens/main_shell.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'state/account_controller.dart';
import 'state/progress_controller.dart';
import 'theme/app_theme.dart';

class DeutschMasterApp extends StatelessWidget {
  const DeutschMasterApp({super.key, required this.progress, this.account});

  final ProgressController progress;

  /// null كان الحسابات موش متاحة: التطبيق يخدم كيف العادة.
  final AccountController? account;

  @override
  Widget build(BuildContext context) {
    return ProgressScope(
      controller: progress,
      // لغة الشرح تتبدّل من البداية ولا من «حسابي»: التطبيق يتعاود يتبنى.
      child: AccountScope(
        controller: account,
        child: ListenableBuilder(
          listenable: progress,
          builder: (context, _) => MaterialApp(
            title: 'Deutsch Master',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            // لغة الشرح المختارة؛ الاتجاه (RTL/LTR) يجي منها وحدو.
            locale: progress.language.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: const _Home(),
          ),
        ),
      ),
    );
  }
}

/// البداية (Onboarding) لطالب جديد، ومن بعد التبويبات.
class _Home extends StatelessWidget {
  const _Home();

  @override
  Widget build(BuildContext context) => ProgressScope.of(context).onboardingDone
      ? const MainShell()
      : const OnboardingScreen();
}
