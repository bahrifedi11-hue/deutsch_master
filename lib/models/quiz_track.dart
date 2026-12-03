/// جزء الدرس اللي عندو اختبار: القواعد ولا المفردات.
enum LessonPart {
  grammar(80, 'القواعد'),
  vocabulary(70, 'المفردات');

  const LessonPart(this.passPercent, this.arabicName);

  /// أقل نسبة للنجاح في اختبار الجزء.
  final int passPercent;
  final String arabicName;
}

/// عدد المحاولات في كل دورة (اختبار درس ولا امتحان شامل).
const maxAttempts = 3;

/// نتيجة اختبار درس.
class QuizResult {
  const QuizResult({
    required this.correct,
    required this.total,
    this.passPercent = 80,
  });

  final int correct;
  final int total;
  final int passPercent;

  /// بالتقريب للأسفل، باش النسبة المعروضة ما تفوتش النتيجة الحقيقية.
  int get percent => total == 0 ? 0 : correct * 100 ~/ total;

  bool get passed => total > 0 && correct * 100 >= passPercent * total;
}

/// حالة اختبار جزء من درس، بقاعدة الـ [maxAttempts] محاولات:
///
/// - الاختبار يتفتح بعد ما يكمّل الطالب الشرح والتمارين ([studied]).
/// - كل رسوب ينقص محاولة، ولازم تمارين الدعم ([supportPending]) قبل
///   المحاولة الجاية.
/// - كي يطيح [maxAttempts] مرات، يرجع يعاود الشرح والتمارين ([studied]
///   يولّي false)، ومن بعد ترجعلو [maxAttempts] محاولات جداد.
class QuizTrack {
  const QuizTrack({
    this.studied = false,
    this.passed = false,
    this.failures = 0,
    this.supportPending = false,
    this.weakTopics = const [],
    this.attempts = 0,
    this.bestPercent,
  });

  /// جزء نجح فيه الطالب قبل القاعدة هاذي (درس مكتمل).
  const QuizTrack.completed({this.bestPercent})
    : studied = true,
      passed = true,
      failures = 0,
      supportPending = false,
      weakTopics = const [],
      attempts = 0;

  final bool studied;
  final bool passed;

  /// المحاولات الراسبة في الدورة الحالية.
  final int failures;

  /// لازم يكمّل تمارين الدعم قبل المحاولة الجاية.
  final bool supportPending;

  /// النقاط اللي غلط فيها في آخر محاولة راسبة.
  final List<String> weakTopics;

  /// عدد المحاولات الكل (باش كل محاولة تجيب أسئلة مختلفة في المفردات).
  final int attempts;
  final int? bestPercent;

  int get attemptsLeft => passed ? maxAttempts : maxAttempts - failures;

  /// طاح [maxAttempts] مرات: لازم يعاود الشرح والتمارين.
  bool get mustRestudy => !passed && !studied && failures >= maxAttempts;

  bool get canTakeQuiz =>
      passed || (studied && !supportPending && failures < maxAttempts);

  QuizTrack _copy({
    bool? studied,
    bool? passed,
    int? failures,
    bool? supportPending,
    List<String>? weakTopics,
    int? attempts,
    int? bestPercent,
  }) => QuizTrack(
    studied: studied ?? this.studied,
    passed: passed ?? this.passed,
    failures: failures ?? this.failures,
    supportPending: supportPending ?? this.supportPending,
    weakTopics: weakTopics ?? this.weakTopics,
    attempts: attempts ?? this.attempts,
    bestPercent: bestPercent ?? this.bestPercent,
  );

  /// كمّل الشرح والتمارين: كان طاح 3 مرات، ترجعلو 3 محاولات جداد.
  QuizTrack afterStudy() => _copy(
    studied: true,
    failures: passed ? failures : 0,
    supportPending: false,
    weakTopics: const [],
  );

  /// كمّل تمارين الدعم: المحاولة الجاية تتفتح.
  QuizTrack afterSupport() => _copy(supportPending: false);

  /// محاولة جديدة. [wrongTopics] النقاط اللي غلط فيها.
  QuizTrack afterAttempt(QuizResult result, List<String> wrongTopics) {
    final best = bestPercent == null || result.percent > bestPercent!
        ? result.percent
        : bestPercent;
    if (passed || result.passed) {
      return _copy(
        passed: true,
        supportPending: false,
        weakTopics: const [],
        attempts: attempts + 1,
        bestPercent: best,
      );
    }
    final f = failures + 1;
    return _copy(
      failures: f,
      studied: f < maxAttempts,
      supportPending: f < maxAttempts,
      weakTopics: wrongTopics,
      attempts: attempts + 1,
      bestPercent: best,
    );
  }

  Map<String, Object?> toJson() => {
    'studied': studied,
    'passed': passed,
    'failures': failures,
    'supportPending': supportPending,
    'weakTopics': weakTopics,
    'attempts': attempts,
    'bestPercent': bestPercent,
  };

  static QuizTrack fromJson(Map<String, Object?> json) => QuizTrack(
    studied: json['studied'] == true,
    passed: json['passed'] == true,
    failures: (json['failures'] as int?) ?? 0,
    supportPending: json['supportPending'] == true,
    weakTopics: [
      for (final t in (json['weakTopics'] as List?) ?? const []) '$t',
    ],
    attempts: (json['attempts'] as int?) ?? 0,
    bestPercent: json['bestPercent'] as int?,
  );
}
