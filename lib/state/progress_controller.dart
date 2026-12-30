import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/services.dart' show rootBundle;
import 'package:material_ui/material_ui.dart';

import '../app_version.dart';
import '../content/content_localizer.dart';
import '../content/content_translations.dart';
import '../data/challenge_catalog.dart';
import '../data/conversation_catalog.dart';
import '../data/course.dart';
import '../data/exams/exam_catalog.dart';
import '../data/exercise_keys.dart';
import '../data/listening_catalog.dart';
import '../data/progress_store.dart';
import '../data/writing_catalog.dart';
import '../l10n/l10n.dart';
import '../models/app_language.dart';
import '../models/challenge.dart';
import '../models/comeback.dart';
import '../models/conversation.dart';
import '../models/daily_goal.dart';
import '../models/daily_tasks.dart';
import '../models/day.dart';
import '../models/exam.dart';
import '../models/exercise.dart';
import '../models/exercise_key.dart';
import '../models/lesson.dart';
import '../models/lesson_status.dart';
import '../models/level.dart';
import '../models/listening.dart';
import '../models/motivation.dart';
import '../models/placement.dart';
import '../models/progress_merge.dart';
import '../models/quiz_track.dart';
import '../models/reading.dart';
import '../models/reminder_plan.dart';
import '../models/study_plan.dart';
import '../models/word.dart';
import '../models/word_review.dart';
import '../models/writing.dart';
import '../services/device_clock.dart';
import '../services/reminders.dart';

export '../models/quiz_track.dart'
    show LessonPart, QuizResult, QuizTrack, maxAttempts;

/// الدرس اللي لازم الطالب يكمّل منو، مع موقعو في المستوى.
class NextLesson {
  const NextLesson({
    required this.lesson,
    required this.number,
    required this.totalInLevel,
    required this.completedInLevel,
    this.availableToday = true,
    this.isReview = false,
    this.afterBreak = false,
  });

  final Lesson lesson;

  /// رقم الدرس في المستوى، يبدا من 1.
  final int number;
  final int totalInLevel;
  final int completedInLevel;

  /// false كي الطالب وصل للحدّ اليومي: الدرس يتفتح غدوة.
  final bool availableToday;

  /// درس مكتمل يرجعلو الطالب بعد 3 محاولات راسبة في امتحان شامل.
  final bool isReview;

  /// المراجعة جات من امتحان الرجوع بعد غياب.
  final bool afterBreak;

  double get levelProgress =>
      totalInLevel == 0 ? 0 : completedInLevel / totalInLevel;
}

/// وضع الطالب في الامتحانات الشاملة متاع مستوى.
class LevelExamStanding {
  const LevelExamStanding({
    required this.available,
    required this.taken,
    required this.passedCount,
    required this.average,
  });

  /// الامتحانات الجاهزة (الباقي «قريباً»).
  final int available;

  /// الامتحانات اللي عندها محاولة على الأقل.
  final int taken;

  /// الامتحانات اللي أحسن نتيجة فيها ناجحة (المجموع والأقسام).
  final int passedCount;

  /// معدّل أحسن النتائج المعروفة (بالتقريب للأسفل)، ولا null كان ما فماش
  /// حتى نتيجة معروفة.
  final int? average;

  /// نجح في المستوى: امتحاناتو العشرة الكل مكتوبة ونجح فيهم، والمعدّل
  /// ≥ 80%. مستوى امتحاناتو ناقصة ما يتعدّاش.
  bool get levelPassed =>
      available >= levelExamsPerLevel &&
      passedCount == available &&
      (average ?? 0) >= levelAveragePercent;
}

/// يمسك تقدّم الطالب ويحسب منو حالة الدروس والمستويات.
class ProgressController extends ChangeNotifier {
  ProgressController({
    required ProgressStore store,
    List<LevelDefinition> levels = Course.levels,
    this.clock = DateTime.now,
  }) : _store = store,
       _sourceLevels = levels,
       _content = LocalizedContent.source(
         levels,
         {for (final e in ExamCatalog.all) e.id: e},
         ConversationCatalog.all,
         WritingCatalog.all,
         ListeningCatalog.all,
       ),
       _challengeResults = store.loadChallengeResults(),
       _accountOfferDismissed = store.loadAccountOfferDismissed(),
       _reminderSettings = store.loadReminderSettings(),
       _reminderOfferDismissed = store.loadReminderOfferDismissed() {
    _readStore();
    _ensureLevelStarts();
    ExerciseKeys.register(levels);
    _migrateExerciseKeys();
  }

  /// يقرا المحفوظ الكل من [_store] (في الأول، وبعد المزامنة).
  void _readStore() {
    void fill<K, V>(Map<K, V> map, Map<K, V> values) => map
      ..clear()
      ..addAll(values);
    _completed
      ..clear()
      ..addAll(_store.loadCompleted());
    _passedLevels
      ..clear()
      ..addAll(_store.loadPassedLevels());
    fill(_completedOn, _store.loadCompletedOn());
    fill(_levelStarts, _store.loadLevelStarts());
    fill(_examResults, _store.loadExamResults());
    fill(_bestExamResults, _store.loadBestExamResults());
    fill(_examAttempts, _store.loadLevelExamAttempts());
    fill(_readingResults, _store.loadReadingResults());
    fill(_readingDone, _store.loadReadingDone());
    fill(_conversationsDone, _store.loadConversationsDone());
    fill(_writingDone, _store.loadWritingDone());
    fill(_listeningDone, _store.loadListeningDone());
    fill(_mistakes, _store.loadMistakes());
    fill(_legacyScores, {
      for (final level in _sourceLevels)
        for (final lesson in level.lessons)
          lesson.id: ?_store.loadBestScore(lesson.id),
    });
    fill(_tracks, {
      for (final e in _store.loadTracks().entries)
        e.key: QuizTrack.fromJson(e.value),
    });
    _wordReviews.clear();
    _store.loadWordReviews().forEach((key, json) {
      try {
        _wordReviews[key] = WordReview.fromJson(json);
      } on Object {
        // بيانات مكسورة: الكلمة ترجع جديدة.
      }
    });
    _placementResult = _store.loadPlacementResult();
    _placementLevel = _store.loadPlacementLevel();
    _placementSkipped = _store.loadPlacementSkipped();
    _comeback = _store.loadComeback();
    _studyPlan = _store.loadStudyPlan();
    _language = AppLanguage.fromCode(_store.loadLanguage());
    _motivation = _store.loadMotivation();
  }

  /// المحفوظ على الهاتف، للمزامنة برك (`SyncController`).
  ProgressStore get store => _store;

  /// يعوّض [part] بنتيجة الدمج مع الحساب، والشاشات تتعاود تتبنى. القراءة من
  /// جديد تصير قبل أي await، باش حتى كتابة قديمة ما تجي بيناتهم.
  Future<void> applySynced(SyncPart part, Json data) async {
    final languageBefore = language;
    final saves = <Future<void>>[_store.importPart(part, data)];
    _readStore();
    _migrateExerciseKeys();
    if (part == SyncPart.core) {
      // امتحانات تعدّاو على هاتفين ينجمو مع بعضهم يكمّلو المستوى.
      final passed = _levels.where((l) => levelStanding(l).levelPassed);
      if (passed.where((l) => _passedLevels.add(l.code)).isNotEmpty) {
        saves.add(_store.savePassedLevels(_passedLevels));
      }
      saves
        ..addAll(_ensureLevelStarts())
        ..addAll(_resolveReviews());
      final badges = _motivation.badges.length;
      _checkBadges(today);
      if (_motivation.badges.length != badges) {
        saves.add(_store.saveMotivation(_motivation));
      }
    }
    notifyListeners();
    if (language != languageBefore) saves.add(refreshContent());
    saves.add(rescheduleReminders());
    await Future.wait(saves);
  }

  /// اقتراح الحساب في الرئيسية: بعد أوّل درس، حتى يقول «لاحقاً».
  bool get offersAccount => !_accountOfferDismissed && _completed.isNotEmpty;

  Future<void> dismissAccountOffer() async {
    _accountOfferDismissed = true;
    notifyListeners();
    await _store.saveAccountOfferDismissed();
  }

  /// يحوّل مفاتيح التمارين القديمة (من النص العربي) في دفتر الأخطاء وفي
  /// XP التمارين للمفاتيح الثابتة. الغلطة اللي ما لقيناش تمرينها (المحتوى
  /// تبدّل) تقعد بمفتاحها القديم مع [unmatchedLegacyKeyPrefix]. ما يخدم
  /// شي كان ما فماش مفاتيح قديمة.
  void _migrateExerciseKeys() {
    const xpPrefix = 'ex:';
    final oldMistakes = [..._mistakes.keys.where(isLegacyExerciseKey)];
    final oldXp = [
      for (final k in _motivation.xpKeys)
        if (k.startsWith(xpPrefix) &&
            isLegacyExerciseKey(k.substring(xpPrefix.length)))
          k,
    ];
    if (oldMistakes.isEmpty && oldXp.isEmpty) return;
    final map = ExerciseKeys.legacyMap(_levels);
    String convert(String old) => map[old] ?? '$unmatchedLegacyKeyPrefix$old';
    for (final old in oldMistakes) {
      final mistake = _mistakes.remove(old)!;
      final key = convert(old);
      _mistakes.putIfAbsent(key, () => mistake.rekeyed(key));
    }
    for (final old in oldXp) {
      _motivation.xpKeys
        ..remove(old)
        ..add('$xpPrefix${convert(old.substring(xpPrefix.length))}');
    }
    unawaited(
      Future.wait([
        if (oldMistakes.isNotEmpty) _store.saveMistakes(_mistakes),
        if (oldXp.isNotEmpty) _store.saveMotivation(_motivation),
      ]),
    );
  }

  static Future<ProgressController> load({
    DateTime Function() clock = DateTime.now,
  }) async {
    final controller = ProgressController(
      store: await ProgressStore.open(),
      clock: clock,
    );
    await controller.refreshContent();
    return controller;
  }

  /// يحمّل ترجمة المحتوى للغة [code] (من الـ assets؛ التستات تنجم تبدّلو).
  static Future<ContentTranslations> Function(String code) loadContent = (
    code,
  ) => ContentTranslations.load(rootBundle, code);

  /// أقصى عدد دروس جداد تكمل في نهار واحد.
  static const dailyNewLessons = 2;

  /// أقصى عدد بطاقات في المراجعة اليومية.
  static const dailyReviewLimit = 20;

  final ProgressStore _store;

  /// المحتوى بلغة المصدر (العربية)، كيف تكتب في الكود.
  final List<LevelDefinition> _sourceLevels;

  /// المحتوى بلغة الشرح ([refreshContent]).
  LocalizedContent _content;
  AppLanguage _contentLanguage = AppLanguage.arabic;
  int _contentRequest = 0;

