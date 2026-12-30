import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/exercise.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/german_text.dart';
import '../../widgets/speak_button.dart';
import '../../widgets/step_layout.dart';

/// يعرض تمرين واحد: الطالب يجاوب، يضغط «تحقّق»، يشوف النتيجة (وكان
/// [showExplanation] التفسير)، ومن بعد «متابعة» تنادي [onDone] بالنتيجة.
///
/// أعطيه key جديد لكل تمرين باش الحالة تتصفّر.
class ExerciseView extends StatefulWidget {
  const ExerciseView({
    super.key,
    required this.exercise,
    required this.header,
    required this.onDone,
    this.showExplanation = false,
    this.cheer,
  });

  final Exercise exercise;

  /// سطر صغير فوق السؤال، مثلاً «تمرين 2 من 4».
  final String header;
  final ValueChanged<bool> onDone;

  /// في التمارين: التفسير يطلع بعد الجواب. في الاختبار: لا.
  final bool showExplanation;

  /// جملة تشجيع تحت «صحيح» (في التمارين برك).
  final String? cheer;

  @override
  State<ExerciseView> createState() => _ExerciseViewState();
}

class _ExerciseViewState extends State<ExerciseView> {
  final _random = Random();

  /// الخيارات مخلّطة (اختيار من متعدد / إكمال الفراغ / السماع).
  late final List<String> _options;

  /// ترتيب الكلمات: أرقام الكلمات (في الجملة الصحيحة) مخلّطة.
  late final List<int> _bank;

