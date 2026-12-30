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
      onTap: () => _pick(context),
      child: CardTitle(
        icon: Icons.translate,
        title: l10n.languageTitle,
        subtitle: language.nativeName,
        trailing: Icon(
          Icons.edit_outlined,
          key: const ValueKey('language-change'),
          semanticLabel: l10n.languageChange,
        ),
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
