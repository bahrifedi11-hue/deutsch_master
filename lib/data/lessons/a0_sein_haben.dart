import '../../models/exercise.dart';
import '../../models/lesson.dart';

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
    ),
    FillBlankExercise(
      sentence: 'Du ___ eine Schwester.',
      translation: 'عندك أخت.',
      answer: 'hast',
      distractors: ['habt', 'bist'],
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Ich habe Hunger.',
      answer: 'أنا جائع.',
      distractors: ['أنا متعب.', 'عندي وقت.'],
    ),
    WordOrderExercise(
      sentence: 'Wir sind in Berlin.',
      translation: 'نحن في برلين.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Er ___ zwanzig Jahre alt.',
      translation: 'عمره عشرون سنة.',
      answer: 'ist',
      distractors: ['hat', 'sind'],
    ),
    FillBlankExercise(
      sentence: 'Wir ___ ein Auto.',
      translation: 'عندنا سيارة.',
      answer: 'haben',
      distractors: ['hat', 'sind'],
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ihr seid nett.',
      distractors: ['Ihr sind nett.', 'Ihr ist nett.'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: '___ du Zeit?',
      translation: 'هل عندك وقت؟',
      answer: 'Hast',
      distractors: ['Bist', 'Habe'],
    ),
    WordOrderExercise(
      sentence: 'Sie hat zwei Kinder.',
      translation: 'عندها طفلان.',
    ),
  ],
);
