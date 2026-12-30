import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/day.dart';
import '../../models/leaderboard.dart';
import '../../models/motivation.dart' show weekStart;
import '../../services/auth_service.dart';
import '../../services/leaderboard_backend.dart' show SyncProblem;
import '../../services/sfx.dart';
import '../../state/account_controller.dart';
import '../../state/leaderboard_controller.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/reward_motion.dart';
import '../account/account_screen.dart';
import 'nickname_dialog.dart';
import '../../widgets/page_width.dart';

/// الاسم اللي يظهر: «طالب 4821»، ولا المستعار كان [LeaderboardController.nicknames]
/// مفتوحة. البريد ما يوصلش لهنا أصلاً.
String leaderboardName(AppLocalizations l10n, String uid, String name) =>
    name.isEmpty || !LeaderboardController.nicknames
    ? l10n.leaderboardStudent(studentNumber(uid))
    : name;

final _rtl = RegExp(r'[\u0590-\u08FF]');

/// اتجاه الاسم من حروفو، موش من لغة الشرح («Lina_7» وسط العربية).
TextDirection _directionOf(String name) =>
    _rtl.hasMatch(name) ? TextDirection.rtl : TextDirection.ltr;

String _shortDate(Day day) {
  final [_, m, d] = '$day'.split('-');
  return '$d/$m';
}

/// ترتيب الأسبوع: أعلى 50، وبلاصة الطالب. بلا حساب: يتشاف برك.
class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  static Future<void> open(BuildContext context) => Navigator.of(context)
      .push(MaterialPageRoute<void>(builder: (_) => const LeaderboardScreen()));

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  LeaderboardController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = AccountScope.maybeOf(context)?.leaderboard;
    if (controller == _controller) return;
    _controller?.removeListener(_loadIfNeeded);
    _controller = controller?..addListener(_loadIfNeeded);
    // بعد البناء: التحميل ينادي notifyListeners.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(controller?.refresh());
    });
  }

  /// الحساب تبدّل، ولا الطالب دخل للترتيب والشاشة مفتوحة.
  void _loadIfNeeded() {
    if (_controller case final c? when c.needsLoad) unawaited(c.refresh());
  }

  @override
  void dispose() {
    _controller
      ?..removeListener(_loadIfNeeded)
      ..climbSeen();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final account = AccountScope.maybeOf(context);
    final controller = account?.leaderboard;
    if (account == null || controller == null) return const SizedBox.shrink();
    final start = weekStart(ProgressScope.of(context).today);
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          // العنوان الفرنسي طويل على الشاشات الصغار: يصغر وما يتقصّش.
          title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(l10n.leaderboardTitle),
          ),
          actions: [
            IconButton(
              key: const ValueKey('leaderboard-refresh'),
              tooltip: l10n.leaderboardRefresh,
              onPressed: controller.loading
                  ? null
                  : () => controller.refresh(force: true),
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: PageBody(
          child: RefreshIndicator(
            onRefresh: () => controller.refresh(force: true),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: AppSpacing.page,
              children: [
                CardTitle(
                  icon: Icons.emoji_events_outlined,
                  title: l10n.weeklyRange(
                    _shortDate(start),
                    _shortDate(start.addDays(6)),
                  ),
                  subtitle: l10n.leaderboardReset,
                ),
                const SizedBox(height: 14),
                if (account.user case final user?)
                  _MyCard(user: user, controller: controller)
                else
                  const _GuestCard(),
                if (controller.climbed > 0)
                  if (controller.board?.myRank case final rank?) ...[
                    const SizedBox(height: 12),
                    _ClimbBanner(rank: rank),
                  ],
                if (controller.overtakenBy case final e?) ...[
                  const SizedBox(height: 12),
                  AppCard(
                    key: const ValueKey('leaderboard-overtaken'),
                    tone: CardTone.gold,
                    child: Row(
                      children: [
                        const Icon(Icons.trending_up, color: AppColors.reward),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            l10n.leaderboardOvertaken(
                              leaderboardName(l10n, e.uid, e.name),
                            ),
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                ..._board(context, controller),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _board(BuildContext context, LeaderboardController c) {
    final l10n = context.l10n;
    final board = c.board;
    return [
      if (c.loadProblem case final problem?) ...[
        ResultBanner(
          good: false,
          text: problem == SyncProblem.offline
              ? l10n.leaderboardOffline
              : l10n.leaderboardFailed,
          textKey: const ValueKey('leaderboard-error'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          key: const ValueKey('leaderboard-retry'),
          onPressed: c.loading ? null : () => c.refresh(force: true),
          child: Text(l10n.tryAgain),
        ),
        const SizedBox(height: 12),
      ],
      if (board == null) ...[
        if (c.loadProblem == null)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          ),
      ] else if (board.top.isEmpty)
        AppCard(
          key: const ValueKey('leaderboard-empty'),
          child: Text(l10n.leaderboardEmpty),
        )
      else
        _Rows(board: board, climbed: c.climbed),
      // وحدو ولا مع طلبة قلال: نشجّعوه يجيب أصحابو.
      if (board != null && board.top.length < leaderboardFewStudents) ...[
        const SizedBox(height: 8),
        AppCard(
          key: const ValueKey('leaderboard-invite'),
          tone: CardTone.gold,
          child: Row(
            children: [
              const Icon(Icons.group_add_outlined, color: AppColors.reward),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.leaderboardInvite,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ],
    ];
  }
}

/// «صعدت إلى المرتبة 3!» بسهم ذهبي.
class _ClimbBanner extends StatefulWidget {
  const _ClimbBanner({required this.rank});

  final int rank;

  @override
  State<_ClimbBanner> createState() => _ClimbBannerState();
}

class _ClimbBannerState extends State<_ClimbBanner> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) playSfx(context, Sfx.reward);
    });
  }

  @override
  Widget build(BuildContext context) => AppCard(
    key: const ValueKey('leaderboard-climb'),
    tone: CardTone.dark,
    child: Row(
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 1, end: 0),
          duration: AppMotion.of(context, rewardMotion),
          curve: Curves.easeOutBack,
          builder: (_, t, child) =>
              Transform.translate(offset: Offset(0, 22 * t), child: child),
          child: const Icon(
            Icons.arrow_upward,
            color: AppColors.rewardOnDark,
            size: 32,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            context.l10n.leaderboardClimbed(widget.rank),
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: AppColors.rewardOnDark),
          ),
        ),
      ],
    ),
  );
}

/// سطور الترتيب. كي الطالب طلع: سطرو يطلع لبلاصتو الجديدة، واللي فاتهم
/// يهبطو بلاصة.
class _Rows extends StatelessWidget {
  const _Rows({required this.board, required this.climbed});

  final Leaderboard board;
  final int climbed;

  /// أكثر من هكّا الحركة تولّي سريعة برشا.
  static const _maxSteps = 5;

  @override
  Widget build(BuildContext context) {
    final top = board.top;
    final mine = top.indexWhere((e) => e.uid == board.me?.uid);
    final steps = mine < 0
        ? 0
        : min(climbed, min(_maxSteps, top.length - 1 - mine));
    Widget row(int i, double t) => FractionalTranslation(
      translation: Offset(
        0,
        i == mine
            ? steps * t
            : i > mine && i <= mine + steps
            ? -t
            : 0,
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: _EntryRow(
          key: ValueKey('leaderboard-${top[i].uid}'),
          entry: top[i],
          rank: board.rankOf(top[i]),
          mine: i == mine,
        ),
      ),
    );
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: steps == 0 ? 0 : 1, end: 0),
      duration: AppMotion.of(context, rewardMotion),
      curve: Curves.easeInOutCubic,
      // من لوطة لفوق: سطر الطالب يترسم فوق اللي يفوتهم.
      builder: (_, t, _) => Column(
        verticalDirection: VerticalDirection.up,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [for (var i = top.length - 1; i >= 0; i--) row(i, t)],
      ),
    );
  }
}

