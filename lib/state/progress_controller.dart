import 'package:material_ui/material_ui.dart';

import '../data/course.dart';
import '../data/progress_store.dart';
import '../models/exam.dart';
import '../models/lesson.dart';
import '../models/lesson_status.dart';
import '../models/level.dart';

/// الدرس اللي لازم الطالب يكمّل منو، مع موقعو في المستوى.
class NextLesson {
  const NextLesson({
    required this.lesson,
    required this.number,
    required this.totalInLevel,
    required this.completedInLevel,
  });

  final Lesson lesson;

  /// رقم الدرس في المستوى، يبدا من 1.
  final int number;
  final int totalInLevel;
  final int completedInLevel;

  double get levelProgress =>
      totalInLevel == 0 ? 0 : completedInLevel / totalInLevel;
}

/// نتيجة اختبار درس.
class QuizResult {
  const QuizResult({required this.correct, required this.total});

  final int correct;
  final int total;

  int get percent => total == 0 ? 0 : (correct * 100 / total).round();

  bool get passed => correct * 100 >= ProgressController.passPercent * total;
}

/// يمسك تقدّم الطالب ويحسب منو حالة الدروس والمستويات.
class ProgressController extends ChangeNotifier {
  ProgressController({
    required ProgressStore store,
    List<LevelDefinition> levels = Course.levels,
  }) : _store = store,
       _levels = levels,
       _completed = store.loadCompleted(),
       _passedLevels = store.loadPassedLevels(),
       _examResults = store.loadExamResults(),
       _bestExamResults = store.loadBestExamResults() {
    for (final level in levels) {
      for (final lesson in level.lessons) {
        final score = store.loadBestScore(lesson.id);
        if (score != null) _bestScores[lesson.id] = score;
      }
    }
  }

  static Future<ProgressController> load() async =>
      ProgressController(store: await ProgressStore.open());

  /// أقل نسبة باش الدرس يتحسب مكتمل.
  static const passPercent = 80;

  final ProgressStore _store;
  final List<LevelDefinition> _levels;
  final Set<String> _completed;
  final Set<String> _passedLevels;
  final Map<String, int> _bestScores = {};
  final Map<String, ExamResult> _examResults;
  final Map<String, ExamResult> _bestExamResults;
  bool _unlockAllExams = false;

  bool isCompleted(Lesson lesson) => _completed.contains(lesson.id);

  int? bestScore(Lesson lesson) => _bestScores[lesson.id];

  bool _isLevelComplete(LevelDefinition level) =>
      level.lessons.isNotEmpty && level.lessons.every(isCompleted);

  /// المستوى «تعدّى»: نجح في امتحانو الشامل، ولا (كان ما عندوش امتحان)
  /// كمّل دروسو.
  bool _isLevelPassed(LevelDefinition level) => level.levelExam == null
      ? _isLevelComplete(level)
      : _passedLevels.contains(level.code);

  bool _isLevelUnlocked(int levelIndex) =>
      levelIndex == 0 || _isLevelPassed(_levels[levelIndex - 1]);

  /// المستويات بالترتيب، بلا تقدّم.
  List<LevelDefinition> get levelDefinitions => _levels;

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

  LessonStatus statusOf(Lesson lesson) {
    if (isCompleted(lesson)) return LessonStatus.completed;
    for (var l = 0; l < _levels.length; l++) {
      final lessons = _levels[l].lessons;
      final i = lessons.indexWhere((x) => x.id == lesson.id);
      if (i == -1) continue;
      final unlocked = i == 0
          ? _isLevelUnlocked(l)
          : isCompleted(lessons[i - 1]);
      return unlocked ? LessonStatus.unlocked : LessonStatus.locked;
    }
    return LessonStatus.locked;
  }

  /// المستويات مع التقدّم الحقيقي، لخريطة المستويات.
  List<Level> get levels => [
    for (var i = 0; i < _levels.length; i++)
      Level(
        code: _levels[i].code,
        title: _levels[i].title,
        description: _levels[i].description,
        progress: _levels[i].lessons.isEmpty
            ? 0
            : _levels[i].lessons.where(isCompleted).length /
                  _levels[i].lessons.length,
        isUnlocked: _isLevelUnlocked(i),
      ),
  ];

  /// المستوى اللي الطالب يخدم فيه توّا: أول مستوى فيه دروس ما كملوش،
  /// وإلا آخر مستوى فيه دروس.
  LevelDefinition get currentLevel {
    final withLessons = _levels.where((l) => l.lessons.isNotEmpty);
    return withLessons.firstWhere(
      (l) => !_isLevelComplete(l),
      orElse: () => withLessons.last,
    );
  }

