import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../models/leaderboard.dart';
import '../services/auth_service.dart';
import '../services/leaderboard_backend.dart';
import 'progress_controller.dart';
import 'sync_controller.dart';

/// الترتيب الأسبوعي. يكتب خانة الطالب بعد كل مزامنة ناجحة (فالـ XP متاع
/// حسابو، موش متاع حساب آخر على نفس الهاتف)، ويقرا الترتيب كي تتحلّ
/// الشاشة برك.
class LeaderboardController extends ChangeNotifier {
  LeaderboardController({
    required this._progress,
    required this._backend,
    required this._sync,
  }) {
    _sync.addListener(_onSync);
  }

  /// الأسماء اللي يكتبها الطالب: مسكّرة، والكل «طالب 4821». قبل ما تتفتح
  /// يلزم زرّ إبلاغ وحظر (شرط Google Play، `docs/play_store/data_safety.md`)،
  /// و`nicknamesOpen` في `firestore.rules`. تتبدّل في التستات برك.
  static bool nicknames = false;

  /// فتح الشاشة مرّة أخرى قبل المدّة هذي ما يعاودش يقرا: خطة Spark فيها
  /// 50 ألف قراءة في النهار، وكل تحميل بـ50.
  static const cacheFor = Duration(minutes: 10);

  /// حتى بالطلب («حدّث») ولا بعد نقاط جديدة.
  static const minReload = Duration(seconds: 30);

  /// قدّاش بين كل مرّتين نشوفو شكون فاتو من غير ما يحلّ الشاشة.
  static const overtakenEvery = Duration(hours: 6);

  /// قدّاش طالب نقراو في كل مرّة.
  static const overtakenReads = 5;

  final ProgressController _progress;
  final LeaderboardBackend _backend;
  final SyncController _sync;

  AuthUser? _user;
  LeaderboardProfile? _profile;
  Leaderboard? _board;
  String? _boardKey;
  DateTime? _loadedAt;
  bool _loading = false;
  SyncProblem? _loadProblem;
  SyncProblem? _publishProblem;

  /// آخر خانة تكتبت (الحساب، الأسبوع، المجموع): نفسها ما تتكتبش مرّتين.
  (String, String, int)? _published;
  bool _stale = false;
  LeaderboardEntry? _overtakenBy;
  String? _overtakenKey;
  DateTime? _overtakenAt;

  /// قدّاش بلاصة طلع من آخر زيارة هذا الأسبوع.
  int _climbed = 0;
  Future<void> _queue = Future.value();
  bool _erasing = false;
  bool _disposed = false;

  Leaderboard? get board => _boardKey == _key ? _board : null;
  bool get loading => _loading;

  /// علاش آخر تحميل فشل.
  SyncProblem? get loadProblem => _loadProblem;

  /// علاش نقاط الطالب ما تكتبتش في الترتيب.
  SyncProblem? get publishProblem => _publishProblem;

  /// الشاشة مفتوحة ويلزمها [refresh].
  bool get needsLoad =>
      !_loading && _loadProblem == null && (board == null || _loadedAt == null);

  /// طالب كان وراه (ولا موش في الترتيب) في آخر زيارة للترتيب، وتوّا قبلو:
  /// «طالب 4821 فاتك، ارجع!». الأقرب ليه.
  LeaderboardEntry? get overtakenBy =>
      _overtakenKey == _key ? _overtakenBy : null;

  /// قدّاش بلاصة طلع من آخر زيارة هذا الأسبوع (0: ما طلعش): حركة الصعود.
  int get climbed => _boardKey == _key ? _climbed : 0;

  /// الشاشة تسكّرت: الصعود تشاف، ما يتعاودش.
  void climbSeen() => _climbed = 0;

  /// اللي كانو قبلو في آخر زيارة هذا الأسبوع، ولا null.
  Set<String>? get _aheadBefore {
    final saved = _progress.store.loadLeaderboardAhead();
    if (saved?['key'] != _key) return null;
    return {...?(saved?['ahead'] as List?)?.cast<String>()};
  }

  /// يقارن [ahead] (من الأقرب ليه) مع آخر زيارة.
  void _setOvertaken(Iterable<LeaderboardEntry> ahead) {
    final before = _aheadBefore;
    _overtakenKey = _key;
    _overtakenBy = before == null
        ? null
        : ahead.where((e) => !before.contains(e.uid)).firstOrNull;
  }

  /// بعد المزامنة (التطبيق تحلّ): قراءات قلال، مرّة كل [overtakenEvery]،
  /// كان الطالب زار الترتيب هذا الأسبوع برك.
  Future<void> _checkOvertaken() async {
    final now = _progress.clock();
    if (_disposed ||
        _user == null ||
        weekXp == 0 ||
        (_profile?.hidden ?? false) ||
        _aheadBefore == null) {
      return;
    }
    if (_overtakenAt case final at?
        when now.difference(at).abs() < overtakenEvery) {
      return;
    }
    _overtakenAt = now;
    final key = _key;
    try {
      final ahead = await _backend.justAhead(
        _week,
        xp: weekXp,
        limit: overtakenReads,
      );
      if (_key != key || _disposed) return;
      _setOvertaken(ahead);
      _notify();
    } on SyncFailure {
      // موش مهمّة: المرّة الجاية.
    }
  }

  /// اختيارات الطالب؛ null كي مازالت ما تقراتش.
  LeaderboardProfile? get profile => _profile;

  String get _week => leaderboardWeek(_progress.today);
  String get _key => '$_week ${_user?.uid}';

  List<int> get _days => leaderboardDays(_progress.today, _progress.xpOn);