  List<LevelDefinition> get _levels => _content.levels;

  /// الساعة (تتعوّض في التستات).
  final DateTime Function() clock;
  final Set<String> _completed = {};
  final Map<String, String> _completedOn = {};
  final Set<String> _passedLevels = {};
  final Map<String, String> _levelStarts = {};
  final Map<String, int> _legacyScores = {};
  final Map<String, QuizTrack> _tracks = {};
  final Map<String, ExamResult> _examResults = {};
  final Map<String, ExamResult> _bestExamResults = {};
  final Map<String, LevelExamAttempts> _examAttempts = {};
  final Map<String, WordReview> _wordReviews = {};
  final Map<String, ReadingResult> _readingResults = {};
  final Map<String, String> _readingDone = {};
  final Map<String, String> _conversationsDone = {};
  final Map<String, String> _writingDone = {};
  final Map<String, String> _listeningDone = {};
  final Map<String, ChallengeResult> _challengeResults;
  String? _lastChallenge;
  PlacementResult? _placementResult;
  String? _placementLevel;
  bool _placementSkipped = false;
  ComebackState? _comeback;
  bool _accountOfferDismissed;
  ReminderSettings _reminderSettings;
  bool _reminderOfferDismissed;
  bool _remindersAllowed = true;
  StudyPlan? _studyPlan;
  AppLanguage? _language;
  Motivation _motivation = Motivation();
  final Map<String, Mistake> _mistakes = {};
  bool _developerMode = false;

  /// يجدول التذكيرات (`main` يحطّ [LocalReminders]).
  ReminderScheduler reminders = NoReminders();

  /// وقت ما يتبدّلش مع ساعة الهاتف (`main` يحطّ [PlatformDeviceClock]).
  DeviceClock? deviceClock;

  /// قدّاش الساعة مقدّمة على الوقت الحقيقي ([refreshClock]).
  Duration _clockAhead = Duration.zero;

  Day get today => Day.of(clock());

  /// اليوم للمهام اليومية: تقديم ساعة الهاتف ما يفتح شي.
  Day get taskDay => Day.of(clock().subtract(_clockAhead));

  /// يقارن الساعة مع وقت الهاتف الداخلي. كي يتحلّ التطبيق ولا يرجع من
  /// الخلفية: تبديل الساعة يصير في الإعدادات.
  Future<void> refreshClock() async {
    final device = await deviceClock?.read();
    if (device == null) return;
    final wall = clock();
    final ahead = clockAhead(
      wall,
      device,
      ClockAnchor.tryParse(_store.loadClockAnchor()),
    );
    if (ahead == Duration.zero) {
      await _store.saveClockAnchor(
        '${ClockAnchor(wall: wall, elapsed: device.elapsed, boot: device.boot)}',
      );
    }
    if (ahead == _clockAhead) return;
    _clockAhead = ahead;
    notifyListeners();
  }

  // ── وضع المطوّر ───────────────────────────────────────────────────────

  /// للمطوّر فقط (debug): يفتح المستويات والامتحانات التدريبية الكل ويفوّت
  /// الحدّ اليومي. ما يتحفظش، وكي يتطفى ترجع القواعد العادية.
  bool get developerMode => _developerMode;

  set developerMode(bool value) {
    // في نسخة release ما يتشعلش أبداً، حتى كان زرّ تسرّب للواجهة.
    if (kReleaseMode || value == _developerMode) return;
    _developerMode = value;
    notifyListeners();
    // اللغة المقفولة تتستعمل في وضع المطوّر برك: المحتوى يتبعها.
    unawaited(refreshContent());
  }

  /// للمطوّر فقط (debug): يكمّل كل دروس المستوى [code] مرة وحدة، باش نجرّبو
  /// الامتحانات الشاملة بسرعة. يتحفظ كيف التقدّم العادي (من غير ما يتحسب
  /// في الحدّ اليومي).
  Future<void> completeAllLessons(String code) async {
    if (kReleaseMode) return;
    final level = _levels.where((l) => l.code == code).firstOrNull;
    if (level == null) return;
    final added = level.lessons.where((l) => _completed.add(l.id)).length;
    if (added == 0) return;
    notifyListeners();
    await _store.saveCompleted(_completed);
  }

  // ── الدروس ────────────────────────────────────────────────────────────

  bool isCompleted(Lesson lesson) => _completed.contains(lesson.id);

  /// أحسن نسبة في اختبار القواعد (ولا في الاختبار القديم).
  int? bestScore(Lesson lesson) =>
      _tracks[_trackKey(lesson, LessonPart.grammar)]?.bestPercent ??
      _legacyScores[lesson.id];

  static String _trackKey(Lesson lesson, LessonPart part) =>
      '${lesson.id}.${part.name}';

  /// حالة اختبار [part] في [lesson]. الدروس اللي كملت قبل القاعدة هاذي
  /// تتحسب ناجحة في الزوز.
  QuizTrack track(Lesson lesson, LessonPart part) =>
      _tracks[_trackKey(lesson, part)] ??
      (isCompleted(lesson)
          ? QuizTrack.completed(
              bestPercent: part == LessonPart.grammar
                  ? _legacyScores[lesson.id]
                  : null,
            )
          : const QuizTrack());

  bool _bothPassed(Lesson lesson) =>
      track(lesson, LessonPart.grammar).passed &&
      track(lesson, LessonPart.vocabulary).passed;

  bool _hasStarted(Lesson lesson) =>
      _tracks.containsKey(_trackKey(lesson, LessonPart.grammar));

  /// الدروس المكتملة اليوم لأول مرة.
  int get lessonsCompletedToday {
    final t = '$today';
    return _completedOn.values.where((d) => d == t).length;
  }

  /// وصل للحدّ اليومي (درسين جداد)، إلا في وضع المطوّر.
  bool get dailyLimitReached =>
      !_developerMode && lessonsCompletedToday >= dailyNewLessons;

  LessonStatus statusOf(Lesson lesson) {
    if (isCompleted(lesson)) return LessonStatus.completed;
    for (var l = 0; l < _levels.length; l++) {
      final lessons = _levels[l].lessons;
      final i = lessons.indexWhere((x) => x.id == lesson.id);
      if (i == -1) continue;
      // درس في مستوى مقفول يقعد مقفول، حتى كان اللي قبلو كمل (مثلاً في
      // وضع المطوّر).
      // مستوى قبل المستوى اللي بدا منو بالاختبار: دروسو مفتوحة الكل
      // للمراجعة، من غير ترتيب.
      final unlocked =
          _isLevelUnlocked(l) &&
          (i == 0 || l < _placementIndex || isCompleted(lessons[i - 1]));
      if (!unlocked) return LessonStatus.locked;
      // درس بدا فيه يقعد مفتوح؛ الحدّ يمنع كان بداية درس جديد.
      if (dailyLimitReached && !_hasStarted(lesson)) {
        return LessonStatus.tomorrow;
      }
      return LessonStatus.unlocked;
    }
    return LessonStatus.locked;
  }

  /// درس مكتمل لازم يعاودو (بعد 3 محاولات راسبة في امتحان شامل، ولا بعد
  /// امتحان الرجوع) وما كمّلوش بعد.
  bool needsReview(Lesson lesson) =>
      isCompleted(lesson) &&
      (_isComebackReview(lesson) ||
          _examAttempts.values.any(
            (a) => a.reviewLessonIds.contains(lesson.id),
          )) &&
      !_bothPassed(lesson);

  bool _isComebackReview(Lesson lesson) =>
      _comeback?.reviewLessonIds.contains(lesson.id) ?? false;

  /// كمّل الشرح والتمارين (ولا كلمات الدرس).
  Future<void> recordStudy(Lesson lesson, LessonPart part) =>
      _updateTrack(lesson, part, track(lesson, part).afterStudy());

  /// كمّل تمارين الدعم.
  Future<void> recordSupport(Lesson lesson, LessonPart part) =>
      _updateTrack(lesson, part, track(lesson, part).afterSupport());

  /// جواب على تمرين ولا سؤال اختبار: يتحسب في المهارات (تقرير الأسبوع)،
  /// والغالط يدخل دفتر الأخطاء (والصحيح يخرّجو بعد يومين). التمرين
  /// ([practice]، موش سؤال اختبار) الصحيح يعطي [Xp.exercise] مرّة وحدة.
  Future<void> recordAnswer(
    Lesson lesson,
    LessonPart part,
    Exercise exercise, {
    required bool correct,
    bool practice = true,
  }) async {
    final skill = exercise is ListeningExercise
        ? Skill.listening
        : part == LessonPart.grammar
        ? Skill.grammar
        : Skill.vocabulary;
    _motivation.tally(today, skill, Tally(correct ? 1 : 0, 1));
    final mistakesChanged = _noteAnswer(
      lesson.id,
      exercise,
      grammar: part == LessonPart.grammar,
      correct: correct,
    );
    final saves = [
      ..._activity([
        if (practice && correct) ('ex:${exerciseKey(exercise)}', Xp.exercise),
      ]),
      if (mistakesChanged) _store.saveMistakes(_mistakes),
    ];
    notifyListeners();
    await Future.wait(saves);
  }

  /// يسجّل محاولة في اختبار [part]. [wrongTopics] النقاط اللي غلط فيها.
  /// الدرس يكمل كي ينجح في القواعد والمفردات الزوز.
  Future<void> recordQuizAttempt(
    Lesson lesson,
    LessonPart part,
    QuizResult result, {
    List<String> wrongTopics = const [],
  }) => _updateTrack(
    lesson,
    part,
    track(lesson, part).afterAttempt(result, wrongTopics),
    awards: [if (result.passed) ('quiz:${lesson.id}:${part.name}', Xp.quiz)],
  );

  Future<void> _updateTrack(
    Lesson lesson,
    LessonPart part,
    QuizTrack next, {
    List<(String, int)> awards = const [],
  }) async {
    final key = _trackKey(lesson, part);
    _tracks[key] = next;
    final saves = <Future<void>>[_store.saveTrack(key, next.toJson())];
    if (_bothPassed(lesson) && _completed.add(lesson.id)) {
      _completedOn[lesson.id] = '$today';
      saves
        ..add(_store.saveCompleted(_completed))
        ..add(_store.saveCompletedOn(_completedOn));
    }
    saves.addAll(
      _activity([
        ...awards,
        if (_bothPassed(lesson)) ('lesson:${lesson.id}', Xp.lesson),
      ]),
    );
    saves.addAll(_resolveReviews());
    notifyListeners();
    await Future.wait(saves);
  }

