import 'exercise.dart';
import 'word.dart';

/// جملة أو كلمة ألمانية مع ترجمتها، وتلميح نطق اختياري بالحروف العربية.
class Phrase {
  const Phrase(this.german, this.translation, {this.hint});

  final String german;

  /// الترجمة بلغة المصدر (العربية).
  final String translation;
  final String? hint;
}

/// فقرة من شرح الدرس.
///
/// النص العربي يقبل كلمات ألمانية بين [[ و ]]، وتُعرض LTR وبلون مميّز.
class ExplanationSection {
  const ExplanationSection({
    required this.title,
    required this.body,
    this.phrases = const [],
  });

  final String title;
  final String body;

  /// جدول صغير (مثلاً تصريف فعل) يُعرض تحت النص.
  final List<Phrase> phrases;
}

/// درس كامل:
///
/// 1. القواعد: شرح ← أمثلة ← [exercises] (بالتفسير) ← [quiz] (بلا تفسير).
///    بين محاولة وأخرى، تمارين من [support] على النقاط اللي غلط فيها.
/// 2. المفردات: [words] ← تمارين ← اختبار (تتولّد من الكلمات).
class Lesson {
  const Lesson({
    required this.id,
    required this.levelCode,
    required this.title,
    required this.titleGerman,
    required this.sections,
    required this.examples,
    required this.exercises,
    required this.quiz,
    this.support = const [],
    this.words = const [],
  });

  /// نفس الدرس بعنوان آخر (درس ترجمتو ما كملتش: العنوان برك مترجم).
  Lesson withTitle(String title) => Lesson(
    id: id,
    levelCode: levelCode,
    title: title,
    titleGerman: titleGerman,
    sections: sections,
    examples: examples,
    exercises: exercises,
    quiz: quiz,
    support: support,
    words: words,
  );

  /// معرّف ثابت يُستعمل في حفظ التقدّم؛ ما يتبدّلش بعد النشر.
  final String id;
  final String levelCode;

  /// العنوان بلغة المصدر (العربية)، و[titleGerman] بالألماني.
  final String title;
  final String titleGerman;
  final List<ExplanationSection> sections;
  final List<Phrase> examples;

  /// تمارين التعلّم، وكل واحد فيه [Exercise.explanation].
  final List<Exercise> exercises;

  /// اختبار القواعد. كل سؤال فيه [Exercise.topic].
  final List<Exercise> quiz;

  /// تمارين الدعم، بالتفسير وبـ [Exercise.topic] من topics متاع [quiz].
  final List<Exercise> support;

  final List<Word> words;
}
