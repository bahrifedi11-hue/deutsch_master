import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_genitive_attribute_chains.dart';

const c1GenitiveAttributeChains = Lesson(
  id: 'c1-12-genitive-attribute-chains',
  levelCode: 'C1',
  title: 'قراءة سلاسل Genitiv والصفات',
  titleGerman: 'Attributketten',
  sections: [
    ExplanationSection(
      title: 'نبدأ من الاسم الرئيسي',
      body:
          'نبحث أولاً عن الأداة ثم عن اسمها. ما بينهما صفة موسّعة، وما بعد '
          'الاسم Genitiv أو حرف جر أو جملة موصولة:',
      phrases: [
        Phrase(
          'der von der Regierung im Mai vorgelegte Entwurf eines neuen '
              'Gesetzes',
          'مشروع قانون جديد قدّمته الحكومة في مايو',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أسئلة القراءة',
      body:
          'ما الشيء؟ [[der Entwurf]] · ماذا حدث له؟ [[vorgelegt]] · من '
          'فعل؟ [[von der Regierung]] · متى؟ [[im Mai]] · لأيّ شيء؟ '
          '[[eines neuen Gesetzes]]',
      phrases: [
        Phrase(
          'die im letzten Jahr stark gestiegenen Preise für Rohstoffe',
          'أسعار الموادّ الخام التي ارتفعت كثيراً في السنة الماضية',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نقسم الجملة الطويلة',
      body: 'نجعل الصفة الموسّعة جملة موصولة أو جملة مستقلّة:',
      phrases: [
        Phrase(
          'Die Preise, die im letzten Jahr stark gestiegen sind, sinken '
              'wieder.',
          'الأسعار التي ارتفعت كثيراً في السنة الماضية تنخفض من جديد.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الأداة والنهاية',
      body: 'الأداة تتبع الاسم الرئيسي، لا أقرب اسم إليها. ونهاية الصفة كذلك:',
      phrases: [
        Phrase(
          'das von vielen Firmen kritisierte Abkommen',
          'الاتّفاق الذي انتقدته شركات كثيرة',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die durch die Krise verursachten Verluste sind hoch.',
      'الخسائر التي سبّبتها الأزمة كبيرة.',
    ),
    Phrase(
      'Wegen der seit Monaten unterbrochenen Lieferkette fehlen Teile.',
      'تنقص قطع بسبب سلسلة التوريد المقطوعة منذ شهور.',
    ),
    Phrase(
      'Die Auslagerung der Produktion in andere Länder spart Kosten.',
      'نقل الإنتاج إلى بلدان أخرى يوفّر التكاليف.',
    ),
    Phrase(
      'Das im März unterzeichnete Freihandelsabkommen gilt ab Juli.',
      'تسري اتّفاقية التجارة الحرّة الموقّعة في مارس ابتداءً من يوليو.',
    ),
    Phrase(
      'Die Folgen des Rückgangs des Welthandels sind überall sichtbar.',
      'نتائج تراجع التجارة العالمية ظاهرة في كل مكان.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما الاسم الرئيسي؟',
      german: 'der von allen Ländern unterschriebene Vertrag',
      answer: 'Vertrag',
      distractors: ['Ländern', 'allen'],
      optionsAreGerman: true,
      explanation:
          'الأداة [[der]] تتبع آخر الاسم في السلسلة: [[der … Vertrag]].',
    ),
    FillBlankExercise(
      sentence:
          'Der Bericht, der gestern veröffentlicht wurde, … → der gestern '
          '___ Bericht',
      translation: 'التقرير الذي نُشر أمس',
      answer: 'veröffentlichte',
      distractors: ['veröffentlichende', 'veröffentlicht'],
      explanation: 'المعنى مبني للمجهول: Partizip II + نهاية الصفة.',
    ),
    FillBlankExercise(
      sentence: '___ von der Firma entwickelte Gerät',
      translation: 'الجهاز الذي طوّرته الشركة',
      answer: 'das',
      distractors: ['die', 'der'],
      explanation: 'الأداة تتبع [[Gerät]]، لا [[Firma]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى جملة موصولة:',
      german: 'die in Asien produzierten Autos',
      answer: 'die Autos, die in Asien produziert werden',
      distractors: [
        'die Autos, die in Asien produzieren',
        'die Autos, in Asien sie produziert werden',
      ],
      optionsAreGerman: true,
      explanation: 'الموصول [[die]] مع Passiv، والفعل في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Die gestiegenen Preise schaden der Konjunktur.',
      translation: 'الأسعار المرتفعة تضرّ بالحركة الاقتصادية.',
      explanation: 'المفعول مع [[schaden]] في Dativ: [[der Konjunktur]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما الاسم الرئيسي؟',
      german: 'die von der Bank im Juni veröffentlichten Zahlen',
      answer: 'Zahlen',
      distractors: ['Bank', 'Juni'],
      optionsAreGerman: true,
      topic: 'head',
    ),
    FillBlankExercise(
      sentence: '___ durch viele Fehler verzögerte Bau',
      translation: 'البناء الذي تأخّر بسبب أخطاء كثيرة',
      answer: 'der',
      distractors: ['die', 'das'],
      topic: 'article',
    ),
    FillBlankExercise(
      sentence: 'Die Waren, die aus China kommen, … → die aus China ___ Waren',
      translation: 'البضائع القادمة من الصين',
      answer: 'kommenden',
      distractors: ['gekommen', 'kommende sind'],
      topic: 'participle',
    ),
    MultipleChoiceExercise(
      prompt: 'من فعل ذلك؟',
      german: 'der vom Minister abgelehnte Vorschlag eines Kollegen',
      answer: 'der Minister',
      distractors: ['ein Kollege', 'der Vorschlag'],
      optionsAreGerman: true,
      topic: 'read',
    ),
    WordOrderExercise(
      sentence: 'Das unterzeichnete Abkommen gilt ab Mai.',
      translation: 'يسري الاتّفاق الموقّع ابتداءً من مايو.',
      topic: 'article',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما الاسم الرئيسي؟',
      german: 'das seit Jahren von Experten geforderte Verbot',
      answer: 'Verbot',
      distractors: ['Jahren', 'Experten'],
      optionsAreGerman: true,
      topic: 'head',
      explanation: 'الأداة [[das]] تنتظر اسمها: [[Verbot]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الاسم الرئيسي؟',
      german: 'die Folgen der Rezession in den Schwellenländern',
      answer: 'Folgen',
      distractors: ['Rezession', 'Schwellenländern'],
      optionsAreGerman: true,
      topic: 'head',
      explanation: 'ما بعد الاسم الأول يشرحه: Genitiv ثم حرف جر.',
    ),
    TypingExercise(
      prompt:
          'اكتب الاسم الرئيسي: [[der nach langer Suche gefundene '
          'Schlüssel]]',
      answer: 'Schlüssel',
      topic: 'head',
      explanation: '[[der … Schlüssel]]، وما بينهما وصف.',
    ),
    FillBlankExercise(
      sentence: '___ von den Kunden bezahlte Preis',
      translation: 'السعر الذي دفعه الزبائن',
      answer: 'der',
      distractors: ['den', 'die'],
      topic: 'article',
      explanation: 'الأداة تتبع [[Preis]]: مذكّر.',
    ),
    TypingExercise(
      prompt: 'أكمل بأداة: [[___ von einer Schülerin geschriebene Buch]]',
      answer: 'das',
      topic: 'article',
      explanation: '[[das Buch]]، و[[Schülerin]] داخل الوصف فقط.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'mit dem von ihr gekauften Auto',
      distractors: [
        'mit der von ihr gekauften Auto',
        'mit dem von ihr gekaufte Auto',
      ],
      optionsAreGerman: true,
      topic: 'article',
      explanation: 'المعنى نفسه: [[mit]] + Dativ: [[dem … gekauften Auto]].',
    ),
    FillBlankExercise(
      sentence: 'Die Fabrik, die geschlossen wurde, … → die ___ Fabrik',
      translation: 'المصنع الذي أُغلق',
      answer: 'geschlossene',
      distractors: ['schließende', 'geschlossen'],
      topic: 'participle',
      explanation: 'Partizip II للمعنى المبني للمجهول + النهاية [[-e]].',
    ),
    FillBlankExercise(
      sentence: 'Die Preise steigen. → die ___ Preise',
      translation: 'الأسعار ترتفع ← الأسعار المرتفعة (الآن)',
      answer: 'steigenden',
      distractors: ['gestiegen', 'steigende sind'],
      topic: 'participle',
      explanation: 'حدث مستمرّ: Partizip I + [[-en]] في الجمع.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى جملة موصولة:',
      german: 'das von ihm verkaufte Haus',
      answer: 'das Haus, das er verkauft hat',
      distractors: [
        'das Haus, das ihn verkauft hat',
        'das Haus, das verkauft er hat',
      ],
      optionsAreGerman: true,
      topic: 'participle',
      explanation: 'ما بعد [[von]] يصير الفاعل: [[er]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بـPartizip II من [[auslagern]]: [[Die Firma hat die '
          'Produktion ins Ausland ___.]]',
      answer: 'ausgelagert',
      topic: 'participle',
      explanation:
          'فعل منفصل: [[aus-ge-lagert]]، ومنه الصفة: [[die ausgelagerte '
          'Produktion]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى حدث ذلك؟',
      german: 'das 1990 von zwei Ländern unterzeichnete Abkommen',
      answer: '1990',
      distractors: ['seit 1990 bis heute', 'vor 1990'],
      optionsAreGerman: true,
      topic: 'read',
      explanation: 'الزمن داخل الصفة الموسّعة يخصّ التوقيع.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا انخفض؟',
      german: 'der Rückgang der Ausfuhr von Autos',
      answer: 'die Ausfuhr',
      distractors: ['die Autos selbst', 'der Rückgang'],
      optionsAreGerman: true,
      topic: 'read',
      explanation:
          '[[Rückgang]] اسم من «ينخفض»، وفاعله في Genitiv: [[der Ausfuhr]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من نظّم المؤتمر؟',
      german: 'die von Studierenden organisierte Konferenz über den Welthandel',
      answer: 'Studierende',
      distractors: ['der Welthandel', 'die Konferenz'],
      optionsAreGerman: true,
      topic: 'read',
      explanation: 'الفاعل مع [[von]] داخل الصفة.',
    ),
    WordOrderExercise(
      sentence: 'Die im Mai begonnene Reform kostet viel.',
      translation: 'الإصلاح الذي بدأ في مايو مكلف.',
      topic: 'article',
      explanation: 'الأداة أولاً، ثم الوصف، ثم الاسم، ثم الفعل.',
    ),
    WordOrderExercise(
      sentence: 'Der erhöhte Preis überraschte die Kunden.',
      translation: 'فاجأ السعر المرتفع الزبائن.',
      topic: 'article',
      explanation: '[[der … Preis]] هو الفاعل في Nominativ.',
    ),
  ],
  words: c1GenitiveAttributeChainsWords,
);
