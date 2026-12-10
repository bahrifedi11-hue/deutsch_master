import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'services/licenses.dart';
import 'services/reminders.dart';
import 'state/progress_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerLicenses();
  final progress = await ProgressController.load();
  progress.reminders = LocalReminders();
  unawaited(progress.rescheduleReminders());
  runApp(DeutschMasterApp(progress: progress));
}
