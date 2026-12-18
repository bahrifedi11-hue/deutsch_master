import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/exam.dart';
import '../models/motivation.dart';
import '../models/placement.dart';
import '../models/reading.dart';
import '../models/study_plan.dart';

/// يحفظ تقدّم الطالب على الهاتف: الدروس المكتملة، حالة اختبارات كل درس،
/// نتائج الامتحانات ومحاولاتها، نصوص الكتابة، ومراجعة الكلمات.
class ProgressStore {
  ProgressStore._(this._prefs);

  static const _completedKey = 'progress.completed_lessons';
  static const _completedOnKey = 'progress.completed_on';
  static const _scorePrefix = 'progress.best_score.';
  static const _trackPrefix = 'lesson.track.';
  static const _levelStartedKey = 'progress.level_started';
  static const _examResultPrefix = 'exams.last_result.';
  static const _bestExamResultPrefix = 'exams.best_result.';
  static const _levelAttemptsPrefix = 'exams.level_attempts.';
  static const _writingPrefix = 'exams.writing.';
  static const _passedLevelsKey = 'progress.passed_level_exams';
  static const _wordReviewsKey = 'vocab.reviews';
  static const _readingResultsKey = 'reading.results';
  static const _placementResultKey = 'placement.result';
  static const _placementLevelKey = 'placement.level';
  static const _placementSkippedKey = 'placement.skipped';
  static const _studyPlanKey = 'onboarding.plan';
  static const _motivationKey = 'motivation';
  static const _mistakesKey = 'mistakes';
  static const _languageKey = 'settings.explanationLanguage';

  final SharedPreferences _prefs;

  static Future<ProgressStore> open() async =>
      ProgressStore._(await SharedPreferences.getInstance());

  // ── JSON ──────────────────────────────────────────────────────────────

  Map<String, Object?>? _readJson(String key) {
    final raw = _prefs.getString(key);
    if (raw == null) return null;
    try {
      return (jsonDecode(raw) as Map).cast<String, Object?>();
    } on Object {
      // بيانات مكسورة: نتجاهلوها.
      return null;
    }
  }

  Future<void> _writeJson(String key, Object value) =>
      _prefs.setString(key, jsonEncode(value));

  /// كل المفاتيح اللي تبدا بـ [prefix]، بلا الـ prefix.
  Map<String, Map<String, Object?>> _readAll(String prefix) => {
    for (final key in _prefs.getKeys())
      if (key.startsWith(prefix)) key.substring(prefix.length): ?_readJson(key),
  };

  // ── الدروس ────────────────────────────────────────────────────────────

  Set<String> loadCompleted() =>
      (_prefs.getStringList(_completedKey) ?? const []).toSet();

  Future<void> saveCompleted(Set<String> ids) =>
      _prefs.setStringList(_completedKey, ids.toList()..sort());

  /// يوم إكمال كل درس (`2026-12-03`)، للحدّ اليومي.
  Map<String, String> loadCompletedOn() => {
    for (final e in (_readJson(_completedOnKey) ?? const {}).entries)
      e.key: '${e.value}',
  };

  Future<void> saveCompletedOn(Map<String, String> days) =>
      _writeJson(_completedOnKey, days);

  /// أحسن نسبة (0–100) في اختبار الدرس بالقواعد القديمة، أو null.
  int? loadBestScore(String lessonId) =>
      _prefs.getInt('$_scorePrefix$lessonId');

  /// حالة اختبارات الدروس، بالمفتاح `<lessonId>.<part>`.
  Map<String, Map<String, Object?>> loadTracks() => _readAll(_trackPrefix);

  Future<void> saveTrack(String key, Map<String, Object?> json) =>
      _writeJson('$_trackPrefix$key', json);

  /// أول يوم في كل مستوى، لهدف المدة.
  Map<String, String> loadLevelStarts() => {
    for (final e in (_readJson(_levelStartedKey) ?? const {}).entries)
      e.key: '${e.value}',
  };

  Future<void> saveLevelStarts(Map<String, String> days) =>
      _writeJson(_levelStartedKey, days);

  // ── الامتحانات ────────────────────────────────────────────────────────

