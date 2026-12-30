import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/challenge.dart';
import '../../models/exercise.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/page_width.dart';

/// سؤال فات: الخيار اللي اختارو، ولا null كي الوقت وفى.
typedef ChallengeAnswer = ({ChallengeQuestion question, String? choice});

/// لعب الأسئلة: 15 ثانية لكل واحد، وضغطة وحدة هي الجواب، بلا تصحيح. مشترك
/// بين «التحدّي ضدّ الوقت» والمعارك.
class ChallengePlay extends StatefulWidget {
  const ChallengePlay({
    super.key,
    required this.questions,
    required this.random,
    required this.onFinished,
  });

  final List<ChallengeQuestion> questions;

  /// يخلّط خيارات كل سؤال في العرض.
  final Random random;

  /// الأجوبة الكل، ووقتها (بلا السكتات بين الأسئلة).
  final void Function(List<ChallengeAnswer> answers, Duration elapsed)
  onFinished;

  @override
  State<ChallengePlay> createState() => ChallengePlayState();
}

class ChallengePlayState extends State<ChallengePlay>
    with SingleTickerProviderStateMixin {
  /// بعد الاختيار، الخيار يتعرض بالأسود لحظة قبل السؤال الجاي.
  static const _pause = Duration(milliseconds: 250);

  /// وقت السؤال: من 0 (بدا) لـ1 (وفى). [AnimationBehavior.preserve]: كي
  /// الحركة مطفيّة في إعدادات الهاتف، الوقت يقعد 15 ثانية.
  late final _clock =
      AnimationController(
        vsync: this,
        duration: challengeQuestionTime,
        animationBehavior: AnimationBehavior.preserve,
      )..addStatusListener((status) {
        if (status == AnimationStatus.completed) _answer(null);
      });

  /// خيارات السؤال الحالي، مخلّطة.
  List<String> _options = const [];
  final List<ChallengeAnswer> _answers = [];
  Duration _elapsed = Duration.zero;
  String? _selected;
  Timer? _next;

  bool get _finished => _answers.length == widget.questions.length;

  @override
  void initState() {
    super.initState();
    _showQuestion();
  }

  @override
  void dispose() {
    _next?.cancel();
    _clock.dispose();
    super.dispose();
  }

  void _showQuestion() {
    _selected = null;
    _options = [...widget.questions[_answers.length].options]
      ..shuffle(widget.random);
    _clock.forward(from: 0);
  }

  void _choose(String option) {
    if (_selected != null || !_clock.isAnimating) return;
    _clock.stop();
    setState(() => _selected = option);
    _next = Timer(_pause, () => _answer(option));
  }

  void _answer(String? choice) {
    _elapsed += challengeQuestionTime * _clock.value;
    setState(() {
      _answers.add((
        question: widget.questions[_answers.length],
        choice: choice,
      ));
      if (!_finished) _showQuestion();
    });
    if (_finished) widget.onFinished(_answers, _elapsed);
  }

  /// يخرج قبل الآخر: السؤال هذا والباقي بلا جواب (المعارك).
  void giveUp() {
    if (_finished) return;
    _next?.cancel();
    _clock.stop();
    _elapsed += challengeQuestionTime * _clock.value;
    setState(() {
      _answers.addAll([
        for (final q in widget.questions.skip(_answers.length))
          (question: q, choice: null),
      ]);
    });
    widget.onFinished(_answers, _elapsed);
  }

  @override
  Widget build(BuildContext context) {
    // بعد آخر سؤال: يقعد هو حتى تبدّلو الشاشة.
    final number = min(_answers.length + 1, widget.questions.length);
    final question = widget.questions[number - 1];
    return PageBody(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: _ClockBar(
              clock: _clock,
              number: number,
              total: widget.questions.length,
            ),
          ),
          Expanded(
            child: ListView(
              // سؤال جديد يبدا من الفوق.
              key: ValueKey('challenge-question-${question.key}'),
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                _QuestionText(question: question, showTranslation: false),
                const SizedBox(height: 16),
                for (final option in _options) ...[
                  _Option(
                    key: ValueKey('option:$option'),
                    text: option,
                    german: question.optionsAreGerman,
                    selected: option == _selected,
                    onTap: () => _choose(option),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// رقم السؤال، الثواني الباقية، والشريط اللي ينقص.
class _ClockBar extends StatelessWidget {
  const _ClockBar({
    required this.clock,
    required this.number,
    required this.total,
  });

  final AnimationController clock;
  final int number;
  final int total;

  /// بالميلي ثانية قبل التقريب، باش 10.0000001 ما تولّيش 11.
  int _secondsLeft() =>
      ((challengeQuestionTime * (1 - clock.value)).inMilliseconds / 1000)
          .ceil();

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleLarge;
    return AppCard(
      tone: CardTone.dark,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                '$number / $total',
                key: const ValueKey('challenge-number'),
                textDirection: TextDirection.ltr,
                style: style?.copyWith(color: AppColors.onDark),
              ),
              const Spacer(),
              const Icon(Icons.timer_outlined, color: AppColors.gold),
              const SizedBox(width: 6),
              AnimatedBuilder(
                animation: clock,
                builder: (context, _) => Text(
                  '${_secondsLeft()}',
                  key: const ValueKey('challenge-seconds'),
                  style: style?.copyWith(color: AppColors.rewardOnDark),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          AnimatedBuilder(
            animation: clock,
            builder: (context, _) => AppProgressBar(
              value: 1 - clock.value,
              onDark: true,
              animate: false,
            ),
          ),
        ],
      ),
    );
  }
}

/// نص السؤال: في التحدّي، وفي الأجوبة الغالطة.
class _QuestionText extends StatelessWidget {
  const _QuestionText({required this.question, this.showTranslation = true});

  final ChallengeQuestion question;

  /// ترجمة جملة الفراغ. وقت اللعب مخبّية (تعطي الجواب)، وتظهر في النتيجة.
  /// نص سؤال الاختيار هو التعليمة، فيقعد ديما.
  final bool showTranslation;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final (String prompt, String? german) = switch (question.exercise) {
      MultipleChoiceExercise(:final prompt, :final german) => (prompt, german),
      FillBlankExercise(:final translation, :final sentence) => (
        showTranslation ? translation : '',
        sentence,
      ),
      _ => ('', null),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (prompt.isNotEmpty) MixedText(prompt, style: textTheme.titleMedium),
        if (german != null) ...[
          if (prompt.isNotEmpty) const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.lightGray,
              borderRadius: AppRadius.tileAll,
            ),
            child: GermanText(
              german,
              textAlign: TextAlign.center,
              style: textTheme.titleLarge,
            ),
          ),
        ],
      ],
    );
  }
}