  final _typed = TextEditingController();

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
      ListeningExercise() => [...e.options]..shuffle(_random),
      WordOrderExercise() || TypingExercise() => const [],
    };
    _bank = switch (e) {
      WordOrderExercise() => _shuffledWords(e),
      _ => const [],
    };
    _typed.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _typed.dispose();
    super.dispose();
  }

  /// يخلّط الكلمات ويتأكّد إنها ما قعدتش بالترتيب الصحيح.
  List<int> _shuffledWords(WordOrderExercise e) {
    final words = e.words;
    final order = List.generate(words.length, (i) => i);
    for (var tries = 0; tries < 20; tries++) {
      order.shuffle(_random);
      if (!e.accepts(order.map((i) => words[i]).join(' '))) break;
    }
    return order;
  }

  bool get _hasAnswer => switch (widget.exercise) {
    WordOrderExercise(:final words) => _picked.length == words.length,
    TypingExercise() => _typed.text.trim().isNotEmpty,
    _ => _selected != null,
  };

  /// جواب الطالب كنص، باش يتعرض كي يغلط.
  String get _given => switch (widget.exercise) {
    WordOrderExercise(:final words) => _picked.map((i) => words[i]).join(' '),
    FillBlankExercise(:final sentence) => sentence.replaceFirst(
      FillBlankExercise.blank,
      _selected ?? '',
    ),
    TypingExercise() => _typed.text.trim(),
    _ => _selected ?? '',
  };

  void _check() {
    final correct = switch (widget.exercise) {
      MultipleChoiceExercise(:final answer) => _selected == answer,
      FillBlankExercise(:final answer) => _selected == answer,
      ListeningExercise(:final answer) => _selected == answer,
      final WordOrderExercise e => e.accepts(
        _picked.map((i) => e.words[i]).join(' '),
      ),
      final TypingExercise e => e.accepts(_typed.text),
    };
    FocusScope.of(context).unfocus();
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
            _Feedback(
              correct: _correct!,
              exercise: widget.exercise,
              given: _given,
              showExplanation: widget.showExplanation,
              cheer: widget.cheer,
            ),
            const SizedBox(height: 12),
          ],
          StepButton(
            label: _checked ? context.l10n.proceed : context.l10n.check,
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
        final TypingExercise e => _buildTyping(e),
        final ListeningExercise e => _buildListening(e),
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
        ..._optionTiles(e.answer, isGerman: e.optionsAreGerman),
      ],
    );
  }

  List<Widget> _optionTiles(String answer, {required bool isGerman}) => [
    for (final option in _options) ...[
      _OptionTile(
        key: ValueKey('option:$option'),
        label: option,
        isGerman: isGerman,
        state: _optionState(option, answer),
        onTap: _checked ? null : () => setState(() => _selected = option),
      ),
      const SizedBox(height: 10),
    ],
  ];

  Widget _buildListening(ListeningExercise e) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MixedText(e.prompt, style: textTheme.titleLarge),
        const SizedBox(height: 20),
        Center(
          child: SpeakButton(
            key: const ValueKey('listen-button'),
            text: e.audio,
            large: true,
          ),
        ),
        const SizedBox(height: 20),
        ..._optionTiles(e.answer, isGerman: true),
      ],
    );
  }

  Widget _buildTyping(TypingExercise e) {
    final textTheme = Theme.of(context).textTheme;
    final borderColor = switch (_correct) {
      true => AppColors.correct,
      false => AppColors.wrong,
      null => AppColors.selected,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MixedText(e.prompt, style: textTheme.titleLarge),
        const SizedBox(height: 20),
        TextField(
          key: const ValueKey('typing-field'),
          controller: _typed,
          enabled: !_checked,
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
          autocorrect: false,
          enableSuggestions: false,
          // ما فماش نسخ ولا لصق (ضدّ الغش).
          enableInteractiveSelection: false,
          style: textTheme.headlineSmall,
          onSubmitted: (_) {
            if (_hasAnswer && !_checked) _check();
          },
          decoration: InputDecoration(
            hintText: context.l10n.typeHere,
            // التلميح بلغة الشرح (والكتابة بالألماني).
            hintTextDirection: Directionality.of(context),
            filled: true,
            fillColor: AppColors.surface,
            border: OutlineInputBorder(borderRadius: AppRadius.buttonAll),
            disabledBorder: OutlineInputBorder(
              borderRadius: AppRadius.buttonAll,
              borderSide: BorderSide(color: borderColor, width: 1.5),
            ),
          ),
        ),
        const SizedBox(height: 10),
        MixedText(
          context.l10n.umlautHint('[[ä ö ü ß]]', '[[ae oe ue ss]]'),
          textAlign: TextAlign.center,
          style: textTheme.bodySmall,
        ),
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
      true => AppColors.correct,
      false => AppColors.wrong,
      null => AppColors.selected,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(context.l10n.fillBlankPrompt, style: textTheme.titleLarge),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.buttonAll,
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
      true => AppColors.correct,
      false => AppColors.wrong,
      null => AppColors.divider,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(context.l10n.wordOrderPrompt, style: textTheme.titleLarge),
        const SizedBox(height: 8),
        MixedText(
          e.translation,
          style: textTheme.titleMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          constraints: const BoxConstraints(minHeight: 72),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.buttonAll,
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
        color: AppColors.darkCard,
        borderRadius: AppRadius.buttonAll,
      ),
      child: GermanText(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineSmall
            ?.copyWith(color: AppColors.onDark),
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
      color: selected ? AppColors.selectedSoft : AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.tileAll,
        side: BorderSide(
          color: selected ? AppColors.selected : AppColors.divider,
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
        AppColors.selectedSoft,
        AppColors.selected,
        Icons.radio_button_checked,
      ),
      _OptionState.correct => (
        AppColors.correctSoft,
        AppColors.correctBorder,
        Icons.check_circle,
      ),
      _OptionState.wrong => (
        AppColors.wrongSoft,
        AppColors.wrong,
        Icons.cancel,
      ),
    };
    final style = Theme.of(context).textTheme.titleMedium;

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.tileAll,
        side: BorderSide(
          color: border,
          width: state == _OptionState.idle ? 1.5 : 2,
        ),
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
              // مسافة بين النصّ والأيقونة: النصّ الألماني يبدا من اليسار، فبلاش
              // المسافة يلصق في ✓/✗.
              if (icon != null) ...[
                const SizedBox(width: 12),
                Icon(
                  icon,
                  color: state == _OptionState.correct
                      ? AppColors.correct
                      : border,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// النتيجة تحت التمرين: صحيح ولا غالط، جواب الطالب والجواب الصحيح كي
/// يغلط، والتفسير (علاش صحيح، ولا وين الغلطة والقاعدة).
class _Feedback extends StatelessWidget {
  const _Feedback({
    required this.correct,
    required this.exercise,
    required this.given,
    required this.showExplanation,
    required this.cheer,
  });

  final bool correct;
  final Exercise exercise;
  final String given;
  final bool showExplanation;
  final String? cheer;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = correct ? AppColors.correct : AppColors.wrong;
    final explanation = showExplanation ? exercise.explanation : null;

    final (String answer, bool german) = switch (exercise) {
      MultipleChoiceExercise(:final answer, :final optionsAreGerman) => (
        answer,
        optionsAreGerman,
      ),
      FillBlankExercise(:final sentence, :final answer) => (
        sentence.replaceFirst(FillBlankExercise.blank, answer),
        true,
      ),
      WordOrderExercise(:final sentence) => (sentence, true),
      TypingExercise(:final answer) => (answer, true),
      ListeningExercise(:final answer) => (answer, true),
    };
    Widget show(String text) => german
        ? GermanText(text, style: textTheme.titleMedium)
        : MixedText(text, style: textTheme.titleMedium);

    // شاشة قصيرة: التفسير ما ياكلش بلاصة السؤال (يتسكرول وحدو).
    final maxHeight = min(320.0, MediaQuery.sizeOf(context).height * 0.42);
    return Container(
      key: const ValueKey('exercise-feedback'),
      padding: const EdgeInsets.all(14),
      constraints: BoxConstraints(maxHeight: maxHeight),
      decoration: BoxDecoration(
        color: correct ? AppColors.correctSoft : AppColors.wrongSoft,
        borderRadius: AppRadius.tileAll,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(correct ? Icons.check_circle : Icons.cancel, color: color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    correct
                        ? context.l10n.answerCorrect
                        : context.l10n.answerWrong,
                    style: textTheme.titleMedium?.copyWith(color: color),
                  ),
                ),
              ],
            ),
            if (cheer case final cheer? when correct) ...[
              const SizedBox(height: 4),
              Text(
                cheer,
                key: const ValueKey('exercise-cheer'),
                style: textTheme.bodyMedium,
              ),
            ],
            if (!correct) ...[
              if (showExplanation && given.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(context.l10n.yourAnswer, style: textTheme.bodySmall),
                const SizedBox(height: 2),
                german
                    ? GermanText(
                        given,
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColors.wrong,
                          decoration: TextDecoration.lineThrough,
                        ),
                      )
                    : MixedText(given, style: textTheme.titleMedium),
              ],
              const SizedBox(height: 6),
              Text(context.l10n.correctAnswer, style: textTheme.bodySmall),
              const SizedBox(height: 2),
              show(answer),
            ],
            if (explanation != null) ...[
              const SizedBox(height: 10),
              Text(
                correct ? context.l10n.why : context.l10n.rule,
                style: textTheme.titleSmall?.copyWith(color: color),
              ),
              const SizedBox(height: 2),
              MixedText(
                explanation,
                key: const ValueKey('exercise-explanation'),
                style: textTheme.bodyMedium?.copyWith(height: 1.6),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
