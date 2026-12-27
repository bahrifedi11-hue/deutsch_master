import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a0_colors.dart';

const a0Colors = Lesson(
  id: 'a0-05-colors',
  levelCode: 'A0',
  title: 'الألوان',
  titleGerman: 'Farben',
  sections: [
    ExplanationSection(
      title: 'الألوان الأساسية',
      body:
          'كلمة «لون» بالألمانية [[die Farbe]]، والجمع [[die Farben]]. '
          'وهذه أشهر الألوان:',
      phrases: [
        Phrase('rot', 'أحمر', hint: 'روت'),
        Phrase('blau', 'أزرق', hint: 'بلاو'),
        Phrase('gelb', 'أصفر', hint: 'غيلب'),
        Phrase('grün', 'أخضر', hint: 'غرون'),
        Phrase('schwarz', 'أسود', hint: 'شفارتس'),
        Phrase('weiß', 'أبيض', hint: 'ڤايس'),
      ],
    ),
    ExplanationSection(
      title: 'ألوان أخرى',
      body:
          'وهذه ألوان تحتاجها أيضاً. لاحظ أن [[lila]] و[[rosa]] و[[orange]] '
          'لا تتغيّر أبداً.',
      phrases: [
        Phrase('braun', 'بنّي', hint: 'براون'),
        Phrase('grau', 'رمادي', hint: 'غراو'),
        Phrase('orange', 'برتقالي', hint: 'أورانْج'),
        Phrase('lila', 'بنفسجي', hint: 'ليلا'),
        Phrase('rosa', 'وردي', hint: 'روزا'),
        Phrase('hellblau · dunkelblau', 'أزرق فاتح · أزرق غامق'),
      ],
    ),
    ExplanationSection(
      title: 'ما لونه؟',
      body:
          'لتسأل عن لون شيء تقول [[Welche Farbe hat …?]]، وتُجيب بالفعل '
          '[[ist]]: [[Das Auto ist rot.]]\n'
          'وإذا جاء اللون بعد [[ist]] فلا يتغيّر أبداً. وهذا أسهل شكل للبداية.',
      phrases: [
        Phrase('Welche Farbe hat das Auto?', 'ما لون السيارة؟'),
        Phrase('Das Auto ist rot.', 'السيارة حمراء.'),
        Phrase('Meine Lieblingsfarbe ist blau.', 'لوني المفضّل هو الأزرق.'),
      ],
    ),
  ],
  examples: [
    Phrase('Der Himmel ist blau.', 'السماء زرقاء.'),
    Phrase('Die Banane ist gelb.', 'الموزة صفراء.'),
    Phrase('Das Gras ist grün.', 'العشب أخضر.'),
    Phrase('Die Tasche ist schwarz.', 'الحقيبة سوداء.'),
    Phrase('Der Tisch ist braun.', 'الطاولة بنّية.'),
    Phrase('Welche Farbe hat dein Handy?', 'ما لون هاتفك؟'),
    Phrase('Mein Handy ist weiß.', 'هاتفي أبيض.'),
    Phrase('Meine Lieblingsfarbe ist grün.', 'لوني المفضّل هو الأخضر.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا اللون؟',
      german: 'gelb',
      answer: 'أصفر',
      distractors: ['أخضر', 'رمادي'],
      explanation:
          '[[gelb]] = أصفر، مثل لون الموز والشمس. أما [[grün]] فهو أخضر، '
          'و[[grau]] رمادي.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «أسود» بالألمانية؟',
      answer: 'schwarz',
      distractors: ['weiß', 'braun'],
      optionsAreGerman: true,
      explanation:
          'أسود = [[schwarz]]، وعكسه أبيض = [[weiß]]. و[[braun]] = بنّي.',
    ),
    FillBlankExercise(
      sentence: 'Die Tomate ist ___.',
      translation: 'الطماطم حمراء.',
      answer: 'rot',
      distractors: ['blau', 'lila'],
      explanation:
          'لون الطماطم أحمر = [[rot]]. واللون بعد [[ist]] لا يتغيّر: [[Die '
          'Tomate ist rot.]]',
    ),
    WordOrderExercise(
      sentence: 'Welche Farbe hat das Auto?',
      translation: 'ما لون السيارة؟',
      explanation:
          'نسأل عن اللون بـ[[Welche Farbe hat …?]]: أداة الاستفهام [[Welche '
          'Farbe]] أولاً، ثم الفعل [[hat]]، ثم الشيء.',
    ),
    TypingExercise(
      prompt: 'اكتب بالألمانية: «أخضر»',
      answer: 'grün',
      explanation:
          'أخضر = [[grün]] بحرف [[ü]]. إذا لم تجد [[ü]] فاكتب [[ue]]: '
          '[[gruen]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا اللون؟',
      german: 'grau',
      answer: 'رمادي',
      distractors: ['أخضر', 'بنّي'],
      topic: 'more-colors',
    ),
    MultipleChoiceExercise(
      prompt: 'ما لون الثلج عادةً؟',
      answer: 'weiß',
      distractors: ['schwarz', 'rosa'],
      optionsAreGerman: true,
      topic: 'basic-colors',
    ),
    FillBlankExercise(
      sentence: 'Der Himmel ist ___.',
      translation: 'السماء زرقاء.',
      answer: 'blau',
      distractors: ['gelb', 'braun'],
      topic: 'basic-colors',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Meine Lieblingsfarbe ist grün.',
      answer: 'لوني المفضّل هو الأخضر.',
      distractors: ['سيارتي خضراء.', 'لا أحبّ اللون الأخضر.'],
      topic: 'what-color',
    ),
    WordOrderExercise(
      sentence: 'Die Tasche ist schwarz.',
      translation: 'الحقيبة سوداء.',
      topic: 'what-color',
    ),
  ],
  support: [
    // ── الألوان الأساسية ──
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا اللون؟',
      german: 'rot',
      answer: 'أحمر',
      distractors: ['أزرق', 'أصفر'],
      topic: 'basic-colors',
      explanation: '[[rot]] = أحمر، مثل لون [[die Tomate]] (الطماطم).',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «أزرق» بالألمانية؟',
      answer: 'blau',
      distractors: ['braun', 'grau'],
      optionsAreGerman: true,
      topic: 'basic-colors',
      explanation:
          'أزرق = [[blau]]، مثل السماء والبحر. لا تخلط بينه وبين [[braun]] '
          '(بنّي) و[[grau]] (رمادي).',
    ),
    FillBlankExercise(
      sentence: 'Die Banane ist ___.',
      translation: 'الموزة صفراء.',
      answer: 'gelb',
      distractors: ['lila', 'blau'],
      topic: 'basic-colors',
      explanation: 'الموز أصفر = [[gelb]].',
    ),
    FillBlankExercise(
      sentence: 'Das Gras ist ___.',
      translation: 'العشب أخضر.',
      answer: 'grün',
      distractors: ['rot', 'weiß'],
      topic: 'basic-colors',
      explanation: 'العشب أخضر = [[grün]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما لون الليل؟',
      answer: 'schwarz',
      distractors: ['weiß', 'gelb'],
      optionsAreGerman: true,
      topic: 'basic-colors',
      explanation: 'الليل أسود = [[schwarz]]، وعكسه [[weiß]] (أبيض).',
    ),
    // ── ألوان أخرى ──
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا اللون؟',
      german: 'braun',
      answer: 'بنّي',
      distractors: ['أزرق', 'رمادي'],
      topic: 'more-colors',
      explanation: '[[braun]] = بنّي، مثل لون القهوة والشوكولاتة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا اللون؟',
      german: 'rosa',
      answer: 'وردي',
      distractors: ['أحمر', 'بنفسجي'],
      topic: 'more-colors',
      explanation: '[[rosa]] = وردي. أما [[lila]] فهو بنفسجي.',
    ),
    FillBlankExercise(
      sentence: 'Die Maus ist ___.',
      translation: 'الفأر رمادي.',
      answer: 'grau',
      distractors: ['grün', 'rosa'],
      topic: 'more-colors',
      explanation: 'رمادي = [[grau]]، مثل لون الفأر والغيوم قبل المطر.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «برتقالي» بالألمانية؟',
      answer: 'orange',
      distractors: ['rosa', 'rot'],
      optionsAreGerman: true,
      topic: 'more-colors',
      explanation: 'برتقالي = [[orange]]، مثل البرتقالة [[die Orange]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «بنفسجي» بالألمانية؟',
      answer: 'lila',
      distractors: ['rosa', 'blau'],
      optionsAreGerman: true,
      topic: 'more-colors',
      explanation:
          'بنفسجي = [[lila]]. وهو مثل [[rosa]] و[[orange]] لا يتغيّر شكله '
          'أبداً.',
    ),
    // ── ما لونه؟ ──
    FillBlankExercise(
      sentence: 'Welche Farbe ___ der Ball?',
      translation: 'ما لون الكرة؟',
      answer: 'hat',
      distractors: ['ist', 'bist'],
      topic: 'what-color',
      explanation:
          'نسأل: أيّ لون «عند» الشيء؟ لذلك نستعمل [[hat]]: [[Welche Farbe hat '
          'der Ball?]] وفي الجواب نصف الشيء بـ[[ist]]: [[Der Ball ist rot.]]',
    ),
    FillBlankExercise(
      sentence: 'Das Auto ___ blau.',
      translation: 'السيارة زرقاء.',
      answer: 'ist',
      distractors: ['hat', 'sind'],
      topic: 'what-color',
      explanation:
          'لوصف اللون نستعمل [[ist]] + اللون: [[Das Auto ist blau.]] واللون '
          'بعد [[ist]] يبقى كما هو.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Meine Lieblingsfarbe ist rot.',
      answer: 'لوني المفضّل هو الأحمر.',
      distractors: ['سيارتي حمراء.', 'لا أحبّ الأحمر.'],
      topic: 'what-color',
      explanation:
          '[[die Lieblingsfarbe]] = اللون المفضّل ([[Liebling]] = المفضّل + '
          '[[Farbe]] = لون).',
    ),
    WordOrderExercise(
      sentence: 'Der Himmel ist blau.',
      translation: 'السماء زرقاء.',
      topic: 'what-color',
      explanation: 'الفاعل [[Der Himmel]] ثم [[ist]] ثم اللون [[blau]].',
    ),
    WordOrderExercise(
      sentence: 'Welche Farbe hat die Tür?',
      translation: 'ما لون الباب؟',
      topic: 'what-color',
      explanation:
          '[[Welche Farbe]] في البداية، ثم الفعل [[hat]]، ثم [[die Tür]].',
    ),
  ],
  words: a0ColorsWords,
);