/// خيار: ضغطة وحدة هي الجواب.
class _Option extends StatelessWidget {
  const _Option({
    super.key,
    required this.text,
    required this.german,
    required this.selected,
    required this.onTap,
  });

  final String text;
  final bool german;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium
        ?.copyWith(color: selected ? AppColors.onDark : AppColors.textPrimary);
    return Material(
      color: selected ? AppColors.selected : AppColors.surface,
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: german
              ? GermanText(text, textAlign: TextAlign.center, style: style)
              : Text(text, textAlign: TextAlign.center, style: style),
        ),
      ),
    );
  }
}

/// سؤال غلط فيه: السؤال، جوابو ✗، الصحيح ✓، والتفسير.
class WrongAnswerCard extends StatelessWidget {
  const WrongAnswerCard({super.key, required this.answered});

  final ChallengeAnswer answered;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final question = answered.question;
    final choice = answered.choice;
    final german = question.optionsAreGerman;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _QuestionText(question: question),
          const SizedBox(height: 12),
          _AnswerLine(
            good: false,
            label: choice == null ? l10n.challengeNoAnswer : l10n.yourAnswer,
            answer: choice,
            german: german,
          ),
          const SizedBox(height: 6),
          _AnswerLine(
            good: true,
            label: l10n.correctAnswer,
            answer: question.answer,
            german: german,
          ),
          const Divider(height: 24),
          MixedText(
            question.exercise.explanation ?? '',
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _AnswerLine extends StatelessWidget {
  const _AnswerLine({
    required this.good,
    required this.label,
    required this.answer,
    required this.german,
  });

  final bool good;
  final String label;
  final String? answer;
  final bool german;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = good ? AppColors.correct : AppColors.wrong;
    final style = textTheme.titleMedium?.copyWith(color: color);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(good ? Icons.check_circle : Icons.cancel, color: color, size: 22),
        const SizedBox(width: 8),
        Expanded(
          child: Wrap(
            spacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(label, style: textTheme.bodyMedium),
              if (answer case final a?)
                german ? GermanText(a, style: style) : Text(a, style: style),
            ],
          ),
        ),
      ],
    );
  }
}

/// سطر قاعدة: أيقونة حمراء ونص.
class ChallengeRule extends StatelessWidget {
  const ChallengeRule({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.red),
        const SizedBox(width: 12),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
        ),
      ],
    ),
  );
}
