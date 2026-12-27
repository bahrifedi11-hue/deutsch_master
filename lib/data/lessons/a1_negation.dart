import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_negation.dart';

const a1Negation = Lesson(
  id: 'a1-11-negation',
  levelCode: 'A1',
  title: 'النفي',
  titleGerman: 'nicht und kein',
  sections: [
    ExplanationSection(
      title: 'kein: نفي الاسم النكرة',
      body:
          'إذا كان الاسم نكرة ([[ein, eine]]) أو بلا أداة، ننفيه بـ[[kein]]. '
          'ونهاية [[kein]] مثل نهاية [[ein]] تماماً:',
      phrases: [
        Phrase('ein Plan → kein Plan', 'لا خطّة'),
        Phrase('eine Lösung → keine Lösung', 'لا حلّ'),
        Phrase('ein Problem → kein Problem', 'لا مشكلة'),
        Phrase('Zeit → keine Zeit', 'لا وقت'),
        Phrase('Sorgen → keine Sorgen', 'لا همّ (جمع)'),
        Phrase('Ich habe keinen Plan.', 'المذكّر في Akkusativ: keinen'),
      ],
    ),
    ExplanationSection(
      title: 'nicht: نفي كلّ ما عدا ذلك',
      body:
          'ننفي بـ[[nicht]] الفعلَ ([[Ich komme nicht.]])، والصفةَ ([[Das ist nicht '
          'teuer.]])، والاسمَ المعرّف ([[Das ist nicht mein Problem.]]).\n'
          'مكان [[nicht]]: في آخر الجملة البسيطة، أو قبل الصفة أو الظرف أو '
          'المكان الذي ننفيه: [[Ich wohne nicht in Berlin.]]',
    ),
    ExplanationSection(
      title: 'كلمات نفي أخرى وعكسها',
      body: 'تعلّمها أزواجاً:',
      phrases: [
        Phrase('etwas ↔ nichts', 'شيء ↔ لا شيء'),
        Phrase('jemand ↔ niemand', 'أحد ↔ لا أحد'),
        Phrase('schon ↔ noch nicht', 'بالفعل ↔ ليس بعد'),
        Phrase('noch ↔ nicht mehr', 'لا يزال ↔ لم يعد'),
        Phrase('immer ↔ nie', 'دائماً ↔ أبداً'),
      ],
    ),
  ],
  examples: [
    Phrase('Ich habe keine Lust.', 'ليست لي رغبة.'),
    Phrase('Das ist kein Problem.', 'هذه ليست مشكلة.'),
    Phrase('Der Film ist nicht interessant.', 'الفيلم ليس ممتعاً.'),
    Phrase('Ist jemand da? – Nein, niemand.', 'هل أحد هنا؟ – لا، لا أحد.'),
    Phrase(
      'Bist du schon fertig? – Nein, noch nicht.',
      'هل انتهيت؟ – لا، ليس بعد.',
    ),
    Phrase('Er raucht nicht mehr.', 'لم يعد يدخّن.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich habe ___ Zeit.',
      translation: 'ليس عندي وقت.',
      answer: 'keine',
      distractors: ['nicht', 'kein'],
      explanation: '[[Zeit]] اسم بلا أداة، فننفيه بـ[[kein]]. وهو مؤنّث ([[die Zeit]]): [[keine]].',
    ),
    FillBlankExercise(
      sentence: 'Das Hotel ist ___ teuer.',
      translation: 'الفندق ليس غالياً.',
      answer: 'nicht',
      distractors: ['kein', 'keine'],
      explanation: 'ننفي الصفة [[teuer]] بـ[[nicht]]، وتأتي قبلها.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich habe keinen Plan.',
      distractors: ['Ich habe kein Plan.', 'Ich habe nicht Plan.'],
      optionsAreGerman: true,
      explanation:
          '[[der Plan]] مذكّر ومفعول به لـ[[haben]]، فـ[[kein]] تصبح [[keinen]] '
          'كما تصبح [[ein]] → [[einen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما عكس [[jemand]]؟',
      answer: 'niemand',
      distractors: ['nichts', 'nie'],
      optionsAreGerman: true,
      explanation: '[[jemand]] = أحد، و[[niemand]] = لا أحد. أما [[nichts]] فعكس [[etwas]].',
    ),
    WordOrderExercise(
      sentence: 'Er wohnt nicht mehr in Köln.',
      translation: 'لم يعد يسكن في كولونيا.',
      explanation: '[[nicht mehr]] = لم يعد، وتأتي قبل المكان الذي ننفيه.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir haben ___ Kinder.',
      translation: 'ليس عندنا أطفال.',
      answer: 'keine',
      distractors: ['nicht', 'keinen'],
      topic: 'kein',
    ),
    FillBlankExercise(
      sentence: 'Das ist ___ Problem.',
      translation: 'هذه ليست مشكلة.',
      answer: 'kein',
      distractors: ['keine', 'nicht'],
      topic: 'kein',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich verstehe das nicht.',
      distractors: ['Ich verstehe das kein.', 'Ich nicht verstehe das.'],
      optionsAreGerman: true,
      topic: 'nicht',
    ),
    FillBlankExercise(
      sentence: 'Das Essen ist ___ scharf.',
      translation: 'الطعام ليس حارّاً.',
      answer: 'nicht',
      distractors: ['kein', 'nichts'],
      topic: 'nicht',
    ),
    FillBlankExercise(
      sentence: 'Hast du schon gegessen? – Nein, ___.',
      translation: 'هل أكلت؟ – لا، ليس بعد.',
      answer: 'noch nicht',
      distractors: ['nicht mehr', 'nichts'],
      topic: 'words',
    ),
  ],
  support: [
    // ── kein ──
    FillBlankExercise(
      sentence: 'Mach dir ___ Sorgen!',
      translation: 'لا تقلق!',
      answer: 'keine',
      distractors: ['kein', 'nicht'],
      topic: 'kein',
      explanation: '[[Sorgen]] جمع بلا أداة، فننفيه بـ[[keine]].',
    ),
    FillBlankExercise(
      sentence: 'Ich habe ___ Bruder.',
      translation: 'ليس عندي أخ.',
      answer: 'keinen',
      distractors: ['kein', 'nicht'],
      topic: 'kein',
      explanation: '[[der Bruder]] مذكّر ومفعول به: [[keinen Bruder]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich habe kein Auto.',
      distractors: ['Ich habe nicht Auto.', 'Ich habe keinen Auto.'],
      optionsAreGerman: true,
      topic: 'kein',
      explanation:
          '[[das Auto]] محايد: [[kein Auto]] (لا يتغيّر في Akkusativ).',
    ),
    WordOrderExercise(
      sentence: 'Heute habe ich keine Lust.',
      translation: 'اليوم ليست لي رغبة.',
      topic: 'kein',
      explanation: '[[die Lust]] مؤنّث: [[keine Lust]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das ist ___ Lösung.]] (ليس حلّاً)',
      answer: 'keine',
      topic: 'kein',
      explanation:
          'ننفي الاسم الذي معه [[ein/eine]] بـ[[kein/keine]]: [[eine Lösung]] '
          '← [[keine Lösung]].',
    ),
    // ── nicht ──
    FillBlankExercise(
      sentence: 'Ich wohne ___ in Berlin.',
      translation: 'لا أسكن في برلين.',
      answer: 'nicht',
      distractors: ['kein', 'keine'],
      topic: 'nicht',
      explanation: 'ننفي المكان بـ[[nicht]]، وتأتي قبله: [[nicht in Berlin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das ist nicht mein Heft.',
      distractors: ['Das ist kein mein Heft.', 'Das ist mein nicht Heft.'],
      optionsAreGerman: true,
      topic: 'nicht',
      explanation:
          'مع أداة الملكية ([[mein]]) نستعمل [[nicht]]، لأن الاسم ليس نكرة.',
    ),
    FillBlankExercise(
      sentence: 'Sie kommt heute ___.',
      translation: 'لن تأتي اليوم.',
      answer: 'nicht',
      distractors: ['kein', 'nichts'],
      topic: 'nicht',
      explanation: 'ننفي الفعل بـ[[nicht]] في آخر الجملة.',
    ),
    WordOrderExercise(
      sentence: 'Der Bus ist nicht pünktlich.',
      translation: 'الحافلة ليست في موعدها.',
      topic: 'nicht',
      explanation: '[[nicht]] قبل الصفة [[pünktlich]].',
    ),
    TypingExercise(
      prompt: 'اكتب كلمة النفي: [[Das stimmt ___.]] (غير صحيح)',
      answer: 'nicht',
      topic: 'nicht',
      explanation: 'ننفي الفعل [[stimmt]] بـ[[nicht]] في الآخر.',
    ),
    // ── كلمات النفي الأخرى ──
    FillBlankExercise(
      sentence: 'Ich höre ___. Es ist ganz ruhig.',
      translation: 'لا أسمع شيئاً. المكان هادئ تماماً.',
      answer: 'nichts',
      distractors: ['niemand', 'nie'],
      topic: 'words',
      explanation: '[[nichts]] = لا شيء، عكس [[etwas]].',
    ),
    FillBlankExercise(
      sentence: '___ ist im Büro. Alle sind zu Hause.',
      translation: 'لا أحد في المكتب. الجميع في البيت.',
      answer: 'Niemand',
      distractors: ['Nichts', 'Jemand'],
      topic: 'words',
      explanation: '[[niemand]] = لا أحد، للأشخاص.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Ich rauche nicht mehr.',
      answer: 'لم أعد أدخّن.',
      distractors: ['لم أدخّن بعد.', 'أدخّن قليلاً.'],
      topic: 'words',
      explanation: '[[nicht mehr]] = لم يعد. أما [[noch nicht]] فـ«ليس بعد».',
    ),
    MultipleChoiceExercise(
      prompt: 'ما عكس [[etwas]]؟',
      answer: 'nichts',
      distractors: ['niemand', 'nicht'],
      optionsAreGerman: true,
      topic: 'words',
      explanation: '[[etwas]] = شيء، و[[nichts]] = لا شيء.',
    ),
    WordOrderExercise(
      sentence: 'Ich bin noch nicht fertig.',
      translation: 'لم أنتهِ بعد.',
      topic: 'words',
      explanation: '[[noch nicht]] = ليس بعد، وتأتي قبل الصفة [[fertig]].',
    ),
  ],
  words: a1NegationWords,
);
