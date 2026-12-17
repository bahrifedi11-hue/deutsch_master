import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/app_language.dart';
import '../state/progress_controller.dart';
import '../theme/app_colors.dart';

/// قائمة لغات الشرح (في البداية وفي «حسابي»). كل لغة باسمها بلغتها؛ اللي
/// ترجمتها ما كملتش مقفولة بـ«قريباً» بلغتها، كان في وضع المطوّر.
/// الاختيار يتحفظ ويتطبّق في الحين.
class LanguageOptions extends StatelessWidget {
  const LanguageOptions({super.key, this.onChanged});

  /// بعد ما الطالب يختار لغة.
  final ValueChanged<AppLanguage>? onChanged;

  @override
  Widget build(BuildContext context) {
    final progress = ProgressScope.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final language in AppLanguage.values) ...[
          _LanguageTile(
            language: language,
            selected: progress.language == language,
            enabled: language.available || progress.developerMode,
            onTap: () async {
              await progress.setLanguage(language);
              onChanged?.call(language);
            },
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.language,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final subtitle = language.available
        ? null
        : enabled
        ? context.l10n.languageInTranslation
        : language.comingSoon;
    return Material(
      key: ValueKey('language-${language.code}'),
      color: selected
          ? AppColors.primarySoft
          : enabled
          ? AppColors.surface
          : AppColors.lockedSurface,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: selected ? AppColors.primary : AppColors.divider,
          width: selected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        enabled: enabled,
        leading: Icon(
          enabled ? Icons.translate : Icons.lock_outline,
          color: enabled ? AppColors.primary : AppColors.locked,
        ),
        // الاسم بلغتو وباتجاهها («Français» LTR حتى في واجهة عربية).
        title: Text(
          language.nativeName,
          textDirection: language.direction,
        ),
        subtitle: subtitle == null
            ? null
            : Text(
                subtitle,
                textDirection: language.available || enabled
                    ? null
                    : language.direction,
              ),
        trailing: selected
            ? const Icon(Icons.check_circle, color: AppColors.primary)
            : null,
        onTap: enabled ? onTap : null,
      ),
    );
  }
}
