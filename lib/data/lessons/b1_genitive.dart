import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_genitive.dart';

const b1Genitive = Lesson(
  id: 'b1-06-genitive',
  levelCode: 'B1',
  title: 'تاريخ العائلة: حالة Genitiv',
  titleGerman: 'Genitiv: Artikel und Nomen',
  sections: [
    ExplanationSection(
      title: 'لماذا Genitiv؟',
      body:
          'نستعمل Genitiv للملكية والانتماء. يأتي بعد الاسم الأوّل، ويجيب '
          'عن السؤال [[wessen?]] (لِمَن؟):',
      phrases: [
        Phrase('Wessen Haus ist das?', 'بيت من هذا؟'),
        Phrase('Das ist das Haus meines Großvaters.', 'هذا بيت جدّي.'),
      ],
    ),
    ExplanationSection(
      title: 'الأدوات والنهايات',
      body:
          'مع المذكّر والمحايد تصير الأداة [[des]]، ويأخذ الاسم [[-s]] أو '
          '[[-es]]. ومع المؤنّث والجمع تصير الأداة [[der]]، ولا يتغيّر '
          'الاسم:',
      phrases: [
        Phrase('der Vater → das Auto des Vaters', 'سيّارة الأب'),
        Phrase('das Kind → der Name des Kindes', 'اسم الطفل'),
        Phrase('die Tante → die Wohnung der Tante', 'شقّة العمّة'),
        Phrase('die Kinder → die Schule der Kinder', 'مدرسة الأطفال'),
      ],
    ),
    ExplanationSection(
      title: 'النهاية -s أم -es؟',
      body:
          'الكلمات القصيرة (مقطع واحد) تأخذ غالباً [[-es]]: [[des '
          'Mannes]]، [[des Kindes]]. وبعد [[-s]] و[[-ß]] و[[-z]] نستعمل '
          'دائماً [[-es]]: [[des Hauses]]. والكلمات الأطول تأخذ [[-s]]: '
          '[[des Lehrers]]، [[des Großvaters]].',
    ),
    ExplanationSection(
      title: 'ein و mein والأسماء العلم',
      body:
          '[[ein]] و[[mein]] و[[kein]] تأخذ نفس النهايات: [[eines '
          'Mannes]]، [[meiner Mutter]]، [[unserer Eltern]].\n'
          'اسم الشخص يأتي أوّلاً مع [[-s]] وبلا فاصلة علوية: [[Annas '
          'Bruder]] (أخو آنا).',
    ),
  ],
  examples: [
    Phrase('Das ist das Auto meines Onkels.', 'هذه سيّارة عمّي.'),
    Phrase(
      'Die Geschichte unserer Familie beginnt in einem kleinen Dorf.',
      'يبدأ تاريخ عائلتنا في قرية صغيرة.',
    ),
    Phrase(
      'Der Name des Kindes steht auf der Liste.',
      'اسم الطفل مكتوب في القائمة.',
    ),
    Phrase(
      'Am Ende des Briefes fehlt die Unterschrift.',
      'ينقص التوقيع في آخر الرسالة.',
    ),
    Phrase(
      'Annas Bruder und Peters Schwester sind verheiratet.',
      'أخو آنا وأخت بيتر متزوّجان.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das ist die Uhr ___ Großvaters.',
      translation: 'هذه ساعة الجدّ.',
      answer: 'des',
      distractors: ['der', 'dem'],
      explanation:
          '[[der Großvater]] مذكّر، وأداته في Genitiv هي [[des]]، ويأخذ '
          'الاسم [[-s]].',
    ),
    FillBlankExercise(
      sentence: 'Die Wohnung ___ Tante liegt im Zentrum.',
      translation: 'شقّة عمّتي في وسط المدينة.',
      answer: 'meiner',
      distractors: ['meine', 'meines'],
      explanation: '[[die Tante]] مؤنّث، فنقول في Genitiv: [[meiner Tante]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das Zimmer des Kindes ist klein.',
      distractors: [
        'Das Zimmer des Kind ist klein.',
        'Das Zimmer der Kindes ist klein.',
      ],
      optionsAreGerman: true,
      explanation:
          '[[das Kind]] محايد: الأداة [[des]] والاسم مع [[-es]]: [[des '
          'Kindes]].',
    ),
    WordOrderExercise(
      sentence: 'Am Ende des Jahres besuchen wir unsere Familie.',
      translation: 'نزور عائلتنا في آخر السنة.',
      explanation:
          '[[des Jahres]] يأتي مباشرة بعد [[am Ende]]، والفعل في المكان '
          'الثاني.',
    ),
    TypingExercise(
      prompt:
          'اكتب السؤال عن المالك: [[___ Tasche ist das? – Das ist Lauras '
          'Tasche.]]',
      answer: 'Wessen',
      explanation: 'نسأل عن المالك بـ[[wessen]]، ولا تتغيّر هذه الكلمة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der Chef ___ Hotels kommt aus Graz.',
      translation: 'مدير الفندق من غراتس.',
      answer: 'des',
      distractors: ['der', 'dem'],
      topic: 'des-nomen',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Das ist das Auto meines ___.]]',
      answer: 'Bruders',
      distractors: ['Bruder', 'Brüder'],
      optionsAreGerman: true,
      topic: 'des-nomen',
    ),
    FillBlankExercise(
      sentence: 'Die Namen ___ Kinder stehen hier.',
      translation: 'أسماء الأطفال مكتوبة هنا.',
      answer: 'der',
      distractors: ['des', 'den'],
      topic: 'der-form',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[___ Mutter ist Ärztin.]] (أمّ بيتر)',
      answer: 'Peters',
      distractors: ['Peter', 'Petern'],
      optionsAreGerman: true,
      topic: 'wessen-names',
    ),
    WordOrderExercise(
      sentence: 'Das Büro der Chefin ist im dritten Stock.',
      translation: 'مكتب المديرة في الطابق الثالث.',
      topic: 'der-form',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Farbe ___ Autos gefällt mir.',
      translation: 'يعجبني لون السيّارة.',
      answer: 'des',
      distractors: ['der', 'das'],
      topic: 'des-nomen',
      explanation: '[[das Auto]] محايد: [[des Autos]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Die Tür des ___ ist offen.]]',
      answer: 'Hauses',
      distractors: ['Haus', 'Häuser'],
      optionsAreGerman: true,
      topic: 'des-nomen',
      explanation: 'بعد [[-s]] نضيف [[-es]]: [[des Hauses]].',
    ),
    TypingExercise(
      prompt: 'اكتب [[der Mann]] في Genitiv (كلمتان): [[der Hut ___ ___]]',
      answer: 'des Mannes',
      topic: 'des-nomen',
      explanation: '[[der Mann]] كلمة من مقطع واحد: [[des Mannes]].',
    ),
    FillBlankExercise(
      sentence: 'Am Anfang ___ Monats bezahle ich die Miete.',
      translation: 'أدفع الإيجار في بداية الشهر.',
      answer: 'des',
      distractors: ['der', 'den'],
      topic: 'des-nomen',
      explanation: '[[der Monat]] مذكّر: [[des Monats]].',
    ),
    WordOrderExercise(
      sentence: 'Die Frau meines Chefs spricht Arabisch.',
      translation: 'زوجة مديري تتكلّم العربية.',
      topic: 'des-nomen',
      explanation:
          '[[meines Chefs]] بعد [[die Frau]] مباشرة، ثمّ الفعل [[spricht]].',
    ),
    FillBlankExercise(
      sentence: 'Das ist der Plan ___ Hauses mit Garten.',
      translation: 'هذا مخطّط بيت بحديقة.',
      answer: 'eines',
      distractors: ['einer', 'einem'],
      topic: 'des-nomen',
      explanation: '[[das Haus]] محايد: [[eines Hauses]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Der Geburtstag ___ ist im Mai.]]',
      answer: 'meiner Schwester',
      distractors: ['meines Schwesters', 'meine Schwester'],
      optionsAreGerman: true,
      topic: 'der-form',
      explanation: 'المؤنّث: [[meiner Schwester]]، والاسم لا يتغيّر.',
    ),
    FillBlankExercise(
      sentence: 'Die Eltern ___ Schüler warten draußen.',
      translation: 'أهل التلاميذ ينتظرون في الخارج.',
      answer: 'der',
      distractors: ['den', 'die'],
      topic: 'der-form',
      explanation: 'جمع في Genitiv: [[der Schüler]].',
    ),
    FillBlankExercise(
      sentence: 'Das Ende ___ Geschichte war traurig.',
      translation: 'كانت نهاية القصّة حزينة.',
      answer: 'der',
      distractors: ['des', 'die'],
      topic: 'der-form',
      explanation: '[[die Geschichte]] مؤنّث: [[der Geschichte]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das ist das Haus ___ Eltern.]] (unser)',
      answer: 'unserer',
      topic: 'der-form',
      explanation: 'جمع في Genitiv: [[unserer Eltern]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Das ist der Schlüssel der Nachbarin.',
      answer: 'هذا مفتاح الجارة.',
      distractors: ['هذه الجارة معها مفتاح.', 'الجارة تبحث عن مفتاح.'],
      topic: 'der-form',
      explanation: '[[der Nachbarin]] في Genitiv: المفتاح ملك الجارة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال يناسب الجواب؟',
      german: 'Das ist das Fahrrad meines Bruders.',
      answer: 'Wessen Fahrrad ist das?',
      distractors: ['Wem Fahrrad ist das?', 'Wer Fahrrad ist das?'],
      optionsAreGerman: true,
      topic: 'wessen-names',
      explanation: 'نسأل عن المالك بـ[[wessen]] والاسم بعدها بلا أداة.',
    ),
    TypingExercise(
      prompt: 'اكتب بالألمانية: سيّارة ماريا (كلمتان)',
      answer: 'Marias Auto',
      topic: 'wessen-names',
      explanation: 'الاسم العلم أوّلاً مع [[-s]]: [[Marias Auto]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة؟',
      answer: 'Lenas Buch',
      distractors: ['Lena Buch', 'das Lenas Buch'],
      optionsAreGerman: true,
      topic: 'wessen-names',
      explanation:
          'الاسم العلم مع [[-s]]، وبعده الاسم بلا أداة: [[Lenas Buch]].',
    ),
    FillBlankExercise(
      sentence: '___ Brille liegt auf dem Tisch? – Die von Opa.',
      translation: 'نظّارة من على الطاولة؟ – نظّارة جدّي.',
      answer: 'Wessen',
      distractors: ['Wem', 'Wen'],
      topic: 'wessen-names',
      explanation: 'السؤال عن المالك: [[wessen]].',
    ),
  ],
  words: b1GenitiveWords,
);
