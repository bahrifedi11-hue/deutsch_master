/// الرجوع بعد غياب: امتحان قصير من دروس الطالب، ومن بعد مراجعة ولا الرجوع
/// مستوى لتحت. الدروس المكتملة وXP ما ينقصو أبداً.
library;

import 'day.dart';
import 'exercise.dart';
import 'lesson.dart';
import 'quiz_track.dart';

/// الامتحان يولّي إجباري بعد هالعدد من الأيام من آخر نشاط.
const comebackAfterDays = 7;

/// من هنا لفوق، نتيجة ضعيفة برشا ترجّع مستوى لتحت.
const comebackLongDays = 30;

const comebackQuestionCount = 12;

/// أقلّ من هكا: يراجع.
const comebackPassPercent = 50;

/// أقلّ من هكا بعد [comebackLongDays] يوم: مستوى لتحت.
const comebackLowerPercent = 40;

/// قدّاش من درس يراجع (الأخيرين من الضعاف).
const comebackReviewLessons = 3;

/// كي ينزل لمستوى نجح فيه قبل: يراجع آخر دروسو باش يرجع يتفتح اللي بعدو.
const comebackLowerReviewLessons = 5;

/// سؤال في الامتحان، مع درسو.
class ComebackQuestion {
  const ComebackQuestion(this.lesson, this.part, this.exercise);

  final Lesson lesson;
  final LessonPart part;
  final Exercise exercise;
}

/// اللي صار بعد الامتحان.
class ComebackOutcome {
  const ComebackOutcome({
    required this.percent,
    this.review = const [],
    this.loweredFrom,
    this.loweredTo,
  });

  final int percent;

  /// الدروس اللي يراجعهم.
  final List<Lesson> review;

  /// كي رجع مستوى لتحت: من وين ولوين.
  final String? loweredFrom;
  final String? loweredTo;

  bool get lowered => loweredTo != null;
  bool get passed => percent >= comebackPassPercent;
}

/// المحفوظ: المراجعة اللي مازالت تستنّى بعد آخر امتحان.
class ComebackState {
  const ComebackState({
    required this.on,
    this.reviewLessonIds = const [],
    this.levelCap,
  });

  final Day on;

  /// فارغة: كمّلهم.
  final List<String> reviewLessonIds;

  /// المستويات اللي بعد هذا مقفولة حتى يكمّل المراجعة. null = بلا قفل.
  final String? levelCap;

  Map<String, Object?> toJson() => {
    'on': '$on',
    'review': reviewLessonIds,
    'cap': ?levelCap,
  };

  static ComebackState? tryParse(Map<String, Object?>? json) {
    try {
      return json == null
          ? null
          : ComebackState(
              on: Day.parse(json['on']! as String),
              reviewLessonIds: [...(json['review']! as List).cast<String>()],
              levelCap: json['cap'] as String?,
            );
    } on Object {
      return null;
    }
  }
}
