import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/challenge.dart';
import '../models/comeback.dart';
import '../models/exam.dart';
import '../models/motivation.dart';
import '../models/placement.dart';
import '../models/progress_merge.dart';
import '../models/reading.dart';
import '../models/reminder_plan.dart';
import '../models/study_plan.dart';
import 'memory_preferences.dart';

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
  static const _readingDoneKey = 'reading.done_on';
  static const _clockAnchorKey = 'clock.anchor';
  static const _leaderboardAheadKey = 'leaderboard.ahead';
  static const _conversationsKey = 'conversations.done_on';
  static const _writingDoneKey = 'writing.done_on';
  static const _listeningDoneKey = 'listening.done_on';
  static const _challengesKey = 'challenges.best';
  static const _placementResultKey = 'placement.result';
  static const _placementLevelKey = 'placement.level';
  static const _placementSkippedKey = 'placement.skipped';
  static const _studyPlanKey = 'onboarding.plan';
  static const _motivationKey = 'motivation';
  static const _mistakesKey = 'mistakes';
  static const _languageKey = 'settings.explanationLanguage';
  static const _studentNameKey = 'profile.name';
  static const _introEnabledKey = 'settings.intro';
  static const _introReleaseKey = 'intro.release';
  static const _examFormatKey = 'exams.format';
  static const _soundsKey = 'settings.sounds';
  static const _motionKey = 'settings.motion';
  static const _comebackKey = 'progress.comeback';
  static const _accountOfferKey = 'account.offer_dismissed';
  static const _reminderSettingsKey = 'reminders.settings';
  static const _reminderOfferKey = 'reminders.offer_dismissed';
  static const _syncOwnerKey = 'sync.owner';
  static const _syncBasePrefix = 'sync.base.';

  final SharedPreferences _prefs;

  static Future<ProgressStore> open() async =>
      ProgressStore._(await SharedPreferences.getInstance());

  /// فارغ وفي الذاكرة برك: تجربة البداية (`OnboardingPreview`).
  ProgressStore.memory() : _prefs = MemoryPreferences();

  /// يتنادى مع كل كتابة لتقدّم الطالب (المزامنة تستنّى بيه).
  void Function()? onSaved;

  Future<void> _saved(Future<bool> write) {
    onSaved?.call();
    return write;
  }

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
      _saved(_prefs.setString(key, jsonEncode(value)));

  /// كل المفاتيح اللي تبدا بـ [prefix]، بلا الـ prefix.
  Map<String, Map<String, Object?>> _readAll(String prefix) => {
    for (final key in _prefs.getKeys())
      if (key.startsWith(prefix)) key.substring(prefix.length): ?_readJson(key),
  };

  // ── الدروس ────────────────────────────────────────────────────────────

  Set<String> loadCompleted() =>
      (_prefs.getStringList(_completedKey) ?? const []).toSet();

  Future<void> saveCompleted(Set<String> ids) =>
      _saved(_prefs.setStringList(_completedKey, ids.toList()..sort()));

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
      _saved(_prefs.setStringList(_passedLevelsKey, codes.toList()..sort()));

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
      _saved(_prefs.setString('$_writingPrefix$examId.$taskId', text));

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

  /// يوم أوّل نتيجة في كل نص (باش نعرفو قدّاش نص جديد خذا في النهار).
  Map<String, String> loadReadingDone() => {
    for (final e in (_readJson(_readingDoneKey) ?? const {}).entries)
      e.key: '${e.value}',
  };

  Future<void> saveReadingDone(Map<String, String> days) =>
      _writeJson(_readingDoneKey, days);

  // ── الهاتف هذا برك، ما يتزامنش ─────────────────────────────────────────

  /// آخر وقت معروف (`ClockAnchor`).
  String? loadClockAnchor() => _prefs.getString(_clockAnchorKey);

  Future<void> saveClockAnchor(String anchor) =>
      _prefs.setString(_clockAnchorKey, anchor);

  /// الترتيب وقت آخر زيارة: `key` (الأسبوع والحساب) و`ahead` (اللي قبلو).
  Json? loadLeaderboardAhead() => _readJson(_leaderboardAheadKey);

  Future<void> saveLeaderboardAhead(String key, Set<String> ahead) =>
      _prefs.setString(
        _leaderboardAheadKey,
        jsonEncode({'key': key, 'ahead': ahead.toList()}),
      );

  // ── المحادثة ──────────────────────────────────────────────────────────

  /// يوم إكمال كل وحدة محادثة، بالمفتاح `<topicId>/<level>`.
  Map<String, String> loadConversationsDone() => {
    for (final e in (_readJson(_conversationsKey) ?? const {}).entries)
      e.key: '${e.value}',
  };

  Future<void> saveConversationsDone(Map<String, String> days) =>
      _writeJson(_conversationsKey, days);

  // ── الكتابة ───────────────────────────────────────────────────────────

  /// يوم إكمال كل مهمّة كتابة، بمعرّفها.
  Map<String, String> loadWritingDone() => {
    for (final e in (_readJson(_writingDoneKey) ?? const {}).entries)
      e.key: '${e.value}',
  };

  Future<void> saveWritingDone(Map<String, String> days) =>
      _writeJson(_writingDoneKey, days);

  // ── الاستماع ──────────────────────────────────────────────────────────

  /// يوم إكمال كل تمرين استماع، بمعرّفو.
  Map<String, String> loadListeningDone() => {
    for (final e in (_readJson(_listeningDoneKey) ?? const {}).entries)
      e.key: '${e.value}',
  };

  Future<void> saveListeningDone(Map<String, String> days) =>
      _writeJson(_listeningDoneKey, days);

  // ── التحدّي ضدّ الوقت (على الهاتف هذا برك، ما يتزامنش) ──────────────────

  /// أحسن نتيجة في كل مجموعة أسئلة، حسب الـ id.
  Map<String, ChallengeResult> loadChallengeResults() {
    final results = <String, ChallengeResult>{};
    (_readJson(_challengesKey) ?? const {}).forEach((id, json) {
      try {
        results[id] = ChallengeResult.fromJson((json! as Map).cast());
      } on Object {
        // بيانات مكسورة: نتجاهلوها.
      }
    });
    return results;
  }

  Future<void> saveChallengeResults(Map<String, ChallengeResult> results) =>
      _prefs.setString(
        _challengesKey,
        jsonEncode({for (final e in results.entries) e.key: e.value.toJson()}),
      );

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
      _saved(_prefs.setString(_placementLevelKey, code));

  /// فوّت الاختبار وبدا من الأول.
  bool loadPlacementSkipped() => _prefs.getBool(_placementSkippedKey) ?? false;

  Future<void> savePlacementSkipped() =>
      _saved(_prefs.setBool(_placementSkippedKey, true));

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

  // ── اقتراح الحساب ─────────────────────────────────────────────────────

  /// ما يحبّش اقتراح الحساب في الرئيسية (على الهاتف هذا برك).
  bool loadAccountOfferDismissed() => _prefs.getBool(_accountOfferKey) ?? false;

  Future<void> saveAccountOfferDismissed() =>
      _prefs.setBool(_accountOfferKey, true);

  // ── الإشعارات (على الهاتف هذا برك، ما تتزامنش) ────────────────────────

  ReminderSettings loadReminderSettings() =>
      ReminderSettings.fromJson(_readJson(_reminderSettingsKey) ?? const {});

  Future<void> saveReminderSettings(ReminderSettings settings) =>
      _prefs.setString(_reminderSettingsKey, jsonEncode(settings.toJson()));

  /// جاوب على اقتراح التذكيرات في الرئيسية.
  bool loadReminderOfferDismissed() =>
      _prefs.getBool(_reminderOfferKey) ?? false;

  Future<void> saveReminderOfferDismissed() =>
      _prefs.setBool(_reminderOfferKey, true);

  /// الامتحان اللي يستعدّ ليه الطالب، على الهاتف هذا برك.
  String? loadExamFormat() => _prefs.getString(_examFormatKey);

  Future<void> saveExamFormat(String name) =>
      _prefs.setString(_examFormatKey, name);

  // ── المقدّمة المتحرّكة ────────────────────────────────────────────────

  // على الهاتف هذا برك: ما يتزامنوش.
  bool loadIntroEnabled() => _prefs.getBool(_introEnabledKey) ?? true;

  Future<void> saveIntroEnabled(bool on) =>
      _prefs.setBool(_introEnabledKey, on);

  /// آخر نسخة كبيرة (`appRelease`) شاف فيها المقدّمة الكاملة.
  String? loadIntroRelease() => _prefs.getString(_introReleaseKey);

  Future<void> saveIntroRelease(String release) =>
      _prefs.setString(_introReleaseKey, release);

  /// أصوات المكافآت: مطفية من الأصل.
  bool loadSoundsEnabled() => _prefs.getBool(_soundsKey) ?? false;

  Future<void> saveSoundsEnabled(bool on) => _prefs.setBool(_soundsKey, on);

  /// حركات التطبيق: مشعولة من الأصل.
  bool loadMotionEnabled() => _prefs.getBool(_motionKey) ?? true;

  Future<void> saveMotionEnabled(bool on) => _prefs.setBool(_motionKey, on);

  // ── لغة الشرح ─────────────────────────────────────────────────────────

  /// رمز لغة الشرح ([AppLanguage.code])، ولا null كان ما اختارش بعد.
  String? loadLanguage() => _prefs.getString(_languageKey);

  Future<void> saveLanguage(String code) =>
      _saved(_prefs.setString(_languageKey, code));

  // ── الرجوع بعد غياب ───────────────────────────────────────────────────

  ComebackState? loadComeback() =>
      ComebackState.tryParse(_readJson(_comebackKey));

  Future<void> saveComeback(ComebackState state) =>
      _writeJson(_comebackKey, state.toJson());

  // ── الاسم (على الهاتف هذا برك، ما يتزامنش) ───────────────────────────

  String? loadStudentName() => _prefs.getString(_studentNameKey);

  Future<void> saveStudentName(String? name) => name == null
      ? _prefs.remove(_studentNameKey)
      : _prefs.setString(_studentNameKey, name);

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

  // ── المزامنة مع الحساب ────────────────────────────────────────────────

  /// الـ uid متاع الحساب اللي التقدّم على الهاتف تزامن معاه، ولا null.
  String? get syncOwner => _prefs.getString(_syncOwnerKey);

  Future<void> saveSyncOwner(String uid) =>
      _prefs.setString(_syncOwnerKey, uid);

  /// آخر نسخة تزامنت من [part] ([compactBase])، ولا null.
  Json? loadSyncBase(SyncPart part) =>
      _readJson('$_syncBasePrefix${part.name}');

  Future<void> saveSyncBase(SyncPart part, Json base) =>
      _prefs.setString('$_syncBasePrefix${part.name}', jsonEncode(base));

  Future<void> removeSyncBase(SyncPart part) =>
      _prefs.remove('$_syncBasePrefix${part.name}');

  /// ينسى الحساب (تحذف، ولا الطالب اختار حساب آخر). التقدّم يقعد.
  Future<void> clearSync() => Future.wait([
    _prefs.remove(_syncOwnerKey),
    for (final part in SyncPart.values) removeSyncBase(part),
  ]);

  /// القوائم اللي كل عنصر فيها عندو مفتاح وحدو: الاسم في الخادم ← الـ prefix.
  static const _corePrefixes = {
    'tracks': _trackPrefix,
    'examLast': _examResultPrefix,
    'examBest': _bestExamResultPrefix,
    'attempts': _levelAttemptsPrefix,
  };

  static const _coreJson = {
    'completedOn': _completedOnKey,
    'levelStarts': _levelStartedKey,
    'readings': _readingResultsKey,
    'readingDone': _readingDoneKey,
    'conversations': _conversationsKey,
    'writingDone': _writingDoneKey,
    'listeningDone': _listeningDoneKey,
    'placement': _placementResultKey,
    'plan': _studyPlanKey,
    'comeback': _comebackKey,
  };

  /// كل المحفوظ في [part]، كـ JSON بلا القيم الفارغة.
  Json exportPart(SyncPart part) => switch (part) {
    SyncPart.core => _exportCore(),
    SyncPart.vocab => _readJson(_wordReviewsKey) ?? {},
    SyncPart.mistakes => _readJson(_mistakesKey) ?? {},
    SyncPart.writing => {
      for (final key in _prefs.getKeys())
        if (key.startsWith(_writingPrefix))
          key.substring(_writingPrefix.length): _prefs.getString(key),
    },
  };

  Json _exportCore() {
    final motivation = _readJson(_motivationKey) ?? const {};
    return withoutEmpty({
      'completed': loadCompleted().toList()..sort(),
      'passedLevels': loadPassedLevels().toList()..sort(),
      'scores': {
        for (final key in _prefs.getKeys())
          if (key.startsWith(_scorePrefix))
            key.substring(_scorePrefix.length): _prefs.getInt(key),
      },
      for (final e in _corePrefixes.entries) e.key: _readAll(e.value),
      for (final e in _coreJson.entries) e.key: _readJson(e.value),
      'placementLevel': loadPlacementLevel(),
      'placementSkipped': loadPlacementSkipped() ? true : null,
      'language': loadLanguage(),
      'motivation': withoutEmpty({
        ...motivation,
        'keys': [...?(motivation['keys'] as List?)?.cast<String>()]..sort(),
      }),
    });
  }

  /// يعوّض [part] بـ [data] (نتيجة الدمج). القيم تتبدّل في الذاكرة في الحين
  /// (قبل الـ await)، وما يناديش [onSaved].
  Future<void> importPart(SyncPart part, Json data) {
    final now = exportPart(part);
    final writes = <Future<bool>>[];

    void single(String name, String key, Future<bool> Function(Object v) set) {
      final value = data[name];
      if (sameJson(value, now[name])) return;
      writes.add(value == null ? _prefs.remove(key) : set(value));
    }

    void each(
      Json next,
      Json old,
      String prefix,
      Future<bool> Function(String key, Object v) set,
    ) {
      for (final id in {...old.keys, ...next.keys}) {
        final value = next[id];
        if (sameJson(value, old[id])) continue;
        final key = '$prefix$id';
        writes.add(value == null ? _prefs.remove(key) : set(key, value));
      }
    }

    Future<bool> json(String key, Object v) =>
        _prefs.setString(key, jsonEncode(v));
    Json map(Object? v) => v is Map ? v.cast<String, Object?>() : const {};

    switch (part) {
      case SyncPart.core:
        for (final (name, key) in [
          ('completed', _completedKey),
          ('passedLevels', _passedLevelsKey),
        ]) {
          single(
            name,
            key,
            (v) => _prefs.setStringList(key, (v as List).cast<String>()),
          );
        }
        for (final (name, key) in [
          ('placementLevel', _placementLevelKey),
          ('language', _languageKey),
        ]) {
          single(name, key, (v) => _prefs.setString(key, '$v'));
        }
        single(
          'placementSkipped',
          _placementSkippedKey,
          (v) => _prefs.setBool(_placementSkippedKey, v == true),
        );
        single('motivation', _motivationKey, (v) => json(_motivationKey, v));
        for (final e in _coreJson.entries) {
          single(e.key, e.value, (v) => json(e.value, v));
        }
        for (final e in _corePrefixes.entries) {
          each(map(data[e.key]), map(now[e.key]), e.value, json);
        }
        each(
          map(data['scores']),
          map(now['scores']),
          _scorePrefix,
          (key, v) => _prefs.setInt(key, (v as num).toInt()),
        );
      case SyncPart.vocab:
        if (!sameJson(data, now)) writes.add(json(_wordReviewsKey, data));
      case SyncPart.mistakes:
        if (!sameJson(data, now)) writes.add(json(_mistakesKey, data));
      case SyncPart.writing:
        each(
          data,
          now,
          _writingPrefix,
          (key, v) => _prefs.setString(key, '$v'),
        );
    }
    return Future.wait(writes);
  }
}
