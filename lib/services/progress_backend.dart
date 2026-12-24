import '../models/progress_merge.dart';

/// وثيقة تقدّم كيف جات من الخادم.
class RemotePart {
  const RemotePart({required this.schema, required this.data});

  /// شكل البيانات ([progressSchema]). أكبر من متاعنا: كتبتها نسخة أحدث.
  final int schema;

  /// JSON متاع الجزء.
  final String data;
}

/// شكل بيانات التقدّم في الخادم. يكبر كان تبدّل الشكل بطريقة ما تفهمهاش
/// النسخ القديمة.
const progressSchema = 1;

enum SyncProblem {
  /// بلا إنترنت ولا الخادم ما جاوبش: نعاودو من بعد.
  offline,

  /// قواعد الأمان رفضت (الحساب تحذف، مثلاً).
  denied,
  unknown,
}

class SyncFailure implements Exception {
  const SyncFailure(this.problem);

  final SyncProblem problem;

  @override
  String toString() => 'SyncFailure(${problem.name})';
}

/// تقدّم الطالب في الخادم. التنفيذ الحقيقي في `firestore_backend.dart`، وفي
/// التستات نسخة في الذاكرة. كل عملية تفشل ترمي [SyncFailure] برك.
abstract interface class ProgressBackend {
  /// يقرا الجزء [part] متاع [uid] ويكتب اللي يرجّعو [merge]، في عملية وحدة:
  /// هاتف آخر ما ينجمش يكتب بيناتهم. [merge] تاخذ null كان الوثيقة ما
  /// فماش، وترجّع null كان ما فما ما يتكتب. تنجم تتنادى أكثر من مرّة، وما
  /// ترميش أخطاء.
  Future<void> update(
    String uid,
    SyncPart part,
    String? Function(RemotePart? remote) merge,
  );

  /// يحذف تقدّم [uid] الكل.
  Future<void> deleteAll(String uid);
}
