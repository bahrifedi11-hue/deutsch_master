import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/challenge_catalog.dart';
import '../models/battle.dart';
import '../models/challenge.dart';
import '../services/auth_service.dart';
import '../services/battle_backend.dart';
import 'progress_controller.dart';
import 'sync_controller.dart';

/// علاش الطالب ما ينجمش يدخل بالرمز.
enum BattleJoinProblem {
  /// ما فماش رمز في اللي كتبو، ولا ما فماش معركة بيه.
  notFound,

  /// طالب آخر دخل قبلو.
  full,
  expired,

  /// ما كمّلش دروس الربع هذا: الأسئلة منها.
  locked,
}

/// المعارك بين الطلبة. يقرا من الخادم كي تتحلّ الشاشة برك؛ الأسئلة من
/// `ChallengeCatalog` على الهاتف، والخادم يحفظ أرقامها وترتيبها.
class BattleController extends ChangeNotifier {
  BattleController({
    required this._progress,
    required this._backend,
    required this._sync,
  });

  /// يختار المجموعة والترتيب والرمز (التستات تنجم تبدّلو).
  static Random Function() createRandom = Random.secure;

  /// كل قراءة حتى 40 وثيقة: فتح الشاشة ما يعاودش قبل المدّة هذي.
  static const cacheFor = Duration(minutes: 2);

  final ProgressController _progress;
  final BattleBackend _backend;
  final SyncController _sync;

  AuthUser? _user;
  List<Battle>? _battles;
  DateTime? _loadedAt;
  Future<void>? _loading;
  SyncProblem? _problem;
  bool _cleaned = false;
  bool _disposed = false;

  /// وقتاش بداو المعارك اللي يلعب فيها توّا، بساعة الهاتف.
  final _startedAt = <String, DateTime>{};

  /// «ابدأ» اللي ما جاش جوابها: الأسئلة ما تعرضتش.
  final _attempted = <String>{};

  /// معارك الطالب، الأجدد الأوّل؛ null كي مازالت ما تقراتش.
  List<Battle>? get battles => _battles;
  bool get loading => _loading != null;

  /// علاش آخر تحميل فشل.
  SyncProblem? get problem => _problem;

  bool get needsLoad =>
      _canPlay && !loading && _problem == null && _battles == null;

  bool get _canPlay => _user?.emailVerified ?? false;

  DateTime get now => _progress.clock();

  Battle? battle(String id) => _battles?.where((b) => b.id == id).firstOrNull;

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  void userChanged(AuthUser? user) {
    if (user?.uid != _user?.uid) {
      _battles = null;
      _loadedAt = null;
      _problem = null;
      _cleaned = false;
      _startedAt.clear();
      _attempted.clear();
    }
    _user = user;
    _notify();
  }

  String get _uid {
    if (_user case final user? when _canPlay) return user.uid;
    throw const SyncFailure(SyncProblem.denied);
  }

