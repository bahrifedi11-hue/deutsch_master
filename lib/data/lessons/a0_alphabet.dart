import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a0_alphabet.dart';

const a0Alphabet = Lesson(
  id: 'a0-01-alphabet',
  levelCode: 'A0',
  titleArabic: 'الحروف والنطق',
  titleGerman: 'Das Alphabet',
  sections: [
    ExplanationSection(
      title: 'حروف لاتينية… وأربعة حروف إضافية',
      body:
          'تُكتب الألمانية بالحروف اللاتينية الستة والعشرين نفسها التي تعرفها، '
          'وتُضاف إليها أربعة حروف خاصة: [[ä]] و[[ö]] و[[ü]] و[[ß]].\n'
          'والخبر الجيد أن الألمانية تُقرأ غالباً كما تُكتب، فإذا تعلّمت قواعد '
          'النطق استطعت قراءة أي كلمة حتى لو لم تعرف معناها.\n'
          'وانتبه: جميع الأسماء في الألمانية تبدأ بحرف كبير، مثل [[das Buch]] '
          '(الكتاب) و[[die Schule]] (المدرسة).',
    ),
    ExplanationSection(
      title: 'حروف تُنطق بخلاف المتوقّع',
      body:
          'تُكتب هذه الحروف كما في الإنجليزية، لكنها تُنطق بطريقة مختلفة. '
          'احفظها من البداية:',
      phrases: [
        Phrase(
          'W  →  Wasser',
          '[[W]] تُنطق ڤ (مثل [[V]] في الإنجليزية): ماء',
          hint: 'ڤاسر',
        ),
        Phrase(
          'V  →  Vater',
          '[[V]] تُنطق في أغلب الكلمات ف: أب',
          hint: 'فاتر',
        ),
        Phrase('J  →  ja', '[[J]] تُنطق ي: نعم', hint: 'يا'),
        Phrase('Z  →  Zeit', '[[Z]] تُنطق تس: وقت', hint: 'تسايت'),
        Phrase(
          'S  →  Sonne',
          '[[S]] قبل حرف العلّة تُنطق ز: شمس',
          hint: 'زونه',
        ),
        Phrase(
          'ß  →  Straße',
          '[[ß]] تُنطق سيناً قوية ([[ss]]): شارع',
          hint: 'شتراسه',
        ),
      ],
    ),
    ExplanationSection(
      title: 'حروف تجتمع في صوت واحد',
      body: 'بعض الحروف إذا اجتمعت أعطت صوتاً واحداً. وهذه أهمّها:',
      phrases: [
        Phrase('sch  →  Schule', '[[sch]] = ش: مدرسة', hint: 'شوله'),
        Phrase('ch  →  Buch', '[[ch]] بعد [[a/o/u]] = خ: كتاب', hint: 'بوخ'),
        Phrase(
          'ch  →  ich',
          '[[ch]] بعد [[e/i]] = صوت خفيف بين الشين والخاء: أنا',
          hint: 'إيش (خفيفة)',
        ),
        Phrase('ei  →  drei', '[[ei]] = آي: ثلاثة', hint: 'دراي'),
        Phrase('ie  →  vier', '[[ie]] = إي طويلة: أربعة', hint: 'فير'),
        Phrase('eu  →  neu', '[[eu]] = أوي: جديد', hint: 'نوي'),
      ],
    ),
    ExplanationSection(
      title: 'الحروف ذات النقطتين: ä ö ü',
      body:
          'النقطتان فوق الحرف (وتُسمّيان [[Umlaut]]) تغيّران صوته:\n'
          '• [[ä]] قريبة من «إي» المفتوحة، كما في [[Mädchen]] (بنت).\n'
          '• [[ö]]: انطق «إي» وأنت تدوّر شفتيك كأنك تقول «أو»، كما في '
          '[[schön]] (جميل).\n'
          '• [[ü]]: انطق «إي» مع تدوير شفتيك بقوة، كما في [[für]] (لأجل).\n'
          'إذا لم تجد النقطتين في لوحة المفاتيح، يمكنك أن تكتب [[ae]] و[[oe]] '
          'و[[ue]].',
    ),
  ],
  examples: [
    Phrase('Wasser', 'ماء', hint: 'ڤاسر'),
    Phrase('Vater', 'أب', hint: 'فاتر'),
    Phrase('ja', 'نعم', hint: 'يا'),
    Phrase('Zeit', 'وقت', hint: 'تسايت'),
    Phrase('Schule', 'مدرسة', hint: 'شوله'),
    Phrase('Buch', 'كتاب', hint: 'بوخ'),
    Phrase('ich', 'أنا', hint: 'إيش'),
    Phrase(
      'eins, zwei, drei, vier',
      'واحد، اثنان، ثلاثة، أربعة',
      hint: 'آينس، تسڤاي، دراي، فير',
    ),
    Phrase('neu', 'جديد', hint: 'نوي'),
    Phrase('schön', 'جميل', hint: 'شون (مع تدوير الشفتين)'),
    Phrase('Straße', 'شارع', hint: 'شتراسه'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'كيف يُنطق الحرف [[W]] في هذه الكلمة؟',
      german: 'Wasser',
      answer: 'ڤ (مثل [[V]] في الإنجليزية)',
      distractors: ['و (مثل [[W]] في الإنجليزية)', 'ب'],
      explanation:
          'الحرف [[W]] في الألمانية يُنطق «ڤ» دائماً: [[Wasser]] تُنطق '
          '«ڤاسَر». أما صوت «و» الإنجليزي فغير موجود في الألمانية.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ مجموعة من الحروف تُنطق «ش»؟',
      answer: 'sch',
      distractors: ['sh', 'ch', 'ss'],
      optionsAreGerman: true,
      explanation:
          'المجموعة [[sch]] تُنطق «ش»: [[Schule]]، [[Fisch]]. أما [[sh]] '
          'فكتابة إنجليزية لا تُستعمل في الكلمات الألمانية، و[[ch]] تُنطق '
          '«خ» أو قريباً من «ش» الخفيفة.',
    ),
    FillBlankExercise(
      sentence: 'eins, zwei, drei, ___',
      translation: 'واحد، اثنان، ثلاثة، أربعة',
      answer: 'vier',
      distractors: ['fier', 'wier'],
      explanation:
          'أربعة تُكتب [[vier]] بحرف [[v]] الذي يُنطق هنا «ف». كلمات كثيرة '
          'تبدأ بـ[[v]] المنطوقة «ف»: [[Vater]]، [[viel]].',
    ),
    WordOrderExercise(
      sentence: 'Das Buch ist neu.',
      translation: 'الكتاب جديد.',
      explanation:
          'في الجملة الخبرية يأتي الفاعل أولاً ثم الفعل: [[Das Buch]] ثم '
          '[[ist]] ثم [[neu]]. ولاحظ أن [[Buch]] تبدأ بحرف كبير لأنها اسم.',
    ),
    TypingExercise(
      prompt: 'اكتب بالألمانية كلمة «شارع» (بدون الأداة). تلميح: فيها [[ß]].',
      answer: 'Straße',
      explanation:
          'تُكتب [[Straße]] بحرف [[ß]] الذي يُنطق «س» قوية. وإذا لم تجد '
          '[[ß]] على لوحة المفاتيح فاكتب [[ss]]: [[Strasse]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'الحرف [[ß]] يُنطق مثل:',
      answer: 'سين قوية ([[ss]])',
      distractors: ['ب', 'ز'],
      topic: 'consonants',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُنطق [[ei]] في هذه الكلمة؟',
      german: 'drei',
      answer: 'آي',
      distractors: ['إي طويلة', 'أوي'],
      topic: 'vowel-pairs',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُنطق [[ie]] في هذه الكلمة؟',
      german: 'vier',
      answer: 'إي طويلة',
      distractors: ['آي', 'إيه'],
      topic: 'vowel-pairs',
    ),
    MultipleChoiceExercise(
      prompt: 'تبدأ كلمة [[Zeit]] بصوت:',
      answer: 'تس',
      distractors: ['ز', 'س'],
      topic: 'consonants',
    ),
    FillBlankExercise(
      sentence: 'Ich gehe in die ___.',
      translation: 'أذهب إلى المدرسة.',
      answer: 'Schule',
      distractors: ['Shule', 'Szule'],
      topic: 'sch-ch',
    ),
  ],
  support: [
    // ── الحروف الساكنة: W، V، J، Z، ß ──
    MultipleChoiceExercise(
      prompt: 'كيف يُنطق الحرف [[V]] في هذه الكلمة؟',
      german: 'Vater',
      answer: 'ف',
      distractors: ['ڤ', 'و'],
      topic: 'consonants',
      explanation:
          'الحرف [[V]] في أغلب الكلمات الألمانية يُنطق «ف»: [[Vater]] (أب)، '
          '[[vier]] (أربعة).',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف يُنطق الحرف [[J]] في هذه الكلمة؟',
      german: 'Januar',
      answer: 'ي',
      distractors: ['ج', 'خ'],
      topic: 'consonants',
      explanation: 'الحرف [[J]] يُنطق «ي»: [[ja]] (نعم)، [[Januar]] (يناير).',
    ),
    MultipleChoiceExercise(
      prompt: 'بأيّ صوت تبدأ كلمة [[Zug]] (قطار)؟',
      answer: 'تس',
      distractors: ['ز', 'ص'],
      topic: 'consonants',
      explanation:
          'الحرف [[Z]] يُنطق دائماً «تس»: [[Zug]]، [[zehn]]، [[Zeit]]. '
          'وصوت «ز» العربي يكتبه الألمان غالباً بحرف [[s]] قبل حرف علّة: '
          '[[Sonne]].',
    ),
    FillBlankExercise(
      sentence: 'Ich trinke ___.',
      translation: 'أشرب الماء.',
      answer: 'Wasser',
      distractors: ['Vasser', 'Waser'],
      topic: 'consonants',
      explanation:
          'تُكتب [[Wasser]] بحرف [[W]] (يُنطق «ڤ») وبحرفي [[ss]] بعد حرف '
          'العلّة القصير [[a]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة لكلمة «كبير»؟',
      answer: 'groß',
      distractors: ['gros', 'grohs'],
      optionsAreGerman: true,
      topic: 'consonants',
      explanation:
          'تُكتب [[groß]] بحرف [[ß]] بعد حرف العلّة الطويل [[o]]. والحرف '
          '[[ß]] يُنطق «س» قوية.',
    ),
    // ── الحروف المزدوجة: ei، ie، eu، au ──
    MultipleChoiceExercise(
      prompt: 'كيف تُنطق [[ei]] في هذه الكلمة؟',
      german: 'nein',
      answer: 'آي',
      distractors: ['إي طويلة', 'إيه'],
      topic: 'vowel-pairs',
      explanation:
          'المجموعة [[ei]] تُنطق دائماً «آي»: [[nein]] (لا)، [[drei]]، '
          '[[mein]]. لا تخلط بينها وبين [[ie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُنطق [[ie]] في هذه الكلمة؟',
      german: 'Liebe',
      answer: 'إي طويلة',
      distractors: ['آي', 'أوي'],
      topic: 'vowel-pairs',
      explanation:
          'المجموعة [[ie]] تُنطق «إي» طويلة: [[Liebe]] (حبّ)، [[vier]]، '
          '[[sie]]. القاعدة: الحرف الثاني هو الذي يُسمع، [[ie]] = «إي» '
          'و[[ei]] = «آي».',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُنطق [[eu]] في هذه الكلمة؟',
      german: 'neu',
      answer: 'أوي',
      distractors: ['إيو', 'آي'],
      topic: 'vowel-pairs',
      explanation:
          'المجموعة [[eu]] تُنطق «أوي»: [[neu]] (جديد)، [[heute]] (اليوم)، '
          '[[Euro]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُنطق [[au]] في هذه الكلمة؟',
      german: 'Haus',
      answer: 'آو',
      distractors: ['أو قصيرة', 'إي'],
      topic: 'vowel-pairs',
      explanation:
          'المجموعة [[au]] تُنطق «آو»: [[Haus]] (بيت)، [[Frau]] (امرأة)، '
          '[[auch]] (أيضاً).',
    ),
    FillBlankExercise(
      sentence: 'Ich habe ___ Kinder.',
      translation: 'عندي ثلاثة أطفال.',
      answer: 'drei',
      distractors: ['drie', 'drai'],
      topic: 'vowel-pairs',
      explanation:
          'ثلاثة تُكتب [[drei]] بـ[[ei]] وتُنطق «دْراي». أما [[drie]] '
          'و[[drai]] فكتابة خاطئة.',
    ),
    // ── sch وch وsp/st ──
    MultipleChoiceExercise(
      prompt: 'كيف تُنطق [[sch]] في هذه الكلمة؟',
      german: 'Fisch',
      answer: 'ش',
      distractors: ['سخ', 'س'],
      topic: 'sch-ch',
      explanation:
          'المجموعة [[sch]] تُنطق «ش» في أي موضع من الكلمة: [[Fisch]] '
          '(سمكة)، [[Schule]] (مدرسة).',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُنطق [[ch]] في هذه الكلمة؟',
      german: 'Buch',
      answer: 'خ',
      distractors: ['ش', 'ك'],
      topic: 'sch-ch',
      explanation:
          'بعد [[a]] و[[o]] و[[u]] و[[au]] تُنطق [[ch]] «خ»: [[Buch]]، '
          '[[acht]]، [[auch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'بأيّ صوت تبدأ كلمة [[Sport]]؟',
      answer: 'شْب',
      distractors: ['سْب', 'صْب'],
      topic: 'sch-ch',
      explanation:
          'في أول الكلمة تُنطق [[sp]] «شْب» و[[st]] «شْت»: [[Sport]]، '
          '[[Stadt]]، [[Straße]].',
    ),
    FillBlankExercise(
      sentence: 'Wir gehen in die ___.',
      translation: 'نذهب إلى المدرسة.',
      answer: 'Schule',
      distractors: ['Shule', 'Schuhle'],
      topic: 'sch-ch',
      explanation:
          'المدرسة [[Schule]] تُكتب بـ[[sch]] للصوت «ش». والمجموعة [[sh]] '
          'لا تُستعمل في الألمانية.',
    ),
    WordOrderExercise(
      sentence: 'Der Fisch ist frisch.',
      translation: 'السمكة طازجة.',
      topic: 'sch-ch',
      explanation:
          'الفاعل [[Der Fisch]] ثم الفعل [[ist]] ثم الصفة [[frisch]]. وفي '
          'الكلمتين [[Fisch]] و[[frisch]] تُنطق [[sch]] «ش».',
    ),
  ],
  words: a0AlphabetWords,
);