  /// أول درس ما كملش (يعني الدرس اللي وقف فيه الطالب)، ولا null كان كمّل
  /// الدروس المتوفّرة الكل.
  NextLesson? get nextLesson {
    for (var l = 0; l < _levels.length; l++) {
      // دروس مستوى مقفل ما تتقترحش: الامتحان الشامل يجي قبلها.
      if (!_isLevelUnlocked(l)) return null;
      final level = _levels[l];
      for (var i = 0; i < level.lessons.length; i++) {
        final lesson = level.lessons[i];
        if (!isCompleted(lesson)) {
          return NextLesson(
            lesson: lesson,
            number: i + 1,
            totalInLevel: level.lessons.length,
            completedInLevel: level.lessons.where(isCompleted).length,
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

  /// المستوى [code] مكتمل في «تعلّم» (كل دروسو كملت).
  bool isLevelCompleted(String code) {
    for (final level in _levels) {
      if (level.code == code) return _isLevelComplete(level);
    }
    return false;
  }

  // ── الامتحان الشامل ───────────────────────────────────────────────────

  /// الامتحان الشامل يتفتح كي يكمّل الطالب كل دروس المستوى.
  bool isLevelExamUnlocked(LevelDefinition level) =>
      level.levelExam != null && _isLevelComplete(level);

  /// نجح في الامتحان الشامل لـ [code] مرة على الأقل (ما يتنحّاش بمحاولة
  /// أضعف من بعد).
  bool isLevelExamPassed(String code) => _passedLevels.contains(code);

  /// الامتحان الشامل اللي يستنّى الطالب: دروسو كملت وما نجحش فيه بعد.
  LevelExam? get pendingLevelExam {
    for (final level in _levels) {
      final exam = level.levelExam;
      if (exam != null &&
          isLevelExamUnlocked(level) &&
          !isLevelExamPassed(level.code)) {
        return exam;
      }
    }
    return null;
  }

  /// للمطوّر فقط (debug): يكمّل كل دروس المستوى [code] مرة وحدة، باش نجرّبو
  /// الامتحان الشامل بسرعة. يتحفظ كيف التقدّم العادي.
  Future<void> completeAllLessons(String code) async {
    final level = _levels.where((l) => l.code == code).firstOrNull;
    if (level == null) return;
    final added = level.lessons.where((l) => _completed.add(l.id)).length;
    if (added == 0) return;
    notifyListeners();
    await _store.saveCompleted(_completed);
  }

  // ── الامتحانات التدريبية ──────────────────────────────────────────────

  /// للمطوّر فقط (debug): يفتح الامتحانات الكل باش نجرّبو. ما يتحفظش.
  bool get unlockAllExams => _unlockAllExams;

  set unlockAllExams(bool value) {
    if (value == _unlockAllExams) return;
    _unlockAllExams = value;
    notifyListeners();
  }

  /// الامتحانات التدريبية لمستوى تتفتح مع المستوى نفسو، يعني بعد النجاح في
  /// الامتحان الشامل للمستوى اللي قبلو.
  bool isExamLevelUnlocked(String levelCode) =>
      _unlockAllExams || isLevelUnlocked(levelCode);

  /// آخر محاولة.
  ExamResult? examResult(String examId) => _examResults[examId];

  /// أحسن محاولة: الناجحة قبل الراسبة، ومن بعد النسبة الأعلى. قبل ما
  /// تتزاد هاذي، كانت آخر محاولة برك تتحفظ، فنرجعولها كي ما فماش أحسن.
  ExamResult? bestExamResult(String examId) =>
      _bestExamResults[examId] ?? _examResults[examId];

  /// يحفظ آخر نتيجة وأحسن نتيجة. النجاح في امتحان شامل يفتح المستوى اللي
  /// بعدو.
  Future<void> recordExamResult(Exam exam, ExamResult result) async {
    final previousBest = bestExamResult(exam.id);
    final best = previousBest == null || result.isBetterThan(previousBest)
        ? result
        : previousBest;
    // يتحفظ كي يتبدّل، ولا كي كان جاي من آخر محاولة (بيانات قديمة).
    final saveBest = !identical(_bestExamResults[exam.id], best);
    _examResults[exam.id] = result;
    _bestExamResults[exam.id] = best;
    final newlyPassed =
        exam is LevelExam && result.passed && _passedLevels.add(exam.levelCode);
    notifyListeners();
    await Future.wait([
      _store.saveExamResult(exam.id, result),
      if (saveBest) _store.saveBestExamResult(exam.id, best),
      if (newlyPassed) _store.savePassedLevels(_passedLevels),
    ]);
  }

  String? savedWriting(String examId, String taskId) =>
      _store.loadWriting(examId, taskId);

  Future<void> saveWriting(String examId, String taskId, String text) =>
      _store.saveWriting(examId, taskId, text);

  /// يسجّل نتيجة الاختبار ويحفظها. الدرس يتحسب مكتمل كان النتيجة ≥ 80%.
  Future<void> recordQuizResult(Lesson lesson, QuizResult result) async {
    final previousBest = _bestScores[lesson.id];
    final newBest = previousBest == null || result.percent > previousBest;
    final newlyCompleted = result.passed && _completed.add(lesson.id);
    if (!newBest && !newlyCompleted) return;

    if (newBest) _bestScores[lesson.id] = result.percent;
    notifyListeners();
    await Future.wait([
      if (newBest) _store.saveBestScore(lesson.id, result.percent),
      if (newlyCompleted) _store.saveCompleted(_completed),
    ]);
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
