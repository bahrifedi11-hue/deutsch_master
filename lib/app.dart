import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'l10n/l10n.dart';
import 'screens/comeback/comeback_screen.dart';
import 'screens/main_shell.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/placement/placement_screen.dart';
import 'screens/splash/splash_screen.dart';
import 'services/screen_guard.dart';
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
    this.navigatorKey,
    this.onSetupDone,
  });

  final ProgressController progress;

  /// null كان الحسابات موش متاحة: التطبيق يخدم كيف العادة.
  final AccountController? account;

  /// null = الاشتراك مطفي (`AppFeatures.subscription`): كل شي مجاني.
  final SubscriptionController? subscription;

  /// شاشة البداية المتحرّكة ( برك؛ التستات تبدا من التطبيق).
  final bool showSplash;

  final GlobalKey<NavigatorState>? navigatorKey;

  /// تجربة البداية (`OnboardingPreview`): كي توفى، هذا بلاصة التبويبات.
  final VoidCallback? onSetupDone;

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
              navigatorKey: navigatorKey,
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              // لغة الشرح المختارة؛ الاتجاه (RTL/LTR) يجي منها وحدو.
              locale: progress.language.locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              // الحركات مطفية من «حسابي»: كيف «تقليل الحركة» في الهاتف
              // (`AppMotion.of`).
              builder: (context, child) {
                final media = MediaQuery.of(context);
                return MediaQuery(
                  data: media.copyWith(
                    disableAnimations:
                        media.disableAnimations || !progress.motionEnabled,
                  ),
                  child: child!,
                );
              },
              home: showSplash
                  ? SplashScreen(
                      mode: !progress.introEnabled
                          ? SplashMode.off
                          : progress.introSeen
                          ? SplashMode.short
                          : SplashMode.full,
                      onFinished: progress.markIntroSeen,
                      child: _Home(
                        progress: progress,
                        onSetupDone: onSetupDone,
                      ),
                    )
                  : _Home(progress: progress, onSetupDone: onSetupDone),
            ),
          ),
        ),
      ),
    );
  }
}

/// البداية (Onboarding) لطالب جديد، ومن بعد اختبار تحديد المستوى (إجباري)،
/// ومن بعد التبويبات. بعد غياب: امتحان الرجوع قبل التبويبات.
class _Home extends StatefulWidget {
  const _Home({required this.progress, this.onSetupDone});

  final ProgressController progress;
  final VoidCallback? onSetupDone;

  @override
  State<_Home> createState() => _HomeState();
}

class _HomeState extends State<_Home> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  /// بدا الاختبار: الشاشة تقعد حتى يكمّل النتيجة، حتى كي التقدّم يتبدّل
  /// تحتها (التسجيل، المزامنة).
  bool _inPlacement = false;
  int? _comebackDays;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(widget.progress.refreshReminders());
      // التطبيق قعد في الخلفية أيام: امتحان الرجوع قبل أي شاشة مفتوحة.
      if (_comebackDays == null && widget.progress.comebackDays != null) {
        Navigator.of(context).popUntil((route) => route.isFirst);
        setState(() {});
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = ProgressScope.of(context);
    if (!progress.onboardingDone) return const OnboardingScreen();
    if (_inPlacement || progress.placementRequired) {
      return SecureScreen(
        child: PlacementScreen(
          onStarted: () => _inPlacement = true,
          onDone: () => setState(() => _inPlacement = false),
        ),
      );
    }
    if (widget.onSetupDone case final done?) {
      WidgetsBinding.instance.addPostFrameCallback((_) => done());
      return const Scaffold();
    }
    final days = _comebackDays ?? progress.comebackDays;
    // مستوى يحتاج اشتراك مسكّر: ما نسألوش من دروسو.
    if (days != null &&
        (_comebackDays != null ||
            SubscriptionScope.isLevelOpen(
              context,
              progress.comebackLessons.first.levelCode,
            ))) {
      return ComebackScreen(
        days: days,
        onStarted: () => _comebackDays = days,
        onDone: () => setState(() => _comebackDays = null),
      );
    }
    return const MainShell();
  }
}
