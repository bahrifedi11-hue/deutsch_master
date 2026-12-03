import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a0_numbers.dart';

const a0Numbers = Lesson(
  id: 'a0-04-numbers',
  levelCode: 'A0',
  titleArabic: 'الأرقام من 0 إلى 20',
  titleGerman: 'Zahlen 0–20',
  sections: [
    ExplanationSection(
      title: 'من 0 إلى 10',
      body:
          'هذه أرقام تستعملها كل يوم: في الهاتف والسعر والعمر والوقت. '
          'احفظها جيداً، فكل الأرقام الأخرى تُبنى عليها.',
      phrases: [
        Phrase('0 · null', 'صفر', hint: 'نول'),
        Phrase('1 · eins', 'واحد', hint: 'آينس'),
        Phrase('2 · zwei', 'اثنان', hint: 'تسفاي'),
        Phrase('3 · drei', 'ثلاثة', hint: 'دراي'),
        Phrase('4 · vier', 'أربعة', hint: 'فير'),
        Phrase('5 · fünf', 'خمسة', hint: 'فونف'),
        Phrase('6 · sechs', 'ستة', hint: 'زكس'),
        Phrase('7 · sieben', 'سبعة', hint: 'زيبن'),
        Phrase('8 · acht', 'ثمانية', hint: 'آخت'),
        Phrase('9 · neun', 'تسعة', hint: 'نوين'),
        Phrase('10 · zehn', 'عشرة', hint: 'تسين'),
      ],
    ),
    ExplanationSection(
      title: 'من 11 إلى 20',
      body:
          'الرقمان 11 و12 لهما اسمان خاصّان. ومن 13 إلى 19 تضع الرقم الصغير '
          'أولاً ثم [[zehn]]، مثل [[drei + zehn = dreizehn]].\n'
          'انتبه إلى ثلاثة أرقام تتغيّر قليلاً: [[sechzehn]] (دون s)، '
          'و[[siebzehn]] (دون en)، و[[zwanzig]] للعشرين.',
      phrases: [
        Phrase('11 · elf', 'أحد عشر', hint: 'إلف'),
        Phrase('12 · zwölf', 'اثنا عشر', hint: 'تسفولف'),
        Phrase('13 · dreizehn', 'ثلاثة عشر'),
        Phrase('14 · vierzehn', 'أربعة عشر'),
        Phrase('15 · fünfzehn', 'خمسة عشر'),
        Phrase('16 · sechzehn', 'ستة عشر'),
        Phrase('17 · siebzehn', 'سبعة عشر'),
        Phrase('18 · achtzehn', 'ثمانية عشر'),
        Phrase('19 · neunzehn', 'تسعة عشر'),
        Phrase('20 · zwanzig', 'عشرون', hint: 'تسفانتسيش'),
      ],
    ),
    ExplanationSection(
      title: 'كم عمرك؟ وما رقم هاتفك؟',
      body:
          'لتسأل عن العمر تقول [[Wie alt bist du?]]، وتُجيب [[Ich bin … Jahre '
          'alt.]]\n'
          'وأرقام الهاتف تُقرأ رقماً رقماً عادةً. وكثير من الألمان يقولون '
          '[[zwo]] بدل [[zwei]] في الهاتف، حتى لا تختلط بـ[[drei]].',
      phrases: [
        Phrase('Wie alt bist du?', 'كم عمرك؟'),
        Phrase('Ich bin zwanzig Jahre alt.', 'عمري عشرون سنة.'),
        Phrase('Wie ist deine Telefonnummer?', 'ما رقم هاتفك؟'),
        Phrase('null, eins, sieben, vier …', 'صفر، واحد، سبعة، أربعة …'),
      ],
    ),
  ],
  examples: [
    Phrase('Ich bin achtzehn Jahre alt.', 'عمري ثماني عشرة سنة.'),
    Phrase('Mein Bruder ist zwölf.', 'أخي عمره اثنتا عشرة سنة.'),
    Phrase('Das kostet fünf Euro.', 'هذا ثمنه خمسة يوروهات.'),
    Phrase('Ich habe zwei Kinder.', 'عندي طفلان.'),
    Phrase('Zimmer elf, bitte.', 'الغرفة رقم أحد عشر، من فضلك.'),
    Phrase('Der Bus Nummer sieben kommt.', 'الحافلة رقم سبعة قادمة.'),
    Phrase('Wie alt ist Lara? – Sie ist sechzehn.', 'كم عمر لارا؟ – ستة عشر.'),
    Phrase('Zehn plus zehn ist zwanzig.', 'عشرة زائد عشرة يساوي عشرين.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'fünfzehn',
      answer: '15',
      distractors: ['50', '5'],
      explanation:
          '[[fünfzehn]] = [[fünf]] (5) + [[zehn]] (10) = 15. من 13 إلى 19 '
          'نقول الآحاد أولاً ثم [[zehn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تكتب الرقم 7 بالألمانية؟',
      answer: 'sieben',
      distractors: ['siebzehn', 'sechs'],
      optionsAreGerman: true,
      explanation: '7 = [[sieben]]. أما [[siebzehn]] فهي 17، و[[sechs]] هي 6.',
    ),
    FillBlankExercise(
      sentence: 'eins, zwei, drei, vier, ___',
      translation: 'واحد، اثنان، ثلاثة، أربعة، خمسة',
      answer: 'fünf',
      distractors: ['acht', 'elf'],
      explanation:
          'بعد [[vier]] (4) يأتي [[fünf]] (5). لاحظ الحرف [[ü]] في [[fünf]].',
    ),
    WordOrderExercise(
      sentence: 'Ich bin zwanzig Jahre alt.',
      translation: 'عمري عشرون سنة.',
      explanation:
          'العمر بالألمانية: [[Ich bin]] + العدد + [[Jahre alt]]. نستعمل '
          '[[sein]] (أكون) وليس «عندي».',
    ),
    TypingExercise(
      prompt: 'اكتب الرقم 3 بالألمانية.',
      answer: 'drei',
      explanation: '3 = [[drei]]، وتُنطق «دْراي» لأن [[ei]] تُنطق «آي».',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'zwölf',
      answer: '12',
      distractors: ['2', '20'],
      topic: 'teens',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة للرقم 16؟',
      answer: 'sechzehn',
      distractors: ['sechszehn', 'sechzig'],
      optionsAreGerman: true,
      topic: 'teens',
    ),
    FillBlankExercise(
      sentence: 'zehn, elf, ___, dreizehn',
      translation: 'عشرة، أحد عشر، اثنا عشر، ثلاثة عشر',
      answer: 'zwölf',
      distractors: ['zwei', 'zwanzig'],
      topic: 'teens',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يسأل هذا الشخص؟',
      german: 'Wie alt bist du?',
      answer: 'كم عمرك؟',
      distractors: ['ما رقم هاتفك؟', 'كم الساعة؟'],
      topic: 'age-phone',
    ),
    WordOrderExercise(
      sentence: 'Das kostet neun Euro.',
      translation: 'هذا ثمنه تسعة يوروهات.',
      topic: 'zero-ten',
    ),
  ],
  support: [
    // ── من 0 إلى 10 ──
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'acht',
      answer: '8',
      distractors: ['18', '6'],
      topic: 'zero-ten',
      explanation: '[[acht]] = 8. أما 18 فهي [[achtzehn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تكتب 0 بالألمانية؟',
      answer: 'null',
      distractors: ['nul', 'nein'],
      optionsAreGerman: true,
      topic: 'zero-ten',
      explanation: '0 = [[null]] بحرفي [[l]]. أما [[nein]] فتعني «لا».',
    ),
    FillBlankExercise(
      sentence: 'sechs, sieben, ___, neun',
      translation: 'ستة، سبعة، ثمانية، تسعة',
      answer: 'acht',
      distractors: ['zehn', 'elf'],
      topic: 'zero-ten',
      explanation: 'بين [[sieben]] (7) و[[neun]] (9) يأتي [[acht]] (8).',
    ),
    FillBlankExercise(
      sentence: 'Ich habe ___ Brüder.',
      translation: 'عندي أخَوان.',
      answer: 'zwei',
      distractors: ['drei', 'zwölf'],
      topic: 'zero-ten',
      explanation: 'أخَوان = اثنان = [[zwei]]. أما [[zwölf]] فهي 12.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'neun',
      answer: '9',
      distractors: ['19', '90'],
      topic: 'zero-ten',
      explanation: '[[neun]] = 9، وتُنطق «نوين» لأن [[eu]] تُنطق «أوي».',
    ),
    // ── من 11 إلى 20 ──
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'dreizehn',
      answer: '13',
      distractors: ['30', '3'],
      topic: 'teens',
      explanation: '[[dreizehn]] = [[drei]] (3) + [[zehn]] (10) = 13.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة للرقم 17؟',
      answer: 'siebzehn',
      distractors: ['siebenzehn', 'siebzig'],
      optionsAreGerman: true,
      topic: 'teens',
      explanation:
          'في 17 نحذف [[-en]] من [[sieben]]: [[siebzehn]]. وكذلك في 16 نحذف '
          '[[s]] من [[sechs]]: [[sechzehn]]. أما [[siebzig]] فهي 70.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تكتب 11 بالألمانية؟',
      answer: 'elf',
      distractors: ['einszehn', 'zwölf'],
      optionsAreGerman: true,
      topic: 'teens',
      explanation:
          'العددان 11 و12 لهما اسمان خاصّان: [[elf]] و[[zwölf]]، ولا يُبنيان '
          'مع [[zehn]].',
    ),
    FillBlankExercise(
      sentence: 'achtzehn, neunzehn, ___',
      translation: 'ثمانية عشر، تسعة عشر، عشرون',
      answer: 'zwanzig',
      distractors: ['zehnzehn', 'zweizig'],
      topic: 'teens',
      explanation: '20 = [[zwanzig]]، وتأتي بعد [[neunzehn]] (19).',
    ),
    FillBlankExercise(
      sentence: 'Er ist ___ Jahre alt.',
      translation: 'عمره أربعة عشر عاماً.',
      answer: 'vierzehn',
      distractors: ['vierzig', 'vier'],
      topic: 'teens',
      explanation:
          '14 = [[vier]] + [[zehn]] = [[vierzehn]]. أما [[vierzig]] فهي 40.',
    ),
    // ── العمر ورقم الهاتف ──
    MultipleChoiceExercise(
      prompt: 'كيف تسأل صديقك عن عمره؟',
      answer: 'Wie alt bist du?',
      distractors: ['Wie viel bist du?', 'Wie alt hast du?'],
      optionsAreGerman: true,
      topic: 'age-phone',
      explanation:
          'السؤال عن العمر: [[Wie alt bist du?]] بالفعل [[sein]]، وليس '
          '[[haben]].',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ neunzehn Jahre alt.',
      translation: 'عمري تسعة عشر عاماً.',
      answer: 'bin',
      distractors: ['habe', 'heiße'],
      topic: 'age-phone',
      explanation:
          'العمر في الألمانية مع [[sein]]: [[Ich bin … Jahre alt]]، وليس مع '
          '[[haben]] كما نقول في العربية «عندي».',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا السؤال؟',
      german: 'Wie ist deine Telefonnummer?',
      answer: 'ما رقم هاتفك؟',
      distractors: ['كم عمرك؟', 'ما عنوانك؟'],
      topic: 'age-phone',
      explanation:
          '[[die Telefonnummer]] = رقم الهاتف. ونقرأ الرقم عادةً رقماً '
          'رقماً: [[null, eins, sieben …]]',
    ),
    WordOrderExercise(
      sentence: 'Meine Tochter ist acht Jahre alt.',
      translation: 'ابنتي عمرها ثماني سنوات.',
      topic: 'age-phone',
      explanation:
          'الفاعل [[Meine Tochter]] ثم [[ist]] ثم العدد ثم [[Jahre alt]].',
    ),
    WordOrderExercise(
      sentence: 'Wie alt sind Sie?',
      translation: 'كم عمر حضرتك؟',
      topic: 'age-phone',
      explanation:
          '[[Wie alt]] في البداية، ثم الفعل [[sind]] (مع [[Sie]])، ثم '
          '[[Sie]].',
    ),
  ],
  words: a0NumbersWords,
);