  /// الدرس اللي الطالب يخدم فيه توّا: أول درس لازم يعاودو للمراجعة، ولا أول
  /// درس ما كملش، ولا null كان كمّل الدروس المتوفّرة الكل.
  NextLesson? get nextLesson {
    for (var l = _placementIndex; l < _levels.length; l++) {
      // دروس مستوى مقفل ما تتقترحش: الامتحانات الشاملة تجي قبلها.
      if (!_isLevelUnlocked(l)) return null;
      final level = _levels[l];
      for (var i = 0; i < level.lessons.length; i++) {
        final lesson = level.lessons[i];
        final review = needsReview(lesson);
        if (!isCompleted(lesson) || review) {
          return NextLesson(
            lesson: lesson,
            number: i + 1,
            totalInLevel: level.lessons.length,
            completedInLevel: level.lessons.where(isCompleted).length,
            availableToday: statusOf(lesson) != LessonStatus.tomorrow,
            isReview: review,
            afterBreak: review && _isComebackReview(lesson),
          );
        }
      }
    }
    return null;
  }

  /// الدرس اللي بعد [lesson] في نفس الكورس (حتى لو في المستوى الجاي).
  Lesson? lessonAfter(Lesson lesson) {
    final all = [for (final l in _levels) ...l.lessons];
    final i = all.indexWhere((x) => x.id == lesson.id);
    return i == -1 || i + 1 >= all.length ? null : all[i + 1];
  }

  /// رقم الدرس في مستواه، يبدا من 1.
  int lessonNumber(Lesson lesson) {
    for (final level in _levels) {
      final i = level.lessons.indexWhere((l) => l.id == lesson.id);
      if (i != -1) return i + 1;
    }
    return 0;
  }

  // ── المستويات ─────────────────────────────────────────────────────────

  /// المستويات بالترتيب، بلا تقدّم، بلغة الشرح ([refreshContent]).
  List<LevelDefinition> get levelDefinitions => _levels;

  // ── المحتوى بلغة الشرح ───────────────────────────────────────────────

  /// يعوّض نصوص المحتوى بترجمة [language] (`ContentLocalizer`). العربية
  /// لغة المصدر: المحتوى كيف ما هو. كي تتبدّل اللغة مرتين بسرعة، آخر
  /// اختيار يربح.
  Future<void> refreshContent() async {
    final lang = language;
    final request = ++_contentRequest;
    if (lang == _contentLanguage) return;
    var translations = ContentTranslations.empty;
    if (lang != AppLanguage.arabic) {
      try {
        translations = await loadContent(lang.code);
      } on Object catch (e) {
        debugPrint('ترجمة المحتوى ($lang) لم تُحمَّل: $e');
      }
    }
    if (request != _contentRequest) return;
    _contentLanguage = lang;
    final practice = ExamCatalog.all;
    _content = lang == AppLanguage.arabic
        ? LocalizedContent.source(
            _sourceLevels,
            {for (final e in practice) e.id: e},
            ConversationCatalog.all,
            WritingCatalog.all,
            ListeningCatalog.all,
          )
        : ContentLocalizer(translations).localize(
            _sourceLevels,
            practiceExams: practice,
            conversations: ConversationCatalog.all,
            writing: WritingCatalog.all,
            listening: ListeningCatalog.all,
          );
    ExerciseKeys.register(_levels);
    notifyListeners();
  }

  /// الدرس ولا الامتحان [id] مترجم كامل للغة الشرح (العربية ديما).
  bool isTranslated(String id) => _content.isTranslated(id);

  /// [exam] بلغة الشرح (الامتحانات التدريبية من `ExamCatalog` بالعربية).
  Exam localizedExam(Exam exam) =>
      _content.practiceExams[exam.id] ??
      _levels
          .expand((l) => l.levelExams)
          .where((e) => e.id == exam.id)
          .firstOrNull ??
      exam;

  LevelDefinition? _level(String code) =>
      _levels.where((l) => l.code == code).firstOrNull;

  bool _isLevelComplete(LevelDefinition level) =>
      level.lessons.isNotEmpty && level.lessons.every(isCompleted);

  /// المستوى «تعدّى»: نجح في امتحاناتو الشاملة العشرة (شوف
  /// [LevelExamStanding.levelPassed]). مستوى امتحاناتو ناقصة يقعد ما تعدّاش،
  /// والمستوى اللي بعدو مقفول.
  bool _isLevelPassed(LevelDefinition level) =>
      levelStanding(level).levelPassed;

  /// مفتوح بالقواعد العادية: الأول، ولا اللي قبلو تعدّاه.
  /// بعد غياب طويل، المستويات فوق [ComebackState.levelCap] تتقفل حتى يكمّل
  /// المراجعة.
  bool _isLevelEarned(int levelIndex) {
    if (_comeback case ComebackState(levelCap: final cap?)
        when levelIndex > _levels.indexWhere((l) => l.code == cap)) {
      return false;
    }
    return levelIndex <= _placementIndex ||
        _isLevelPassed(_levels[levelIndex - 1]);
  }

  /// مفتوح في الواجهة: كيف [_isLevelEarned]، ولا الكل في وضع المطوّر.
  bool _isLevelUnlocked(int levelIndex) =>
      _developerMode || _isLevelEarned(levelIndex);

  /// المستوى [code] مفتوح في «تعلّم» وفي خريطة المستويات.
  bool isLevelUnlocked(String code) {
    final i = _levels.indexWhere((l) => l.code == code);
    return i != -1 && _isLevelUnlocked(i);
  }

  /// رمز المستوى اللي قبل [code]، ولا null للمستوى الأول.
  String? previousLevelCode(String code) {
    final i = _levels.indexWhere((l) => l.code == code);
    return i > 0 ? _levels[i - 1].code : null;
  }

  /// المستوى [code] مكتمل في «تعلّم» (كل دروسو كملت).
  bool isLevelCompleted(String code) {
    final level = _level(code);
    return level != null && _isLevelComplete(level);
  }

  /// المستويات مع التقدّم الحقيقي، لخريطة المستويات.
  List<Level> get levels => [
    for (var i = 0; i < _levels.length; i++)
      Level(
        code: _levels[i].code,
        title: _levels[i].title,
        description: _levels[i].description,
        completedLessons: _levels[i].lessons.where(isCompleted).length,
        totalLessons: _levels[i].lessons.length,
        passedExams: levelStanding(_levels[i]).passedCount,
        totalExams: levelExamsPerLevel,
        isUnlocked: _isLevelUnlocked(i),
        isPassed: _isLevelPassed(_levels[i]),
      ),
  ];

  /// المستوى اللي الطالب يخدم فيه توّا: متاع الدرس الجاي، ولا متاع الامتحان
  /// الشامل اللي يستنّاه (نفس بطاقة «تابع»). كمّل كل شي: آخر مستوى.
  LevelDefinition get currentLevel {
    final code = nextLesson?.lesson.levelCode ?? pendingLevelExam?.levelCode;
    if (code != null) {
      if (_level(code) case final level?) return level;
    }
    final fromPlacement = _levels
        .skip(_placementIndex)
        .where((l) => l.lessons.isNotEmpty);
    final withLessons = fromPlacement.isNotEmpty
        ? fromPlacement
        : _levels.where((l) => l.lessons.isNotEmpty);
    return withLessons.firstWhere(
      (l) => !_isLevelComplete(l),
      orElse: () => withLessons.last,
    );
  }

  /// يحفظ أول يوم في كل مستوى مفتوح ما نجحش فيه بعد، لهدف المدة. الفتح
  /// متاع وضع المطوّر ما يتحسبش.
  List<Future<void>> _ensureLevelStarts() {
    var changed = false;
    for (var i = 0; i < _levels.length; i++) {
      final level = _levels[i];
      if (level.lessons.isEmpty || !_isLevelEarned(i)) continue;
      // المستويات اللي قبل المستوى اللي بدا منو بالاختبار: للمراجعة برك.
      if (i < _placementIndex) continue;
      if (_isLevelPassed(level)) continue;
      if (_levelStarts.containsKey(level.code)) continue;
      _levelStarts[level.code] = '$today';
      changed = true;
    }
    if (!changed) return const [];
    final save = _store.saveLevelStarts(_levelStarts);
    unawaited(save);
    return [save];
  }

  /// الأسبوع الحالي في المستوى (من 1)، ولا null كان المستوى مقفل ولا نجح
  /// فيه ولا ما فيهش دروس.
  int? levelWeek(LevelDefinition level) {
    final i = _levels.indexOf(level);
    if (i == -1 || level.lessons.isEmpty || !_isLevelUnlocked(i)) return null;
    if (_isLevelPassed(level)) return null;
    final start = _levelStarts[level.code];
    if (start == null) return 1;
    return today.daysSince(Day.parse(start)) ~/ 7 + 1;
  }

  // ── الامتحانات الشاملة ────────────────────────────────────────────────

  /// الامتحانات الشاملة تتفتح كي يكمّل الطالب كل دروس المستوى. في وضع
  /// المطوّر تتفتح امتحانات كل المستويات حتى قبل الدروس.
  bool isLevelExamUnlocked(LevelDefinition level) =>
      level.levelExams.isNotEmpty &&
      (_developerMode || _isLevelComplete(level));

  /// نجح في المستوى [code] (ما يتنحّاش بمحاولة أضعف من بعد).
  bool isLevelPassed(String code) {
    final level = _level(code);
    return level != null && _isLevelPassed(level);
  }

  /// أحسن نتيجة في [exam] ≥ [levelExamPassPercent]%.
  ///
  /// كي المستوى ناجح، الامتحان الشامل اللي تعدّاه يتحسب ناجح: النسخ القديمة
  /// كانت تحفظ آخر محاولة برك، فالنجاح ينجم يكون تمسح بمحاولة أضعف من بعد،
  /// والنجاح في المستوى هو اللي يقعد. الامتحانات اللي ما تعدّاهاش (مثلاً
  /// اللي تزادو من بعد) ما تتحسبش.
  bool isExamPassed(Exam exam) {
    final best = bestExamResult(exam.id);
    if (best == null) return false;
    // نجاح من نسخة قديمة (تمسح بمحاولة أضعف): المستوى تحفظ ناجح وقتها.
    return best.passed ||
        (exam is LevelExam && _passedLevels.contains(exam.levelCode));
  }

  /// نسبة أحسن نتيجة في [exam]، ولا null كان ما عندوش نتيجة، ولا كان نجح
  /// قبل والنتيجة الناجحة ما تحفظتش (النسخ القديمة): المحفوظة وقتها محاولة
  /// أضعف جات من بعد، وما تتحسبش «أحسن نتيجة».
  int? bestExamPercent(Exam exam) {
    final best = bestExamResult(exam.id);
    if (best == null || (!best.passed && isExamPassed(exam))) return null;
    return best.percent;
  }

  LevelExamAttempts examAttempts(LevelExam exam) =>
      _examAttempts[exam.id] ?? const LevelExamAttempts();

