import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../models/exercise.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import '../../widgets/step_layout.dart';

/// يعرض تمرين واحد: الطالب يجاوب، يضغط «تحقّق»، يشوف النتيجة، ومن بعد
/// «كمّل» تنادي [onDone] بالنتيجة.
///
/// أعطيه key جديد لكل تمرين باش الحالة تتصفّر.
class ExerciseView extends StatefulWidget {
  const ExerciseView({
    super.key,
    required this.exercise,
    required this.header,
    required this.onDone,
  });

  final Exercise exercise;

  /// سطر صغير فوق السؤال، مثلاً «تمرين 2 من 4».
  final String header;
  final ValueChanged<bool> onDone;

  @override
  State<ExerciseView> createState() => _ExerciseViewState();
}

class _ExerciseViewState extends State<ExerciseView> {
  final _random = Random();

  /// الخيارات مخلّطة (اختيار من متعدد / إكمال الفراغ).
  late final List<String> _options;

  /// ترتيب الكلمات: أرقام الكلمات (في الجملة الصحيحة) مخلّطة.
  late final List<int> _bank;

  String? _selected;
  final List<int> _picked = [];
  bool? _correct;

  bool get _checked => _correct != null;

  @override
  void initState() {
    super.initState();
    final e = widget.exercise;
    _options = switch (e) {
      MultipleChoiceExercise() => [...e.options]..shuffle(_random),
      FillBlankExercise() => [...e.options]..shuffle(_random),
      WordOrderExercise() => const [],
    };
    _bank = switch (e) {
      WordOrderExercise() => _shuffledWords(e.words),
      _ => const [],
    };
  }

  /// يخلّط الكلمات ويتأكّد إنها ما قعدتش بالترتيب الصحيح.
  List<int> _shuffledWords(List<String> words) {
    final order = List.generate(words.length, (i) => i);
    final correct = words.join(' ');
    for (var tries = 0; tries < 20; tries++) {
      order.shuffle(_random);
      if (order.map((i) => words[i]).join(' ') != correct) break;
    }
    return order;
  }

  bool get _hasAnswer => switch (widget.exercise) {
    WordOrderExercise(:final words) => _picked.length == words.length,
    _ => _selected != null,
  };

  void _check() {
    final correct = switch (widget.exercise) {
      MultipleChoiceExercise(:final answer) => _selected == answer,
      FillBlankExercise(:final answer) => _selected == answer,
      WordOrderExercise(:final words, :final sentence) =>
        _picked.map((i) => words[i]).join(' ') == sentence,
    };
    setState(() => _correct = correct);
  }

