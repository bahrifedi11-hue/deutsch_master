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
       _examResults = store.loadExamResults() {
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
  final Map<String, int> _bestScores = {};
  final Map<String, ExamResult> _examResults;
  bool _unlockAllExams = false;

  bool isCompleted(Lesson lesson) => _completed.contains(lesson.id);

  int? bestScore(Lesson lesson) => _bestScores[lesson.id];

  bool _isLevelComplete(LevelDefinition level) =>
      level.lessons.isNotEmpty && level.lessons.every(isCompleted);

  bool _isLevelUnlocked(int levelIndex) =>
      levelIndex == 0 || _isLevelComplete(_levels[levelIndex - 1]);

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
    for (final level in _levels) {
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

  // ── الامتحانات التدريبية ──────────────────────────────────────────────

  /// للمطوّر فقط (debug): يفتح الامتحانات الكل باش نجرّبو. ما يتحفظش.
  bool get unlockAllExams => _unlockAllExams;

  set unlockAllExams(bool value) {
    if (value == _unlockAllExams) return;
    _unlockAllExams = value;
    notifyListeners();
  }

  /// امتحانات المستوى تتفتح كي يكمّل الطالب نفس المستوى في «تعلّم».
  ///
  /// كي يتزاد امتحان شامل لكل مستوى، القاعدة تتبدّل هنا برك.
  bool isExamLevelUnlocked(String levelCode) =>
      _unlockAllExams || isLevelCompleted(levelCode);

  ExamResult? examResult(String examId) => _examResults[examId];

  Future<void> recordExamResult(String examId, ExamResult result) async {
    _examResults[examId] = result;
    notifyListeners();
    await _store.saveExamResult(examId, result);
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