/// بلا حساب: يشوف الترتيب، والزرّ يفتح الدخول.
class _GuestCard extends StatelessWidget {
  const _GuestCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      key: const ValueKey('leaderboard-guest'),
      tone: CardTone.dark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.leaderboardGuest,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: AppColors.onDark),
          ),
          const SizedBox(height: 12),
          FilledButton(
            key: const ValueKey('leaderboard-join'),
            onPressed: () => AccountScreen.open(context),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            child: Text(l10n.leaderboardJoin, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}

/// بلاصة الطالب (أسود وذهبي)، واسمو، والإظهار.
class _MyCard extends StatefulWidget {
  const _MyCard({required this.user, required this.controller});

  final AuthUser user;
  final LeaderboardController controller;

  @override
  State<_MyCard> createState() => _MyCardState();
}

class _MyCardState extends State<_MyCard> {
  bool _busy = false;
  bool _failed = false;

  Future<void> _setHidden(LeaderboardProfile profile, bool hidden) async {
    setState(() {
      _busy = true;
      _failed = false;
    });
    final ok = await widget.controller.saveProfile(
      profile.copyWith(hidden: hidden),
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      _failed = !ok;
    });
  }

  /// علاش ما فماش بلاصة.
  String _reason(AppLocalizations l10n) {
    final c = widget.controller;
    if (c.profile?.hidden ?? false) return l10n.leaderboardHiddenNote;
    if (c.publishProblem == SyncProblem.denied) return l10n.leaderboardDenied;
    if (c.weekXp == 0) return l10n.leaderboardNoXp;
    return l10n.leaderboardPending;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final c = widget.controller;
    final uid = widget.user.uid;
    final profile = c.profile;
    final board = c.board;
    final rank = board?.myRank;
    final name = leaderboardName(l10n, uid, profile?.nickname ?? '');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!widget.user.emailVerified) ...[
          AppCard(
            key: const ValueKey('leaderboard-verify'),
            tone: CardTone.gold,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.leaderboardVerify, style: textTheme.bodyMedium),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => AccountScreen.open(context),
                  child: Text(l10n.accountManage),
                ),
              ],
            ),
          ),
        ] else
          AppCard(
            key: const ValueKey('leaderboard-me'),
            tone: CardTone.dark,
            child: rank == null || board?.me == null
                ? Text(
                    _reason(l10n),
                    key: const ValueKey('leaderboard-reason'),
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.onDark,
                    ),
                  )
                : Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.leaderboardMyRank,
                              style: textTheme.bodySmall?.copyWith(
                                color: AppColors.onDarkMuted,
                              ),
                            ),
                            Text(
                              rank > leaderboardMaxRank
                                  ? '+$leaderboardMaxRank'
                                  : '$rank',
                              key: const ValueKey('leaderboard-rank'),
                              textDirection: TextDirection.ltr,
                              style: textTheme.headlineMedium?.copyWith(
                                color: AppColors.rewardOnDark,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '${board!.me!.xp} XP',
                        textDirection: TextDirection.ltr,
                        style: textTheme.titleLarge?.copyWith(
                          color: AppColors.rewardOnDark,
                        ),
                      ),
                    ],
                  ),
          ),
        if (profile != null) ...[
          const SizedBox(height: 12),
          AppCard(
            key: const ValueKey('leaderboard-settings'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  LeaderboardController.nicknames
                      ? l10n.leaderboardName
                      : l10n.leaderboardMyName,
                  style: textTheme.bodySmall,
                ),
                Text(
                  name,
                  key: const ValueKey('leaderboard-my-name'),
                  textDirection: _directionOf(name),
                  textAlign: _directionOf(name) == Directionality.of(context)
                      ? TextAlign.start
                      : TextAlign.end,
                  style: textTheme.titleMedium,
                ),
                if (LeaderboardController.nicknames) ...[
                  const SizedBox(height: 8),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: OutlinedButton.icon(
                      key: const ValueKey('leaderboard-edit-name'),
                      onPressed: _busy
                          ? null
                          : () => NicknameDialog.show(
                              context,
                              controller: c,
                              profile: profile,
                              fallback: leaderboardName(l10n, uid, ''),
                            ),
                      icon: const Icon(Icons.edit_outlined),
                      label: Text(l10n.leaderboardNameEdit),
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(child: Text(l10n.leaderboardShowMe)),
                    Switch(
                      key: const ValueKey('leaderboard-show-me'),
                      value: !profile.hidden,
                      onChanged: _busy
                          ? null
                          : (show) => _setHidden(profile, !show),
                    ),
                  ],
                ),
                if (_failed)
                  Text(
                    l10n.leaderboardSaveFailed,
                    key: const ValueKey('leaderboard-save-failed'),
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.wrong,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// سطر طالب: البلاصة، الاسم، والنقاط. الثلاثة الأوائل بالذهبي والأسود
/// والأحمر، وسطر الطالب نفسو بحدّ أحمر و«أنت».
class _EntryRow extends StatelessWidget {
  const _EntryRow({
    super.key,
    required this.entry,
    required this.rank,
    required this.mine,
  });

  final LeaderboardEntry entry;
  final int rank;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final name = leaderboardName(l10n, entry.uid, entry.name);
    final direction = _directionOf(name);
    final (Color bg, Color fg) = switch (rank) {
      1 => (AppColors.gold, AppColors.black),
      2 => (AppColors.black, AppColors.gold),
      3 => (AppColors.red, AppColors.white),
      _ => (AppColors.lightGray, AppColors.textPrimary),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: mine ? AppColors.redSoft : AppColors.surface,
        borderRadius: AppRadius.tileAll,
        border: Border.all(
          color: mine ? AppColors.red : AppColors.divider,
          width: mine ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text(
              '$rank',
              textDirection: TextDirection.ltr,
              textScaler: TextScaler.noScaling,
              style: textTheme.titleMedium?.copyWith(color: fg),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  name,
                  textDirection: direction,
                  textAlign: direction == Directionality.of(context)
                      ? TextAlign.start
                      : TextAlign.end,
                  style: textTheme.titleMedium,
                ),
                if (mine)
                  Text(
                    l10n.leaderboardYou,
                    style: textTheme.bodySmall?.copyWith(color: AppColors.red),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${entry.xp} XP',
            textDirection: TextDirection.ltr,
            style: textTheme.titleMedium?.copyWith(color: AppColors.reward),
          ),
        ],
      ),
    );
  }
}
