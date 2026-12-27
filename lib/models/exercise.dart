/// تمرين أو سؤال اختبار. نفس الأنواع تُستعمل في التمارين وفي الاختبار.
sealed class Exercise {
  const Exercise({this.explanation, this.topic});

  /// التفسير اللي يطلع بعد الجواب في التمارين (موش في الاختبار): علاش
  /// الجواب الصحيح صحيح، والقاعدة. بالعربية ويقبل [[ألماني]].
  final String? explanation;

  /// النقطة اللي يقيسها التمرين (مثلاً `sein`). كي يغلط الطالب في سؤال
  /// اختبار، تمارين الدعم اللي عندها نفس الـ topic هي اللي تتعطالو.
  final String? topic;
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
    super.explanation,
    super.topic,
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
    super.explanation,
    super.topic,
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
  const WordOrderExercise({
    required this.sentence,
    required this.translation,
    this.alsoCorrect = const [],
    super.explanation,
    super.topic,
  });

  final String sentence;
  final String translation;

  /// ترتيبات أخرى صحيحة بنفس الكلمات بالضبط (`Er hat gestern das …` كيف
  /// `Er hat das … gestern`): تتقبل، و[sentence] هي اللي تتعرض.
  final List<String> alsoCorrect;

  List<String> get words => sentence.split(' ');

  bool accepts(String order) =>
      order == sentence || alsoCorrect.contains(order);
}

/// كتابة: الطالب يكتب [answer] بالألماني.
///
/// التصحيح يسامح في الحروف الكبيرة والصغيرة، وفي كتابة ä/ö/ü/ß كـ
/// ae/oe/ue/ss (موش كل الهواتف فيها لوحة ألمانية)، وفي أداة الاسم.
class TypingExercise extends Exercise {
  const TypingExercise({
    required this.prompt,
    required this.answer,
    super.explanation,
    super.topic,
  });

  /// بالعربية، مثلاً «اكتب بالألمانية: كتاب».
  final String prompt;
  final String answer;

  bool accepts(String input) => normalize(input) == normalize(answer);

  static String normalize(String text) {
    // «sowohl … als auch» تتكتب بلا النقاط زادة.
    var s = text
        .replaceAll(RegExp(r'…|\.\.\.'), ' ')
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'\s+'), ' ');
    s = s.replaceFirst(RegExp(r'^(der|die|das) '), '');
    return s
        .replaceAll('ä', 'ae')
        .replaceAll('ö', 'oe')
        .replaceAll('ü', 'ue')
        .replaceAll('ß', 'ss')
        .replaceAll(RegExp(r'[.!?]$'), '');
  }
}

/// سماع: الطالب يسمع [audio] (بـ TTS) ويختار اللي سمعو.
class ListeningExercise extends Exercise {
  const ListeningExercise({
    required this.audio,
    required this.answer,
    required this.distractors,
    this.prompt = 'استمع، ثم اختر ما سمعته:',
    super.explanation,
    super.topic,
  });

  final String prompt;

  /// النص الألماني اللي يتقرا.
  final String audio;

  /// الخيارات بالألماني.
  final String answer;
  final List<String> distractors;

  List<String> get options => [answer, ...distractors];
}
