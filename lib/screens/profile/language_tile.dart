import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../state/progress_controller.dart';
import '../../widgets/app_card.dart';
import '../../widgets/language_options.dart';

/// في «حسابي»: لغة الشرح الحالية وزرّ التبديل.
class LanguageTile extends StatelessWidget {
  const LanguageTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = ProgressScope.of(context).language;
    return AppCard(
      key: const ValueKey('language-tile'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(icon: Icons.translate, title: l10n.languageTitle),
          const SizedBox(height: 10),
          Text(
            language.nativeName,
            textDirection: language.direction,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              key: const ValueKey('language-change'),
              onPressed: () => _pick(context),
              icon: const Icon(Icons.edit_outlined),
              label: Text(l10n.languageChange),
            ),
          ),
        ],
      ),
    );
  }

  static Future<void> _pick(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheet) => SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              sheet.l10n.languageQuestion,
              style: Theme.of(sheet).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            LanguageOptions(onChanged: (_) => Navigator.of(sheet).pop()),
          ],
        ),
      ),
    ),
  );
}
