import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/widgets.dart';

import '../data/progress_store.dart';
import '../models/progress_merge.dart';
import '../services/progress_backend.dart';
import 'progress_controller.dart';

enum SyncStatus {
  /// ما فماش حساب.
  off,
  syncing,
  synced,

  /// بلا إنترنت: نعاودو وحدنا.
  waiting,
  failed,

  /// التقدّم على الهاتف متاع حساب آخر: الطالب يختار
  /// ([SyncController.addPhoneProgress] ولا [SyncController.useAccountProgress]).
  otherAccount,

  /// نسخة أحدث من التطبيق كتبت في الحساب: ما نكتبوش فوقها.
  updateNeeded,
}

/// يزامن تقدّم الهاتف مع حساب الطالب في الخلفية. الهاتف هو المصدر: حتى
/// شاشة ما تستنّى الشبكة، والتقدّم ديما يتكتب في [ProgressStore] الأول.
///
/// - قراءة ودمج الأجزاء الكل: عند الدخول، فتح التطبيق، والرجوع ليه.
/// - رفع الأجزاء اللي تبدّلت برك: [debounce] بعد آخر تغيير ([maxWait] على
///   الأكثر)، وكي التطبيق يمشي للخلفية، وقبل الخروج من الحساب.
class SyncController extends ChangeNotifier {
  SyncController({
    required this._progress,
    required this._backend,
    required this._checkAccount,
  }) {
    _store.onSaved = _changed;
    _lifecycle = AppLifecycleListener(onPause: _onPause, onResume: _onResume);
  }

  static const debounce = Duration(seconds: 30);
  static const maxWait = Duration(minutes: 5);

  /// الرجوع للتطبيق بعد المدّة هذي يعاود يقرا من الحساب (هاتف آخر).
  static const refreshAfter = Duration(minutes: 15);
  static const _firstRetry = Duration(minutes: 1);
  static const _lastRetry = Duration(minutes: 30);

  /// حدّ الوثيقة في Firestore 1 MiB؛ القواعد تقبل أقلّ.
  static const maxPartBytes = 900000;

  final ProgressController _progress;
  final ProgressBackend _backend;

  /// يتثبّت اللي الحساب مازال موجود (يرمي كان تحذف ولا بلا شبكة).
  final Future<void> Function() _checkAccount;
  late final AppLifecycleListener _lifecycle;

  String? _uid;
  SyncStatus _status = SyncStatus.off;
  Timer? _debounce;
  Timer? _maxWait;
  Timer? _retry;
  Duration _retryDelay = _firstRetry;
  DateTime? _lastPull;
  Future<void>? _running;
  bool _again = false;
  bool _pull = false;
  bool _erasing = false;
  bool _disposed = false;

  ProgressStore get _store => _progress.store;

  SyncStatus get status => _status;

  void _setStatus(SyncStatus status) {
    if (_disposed || status == _status) return;
    _status = status;
    notifyListeners();
  }

  /// الطالب دخل ([uid]) ولا خرج (null). نفس الحساب: ما يصير شي.
  void userChanged(String? uid) {
    if (uid == _uid) return;
    _uid = uid;
    _lastPull = null;
    _cancelTimers();
    if (uid == null) {
      _setStatus(SyncStatus.off);
    } else {
      unawaited(sync());
    }
  }

  // ── وقتاش ─────────────────────────────────────────────────────────────

  bool get _blocked =>
      _uid == null ||
      _erasing ||
      _disposed ||
      _status == SyncStatus.otherAccount ||
      _status == SyncStatus.updateNeeded;

  void _changed() {
    if (_blocked) return;
    _debounce?.cancel();
    _debounce = Timer(debounce, _push);
    _maxWait ??= Timer(maxWait, _push);
  }

  void _push() => unawaited(sync(pull: false));

  void _onPause() {
    if (!_blocked) _push();
  }

  void _onResume() {
    final last = _lastPull;
    if (_uid == null || _status == SyncStatus.otherAccount) return;
    if (last == null ||
        _progress.clock().difference(last).abs() >= refreshAfter) {
      unawaited(sync());
    }
  }

  void _cancelTimers() {
    for (final t in [_debounce, _maxWait, _retry]) {
      t?.cancel();
    }
    _debounce = _maxWait = _retry = null;
  }

