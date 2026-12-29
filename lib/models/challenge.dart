/// «تحدّي ضدّ الوقت»: 10 أسئلة من تمارين الدروس، 15 ثانية لكل سؤال. حسابات
/// بلا واجهة؛ نفس القواعد تتستعمل من بعد في المعارك بين الطلبة
/// (`docs/conversation_section_plan.md`، الفقرة 3).
library;

import 'day.dart';
import 'exercise.dart';
import 'motivation.dart' show Xp;

/// المستويات اللي عندها تحدّيات.
const challengeLevels = ['A1', 'A2', 'B1', 'B2', 'C1'];

const challengeQuestionCount = 10;
const challengeOptionCount = 4;
const challengeSetsPerQuarter = 5;
const challengeQuarters = 4;

/// الوقت لكل سؤال.
const challengeQuestionTime = Duration(seconds: 15);

/// أقلّ أجوبة صحيحة لنقاط السرعة: الضغط العشوائي السريع ما ينفعش.
const challengeSpeedMinCorrect = 6;

/// أعلى مجموع ممكن: 10 × 10 + 20.
const challengeMaxPoints = 120;

/// نقاط التحدّي: 10 لكل جواب صحيح، ومع 6 أجوبة صحيحة على الأقل: +20 في 60
/// ثانية ولا أقلّ، +10 حتى 100 ثانية. [elapsed] وقت الأجوبة برك.
int challengePoints({required int correct, required Duration elapsed}) =>
    correct * 10 + challengeSpeedBonus(correct: correct, elapsed: elapsed);

int challengeSpeedBonus({required int correct, required Duration elapsed}) {
  if (correct < challengeSpeedMinCorrect) return 0;
  if (elapsed <= const Duration(seconds: 60)) return 20;
  if (elapsed <= const Duration(seconds: 100)) return 10;
  return 0;
}

/// XP التحدّي: 10 مع 6 أجوبة صحيحة على الأقل، 5 مع 3 على الأقل. أقلّ من هكا
/// ينجم يجي بالضغط العشوائي: 0.
int challengeXp(int correct) => correct >= challengeSpeedMinCorrect
    ? Xp.challengeWon
    : correct >= 3
    ? Xp.challengeTried
    : 0;

/// عدد الدروس الأولى اللي يلزم تكمل باش يتفتح الربع [quarter] (من 1).
int challengeQuarterEnd(int lessonCount, int quarter) =>
    (lessonCount * quarter / challengeQuarters).ceil();

/// مجموعة 10 أسئلة من دروس ربع واحد.
class ChallengeSet {
  const ChallengeSet({
    required this.id,
    required this.levelCode,
    required this.quarter,
    required this.items,
  });

  /// `a1-battle-01`: ما يتبدّلش (الحفظ، والمعارك من بعد).
  final String id;
  final String levelCode;

  /// من 1 حتى [challengeQuarters].
  final int quarter;

  /// مفتاح التمرين (`exerciseKey`) ← الخيارات الغالطة المكتوبة للتحدّي:
  /// - تمرين قواعد: خيار رابع واحد (التمرين فيه 3).
  /// - تمرين كلمة: الثلاثة الكل (مفاتيح كلمات من نفس الدرس ونفس النوع، ولا
  ///   جموع غالطة).
  final Map<String, List<String>> items;

  /// الدروس اللي منها الأسئلة.
  Set<String> get lessonIds => {
    for (final key in items.keys) key.substring(0, key.indexOf('/')),
  };
}

/// سؤال جاهز للعرض بلغة الشرح.
class ChallengeQuestion {
  const ChallengeQuestion({
    required this.key,
    required this.exercise,
    required this.options,
    required this.answerIndex,
  });

  final String key;

  /// [MultipleChoiceExercise] ولا [FillBlankExercise] بـ4 خيارات وبالتفسير.
  final Exercise exercise;

  /// الخيارات بترتيب ثابت ومخلوط (نفسو في كل هاتف وكل لغة): في المعارك،
  /// الجواب يتبعث برقمو هنا. الشاشة تخلّطهم من جديد في العرض.
  final List<String> options;
  final int answerIndex;

  String get answer => options[answerIndex];

  bool get optionsAreGerman => switch (exercise) {
    MultipleChoiceExercise(:final optionsAreGerman) => optionsAreGerman,
    _ => true,
  };
}

/// نتيجة تحدّي كامل.
class ChallengeResult {
  const ChallengeResult({
    required this.correct,
    required this.elapsed,
    required this.on,
  });

  factory ChallengeResult.fromJson(Map<String, Object?> json) =>
      ChallengeResult(
        correct: (json['correct']! as num).toInt(),
        elapsed: Duration(milliseconds: (json['ms']! as num).toInt()),
        on: Day.parse(json['on']! as String),
      );

  final int correct;
  final Duration elapsed;
  final Day on;

  int get points => challengePoints(correct: correct, elapsed: elapsed);

  /// النقاط، ومن بعد الأسرع.
  bool isBetterThan(ChallengeResult other) =>
      points != other.points ? points > other.points : elapsed < other.elapsed;

  Map<String, Object?> toJson() => {
    'correct': correct,
    'ms': elapsed.inMilliseconds,
    'on': '$on',
  };
}
