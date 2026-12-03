import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'state/progress_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final progress = await ProgressController.load();
  runApp(DeutschMasterApp(progress: progress));
}
