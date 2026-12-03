import '../../models/exercise.dart';
import '../../models/lesson.dart';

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
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تكتب الرقم 7 بالألمانية؟',
      answer: 'sieben',
      distractors: ['siebzehn', 'sechs'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: 'eins, zwei, drei, vier, ___',
      translation: 'واحد، اثنان، ثلاثة، أربعة، خمسة',
      answer: 'fünf',
      distractors: ['acht', 'elf'],
    ),
    WordOrderExercise(
      sentence: 'Ich bin zwanzig Jahre alt.',
      translation: 'عمري عشرون سنة.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما الرقم؟',
      german: 'zwölf',
      answer: '12',
      distractors: ['2', '20'],
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة للرقم 16؟',
      answer: 'sechzehn',
      distractors: ['sechszehn', 'sechzig'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: 'zehn, elf, ___, dreizehn',
      translation: 'عشرة، أحد عشر، اثنا عشر، ثلاثة عشر',
      answer: 'zwölf',
      distractors: ['zwei', 'zwanzig'],
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يسأل هذا الشخص؟',
      german: 'Wie alt bist du?',
      answer: 'كم عمرك؟',
      distractors: ['ما رقم هاتفك؟', 'كم الساعة؟'],
    ),
    WordOrderExercise(
      sentence: 'Das kostet neun Euro.',
      translation: 'هذا ثمنه تسعة يوروهات.',
    ),
  ],
);
