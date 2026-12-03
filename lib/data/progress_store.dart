import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/exam.dart';

/// يحفظ تقدّم الطالب على الهاتف: الدروس المكتملة، أحسن نتيجة في كل اختبار،
/// نتائج الامتحانات التدريبية، ونصوص الكتابة.
class ProgressStore {
  ProgressStore._(this._prefs);

  static const _completedKey = 'progress.completed_lessons';
  static const _scorePrefix = 'progress.best_score.';
  static const _examResultPrefix = 'exams.last_result.';
  static const _bestExamResultPrefix = 'exams.best_result.';
  static const _writingPrefix = 'exams.writing.';
  static const _passedLevelsKey = 'progress.passed_level_exams';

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

  /// رموز المستويات اللي نجح الطالب في امتحانها الشامل (مرة على الأقل).
  Set<String> loadPassedLevels() =>
      (_prefs.getStringList(_passedLevelsKey) ?? const []).toSet();

  Future<void> savePassedLevels(Set<String> codes) =>
      _prefs.setStringList(_passedLevelsKey, codes.toList()..sort());

  /// آخر نتيجة في كل امتحان، حسب الـ id.
  Map<String, ExamResult> loadExamResults() => _loadResults(_examResultPrefix);

  /// أحسن نتيجة في كل امتحان (شوف [ExamResult.isBetterThan])، حسب الـ id.
  Map<String, ExamResult> loadBestExamResults() =>
      _loadResults(_bestExamResultPrefix);

  Map<String, ExamResult> _loadResults(String prefix) {
    final results = <String, ExamResult>{};
    for (final key in _prefs.getKeys()) {
      if (!key.startsWith(prefix)) continue;
      final raw = _prefs.getString(key);
      if (raw == null) continue;
      try {
        results[key.substring(prefix.length)] = ExamResult.fromJson(
          (jsonDecode(raw) as Map).cast<String, Object?>(),
        );
      } on Object {
        // بيانات قديمة ولا مكسورة: نتجاهلوها.
      }
    }
    return results;
  }

  Future<void> saveExamResult(String examId, ExamResult result) => _prefs
      .setString('$_examResultPrefix$examId', jsonEncode(result.toJson()));

  Future<void> saveBestExamResult(String examId, ExamResult result) => _prefs
      .setString('$_bestExamResultPrefix$examId', jsonEncode(result.toJson()));

  String? loadWriting(String examId, String taskId) =>
      _prefs.getString('$_writingPrefix$examId.$taskId');

  Future<void> saveWriting(String examId, String taskId, String text) =>
      _prefs.setString('$_writingPrefix$examId.$taskId', text);
}