  /// المحاولات الباقية في [exam] (3 كان نجح فيه: المحاولات الجاية تحسّن
  /// المعدّل برك).
  int attemptsLeft(LevelExam exam) =>
      isExamPassed(exam) ? maxExamAttempts : examAttempts(exam).attemptsLeft;

  /// الدروس اللي لازم يعاودهم قبل ما ترجعلو المحاولات في [exam].
  List<Lesson> pendingReview(LevelExam exam) {
    final ids = examAttempts(exam).reviewLessonIds;
    return [
      for (final lesson in _level(exam.levelCode)?.lessons ?? const <Lesson>[])
        if (ids.contains(lesson.id) && !_bothPassed(lesson)) lesson,
    ];
  }

  bool canTakeLevelExam(LevelExam exam) {
    final level = _level(exam.levelCode);
    return level != null &&
        isLevelExamUnlocked(level) &&
        (isExamPassed(exam) || examAttempts(exam).attemptsLeft > 0);
  }

  LevelExamStanding levelStanding(LevelDefinition level) {
    final exams = level.levelExams;
    final known = [for (final e in exams) ?bestExamPercent(e)];
    return LevelExamStanding(
      available: exams.length,
      taken: exams.where((e) => bestExamResult(e.id) != null).length,
      passedCount: exams.where(isExamPassed).length,
      average: known.isEmpty
          ? null
          : known.fold(0, (sum, p) => sum + p) ~/ known.length,
    );
  }

  /// الامتحان الشامل اللي يستنّى الطالب: دروسو كملت وما نجحش في المستوى بعد.
  LevelExam? get pendingLevelExam {
    // المستويات اللي قبل نتيجة تحديد المستوى للمراجعة برك.
    for (final level in _levels.skip(_placementIndex)) {
      // بالقواعد العادية، حتى في وضع المطوّر: الرئيسية ما تقترحش امتحان
      // دروسو ما كملتش.
      if (level.levelExams.isEmpty ||
          !_isLevelComplete(level) ||
          isLevelPassed(level.code)) {
        continue;
      }
      final open = level.levelExams.where(canTakeLevelExam).toList();
      final notPassed = open.where((e) => !isExamPassed(e)).firstOrNull;
      if (notPassed != null) return notPassed;
      if (open.isEmpty) return null;
      // نجح فيهم الكل لكن المعدّل ناقص: الأضعف.
      open.sort(
        (a, b) => (bestExamPercent(a) ?? 0) - (bestExamPercent(b) ?? 0),
      );
      return open.first;
    }
    return null;
  }

  // ── نتائج الامتحانات ──────────────────────────────────────────────────

  /// الامتحانات التدريبية لمستوى تتفتح مع المستوى نفسو، يعني بعد النجاح في
  /// المستوى اللي قبلو.
  bool isExamLevelUnlocked(String levelCode) => isLevelUnlocked(levelCode);

  /// آخر محاولة.
  ExamResult? examResult(String examId) => _examResults[examId];

  /// أحسن محاولة: الناجحة قبل الراسبة، ومن بعد النسبة الأعلى. قبل ما
  /// تتزاد هاذي، كانت آخر محاولة برك تتحفظ، فنرجعولها كي ما فماش أحسن.
  ExamResult? bestExamResult(String examId) =>
      _bestExamResults[examId] ?? _examResults[examId];

  /// يحفظ آخر نتيجة وأحسن نتيجة. في الامتحان الشامل: يحسب المحاولات،
  /// ويرجّع الطالب للدروس الضعيفة بعد 3 رسوبات، ويفتح المستوى الجاي كي
  /// ينجح في المستوى.
  ///
  /// [answers] أجوبة الطالب (حسب id السؤال): أسئلة القواعد الغالطة في
  /// الامتحان الشامل تدخل دفتر الأخطاء.
  Future<void> recordExamResult(
    Exam exam,
    ExamResult result, {
    Map<String, Object> answers = const {},
  }) async {
    final previousBest = bestExamResult(exam.id);
    final wasPassed = isExamPassed(exam);
    final best = previousBest == null || result.isBetterThan(previousBest)
        ? result
        : previousBest;
    // يتحفظ كي يتبدّل، ولا كي كان جاي من آخر محاولة (بيانات قديمة).
    final saveBest = !identical(_bestExamResults[exam.id], best);
    _examResults[exam.id] = result;
    _bestExamResults[exam.id] = best;
    final saves = <Future<void>>[
      _store.saveExamResult(exam.id, result),
      if (saveBest) _store.saveBestExamResult(exam.id, best),
    ];

    for (final s in result.scores) {
      final skill = switch (s.kind) {
        ExamSectionKind.grammar => Skill.grammar,
        ExamSectionKind.reading => Skill.reading,
        ExamSectionKind.listening => Skill.listening,
        ExamSectionKind.writing || ExamSectionKind.speaking => null,
      };
      if (skill != null) _motivation.tally(today, skill, Tally(s.score, s.max));
    }
    if (exam is LevelExam && answers.isNotEmpty) {
      var changed = false;
      for (final section in exam.sections.whereType<GrammarSection>()) {
        for (final part in section.parts) {
          for (final q in part.questions) {
            final lessonId = q.lessonId;
            if (lessonId == null || !answers.containsKey(q.id)) continue;
            changed |= _noteAnswer(
              lessonId,
              ExerciseKeys.examExercise(exam, part, q),
              grammar: true,
              correct: q.isCorrect(answers[q.id]),
            );
          }
        }
      }
      if (changed) saves.add(_store.saveMistakes(_mistakes));
    }
    saves.addAll(
      _activity([
        if (exam is LevelExam && result.passed)
          ('exam:${exam.id}', Xp.levelExam),
      ]),
    );

    if (exam is LevelExam) {
      if (!wasPassed && !result.passed) {
        saves.addAll(_recordFailure(exam, result));
      }
      final level = _level(exam.levelCode);
      if (level != null &&
          levelStanding(level).levelPassed &&
          _passedLevels.add(level.code)) {
        saves
          ..add(_store.savePassedLevels(_passedLevels))
          ..addAll(_ensureLevelStarts());
      }
    }
    // شارة المستوى بعد ما يتسجّل النجاح فيه.
    _checkBadges(today);
    saves.add(_store.saveMotivation(_motivation));
    notifyListeners();
    await Future.wait(saves);
  }

  List<Future<void>> _recordFailure(LevelExam exam, ExamResult result) {
    var attempts = examAttempts(exam).afterFailure(result);
    final lessons = _level(exam.levelCode)?.lessons ?? const <Lesson>[];
    if (attempts.failures >= maxExamAttempts &&
        attempts.reviewLessonIds.isEmpty) {
      // ما نعرفوش الدروس الضعيفة (نتائج قديمة): يعاود المستوى الكل.
      attempts = LevelExamAttempts(
        failures: attempts.failures,
        reviewLessonIds: [for (final l in lessons) l.id],
      );
    }
    _examAttempts[exam.id] = attempts;
    final saves = [_store.saveLevelExamAttempts(exam.id, attempts)];
    saves.addAll(
      _restartLessons(
        lessons.where((l) => attempts.reviewLessonIds.contains(l.id)),
      ),
    );
    return saves;
  }

  /// [lessons] ترجع من الأول (شرح، تمارين، اختبارات)، لكنها تقعد مكتملة.
  List<Future<void>> _restartLessons(Iterable<Lesson> lessons) {
    final saves = <Future<void>>[];
    for (final lesson in lessons) {
      for (final part in LessonPart.values) {
        final fresh = QuizTrack(bestPercent: track(lesson, part).bestPercent);
        final key = _trackKey(lesson, part);
        _tracks[key] = fresh;
        saves.add(_store.saveTrack(key, fresh.toJson()));
      }
    }
    return saves;
  }

  /// كي يكمّل الدروس الضعيفة متاع امتحان، ترجعلو 3 محاولات جداد. ومراجعة
  /// الرجوع بعد غياب تحلّ المستوى اللي تقفل.
  List<Future<void>> _resolveReviews() {
    final saves = <Future<void>>[];
    final comeback = _comeback;
    if (comeback != null &&
        comeback.reviewLessonIds.isNotEmpty &&
        comeback.reviewLessonIds.every((id) {
          final lesson = _lessonById(id);
          return lesson == null || _bothPassed(lesson);
        })) {
      final done = _comeback = ComebackState(on: comeback.on);
      saves
        ..add(_store.saveComeback(done))
        ..addAll(_ensureLevelStarts());
    }
    for (final level in _levels) {
      for (final exam in level.levelExams) {
        final a = examAttempts(exam);
        if (a.reviewLessonIds.isEmpty || pendingReview(exam).isNotEmpty) {
          continue;
        }
        _examAttempts[exam.id] = const LevelExamAttempts();
        saves.add(
          _store.saveLevelExamAttempts(exam.id, const LevelExamAttempts()),
        );
      }
    }
    return saves;
  }

  String? savedWriting(String examId, String taskId) =>
      _store.loadWriting(examId, taskId);

  Future<void> saveWriting(String examId, String taskId, String text) =>
      _store.saveWriting(examId, taskId, text);

  // ── المفردات ──────────────────────────────────────────────────────────

  /// كلمات المستوى اللي تعلّمهم الطالب (نجح في اختبار مفردات درسهم).
  List<Word> learnedWords(LevelDefinition level) => [
    for (final lesson in level.lessons)
      if (_vocabularyLearned(lesson)) ...lesson.words,
  ];

  /// درس مكتمل يراجعو: كلماتو تقعد محسوبة.
  bool _vocabularyLearned(Lesson lesson) =>
      isCompleted(lesson) || track(lesson, LessonPart.vocabulary).passed;

  WordReview? wordReview(Word word) => _wordReviews[word.key];

  /// الكلمات المحفوظة في المستوى.
  int masteredCount(LevelDefinition level) =>
      learnedWords(level)
          .where((w) => _wordReviews[w.key]?.isMastered ?? false)
          .length;

  /// بطاقات المراجعة اليوم: الكلمات اللي وقتها جا، ومن بعد الكلمات الجديدة
  /// (اللي ما تراجعتش قبل)، [dailyReviewLimit] على الأكثر.
  /// كلمات درس ما تترجمش للغة الشرح ما تدخلش (معانيها مازالت بالعربية).
  List<Word> dueWords(LevelDefinition level) {
    final t = today;
    final learned = [
      for (final lesson in level.lessons)
        if (isTranslated(lesson.id) && _vocabularyLearned(lesson))
          ...lesson.words,
    ];
    final due =
        [
          for (final w in learned)
            if (_wordReviews[w.key]?.isDue(t) ?? false) w,
        ]..sort(
          (a, b) =>
              _wordReviews[a.key]!.due.compareTo(_wordReviews[b.key]!.due),
        );
    final fresh = [
      for (final w in learned)
        if (!_wordReviews.containsKey(w.key)) w,
    ];
    return [...due, ...fresh].take(dailyReviewLimit).toList();
  }

