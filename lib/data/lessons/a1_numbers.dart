import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_numbers.dart';

const a1Numbers = Lesson(
  id: 'a1-01-numbers',
  levelCode: 'A1',
  titleArabic: 'الأرقام من 21 إلى مليون',
  titleGerman: 'Zahlen ab 21',
  sections: [
    ExplanationSection(
      title: 'العشرات',
      body:
          'العشرات تنتهي بـ[[-zig]]: [[vierzig]]، [[fünfzig]]، [[achtzig]]، '
          '[[neunzig]].\n'
          'وانتبه إلى ثلاثة أرقام: [[dreißig]] تنتهي بـ[[-ßig]]، وفي '
          '[[sechzig]] يسقط حرف [[s]]، وفي [[siebzig]] يسقط [[en]].',
      phrases: [
        Phrase('20 · zwanzig', 'عشرون'),
        Phrase('30 · dreißig', 'ثلاثون', hint: 'درايسيش'),
        Phrase('40 · vierzig', 'أربعون'),
        Phrase('50 · fünfzig', 'خمسون'),
        Phrase('60 · sechzig', 'ستون'),
        Phrase('70 · siebzig', 'سبعون'),
        Phrase('80 · achtzig', 'ثمانون'),
        Phrase('90 · neunzig', 'تسعون'),
      ],
    ),
    ExplanationSection(
      title: 'من 21 إلى 99: الآحاد أولاً',
      body:
          'نقول الآحاد أولاً، ثم [[und]]، ثم العشرات، ونكتبها كلمة واحدة: '
          '[[einundzwanzig]] = واحد وعشرون.\n'
          'مع الرقم 1 نقول [[ein]] وليس [[eins]]: [[einunddreißig]].',
      phrases: [
        Phrase('21 · einundzwanzig', 'واحد وعشرون'),
        Phrase('34 · vierunddreißig', 'أربعة وثلاثون'),
        Phrase('58 · achtundfünfzig', 'ثمانية وخمسون'),
        Phrase('99 · neunundneunzig', 'تسعة وتسعون'),
      ],
    ),
    ExplanationSection(
      title: 'المئات والآلاف',
      body:
          '[[hundert]] = مئة، و[[tausend]] = ألف. نضع العدد قبلهما ونكتب كل '
          'شيء كلمة واحدة: [[dreihundert]] = 300.\n'
          'ثم نضيف الباقي كما تعلّمت: 365 = [[dreihundertfünfundsechzig]].\n'
          'أما [[die Million]] فكلمة منفصلة: [[zwei Millionen]].',
      phrases: [
        Phrase('100 · hundert', 'مئة'),
        Phrase('250 · zweihundertfünfzig', 'مئتان وخمسون'),
        Phrase('1000 · tausend', 'ألف'),
        Phrase('2026 · zweitausendsechsundzwanzig', 'ألفان وستة وعشرون'),
      ],
    ),
    ExplanationSection(
      title: 'الحساب',
      body:
          'الجمع [[plus]]، والطرح [[minus]]، والضرب [[mal]]، والنتيجة بـ'
          '[[ist]]: [[Drei mal vier ist zwölf.]]',
      phrases: [
        Phrase('Zwei plus drei ist fünf.', 'اثنان زائد ثلاثة يساوي خمسة.'),
        Phrase('Zehn minus vier ist sechs.', 'عشرة ناقص أربعة يساوي ستة.'),
        Phrase('Drei mal vier ist zwölf.', 'ثلاثة ضرب أربعة يساوي اثني عشر.'),
      ],
    ),
  ],
  examples: [
    Phrase('Meine Mutter ist zweiundvierzig.', 'أمّي عمرها اثنان وأربعون.'),
    Phrase('Das kostet fünfundzwanzig Euro.', 'ثمنه خمسة وعشرون يورو.'),
    Phrase('Ich wohne in Zimmer hundertzwölf.', 'أسكن في الغرفة 112.'),
    Phrase(
      'Die Stadt hat dreitausend Einwohner.',
      'في المدينة ثلاثة آلاف نسمة.',
    ),
    Phrase('Zwanzig mal fünf ist hundert.', 'عشرون ضرب خمسة يساوي مئة.'),
    Phrase(
      'Wie viele Schüler sind im Kurs? – Ungefähr dreißig.',
      'كم طالباً في الدورة؟ – ثلاثون تقريباً.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'siebenundvierzig',
      answer: '47',
      distractors: ['74', '17'],
      explanation:
          'نقرأ الآحاد أولاً: [[sieben]] (7) [[und]] [[vierzig]] (40) = 47. '
          'وليس 74، لأن الآحاد تأتي قبل العشرات في الألمانية.',
    ),
    FillBlankExercise(
      sentence: 'zehn, zwanzig, ___, vierzig',
      translation: 'عشرة، عشرون، ثلاثون، أربعون',
      answer: 'dreißig',
      distractors: ['dreizig', 'dreizehn'],
      explanation:
          '30 = [[dreißig]] بـ[[ß]]، وهي العشرة الوحيدة التي لا تنتهي بـ'
          '[[-zig]]. أما [[dreizehn]] فهي 13.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تكتب 21 بالألمانية؟',
      answer: 'einundzwanzig',
      distractors: ['einsundzwanzig', 'zwanzigundeins'],
      optionsAreGerman: true,
      explanation:
          'الآحاد أولاً ثم [[und]] ثم العشرات: [[einundzwanzig]]. ومع الرقم 1 '
          'نقول [[ein]] وليس [[eins]].',
    ),
    WordOrderExercise(
      sentence: 'Drei mal vier ist zwölf.',
      translation: 'ثلاثة ضرب أربعة يساوي اثني عشر.',
      explanation:
          'الضرب بـ[[mal]]، والنتيجة بعد [[ist]]: [[Drei mal vier ist zwölf.]]',
    ),
    TypingExercise(
      prompt: 'اكتب بالألمانية: 100',
      answer: 'hundert',
      explanation: '100 = [[hundert]]، و200 = [[zweihundert]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة للرقم 60؟',
      answer: 'sechzig',
      distractors: ['sechszig', 'sechzehn'],
      optionsAreGerman: true,
      topic: 'tens',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'dreiundachtzig',
      answer: '83',
      distractors: ['38', '13'],
      topic: 'compound',
    ),
    FillBlankExercise(
      sentence: 'Mein Vater ist ___ Jahre alt.',
      translation: 'عمر أبي واحد وخمسون سنة.',
      answer: 'einundfünfzig',
      distractors: ['fünfzigeins', 'einsundfünfzig'],
      topic: 'compound',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'zweihundertvierzig',
      answer: '240',
      distractors: ['204', '2040'],
      topic: 'big',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Neun minus drei ist sechs.',
      answer: 'تسعة ناقص ثلاثة يساوي ستة.',
      distractors: [
        'تسعة زائد ثلاثة يساوي اثني عشر.',
        'تسعة ضرب ثلاثة يساوي سبعة وعشرين.',
      ],
      topic: 'math',
    ),
  ],
  support: [
    // ── العشرات ──
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة للرقم 70؟',
      answer: 'siebzig',
      distractors: ['siebenzig', 'siebzehn'],
      optionsAreGerman: true,
      topic: 'tens',
      explanation:
          'في 70 يسقط [[en]] من [[sieben]]: [[siebzig]]. أما [[siebzehn]] '
          'فهي 17.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'neunzig',
      answer: '90',
      distractors: ['19', '9'],
      topic: 'tens',
      explanation:
          '[[-zig]] تعني العشرات: [[neunzig]] = 90، و[[neunzehn]] = 19.',
    ),
    FillBlankExercise(
      sentence: 'vierzig, fünfzig, ___, siebzig',
      translation: 'أربعون، خمسون، ستون، سبعون',
      answer: 'sechzig',
      distractors: ['sechszig', 'sechzehn'],
      topic: 'tens',
      explanation:
          '60 = [[sechzig]]: يسقط حرف [[s]] من [[sechs]]، كما في [[sechzehn]].',
    ),
    TypingExercise(
      prompt: 'اكتب بالألمانية: 30',
      answer: 'dreißig',
      topic: 'tens',
      explanation:
          '30 = [[dreißig]] بـ[[ß]] (ويمكن أن تكتبها [[dreissig]]). هي العشرة '
          'الوحيدة دون [[-zig]].',
    ),
    // ── من 21 إلى 99 ──
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'fünfundsechzig',
      answer: '65',
      distractors: ['56', '15'],
      topic: 'compound',
      explanation: 'الآحاد أولاً: [[fünf]] (5) [[und]] [[sechzig]] (60) = 65.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تكتب 32 بالألمانية؟',
      answer: 'zweiunddreißig',
      distractors: ['dreißigundzwei', 'dreiundzwanzig'],
      optionsAreGerman: true,
      topic: 'compound',
      explanation: '32 = [[zwei]] + [[und]] + [[dreißig]]. أما [[dreiundzwanzig]] فهي 23.',
    ),
    FillBlankExercise(
      sentence: 'Das kostet ___ Euro.',
      translation: 'ثمنه واحد وثلاثون يورو.',
      answer: 'einunddreißig',
      distractors: ['einsunddreißig', 'dreißigeins'],
      topic: 'compound',
      explanation:
          'مع الرقم 1 في الأعداد المركّبة نقول [[ein]]: [[einunddreißig]].',
    ),
    WordOrderExercise(
      sentence: 'Meine Oma ist achtundsiebzig Jahre alt.',
      translation: 'جدّتي عمرها ثمانية وسبعون عاماً.',
      topic: 'compound',
      explanation:
          '78 كلمة واحدة: [[achtundsiebzig]]. والعمر: [[… ist … Jahre alt]].',
    ),
    // ── المئات والآلاف ──
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'tausendfünfhundert',
      answer: '1500',
      distractors: ['150', '15000'],
      topic: 'big',
      explanation: '[[tausend]] (1000) + [[fünfhundert]] (500) = 1500.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تكتب 300 بالألمانية؟',
      answer: 'dreihundert',
      distractors: ['dreißighundert', 'hundertdrei'],
      optionsAreGerman: true,
      topic: 'big',
      explanation: 'العدد قبل [[hundert]]: [[dreihundert]]. أما [[hundertdrei]] فهي 103.',
    ),
    FillBlankExercise(
      sentence: 'Berlin hat ungefähr vier ___ Einwohner.',
      translation: 'برلين فيها أربعة ملايين نسمة تقريباً.',
      answer: 'Millionen',
      distractors: ['Million', 'tausend'],
      topic: 'big',
      explanation:
          'بعد عدد أكبر من واحد نستعمل الجمع: [[vier Millionen]]، و[[eine '
          'Million]] للمفرد.',
    ),
    TypingExercise(
      prompt: 'اكتب بالألمانية: 1000',
      answer: 'tausend',
      topic: 'big',
      explanation: '1000 = [[tausend]]، و2000 = [[zweitausend]].',
    ),
    // ── الحساب ──
    FillBlankExercise(
      sentence: 'Zwei ___ zwei ist vier.',
      translation: 'اثنان زائد اثنين يساوي أربعة.',
      answer: 'plus',
      distractors: ['minus', 'Prozent'],
      topic: 'math',
      explanation: 'الجمع [[plus]]: 2 + 2 = 4.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول: 5 × 6 = 30؟',
      answer: 'Fünf mal sechs ist dreißig.',
      distractors: [
        'Fünf plus sechs ist dreißig.',
        'Fünf minus sechs ist dreißig.',
      ],
      optionsAreGerman: true,
      topic: 'math',
      explanation: 'الضرب [[mal]]، والنتيجة بعد [[ist]].',
    ),
    WordOrderExercise(
      sentence: 'Zwanzig minus fünf ist fünfzehn.',
      translation: 'عشرون ناقص خمسة يساوي خمسة عشر.',
      topic: 'math',
      explanation: 'الطرح [[minus]]، ثم [[ist]] والنتيجة.',
    ),
  ],
  words: a1NumbersWords,
);