  @override
  Widget build(BuildContext context) {
    return StepLayout(
      header: widget.header,
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_checked) ...[
            _Feedback(correct: _correct!, exercise: widget.exercise),
            const SizedBox(height: 12),
          ],
          StepButton(
            label: _checked ? 'متابعة' : 'تحقّق',
            onPressed: !_hasAnswer
                ? null
                : _checked
                ? () => widget.onDone(_correct!)
                : _check,
          ),
        ],
      ),
      child: switch (widget.exercise) {
        final MultipleChoiceExercise e => _buildMultipleChoice(e),
        final FillBlankExercise e => _buildFillBlank(e),
        final WordOrderExercise e => _buildWordOrder(e),
      },
    );
  }

  Widget _buildMultipleChoice(MultipleChoiceExercise e) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MixedText(e.prompt, style: textTheme.titleLarge),
        if (e.german != null) ...[
          const SizedBox(height: 16),
          _GermanPromptBox(text: e.german!),
        ],
        const SizedBox(height: 20),
        for (final option in _options) ...[
          _OptionTile(
            key: ValueKey('option:$option'),
            label: option,
            isGerman: e.optionsAreGerman,
            state: _optionState(option, e.answer),
            onTap: _checked ? null : () => setState(() => _selected = option),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  _OptionState _optionState(String option, String answer) {
    if (!_checked) {
      return option == _selected ? _OptionState.selected : _OptionState.idle;
    }
    if (option == answer) return _OptionState.correct;
    if (option == _selected) return _OptionState.wrong;
    return _OptionState.idle;
  }

  Widget _buildFillBlank(FillBlankExercise e) {
    final textTheme = Theme.of(context).textTheme;
    final blankColor = switch (_correct) {
      true => AppColors.success,
      false => AppColors.error,
      null => AppColors.primary,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('أكمل الفراغ:', style: textTheme.titleLarge),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GermanText.rich(
                key: const ValueKey('fill-sentence'),
                TextSpan(
                  children: [
                    TextSpan(text: e.beforeBlank),
                    TextSpan(
                      text: _selected ?? '_____',
                      style: TextStyle(
                        color: blankColor,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
                        decorationColor: blankColor,
                      ),
                    ),
                    TextSpan(text: e.afterBlank),
                  ],
                ),
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall,
              ),
              const SizedBox(height: 10),
              MixedText(
                e.translation,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _GermanWrap(
          children: [
            for (final option in _options)
              _WordChip(
                key: ValueKey('option:$option'),
                word: option,
                selected: option == _selected,
                onTap: _checked
                    ? null
                    : () => setState(() => _selected = option),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildWordOrder(WordOrderExercise e) {
    final textTheme = Theme.of(context).textTheme;
    final words = e.words;
    final borderColor = switch (_correct) {
      true => AppColors.success,
      false => AppColors.error,
      null => AppColors.divider,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('رتّب الكلمات لتكوين الجملة:', style: textTheme.titleLarge),
        const SizedBox(height: 8),
        MixedText(
          e.translation,
          style: textTheme.titleMedium?.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: 16),
        Container(
          constraints: const BoxConstraints(minHeight: 72),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 1.5),
          ),
          child: _GermanWrap(
            children: [
              for (final i in _picked)
                _WordChip(
                  key: ValueKey('picked-$i'),
                  word: words[i],
                  onTap: _checked
                      ? null
                      : () => setState(() => _picked.remove(i)),
                ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _GermanWrap(
          children: [
            for (final i in _bank)
              Visibility(
                visible: !_picked.contains(i),
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                child: _WordChip(
                  key: ValueKey('bank-$i'),
                  word: words[i],
                  onTap: _checked || _picked.contains(i)
                      ? null
                      : () => setState(() => _picked.add(i)),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _GermanPromptBox extends StatelessWidget {
  const _GermanPromptBox({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(16),
      ),
      child: GermanText(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineSmall
            ?.copyWith(color: AppColors.primary),
      ),
    );
  }
}

/// Wrap يرتّب الكلمات الألمانية من اليسار لليمين.
class _GermanWrap extends StatelessWidget {
  const _GermanWrap({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      textDirection: TextDirection.ltr,
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: children,
    );
  }
}

class _WordChip extends StatelessWidget {
  const _WordChip({
    super.key,
    required this.word,
    this.selected = false,
    this.onTap,
  });

  final String word;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primarySoft : AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? AppColors.primary : AppColors.divider,
          width: 1.5,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: GermanText(
            word,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
    );
  }
}

enum _OptionState { idle, selected, correct, wrong }

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    super.key,
    required this.label,
    required this.isGerman,
    required this.state,
    this.onTap,
  });

  final String label;
  final bool isGerman;
  final _OptionState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color border, IconData? icon) = switch (state) {
      _OptionState.idle => (AppColors.surface, AppColors.divider, null),
      _OptionState.selected => (
        AppColors.primarySoft,
        AppColors.primary,
        Icons.radio_button_checked,
      ),
      _OptionState.correct => (
        AppColors.successSoft,
        AppColors.success,
        Icons.check_circle,
      ),
      _OptionState.wrong => (
        AppColors.errorSoft,
        AppColors.error,
        Icons.cancel,
      ),
    };
    final style = Theme.of(context).textTheme.titleMedium;

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: border, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Expanded(
                child: isGerman
                    ? GermanText(label, style: style)
                    : MixedText(label, style: style),
              ),
              if (icon != null) Icon(icon, color: border),
            ],
          ),
        ),
      ),
    );
  }
}

class _Feedback extends StatelessWidget {
  const _Feedback({required this.correct, required this.exercise});

  final bool correct;
  final Exercise exercise;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = correct ? AppColors.success : AppColors.error;

    final Widget? answer = correct
        ? null
        : switch (exercise) {
            MultipleChoiceExercise(:final answer, :final optionsAreGerman) =>
              optionsAreGerman
                  ? GermanText(answer, style: textTheme.titleMedium)
                  : MixedText(answer, style: textTheme.titleMedium),
            FillBlankExercise(:final sentence, :final answer) => GermanText(
              sentence.replaceFirst(FillBlankExercise.blank, answer),
              style: textTheme.titleMedium,
            ),
            WordOrderExercise(:final sentence) => GermanText(
              sentence,
              style: textTheme.titleMedium,
            ),
          };

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: correct ? AppColors.successSoft : AppColors.errorSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(correct ? Icons.check_circle : Icons.cancel, color: color),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  correct ? 'إجابة صحيحة، أحسنت!' : 'إجابة خاطئة',
                  style: textTheme.titleMedium?.copyWith(color: color),
                ),
              ),
            ],
          ),
          if (answer != null) ...[
            const SizedBox(height: 6),
            Text('الإجابة الصحيحة:', style: textTheme.bodySmall),
            const SizedBox(height: 2),
            answer,
          ],
        ],
      ),
    );
  }
}
