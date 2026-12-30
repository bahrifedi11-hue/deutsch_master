import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'german_text.dart';

/// خيار جواب ألماني: أسود كي يتختار، وبعد التصحيح ذهبي ✓ ولا أحمر ✗.
class AnswerOption extends StatelessWidget {
  const AnswerOption({
    super.key,
    required this.label,
    required this.selected,
    required this.state,
    required this.onTap,
  });

  final String label;
  final bool selected;

  /// true: الجواب الصحيح، false: اختيار غالط، null: عادي.
  final bool? state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      true => AppColors.correct,
      false => AppColors.wrong,
      null => selected ? AppColors.selected : AppColors.divider,
    };
    final fill = switch (state) {
      true => AppColors.correctSoft,
      false => AppColors.wrongSoft,
      null => selected ? AppColors.selectedSoft : AppColors.surface,
    };
    return Material(
      color: fill,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: color,
          width: selected || state != null ? 2 : 1.5,
        ),
        borderRadius: AppRadius.tileAll,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            // الخيارات ألمانية: من اليسار لليمين كيف ورقة الامتحان.
            textDirection: TextDirection.ltr,
            children: [
              Expanded(
                child: GermanText(
                  label,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              if (state case final right?) ...[
                const SizedBox(width: 8),
                Icon(
                  right ? Icons.check_circle : Icons.cancel,
                  size: 22,
                  color: color,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
