import 'package:material_ui/material_ui.dart';

import 'l10n/l10n.dart';
import 'screens/main_shell.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'state/progress_controller.dart';
import 'theme/app_theme.dart';

class DeutschMasterApp extends StatelessWidget {
  const DeutschMasterApp({super.key, required this.progress});

  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    return ProgressScope(
      controller: progress,
      child: MaterialApp(
        title: 'Deutsch Master',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        // العربية هي لغة الواجهة، فالاتجاه من اليمين لليسار تلقائياً.
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: appLocalizationsDelegates,
        home: const _Home(),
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
