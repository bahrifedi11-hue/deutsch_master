import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../state/progress_controller.dart';

/// الدرس ولا الامتحان [id] مترجم للغة الشرح. وإلا يورّي تنبيه «لم يُترجم
/// بعد» ويرجّع false: المحتوى ما يتعرضش بنص لغة.
bool ensureTranslated(BuildContext context, String id) {
  if (ProgressScope.of(context).isTranslated(id)) return true;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(context.l10n.contentNotTranslated)));
  return false;
}
