import 'dart:async';

import 'package:flutter/widgets.dart';

import '../services/auth_service.dart';

/// حساب الطالب (اختياري). ما يمسّش التقدّم: الخروج وحذف الحساب يخلّيو كل
/// شي على الهاتف.
class AccountController extends ChangeNotifier {
  AccountController(this._auth) : _user = _auth.currentUser {
    _changes = _auth.changes.listen((user) {
      _user = user;
      notifyListeners();
    });
  }

  /// أقصر كلمة سر في حساب جديد.
  static const minPasswordLength = 8;

  final AuthService _auth;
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

  Future<void> signOut() => _auth.signOut();

  Future<void> deleteAccount({String? password}) =>
      _auth.deleteAccount(password: password);

  @override
  void dispose() {
    unawaited(_changes.cancel());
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
