import 'dart:async';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/challenge_catalog.dart';
import '../../l10n/l10n.dart';
import '../../models/battle.dart';
import '../../models/challenge.dart';
import '../../services/battle_backend.dart' show SyncFailure, SyncProblem;
import '../../services/screen_guard.dart';
import '../../services/share_text.dart';
import '../../state/account_controller.dart';
import '../../state/battle_controller.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/confetti.dart';
import '../../widgets/reward_motion.dart';
import '../../widgets/step_layout.dart';
import '../challenge/challenge_play.dart';
import '../subscription/plus_gate.dart';
import 'battles_screen.dart';
import '../../widgets/page_width.dart';

typedef BattleStatus = ({
  String text,
  IconData icon,
  Color background,
  Color foreground,
});

/// وين وصلت المعركة بالنسبة لـ[uid]. الربح بالذهبي، والدور متاعو بالأحمر.
BattleStatus battleStatus(
  AppLocalizations l10n,
  Battle battle,
  String uid,
  BattleOpponent? opponent,
  DateTime now,
) {
  BattleStatus grey(String text, IconData icon) => (
    text: text,
    icon: icon,
    background: AppColors.neutralGray,
    foreground: AppColors.black,
  );
  switch (battle.turnOf(uid, now)) {
    case BattleTurn.play:
      return (
        text: l10n.battleYourTurn,
        icon: Icons.play_arrow,
        background: AppColors.red,
        foreground: AppColors.white,
      );
    case BattleTurn.running:
      return grey(l10n.battleRunning, Icons.timer_outlined);
    case BattleTurn.forfeited:
      return grey(l10n.battleForfeited, Icons.timer_off_outlined);
    case BattleTurn.missed:
      return grey(l10n.battleMissed, Icons.timer_off_outlined);
    case BattleTurn.done:
      break;
  }
  if (opponent == null) {
    return battle.isExpired(now)
        ? grey(l10n.battleNoOpponent, Icons.timer_off_outlined)
        : grey(l10n.battleWaitingOpponent, Icons.hourglass_empty);
  }
  return switch (battle.outcome(uid, opponent, now)) {
    BattleOutcome.waiting => grey(
      l10n.battleWaitingPlay,
      Icons.hourglass_empty,
    ),
    BattleOutcome.won => (
      text: l10n.battleWon,
      icon: Icons.emoji_events,
      background: AppColors.gold,
      foreground: AppColors.black,
    ),
    BattleOutcome.draw => grey(l10n.battleDraw, Icons.balance),
    BattleOutcome.lost => (
      text: l10n.battleLost,
      icon: Icons.sentiment_satisfied_outlined,
      background: AppColors.neutralGray,
      foreground: AppColors.black,
    ),
  };
}

/// معركة: الانتظار (الرمز، الخصم، «ابدأ»)، اللعب، بعث النتيجة، والنتيجة.
class BattleScreen extends StatefulWidget {
  const BattleScreen({super.key, required this.battleId});

  final String battleId;

  static Future<void> open(BuildContext context, String battleId) async {
    // المعارك الكل من A1 لفوق: حتى وحدة ما هي مجانية.
    if (!ensurePlus(context, challengeLevels.first)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => BattleScreen(battleId: battleId)),
    );
  }

  @override
  State<BattleScreen> createState() => _BattleScreenState();
}

class _BattleScreenState extends State<BattleScreen> {
  final _play = GlobalKey<ChallengePlayState>();

  /// يخلّط الخيارات من الرمز: نفس الترتيب للزوز.
  late final _random = Random(
    widget.battleId.codeUnits.fold<int>(7, (h, c) => h * 31 % 999983 + c),
  );

  /// أسئلة المعركة بترتيب المجموعة، وقت اللعب وبعدو.
  List<ChallengeQuestion>? _questions;
  List<ChallengeAnswer>? _answers;
  Duration _elapsed = Duration.zero;
  bool _busy = false;
  String? _error;

  /// النتيجة وصلت (ولا الوقت فات).
  bool _settled = false;
  int _earnedXp = 0;

  bool get _playing => _questions != null && _answers == null;
  bool get _unsent => _answers != null && !_settled;

  BattleController get _controller => AccountScope.maybeOf(context)!.battles!;

