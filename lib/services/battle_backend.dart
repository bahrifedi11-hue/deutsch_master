import '../models/battle.dart';
import 'progress_backend.dart';

export 'progress_backend.dart' show SyncFailure, SyncProblem;

/// المعارك في الخادم. التنفيذ الحقيقي في `firestore_battles.dart`، وفي
/// التستات نسخة في الذاكرة. كل عملية تفشل ترمي [SyncFailure] برك.
abstract interface class BattleBackend {
  /// آخر معارك [uid]، الأجدد الأوّل.
  Future<List<Battle>> mine(String uid);

  /// المعركة بالرمز، ولا null كان ما فماش.
  Future<Battle?> load(String id);

  /// آخر المعارك العشوائية في الربع.
  Future<List<Battle>> pool(String levelCode, int quarter);

  Future<void> create(Battle battle);

  /// [uid] يولّي الخصم. null كان البلاصة تعبّات (ولا المعركة ما فماش).
  Future<Battle?> join(String id, String uid);

  /// يسجّل البداية بوقت الخادم. بداية موجودة من قبل ما تتبدّلش. يرجّع
  /// المعركة، وفيها بداية [uid].
  Future<Battle> start(String id, String uid);

  /// يبعث الأجوبة (أرقام الخيارات بترتيب المجموعة) والنتيجة، مرّة وحدة.
  /// نتيجة موجودة من قبل (الجواب ما وصلش) تقعد هي. يرجّع المعركة.
  Future<Battle> finish(
    String id,
    String uid,
    List<int> answers,
    BattleScore score,
  );

  /// يحذف معارك [uid] الأقدم من [before].
  Future<void> cleanUp(String uid, DateTime before);

  /// ينحّي [uid] من المعارك الكل (قبل حذف الحساب).
  Future<void> erase(String uid);
}
