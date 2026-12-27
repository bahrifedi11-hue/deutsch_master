import '../models/leaderboard.dart';
import 'progress_backend.dart' show SyncFailure;

export 'progress_backend.dart' show SyncFailure, SyncProblem;

/// الترتيب في الخادم. التنفيذ الحقيقي في `firestore_leaderboard.dart`، وفي
/// التستات نسخة في الذاكرة. كل عملية تفشل ترمي [SyncFailure] برك.
abstract interface class LeaderboardBackend {
  /// أعلى [leaderboardSize] في [week]، وبلاصة [uid] كان موجود. يخدم بلا حساب
  /// ([uid] null).
  Future<Leaderboard> load(String week, {String? uid});

  /// أقرب الطلبة قبل [xp] في [week]، [limit] على الأكثر (قراءات قلال: باش
  /// الرئيسية تعرف شكون فاتو من غير ما تحمّل الترتيب).
  Future<List<LeaderboardEntry>> justAhead(
    String week, {
    required int xp,
    required int limit,
  });

  /// اختيارات [uid] (الفارغة كان ما اختار شي).
  Future<LeaderboardProfile> loadProfile(String uid);

  /// يكتب خانة [uid] في [week] بـ XP كل يوم ([days]، من الاثنين)، وينحّي خانة
  /// الأسبوع اللي قبل. [profile] موجود = اختيارات جديدة. مخفي = الخانة تتحذف.
  /// يرجّع الاختيارات.
  Future<LeaderboardProfile> publish(
    String uid,
    String week,
    List<int> days, {
    LeaderboardProfile? profile,
  });

  /// يحذف خانة [uid] واختياراتو (قبل حذف الحساب).
  Future<void> erase(String uid, String week);
}