  Future<void> _start(Battle battle) async {
    final l10n = context.l10n;
    final controller = _controller;
    final set = controller.setOf(battle);
    if (set == null) {
      setState(() => _error = l10n.battleNotAvailable);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final started = await controller.start(battle.id);
      if (!mounted) return;
      if (started) {
        _questions = ChallengeCatalog.questions(
          set,
          ProgressScope.of(context).levelDefinitions,
          l10n,
        );
      } else {
        _error = l10n.battleAlreadyStarted;
      }
    } on SyncFailure catch (e) {
      _error = battleProblem(l10n, e.problem);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _finish(List<ChallengeAnswer> answers, Duration elapsed) {
    _answers = answers;
    _elapsed = elapsed;
    unawaited(_send());
  }

  Future<void> _send() async {
    final l10n = context.l10n;
    final controller = _controller;
    final progress = ProgressScope.of(context);
    final before = progress.xpToday;
    final choices = {for (final a in _answers!) a.question.key: a.choice};
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await controller.finish(
        widget.battleId,
        [
          for (final q in _questions!)
            switch (choices[q.key]) {
              final choice? => q.options.indexOf(choice),
              null => battleNoAnswer,
            },
        ],
        correct: _answers!.where((a) => a.choice == a.question.answer).length,
        answering: _elapsed,
      );
      _settled = true;
      _earnedXp = progress.xpToday - before;
    } on SyncFailure catch (e) {
      _error = e.problem == SyncProblem.offline
          ? l10n.battleSendFailed
          : battleProblem(l10n, e.problem);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmExit() async {
    final l10n = context.l10n;
    final playing = _playing;
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.battleExitQuestion),
        content: Text(
          playing ? l10n.battleExitMessage : l10n.battleUnsentMessage,
        ),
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
    if (leave != true || !mounted) return;
    if (_playing) {
      _play.currentState?.giveUp();
    } else if (!playing && _unsent) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final account = AccountScope.maybeOf(context);
    final controller = account?.battles;
    final uid = account?.user?.uid;
    if (controller == null) return const SizedBox.shrink();
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final battle = controller.battle(widget.battleId);
        final body = battle == null || uid == null
            ? const Center(child: CircularProgressIndicator())
            : _body(context, controller, battle, uid);
        return PopScope(
          canPop: !_playing && !_unsent,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _confirmExit();
          },
          child: Scaffold(
            appBar: AppBar(
              title: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(context.l10n.battleName),
              ),
              actions: [
                if (battle != null)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 16),
                    child: LevelCodeBadge(code: battle.levelCode),
                  ),
              ],
            ),
            // حتى النتيجة فيها أسئلة، والخصم ينجم مازال ما لعبش.
            body: _questions == null ? body : SecureScreen(child: body),
          ),
        );
      },
    );
  }

  Widget _body(
    BuildContext context,
    BattleController controller,
    Battle battle,
    String uid,
  ) {
    if (_playing) {
      final questions = _questions!;
      return ChallengePlay(
        key: _play,
        questions: [for (final i in battle.order) questions[i]],
        random: _random,
        onFinished: _finish,
      );
    }
    if (_unsent) return _Sending(busy: _busy, error: _error, onRetry: _send);
    if (!_settled && battle.turnOf(uid, controller.now) == BattleTurn.play) {
      return _Lobby(
        battle: battle,
        uid: uid,
        now: controller.now,
        busy: _busy,
        error: _error,
        onStart: () => _start(battle),
      );
    }
    return _Result(
      battle: battle,
      uid: uid,
      now: controller.now,
      answers: _answers ?? const [],
      earnedXp: _earnedXp,
      error: _error,
    );
  }
}

/// قبل اللعب: الرمز (معركة صاحبو)، الخصم، والقواعد.
class _Lobby extends StatelessWidget {
  const _Lobby({
    required this.battle,
    required this.uid,
    required this.now,
    required this.busy,
    required this.error,
    required this.onStart,
  });