  /// يسجّل جواب بطاقة: [remembered] يطلّعها لصندوق أعلى، والنسيان يرجّعها
  /// للأول.
  Future<void> recordWordReview(Word word, {required bool remembered}) async {
    final t = today;
    final current = _wordReviews[word.key] ?? WordReview.fresh(t);
    _wordReviews[word.key] = remembered
        ? current.remembered(t)
        : current.forgotten(t);
    _motivation.tally(t, Skill.vocabulary, Tally(remembered ? 1 : 0, 1));
    final saves = _activity([('review:$t', Xp.review)]);
    notifyListeners();
    await Future.wait([
      ...saves,
      _store.saveWordReviews({
        for (final e in _wordReviews.entries) e.key: e.value.toJson(),
      }),
    ]);
  }

  /// الكلمات اللي تستنّى المراجعة: في مستواه، وإلا في أوّل مستوى مفتوح فيه
  /// كلمات. null كان ما فماش.
  ({LevelDefinition level, List<Word> words})? get nextReview {
    final current = currentLevel;
    for (final level in [current, ..._levels]) {
      if (!_isLevelUnlocked(_levels.indexWhere((l) => l.code == level.code))) {
        continue;
      }
      final words = dueWords(level);
      if (words.isNotEmpty) return (level: level, words: words);
    }
    return null;
  }

  /// هدف اليوم في الرئيسية، من الإكمال المحفوظ (بلا عدّاد جديد).
  DailyGoal get dailyGoal {
    final level = currentLevel;
    final lesson = lessonsCompletedToday > 0;
    final review = _motivation.xpKeys.contains('review:$today');
    final task = [
      _readingDone,
      _conversationsDone,
      _writingDone,
      _listeningDone,
    ].any((done) => done.containsValue('$taskDay'));
    return DailyGoal([
      if (lesson || nextLesson != null) (DailyGoalItem.lesson, lesson),
      if (review || nextReview != null) (DailyGoalItem.review, review),
      if (task ||
          dailyReadings(level).today.isNotEmpty ||
          dailyConversations(level.code).today.isNotEmpty ||
          dailyListening(level.code).today.isNotEmpty ||
          dailyWriting(level.code).today.isNotEmpty)
        (DailyGoalItem.task, task),
    ]);
  }

  // ── التحفيز: XP، السلسلة، الشارات ────────────────────────────────────

  int get totalXp => _motivation.totalXp;

  int get xpToday => _motivation.xpOn(today);

  int xpOn(Day day) => _motivation.xpOn(day);

  /// الأيام المتتالية بنشاط حقيقي (حتى اليوم ولا البارح).
  int get streak => streakState.days;

  /// السلسلة، وحماية السلسلة.
  StreakState get streakState => _streakOn(today);

  /// أيام الراحة في خطة الطالب ما تقطعش السلسلة.
  StreakState _streakOn(Day day) =>
      _motivation.streakState(day, defaultDays: _studyPlan?.days ?? const {});

  /// تعلّم اليوم (نشاط حقيقي، موش فتح التطبيق برك).
  bool get activeToday => _motivation.isActive(today);

  /// الشارات الكل، بالترتيب.
  List<Achievement> get achievements =>
      badgeCatalog([for (final l in _levels) l.code]);

  /// يوم الحصول على [badge]، ولا null.
  Day? achievedOn(Achievement badge) => switch (_motivation.badges[badge.id]) {
    final String d => Day.parse(d),
    null => null,
  };

  int get earnedBadgeCount =>
      achievements.where((b) => _motivation.badges.containsKey(b.id)).length;

  /// وين وصل في شارة مقفولة تتعدّ (الأيام، الكلمات، امتحانات المستوى)، ولا
  /// null كان ما عندها ما يتعدّ.
  ({int done, int total})? badgeProgress(Achievement badge) {
    ({int done, int total}) of(int done, int total) =>
        (done: min(done, total), total: total);
    return switch (badge.id) {
      'streak-7' => of(streak, 7),
      'streak-30' => of(streak, 30),
      'words-100' => of(learnedWordCount, 100),
      'words-500' => of(learnedWordCount, 500),
      _ => switch (_level(badge.levelCode ?? '')) {
        final level? => of(
          levelStanding(level).passedCount,
          levelExamsPerLevel,
        ),
        null => null,
      },
    };
  }

  /// الدروس المكتملة، في المستويات الكل.
  int get completedLessonCount =>
      _levels.fold(0, (sum, l) => sum + l.lessons.where(isCompleted).length);

  /// قدّاش كمل من كل مهارة في [level]. المهارة اللي ما عندهاش محتوى في
  /// المستوى (المحادثة في A0) ما تدخلش.
  List<SkillProgress> skillProgress(LevelDefinition level) {
    final code = level.code;
    return [
      for (final (area, done, total) in [
        (
          SkillArea.grammar,
          level.lessons
              .where(
                (l) => isCompleted(l) || track(l, LessonPart.grammar).passed,
              )
              .length,
          level.lessons.length,
        ),
        (
          SkillArea.vocabulary,
          learnedWords(level).length,
          level.lessons.fold(0, (sum, l) => sum + l.words.length),
        ),
        (SkillArea.listening, listeningDone(code), listeningFor(code).length),
        (
          SkillArea.reading,
          level.readings.where(isReadingPassed).length,
          level.readings.length,
        ),
        (
          SkillArea.writing,
          writingDone(code),
          writingParts(code).fold(0, (sum, p) => sum + p.units.length),
        ),
        (
          SkillArea.conversation,
          conversationsDone(code),
          conversationsFor(code).length,
        ),
      ])
        if (total > 0) (area: area, done: done, total: total),
    ];
  }

  /// كلمات الدروس اللي نجح في مفرداتها، في المستويات الكل.
  int get learnedWordCount =>
      _levels.fold(0, (sum, l) => sum + learnedWords(l).length);

  /// نشاط حقيقي: اليوم يتحسب في السلسلة، و[awards] تعطي XP (مرّة وحدة
  /// لكل عنصر، في حدود اليوم)، والشارات الجديدة تتسجّل. أول نشاط في النهار
  /// يعاود يجدول التذكيرات (تذكيرات اليوم تتلغى).
  List<Future<void>> _activity(List<(String, int)> awards) {
    final t = today;
    final first = _motivation.markActive(t);
    for (final (key, xp) in awards) {
      _motivation.award(key, xp, t);
    }
    _checkBadges(t);
    if (first) unawaited(rescheduleReminders());
    return [_store.saveMotivation(_motivation)];
  }

  void _checkBadges(Day t) {
    final streakNow = _streakOn(t).days;
    final words = learnedWordCount;
    final earned = <String>{
      if (_completed.isNotEmpty) 'first-lesson',
      if (streakNow >= 7) 'streak-7',
      if (streakNow >= 30) 'streak-30',
      if (words >= 100) 'words-100',
      if (words >= 500) 'words-500',
      if (_readingResults.values.any((r) => r.passed)) 'first-reading',
      for (final l in _levels)
        if (_passedLevels.contains(l.code)) 'level-${l.code}',
    };
    for (final id in earned) {
      _motivation.badges.putIfAbsent(id, () => '$t');
    }
  }

  // ── دفتر الأخطاء ──────────────────────────────────────────────────────

  /// الأسئلة اللي غلط فيها وما خرجتش بعد، الأقدم الأول.
  List<Mistake> get mistakes =>
      _mistakes.values.toList()..sort((a, b) => a.addedOn.compareTo(b.addedOn));

  /// الدرس متاع [mistake]، ولا null (درس تنحّى).
  Lesson? mistakeLesson(Mistake mistake) => _lessonById(mistake.lessonId);

  /// جواب في تمارين دفتر الأخطاء: الصحيح في يومين مختلفين يخرّج السؤال.
  Future<void> recordMistakePractice(
    Mistake mistake, {
    required bool correct,
  }) async {
    final e = mistake.exercise;
    final skill = e is ListeningExercise
        ? Skill.listening
        : mistake.grammar
        ? Skill.grammar
        : Skill.vocabulary;
    _motivation.tally(today, skill, Tally(correct ? 1 : 0, 1));
    _noteAnswer(
      mistake.lessonId,
      e,
      key: mistake.key,
      grammar: mistake.grammar,
      correct: correct,
    );
    final saves = [
      ..._activity([if (correct) ('ex:${mistake.key}', Xp.exercise)]),
      _store.saveMistakes(_mistakes),
    ];
    notifyListeners();
    await Future.wait(saves);
  }

  /// يحدّث الدفتر بجواب. يرجّع true كي تبدّل. [key] مفتاح التمرين كان
  /// معروف (تمرين من الدفتر)، وإلا [exerciseKey].
  bool _noteAnswer(
    String lessonId,
    Exercise exercise, {
    String? key,
    required bool grammar,
    required bool correct,
  }) {
    key ??= exerciseKey(exercise);
    final existing = _mistakes[key];
    if (correct) {
      if (existing == null) return false;
      final next = existing.answered(today, correct: true);
      if (next == null) {
        _mistakes.remove(key);
      } else {
        _mistakes[key] = next;
      }
      return true;
    }
    _mistakes[key] =
        existing?.answered(today, correct: false) ??
        Mistake(
          key: key,
          lessonId: lessonId,
          grammar: grammar,
          exercise: exercise,
          addedOn: today,
        );
    return true;
  }

  // ── تقرير الأسبوع ──────────────────────────────────────────────────────

  /// الأسبوع الحالي، من الاثنين لليوم: الدروس، الكلمات الجديدة، XP،
  /// وأضعف مهارة.
  WeeklyReport get weeklyReport {
    final to = today;
    final from = weekStart(to);
    final lessons = [
      for (final level in _levels)
        for (final lesson in level.lessons)
          if (_completedOn[lesson.id] case final String d
              when from <= Day.parse(d) && Day.parse(d) <= to)
            lesson,
    ];
    var active = 0;
    for (var d = from; d <= to; d = d.addDays(1)) {
      if (_motivation.isActive(d)) active++;
    }
    return WeeklyReport(
      from: from,
      to: to,
      lessons: lessons.length,
      words: lessons.fold(0, (sum, l) => sum + l.words.length),
      xp: _motivation.xpBetween(from, to),
      activeDays: active,
      skills: _motivation.talliesBetween(from, to),
    );
  }

  // ── التذكيرات ─────────────────────────────────────────────────────────