  // ── المزامنة ──────────────────────────────────────────────────────────

  /// يزامن توّا. [pull] = يقرا الأجزاء الكل من الحساب، وإلا يرفع المتبدّل
  /// برك. ما ترميش: النتيجة في [status]. طلب في وسط مزامنة يعاودها بعدها.
  Future<void> sync({bool pull = true}) {
    if (_uid == null || _erasing || _disposed) return Future.value();
    _pull |= pull;
    _again = true;
    return _running ??= _loop().whenComplete(() => _running = null);
  }

  Future<void> _loop() async {
    while (_again && _uid != null && !_erasing && !_disposed) {
      final (uid, pull) = (_uid!, _pull);
      _again = _pull = false;
      _cancelTimers();
      final owner = _store.syncOwner;
      if (owner != null && owner != uid) {
        _setStatus(SyncStatus.otherAccount);
        return;
      }
      _setStatus(SyncStatus.syncing);
      SyncStatus result;
      try {
        result = await _pass(uid, pull: pull);
      } on SyncFailure catch (e) {
        result = e.problem == SyncProblem.offline
            ? SyncStatus.waiting
            : SyncStatus.failed;
      } on Object catch (e, stack) {
        // غلطة عندنا (بيانات مكسورة): التقدّم على الهاتف ما يتمسّش.
        debugPrint('Sync: $e\n$stack');
        result = SyncStatus.failed;
      }
      if (_uid != uid || _erasing || _disposed) continue;
      _setStatus(result);
      if (result == SyncStatus.synced) {
        _retryDelay = _firstRetry;
        if (pull) _lastPull = _progress.clock();
      } else if (result != SyncStatus.updateNeeded && !_again) {
        // المحاولة الجاية تقرا الكل: ما نعرفوش وين وقفنا.
        _retry = Timer(_retryDelay, () => unawaited(sync()));
        _retryDelay = Duration(
          seconds: min(_retryDelay.inSeconds * 2, _lastRetry.inSeconds),
        );
      }
    }
  }

  Future<SyncStatus> _pass(String uid, {required bool pull}) async {
    var result = SyncStatus.synced;
    for (final part in SyncPart.values) {
      final base = _store.loadSyncBase(part);
      final local = _store.exportPart(part);
      if (!pull && sameJson(compactBase(part, local), base ?? const {})) {
        continue;
      }
      final r = await _syncPart(uid, part, base);
      if (_uid != uid || _erasing || _disposed) return result;
      if (r != SyncStatus.synced) result = r;
      if (r == SyncStatus.updateNeeded) break;
    }
    return result;
  }

  Future<SyncStatus> _syncPart(String uid, SyncPart part, Json? base) async {
    late Json snapshot;
    late Json merged;
    var gone = false;
    SyncStatus? problem;
    await _backend.update(uid, part, (remote) {
      gone = false;
      problem = null;
      snapshot = _store.exportPart(part);
      if (remote == null && base != null && base.isNotEmpty) {
        gone = true;
        return null;
      }
      if (remote != null && remote.schema > progressSchema) {
        problem = SyncStatus.updateNeeded;
        return null;
      }
      final Json remoteData;
      try {
        remoteData = _decode(remote);
        merged = mergeProgress(
          part,
          base: base,
          local: snapshot,
          remote: remoteData,
        );
      } on Object catch (e) {
        // ما نكتبوش فوق بيانات ما فهمناهاش.
        debugPrint('Sync ${part.name}: $e');
        problem = SyncStatus.failed;
        return null;
      }
      if (sameJson(merged, remoteData)) return null;
      final text = jsonEncode(merged);
      if (utf8.encode(text).length > maxPartBytes) {
        debugPrint('Sync ${part.name}: كبير برشا');
        problem = SyncStatus.failed;
        return null;
      }
      return text;
    });
    if (_uid != uid || _erasing || _disposed) return SyncStatus.off;
    if (problem case final p?) return p;
    if (gone) {
      // تزامن قبل والوثيقة تنحّات: ينجم الحساب تحذف من هاتف آخر. ما
      // نرجّعوش بيانات حساب محذوف.
      try {
        await _checkAccount();
      } on Object {
        throw const SyncFailure(SyncProblem.offline);
      }
      if (_uid != uid) return SyncStatus.off;
      return _syncPart(uid, part, null);
    }

    if (_store.syncOwner != uid) await _store.saveSyncOwner(uid);
    // الطالب ينجم يكون جاوب على سؤال والشبكة تخدم: ندمجو الجديد زادة.
    final now = _store.exportPart(part);
    final next = sameJson(now, snapshot)
        ? merged
        : mergeProgress(part, base: snapshot, local: now, remote: merged);
    // التقدّم قبل الـ base: كان التطبيق تسكّر بيناتهم، الـ base القديمة
    // تعاود نفس الدمج، أما base جديدة مع تقدّم قديم كانت ترجّعو للوراء.
    if (!sameJson(next, now)) await _progress.applySynced(part, next);
    await _store.saveSyncBase(part, compactBase(part, merged));
    if (!sameJson(next, merged)) _changed();
    return SyncStatus.synced;
  }

