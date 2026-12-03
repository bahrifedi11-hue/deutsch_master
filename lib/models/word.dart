/// أداة الاسم.
enum Article {
  der('اسم مذكّر'),
  die('اسم مؤنّث'),
  das('اسم محايد');

  const Article(this.gender);

  /// وصف الجنس بالعربية، للتفسير.
  final String gender;
}

/// كلمة من مفردات درس: الكلمة، الأداة والجمع كان اسم، المعنى، وجملة مثال.
class Word {
  /// كلمة موش اسم (فعل، صفة، عبارة…).
  const Word(this.german, this.arabic, this.example, this.exampleArabic)
    : article = null,
      plural = null;

  /// اسم بأداتو وجمعو. [plural] بلا أداة (مثلاً `Bücher`)، ولا null كان
  /// الاسم ما يتجمعش عادةً.
  const Word.noun(
    this.article,
    this.german,
    this.plural,
    this.arabic,
    this.example,
    this.exampleArabic,
  );

  final String german;
  final Article? article;
  final String? plural;
  final String arabic;
  final String example;
  final String exampleArabic;

  bool get isNoun => article != null;

  bool get hasPlural => plural != null;

  /// الكلمة كيف تتعرض وتتقرا: الاسم بأداتو.
  String get display => isNoun ? '${article!.name} $german' : german;

  /// الجمع بأداتو (`die Bücher`).
  String? get pluralDisplay => hasPlural ? 'die $plural' : null;

  /// المفتاح في حفظ المراجعة: ما يتبدّلش بعد النشر.
  String get key => display;
}