  final Battle battle;
  final String uid;
  final DateTime now;
  final bool busy;
  final String? error;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final opponent = battle.opponentsOf(uid, now).firstOrNull;
    return StepLayout(
      header: l10n.challengeSummary(
        l10n.countQuestions(challengeQuestionCount),
        l10n.countSeconds(challengeQuestionTime.inSeconds),
      ),
      bottom: StepButton(
        key: const ValueKey('battle-start'),
        label: l10n.battleStart,
        icon: Icons.timer_outlined,
        onPressed: busy ? null : onStart,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (error case final error?) ...[
            ResultBanner(
              good: false,
              text: error,
              textKey: const ValueKey('battle-error'),
            ),
            const SizedBox(height: 12),
          ],
          if (_needsFriend(battle, uid))
            _CodeCard(code: battle.id)
          else
            AppCard(
              key: const ValueKey('battle-opponent'),
              tone: CardTone.dark,
              child: Row(
                children: [
                  IconBubble(
                    icon: opponent == null
                        ? Icons.hourglass_empty
                        : Icons.sports_kabaddi,
                    background: AppColors.gold,
                    foreground: AppColors.black,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          opponent == null
                              ? l10n.battleWaitingOpponent
                              : l10n.battleVs(
                                  battleStudent(l10n, opponent.uid),
                                ),
                          style: textTheme.titleLarge?.copyWith(
                            color: AppColors.rewardOnDark,
                          ),
                        ),
                        if (opponent != null && opponent.recorded)
                          Text(
                            l10n.battleRecorded,
                            key: const ValueKey('battle-recorded'),
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.onDark,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 12),
          AppCard(
            child: Column(
              children: [
                ChallengeRule(
                  icon: Icons.timer_outlined,
                  text: l10n.challengeRuleTime(
                    l10n.countSeconds(challengeQuestionTime.inSeconds),
                  ),
                ),
                ChallengeRule(
                  icon: Icons.bolt,
                  text: l10n.challengeRulePoints(challengeSpeedMinCorrect),
                ),
                ChallengeRule(
                  icon: Icons.lock_clock_outlined,
                  text: l10n.battleRuleOnce,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// معركة برمز، وصاحبو مازال ما دخلش.
bool _needsFriend(Battle battle, String uid) =>
    !battle.open && battle.host == uid && battle.guest.isEmpty;

/// الرمز بالكبير، والنسخ والإرسال.
class _CodeCard extends StatefulWidget {
  const _CodeCard({required this.code});

  final String code;

  @override
  State<_CodeCard> createState() => _CodeCardState();
}

class _CodeCardState extends State<_CodeCard> {
  bool _copied = false;

  Future<void> _copy() async {
    final text = context.l10n.battleInvite(widget.code);
    await Clipboard.setData(ClipboardData(text: text));
    // في البطاقة، موش SnackBar: كان يغطّي زرّ «ابدأ».
    if (mounted) setState(() => _copied = true);
  }

  Future<void> _share() async {
    final sent = await shareText(context.l10n.battleInvite(widget.code));
    if (!sent && mounted) await _copy();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final code = widget.code;
    return AppCard(
      key: const ValueKey('battle-code-card'),
      tone: CardTone.dark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.battleCode,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(color: AppColors.onDark),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '${code.substring(0, 4)} ${code.substring(4)}',
              key: const ValueKey('battle-code-text'),
              textDirection: TextDirection.ltr,
              style: textTheme.headlineMedium?.copyWith(
                color: AppColors.rewardOnDark,
                fontWeight: FontWeight.w700,
                letterSpacing: 3,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _copied ? l10n.battleCopied : l10n.battleCodeHint,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: _copied ? AppColors.rewardOnDark : AppColors.onDark,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                key: const ValueKey('battle-share'),
                onPressed: _share,
                icon: const Icon(Icons.share_outlined),
                label: Text(l10n.battleShare),
              ),
              OutlinedButton.icon(
                key: const ValueKey('battle-copy'),
                onPressed: _copy,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.onDark,
                  side: const BorderSide(color: AppColors.onDarkMuted),
                ),
                icon: Icon(_copied ? Icons.check : Icons.copy),
                label: Text(l10n.battleCopy),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Sending extends StatelessWidget {
  const _Sending({
    required this.busy,
    required this.error,
    required this.onRetry,
  });

  final bool busy;
  final String? error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PageBody(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (error case final error? when !busy) ...[
                ResultBanner(
                  good: false,
                  text: error,
                  textKey: const ValueKey('battle-send-error'),
                ),
                const SizedBox(height: 16),
                StepButton(
                  key: const ValueKey('battle-send-again'),
                  label: l10n.tryAgain,
                  icon: Icons.refresh,
                  onPressed: onRetry,
                ),
              ] else ...[
                const Center(child: CircularProgressIndicator()),
                const SizedBox(height: 16),
                Text(l10n.battleSending, textAlign: TextAlign.center),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// النتيجة ضدّ كل خصم، ومن بعد أغلاط الطالب (كي يلعب توّا).
class _Result extends StatelessWidget {
  const _Result({
    required this.battle,
    required this.uid,
    required this.now,
    required this.answers,
    required this.earnedXp,
    required this.error,
  });

  final Battle battle;
  final String uid;
  final DateTime now;
  final List<ChallengeAnswer> answers;
  final int earnedXp;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final mine = battle.scoreOf(uid);
    final opponents = battle.opponentsOf(uid, now);
    final wrong = [
      for (final a in answers)
        if (a.choice != a.question.answer) a,
    ];
    final won = opponents.any(
      (o) => battle.outcome(uid, o, now) == BattleOutcome.won,
    );
    final result = PageBody(
      child: ListView(
        key: const ValueKey('battle-result'),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          if (error case final error?) ...[
            ResultBanner(
              good: false,
              text: error,
              textKey: const ValueKey('battle-error'),
            ),
            const SizedBox(height: 12),
          ],
          if (opponents.isEmpty)
            _Versus(battle: battle, uid: uid, opponent: null, now: now)
          else
            for (final (i, opponent) in opponents.indexed) ...[
              if (i > 0) const SizedBox(height: 12),
              _Versus(battle: battle, uid: uid, opponent: opponent, now: now),
            ],
          if (_needsFriend(battle, uid) && !battle.isExpired(now)) ...[
            const SizedBox(height: 12),
            _CodeCard(code: battle.id),
          ],
          if (mine != null) ...[
            const SizedBox(height: 12),
            AppCard(
              child: Column(
                children: [
                  Text(
                    l10n.challengeCorrect(mine.correct, challengeQuestionCount),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    l10n.challengeTime(
                      l10n.countSeconds((mine.ms / 1000).ceil()),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (earnedXp > 0)
                    EarnedXp(
                      xp: earnedXp,
                      key: const ValueKey('battle-xp'),
                      style: textTheme.titleLarge?.copyWith(
                        color: AppColors.reward,
                      ),
                    ),
                ],
              ),
            ),
          ],
          if (answers.isNotEmpty) ...[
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
        ],
      ),
    );
    return Stack(
      children: [
        result,
        if (won) const Positioned.fill(child: Confetti()),
      ],
    );
  }
}

/// «أنت 90 · طالب 4821 80»، ومن ربح.
class _Versus extends StatelessWidget {
  const _Versus({
    required this.battle,
    required this.uid,
    required this.opponent,
    required this.now,
  });

  final Battle battle;
  final String uid;
  final BattleOpponent? opponent;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final opponent = this.opponent;
    final status = battleStatus(l10n, battle, uid, opponent, now);
    final turn = battle.turnOf(uid, now);
    // نتيجة الخصم تظهر كي يكمل الطالب (ولا يفوتو الوقت).
    final showTheirs = turn != BattleTurn.play && turn != BattleTurn.running;
    final outcome = opponent != null && turn == BattleTurn.done
        ? battle.outcome(uid, opponent, now)
        : null;
    return AppCard(
      tone: CardTone.dark,
      child: Column(
        children: [
          if (outcome == BattleOutcome.won)
            const WinCup(key: ValueKey('battle-cup'))
          else
            IconBubble(
              icon: status.icon,
              background: status.background,
              foreground: status.foreground,
              size: 64,
            ),
          const SizedBox(height: 10),
          Text(
            status.text,
            key: ValueKey('battle-outcome-${opponent?.uid ?? ''}'),
            textAlign: TextAlign.center,
            style: textTheme.titleLarge?.copyWith(
              color: AppColors.rewardOnDark,
            ),
          ),
          if (outcome == BattleOutcome.lost) ...[
            const SizedBox(height: 6),
            Text(
              l10n.battleLostCheer,
              key: const ValueKey('battle-lost-cheer'),
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: AppColors.onDark),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _Side(
                  key: const ValueKey('battle-mine'),
                  name: l10n.leaderboardYou,
                  points: battle.scoreOf(uid)?.points,
                ),
              ),
              if (opponent != null)
                Expanded(
                  child: _Side(
                    key: ValueKey('battle-theirs-${opponent.uid}'),
                    name: battleStudent(l10n, opponent.uid),
                    note: opponent.recorded
                        ? l10n.battleRecorded
                        : opponent.finished && opponent.score == null
                        ? l10n.battleDidNotPlay
                        : null,
                    points: showTheirs ? opponent.score?.points : null,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Side extends StatelessWidget {
  const _Side({super.key, required this.name, required this.points, this.note});

  final String name;
  final int? points;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final muted = textTheme.bodyMedium?.copyWith(color: AppColors.onDark);
    return Column(
      children: [
        Text(name, textAlign: TextAlign.center, style: muted),
        Text(
          points == null ? '–' : '$points',
          textDirection: TextDirection.ltr,
          style: textTheme.headlineMedium?.copyWith(
            color: AppColors.onDark,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (note case final note?)
          Text(
            note,
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(color: AppColors.onDarkMuted),
          ),
      ],
    );
  }
}
