import 'exercise.dart';

/// جملة أو كلمة ألمانية مع ترجمتها، وتلميح نطق اختياري بالحروف العربية.
class Phrase {
  const Phrase(this.german, this.arabic, {this.hint});

  final String german;
  final String arabic;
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

/// درس كامل: شرح ← أمثلة ← تمارين ← اختبار قصير.
class Lesson {
  const Lesson({
    required this.id,
    required this.levelCode,
    required this.titleArabic,
    required this.titleGerman,
    required this.sections,
    required this.examples,
    required this.exercises,
    required this.quiz,
  });

  /// معرّف ثابت يُستعمل في حفظ التقدّم؛ ما يتبدّلش بعد النشر.
  final String id;
  final String levelCode;
  final String titleArabic;
  final String titleGerman;
  final List<ExplanationSection> sections;
  final List<Phrase> examples;
  final List<Exercise> exercises;
  final List<Exercise> quiz;
}
