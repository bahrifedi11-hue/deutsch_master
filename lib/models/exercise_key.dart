/// مفتاح ثابت لكل تمرين: يتعمل من بلاصة التمرين في الكورس (الدرس والقائمة
/// والرقم، ولا الكلمة ونوع التمرين، ولا الامتحان والسؤال)، موش من نصّو
/// العربي. هكا يقعد نفسو كي يتبدّل الشرح ولا لغة الشرح، ودفتر الأخطاء وXP
/// التمارين ما يتأثّروش.
///
/// المفاتيح:
/// - تمارين الدرس: `<lessonId>/exercises/<i>`، `/quiz/<i>`، `/support/<i>`.
///   تمرين جديد يتزاد في **آخر** القائمة، باش أرقام اللي قبلو ما تتبدّلش.
/// - تمارين المفردات المولّدة: `<lessonId>/word/<Word.key>/<نوع>`.
/// - أسئلة القواعد في الامتحانات الشاملة: `<examId>/<questionId>`.
library;

import 'exercise.dart';
import 'lesson.dart';

final _keys = Expando<String>('exerciseKey');

/// يربط [key] بالتمرين [e]. تمرين عندو مفتاح يقعد بيه (نفس التمرين `const`
/// في بلاصتين ياخو مفتاح البلاصة الأولى).
void assignExerciseKey(Exercise e, String key) => _keys[e] ??= key;

/// المفتاح الثابت متاع [e]. تمرين موش من الكورس (ما تسجّلش) ياخو مفتاح من
/// محتواه ([legacyExerciseKey]).
String exerciseKey(Exercise e) => _keys[e] ?? legacyExerciseKey(e);

/// يسجّل مفاتيح تمارين الدرس واختبارو ودعمو.
void registerLessonExerciseKeys(Lesson lesson) {
  void list(String name, List<Exercise> items) {
    for (var i = 0; i < items.length; i++) {
      assignExerciseKey(items[i], '${lesson.id}/$name/$i');
    }
  }

  list('exercises', lesson.exercises);
  list('quiz', lesson.quiz);
  list('support', lesson.support);
}

/// المفتاح القديم، من محتوى التمرين (فيه النص العربي). يتستعمل كان لتحويل
/// البيانات المحفوظة قبل المفاتيح الثابتة، وللتمارين اللي موش من الكورس.
String legacyExerciseKey(Exercise e) => switch (e) {
  MultipleChoiceExercise() => 'mc|${e.prompt}|${e.german ?? ''}|${e.answer}',
  FillBlankExercise() => 'fill|${e.sentence}|${e.answer}',
  WordOrderExercise() => 'order|${e.sentence}',
  TypingExercise() => 'type|${e.prompt}|${e.answer}',
  ListeningExercise() => 'listen|${e.audio}|${e.answer}',
};

final _legacyPattern = RegExp(r'^(mc|fill|order|type|listen)\|');

/// المفتاح [key] مفتاح قديم من المحتوى ([legacyExerciseKey]).
bool isLegacyExerciseKey(String key) => _legacyPattern.hasMatch(key);

/// بادئة المفاتيح القديمة اللي ما لقيناش تمرينها في الكورس (المحتوى تبدّل):
/// تقعد بنصّها، باش ما تتعاودش محاولة التحويل في كل تشغيل.
const unmatchedLegacyKeyPrefix = 'legacy:';
