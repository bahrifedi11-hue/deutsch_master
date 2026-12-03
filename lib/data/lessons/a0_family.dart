import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a0_family.dart';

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
      explanation:
          '[[die Schwester]] = الأخت، و[[der Bruder]] = الأخ. أما [[die '
          'Mutter]] فهي الأم، و[[die Tochter]] الابنة.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «الجدّ» بالألمانية؟',
      answer: 'der Großvater',
      distractors: ['der Onkel', 'der Bruder'],
      optionsAreGerman: true,
      explanation:
          'الجدّ = [[der Großvater]] ([[groß]] = كبير + [[Vater]] = أب)، وفي '
          'الكلام اليومي [[der Opa]]. أما [[der Onkel]] فهو العمّ أو الخال.',
    ),
    FillBlankExercise(
      sentence: 'Das ist ___ Mutter.',
      translation: 'هذه أمّي.',
      answer: 'meine',
      distractors: ['mein', 'meinen'],
      explanation:
          '[[Mutter]] اسم مؤنّث ([[die Mutter]])، لذلك نقول [[meine]] '
          'بـ[[-e]]. ومع المذكّر نقول [[mein]]: [[mein Vater]].',
    ),
    WordOrderExercise(
      sentence: 'Das ist mein Vater.',
      translation: 'هذا أبي.',
      explanation:
          '[[Das ist …]] = هذا / هذه … . و[[Vater]] مذكّر ([[der Vater]])، '
          'لذلك [[mein]] بدون [[-e]].',
    ),
    TypingExercise(
      prompt: 'اكتب بالألمانية (بدون الأداة): «الأم»',
      answer: 'Mutter',
      explanation:
          'الأم = [[die Mutter]]، وتُكتب بحرف كبير لأنها اسم، وبحرفي [[tt]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الكلمة؟',
      german: 'die Eltern',
      answer: 'الوالدان',
      distractors: ['الأطفال', 'الأجداد'],
      topic: 'members',
    ),
    FillBlankExercise(
      sentence: 'Das ist ___ Bruder.',
      translation: 'هذا أخي.',
      answer: 'mein',
      distractors: ['meine', 'dein'],
      topic: 'mein-meine',
    ),
    MultipleChoiceExercise(
      prompt: 'ابن أبيك وأمك هو:',
      answer: 'dein Bruder',
      distractors: ['dein Onkel', 'dein Opa'],
      optionsAreGerman: true,
      topic: 'members',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يسأل هذا الشخص؟',
      german: 'Hast du Geschwister?',
      answer: 'هل لديك إخوة وأخوات؟',
      distractors: ['هل لديك أطفال؟', 'أين تسكن عائلتك؟'],
      topic: 'members',
    ),
    WordOrderExercise(
      sentence: 'Meine Eltern wohnen in Berlin.',
      translation: 'والداي يسكنان في برلين.',
      topic: 'mein-meine',
    ),
  ],
  support: [
    // ── أفراد العائلة ──
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الكلمة؟',
      german: 'der Sohn',
      answer: 'الابن',
      distractors: ['الأخ', 'الجدّ'],
      topic: 'members',
      explanation:
          '[[der Sohn]] = الابن، و[[die Tochter]] = الابنة. ومعاً: [[die '
          'Kinder]] (الأطفال).',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «الأب» بالألمانية؟',
      answer: 'der Vater',
      distractors: ['die Mutter', 'der Onkel'],
      optionsAreGerman: true,
      topic: 'members',
      explanation:
          'الأب = [[der Vater]]، والأم = [[die Mutter]]، ومعاً: [[die '
          'Eltern]] (الوالدان).',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الكلمة؟',
      german: 'die Geschwister',
      answer: 'الإخوة والأخوات',
      distractors: ['الأبناء', 'الأقارب'],
      topic: 'members',
      explanation:
          '[[die Geschwister]] كلمة واحدة للإخوة والأخوات معاً، والسؤال: '
          '[[Hast du Geschwister?]]',
    ),
    FillBlankExercise(
      sentence: 'Mein Vater und meine Mutter sind meine ___.',
      translation: 'أبي وأمّي هما والداي.',
      answer: 'Eltern',
      distractors: ['Kinder', 'Geschwister'],
      topic: 'members',
      explanation:
          'الأب والأم معاً = [[die Eltern]]، وهي كلمة تأتي بصيغة الجمع '
          'دائماً.',
    ),
    MultipleChoiceExercise(
      prompt: 'بنت أبيك وأمك هي:',
      answer: 'deine Schwester',
      distractors: ['deine Tante', 'deine Oma'],
      optionsAreGerman: true,
      topic: 'members',
      explanation:
          'بنت الوالدين هي الأخت = [[die Schwester]]. أما [[die Tante]] فهي '
          'العمّة أو الخالة، و[[die Oma]] الجدّة.',
    ),
    // ── العائلة الكبيرة ──
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الكلمة؟',
      german: 'die Tante',
      answer: 'العمّة / الخالة',
      distractors: ['الجدّة', 'الأخت'],
      topic: 'extended',
      explanation:
          '[[die Tante]] = العمّة أو الخالة، و[[der Onkel]] = العمّ أو الخال. '
          'الألمانية لا تفرّق بين جهة الأب وجهة الأم.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «الجدّة» بالألمانية؟',
      answer: 'die Großmutter',
      distractors: ['der Großmutter', 'die Mutter'],
      optionsAreGerman: true,
      topic: 'extended',
      explanation:
          'الجدّة = [[die Großmutter]] (أو [[die Oma]]). والأداة [[die]] لأن '
          '[[Mutter]] مؤنّثة.',
    ),
    FillBlankExercise(
      sentence: 'Der Bruder von meinem Vater ist mein ___.',
      translation: 'أخو أبي هو عمّي.',
      answer: 'Onkel',
      distractors: ['Opa', 'Sohn'],
      topic: 'extended',
      explanation: 'أخو الأب أو الأم = [[der Onkel]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الكلمة؟',
      german: 'die Großeltern',
      answer: 'الأجداد',
      distractors: ['الوالدان', 'الأعمام'],
      topic: 'extended',
      explanation:
          '[[die Großeltern]] = الجدّ والجدّة معاً ([[groß]] + [[Eltern]]).',
    ),
    // ── mein وmeine ──
    FillBlankExercise(
      sentence: 'Das ist ___ Schwester.',
      translation: 'هذه أختي.',
      answer: 'meine',
      distractors: ['mein', 'meiner'],
      topic: 'mein-meine',
      explanation: '[[Schwester]] مؤنّثة ([[die]])، لذلك [[meine]].',
    ),
    FillBlankExercise(
      sentence: 'Das ist ___ Opa.',
      translation: 'هذا جدّي.',
      answer: 'mein',
      distractors: ['meine', 'meinen'],
      topic: 'mein-meine',
      explanation: '[[Opa]] مذكّر ([[der Opa]])، لذلك [[mein]] بدون [[-e]].',
    ),
    FillBlankExercise(
      sentence: '___ Kinder sind klein.',
      translation: 'أطفالي صغار.',
      answer: 'Meine',
      distractors: ['Mein', 'Meinen'],
      topic: 'mein-meine',
      explanation:
          'مع الجمع نستعمل [[meine]]: [[meine Kinder]]، [[meine Eltern]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة؟',
      answer: 'dein Vater',
      distractors: ['deine Vater', 'deinen Vater'],
      optionsAreGerman: true,
      topic: 'mein-meine',
      explanation:
          'مثل [[mein]]: مع المذكّر [[dein]]، ومع المؤنّث والجمع [[deine]]. '
          'إذن [[dein Vater]] و[[deine Mutter]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة؟',
      answer: 'meine Tochter',
      distractors: ['mein Tochter', 'meines Tochter'],
      optionsAreGerman: true,
      topic: 'mein-meine',
      explanation: '[[die Tochter]] مؤنّثة، لذلك [[meine Tochter]].',
    ),
    WordOrderExercise(
      sentence: 'Das ist meine Familie.',
      translation: 'هذه عائلتي.',
      topic: 'mein-meine',
      explanation:
          '[[Das ist]] ثم [[meine Familie]]. و[[Familie]] مؤنّثة ([[die '
          'Familie]])، فنقول [[meine]].',
    ),
  ],
  words: a0FamilyWords,
);