  /// XP الأسبوع هذا على الهاتف.
  int get weekXp => _days.fold(0, (a, b) => a + b);

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  /// الطالب دخل، خرج، ولا أكّد بريدو.
  void userChanged(AuthUser? user) {
    if (user?.uid != _user?.uid) {
      _profile = null;
      _publishProblem = null;
      _loadProblem = null;
      _published = null;
      _overtakenBy = null;
      _overtakenAt = null;
      _climbed = 0;
    }
    _user = user;
    _notify();
    unawaited(_publish());
  }

  void _onSync() {
    if (_sync.status != SyncStatus.synced) return;
    unawaited(_publish().then((_) => _checkOvertaken()));
  }

  bool get _canPublish =>
      !_disposed &&
      !_erasing &&
      (_user?.emailVerified ?? false) &&
      _sync.status == SyncStatus.synced;

  /// عملية بعد عملية: كتابتين في نفس الوقت يتلخبطو.
  Future<T> _enqueue<T>(Future<T> Function() action) {
    final result = _queue.then((_) => action());
    _queue = result.then((_) {}, onError: (_) {});
    return result;
  }

  /// يكتب XP الأسبوع كان تبدّل. ما ترميش: السبب في [publishProblem].
  Future<void> _publish() => _enqueue(() async {
    if (!_canPublish) return;
    final uid = _user!.uid;
    final (week, days) = (_week, _days);
    final xp = days.fold(0, (a, b) => a + b);
    if (_published == (uid, week, xp)) return;
    // بلا XP ما فماش خانة، والأسبوع اللي قبل يتنحّى مع أوّل نقاط.
    if (xp == 0 || (_profile?.hidden ?? false)) return;
    await _write(uid, week, days);
  });

  Future<bool> _write(
    String uid,
    String week,
    List<int> days, {
    LeaderboardProfile? profile,
  }) async {
    try {
      final saved = await _backend.publish(uid, week, days, profile: profile);
      if (_user?.uid != uid) return false;
      _profile = saved;
      _published = (uid, week, days.fold(0, (a, b) => a + b));
      _publishProblem = null;
      _stale = true;
      // أوّل مرّة يدخل للترتيب: يلزمو يشوف روحو في الحين.
      if (_board?.me == null) _loadedAt = null;
      _notify();
      return true;
    } on SyncFailure catch (e) {
      if (_user?.uid != uid) return false;
      _publishProblem = e.problem;
      _notify();
      return false;
    }
  }

  /// كي تتحلّ الشاشة ([force] = «حدّث»): يكتب نقاط الطالب ومن بعد يقرا.
  Future<void> refresh({bool force = false}) async {
    await _publish();
    if (_loading || _disposed) return;
    final key = _key;
    final uid = _user?.uid;
    final age = switch (_loadedAt) {
      final at? when _boardKey == key => _progress.clock().difference(at).abs(),
      _ => null,
    };
    final wait = force || _stale ? minReload : cacheFor;
    if (age != null && age < wait && _profileReady) return;
    _loading = true;
    _loadProblem = null;
    _notify();
    try {
      if (!_profileReady) {
        final profile = await _backend.loadProfile(uid!);
        if (_user?.uid == uid) _profile ??= profile;
      }
      final board = await _backend.load(_week, uid: uid);
      if (_key == key) {
        _board = board;
        _boardKey = key;
        _loadedAt = _progress.clock();
        _stale = false;
        // خارج الـ50 ما نعرفوش شكون قبلو الكل: ما نحفظو شي.
        if (board.me case final me? when board.top.any((e) => e.uid == uid)) {
          final ahead = [
            for (final e in board.top.reversed)
              if (e.xp > me.xp) e,
          ];
          final before = _aheadBefore?.length ?? ahead.length;
          if (before != ahead.length) {
            _climbed = max(0, before - ahead.length);
          }
          _setOvertaken(ahead);
          _overtakenAt = _loadedAt;
          unawaited(
            _progress.store.saveLeaderboardAhead(key, {
              for (final e in ahead) e.uid,
            }),
          );
        }
      }
    } on SyncFailure catch (e) {
      _loadProblem = e.problem;
    } finally {
      _loading = false;
      _notify();
    }
    // الحساب تبدّل في وسط التحميل: نعاودو بالجديد.
    if (_key != key && !_disposed) await refresh();
  }

  bool get _profileReady => _user == null || _profile != null;

  /// يبدّل الاسم ولا الإخفاء، ويعاود يقرا الترتيب. يرجّع false كي يفشل
  /// (وما يتبدّل شي).
  Future<bool> saveProfile(LeaderboardProfile profile) async {
    final uid = _user?.uid;
    if (uid == null) return false;
    final ok = await _enqueue(() async {
      if (_erasing || _disposed || _user?.uid != uid) return false;
      // بلا تأكيد ولا مزامنة: الاختيار يتحفظ، والخانة ما تتكتبش.
      final days = _canPublish ? _days : List.filled(7, 0);
      return _write(uid, _week, days, profile: profile);
    });
    if (ok) {
      _loadedAt = null;
      await refresh();
    }
    return ok;
  }

  /// قبل حذف الحساب: يحذف الخانة والاختيارات، ومن بعد [deleteUser]. ما ترجع
  /// تتكتب حتى خانة بيناتهم. ترمي [SyncFailure] كان الحذف ما نجحش.
  Future<void> eraseThen(Future<void> Function() deleteUser) async {
    final uid = _user?.uid;
    if (uid == null) return deleteUser();
    _erasing = true;
    try {
      await _queue;
      await _backend.erase(uid, _week);
      _published = null;
      _profile = null;
      _loadedAt = null;
      await deleteUser();
    } finally {
      _erasing = false;
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _sync.removeListener(_onSync);
    super.dispose();
  }
}
