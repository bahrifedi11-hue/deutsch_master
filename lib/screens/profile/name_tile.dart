import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/journey.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';

/// خانة الاسم (في البداية وفي «حسابي»): اختيارية، وتقول اللي الاسم يقعد على
/// الهاتف.
class StudentNameField extends StatelessWidget {
  const StudentNameField({
    super.key,
    required this.controller,
    this.autofocus = false,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final bool autofocus;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextField(
      key: const ValueKey('student-name'),
      controller: controller,
      autofocus: autofocus,
      maxLength: ProgressController.maxNameLength,
      textCapitalization: TextCapitalization.words,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => onSubmitted?.call(),
      decoration: InputDecoration(
        // عنوان طويل على شاشة صغيرة يصغر، ما يتقصّش بـ«…».
        label: FittedBox(fit: BoxFit.scaleDown, child: Text(l10n.nameLabel)),
        helperText: l10n.nameNote,
        helperMaxLines: 3,
        counterText: '',
        prefixIcon: const Icon(Icons.person_outline),
      ),
    );
  }
}

/// فوق «حسابي»: بطاقة الطالب السوداء: الاسم (وتعديلو بضغطة)، المستوى،
/// والمرحلة في الرحلة.
class NameTile extends StatelessWidget {
  const NameTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final name = progress.studentName;
    final level = progress.currentLevel.code;
    final muted = textTheme.bodySmall?.copyWith(color: AppColors.onDarkMuted);
    return AppCard(
      key: const ValueKey('name-tile'),
      tone: CardTone.dark,
      onTap: () => _edit(context),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.blackRaised,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.gold, width: 2),
            ),
            child: const Icon(Icons.person, color: AppColors.white, size: 32),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.nameTitle, style: muted),
                Text(
                  name ?? l10n.nameEmpty,
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    LevelCodeBadge(code: level, onDark: true),
                    Text(
                      l10n.journeyStage(JourneyStage.of(level)),
                      style: muted,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.edit_outlined, semanticLabel: l10n.nameEdit),
        ],
      ),
    );
  }

  static Future<void> _edit(BuildContext context) async {
    final progress = ProgressScope.of(context);
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _NameDialog(name: progress.studentName ?? ''),
    );
    if (name != null) await progress.setStudentName(name);
  }
}

class _NameDialog extends StatefulWidget {
  const _NameDialog({required this.name});

  final String name;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final _controller = TextEditingController(text: widget.name);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() => Navigator.of(context).pop(_controller.text);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.nameEdit),
      content: StudentNameField(
        controller: _controller,
        autofocus: true,
        onSubmitted: _save,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const ValueKey('name-save'),
          onPressed: _save,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
