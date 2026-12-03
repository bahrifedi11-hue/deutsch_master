import '../../models/exercise.dart';
import '../../models/lesson.dart';

const a0Family = Lesson(
  id: 'a0-07-family',
  levelCode: 'A0',
  titleArabic: 'العائلة',
  titleGerman: 'Die Familie',
  sections: [
    ExplanationSection(
      title: 'أفراد العائلة',
      body:
          'كل اسم في الألمانية يأتي مع أداة: [[der]] للمذكّر، و[[die]] '
          'للمؤنث، و[[das]] للمحايد. احفظ الاسم دائماً مع أداته.',
      phrases: [
        Phrase('der Vater', 'الأب'),
        Phrase('die Mutter', 'الأم'),
        Phrase('die Eltern', 'الوالدان (جمع)'),
        Phrase('der Bruder', 'الأخ'),
        Phrase('die Schwester', 'الأخت'),
        Phrase('der Sohn · die Tochter', 'الابن · البنت'),
        Phrase('das Kind · die Kinder', 'الطفل · الأطفال'),
      ],
    ),
    ExplanationSection(
      title: 'العائلة الكبيرة',
      body: 'كلمة [[Groß]] معناها «كبير»، لذلك الجدّ هو حرفياً «الأب الكبير».',
      phrases: [
        Phrase('der Großvater · der Opa', 'الجدّ · الجدّ (بلطف)'),
        Phrase('die Großmutter · die Oma', 'الجدّة · الجدّة (بلطف)'),
        Phrase('der Onkel · die Tante', 'العمّ أو الخال · العمّة أو الخالة'),
        Phrase('der Mann · die Frau', 'الزوج · الزوجة'),
      ],
    ),
    ExplanationSection(
      title: '[[mein]] و[[meine]]',
      body:
          'لتقول «أبي» أو «أمّي» تستعمل [[mein]] مع المذكّر والمحايد، '
          'و[[meine]] مع المؤنث والجمع:\n'
          '[[mein Vater]]، [[mein Kind]]، [[meine Mutter]]، [[meine Eltern]].\n'
          'ومع [[du]] تقول [[dein]] و[[deine]] بالطريقة نفسها.',
      phrases: [
        Phrase('Das ist mein Bruder.', 'هذا أخي.'),
        Phrase('Das ist meine Schwester.', 'هذه أختي.'),
        Phrase('Hast du Geschwister?', 'هل لديك إخوة وأخوات؟'),
      ],
    ),
  ],
  examples: [
    Phrase('Das ist meine Familie.', 'هذه عائلتي.'),
    Phrase('Mein Vater heißt Omar.', 'اسم أبي عمر.'),
    Phrase('Meine Mutter ist Lehrerin.', 'أمّي معلّمة.'),
    Phrase('Ich habe einen Bruder und eine Schwester.', 'عندي أخ وأخت.'),
    Phrase('Meine Eltern wohnen in Tunis.', 'والداي يسكنان في تونس.'),
    Phrase('Wie heißt dein Sohn?', 'ما اسم ابنك؟'),
    Phrase('Meine Oma ist siebzig Jahre alt.', 'جدّتي عمرها سبعون سنة.'),
    Phrase('Ist das deine Tante?', 'هل هذه عمّتك؟'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الكلمة؟',
      german: 'die Schwester',
      answer: 'الأخت',
      distractors: ['الأم', 'البنت'],
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «الجدّ» بالألمانية؟',
      answer: 'der Großvater',
      distractors: ['der Onkel', 'der Bruder'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: 'Das ist ___ Mutter.',
      translation: 'هذه أمّي.',
      answer: 'meine',
      distractors: ['mein', 'meinen'],
    ),
    WordOrderExercise(sentence: 'Das ist mein Vater.', translation: 'هذا أبي.'),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الكلمة؟',
      german: 'die Eltern',
      answer: 'الوالدان',
      distractors: ['الأطفال', 'الأجداد'],
    ),
    FillBlankExercise(
      sentence: 'Das ist ___ Bruder.',
      translation: 'هذا أخي.',
      answer: 'mein',
      distractors: ['meine', 'dein'],
    ),
    MultipleChoiceExercise(
      prompt: 'ابن أبيك وأمك هو:',
      answer: 'dein Bruder',
      distractors: ['dein Onkel', 'dein Opa'],
      optionsAreGerman: true,
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يسأل هذا الشخص؟',
      german: 'Hast du Geschwister?',
      answer: 'هل لديك إخوة وأخوات؟',
      distractors: ['هل لديك أطفال؟', 'أين تسكن عائلتك؟'],
    ),
    WordOrderExercise(
      sentence: 'Meine Eltern wohnen in Berlin.',
      translation: 'والداي يسكنان في برلين.',
    ),
  ],
);