  static Json _decode(RemotePart? remote) => remote == null
      ? const {}
      : (jsonDecode(remote.data) as Map).cast<String, Object?>();

  // ── حساب آخر على نفس الهاتف ───────────────────────────────────────────

  /// يزيد تقدّم الهاتف لتقدّم الحساب هذا.
  Future<void> addPhoneProgress() async {
    if (_status != SyncStatus.otherAccount) return;
    await _store.clearSync();
    await sync();
  }

  /// يعوّض تقدّم الهاتف بتقدّم الحساب هذا. يقرا الأجزاء الكل قبل ما يمسّ
  /// حتى حاجة: كان الشبكة طاحت، ما يتبدّل شي. يرجّع true كي ينجح.
  Future<bool> useAccountProgress() async {
    final uid = _uid;
    if (uid == null || _status != SyncStatus.otherAccount) return false;
    final parts = <SyncPart, Json>{};
    try {
      for (final part in SyncPart.values) {
        RemotePart? found;
        await _backend.update(uid, part, (remote) {
          found = remote;
          return null;
        });
        if ((found?.schema ?? 0) > progressSchema) {
          _setStatus(SyncStatus.updateNeeded);
          return false;
        }
        parts[part] = _decode(found);
      }
    } on Object catch (e) {
      debugPrint('Sync: $e');
      return false;
    }
    if (_uid != uid) return false;
    // الخطة ولغة الشرح متاع الهاتف يقعدو كان الحساب ما فيهش: ما نرجّعوش
    // الطالب للبداية.
    final phone = _store.exportPart(SyncPart.core);
    parts[SyncPart.core] = withoutEmpty({
      'plan': phone['plan'],
      'language': phone['language'],
      ...parts[SyncPart.core]!,
    });
    await _store.clearSync();
    await Future.wait([
      for (final e in parts.entries) _progress.applySynced(e.key, e.value),
    ]);
    await sync();
    return true;
  }

  // ── الخروج والحذف ─────────────────────────────────────────────────────

  /// قبل الخروج من الحساب: يرفع آخر تغييرات، بلا ما يستنّى برشا. اللي ما
  /// ترفعش يقعد على الهاتف ويتزامن كي يعاود يدخل.
  Future<void> flush() async {
    if (_blocked) return;
    await sync(pull: false)
        .timeout(const Duration(seconds: 5), onTimeout: () {});
  }

  /// قبل حذف الحساب: يحذف التقدّم من الخادم، ومن بعد [deleteUser]. ما ترجع
  /// تترفع حتى حاجة بيناتهم. ترمي [SyncFailure] كان الحذف ما نجحش، ووقتها
  /// الحساب يقعد.
  Future<void> eraseThen(Future<void> Function() deleteUser) async {
    final uid = _uid;
    if (uid == null) return deleteUser();
    _erasing = true;
    _cancelTimers();
    try {
      await _running;
      await _backend.deleteAll(uid);
      await _store.clearSync();
      await deleteUser();
    } finally {
      _erasing = false;
      // الحساب مازال (الحذف فشل): التقدّم يرجع يترفع.
      if (_uid != null) _retry = Timer(_firstRetry, () => unawaited(sync()));
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _cancelTimers();
    _lifecycle.dispose();
    _store.onSaved = null;
    super.dispose();
  }
}
