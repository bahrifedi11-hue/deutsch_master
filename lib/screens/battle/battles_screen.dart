import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/battle.dart';
import '../../models/challenge.dart';
import '../../models/leaderboard.dart' show studentNumber;
import '../../models/motivation.dart' show Xp;
import '../../services/battle_backend.dart' show SyncFailure, SyncProblem;
import '../../state/account_controller.dart';
import '../../state/battle_controller.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../account/account_screen.dart';
import '../challenge/challenge_play.dart';
import '../subscription/plus_gate.dart';
import 'battle_screen.dart';
import '../../widgets/page_width.dart';

/// «طالب 4821»، نفس الرقم في الترتيب. ما فماش أسماء يكتبها الطالب.
String battleStudent(AppLocalizations l10n, String uid) => uid == deletedStudent
    ? l10n.battleDeletedStudent
    : l10n.leaderboardStudent(studentNumber(uid));

String battleProblem(AppLocalizations l10n, SyncProblem problem) =>
    problem == SyncProblem.offline ? l10n.battleOffline : l10n.battleFailed;

/// الدروس الأولى والأخيرة في ربع من المستوى.
(int, int) battleLessons(
  ProgressController progress,
  String levelCode,
  int quarter,
) {
  final count = progress.levelDefinitions
      .firstWhere((l) => l.code == levelCode)
      .lessons
      .length;
  return (
    challengeQuarterEnd(count, quarter - 1) + 1,
    challengeQuarterEnd(count, quarter),
  );
}

/// المعارك: معركة جديدة (عشوائية، صاحب، ولا رمز)، ومعارك الطالب. بلا حساب:
/// زرّ الدخول برك.
class BattlesScreen extends StatefulWidget {
  const BattlesScreen({super.key, required this.levelCode});

  final String levelCode;

  static Future<void> open(BuildContext context, String levelCode) async {
    if (!ensurePlus(context, levelCode)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BattlesScreen(levelCode: levelCode),
      ),
    );
  }

  @override
  State<BattlesScreen> createState() => _BattlesScreenState();
}

class _BattlesScreenState extends State<BattlesScreen> {
  BattleController? _controller;

