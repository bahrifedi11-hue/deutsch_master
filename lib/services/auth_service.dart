/// الطالب اللي داخل بحسابو.
class AuthUser {
  const AuthUser({
    required this.uid,
    required this.email,
    this.emailVerified = false,
    this.usesPassword = true,
  });

  final String uid;
  final String email;
  final bool emailVerified;

  /// عندو كلمة سر (بريد)؛ false = الدخول بـ Google برك.
  final bool usesPassword;
}

/// سبب فشل عملية في الحساب (النص في `labels.dart`).
enum AuthProblem {
  invalidEmail,

  /// البريد ولا كلمة السر غالطين (Firebase ما يقولش أناهو فيهم).
  wrongCredentials,
  emailInUse,
  weakPassword,
  tooManyRequests,
  network,
  disabled,

  /// الطالب سكّر نافذة Google: ما نورّيو حتى خطأ.
  cancelled,
  googleUnavailable,

  /// اختار حساب Google آخر موش حسابو (كي يأكّد الحذف).
  otherAccount,
  unknown,
}

class AuthFailure implements Exception {
  const AuthFailure(this.problem);

  final AuthProblem problem;

  @override
  String toString() => 'AuthFailure(${problem.name})';
}

/// الحسابات (اختيارية). الواجهة ما تعرفش Firebase: التنفيذ الحقيقي في
/// `firebase_auth_service.dart`، وفي التستات نسخة وهمية (`test/helpers.dart`).
/// كل عملية تفشل ترمي [AuthFailure] برك.
abstract interface class AuthService {
  AuthUser? get currentUser;

  /// الدخول، الخروج، وتأكيد البريد (بعد [reload]).
  Stream<AuthUser?> get changes;

  Future<void> signIn(String email, String password);

  Future<void> register(String email, String password);

  Future<void> signInWithGoogle();

  /// [language] = لغة الرسالة (رمز لغة الشرح).
  Future<void> sendVerification(String language);

  Future<void> sendPasswordReset(String email, String language);

  /// يعاود يقرا الحساب من الخادم (باش يبان تأكيد البريد).
  Future<void> reload();

  Future<void> signOut();

  /// يحذف الحساب نهائياً. الطالب يأكّد هويتو من قبل: بـ[password]، ولا
  /// بـ Google كان ما عندوش كلمة سر. [erase] يلفّ الحذف بعد التأكيد: يحذف
  /// بيانات الحساب ومن بعد يناديه؛ كان رمى، الحساب يقعد.
  Future<void> deleteAccount({
    String? password,
    Future<void> Function(Future<void> Function() deleteUser)? erase,
  });
}