  /// شنوّة يستنّى الطالب: درس، ولا بطاقات، ولا دفتر الأخطاء.
  String _waiting(AppLocalizations l10n, {required bool today}) {
    final next = nextLesson;
    if (next != null && (next.availableToday || !today)) {
      return l10n.waitingLesson(next.lesson.title);
    }
    var cards = 0;
    for (var i = 0; i < _levels.length; i++) {
      if (_isLevelUnlocked(i)) cards += dueWords(_levels[i]).length;
    }
    if (cards > 0) return l10n.waitingCards(l10n.countCards(cards));
    if (_mistakes.isNotEmpty) {
      return l10n.waitingMistakes(l10n.countQuestions(_mistakes.length));
    }
    return l10n.waitingAnything;
  }

  /// اختيارات الطالب في «حسابي» ← «الإشعارات».
  ReminderSettings get reminderSettings => _reminderSettings;

  Future<void> setReminderSettings(ReminderSettings settings) async {
    _reminderSettings = settings;
    notifyListeners();
    await Future.wait([
      _store.saveReminderSettings(settings),
      rescheduleReminders(),
    ]);
  }

  /// الهاتف يسمح بالإشعارات (آخر مرّة سألناه، [refreshReminders]).
  bool get remindersAllowed => _remindersAllowed;

  /// اقتراح التذكيرات في الرئيسية: بعد أوّل درس، والإذن ناقص، حتى يجاوب.
  bool get offersReminders =>
      !_remindersAllowed &&
      !_reminderOfferDismissed &&
      _reminderSettings.enabled &&
      _studyPlan != null &&
      _completed.isNotEmpty;

  /// كي يتحلّ التطبيق ولا يرجع من الخلفية: الإذن ينجم يتبدّل من إعدادات
  /// الهاتف، والتذكيرات تتجدول لأيام جداد.
  Future<void> refreshReminders() async {
    await refreshClock();
    _setRemindersAllowed(await reminders.isAllowed());
    await rescheduleReminders();
  }

  void _setRemindersAllowed(bool allowed) {
    if (allowed == _remindersAllowed) return;
    _remindersAllowed = allowed;
    notifyListeners();
  }

  /// يطلب إذن الهاتف (الطالب وافق في التطبيق)، ويرجّع الجواب.
  Future<bool> requestReminderPermission() async {
    final allowed = await reminders.requestPermission();
    _setRemindersAllowed(allowed);
    await dismissReminderOffer();
    if (allowed) await rescheduleReminders();
    return allowed;
  }

  Future<void> dismissReminderOffer() async {
    _reminderOfferDismissed = true;
    notifyListeners();
    await _store.saveReminderOfferDismissed();
  }

  /// يعاود يجدول تذكيرات الأيام الجاية حسب أيام الدراسة ووقتها.
  Future<void> rescheduleReminders() {
    final plan = _studyPlan;
    final l10n = lookupAppLocalizations(language.locale);
    final channel = ReminderChannel(
      name: l10n.reminderChannelName,
      description: l10n.reminderChannelDescription,
    );
    if (plan == null) return reminders.schedule(const [], channel);
    return reminders.schedule(
      planReminders(
        l10n: l10n,
        plan: plan,
        now: clock(),
        lastActive: _motivation.lastActive(today),
        streakOn: (day) => _streakOn(day).days,
        waitingToday: _waiting(l10n, today: true),
        waitingLater: _waiting(l10n, today: false),
        settings: _reminderSettings,
      ),
      channel,
    );
  }

  // ── المهام اليومية ────────────────────────────────────────────────────

  /// قدّاش مهمّة جديدة مفتوحة اليوم في مهارة، في المستويات الكل مع بعضهم.
  /// null = بلا حدّ (وضع المطوّر). تبدا من أوّل يوم في أوّل مستوى فيه
  /// المهارة ([levelCodes]).
  int? _dailyOpen(Iterable<String> levelCodes, Iterable<String?> doneOn) {
    if (_developerMode) return null;
    var start = taskDay;
    for (final code in levelCodes) {
      final from = _levelStarts[code];
      if (from == null) continue;
      final day = Day.parse(from);
      if (day <= start) start = day;
    }
    return dailyAvailable(
      today: taskDay,
      start: start,
      done: [
        for (final d in doneOn)
          if (d != null) Day.parse(d),
      ],
    );
  }

  /// نصوص [level] كيف تتعرض اليوم. النص اللي جرّبو (نجح ولا لا) يقعد مفتوح؛
  /// الجديد يلزمو كذلك الدرس متاعو.
  DailyTasks<ReadingPassage> dailyReadings(LevelDefinition level) =>
      DailyTasks.of(
        level.readings,
        available: _dailyOpen([
          for (final l in _levels) l.code,
        ], _readingDone.values),
        isDone: (r) => _readingResults.containsKey(r.id),
        canOpen: isReadingUnlocked,
      );

  /// النص ينجم يتقرا توّا: جرّبو قبل، ولا من نصوص اليوم.
  bool isReadingOpen(ReadingPassage passage) {
    final level = _level(passage.levelCode);
    if (level == null) return false;
    if (_readingResults.containsKey(passage.id)) return true;
    return dailyReadings(level).today.any((r) => r.id == passage.id);
  }

  DailyTasks<ConversationTopic> dailyConversations(String levelCode) =>
      DailyTasks.of(
        conversationsFor(levelCode),
        available: _dailyOpen(conversationLevels, _conversationsDone.values),
        isDone: (t) => isConversationDone(t, levelCode),
        canOpen: (t) => isTranslated(t.id),
      );

  DailyTasks<ListeningUnit> dailyListening(String levelCode) => DailyTasks.of(
    listeningFor(levelCode),
    available: _dailyOpen(listeningLevels, _listeningDone.values),
    isDone: isListeningDone,
    canOpen: (u) => isTranslated(u.id),
  );

  /// مهام الكتابة مجمّعة حسب النهار ([dailyWritingSets]): في A1 استمارة
  /// ورسالة مع بعضهم.
  DailyTasks<WritingSet> dailyWriting(String levelCode) {
    final sets = {
      for (final code in writingLevels)
        code: dailyWritingSets(writingParts(code)),
    };
    // النهار كمل كي تكمل مهامو الكل: يوم آخر وحدة.
    String? doneOn(WritingSet set) {
      final days = [for (final (_, u) in set) _writingDone[u.id]];
      if (days.contains(null)) return null;
      return days.cast<String>().reduce((a, b) => a.compareTo(b) >= 0 ? a : b);
    }

    return DailyTasks.of(
      sets[levelCode] ?? const [],
      available: _dailyOpen(writingLevels, [
        for (final set in sets.values.expand((s) => s)) doneOn(set),
      ]),
      isDone: (set) => doneOn(set) != null,
      canOpen: (set) => set.every((e) => isTranslated(e.$2.id)),
    );
  }

  // ── القراءة ───────────────────────────────────────────────────────────

  Lesson? _lessonById(String id) {
    for (final level in _levels) {
      for (final lesson in level.lessons) {
        if (lesson.id == id) return lesson;
      }
    }
    return null;
  }

  /// النص يتفتح كي يكمّل الطالب الدرس متاعو، في مستوى مفتوح. في وضع
  /// المطوّر الكل مفتوح.
  bool isReadingUnlocked(ReadingPassage passage) {
    if (_developerMode) return true;
    final lesson = _lessonById(passage.afterLessonId);
    return lesson != null &&
        isLevelUnlocked(passage.levelCode) &&
        isCompleted(lesson);
  }

  // ── اختبار تحديد المستوى ──────────────────────────────────────────────

  /// آخر نتيجة، ولا null كان ما عداش الاختبار.
  PlacementResult? get placementResult => _placementResult;

  /// المستوى اللي بدا منو (أعلى نتيجة)، ولا null.
  String? get placementLevel => _placementLevel;

  /// فوّت الاختبار في الأول.
  bool get placementSkipped => _placementSkipped;

  // ── البداية (Onboarding) ──────────────────────────────────────────────

  /// اختيارات الطالب (الهدف، الوقت، الأيام)، ولا null.
  StudyPlan? get studyPlan => _studyPlan;

  /// كمّل البداية. الطالب اللي بدا قبل ما تتزاد (عندو دروس مكتملة) ما
  /// يتعاودش عليه.
  bool get onboardingDone => _studyPlan != null || _completed.isNotEmpty;

  Future<void> saveStudyPlan(StudyPlan plan) async {
    // الأيام الجديدة من اليوم برك: السلسلة اللي فاتت تقعد كيف ما هي.
    final days = _motivation.studyDays;
    final old = _studyPlan;
    if (days.isEmpty && old != null) {
      days['${today.addDays(-1)}'] = old.days.toList()..sort();
    }
    days['$today'] = plan.days.toList()..sort();
    _studyPlan = plan;
    notifyListeners();
    final exam = plan.examFormat;
    await Future.wait([
      if (exam != null && exam != old?.examFormat)
        _store.saveExamFormat(exam.name),
      _store.saveStudyPlan(plan),
      _store.saveMotivation(_motivation),
      rescheduleReminders(),
    ]);
  }

  // ── الاسم ─────────────────────────────────────────────────────────────

  static const maxNameLength = 30;

  /// الاسم اللي كتبو الطالب للتحيّة، ولا null. على الهاتف هذا برك: ما
  /// يتزامنش وما يظهرش في الترتيب ولا المعارك.
  String? get studentName => _store.loadStudentName();

  /// اسم فارغ ينحّيه.
  Future<void> setStudentName(String name) async {
    final clean = name.trim().replaceAll(RegExp(r'\s+'), ' ');
    final saved = _store.saveStudentName(
      clean.isEmpty ? null : clean.characters.take(maxNameLength).string,
    );
    notifyListeners();
    await saved;
  }

  // ── الامتحان اللي يستعدّ ليه ───────────────────────────────────────────

  /// اختيارو في «امتحانات»، ولا اللي قالو في البداية، ولا Goethe.
  ExamFormat get examFormat =>
      ExamFormat.values.asNameMap()[_store.loadExamFormat()] ??
      _studyPlan?.examFormat ??
      ExamFormat.goethe;

  Future<void> setExamFormat(ExamFormat format) async {
    final saved = _store.saveExamFormat(format.name);
    notifyListeners();
    await saved;
  }

  // ── المقدّمة المتحرّكة ────────────────────────────────────────────────

  /// المقدّمة عند فتح التطبيق؛ تتطفى من «حسابي». على الهاتف هذا برك.
  bool get introEnabled => _store.loadIntroEnabled();

  Future<void> setIntroEnabled(bool on) async {
    final saved = _store.saveIntroEnabled(on);
    notifyListeners();
    await saved;
  }

  /// شاف المقدّمة الكاملة في النسخة الكبيرة هذي: الفتحات الجاية قصيرة.
  bool get introSeen => _store.loadIntroRelease() == appRelease;

  Future<void> markIntroSeen() => _store.saveIntroRelease(appRelease);

  /// أصوات المكافآت؛ تتشعل من «حسابي»، على الهاتف هذا برك.
  bool get soundsEnabled => _store.loadSoundsEnabled();

