import '../../models/exercise.dart';
import '../../models/lesson.dart';

const a0WQuestions = Lesson(
  id: 'a0-10-w-questions',
  levelCode: 'A0',
  titleArabic: 'الأسئلة البسيطة',
  titleGerman: 'W-Fragen',
  sections: [
    ExplanationSection(
      title: 'أدوات الاستفهام',
      body:
          'أغلب أدوات الاستفهام في الألمانية تبدأ بحرف [[W]]، لذلك تُسمّى '
          '[[W-Fragen]]. وانتبه: [[W]] تُنطق مثل ڤ، و[[wer]] معناها «مَن» '
          'وليس «أين».',
      phrases: [
        Phrase('Wer?', 'مَن؟', hint: 'ڤير'),
        Phrase('Was?', 'ماذا؟ / ما؟', hint: 'ڤاس'),
        Phrase('Wo?', 'أين؟', hint: 'ڤو'),
        Phrase('Woher?', 'من أين؟', hint: 'ڤوهير'),
        Phrase('Wann?', 'متى؟', hint: 'ڤان'),
        Phrase('Wie?', 'كيف؟', hint: 'ڤي'),
        Phrase('Wie viel?', 'كم؟ (للسعر والكمّية)', hint: 'ڤي فيل'),
      ],
    ),
    ExplanationSection(
      title: 'ترتيب الكلمات في السؤال',
      body:
          'الترتيب ثابت: أداة الاستفهام أولاً، ثم الفعل، ثم الفاعل:\n'
          '[[Wo wohnst du?]] = أين + تسكن + أنت؟\n'
          'الفعل يأتي دائماً في المكان الثاني.',
      phrases: [
        Phrase('Wo wohnst du?', 'أين تسكن؟'),
        Phrase('Was machst du?', 'ماذا تفعل؟'),
        Phrase('Wann kommt der Zug?', 'متى يأتي القطار؟'),
      ],
    ),
    ExplanationSection(
      title: 'أسئلة تحتاجها كل يوم',
      body:
          'هذه أسئلة جاهزة للحياة اليومية. وتذكّر أن تقول [[bitte]] (من '
          'فضلك) لتكون مهذّباً.',
      phrases: [
        Phrase('Wie viel kostet das?', 'كم ثمن هذا؟'),
        Phrase('Wie spät ist es?', 'كم الساعة؟'),
        Phrase('Wer ist das?', 'من هذا؟'),
        Phrase('Was ist das?', 'ما هذا؟'),
      ],
    ),
  ],
  examples: [
    Phrase('Wer ist das? – Das ist Herr Klein.', 'من هذا؟ – هذا السيد كلاين.'),
    Phrase('Was ist das? – Das ist ein Buch.', 'ما هذا؟ – هذا كتاب.'),
    Phrase('Wo ist der Bahnhof?', 'أين محطة القطار؟'),
    Phrase('Woher kommt Ali?', 'من أين علي؟'),
    Phrase('Wann beginnt der Kurs?', 'متى تبدأ الدورة؟'),
    Phrase('Wie heißt deine Schwester?', 'ما اسم أختك؟'),
    Phrase('Wie viel kostet der Kaffee?', 'كم ثمن القهوة؟'),
    Phrase(
      'Was lernst du? – Ich lerne Deutsch.',
      'ماذا تتعلّم؟ – أتعلّم الألمانية.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما معنى أداة الاستفهام هذه؟',
      german: 'Wann?',
      answer: 'متى؟',
      distractors: ['أين؟', 'كيف؟'],
    ),
    MultipleChoiceExercise(
      prompt: 'تريد أن تعرف مكان محطة القطار. بماذا تبدأ السؤال؟',
      answer: 'Wo',
      distractors: ['Wer', 'Wann'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: '___ kostet das?',
      translation: 'كم ثمن هذا؟',
      answer: 'Wie viel',
      distractors: ['Wo', 'Wer'],
    ),
    WordOrderExercise(sentence: 'Wo wohnst du?', translation: 'أين تسكن؟'),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما معنى أداة الاستفهام هذه؟',
      german: 'Wer?',
      answer: 'مَن؟',
      distractors: ['أين؟', 'ماذا؟'],
    ),
    FillBlankExercise(
      sentence: '___ kommst du? – Aus Marokko.',
      translation: 'من أين أنت؟ – من المغرب.',
      answer: 'Woher',
      distractors: ['Wann', 'Was'],
    ),
    FillBlankExercise(
      sentence: '___ ist das? – Das ist ein Stift.',
      translation: 'ما هذا؟ – هذا قلم.',
      answer: 'Was',
      distractors: ['Wer', 'Wie'],
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال ترتيبه صحيح؟',
      answer: 'Wann kommt der Bus?',
      distractors: ['Wann der Bus kommt?', 'Der Bus wann kommt?'],
      optionsAreGerman: true,
    ),
    WordOrderExercise(
      sentence: 'Wie heißt deine Mutter?',
      translation: 'ما اسم أمّك؟',
    ),
  ],
);
