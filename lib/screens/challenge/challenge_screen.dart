import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../data/challenge_catalog.dart';
import '../../l10n/l10n.dart';
import '../../models/challenge.dart';
import '../../models/exercise.dart';
import '../../models/motivation.dart';
import '../../services/screen_guard.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/step_layout.dart';

/// «التحدّي ضدّ الوقت»: القواعد، ومن بعد 10 أسئلة بـ15 ثانية لكل واحد، ومن
/// بعد النتيجة والأجوبة الغالطة بالتفسير. بلا شبكة. القواعد والنقاط في
/// `lib/models/challenge.dart`.
class ChallengeScreen extends StatefulWidget {
  const ChallengeScreen({super.key, required this.levelCode});

  final String levelCode;

  /// يختار المجموعة ويخلّط الخيارات (التستات تنجم تبدّلو).
  static Random Function() createRandom = Random.new;

  static Future<void> open(BuildContext context, String levelCode) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ChallengeScreen(levelCode: levelCode),
        ),
      );

  @override
  State<ChallengeScreen> createState() => _ChallengeScreenState();
}

/// سؤال فات: الخيار اللي اختارو، ولا null كي الوقت وفى.
typedef _Answered = ({ChallengeQuestion question, String? choice});

class _ChallengeScreenState extends State<ChallengeScreen>
    with SingleTickerProviderStateMixin {
  /// بعد الاختيار، الخيار يتعرض بالأسود لحظة قبل السؤال الجاي.
  static const _pause = Duration(milliseconds: 250);

  late final Random _random = ChallengeScreen.createRandom();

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

  ChallengeSet? _set;
  List<ChallengeQuestion> _questions = const [];

  /// خيارات السؤال الحالي، مخلّطة.
  List<String> _options = const [];
  final List<_Answered> _answers = [];
  Duration _elapsed = Duration.zero;
  String? _selected;
  Timer? _next;

  // النتيجة.
  int _earnedXp = 0;
  bool _newBest = false;

  bool get _started => _set != null;
  bool get _finished => _started && _answers.length == _questions.length;
  bool get _playing => _started && !_finished;

  int get _correct =>
      _answers.where((a) => a.choice == a.question.answer).length;

  @override
  void dispose() {
    _next?.cancel();
    _clock.dispose();
    super.dispose();
  }

  void _start() {
    final progress = ProgressScope.of(context);
    final set = progress.nextChallengeSet(widget.levelCode, _random);
    if (set == null) return;
    setState(() {
      _set = set;
      _questions = ChallengeCatalog.questions(
        set,
        progress.levelDefinitions,
        context.l10n,
      );
      _answers.clear();
      _elapsed = Duration.zero;
      _showQuestion();
    });
  }

  void _showQuestion() {
    _selected = null;
    _options = [..._questions[_answers.length].options]..shuffle(_random);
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
      _answers.add((question: _questions[_answers.length], choice: choice));
      if (!_finished) _showQuestion();
    });
    if (_finished) _record();
  }

  void _record() {
    final progress = ProgressScope.of(context);
    final before = progress.xpToday;
    final previous = progress.bestChallenge(widget.levelCode);
    final result = ChallengeResult(
      correct: _correct,
      elapsed: _elapsed,
      on: progress.today,
    );
    // الـ XP يتزاد في الحين، والانتظار للحفظ برك.
    unawaited(
      progress.recordChallenge(_set!, correct: _correct, elapsed: _elapsed),
    );
    setState(() {
      _earnedXp = progress.xpToday - before;
      _newBest =
          result.points > 0 &&
          (previous == null || result.points > previous.points);
    });
  }

  Future<void> _confirmExit() async {
    final l10n = context.l10n;
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.challengeExitQuestion),
        content: Text(l10n.challengeExitMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.exit),
          ),
        ],
      ),
    );
    // كان التحدّي كمل والنافذة مفتوحة، النتيجة تحفظت: يقعد يشوفها.
    if (leave == true && mounted && _playing) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SecureScreen(
      child: PopScope(
        canPop: !_playing,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _confirmExit();
        },
        child: Scaffold(
          appBar: AppBar(
            // عنوان طويل يصغر، ما يتقصّش بـ«…».
            title: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(context.l10n.challengeName),
            ),
            actions: [
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 16),
                child: LevelCodeBadge(code: widget.levelCode),
              ),
            ],
          ),
          body: !_started
              ? _Intro(levelCode: widget.levelCode, onStart: _start)
              : _finished
              ? _Result(
                  answers: _answers,
                  correct: _correct,
                  elapsed: _elapsed,
                  earnedXp: _earnedXp,
                  newBest: _newBest,
                  levelCode: widget.levelCode,
                  onAgain: _start,
                )
              : _buildQuestion(context),
        ),
      ),
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final question = _questions[_answers.length];
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: _ClockBar(
              clock: _clock,
              number: _answers.length + 1,
              total: _questions.length,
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

/// القواعد، أحسن نتيجة، و«ابدأ».
class _Intro extends StatelessWidget {
  const _Intro({required this.levelCode, required this.onStart});

  final String levelCode;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final best = progress.bestChallenge(levelCode);
    return StepLayout(
      header: l10n.challengeSummary(
        l10n.countQuestions(challengeQuestionCount),
        l10n.countSeconds(challengeQuestionTime.inSeconds),
      ),
      bottom: StepButton(
        key: const ValueKey('challenge-start'),
        label: l10n.challengeStart,
        icon: Icons.timer_outlined,
        onPressed: onStart,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (best != null) ...[
            AppCard(
              tone: CardTone.dark,
              child: Row(
                children: [
                  const Icon(Icons.emoji_events, color: AppColors.gold),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.challengeBest(best.points, challengeMaxPoints),
                      key: const ValueKey('challenge-best'),
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.rewardOnDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          AppCard(
            child: Column(
              children: [
                for (final (icon, text) in [
                  (
                    Icons.menu_book_outlined,
                    l10n.challengeRuleSource(
                      l10n.countQuestions(challengeQuestionCount),
                    ),
                  ),
                  (
                    Icons.timer_outlined,
                    l10n.challengeRuleTime(
                      l10n.countSeconds(challengeQuestionTime.inSeconds),
                    ),
                  ),
                  (
                    Icons.bolt,
                    l10n.challengeRulePoints(challengeSpeedMinCorrect),
                  ),
                  (
                    Icons.star_outline,
                    l10n.challengeRuleXp(
                      Xp.challengeDailyCap,
                      progress.challengeXpToday,
                    ),
                  ),
                ])
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(icon, color: AppColors.red),
                        const SizedBox(width: 12),
                        Expanded(child: Text(text, style: textTheme.bodyLarge)),
                      ],
                    ),
                  ),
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
            builder: (context, _) =>
                AppProgressBar(value: 1 - clock.value, onDark: true),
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

class _Result extends StatelessWidget {
  const _Result({
    required this.answers,
    required this.correct,
    required this.elapsed,
    required this.earnedXp,
    required this.newBest,
    required this.levelCode,
    required this.onAgain,
  });

  final List<_Answered> answers;
  final int correct;
  final Duration elapsed;
  final int earnedXp;
  final bool newBest;
  final String levelCode;
  final VoidCallback onAgain;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final best = progress.bestChallenge(levelCode);
    final wrong = [
      for (final a in answers)
        if (a.choice != a.question.answer) a,
    ];
    final capped =
        earnedXp == 0 && progress.challengeXpToday >= Xp.challengeDailyCap;
    final onDark = textTheme.bodyLarge?.copyWith(color: AppColors.onDark);
    return Column(
      children: [
        Expanded(
          child: ListView(
            key: const ValueKey('challenge-result'),
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              AppCard(
                tone: CardTone.dark,
                child: Column(
                  children: [
                    const IconBubble(
                      icon: Icons.emoji_events,
                      background: AppColors.gold,
                      foreground: AppColors.black,
                      size: 64,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${challengePoints(correct: correct, elapsed: elapsed)}'
                      ' / $challengeMaxPoints',
                      key: const ValueKey('challenge-points'),
                      textDirection: TextDirection.ltr,
                      style: textTheme.headlineMedium?.copyWith(
                        color: AppColors.rewardOnDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (newBest)
                      Text(
                        l10n.challengeNewBest,
                        key: const ValueKey('challenge-new-best'),
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColors.rewardOnDark,
                        ),
                      )
                    else if (best != null)
                      Text(
                        l10n.challengeBest(best.points, challengeMaxPoints),
                        style: onDark,
                      ),
                    const SizedBox(height: 12),
                    for (final line in [
                      l10n.challengeCorrect(correct, answers.length),
                      l10n.challengeTime(
                        // نفس الحدود متاع النقاط: 60.4 ثانية ما هيش 60.
                        l10n.countSeconds(
                          (elapsed.inMilliseconds / 1000).ceil(),
                        ),
                      ),
                      l10n.challengeSpeed(
                        challengeSpeedBonus(correct: correct, elapsed: elapsed),
                      ),
                    ])
                      Text(line, textAlign: TextAlign.center, style: onDark),
                    if (earnedXp > 0) ...[
                      const SizedBox(height: 12),
                      Text(
                        l10n.conversationXp(earnedXp),
                        key: const ValueKey('challenge-xp'),
                        textDirection: TextDirection.ltr,
                        style: textTheme.titleLarge?.copyWith(
                          color: AppColors.rewardOnDark,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (capped) ...[
                const SizedBox(height: 12),
                Text(
                  l10n.challengeXpCapped(Xp.challengeDailyCap),
                  key: const ValueKey('challenge-capped'),
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium,
                ),
              ],
              const SizedBox(height: 20),
              if (wrong.isEmpty)
                ResultBanner(good: true, text: l10n.challengeAllCorrect)
              else ...[
                Text(l10n.challengeWrongAnswers, style: textTheme.titleLarge),
                const SizedBox(height: 10),
                for (final a in wrong) ...[
                  _WrongCard(answered: a),
                  const SizedBox(height: 12),
                ],
              ],
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: StepButton(
              key: const ValueKey('challenge-again'),
              label: l10n.challengeAgain,
              icon: Icons.replay,
              onPressed: onAgain,
            ),
          ),
        ),
      ],
    );
  }
}

/// سؤال غلط فيه: السؤال، جوابو ✗، الصحيح ✓، والتفسير.
class _WrongCard extends StatelessWidget {
  const _WrongCard({required this.answered});

  final _Answered answered;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final question = answered.question;
    final choice = answered.choice;
    final german = question.optionsAreGerman;
    return AppCard(
      key: ValueKey('wrong-${question.key}'),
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