  Future<void> setSoundsEnabled(bool on) async {
    final saved = _store.saveSoundsEnabled(on);
    notifyListeners();
    await saved;
  }

  /// حركات التطبيق؛ تتطفى من «حسابي»، على الهاتف هذا برك. إعداد الهاتف
  /// («تقليل الحركة») يقعد يخدم وحدو.
  bool get motionEnabled => _store.loadMotionEnabled();

  Future<void> setMotionEnabled(bool on) async {
    final saved = _store.saveMotionEnabled(on);
    notifyListeners();
    await saved;
  }

  // ── لغة الشرح ─────────────────────────────────────────────────────────

  /// لغة الشرح (الواجهة). الطالب اللي ما اختارش بعد (ولا الطالب القديم)
  /// بالعربية. لغة ترجمتها ما كملتش ما تتستعملش، كان في وضع المطوّر
  /// (باش نشوفو الترجمة وهي تتكتب).
  AppLanguage get language {
    final chosen = _language;
    if (chosen != null && (chosen.available || _developerMode)) return chosen;
    return AppLanguage.arabic;
  }

  /// اختار لغة الشرح (في البداية ولا من «حسابي»).
  bool get languageChosen => _language != null;

  /// يبدّل لغة الشرح: الواجهة تتعاود تتبنى بالاتجاه متاعها، والتذكيرات
  /// تتجدول من جديد بنصوصها.
  Future<void> setLanguage(AppLanguage language) async {
    if (!language.available && !_developerMode) return;
    _language = language;
    notifyListeners();
    await Future.wait([
      _store.saveLanguage(language.code),
      rescheduleReminders(),
      refreshContent(),
    ]);
  }

  /// قرّر في الاختبار (عداه ولا فوّتو): ما عادش يتعرض عليه في الأول.
  bool get placementDecided => _placementResult != null || _placementSkipped;

  /// طالب جديد كمّل أسئلة البداية: الاختبار (ولا «أنا مبتدئ تماماً») قبل
  /// التبويبات. اللي بدا يتعلّم قبل ما يولّي إجباري ما يتوقّفش.
  bool get placementRequired =>
      onboardingDone &&
      !placementDecided &&
      _completed.isEmpty &&
      _motivation.activeDays.isEmpty;

  /// رقم المستوى اللي بدا منو بالاختبار (0 كان ما عداش).
  int get _placementIndex {
    final code = _placementLevel;
    if (code == null) return 0;
    final i = _levels.indexWhere((l) => l.code == code);
    return i == -1 ? 0 : i;
  }

  /// أول يوم ينجم يعاود فيه الاختبار، ولا null كان ينجم توّا.
  Day? get nextPlacementDay {
    final last = _placementResult?.takenOn;
    if (last == null) return null;
    final next = last.addDays(placementRetakeDays);
    return today.compareTo(next) >= 0 ? null : next;
  }

  bool get canTakePlacement => nextPlacementDay == null;

  /// يحفظ نتيجة الاختبار. الطالب يبدا من المستوى المقترح، والمستويات اللي
  /// قبلو تتفتح للمراجعة (دروسها ما تتحسبش مكتملة). نتيجة أضعف من بعد ما
  /// تقفلش مستوى تفتح.
  Future<void> recordPlacement(PlacementResult result) async {
    _placementResult = result;
    final newIndex = _levels.indexWhere((l) => l.code == result.levelCode);
    final saves = <Future<void>>[_store.savePlacementResult(result)];
    if (newIndex > _placementIndex || _placementLevel == null) {
      _placementLevel = result.levelCode;
      saves.add(_store.savePlacementLevel(result.levelCode));
    }
    // الاختبار يرجّعو لفوق بعد ما نزل: المستوى يتفتح، والمراجعة تقعد.
    if (_comeback
        case ComebackState(
          :final on,
          :final reviewLessonIds,
          levelCap: final cap?,
        )
        when newIndex > _levels.indexWhere((l) => l.code == cap)) {
      final open = _comeback = ComebackState(
        on: on,
        reviewLessonIds: reviewLessonIds,
      );
      saves.add(_store.saveComeback(open));
    }
    saves.addAll(_ensureLevelStarts());
    notifyListeners();
    await Future.wait(saves);
  }

  /// فوّت الاختبار: يبدا من الأول.
  Future<void> skipPlacement() async {
    if (_placementSkipped) return;
    _placementSkipped = true;
    notifyListeners();
    await _store.savePlacementSkipped();
  }

  // ── الرجوع بعد غياب ───────────────────────────────────────────────────

  /// الدروس اللي يتسأل منها: المكتملين في مستواه؛ وكان مازال ما كمّل فيه
  /// حتى درس، في اللي قبلو.
  List<Lesson> get comebackLessons {
    final current = currentLevel.code;
    for (
      var i = _levels.indexWhere((l) => l.code == current);
      i >= _placementIndex;
      i--
    ) {
      final done = [
        for (final l in _levels[i].lessons)
          if (isCompleted(l) && isTranslated(l.id)) l,
      ];
      if (done.isNotEmpty) return done;
    }
    return const [];
  }

  /// قدّاش من يوم فات على آخر نشاط، كي امتحان الرجوع يلزم؛ وإلا null. يتحسب
  /// من أيام النشاط برك: أي نشاط (والامتحان نفسو) ينحّيه.
  int? get comebackDays {
    final last = _motivation.lastActive(taskDay);
    if (last == null) return null;
    final days = taskDay.daysSince(last);
    return days >= comebackAfterDays && comebackLessons.isNotEmpty
        ? days
        : null;
  }

  /// المستوى اللي ينزل ليه بعد [days] يوم غياب ونتيجة ضعيفة، ولا null.
  String? comebackLowerLevel(int days) {
    if (days < comebackLongDays) return null;
    final code = currentLevel.code;
    final i = _levels.indexWhere((l) => l.code == code);
    return i > 0 && _isLevelEarned(i) ? _levels[i - 1].code : null;
  }

  /// نتيجة امتحان الرجوع، بلا ما تبدّل شي.
  ComebackOutcome comebackOutcome(
    int days,
    List<(ComebackQuestion, bool)> answers,
  ) {
    final correct = answers.where((a) => a.$2).length;
    final percent = answers.isEmpty ? 0 : correct * 100 ~/ answers.length;
    if (percent >= comebackPassPercent) {
      return ComebackOutcome(percent: percent);
    }

    final lower = comebackLowerLevel(days);
    if (lower != null && percent < comebackLowerPercent) {
      final target = _level(lower)!;
      final lessons = target.lessons;
      return ComebackOutcome(
        percent: percent,
        loweredFrom: currentLevel.code,
        loweredTo: lower,
        // مستوى نجح فيه قبل: يراجع آخر دروسو. وإلا يكمّلو عادي.
        review: _isLevelPassed(target)
            ? lessons.sublist(
                max(0, lessons.length - comebackLowerReviewLessons),
              )
            : const [],
      );
    }

    final scores = <String, LessonScore>{};
    for (final (q, ok) in answers) {
      scores[q.lesson.id] =
          (scores[q.lesson.id] ?? const LessonScore(0, 0)) +
          LessonScore(ok ? 1 : 0, 1);
    }
    final weak = [
      for (final l in comebackLessons)
        if (scores[l.id] case final s?
            when s.correct * 100 <
                LevelExamAttempts.weakLessonPercent * s.total)
          l,
    ];
    return ComebackOutcome(
      percent: percent,
      review: weak.sublist(max(0, weak.length - comebackReviewLessons)),
    );
  }

  /// يسجّل امتحان الرجوع ويطبّق النتيجة ([comebackOutcome]). الدروس
  /// المكتملة وXP والشارات ما يتبدّلوش.
  Future<ComebackOutcome> recordComeback(
    int days,
    List<(ComebackQuestion, bool)> answers,
  ) async {
    final outcome = comebackOutcome(days, answers);
    for (final (q, ok) in answers) {
      final skill = q.exercise is ListeningExercise
          ? Skill.listening
          : q.part == LessonPart.grammar
          ? Skill.grammar
          : Skill.vocabulary;
      _motivation.tally(today, skill, Tally(ok ? 1 : 0, 1));
      _noteAnswer(
        q.lesson.id,
        q.exercise,
        grammar: q.part == LessonPart.grammar,
        correct: ok,
      );
    }
    final saves = <Future<void>>[_store.saveMistakes(_mistakes)];
    if (outcome.lowered && _placementLevel == outcome.loweredFrom) {
      _placementLevel = outcome.loweredTo;
      saves.add(_store.savePlacementLevel(outcome.loweredTo!));
    }
    if (!outcome.passed) {
      // مراجعة قديمة ما كملتش تقعد معاها (وقفل المستوى متاعها).
      final old = outcome.lowered ? null : _comeback;
      final state = _comeback = ComebackState(
        on: today,
        reviewLessonIds: {
          ...?old?.reviewLessonIds,
          for (final l in outcome.review) l.id,
        }.toList(),
        levelCap: outcome.lowered && outcome.review.isNotEmpty
            ? outcome.loweredTo
            : old?.levelCap,
      );
      saves
        ..add(_store.saveComeback(state))
        ..addAll(_restartLessons(outcome.review));
    }
    saves
      ..addAll(_ensureLevelStarts())
      ..addAll(_activity(const []));
    notifyListeners();
    await Future.wait(saves);
    return outcome;
  }

  /// الدرس اللي يفتح [passage].
  Lesson? readingLesson(ReadingPassage passage) =>
      _lessonById(passage.afterLessonId);

  /// أحسن نتيجة في [passage]، ولا null.
  ReadingResult? readingResult(ReadingPassage passage) =>
      _readingResults[passage.id];

  bool isReadingPassed(ReadingPassage passage) =>
      _readingResults[passage.id]?.passed ?? false;

  /// النصوص اللي نجح فيها في [level].
  int passedReadings(LevelDefinition level) =>
      level.readings.where(isReadingPassed).length;

  /// يحفظ [result] كان أحسن من اللي قبلو (النص الناجح يقعد ناجح).
  Future<void> recordReading(
    ReadingPassage passage,
    ReadingResult result,
  ) async {
    _motivation.tally(
      today,
      Skill.reading,
      Tally((result.quizPercent + 5) ~/ 10, 10),
    );
    final previous = _readingResults[passage.id];
    final better = previous == null || result.isBetterThan(previous);
    if (previous == null) _readingDone[passage.id] = '$taskDay';
    if (better) _readingResults[passage.id] = result;
    final saves = _activity([
      if (result.passed) ('reading:${passage.id}', Xp.reading),
    ]);
    notifyListeners();
    await Future.wait([
      ...saves,
      if (previous == null) _store.saveReadingDone(_readingDone),
      if (better) _store.saveReadingResults(_readingResults),
    ]);
  }

  // ── المحادثة ──────────────────────────────────────────────────────────