  void _keep(Battle battle) {
    _battles = [
      battle,
      for (final b in _battles ?? const <Battle>[])
        if (b.id != battle.id) b,
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    _settle();
    _notify();
  }

  /// XP الربح: ينجم يجي بعد أيام، كي الخصم يلعب. مرّة لكل معركة.
  void _settle() {
    final uid = _user?.uid;
    // تقدّم الهاتف متاع حساب آخر: ما نخلطوش.
    if (uid == null || _sync.status == SyncStatus.otherAccount) return;
    for (final b in _battles ?? const <Battle>[]) {
      if (b.wonBy(uid, now)) {
        unawaited(
          _progress.claimBattleWin(b.id, correct: b.scoreOf(uid)!.correct),
        );
      }
    }
  }

  /// يقرا معارك الطالب. ما ترميش: السبب في [problem].
  Future<void> refresh({bool force = false}) {
    if (_loading case final running?) return running;
    final age = _loadedAt == null ? null : now.difference(_loadedAt!).abs();
    if (!_canPlay || _disposed || (!force && age != null && age < cacheFor)) {
      return Future.value();
    }
    final loading = _loading = _load(_uid);
    _notify();
    return loading;
  }

  Future<void> _load(String uid) async {
    try {
      final battles = await _backend.mine(uid);
      if (_user?.uid != uid) return;
      _battles = battles;
      _loadedAt = now;
      _problem = null;
      _settle();
      if (!_cleaned) {
        _cleaned = true;
        unawaited(_cleanUp(uid));
      }
    } on SyncFailure catch (e) {
      if (_user?.uid == uid) _problem = e.problem;
    } finally {
      _loading = null;
      _notify();
    }
  }

  Future<void> _cleanUp(String uid) async {
    try {
      await _backend.cleanUp(uid, now.subtract(battleKeepFor));
    } on SyncFailure {
      // المرّة الجاية.
    }
  }

  Set<String> get _recentSets => {
    for (final b in _battles ?? const []) b.setId,
  };

  Future<Battle> _create(
    String levelCode,
    int quarter, {
    required bool open,
    Battle? source,
    BattleGhost? ghost,
  }) async {
    final random = createRandom();
    final battle = Battle(
      id: newBattleCode(random),
      levelCode: levelCode,
      quarter: quarter,
      setId:
          source?.setId ??
          _progress.battleSet(levelCode, quarter, random, avoid: _recentSets),
      order:
          source?.order ??
          ([for (var i = 0; i < challengeQuestionCount; i++) i]
            ..shuffle(random)),
      open: open,
      host: _uid,
      createdAt: now,
      ghost: ghost,
    );
    await _backend.create(battle);
    _keep(battle);
    return battle;
  }

  /// معركة برمز لصاحبو. ترمي [SyncFailure].
  Future<Battle> challengeFriend(String levelCode, int quarter) =>
      _create(levelCode, quarter, open: false);

  /// معركة عشوائية في نفس الربع: طالب يستنّى خصم، ولا نتيجة مسجّلة، ولا
  /// معركة جديدة تستنّى طالب. في الحالتين الأخيرتين البلاصة تقعد مفتوحة.
  /// معركة عشوائية ما لعبهاش بعد ترجع هي. ترمي [SyncFailure].
  Future<Battle> findRandom(String levelCode, int quarter) async {
    final uid = _uid;
    await refresh();
    if (_battles == null) throw SyncFailure(_problem ?? SyncProblem.unknown);
    for (final b in _battles!) {
      if (b.open &&
          b.levelCode == levelCode &&
          b.quarter == quarter &&
          b.turnOf(uid, now) == BattleTurn.play) {
        return b;
      }
    }
    final pool = await _backend.pool(levelCode, quarter);
    while (true) {
      final pick = pickRandomBattle(
        pool,
        uid: uid,
        now: now,
        playedSets: _recentSets,
        openSets: {
          for (final s in _progress.openChallengeSets(levelCode)) s.id,
        },
        random: createRandom(),
      );
      if (pick.join case final waiting?) {
        final joined = await _backend.join(waiting.id, uid);
        if (joined != null) {
          _keep(joined);
          return joined;
        }
        // طالب آخر سبقو.
        pool.removeWhere((b) => b.id == waiting.id);
        continue;
      }
      return _create(
        levelCode,
        quarter,
        open: true,
        source: pick.source,
        ghost: pick.ghost,
      );
    }
  }

  /// يدخل لمعركة صاحبو. [text] = الرمز ولا الرسالة الكل. معركتو هو ترجع كيف
  /// ما هي. ترمي [SyncFailure].
  Future<({Battle? battle, BattleJoinProblem? problem})> joinByCode(
    String text,
  ) async {
    final uid = _uid;
    ({Battle? battle, BattleJoinProblem? problem}) no(
      BattleJoinProblem problem, [
      Battle? battle,
    ]) => (battle: battle, problem: problem);

    final code = findBattleCode(text);
    if (code == null) return no(BattleJoinProblem.notFound);
    final found = await _backend.load(code);
    if (found == null) return no(BattleJoinProblem.notFound);
    if (found.includes(uid)) {
      _keep(found);
      return (battle: found, problem: null);
    }
    if (found.guest.isNotEmpty) return no(BattleJoinProblem.full);
    if (found.isExpired(now)) return no(BattleJoinProblem.expired);
    if (!_progress
        .openChallengeSets(found.levelCode)
        .any((s) => s.id == found.setId)) {
      return no(BattleJoinProblem.locked, found);
    }
    final joined = await _backend.join(code, uid);
    if (joined == null) return no(BattleJoinProblem.full);
    _keep(joined);
    return (battle: joined, problem: null);
  }

  /// يسجّل البداية قبل ما تتعرض الأسئلة. false = بداها من قبل (هاتف آخر):
  /// ما تتعاودش. ترمي [SyncFailure]، والطالب ينجم يعاود يضغط.
  Future<bool> start(String id) async {
    final uid = _uid;
    final pressed = now;
    final again = _attempted.contains(id);
    final Battle started;
    try {
      started = await _backend.start(id, uid);
    } on SyncFailure catch (e) {
      // ما نعرفوش كان وصلت: المحاولة الجاية تقبل بداية مسجّلة.
      if (e.problem != SyncProblem.denied) _attempted.add(id);
      rethrow;
    }
    _keep(started);
    final at = started.startedAt(uid)!;
    final fresh = !at.isBefore(pressed.subtract(battleTimeSlack));
    if (started.scoreOf(uid) != null || !fresh && !again) return false;
    _startedAt[id] = at.isBefore(pressed) ? at : pressed;
    return true;
  }

  /// يبعث الأجوبة (بترتيب المجموعة، [battleNoAnswer] = بلا جواب). النتيجة
  /// اللي تتبعث ما تتبدّلش. ترمي [SyncFailure] كان ما وصلتش ومازال الوقت؛
  /// كان الوقت فات ترجع المعركة بلا نتيجة ([BattleTurn.forfeited]).
  Future<Battle> finish(
    String id,
    List<int> answers, {
    required int correct,
    required Duration answering,
  }) async {
    final uid = _uid;
    final sinceStart = now.difference(_startedAt[id] ?? now);
    final score = BattleScore.of(
      correct: correct,
      elapsed: battleElapsed(answering, sinceStart),
    );
    Battle result;
    try {
      result = await _backend.finish(id, uid, answers, score);
    } on SyncFailure catch (e) {
      if (e.problem != SyncProblem.denied) rethrow;
      final saved = await _backend.load(id);
      if (saved == null || saved.turnOf(uid, now) == BattleTurn.running) {
        rethrow;
      }
      result = saved;
    }
    _startedAt.remove(id);
    if (result.scoreOf(uid) case final saved?) {
      unawaited(_progress.recordBattle(id, correct: saved.correct));
    }
    _keep(result);
    return result;
  }

  /// مجموعة أسئلة [battle]، ولا null كان موش موجودة في النسخة هذي ولا ما
  /// تترجمتش.
  ChallengeSet? setOf(Battle battle) => ChallengeCatalog.all
      .where(
        (s) =>
            s.id == battle.setId && s.lessonIds.every(_progress.isTranslated),
      )
      .firstOrNull;

  /// قبل حذف الحساب.
  Future<void> erase() async {
    final uid = _user?.uid;
    if (uid == null) return;
    try {
      await _backend.erase(uid);
    } on SyncFailure catch (e) {
      // القواعد تسمح للطالب ديما ينحّي روحو؛ «ممنوع» = قواعد المعارك مازالت
      // ما تنشرتش في المشروع، يعني ما فماش معارك.
      if (e.problem != SyncProblem.denied) rethrow;
    }
    _battles = null;
    _loadedAt = null;
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
