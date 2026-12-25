import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:google_sign_in/google_sign_in.dart';

import 'auth_service.dart';
import 'firebase_config.dart';

/// [AuthService] فوق Firebase Authentication وGoogle.
class FirebaseAuthService implements AuthService {
  FirebaseAuthService._(this._auth, this._config);

  final FirebaseAuth _auth;
  final FirebaseConfig _config;
  Future<void>? _googleReady;

  /// null كان المشروع ما تربطش ولا Firebase ما خدمش: التطبيق يكمّل بلا
  /// حسابات. ما يستعملش الشبكة.
  static Future<AuthService?> start(FirebaseConfig? config) async {
    if (config == null) return null;
    try {
      await Firebase.initializeApp(options: config.options);
      return FirebaseAuthService._(FirebaseAuth.instance, config);
    } on Object catch (e) {
      debugPrint('Firebase: $e');
      return null;
    }
  }

  @override
  AuthUser? get currentUser => _convert(_auth.currentUser);

  @override
  Stream<AuthUser?> get changes => _auth.userChanges().map(_convert);

  static AuthUser? _convert(User? user) => user == null
      ? null
      : AuthUser(
          uid: user.uid,
          email: user.email ?? '',
          emailVerified: user.emailVerified,
          usesPassword: user.providerData.any(
            (p) => p.providerId == EmailAuthProvider.PROVIDER_ID,
          ),
        );

  @override
  Future<void> signIn(String email, String password) => _guard(
    () => _auth.signInWithEmailAndPassword(email: email, password: password),
  );

  @override
  Future<void> register(String email, String password) => _guard(
    () =>
        _auth.createUserWithEmailAndPassword(email: email, password: password),
  );

  @override
  Future<void> signInWithGoogle() =>
      _guard(() async => _auth.signInWithCredential(await _googleCredential()));

  Future<AuthCredential> _googleCredential() async {
    final google = GoogleSignIn.instance;
    try {
      await (_googleReady ??= google.initialize(
        // iOS برك؛ null في Android.
        clientId: _config.options.iosClientId,
        serverClientId: _config.googleClientId,
      ));
    } on Object {
      // باش المحاولة الجاية تعاود التجهيز.
      _googleReady = null;
      rethrow;
    }
    final account = await google.authenticate();
    return GoogleAuthProvider.credential(
      idToken: account.authentication.idToken,
    );
  }

  @override
  Future<void> sendVerification(String language) => _guard(() async {
    await _auth.setLanguageCode(language);
    await _auth.currentUser?.sendEmailVerification();
  });

  @override
  Future<void> sendPasswordReset(String email, String language) =>
      _guard(() async {
        await _auth.setLanguageCode(language);
        try {
          await _auth.sendPasswordResetEmail(email: email);
        } on FirebaseAuthException catch (e) {
          // ما نقولوش اللي البريد هذا ما عندوش حساب.
          if (e.code != 'user-not-found') rethrow;
        }
      });

  @override
  Future<void> reload() => _guard(() async {
    final before = _auth.currentUser?.emailVerified ?? false;
    await _auth.currentUser?.reload();
    // قواعد الترتيب تقرا التأكيد من الـ token: نجدّدوه توّا، موش بعد ساعة.
    if (!before && (_auth.currentUser?.emailVerified ?? false)) {
      await _auth.currentUser?.getIdToken(true);
    }
  });

  @override
  Future<void> signOut() => _guard(() async {
    await _auth.signOut();
    await _forgetGoogle();
  });

  @override
  Future<void> deleteAccount({
    String? password,
    Future<void> Function(Future<void> Function() deleteUser)? erase,
  }) => _guard(() async {
    final user = _auth.currentUser;
    if (user == null) return;
    final credential = password == null
        ? await _googleCredential()
        : EmailAuthProvider.credential(
            email: user.email ?? '',
            password: password,
          );
    await user.reauthenticateWithCredential(credential);
    await (erase == null ? user.delete() : erase(user.delete));
    await _forgetGoogle();
  });

  /// باش Google يعاود يسأل على الحساب المرّة الجاية. الخروج من التطبيق صار،
  /// فغلطة هنا ما تهمّش.
  Future<void> _forgetGoogle() async {
    if (_googleReady == null) return;
    try {
      await GoogleSignIn.instance.signOut();
    } on Object catch (e) {
      debugPrint('Google signOut: $e');
    }
  }

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } on FirebaseAuthException catch (e) {
      debugPrint('FirebaseAuth: ${e.code}');
      throw AuthFailure(authProblemOf(e.code));
    } on GoogleSignInException catch (e) {
      // في Android إعداد غالط (بصمة SHA ناقصة) ينجم يجي زادة «canceled».
      debugPrint('GoogleSignIn: ${e.code.name} ${e.description ?? ''}');
      throw AuthFailure(googleProblemOf(e.code));
    } on PlatformException catch (e) {
      debugPrint('Auth: ${e.code}');
      throw const AuthFailure(AuthProblem.unknown);
    }
  }
}

/// رموز أخطاء Firebase Authentication.
@visibleForTesting
AuthProblem authProblemOf(String code) => switch (code) {
  'invalid-email' => AuthProblem.invalidEmail,
  // `invalid-credential` كي حماية كشف البريد مفعّلة؛ البقية من غيرها.
  'invalid-credential' ||
  'wrong-password' ||
  'user-not-found' => AuthProblem.wrongCredentials,
  'email-already-in-use' => AuthProblem.emailInUse,
  'weak-password' ||
  'password-does-not-meet-requirements' => AuthProblem.weakPassword,
  'too-many-requests' => AuthProblem.tooManyRequests,
  'network-request-failed' => AuthProblem.network,
  'user-disabled' => AuthProblem.disabled,
  'user-mismatch' => AuthProblem.otherAccount,
  _ => AuthProblem.unknown,
};

@visibleForTesting
AuthProblem googleProblemOf(GoogleSignInExceptionCode code) => switch (code) {
  GoogleSignInExceptionCode.canceled ||
  GoogleSignInExceptionCode.interrupted => AuthProblem.cancelled,
  GoogleSignInExceptionCode.userMismatch => AuthProblem.otherAccount,
  _ => AuthProblem.googleUnavailable,
};