  /// ربع المعارك الجديدة؛ null = آخر ربع مفتوح.
  int? _quarter;
  bool _busy = false;
  SyncProblem? _problem;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = AccountScope.maybeOf(context)?.battles;
    if (controller == _controller) return;
    _controller?.removeListener(_loadIfNeeded);
    _controller = controller?..addListener(_loadIfNeeded);
    // بعد البناء: التحميل ينادي notifyListeners.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(controller?.refresh());
    });
  }

  /// الطالب دخل بحسابو والشاشة مفتوحة.
  void _loadIfNeeded() {
    if (_controller case final c? when c.needsLoad) unawaited(c.refresh());
  }

  @override
  void dispose() {
    _controller?.removeListener(_loadIfNeeded);
    super.dispose();
  }

  Future<void> _new(Future<Battle> Function() find) async {
    setState(() {
      _busy = true;
      _problem = null;
    });
    try {
      final battle = await find();
      if (mounted) unawaited(BattleScreen.open(context, battle.id));
    } on SyncFailure catch (e) {
      _problem = e.problem;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _enterCode(BattleController controller) async {
    final battle = await showDialog<Battle>(
      context: context,
      builder: (_) => _CodeDialog(controller: controller),
    );
    if (battle != null && mounted) {
      unawaited(BattleScreen.open(context, battle.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final account = AccountScope.maybeOf(context);
    final controller = account?.battles;
    if (account == null || controller == null) return const SizedBox.shrink();
    final user = account.user;
    final canPlay = user != null && user.emailVerified;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          title: FittedBox(fit: BoxFit.scaleDown, child: Text(l10n.battleName)),
          actions: [
            if (canPlay)
              IconButton(
                key: const ValueKey('battles-refresh'),
                tooltip: l10n.battleRefresh,
                onPressed: controller.loading
                    ? null
                    : () => controller.refresh(force: true),
                icon: const Icon(Icons.refresh),
              ),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 16),
              child: LevelCodeBadge(code: widget.levelCode),
            ),
          ],
        ),
        body: PageBody(
          child: RefreshIndicator(
            onRefresh: () => controller.refresh(force: true),
            child: ListView(
              key: const ValueKey('battles-list'),
              physics: const AlwaysScrollableScrollPhysics(),
              padding: AppSpacing.page,
              children: [
                if (user == null)
                  _AccountCard(
                    key: const ValueKey('battles-guest'),
                    text: l10n.battleGuest,
                    button: l10n.battleSignIn,
                  )
                else if (!canPlay)
                  _AccountCard(
                    key: const ValueKey('battles-verify'),
                    text: l10n.battleVerify,
                    button: l10n.accountManage,
                  )
                else
                  ..._newBattle(context, controller, user.uid),
                if (canPlay) ..._mine(context, controller, user.uid),
                const SizedBox(height: 16),
                const _Rules(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _newBattle(
    BuildContext context,
    BattleController controller,
    String uid,
  ) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final level = widget.levelCode;
    final quarters = progress.battleQuarters(level);
    final quarter = quarters.contains(_quarter)
        ? _quarter
        : quarters.lastOrNull;
    return [
      AppCard(
        tone: CardTone.dark,
        child: Row(
          children: [
            const IconBubble(
              icon: Icons.sports_kabaddi,
              background: AppColors.gold,
              foreground: AppColors.black,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.battleMyName,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.onDarkMuted,
                    ),
                  ),
                  Text(
                    battleStudent(l10n, uid),
                    key: const ValueKey('battles-my-name'),
                    style: textTheme.titleLarge?.copyWith(
                      color: AppColors.rewardOnDark,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      if (quarter == null)
        Text(
          l10n.challengeLocked(
            l10n.countLessonsOblique(battleLessons(progress, level, 1).$2),
          ),
          style: textTheme.bodyMedium,
        )
      else ...[
        Text(l10n.battleQuarter, style: textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final q in quarters)
              ChoiceChip(
                key: ValueKey('battle-quarter-$q'),
                label: Text(switch (battleLessons(progress, level, q)) {
                  (final from, final to) => l10n.battleQuarterLessons(from, to),
                }),
                selected: q == quarter,
                onSelected: _busy ? null : (_) => setState(() => _quarter = q),
              ),
          ],
        ),
        const SizedBox(height: 12),
        _WideButton(
          key: const ValueKey('battle-random'),
          filled: true,
          icon: Icons.shuffle,
          label: l10n.battleRandom,
          onPressed: _busy
              ? null
              : () => _new(() => controller.findRandom(level, quarter)),
        ),
        const SizedBox(height: 8),
        _WideButton(
          key: const ValueKey('battle-friend'),
          icon: Icons.group_add_outlined,
          label: l10n.battleFriend,
          onPressed: _busy
              ? null
              : () => _new(() => controller.challengeFriend(level, quarter)),
        ),
      ],
      const SizedBox(height: 8),
      _WideButton(
        key: const ValueKey('battle-code'),
        icon: Icons.keyboard_outlined,
        label: l10n.battleHaveCode,
        onPressed: _busy ? null : () => _enterCode(controller),
      ),
      if (_busy) ...[
        const SizedBox(height: 12),
        const LinearProgressIndicator(),
      ],
      if (_problem case final problem?) ...[
        const SizedBox(height: 12),
        ResultBanner(
          good: false,
          text: battleProblem(l10n, problem),
          textKey: const ValueKey('battle-error'),
        ),
      ],
    ];
  }

  List<Widget> _mine(
    BuildContext context,
    BattleController controller,
    String uid,
  ) {
    final l10n = context.l10n;
    final battles = controller.battles;
    return [
      const SizedBox(height: 24),
      Text(l10n.battleMine, style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 10),
      if (controller.problem case final problem?) ...[
        ResultBanner(
          good: false,
          text: battleProblem(l10n, problem),
          textKey: const ValueKey('battles-load-error'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          key: const ValueKey('battles-retry'),
          onPressed: controller.loading
              ? null
              : () => controller.refresh(force: true),
          child: Text(l10n.tryAgain),
        ),
        const SizedBox(height: 12),
      ],
      if (battles == null) ...[
        if (controller.problem == null)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          ),
      ] else if (battles.isEmpty)
        AppCard(
          key: const ValueKey('battles-empty'),
          child: Text(l10n.battleNone),
        )
      else
        for (final battle in battles)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _BattleTile(battle: battle, uid: uid, now: controller.now),
          ),
    ];
  }
}

class _WideButton extends StatelessWidget {
  const _WideButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.filled = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    const size = Size.fromHeight(50);
    final text = Text(label, textAlign: TextAlign.center);
    return filled
        ? FilledButton.icon(
            onPressed: onPressed,
            style: FilledButton.styleFrom(minimumSize: size),
            icon: Icon(icon),
            label: text,
          )
        : OutlinedButton.icon(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(minimumSize: size),
            icon: Icon(icon),
            label: text,
          );
  }
}

/// بلا حساب ولا تأكيد: علاش، والزرّ يفتح الحساب.
class _AccountCard extends StatelessWidget {
  const _AccountCard({super.key, required this.text, required this.button});

  final String text;
  final String button;

  @override
  Widget build(BuildContext context) => AppCard(
    tone: CardTone.dark,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: AppColors.onDark),
        ),
        const SizedBox(height: 12),
        FilledButton(
          key: const ValueKey('battles-account'),
          onPressed: () => AccountScreen.open(context),
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          child: Text(button, textAlign: TextAlign.center),
        ),
      ],
    ),
  );
}

class _Rules extends StatelessWidget {
  const _Rules();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      child: Column(
        children: [
          for (final (icon, text) in [
            (
              Icons.people_outline,
              l10n.battleRuleSame(l10n.countDaysOblique(battleLifetime.inDays)),
            ),
            (Icons.lock_clock_outlined, l10n.battleRuleOnce),
            (Icons.shuffle, l10n.battleRuleRandom),
            (
              Icons.star_outline,
              l10n.battleRuleXp(
                Xp.challengeTried,
                Xp.challengeWon - Xp.challengeTried,
                ProgressScope.of(context).challengeXpToday,
                Xp.challengeDailyCap,
              ),
            ),
          ])
            ChallengeRule(icon: icon, text: text),
        ],
      ),
    );
  }
}

