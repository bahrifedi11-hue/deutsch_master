import 'package:shared_preferences/shared_preferences.dart';

/// يحفظ تقدّم الطالب على الهاتف: الدروس المكتملة وأحسن نتيجة في كل اختبار.
class ProgressStore {
  ProgressStore._(this._prefs);

  static const _completedKey = 'progress.completed_lessons';
  static const _scorePrefix = 'progress.best_score.';

  final SharedPreferences _prefs;

  static Future<ProgressStore> open() async =>
      ProgressStore._(await SharedPreferences.getInstance());

  Set<String> loadCompleted() =>
      (_prefs.getStringList(_completedKey) ?? const []).toSet();

  /// أحسن نسبة (0–100) في اختبار الدرس، أو null كان ما تعدّاش.
  int? loadBestScore(String lessonId) =>
      _prefs.getInt('$_scorePrefix$lessonId');

  Future<void> saveCompleted(Set<String> ids) =>
      _prefs.setStringList(_completedKey, ids.toList()..sort());

  Future<void> saveBestScore(String lessonId, int percent) =>
      _prefs.setInt('$_scorePrefix$lessonId', percent);
}
