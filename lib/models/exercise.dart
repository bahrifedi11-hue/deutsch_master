/// تمرين أو سؤال اختبار. نفس الأنواع تُستعمل في التمارين وفي الاختبار.
sealed class Exercise {
  const Exercise();
}

/// اختيار من متعدد.
///
/// [prompt] بالعربية (يقبل [[ألماني]])، و[german] جملة ألمانية اختيارية
/// تُعرض كبيرة تحت السؤال. الخيارات تتخلّط عند العرض.
class MultipleChoiceExercise extends Exercise {
  const MultipleChoiceExercise({
    required this.prompt,
    this.german,
    required this.answer,
    required this.distractors,
    this.optionsAreGerman = false,
  });

  final String prompt;
  final String? german;
  final String answer;
  final List<String> distractors;
  final bool optionsAreGerman;

  List<String> get options => [answer, ...distractors];
}

/// إكمال الفراغ: جملة ألمانية فيها [blank] يتعوّض بكلمة من الخيارات.
class FillBlankExercise extends Exercise {
  const FillBlankExercise({
    required this.sentence,
    required this.translation,
    required this.answer,
    required this.distractors,
  }) : assert(sentence != '');

  static const blank = '___';

  final String sentence;
  final String translation;
  final String answer;
  final List<String> distractors;

  List<String> get options => [answer, ...distractors];

  String get beforeBlank => sentence.split(blank).first;
  String get afterBlank => sentence.split(blank).last;
}

/// ترتيب كلمات الجملة. الكلمات مفصولة بفراغات، والترقيم لاصق بالكلمة.
class WordOrderExercise extends Exercise {
  const WordOrderExercise({required this.sentence, required this.translation});

  final String sentence;
  final String translation;

  List<String> get words => sentence.split(' ');
}
