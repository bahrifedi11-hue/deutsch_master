import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a0_sein_haben.dart';

const a0SeinHaben = Lesson(
  id: 'a0-09-sein-haben',
  levelCode: 'A0',
  titleArabic: 'فعلا الكينونة والملكية',
  titleGerman: 'sein und haben',
  sections: [
    ExplanationSection(
      title: 'الفعل [[sein]] (يكون)',
      body:
          'هذا أهمّ فعل في الألمانية، وتصريفه غير منتظم، لذلك احفظه كما هو. '
          'نستعمله للاسم والعمر والصفة والمكان: [[Ich bin Sara.]]',
      phrases: [
        Phrase('ich bin', 'أنا (أكون)'),
        Phrase('du bist', 'أنت (تكون)'),
        Phrase('er/sie/es ist', 'هو/هي (يكون)'),
        Phrase('wir sind', 'نحن (نكون)'),
        Phrase('ihr seid', 'أنتم (تكونون)'),
        Phrase('sie/Sie sind', 'هم / حضرتك'),
      ],
    ),
    ExplanationSection(
      title: 'الفعل [[haben]] (يملك / عنده)',
      body:
          'نستعمله لنقول «عندي» أو «لديّ»: [[Ich habe ein Auto.]]\n'
          'لاحظ أن الحرف [[b]] يختفي مع [[du]] و[[er]]: [[du hast]]، '
          '[[er hat]].',
      phrases: [
        Phrase('ich habe', 'عندي'),
        Phrase('du hast', 'عندك'),
        Phrase('er/sie/es hat', 'عنده / عندها'),
        Phrase('wir haben', 'عندنا'),
        Phrase('ihr habt', 'عندكم'),
        Phrase('sie/Sie haben', 'عندهم / عند حضرتك'),
      ],
    ),
    ExplanationSection(
      title: 'متى أستعمل كل فعل؟',
      body:
          'العمر في الألمانية مع [[sein]] وليس مع [[haben]]: [[Ich bin '
          '20 Jahre alt.]]\n'
          'ونقول مع [[haben]]: [[Hunger haben]] (جائع) و[[Zeit haben]] '
          '(عنده وقت).',
      phrases: [
        Phrase('Ich bin müde.', 'أنا متعب.'),
        Phrase('Ich habe Hunger.', 'أنا جائع. (حرفياً: عندي جوع)'),
        Phrase('Hast du Zeit?', 'هل عندك وقت؟'),
      ],
    ),
  ],
  examples: [
    Phrase('Ich bin Student.', 'أنا طالب.'),
    Phrase('Du bist sehr nett.', 'أنت لطيف جداً.'),
    Phrase('Das Wetter ist schön.', 'الطقس جميل.'),
    Phrase('Wir sind in der Schule.', 'نحن في المدرسة.'),
    Phrase('Ich habe zwei Brüder.', 'عندي أخوان.'),
    Phrase('Hast du ein Handy?', 'هل عندك هاتف؟'),
    Phrase('Sie hat heute Geburtstag.', 'اليوم عيد ميلادها.'),
    Phrase('Wir haben keine Zeit.', 'ليس عندنا وقت.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich ___ aus Ägypten.',
      translation: 'أنا من مصر.',
      answer: 'bin',
      distractors: ['bist', 'habe'],
      explanation:
          'مع [[ich]] يصبح [[sein]]: [[ich bin]]. أما [[bist]] فلـ[[du]]، '
          'و[[habe]] من فعل آخر ([[haben]]).',
    ),
    FillBlankExercise(
      sentence: 'Du ___ eine Schwester.',
      translation: 'عندك أخت.',
      answer: 'hast',
      distractors: ['habt', 'bist'],
      explanation:
          '«عندك» = [[du hast]] من [[haben]]. لاحظ أن [[b]] يختفي: [[du '
          'hast]] وليس [[du habst]]. أما [[habt]] فلـ[[ihr]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Ich habe Hunger.',
      answer: 'أنا جائع.',
      distractors: ['أنا متعب.', 'عندي وقت.'],
      explanation:
          'الجوع في الألمانية مع [[haben]]: [[Ich habe Hunger.]] (حرفياً: '
          'عندي جوع). أما التعب فمع [[sein]]: [[Ich bin müde.]]',
    ),
    WordOrderExercise(
      sentence: 'Wir sind in Berlin.',
      translation: 'نحن في برلين.',
      explanation:
          'المكان مع [[sein]]: [[Wir sind in Berlin.]] والفعل مع [[wir]] هو '
          '[[sind]].',
    ),
    TypingExercise(
      prompt: 'اكتب الشكل المناسب من [[sein]]: [[Er ___ Arzt.]] (هو طبيب)',
      answer: 'ist',
      explanation:
          'مع [[er]] و[[sie]] و[[es]]: [[ist]]. والمهنة مع [[sein]] بدون '
          'أداة: [[Er ist Arzt.]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Er ___ zwanzig Jahre alt.',
      translation: 'عمره عشرون سنة.',
      answer: 'ist',
      distractors: ['hat', 'sind'],
      topic: 'which-verb',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ ein Auto.',
      translation: 'عندنا سيارة.',
      answer: 'haben',
      distractors: ['hat', 'sind'],
      topic: 'haben',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ihr seid nett.',
      distractors: ['Ihr sind nett.', 'Ihr ist nett.'],
      optionsAreGerman: true,
      topic: 'sein',
    ),
    FillBlankExercise(
      sentence: '___ du Zeit?',
      translation: 'هل عندك وقت؟',
      answer: 'Hast',
      distractors: ['Bist', 'Habe'],
      topic: 'haben',
    ),
    WordOrderExercise(
      sentence: 'Sie hat zwei Kinder.',
      translation: 'عندها طفلان.',
      topic: 'haben',
    ),
  ],
  support: [
    // ── sein ──
    FillBlankExercise(
      sentence: 'Du ___ sehr nett.',
      translation: 'أنت لطيف جداً.',
      answer: 'bist',
      distractors: ['bin', 'ist'],
      topic: 'sein',
      explanation: 'مع [[du]]: [[du bist]].',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ müde.',
      translation: 'نحن متعبون.',
      answer: 'sind',
      distractors: ['seid', 'ist'],
      topic: 'sein',
      explanation: 'مع [[wir]]: [[wir sind]]. أما [[seid]] فلـ[[ihr]].',
    ),
    FillBlankExercise(
      sentence: 'Ihr ___ in der Schule.',
      translation: 'أنتم في المدرسة.',
      answer: 'seid',
      distractors: ['sind', 'seit'],
      topic: 'sein',
      explanation:
          'مع [[ihr]]: [[ihr seid]]. انتبه: [[seit]] كلمة أخرى معناها «منذ».',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er ist Student.',
      distractors: ['Er bist Student.', 'Er bin Student.'],
      optionsAreGerman: true,
      topic: 'sein',
      explanation:
          'مع [[er]]: [[ist]]. أما [[bist]] فلـ[[du]] فقط، و[[bin]] لـ[[ich]] '
          'فقط.',
    ),
    WordOrderExercise(
      sentence: 'Ich bin in Wien.',
      translation: 'أنا في ڤيينا.',
      topic: 'sein',
      explanation: 'المكان مع [[sein]]: [[Ich bin in Wien.]]',
    ),
    // ── haben ──
    FillBlankExercise(
      sentence: 'Ich ___ eine Katze.',
      translation: 'عندي قطّة.',
      answer: 'habe',
      distractors: ['hat', 'bin'],
      topic: 'haben',
      explanation: 'مع [[ich]]: [[ich habe]].',
    ),
    FillBlankExercise(
      sentence: 'Er ___ ein Fahrrad.',
      translation: 'عنده درّاجة.',
      answer: 'hat',
      distractors: ['habt', 'ist'],
      topic: 'haben',
      explanation: 'مع [[er]]: [[er hat]]، ويختفي حرف [[b]].',
    ),
    FillBlankExercise(
      sentence: 'Ihr ___ ein schönes Haus.',
      translation: 'عندكم بيت جميل.',
      answer: 'habt',
      distractors: ['hat', 'haben'],
      topic: 'haben',
      explanation: 'مع [[ihr]]: [[ihr habt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wir haben Zeit.',
      distractors: ['Wir hat Zeit.', 'Wir habt Zeit.'],
      optionsAreGerman: true,
      topic: 'haben',
      explanation: 'مع [[wir]]: [[wir haben]]، مثل المصدر.',
    ),
    WordOrderExercise(
      sentence: 'Hast du ein Handy?',
      translation: 'هل عندك هاتف؟',
      topic: 'haben',
      explanation:
          'في سؤال نعم/لا يأتي الفعل أولاً: [[Hast]]، ثم الفاعل [[du]]، ثم '
          'الباقي.',
    ),
    // ── أيّ فعل؟ ──
    FillBlankExercise(
      sentence: 'Ich ___ fünfzehn Jahre alt.',
      translation: 'عمري خمسة عشر عاماً.',
      answer: 'bin',
      distractors: ['habe', 'hat'],
      topic: 'which-verb',
      explanation:
          'العمر مع [[sein]]: [[Ich bin … Jahre alt.]] وليس مع [[haben]].',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ Durst.',
      translation: 'أنا عطشان.',
      answer: 'habe',
      distractors: ['bin', 'ist'],
      topic: 'which-verb',
      explanation:
          'العطش والجوع مع [[haben]]: [[Durst haben]]، [[Hunger haben]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ___ krank.',
      translation: 'هي مريضة.',
      answer: 'ist',
      distractors: ['hat', 'habe'],
      topic: 'which-verb',
      explanation: 'الصفات (مريض، متعب، سعيد) مع [[sein]]: [[Sie ist krank.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «عمري ثلاثون سنة»؟',
      answer: 'Ich bin dreißig Jahre alt.',
      distractors: ['Ich habe dreißig Jahre.', 'Ich habe dreißig Jahre alt.'],
      optionsAreGerman: true,
      topic: 'which-verb',
      explanation:
          'الترجمة الحرفية من العربية «عندي» خطأ هنا. الصحيح: [[Ich bin '
          'dreißig Jahre alt.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Wir haben keine Zeit.',
      answer: 'ليس عندنا وقت.',
      distractors: ['نحن متأخّرون.', 'الوقت متأخّر.'],
      topic: 'which-verb',
      explanation:
          '[[Zeit haben]] = عنده وقت، و[[keine]] للنفي: [[keine Zeit]] = لا '
          'وقت.',
    ),
  ],
  words: a0SeinHabenWords,
);
