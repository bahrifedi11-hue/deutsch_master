import 'dart:async';

import '../models/progress_merge.dart';
import 'auth_service.dart';
import 'progress_backend.dart';

/// حسابات «جرّب البداية كطالب جديد»: في الذاكرة برك، بلا شبكة وبلا Firebase.
/// أي بريد وكلمة سر يدخلو. الدخول يلقى التقدّم اللي في [PreviewBackend]،
/// والحساب الجديد فارغ.
class PreviewAuth implements AuthService {
  static const existingUid = 'preview-existing';
  static const newUid = 'preview-new';

  final _changes = StreamController<AuthUser?>.broadcast();
  AuthUser? _user;

  @override
  AuthUser? get currentUser => _user;

  @override
  Stream<AuthUser?> get changes => _changes.stream;

  Future<void> _set(AuthUser? user) async => _changes.add(_user = user);

  @override
  Future<void> signIn(String email, String password) =>
      _set(AuthUser(uid: existingUid, email: email, emailVerified: true));

  @override
  Future<void> register(String email, String password) =>
      _set(AuthUser(uid: newUid, email: email));

  @override
  Future<void> signInWithGoogle() => _set(
    const AuthUser(
      uid: existingUid,
      email: 'student@example.com',
      emailVerified: true,
      usesPassword: false,
    ),
  );

  @override
  Future<void> sendVerification(String language) async {}

  @override
  Future<void> sendPasswordReset(String email, String language) async {}

  /// «أكّدت بريدي» ينجح ديما.
  @override
  Future<void> reload() async {
    final user = _user;
    if (user == null || user.emailVerified) return;
    await _set(
      AuthUser(
        uid: user.uid,
        email: user.email,
        emailVerified: true,
        usesPassword: user.usesPassword,
      ),
    );
  }

  @override
  Future<void> signOut() => _set(null);

  @override
  Future<void> deleteAccount({
    String? password,
    Future<void> Function(Future<void> Function() deleteUser)? erase,
  }) => erase == null ? signOut() : erase(signOut);
}

/// خادم في الذاكرة: [existing] نسخة JSON من التقدّم الحقيقي، يلقاها اللي
/// يدخل بـ«عندي حساب».
class PreviewBackend implements ProgressBackend {
  PreviewBackend(Map<SyncPart, String> existing)
    : _parts = {
        for (final e in existing.entries)
          (PreviewAuth.existingUid, e.key): e.value,
      };

  final Map<(String, SyncPart), String> _parts;

  @override
  Future<void> update(
    String uid,
    SyncPart part,
    String? Function(RemotePart? remote) merge,
  ) async {
    final data = _parts[(uid, part)];
    final merged = merge(
      data == null ? null : RemotePart(schema: progressSchema, data: data),
    );
    if (merged != null) _parts[(uid, part)] = merged;
  }

  @override
  Future<void> deleteAll(String uid) async =>
      _parts.removeWhere((key, _) => key.$1 == uid);
}
