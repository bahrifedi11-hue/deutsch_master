import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/writing.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/step_layout.dart';
import 'writing_exercises.dart';

/// استمارة A1: خمس خانات ناقصة. التطبيق يصحّحها وحدو، كل وحدة بتفسيرها؛
/// المهمّة تكمل كي تصحّ الخانات الكل (يعاود الغالطين برك).
class WritingForm extends StatefulWidget {
  const WritingForm({
    super.key,
    required this.part,
    required this.unit,
    required this.onDone,
  });

  final WritingPart part;
  final WritingUnit unit;
  final ValueChanged<String> onDone;

  @override
  State<WritingForm> createState() => _WritingFormState();
}

class _WritingFormState extends State<WritingForm> {
  late final _texts = {
    for (final (i, f) in widget.unit.fields.indexed)
      if (!f.isGiven) i: TextEditingController(),
  };
  bool _checked = false;

  @override
  void dispose() {
    for (final t in _texts.values) {
      t.dispose();
    }
    super.dispose();
  }

  bool _right(int i) => widget.unit.fields[i].accepts(_texts[i]!.text);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final correct = _texts.keys.where(_right).length;
    final allRight = correct == _texts.length;
    final filled = _texts.values.every((t) => t.text.trim().isNotEmpty);
    return StepLayout(
      header: l10n.writingFillForm,
      bottom: StepButton(
        key: const ValueKey('writing-form-check'),
        label: !_checked
            ? l10n.check
            : allRight
            ? l10n.finish
            : l10n.writingFormRetry,
        onPressed: !filled
            ? null
            : () {
                FocusScope.of(context).unfocus();
                if (!_checked) {
                  setState(() => _checked = true);
                } else if (allRight) {
                  widget.onDone('');
                } else {
                  setState(() => _checked = false);
                }
              },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          WritingTaskCard(unit: widget.unit),
          if (_checked) ...[
            ResultBanner(
              good: allRight,
              text: l10n.writingFormResult(correct, _texts.length),
              textKey: const ValueKey('writing-form-result'),
            ),
            const SizedBox(height: 12),
          ],
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, f) in widget.unit.fields.indexed) ...[
                  GermanText(f.label, style: textTheme.titleMedium),
                  Text(f.translation, style: textTheme.bodySmall),
                  const SizedBox(height: 6),
                  if (f.given case final given?)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.lightGray,
                        borderRadius: AppRadius.tileAll,
                      ),
                      child: GermanText(given, style: textTheme.bodyLarge),
                    )
                  else
                    TextField(
                      key: ValueKey('writing-field-$i'),
                      controller: _texts[i],
                      enabled: !_checked || !_right(i),
                      readOnly: _checked,
                      onChanged: (_) => setState(() {}),
                      textDirection: TextDirection.ltr,
                      autocorrect: false,
                      enableSuggestions: false,
                      contextMenuBuilder: null,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.surface,
                        border: OutlineInputBorder(
                          borderRadius: AppRadius.tileAll,
                        ),
                      ),
                    ),
                  if (_checked && !f.isGiven) ...[
                    const SizedBox(height: 6),
                    WritingFeedback(
                      right: _right(i),
                      answer: f.answers.first,
                      explanation: f.explanation!,
                    ),
                  ],
                  const SizedBox(height: 14),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CardTitle(icon: Icons.checklist, title: l10n.writingChecklist),
                const SizedBox(height: 8),
                for (final c in widget.part.checklist)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: MixedText('•  $c', style: textTheme.bodyMedium),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