  /// مواضيع المحادثة بلغة الشرح.
  List<ConversationTopic> get conversations => _content.conversations;

  bool isConversationDone(ConversationTopic topic, String levelCode) =>
      _conversationsDone.containsKey(topic.unitKey(levelCode));

  /// مواضيع [levelCode] بالترتيب.
  List<ConversationTopic> conversationsFor(String levelCode) => [
    for (final t in conversations)
      if (t.hasLevel(levelCode)) t,
  ];

  int conversationsDone(String levelCode) =>
      conversationsFor(levelCode)
          .where((t) => isConversationDone(t, levelCode))
          .length;

  /// كمّل الموضوع في المستوى: نشاط في السلسلة، و[Xp.conversation] مرّة
  /// وحدة لكل موضوع في كل مستوى.
  Future<void> completeConversation(
    ConversationTopic topic,
    String levelCode,
  ) async {
    _conversationsDone.putIfAbsent(topic.unitKey(levelCode), () => '$taskDay');
    final saves = _activity([
      ('conversation:${topic.unitKey(levelCode)}', Xp.conversation),
    ]);
    notifyListeners();
    await Future.wait([
      ...saves,
      _store.saveConversationsDone(_conversationsDone),
    ]);
  }

  // ── الاستماع ──────────────────────────────────────────────────────────

  /// تمارين الاستماع بلغة الشرح.
  List<ListeningUnit> get listeningUnits => _content.listening;

  List<ListeningUnit> listeningFor(String levelCode) => [
    for (final u in listeningUnits)
      if (u.levelCode == levelCode) u,
  ];

  bool isListeningDone(ListeningUnit unit) =>
      _listeningDone.containsKey(unit.id);

  int listeningDone(String levelCode) =>
      listeningFor(levelCode).where(isListeningDone).length;

  /// تصحيح محاولة: نشاط في السلسلة ومهارة الاستماع في تقرير الأسبوع.
  Future<void> recordListening(ListeningUnit unit, int percent) async {
    final total = unit.questions.length;
    _motivation.tally(
      today,
      Skill.listening,
      Tally((percent * total / 100).round(), total),
    );
    final saves = _activity(const []);
    notifyListeners();
    await Future.wait(saves);
  }

  /// نجح في التمرين وكمّلو: [Xp.listening] مرّة وحدة.
  Future<void> completeListening(ListeningUnit unit) async {
    _listeningDone.putIfAbsent(unit.id, () => '$taskDay');
    final saves = _activity([('listening:${unit.id}', Xp.listening)]);
    notifyListeners();
    await Future.wait([...saves, _store.saveListeningDone(_listeningDone)]);
  }

  /// كمّل جولات «اربط الكلمات» في درس: [Xp.wordMatch] مرّة وحدة لكل درس.
  Future<void> completeWordMatch(Lesson lesson) async {
    final saves = _activity([('match:${lesson.id}', Xp.wordMatch)]);
    notifyListeners();
    await Future.wait(saves);
  }

  // ── الكتابة ──────────────────────────────────────────────────────────

  /// أجزاء الكتابة في [levelCode] بلغة الشرح.
  List<WritingPart> writingParts(String levelCode) => [
    for (final p in _content.writing)
      if (p.levelCode == levelCode) p,
  ];

  bool isWritingDone(WritingUnit unit) => _writingDone.containsKey(unit.id);

  int writingDone(String levelCode) =>
      writingParts(levelCode)
          .expand((p) => p.units)
          .where(isWritingDone)
          .length;

  /// المسودّة: نفس خزنة الكتابة في الامتحانات (تتزامن).
  static const _writingDrafts = 'practice';

  String? writingDraft(WritingUnit unit) =>
      _store.loadWriting(_writingDrafts, unit.id);

  Future<void> saveWritingDraft(WritingUnit unit, String text) =>
      _store.saveWriting(_writingDrafts, unit.id, text);

  /// كمّل المهمّة: نشاط في السلسلة، و[Xp.writing] مرّة وحدة.
  Future<void> completeWriting(WritingUnit unit) async {
    _writingDone.putIfAbsent(unit.id, () => '$taskDay');
    final saves = _activity([('writing:${unit.id}', Xp.writing)]);
    notifyListeners();
    await Future.wait([...saves, _store.saveWritingDone(_writingDone)]);
  }

  // ── التحدّي ضدّ الوقت ──────────────────────────────────────────────────

  /// المجموعات اللي ينجم يلعبهم في [levelCode]: من أرباع كمّل دروسها، باش ما
  /// يتسألش على حاجة ما قراهاش. مستوى قبل المستوى اللي بدا منو بالاختبار
  /// (ووضع المطوّر): الكل. الدروس اللي ما تترجمتش ما تدخلش.
  List<ChallengeSet> openChallengeSets(String levelCode) {
    final index = _levels.indexWhere((l) => l.code == levelCode);
    if (index == -1 || !_isLevelUnlocked(index)) return const [];
    final lessons = _levels[index].lessons;
    final all = _developerMode || index < _placementIndex;
    bool open(int quarter) =>
        all ||
        lessons
            .sublist(
              challengeQuarterEnd(lessons.length, quarter - 1),
              challengeQuarterEnd(lessons.length, quarter),
            )
            .every(isCompleted);
    return [
      for (final set in ChallengeCatalog.forLevel(levelCode))
        if (open(set.quarter) && set.lessonIds.every(isTranslated)) set,
    ];
  }

  /// المجموعة الجاية: وحدة ما لعبهاش، ومن بعد أيّ وحدة موش الأخيرة.
  ChallengeSet? nextChallengeSet(String levelCode, Random random) {
    final open = openChallengeSets(levelCode);
    if (open.isEmpty) return null;
    final fresh = [
      for (final s in open)
        if (!_challengeResults.containsKey(s.id)) s,
    ];
    final others = [
      for (final s in open)
        if (s.id != _lastChallenge) s,
    ];
    final pool = fresh.isNotEmpty
        ? fresh
        : others.isNotEmpty
        ? others
        : open;
    return pool[random.nextInt(pool.length)];
  }

  /// أحسن نتيجة في المستوى، ولا null.
  ChallengeResult? bestChallenge(String levelCode) {
    ChallengeResult? best;
    for (final set in ChallengeCatalog.forLevel(levelCode)) {
      final result = _challengeResults[set.id];
      if (result == null) continue;
      if (best == null || result.isBetterThan(best)) best = result;
    }
    return best;
  }

  Iterable<String> get _challengeKeysToday =>
      _motivation.xpKeys.where((k) => k.startsWith('challenge:$today:'));

  /// XP التحدّيات اليوم، من [Xp.challengeDailyCap].
  int get challengeXpToday => _challengeKeysToday.fold(
    0,
    (sum, k) => sum + int.parse(k.split(':').last),
  );

  /// تحدّي كمل: نشاط في السلسلة، XP في حدّ التحدّيات اليومي، وأحسن نتيجة.
  Future<void> recordChallenge(
    ChallengeSet set, {
    required int correct,
    required Duration elapsed,
  }) async {
    final result = ChallengeResult(
      correct: correct,
      elapsed: elapsed,
      on: today,
    );
    _lastChallenge = set.id;
    final previous = _challengeResults[set.id];
    final better = previous == null || result.isBetterThan(previous);
    if (better) _challengeResults[set.id] = result;
    final xp = min(
      challengeXp(correct),
      max(0, Xp.challengeDailyCap - challengeXpToday),
    );
    // الـ XP في المفتاح: الدمج يعرف منو قدّاش عطى العنصر.
    // المعارك عندها مفاتيحها في نفس النهار، فالرقم يكبر ديما.
    final number = _challengeKeysToday.length + 1;
    final saves = _activity([if (xp > 0) ('challenge:$today:$number:$xp', xp)]);
    notifyListeners();
    await Future.wait([
      ...saves,
      if (better) _store.saveChallengeResults(_challengeResults),
    ]);
  }

  // ── المعارك بين الطلبة (`BattleController`) ──────────────────────────

  /// أرباع المستوى اللي ينجم يلعب معارك منها.
  List<int> battleQuarters(String levelCode) =>
      {for (final s in openChallengeSets(levelCode)) s.quarter}.toList()
        ..sort();

  /// مجموعة لمعركة جديدة: موش من [avoid] ولا لعبها وحدو، كان ينجم.
  String battleSet(
    String levelCode,
    int quarter,
    Random random, {
    Set<String> avoid = const {},
  }) {
    final sets = [
      for (final s in openChallengeSets(levelCode))
        if (s.quarter == quarter) s.id,
    ];
    final other = [
      for (final id in sets)
        if (!avoid.contains(id)) id,
    ];
    final fresh = [
      for (final id in other)
        if (!_challengeResults.containsKey(id)) id,
    ];
    final pool = fresh.isNotEmpty
        ? fresh
        : other.isNotEmpty
        ? other
        : sets;
    return pool[random.nextInt(pool.length)];
  }

  /// XP المعركة [id] من نوع [kind]، مرّة وحدة وفي حدّ التحدّيات اليومي.
  (String, int)? _battleAward(String kind, String id, int amount) {
    final item = ':$kind-$id:';
    if (_motivation.xpKeys.any((k) => k.contains(item))) return null;
    final xp = min(amount, max(0, Xp.challengeDailyCap - challengeXpToday));
    return xp == 0 ? null : ('challenge:$today$item$xp', xp);
  }

  /// كمّل معركة: نشاط في السلسلة، و[Xp.challengeTried] من 3 أجوبة صحيحة.
  Future<void> recordBattle(String id, {required int correct}) async {
    final award = challengeXp(correct) == 0
        ? null
        : _battleAward('battle', id, Xp.challengeTried);
    final saves = _activity([?award]);
    notifyListeners();
    await Future.wait(saves);
  }

  /// ربح المعركة: يكمّل لـ[Xp.challengeWon]. موش نشاط: ينجم يجي كي الخصم
  /// يلعب.
  Future<void> claimBattleWin(String id, {required int correct}) async {
    if (challengeXp(correct) == 0) return;
    final award = _battleAward('win', id, Xp.challengeWon - Xp.challengeTried);
    if (award == null) return;
    if (_motivation.award(award.$1, award.$2, today) == 0) return;
    notifyListeners();
    await _store.saveMotivation(_motivation);
  }
}

/// يوفّر [ProgressController] لكل الشاشات، ويعاود يبني اللي يستعملوه كي
/// يتبدّل التقدّم.
class ProgressScope extends InheritedNotifier<ProgressController> {
  const ProgressScope({
    super.key,
    required ProgressController controller,
    required super.child,
  }) : super(notifier: controller);

  static ProgressController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ProgressScope>();
    assert(scope != null, 'لا يوجد ProgressScope فوق هذا الـ widget');
    return scope!.notifier!;
  }
}
