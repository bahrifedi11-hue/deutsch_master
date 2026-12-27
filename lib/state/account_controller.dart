import 'dart:async';

import 'package:flutter/widgets.dart';

import '../services/ai_backend.dart';
import '../services/auth_service.dart';
import '../services/battle_backend.dart';
import '../services/leaderboard_backend.dart';
import '../services/progress_backend.dart';
import 'ai_controller.dart';
import 'battle_controller.dart';
import 'leaderboard_controller.dart';
import 'progress_controller.dart';
import 'sync_controller.dart';

/// حساب الطالب (اختياري)، والمزامنة متاعو ([sync]). الخروج وحذف الحساب
/// يخلّيو التقدّم الكل على الهاتف.
class AccountController extends ChangeNotifier {
  /// [backend] null = حساب بلا مزامنة؛ [leaderboard] null (ولا بلا مزامنة) =
  /// بلا ترتيب، ونفس الشي [battles].
  AccountController(
    this._auth, {
    ProgressController? progress,
    ProgressBackend? backend,
    LeaderboardBackend? leaderboard,
    BattleBackend? battles,
    AiBackend? ai,
  }) : _user = _auth.currentUser,
       sync = progress == null || backend == null
           ? null
           : SyncController(
               progress: progress,
               backend: backend,
               checkAccount: _auth.reload,
             ) {
    if (sync case final sync? when leaderboard != null) {
      _leaderboard = LeaderboardController(
        progress: progress!,
        backend: leaderboard,
        sync: sync,
      );
    }
    if (sync case final sync? when battles != null) {
      _battles = BattleController(
        progress: progress!,
        backend: battles,
        sync: sync,
      );
    }
    if (ai != null) _ai = AiController(backend: ai, user: _user);
    _changes = _auth.changes.listen((user) {
      _user = user;
      sync?.userChanged(user?.uid);
      _leaderboard?.userChanged(user);
      _battles?.userChanged(user);
      _ai?.userChanged(user);
      notifyListeners();
    });
    sync?.userChanged(_user?.uid);
    _leaderboard?.userChanged(_user);
    _battles?.userChanged(_user);
  }

  /// أقصر كلمة سر في حساب جديد.
  static const minPasswordLength = 8;

  final AuthService _auth;
  final SyncController? sync;

  /// الترتيب الأسبوعي، ولا null كان موش متاح.
  LeaderboardController? get leaderboard => _leaderboard;
  LeaderboardController? _leaderboard;

  /// المعارك بين الطلبة، ولا null كان موش متاحة.
  BattleController? get battles => _battles;
  BattleController? _battles;

  /// الذكاء الاصطناعي، ولا null كان مطفي (`AppFeatures.ai`): ما يظهر شي.
  AiController? get ai => _ai;
  AiController? _ai;
  late final StreamSubscription<AuthUser?> _changes;
  AuthUser? _user;

  AuthUser? get user => _user;

  Future<void> signIn(String email, String password) =>
      _auth.signIn(email.trim(), password);

  /// يعمل الحساب ويبعث رسالة التأكيد. كان الرسالة ما مشاتش، الحساب موجود
  /// والطالب ينجم يعاود يبعثها.
  Future<void> register(String email, String password, String language) async {
    if (password.length < minPasswordLength) {
      throw const AuthFailure(AuthProblem.weakPassword);
    }
    await _auth.register(email.trim(), password);
    try {
      await _auth.sendVerification(language);
    } on AuthFailure catch (e) {
      debugPrint('$e');
    }
  }

  Future<void> signInWithGoogle() => _auth.signInWithGoogle();

  Future<void> sendVerification(String language) =>
      _auth.sendVerification(language);

  Future<void> sendPasswordReset(String email, String language) =>
      _auth.sendPasswordReset(email.trim(), language);

  Future<void> reload() => _auth.reload();

  Future<void> signOut() async {
    await sync?.flush();
    await _auth.signOut();
  }

  /// ينحّي الطالب من المعارك، يحذف الخانة في الترتيب والتقدّم من الخادم،
  /// ومن بعد الحساب.
  Future<void> deleteAccount({String? password}) =>
      _auth.deleteAccount(password: password, erase: _erase);

  Future<void> _erase(Future<void> Function() deleteUser) async {
    try {
      await battles?.erase();
      Future<void> eraseProgress() =>
          sync?.eraseThen(deleteUser) ?? deleteUser();
      await (leaderboard?.eraseThen(eraseProgress) ?? eraseProgress());
    } on SyncFailure catch (e) {
      throw AuthFailure(
        e.problem == SyncProblem.offline
            ? AuthProblem.network
            : AuthProblem.unknown,
      );
    }
  }

  @override
  void dispose() {
    unawaited(_changes.cancel());
    leaderboard?.dispose();
    battles?.dispose();
    ai?.dispose();
    sync?.dispose();
    super.dispose();
  }
}

class AccountScope extends InheritedNotifier<AccountController> {
  const AccountScope({
    super.key,
    required AccountController? controller,
    required super.child,
  }) : super(notifier: controller);

  /// null كان الحسابات موش متاحة في النسخة هذي (Firebase ما تربطش).
  static AccountController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AccountScope>()?.notifier;
}