  /// رموز المستويات اللي نجح فيها الطالب (ما يتنحّاش).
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
    _readAll(prefix).forEach((id, json) {
      try {
        results[id] = ExamResult.fromJson(json);
      } on Object {
        // بيانات قديمة ولا مكسورة: نتجاهلوها.
      }
    });
    return results;
  }

  Future<void> saveExamResult(String examId, ExamResult result) =>
      _writeJson('$_examResultPrefix$examId', result.toJson());

  Future<void> saveBestExamResult(String examId, ExamResult result) =>
      _writeJson('$_bestExamResultPrefix$examId', result.toJson());

  Map<String, LevelExamAttempts> loadLevelExamAttempts() => {
    for (final e in _readAll(_levelAttemptsPrefix).entries)
      e.key: LevelExamAttempts.fromJson(e.value),
  };

  Future<void> saveLevelExamAttempts(String examId, LevelExamAttempts a) =>
      _writeJson('$_levelAttemptsPrefix$examId', a.toJson());

  String? loadWriting(String examId, String taskId) =>
      _prefs.getString('$_writingPrefix$examId.$taskId');

  Future<void> saveWriting(String examId, String taskId, String text) =>
      _prefs.setString('$_writingPrefix$examId.$taskId', text);

  // ── المفردات ──────────────────────────────────────────────────────────

  Map<String, Map<String, Object?>> loadWordReviews() => {
    for (final e in (_readJson(_wordReviewsKey) ?? const {}).entries)
      if (e.value is Map) e.key: (e.value! as Map).cast<String, Object?>(),
  };

  Future<void> saveWordReviews(Map<String, Object> json) =>
      _writeJson(_wordReviewsKey, json);

  // ── القراءة ───────────────────────────────────────────────────────────

  /// أحسن نتيجة في كل نص قراءة، حسب الـ id.
  Map<String, ReadingResult> loadReadingResults() {
    final results = <String, ReadingResult>{};
    (_readJson(_readingResultsKey) ?? const {}).forEach((id, json) {
      try {
        results[id] = ReadingResult.fromJson(
          (json! as Map).cast<String, Object?>(),
        );
      } on Object {
        // بيانات مكسورة: نتجاهلوها.
      }
    });
    return results;
  }

  Future<void> saveReadingResults(Map<String, ReadingResult> results) =>
      _writeJson(_readingResultsKey, {
        for (final e in results.entries) e.key: e.value.toJson(),
      });

  // ── تحديد المستوى ─────────────────────────────────────────────────────

  /// آخر نتيجة في اختبار تحديد المستوى، ولا null.
  PlacementResult? loadPlacementResult() {
    final json = _readJson(_placementResultKey);
    if (json == null) return null;
    try {
      return PlacementResult.fromJson(json);
    } on Object {
      return null;
    }
  }

  Future<void> savePlacementResult(PlacementResult result) =>
      _writeJson(_placementResultKey, result.toJson());

  /// أعلى مستوى بدا منو بالاختبار (ما يهبطش بمحاولة أضعف).
  String? loadPlacementLevel() => _prefs.getString(_placementLevelKey);

  Future<void> savePlacementLevel(String code) =>
      _prefs.setString(_placementLevelKey, code);

  /// فوّت الاختبار وبدا من الأول.
  bool loadPlacementSkipped() => _prefs.getBool(_placementSkippedKey) ?? false;

  Future<void> savePlacementSkipped() =>
      _prefs.setBool(_placementSkippedKey, true);

  // ── البداية ───────────────────────────────────────────────────────────

  StudyPlan? loadStudyPlan() {
    final json = _readJson(_studyPlanKey);
    if (json == null) return null;
    try {
      return StudyPlan.fromJson(json);
    } on Object {
      return null;
    }
  }

  Future<void> saveStudyPlan(StudyPlan plan) =>
      _writeJson(_studyPlanKey, plan.toJson());

  // ── لغة الشرح ─────────────────────────────────────────────────────────

  /// رمز لغة الشرح ([AppLanguage.code])، ولا null كان ما اختارش بعد.
  String? loadLanguage() => _prefs.getString(_languageKey);

  Future<void> saveLanguage(String code) =>
      _prefs.setString(_languageKey, code);

  // ── التحفيز ودفتر الأخطاء ─────────────────────────────────────────────

  Motivation loadMotivation() {
    final json = _readJson(_motivationKey);
    if (json == null) return Motivation();
    try {
      return Motivation.fromJson(json);
    } on Object {
      return Motivation();
    }
  }

  Future<void> saveMotivation(Motivation motivation) =>
      _writeJson(_motivationKey, motivation.toJson());

  /// الأسئلة اللي غلط فيها، حسب المفتاح.
  Map<String, Mistake> loadMistakes() {
    final mistakes = <String, Mistake>{};
    (_readJson(_mistakesKey) ?? const {}).forEach((key, json) {
      try {
        mistakes[key] = Mistake.fromJson((json! as Map).cast());
      } on Object {
        // بيانات مكسورة: نتجاهلوها.
      }
    });
    return mistakes;
  }

  Future<void> saveMistakes(Map<String, Mistake> mistakes) => _writeJson(
    _mistakesKey,
    {for (final e in mistakes.entries) e.key: e.value.toJson()},
  );
}
