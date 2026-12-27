import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/speak_button.dart';
import '../../widgets/step_layout.dart';

/// المطلوب بالألماني كيف في الامتحان، والترجمة بزرّ.
class WritingTaskCard extends StatefulWidget {
  const WritingTaskCard({super.key, required this.unit});

  final WritingUnit unit;

  @override
  State<WritingTaskCard> createState() => _WritingTaskCardState();
}

class _WritingTaskCardState extends State<WritingTaskCard> {
  bool _translation = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final unit = widget.unit;
    List<Widget> phrase(Phrase p, {bool point = false}) => [
      GermanText(
        point ? '•  ${p.german}' : p.german,
        style: textTheme.bodyLarge?.copyWith(height: 1.5),
      ),
      if (_translation) MixedText(p.translation, style: textTheme.bodyMedium),
      const SizedBox(height: 10),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GermanText(unit.titleGerman, style: textTheme.titleLarge),
              const SizedBox(height: 10),
              ...phrase(unit.situation),
              if (unit.quote case final quote?) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.lightGray,
                    borderRadius: AppRadius.tileAll,
                  ),
                  child: GermanText(quote, style: textTheme.bodyLarge),
                ),
                const SizedBox(height: 12),
              ],
              for (final p in unit.points) ...phrase(p, point: true),
            ],
          ),
        ),
        SwitchListTile(
          key: const ValueKey('writing-translation'),
          contentPadding: EdgeInsets.zero,
          title: Text(context.l10n.conversationShowTranslation),
          value: _translation,
          onChanged: (v) => setState(() => _translation = v),
        ),
      ],
    );
  }
}

/// النص النموذجي كامل، بالصوت، وترجمتو كي تكون.
class WritingModelCard extends StatefulWidget {
  const WritingModelCard({super.key, required this.unit});

  final WritingUnit unit;

  @override
  State<WritingModelCard> createState() => _WritingModelCardState();
}

class _WritingModelCardState extends State<WritingModelCard> {
  bool _translation = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final unit = widget.unit;
    return AppCard(
      key: const ValueKey('writing-model-text'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SpeakButton(text: unit.modelText.replaceAll('\n', ' ')),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.countWords(countWords(unit.modelText)),
                  style: textTheme.bodySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          for (final p in unit.model) ...[
            GermanText(p, style: textTheme.bodyLarge?.copyWith(height: 1.5)),
            const SizedBox(height: 10),
          ],
          if (unit.modelTranslation case final translation?) ...[
            if (_translation)
              Text(translation, style: textTheme.bodyMedium)
            else
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  key: const ValueKey('writing-model-translation'),
                  onPressed: () => setState(() => _translation = true),
                  child: Text(l10n.conversationShowTranslation),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

/// رسالة ناقصة: كل فراغ يختار كلمتو، ومن بعد «تحقّق» التفسير متاع كل واحد.
class WritingGapsView extends StatefulWidget {
  const WritingGapsView({
    super.key,
    required this.unit,
    required this.header,
    required this.onDone,
  });

  final WritingUnit unit;
  final String header;
  final VoidCallback onDone;

  @override
  State<WritingGapsView> createState() => _WritingGapsViewState();
}

class _WritingGapsViewState extends State<WritingGapsView> {
  late final _options = [
    for (final g in widget.unit.gaps) [...g.options]..shuffle(Random()),
  ];
  late final List<String?> _chosen = [for (final _ in widget.unit.gaps) null];
  bool _checked = false;

  bool _right(int i) => _chosen[i] == widget.unit.gaps[i].answer;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final gaps = widget.unit.gaps;
    final pieces = widget.unit.message!.split(FillBlankExercise.blank);
    Color color(int i) => !_checked
        ? AppColors.selected
        : _right(i)
        ? AppColors.correct
        : AppColors.wrong;
    return StepLayout(
      header: widget.header,
      bottom: StepButton(
        label: _checked ? l10n.proceed : l10n.check,
        onPressed: _chosen.contains(null)
            ? null
            : _checked
            ? widget.onDone
            : () => setState(() => _checked = true),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.writingGapsPrompt, style: textTheme.titleLarge),
          const SizedBox(height: 14),
          AppCard(
            child: GermanText.rich(
              TextSpan(
                children: [
                  for (final (i, piece) in pieces.indexed) ...[
                    TextSpan(text: piece),
                    if (i < gaps.length)
                      TextSpan(
                        text: '(${i + 1}) ${_chosen[i] ?? '_____'}',
                        style: TextStyle(
                          color: color(i),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                  ],
                ],
              ),
              style: textTheme.bodyLarge?.copyWith(height: 1.6),
            ),
          ),
          for (final (i, gap) in gaps.indexed) ...[
            const SizedBox(height: 16),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text('(${i + 1})', style: textTheme.titleMedium),
                  for (final option in _options[i])
                    ChoiceChip(
                      key: ValueKey('gap-$i:$option'),
                      label: Text(option),
                      showCheckmark: false,
                      selected: option == _chosen[i],
                      selectedColor: color(i),
                      labelStyle: TextStyle(
                        color: option == _chosen[i]
                            ? AppColors.white
                            : AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                      // بعد التصحيح ما يتبدّلش، ويقعد مقروء (موش باهت).
                      onSelected: (_) {
                        if (!_checked) setState(() => _chosen[i] = option);
                      },
                    ),
                ],
              ),
            ),
            if (_checked) ...[
              const SizedBox(height: 6),
              _GapFeedback(right: _right(i), gap: gap),
            ],
          ],
        ],
      ),
    );
  }
}

class _GapFeedback extends StatelessWidget {
  const _GapFeedback({required this.right, required this.gap});

