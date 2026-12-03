import '../../models/exercise.dart';
import '../../models/lesson.dart';

const a0Colors = Lesson(
  id: 'a0-05-colors',
  levelCode: 'A0',
  titleArabic: 'الألوان',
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
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «أسود» بالألمانية؟',
      answer: 'schwarz',
      distractors: ['weiß', 'braun'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: 'Die Tomate ist ___.',
      translation: 'الطماطم حمراء.',
      answer: 'rot',
      distractors: ['blau', 'lila'],
    ),
    WordOrderExercise(
      sentence: 'Welche Farbe hat das Auto?',
      translation: 'ما لون السيارة؟',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا اللون؟',
      german: 'grau',
      answer: 'رمادي',
      distractors: ['أخضر', 'بنّي'],
    ),
    MultipleChoiceExercise(
      prompt: 'ما لون الثلج عادةً؟',
      answer: 'weiß',
      distractors: ['schwarz', 'rosa'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: 'Der Himmel ist ___.',
      translation: 'السماء زرقاء.',
      answer: 'blau',
      distractors: ['gelb', 'braun'],
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Meine Lieblingsfarbe ist grün.',
      answer: 'لوني المفضّل هو الأخضر.',
      distractors: ['سيارتي خضراء.', 'لا أحبّ اللون الأخضر.'],
    ),
    WordOrderExercise(
      sentence: 'Die Tasche ist schwarz.',
      translation: 'الحقيبة سوداء.',
    ),
  ],
);
