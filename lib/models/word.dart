/// أداة الاسم. وصف الجنس للتفسير بلغة الشرح: `l10n.articleGender`.
enum Article { der, die, das }

/// كلمة من مفردات درس: الكلمة، الأداة والجمع كان اسم، المعنى، وجملة مثال.
class Word {
  /// كلمة موش اسم (فعل، صفة، عبارة…).
  const Word(this.german, this.meaning, this.example, this.exampleTranslation)
    : article = null,
      plural = null,
      pluralOnly = false,
      feminineToo = false;

  /// اسم بأداتو وجمعو. [plural] بلا أداة (مثلاً `Bücher`)، ولا null كان
  /// الاسم ما يتجمعش عادةً.
  const Word.noun(
    this.article,
    this.german,
    this.plural,
    this.meaning,
    this.example,
    this.exampleTranslation, {
    this.feminineToo = false,
  }) : pluralOnly = false;

  /// اسم يُستعمل في الجمع برك (`die Ferien`، `die Nudeln`): يتعرض بـ`die`،
  /// وما يتسألش على أداتو (`die` هنا أداة الجمع، موش المؤنّث).
  const Word.pluralOnly(
    this.german,
    this.meaning,
    this.example,
    this.exampleTranslation,
  ) : article = Article.die,
      plural = null,
      pluralOnly = true,
      feminineToo = false;

  const Word._(
    this.german,
    this.article,
    this.plural,
    this.pluralOnly,
    this.feminineToo,
    this.meaning,
    this.example,
    this.exampleTranslation,
  );

  /// نفس الكلمة بمعنى وترجمة مثال بلغة أخرى (`ContentLocalizer`).
  Word withTranslation({
    required String meaning,
    required String exampleTranslation,
  }) => Word._(
    german,
    article,
    plural,
    pluralOnly,
    feminineToo,
    meaning,
    example,
    exampleTranslation,
  );

  final String german;
  final Article? article;
  final String? plural;

  /// اسم جمع برك، شوف [Word.pluralOnly].
  final bool pluralOnly;

  /// صفة مستعملة اسم (`der Erwachsene`): `die Erwachsene` صحيحة كذلك، فما
  /// يتسألش على أداتو.
  final bool feminineToo;

  /// المعنى بلغة المصدر (العربية)؛ اللغات الأخرى من ملفات المحتوى.
  final String meaning;
  final String example;

  /// ترجمة [example] بلغة المصدر.
  final String exampleTranslation;

  bool get isNoun => article != null;

  bool get hasPlural => plural != null;

  /// الكلمة كيف تتعرض وتتقرا: الاسم بأداتو.
  String get display => isNoun ? '${article!.name} $german' : german;

  /// الجمع بأداتو (`die Bücher`).
  String? get pluralDisplay => hasPlural ? 'die $plural' : null;

  /// المفتاح في حفظ المراجعة: ما يتبدّلش بعد النشر.
  String get key => display;
}