  final bool right;
  final WritingGap gap;

  @override
  Widget build(BuildContext context) => WritingFeedback(
    right: right,
    answer: gap.answer,
    explanation: gap.explanation,
  );
}

/// ✓ ذهبي ولا ✗ أحمر، الجواب الصحيح كي يغلط، والتفسير.
class WritingFeedback extends StatelessWidget {
  const WritingFeedback({
    super.key,
    required this.right,
    required this.answer,
    required this.explanation,
  });

  final bool right;
  final String answer;
  final String explanation;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: right ? AppColors.correctSoft : AppColors.wrongSoft,
        borderRadius: AppRadius.tileAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            right ? Icons.check_circle : Icons.cancel,
            color: right ? AppColors.correct : AppColors.wrong,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!right)
                  GermanText(
                    answer,
                    style: textTheme.titleMedium?.copyWith(
                      color: AppColors.correct,
                    ),
                  ),
                MixedText(explanation, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// أجزاء نص مخلّطين: الطالب يضغط عليهم بالترتيب، وكل واحد ياخو رقمو.
class WritingOrderView extends StatefulWidget {
  const WritingOrderView({
    super.key,
    required this.parts,
    required this.rule,
    required this.header,
    required this.onDone,
  });

  /// بالترتيب الصحيح.
  final List<String> parts;
  final String rule;
  final String header;
  final VoidCallback onDone;

  @override
  State<WritingOrderView> createState() => _WritingOrderViewState();
}

class _WritingOrderViewState extends State<WritingOrderView> {
  late final List<int> _shown = _shuffled();
  final List<int> _picked = [];
  bool _checked = false;

  /// مخلّطين، وما يقعدوش صدفة بالترتيب الصحيح.
  List<int> _shuffled() {
    final order = List.generate(widget.parts.length, (i) => i);
    do {
      order.shuffle(Random());
    } while (_isSorted(order));
    return order;
  }

  static bool _isSorted(List<int> order) => [
    for (final (i, n) in order.indexed)
      if (i != n) n,
  ].isEmpty;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final right = _isSorted(_picked);
    // بعد التصحيح النص بترتيبو الصحيح.
    final shown = _checked
        ? List.generate(widget.parts.length, (i) => i)
        : _shown;
    return StepLayout(
      header: widget.header,
      bottom: StepButton(
        label: _checked ? l10n.proceed : l10n.check,
        onPressed: _picked.length < widget.parts.length
            ? null
            : _checked
            ? widget.onDone
            : () => setState(() => _checked = true),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.writingOrderPrompt, style: textTheme.titleLarge),
          const SizedBox(height: 14),
          if (_checked) ...[
            ResultBanner(
              good: right,
              text: right ? l10n.writingOrderRight : l10n.writingOrderWrong,
              textKey: const ValueKey('writing-order-result'),
            ),
            const SizedBox(height: 8),
            MixedText(widget.rule, style: textTheme.bodyMedium),
            const SizedBox(height: 14),
          ],
          for (final i in shown) ...[
            _PartTile(
              key: ValueKey('order-$i'),
              text: widget.parts[i],
              number: _checked ? i + 1 : _picked.indexOf(i) + 1,
              // بعد التصحيح: ✓ للي كان في بلاصتو.
              right: _checked ? _picked[i] == i : null,
              onTap: _checked
                  ? null
                  : () => setState(
                      () => _picked.contains(i)
                          ? _picked.removeRange(
                              _picked.indexOf(i),
                              _picked.length,
                            )
                          : _picked.add(i),
                    ),
            ),
            const SizedBox(height: 10),
          ],
          if (!_checked && _picked.isNotEmpty)
            TextButton(
              onPressed: () => setState(_picked.clear),
              child: Text(l10n.writingOrderReset),
            ),
        ],
      ),
    );
  }
}

class _PartTile extends StatelessWidget {
  const _PartTile({
    super.key,
    required this.text,
    required this.number,
    required this.right,
    required this.onTap,
  });

  final String text;

  /// 0 = ما تختارش بعد.
  final int number;
  final bool? right;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = switch (right) {
      true => AppColors.correctBorder,
      false => AppColors.wrong,
      null => number > 0 ? AppColors.selected : AppColors.divider,
    };
    return Material(
      color: switch (right) {
        true => AppColors.correctSoft,
        false => AppColors.wrongSoft,
        null => number > 0 ? AppColors.selectedSoft : AppColors.surface,
      },
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.tileAll,
        side: BorderSide(color: color, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            textDirection: TextDirection.ltr,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 28,
                child: Text(
                  number > 0 ? '$number' : '–',
                  textAlign: TextAlign.left,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Expanded(
                child: GermanText(
                  text,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              if (right case final right?) ...[
                const SizedBox(width: 8),
                Icon(
                  right ? Icons.check_circle : Icons.cancel,
                  color: right ? AppColors.correct : AppColors.wrong,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
