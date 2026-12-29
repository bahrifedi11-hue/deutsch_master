import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'app_features.dart';
import 'services/app_check.dart';
import 'services/device_clock.dart';
import 'services/firebase_auth_service.dart';
import 'services/firebase_config.dart';
import 'services/firestore_backend.dart';
import 'services/firestore_battles.dart';
import 'services/firestore_leaderboard.dart';
import 'services/functions_ai.dart';
import 'services/licenses.dart';
import 'services/reminders.dart';
import 'services/subscription_service.dart';
import 'state/account_controller.dart';
import 'state/progress_controller.dart';
import 'state/subscription_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerLicenses();
  final progress = await ProgressController.load();
  progress
    ..reminders = LocalReminders()
    ..deviceClock = const PlatformDeviceClock();
  unawaited(progress.refreshReminders());
  // الحساب اختياري: كان Firebase ما خدمش ولا بطى، التطبيق يبدا بلا حسابات.
  final auth = await FirebaseAuthService.start(FirebaseConfig.current)
      .timeout(const Duration(seconds: 3), onTimeout: () => null);
  // قبل أوّل طلب لـ Firestore ولا الدوال.
  if (auth != null && AppFeatures.ai) {
    await startAppCheck().timeout(const Duration(seconds: 2), onTimeout: () {});
  }
  runApp(
    DeutschMasterApp(
      progress: progress,
      showSplash: true,
      account: auth == null
          ? null
          : AccountController(
              auth,
              progress: progress,
              // الأوّل: هو اللي يحطّ إعدادات Firestore.
              backend: FirestoreBackend(),
              leaderboard: FirestoreLeaderboard(),
              battles: FirestoreBattles(),
              ai: AppFeatures.ai ? FunctionsAi() : null,
            ),
      subscription: AppFeatures.subscription
          ? SubscriptionController(const NoSubscriptions())
          : null,
    ),
  );
}
