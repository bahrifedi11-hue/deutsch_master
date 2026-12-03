import 'package:material_ui/material_ui.dart';

import 'screens/main_shell.dart';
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
        title: 'DeutschMaster',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        // العربية هي لغة الواجهة، فالاتجاه من اليمين لليسار تلقائياً.
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: const MainShell(),
      ),
    );
  }
}
