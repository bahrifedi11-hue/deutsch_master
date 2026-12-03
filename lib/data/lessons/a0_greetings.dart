import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a0_greetings.dart';

const a0Greetings = Lesson(
  id: 'a0-02-greetings',
  levelCode: 'A0',
  titleArabic: 'التحية',
  titleGerman: 'Begrüßung',
  sections: [
    ExplanationSection(
      title: 'التحية حسب الوقت',
      body:
          'تتغيّر التحية في ألمانيا حسب وقت اليوم. وكلمة [[Guten]] معناها '
          '«طيّب/خير»:',
      phrases: [
        Phrase(
          'Guten Morgen!',
          'صباح الخير (من الصباح حتى الحادية عشرة تقريباً)',
        ),
        Phrase('Guten Tag!', 'نهارك سعيد (خلال النهار، وفيها شيء من الرسمية)'),
        Phrase('Guten Abend!', 'مساء الخير (من السادسة مساءً تقريباً)'),
        Phrase('Gute Nacht!', 'تصبح على خير (قبل النوم فقط)'),
      ],
    ),
    ExplanationSection(
      title: 'رسمية أم غير رسمية؟',
      body:
          'مع الأصدقاء والعائلة ومن هم في مثل سنّك تقول [[Hallo!]] (مرحباً). '
          'وفي الجنوب (بافاريا والنمسا) تسمع أيضاً [[Servus!]] و[[Grüß Gott!]].\n'
          'أما مع من لا تعرفهم، وفي العمل والإدارات، فاستعمل [[Guten Tag!]].\n'
          'وكذلك في الألمانية ضميران للمخاطب: [[du]] (أنت) للتعامل غير الرسمي، '
          'و[[Sie]] (حضرتك) للتعامل الرسمي، وهو يُكتب دائماً بحرف كبير.',
    ),
    ExplanationSection(
      title: 'كيف حالك؟',
      body: 'لتسأل عن الحال وتُجيب:',
      phrases: [
        Phrase('Wie geht es Ihnen?', 'كيف حالك؟ (رسمي)'),
        Phrase('Wie geht\'s?', 'كيف الحال؟ (غير رسمي)'),
        Phrase('Gut, danke!', 'بخير، شكراً!'),
        Phrase('Sehr gut!', 'بخير جداً!'),
        Phrase('Es geht.', 'لا بأس.'),
        Phrase('Nicht so gut.', 'لستُ بخير تماماً.'),
        Phrase('Und dir? / Und Ihnen?', 'وأنت؟ (غير رسمي / رسمي)'),
      ],
    ),
    ExplanationSection(
      title: 'الوداع',
      body: 'وعند الانصراف تقول:',
      phrases: [
        Phrase('Auf Wiedersehen!', 'إلى اللقاء (رسمي)'),
        Phrase('Tschüss!', 'مع السلامة (غير رسمي)'),
        Phrase('Bis später!', 'أراك لاحقاً'),
        Phrase('Bis morgen!', 'أراك غداً'),
        Phrase('Bis bald!', 'أراك قريباً'),
      ],
    ),
  ],
  examples: [
    Phrase('Guten Morgen, Frau Müller!', 'صباح الخير يا سيدة مولر!'),
    Phrase('Hallo, Sami! Wie geht\'s?', 'مرحباً يا سامي! كيف الحال؟'),
    Phrase('Gut, danke! Und dir?', 'بخير، شكراً! وأنت؟'),
    Phrase('Guten Tag! Wie geht es Ihnen?', 'نهارك سعيد! كيف حالك؟'),
    Phrase('Sehr gut, danke! Und Ihnen?', 'بخير جداً، شكراً! وحضرتك؟'),
    Phrase('Guten Abend!', 'مساء الخير!'),
    Phrase('Tschüss, bis morgen!', 'مع السلامة، أراك غداً!'),
    Phrase('Auf Wiedersehen, Herr Schmidt!', 'إلى اللقاء يا سيد شميت!'),
    Phrase('Gute Nacht!', 'تصبح على خير!'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'الساعة الثامنة صباحاً ودخلت إلى مكتب. ماذا تقول؟',
      answer: 'Guten Morgen!',
      distractors: ['Gute Nacht!', 'Guten Abend!'],
      optionsAreGerman: true,
      explanation:
          'نقول [[Guten Morgen!]] في الصباح، و[[Guten Tag!]] في النهار، '
          'و[[Guten Abend!]] في المساء. أما [[Gute Nacht!]] فتُقال قبل '
          'النوم فقط.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه العبارة؟',
      german: 'Tschüss!',
      answer: 'مع السلامة (غير رسمي)',
      distractors: ['مرحباً', 'شكراً'],
      explanation:
          '[[Tschüss!]] وداع غير رسمي نقوله للأصدقاء والعائلة. ومع الغرباء '
          'أو في العمل نقول [[Auf Wiedersehen!]].',
    ),
    FillBlankExercise(
      sentence: 'Wie geht es ___?',
      translation: 'كيف حالك؟ (رسمي)',
      answer: 'Ihnen',
      distractors: ['dir', 'du'],
      explanation:
          'في السؤال الرسمي نقول [[Wie geht es Ihnen?]] لأن [[Ihnen]] صيغة '
          '[[Sie]] الرسمية. ومع صديق نقول [[Wie geht es dir?]]. أما [[du]] '
          'فلا تصلح في هذا الموضع.',
    ),
    WordOrderExercise(
      sentence: 'Gut, danke! Und dir?',
      translation: 'بخير، شكراً! وأنت؟',
      explanation:
          'الجواب المعتاد: [[Gut, danke!]] ثم نُرجع السؤال بـ[[Und dir?]] '
          '(وأنت؟). ومع شخص رسمي نقول [[Und Ihnen?]].',
    ),
    TypingExercise(
      prompt: 'اكتب بالألمانية: «شكراً»',
      answer: 'danke',
      explanation:
          '«شكراً» بالألمانية [[danke]]، وللمبالغة [[danke schön]]. والردّ '
          'عليها: [[bitte]] (عفواً).',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'لتودّع أستاذك بطريقة رسمية تقول:',
      answer: 'Auf Wiedersehen!',
      distractors: ['Tschüss!', 'Hallo!'],
      optionsAreGerman: true,
      topic: 'formal',
    ),
    MultipleChoiceExercise(
      prompt: 'متى تقول [[Gute Nacht!]]؟',
      answer: 'قبل النوم',
      distractors: ['عند لقاء شخص في المساء', 'في الصباح'],
      topic: 'time-of-day',
    ),
    FillBlankExercise(
      sentence: 'Guten ___!',
      translation: 'مساء الخير!',
      answer: 'Abend',
      distractors: ['Morgen', 'Nacht'],
      topic: 'time-of-day',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه العبارة؟',
      german: 'Wie geht\'s?',
      answer: 'كيف الحال؟',
      distractors: ['ما اسمك؟', 'من أين أنت؟'],
      topic: 'how-are-you',
    ),
    WordOrderExercise(
      sentence: 'Wie geht es Ihnen?',
      translation: 'كيف حالك؟ (رسمي)',
      topic: 'formal',
    ),
  ],
  support: [
    // ── التحية حسب الوقت ──
    MultipleChoiceExercise(
      prompt: 'الساعة السابعة مساءً وقابلت جارك. ماذا تقول؟',
      answer: 'Guten Abend!',
      distractors: ['Guten Morgen!', 'Gute Nacht!'],
      optionsAreGerman: true,
      topic: 'time-of-day',
      explanation:
          'في المساء نقول [[Guten Abend!]] عند اللقاء. أما [[Gute Nacht!]] '
          'فللوداع قبل النوم.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه التحية؟',
      german: 'Guten Tag!',
      answer: 'نهارك سعيد',
      distractors: ['تصبح على خير', 'صباح الخير'],
      topic: 'time-of-day',
      explanation:
          '[[Guten Tag!]] تحية رسمية تُقال في النهار، تقريباً من الظهر حتى '
          'المساء. و[[Tag]] تعني «نهار» أو «يوم».',
    ),
    FillBlankExercise(
      sentence: 'Gute ___! Schlaf gut.',
      translation: 'تصبح على خير! نَم جيداً.',
      answer: 'Nacht',
      distractors: ['Abend', 'Morgen'],
      topic: 'time-of-day',
      explanation:
          'قبل النوم نقول [[Gute Nacht!]]. لاحظ: [[Gute]] بدون [[n]] لأن '
          '[[Nacht]] مؤنّثة، أما [[Guten Morgen]] و[[Guten Abend]] فبـ[[n]].',
    ),
    FillBlankExercise(
      sentence: '___ Morgen, Frau Weber!',
      translation: 'صباح الخير يا سيدة ڤيبر!',
      answer: 'Guten',
      distractors: ['Gute', 'Gut'],
      topic: 'time-of-day',
      explanation:
          'نقول [[Guten Morgen]] و[[Guten Tag]] و[[Guten Abend]] بـ[[Guten]]، '
          'ونقول [[Gute Nacht]] بـ[[Gute]]. احفظ كل تحية كاملة كما هي.',
    ),
    MultipleChoiceExercise(
      prompt: 'متى تقول [[Guten Morgen!]]؟',
      answer: 'في الصباح',
      distractors: ['في المساء', 'قبل النوم'],
      topic: 'time-of-day',
      explanation:
          '[[der Morgen]] يعني الصباح، لذلك [[Guten Morgen!]] تحية الصباح.',
    ),
    // ── رسمي أم غير رسمي ──
    MultipleChoiceExercise(
      prompt: 'تودّع صديقك بعد المدرسة. ماذا تقول؟',
      answer: 'Tschüss!',
      distractors: ['Auf Wiedersehen, Herr Braun!', 'Guten Tag!'],
      optionsAreGerman: true,
      topic: 'formal',
      explanation:
          'مع الأصدقاء نقول [[Tschüss!]] (غير رسمي). و[[Auf Wiedersehen!]] '
          'للمواقف الرسمية، و[[Guten Tag!]] تحية لقاء وليست وداعاً.',
    ),
    MultipleChoiceExercise(
      prompt: 'تسأل طبيبك عن حاله. ماذا تقول؟',
      answer: 'Wie geht es Ihnen?',
      distractors: ['Wie geht es dir?', 'Und dir?'],
      optionsAreGerman: true,
      topic: 'formal',
      explanation:
          'مع الطبيب أو المدير أو أي شخص لا تعرفه جيداً نستعمل الصيغة '
          'الرسمية [[Ihnen]]: [[Wie geht es Ihnen?]]',
    ),
    FillBlankExercise(
      sentence: 'Und ___? – Auch gut, danke.',
      translation: 'وأنت؟ – بخير أيضاً، شكراً. (مع صديق)',
      answer: 'dir',
      distractors: ['Ihnen', 'du'],
      topic: 'formal',
      explanation:
          'مع صديق نقول [[Und dir?]]، ومع شخص رسمي [[Und Ihnen?]]. أما '
          '[[du]] فلا تصلح في هذا السؤال.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ تحية لقاء رسمية تُقال في النهار؟',
      answer: 'Guten Tag!',
      distractors: ['Hallo!', 'Tschüss!'],
      optionsAreGerman: true,
      topic: 'formal',
      explanation:
          '[[Guten Tag!]] تحية رسمية للنهار. [[Hallo!]] تحية غير رسمية، '
          'و[[Tschüss!]] للوداع وليست للقاء.',
    ),
    WordOrderExercise(
      sentence: 'Auf Wiedersehen, Frau Schmidt!',
      translation: 'إلى اللقاء يا سيدة شميت!',
      topic: 'formal',
      explanation:
          'الوداع الرسمي [[Auf Wiedersehen]]، ثم اسم الشخص مع [[Frau]] '
          '(للسيدة) أو [[Herr]] (للسيد).',
    ),
    // ── كيف حالك؟ ──
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا الجواب؟',
      german: 'Es geht.',
      answer: 'لا بأس',
      distractors: ['بخير جداً', 'سيّئ جداً'],
      topic: 'how-are-you',
      explanation:
          '[[Es geht.]] تعني «لا بأس» أو «نصف نصف». و[[Sehr gut!]] = جيد '
          'جداً، و[[Schlecht.]] = سيّئ.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «أنا بخير، شكراً» بالألمانية؟',
      answer: 'Mir geht es gut, danke.',
      distractors: ['Ich habe gut, danke.', 'Mir geht es schlecht.'],
      optionsAreGerman: true,
      topic: 'how-are-you',
      explanation:
          'نقول [[Mir geht es gut]] (حرفياً: الأمور تسير معي جيداً). '
          'و[[schlecht]] عكس [[gut]].',
    ),
    FillBlankExercise(
      sentence: 'Wie ___ es dir?',
      translation: 'كيف حالك؟',
      answer: 'geht',
      distractors: ['gehst', 'ist'],
      topic: 'how-are-you',
      explanation:
          'السؤال ثابت: [[Wie geht es dir?]] — الفعل [[geht]] بنهاية [[-t]] '
          'لأن الفاعل هو [[es]].',
    ),
    FillBlankExercise(
      sentence: 'Mir geht es ___. Ich bin krank.',
      translation: 'حالي سيئة. أنا مريض.',
      answer: 'schlecht',
      distractors: ['gut', 'sehr gut'],
      topic: 'how-are-you',
      explanation:
          'الجملة الثانية [[Ich bin krank]] (أنا مريض) تدلّ على أن الحال '
          'سيئة: [[schlecht]].',
    ),
    WordOrderExercise(
      sentence: 'Wie geht es dir?',
      translation: 'كيف حالك؟',
      topic: 'how-are-you',
      explanation:
          'السؤال يبدأ بأداة الاستفهام [[Wie]]، ثم الفعل [[geht]]، ثم '
          '[[es]]، ثم [[dir]].',
    ),
  ],
  words: a0GreetingsWords,
);
