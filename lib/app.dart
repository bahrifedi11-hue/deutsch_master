import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'l10n/l10n.dart';
import 'screens/main_shell.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/splash/splash_screen.dart';
import 'state/account_controller.dart';
import 'state/progress_controller.dart';
import 'state/subscription_controller.dart';
import 'theme/app_theme.dart';

class DeutschMasterApp extends StatelessWidget {
  const DeutschMasterApp({
    super.key,
    required this.progress,
    this.account,
    this.subscription,
    this.showSplash = false,
  });

  final ProgressController progress;

  /// null كان الحسابات موش متاحة: التطبيق يخدم كيف العادة.
  final AccountController? account;

  /// null = الاشتراك مطفي (`AppFeatures.subscription`): كل شي مجاني.
  final SubscriptionController? subscription;

  /// شاشة البداية المتحرّكة ( برك؛ التستات تبدا من التطبيق).
  final bool showSplash;

  @override
  Widget build(BuildContext context) {
    return ProgressScope(
      controller: progress,
      // لغة الشرح تتبدّل من البداية ولا من «حسابي»: التطبيق يتعاود يتبنى.
      child: AccountScope(
        controller: account,
        child: SubscriptionScope(
          controller: subscription,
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
              home: showSplash
                  ? SplashScreen(child: _Home(progress: progress))
                  : _Home(progress: progress),
            ),
          ),
        ),
      ),
    );
  }
}

/// البداية (Onboarding) لطالب جديد، ومن بعد التبويبات.
class _Home extends StatefulWidget {
  const _Home({required this.progress});

  final ProgressController progress;

  @override
  State<_Home> createState() => _HomeState();
}

class _HomeState extends State<_Home> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(widget.progress.refreshReminders());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ProgressScope.of(context).onboardingDone
      ? const MainShell()
      : const OnboardingScreen();
}
