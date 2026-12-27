import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a0_w_questions.dart';

const a0WQuestions = Lesson(
  id: 'a0-10-w-questions',
  levelCode: 'A0',
  title: 'الأسئلة البسيطة',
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
          'هذه أسئلة نحتاج إليها في الحياة اليومية. وتذكّر أن تقول [[bitte]] (من '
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
      explanation:
          '[[Wann?]] = متى؟ للسؤال عن الزمن. و[[Wo?]] = أين؟ و[[Wie?]] = كيف؟',
    ),
    MultipleChoiceExercise(
      prompt: 'تريد أن تعرف مكان محطة القطار. بماذا تبدأ السؤال؟',
      answer: 'Wo',
      distractors: ['Wer', 'Wann'],
      optionsAreGerman: true,
      explanation:
          'للسؤال عن المكان نستعمل [[Wo]]: [[Wo ist der Bahnhof?]] أما '
          '[[Wer]] فمعناها «مَن»، و[[Wann]] «متى».',
    ),
    FillBlankExercise(
      sentence: '___ kostet das?',
      translation: 'كم ثمن هذا؟',
      answer: 'Wie viel',
      distractors: ['Wo', 'Wer'],
      explanation:
          'للسؤال عن الثمن أو الكمية نستعمل [[Wie viel]]: [[Wie viel kostet '
          'das?]] وهي كلمتان منفصلتان.',
    ),
    WordOrderExercise(
      sentence: 'Wo wohnst du?',
      translation: 'أين تسكن؟',
      explanation:
          'في سؤال [[W]]: أداة الاستفهام أولاً، ثم الفعل، ثم الفاعل: [[Wo]] '
          '+ [[wohnst]] + [[du]].',
    ),
    TypingExercise(
      prompt:
          'اكتب أداة الاستفهام: [[___ ist das? – Das ist mein Bruder.]] '
          '(مَن هذا؟)',
      answer: 'Wer',
      explanation:
          'للسؤال عن شخص نستعمل [[Wer]] (مَن). وللسؤال عن شيء نستعمل [[Was]] '
          '(ماذا / ما).',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما معنى أداة الاستفهام هذه؟',
      german: 'Wer?',
      answer: 'مَن؟',
      distractors: ['أين؟', 'ماذا؟'],
      topic: 'w-words',
    ),
    FillBlankExercise(
      sentence: '___ kommst du? – Aus Marokko.',
      translation: 'من أين أنت؟ – من المغرب.',
      answer: 'Woher',
      distractors: ['Wann', 'Was'],
      topic: 'w-words',
    ),
    FillBlankExercise(
      sentence: '___ ist das? – Das ist ein Stift.',
      translation: 'ما هذا؟ – هذا قلم.',
      answer: 'Was',
      distractors: ['Wer', 'Wie'],
      topic: 'w-words',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال ترتيبه صحيح؟',
      answer: 'Wann kommt der Bus?',
      distractors: ['Wann der Bus kommt?', 'Der Bus wann kommt?'],
      optionsAreGerman: true,
      topic: 'word-order',
    ),
    WordOrderExercise(
      sentence: 'Wie heißt deine Mutter?',
      translation: 'ما اسم أمّك؟',
      topic: 'word-order',
    ),
  ],
  support: [
    // ── أدوات الاستفهام ──
    MultipleChoiceExercise(
      prompt: 'ما معنى أداة الاستفهام هذه؟',
      german: 'Warum?',
      answer: 'لماذا؟',
      distractors: ['متى؟', 'كم؟'],
      topic: 'w-words',
      explanation: '[[Warum?]] = لماذا؟ ونجيب غالباً بـ[[weil]] (لأن).',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى أداة الاستفهام هذه؟',
      german: 'Wohin?',
      answer: 'إلى أين؟',
      distractors: ['من أين؟', 'أين؟'],
      topic: 'w-words',
      explanation:
          'ثلاث أدوات للمكان: [[Wo?]] = أين؟ [[Woher?]] = من أين؟ [[Wohin?]] '
          '= إلى أين؟',
    ),
    FillBlankExercise(
      sentence: '___ heißt du? – Ich heiße Sami.',
      translation: 'ما اسمك؟ – اسمي سامي.',
      answer: 'Wie',
      distractors: ['Was', 'Wer'],
      topic: 'w-words',
      explanation:
          'نسأل عن الاسم بـ[[Wie]]: [[Wie heißt du?]] (حرفياً: كيف تُسمّى؟)، '
          'وليس بـ[[Was]].',
    ),
    FillBlankExercise(
      sentence: '___ machst du? – Ich lerne.',
      translation: 'ماذا تفعل؟ – أتعلّم.',
      answer: 'Was',
      distractors: ['Wer', 'Wo'],
      topic: 'w-words',
      explanation: '[[Was]] = ماذا، للسؤال عن شيء أو عن فعل.',
    ),
    FillBlankExercise(
      sentence: '___ gehst du? – Nach Hause.',
      translation: 'إلى أين تذهب؟ – إلى البيت.',
      answer: 'Wohin',
      distractors: ['Woher', 'Wo'],
      topic: 'w-words',
      explanation:
          'الجواب [[Nach Hause]] (إلى البيت) يدلّ على اتجاه، فالسؤال '
          'بـ[[Wohin]].',
    ),
    FillBlankExercise(
      sentence: '___ ist der Kurs? – Am Montag.',
      translation: 'متى الدورة؟ – يوم الاثنين.',
      answer: 'Wann',
      distractors: ['Wo', 'Wie'],
      topic: 'w-words',
      explanation: 'الجواب زمن ([[Am Montag]])، فالسؤال بـ[[Wann]] (متى).',
    ),
    // ── ترتيب الكلمات ──
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال ترتيبه صحيح؟',
      answer: 'Wo wohnt deine Familie?',
      distractors: ['Wo deine Familie wohnt?', 'Deine Familie wo wohnt?'],
      optionsAreGerman: true,
      topic: 'word-order',
      explanation:
          'في سؤال [[W]] يأتي الفعل مباشرة بعد أداة الاستفهام: [[Wo wohnt '
          '…?]]',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال ترتيبه صحيح؟',
      answer: 'Was trinkst du?',
      distractors: ['Was du trinkst?', 'Du was trinkst?'],
      optionsAreGerman: true,
      topic: 'word-order',
      explanation:
          'الترتيب: أداة الاستفهام [[Was]]، ثم الفعل [[trinkst]]، ثم الفاعل '
          '[[du]].',
    ),
    WordOrderExercise(
      sentence: 'Woher kommt dein Lehrer?',
      translation: 'من أين معلّمك؟',
      topic: 'word-order',
      explanation: '[[Woher]] ثم الفعل [[kommt]] ثم الفاعل [[dein Lehrer]].',
    ),
    WordOrderExercise(
      sentence: 'Wann beginnt der Film?',
      translation: 'متى يبدأ الفيلم؟',
      topic: 'word-order',
      explanation: '[[Wann]] ثم الفعل [[beginnt]] ثم الفاعل [[der Film]].',
    ),
    WordOrderExercise(
      sentence: 'Wie alt ist deine Schwester?',
      translation: 'كم عمر أختك؟',
      topic: 'word-order',
      explanation:
          '[[Wie alt]] تُعامل كأداة استفهام واحدة، ثم الفعل [[ist]]، ثم '
          'الفاعل.',
    ),
    // ── أسئلة يومية ──
    MultipleChoiceExercise(
      prompt: 'كيف تسأل عن ثمن شيء؟',
      answer: 'Wie viel kostet das?',
      distractors: ['Wie alt ist das?', 'Wo kostet das?'],
      optionsAreGerman: true,
      topic: 'daily-questions',
      explanation: 'للثمن نقول: [[Wie viel kostet …?]] (كم يكلّف…؟).',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا السؤال؟',
      german: 'Wie spät ist es?',
      answer: 'كم الساعة؟',
      distractors: ['متى تأتي؟', 'كم عمرك؟'],
      topic: 'daily-questions',
      explanation:
          '[[wie]] + صفة تسأل عن الدرجة، و[[spät]] تعني «متأخّر». حرفياً: كم '
          'تأخّر الوقت؟ أي: كم الساعة؟ [[Wie spät ist es?]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا السؤال؟',
      german: 'Was ist das?',
      answer: 'ما هذا؟',
      distractors: ['مَن هذا؟', 'أين هذا؟'],
      topic: 'daily-questions',
      explanation: '[[Was ist das?]] للأشياء، و[[Wer ist das?]] للأشخاص.',
    ),
    FillBlankExercise(
      sentence: 'Entschuldigung, ___ ist die Toilette?',
      translation: 'عذراً، أين الحمّام؟',
      answer: 'wo',
      distractors: ['wer', 'wann'],
      topic: 'daily-questions',
      explanation:
          'للسؤال عن مكان نستعمل [[wo]]. وبعد الفاصلة تُكتب بحرف صغير.',
    ),
  ],
  words: a0WQuestionsWords,
);
