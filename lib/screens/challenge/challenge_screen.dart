import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../data/challenge_catalog.dart';
import '../../l10n/l10n.dart';
import '../../models/challenge.dart';
import '../../models/motivation.dart';
import '../../services/screen_guard.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/reward_motion.dart';
import '../../widgets/step_layout.dart';
import '../subscription/plus_gate.dart';
import 'challenge_play.dart';
import '../../widgets/page_width.dart';

/// «التحدّي ضدّ الوقت»: القواعد، ومن بعد 10 أسئلة بـ15 ثانية لكل واحد، ومن
/// بعد النتيجة والأجوبة الغالطة بالتفسير. بلا شبكة. القواعد والنقاط في
/// `lib/models/challenge.dart`.
class ChallengeScreen extends StatefulWidget {
  const ChallengeScreen({super.key, required this.levelCode});

  final String levelCode;

  /// يختار المجموعة ويخلّط الخيارات (التستات تنجم تبدّلو).
  static Random Function() createRandom = Random.new;

  static Future<void> open(BuildContext context, String levelCode) async {
    if (!ensurePlus(context, levelCode)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChallengeScreen(levelCode: levelCode),
      ),
    );
  }

  @override
  State<ChallengeScreen> createState() => _ChallengeScreenState();
}

class _ChallengeScreenState extends State<ChallengeScreen> {
  late final Random _random = ChallengeScreen.createRandom();

  ChallengeSet? _set;
  List<ChallengeQuestion> _questions = const [];

  /// أجوبة التحدّي كي يكمل؛ null وقت اللعب.
  List<ChallengeAnswer>? _answers;
  Duration _elapsed = Duration.zero;

  // النتيجة.
  int _earnedXp = 0;
  bool _newBest = false;

  bool get _started => _set != null;
  bool get _playing => _started && _answers == null;

  int get _correct =>
      _answers!.where((a) => a.choice == a.question.answer).length;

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
      _answers = null;
    });
  }

  void _finish(List<ChallengeAnswer> answers, Duration elapsed) {
    _answers = answers;
    _elapsed = elapsed;
    _record();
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
              : _playing
              ? ChallengePlay(
                  key: ObjectKey(_questions),
                  questions: _questions,
                  random: _random,
                  onFinished: _finish,
                )
              : _Result(
                  answers: _answers!,
                  correct: _correct,
                  elapsed: _elapsed,
                  earnedXp: _earnedXp,
                  newBest: _newBest,
                  levelCode: widget.levelCode,
                  onAgain: _start,
                ),
        ),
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
                  ChallengeRule(icon: icon, text: text),
              ],
            ),
          ),
        ],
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

  final List<ChallengeAnswer> answers;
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
    return ContentWidth(
      child: Column(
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
                          challengeSpeedBonus(
                            correct: correct,
                            elapsed: elapsed,
                          ),
                        ),
                      ])
                        Text(line, textAlign: TextAlign.center, style: onDark),
                      if (earnedXp > 0) ...[
                        const SizedBox(height: 12),
                        EarnedXp(
                          xp: earnedXp,
                          key: const ValueKey('challenge-xp'),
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
                    WrongAnswerCard(
                      key: ValueKey('wrong-${a.question.key}'),
                      answered: a,
                    ),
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
      ),
    );
  }
}