/// معركة في القائمة: ضدّ شكون، وين وصلت، والنتيجتين كي يكملو الزوز.
class _BattleTile extends StatelessWidget {
  const _BattleTile({
    required this.battle,
    required this.uid,
    required this.now,
  });

  final Battle battle;
  final String uid;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final opponent = battle.opponentsOf(uid, now).firstOrNull;
    final status = battleStatus(l10n, battle, uid, opponent, now);
    final mine = battle.scoreOf(uid)?.points;
    final theirs = opponent?.score?.points;
    // قبل ما يلعب، نتيجة الخصم ما تظهرش.
    final both = mine != null && theirs != null;
    return AppCard(
      key: ValueKey('battle-${battle.id}'),
      tone: battle.turnOf(uid, now) == BattleTurn.play
          ? CardTone.red
          : CardTone.white,
      onTap: () => BattleScreen.open(context, battle.id),
      child: Row(
        children: [
          IconBubble(
            icon: status.icon,
            background: status.background,
            foreground: status.foreground,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  opponent == null
                      ? battle.open
                            ? l10n.battleRandom
                            : l10n.battleFriend
                      : l10n.battleVs(battleStudent(l10n, opponent.uid)),
                  style: textTheme.titleMedium,
                ),
                Text(status.text, style: textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            children: [
              LevelCodeBadge(code: battle.levelCode),
              if (both) ...[
                const SizedBox(height: 4),
                Text(
                  '$mine – $theirs',
                  textDirection: TextDirection.ltr,
                  style: textTheme.titleMedium,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// يكتب رمز صاحبو، ولا يلصق الرسالة الكل.
class _CodeDialog extends StatefulWidget {
  const _CodeDialog({required this.controller});

  final BattleController controller;

  @override
  State<_CodeDialog> createState() => _CodeDialogState();
}

class _CodeDialogState extends State<_CodeDialog> {
  final _text = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    final l10n = context.l10n;
    final progress = ProgressScope.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    String? error;
    try {
      final (:battle, :problem) = await widget.controller.joinByCode(
        _text.text,
      );
      if (!mounted) return;
      if (problem == null) return Navigator.of(context).pop(battle);
      error = switch (problem) {
        BattleJoinProblem.notFound => l10n.battleNotFound,
        BattleJoinProblem.full => l10n.battleFull,
        BattleJoinProblem.expired => l10n.battleExpired,
        BattleJoinProblem.locked => switch (battleLessons(
          progress,
          battle!.levelCode,
          battle.quarter,
        )) {
          (final from, final to) => l10n.battleLocked(
            GermanText.isolate(battle.levelCode),
            from,
            to,
          ),
        },
      };
    } on SyncFailure catch (e) {
      error = battleProblem(l10n, e.problem);
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.battleJoinTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            key: const ValueKey('battle-code-field'),
            controller: _text,
            autofocus: true,
            autocorrect: false,
            enableSuggestions: false,
            textDirection: TextDirection.ltr,
            textAlign: TextAlign.center,
            textCapitalization: TextCapitalization.characters,
            onSubmitted: _busy ? null : (_) => _join(),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.battleJoinHint,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          if (_error case final error?) ...[
            const SizedBox(height: 12),
            ResultBanner(
              good: false,
              text: error,
              textKey: const ValueKey('battle-code-error'),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const ValueKey('battle-code-join'),
          onPressed: _busy ? null : _join,
          child: Text(l10n.battleJoin),
        ),
      ],
    );
  }
}
