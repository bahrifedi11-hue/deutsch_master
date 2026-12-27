import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_nominative.dart';

const a1Nominative = Lesson(
  id: 'a1-08-nominative',
  levelCode: 'A1',
  title: 'الحالة الأولى والصفة بعد sein',
  titleGerman: 'Nominativ',
  sections: [
    ExplanationSection(
      title: 'الفاعل: Nominativ',
      body:
          'الفاعل هو من يقوم بالفعل أو ما نتحدّث عنه، ونسأل عنه بـ[[Wer?]] '
          'للأشخاص و[[Was?]] للأشياء:\n'
          '[[Der Mantel ist warm.]] ← [[Was ist warm?]] — [[Der Mantel.]]\n'
          'في هذه الحالة تبقى الأداة كما حفظتها: [[der, die, das]]، و[[ein, eine]].\n'
          'وبعد [[sein]] يأتي الاسم في Nominativ أيضاً: [[Das ist ein Mantel.]]',
    ),
    ExplanationSection(
      title: 'الضمير يتبع جنس الاسم',
      body:
          'حين نعوّض الاسم بضمير، نختار الضمير حسب أداته، لا حسب المعنى:\n'
          '[[der Mantel → er]]، [[die Hose → sie]]، [[das Hemd → es]]، '
          'والجمع [[die Schuhe → sie]].\n'
          'لذلك نقول عن الحاسوب [[er]] (لأنه [[der Computer]]).',
      phrases: [
        Phrase(
          'Der Tisch ist neu. Er ist schön.',
          'الطاولة جديدة. إنها جميلة.',
        ),
        Phrase(
          'Die Lampe ist alt. Sie ist kaputt.',
          'المصباح قديم. إنه معطّل.',
        ),
        Phrase('Das Hemd ist teuer. Es ist modern.', 'القميص غالٍ. إنه عصريّ.'),
        Phrase(
          'Die Schuhe sind neu. Sie sind bequem.',
          'الحذاء جديد. إنه مريح.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الصفة بعد sein لا تتغيّر',
      body:
          'إذا جاءت الصفة بعد [[sein]] فلا نضيف لها أيّ نهاية، مهما كان الجنس '
          'أو العدد: [[Der Rock ist kurz. Die Hose ist kurz. Die Schuhe sind kurz.]]',
    ),
    ExplanationSection(
      title: 'zu + صفة: أكثر من اللازم',
      body:
          '[[zu]] قبل الصفة تعني «أكثر من اللازم»، وغالباً فيها شكوى: '
          '[[Die Hose ist zu eng.]] = السروال ضيّق جداً (لا يناسبني).\n'
          'أما [[sehr]] فتعني «جداً» دون شكوى: [[Die Hose ist sehr schön.]]',
    ),
  ],
  examples: [
    Phrase('Wer ist das? – Das ist mein Kollege.', 'من هذا؟ – هذا زميلي.'),
    Phrase('Der Koffer ist schwer.', 'حقيبة السفر ثقيلة.'),
    Phrase('Wie ist das Zimmer? – Es ist sauber.', 'كيف الغرفة؟ – إنها نظيفة.'),
    Phrase('Die Jacke ist zu teuer.', 'السترة غالية جداً.'),
    Phrase(
      'Der Computer ist alt, aber er ist schnell.',
      'الحاسوب قديم، لكنه سريع.',
    ),
    Phrase('Die Flaschen sind leer.', 'القوارير فارغة.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Schrank ist alt. ___ ist kaputt.',
      translation: 'الخزانة قديمة. إنها معطّلة.',
      answer: 'Er',
      distractors: ['Sie', 'Es'],
      explanation: '[[der Schrank]] مذكّر، فضميره [[er]]، رغم أن «الخزانة» مؤنّثة في العربية.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Die Jacke ist teuer.',
      distractors: ['Die Jacke ist teure.', 'Die Jacke ist teuere.'],
      optionsAreGerman: true,
      explanation: 'الصفة بعد [[sein]] لا تأخذ نهاية: [[ist teuer]].',
    ),
    FillBlankExercise(
      sentence: 'Das Buch ist neu. ___ ist interessant.',
      translation: 'الكتاب جديد. إنه ممتع.',
      answer: 'Es',
      distractors: ['Er', 'Sie'],
      explanation: '[[das Buch]] محايد، فضميره [[es]].',
    ),
    MultipleChoiceExercise(
      prompt: 'الحذاء لا يناسبك لأنه صغير. ماذا تقول؟',
      answer: 'Die Schuhe sind zu klein.',
      distractors: ['Die Schuhe sind sehr klein.', 'Die Schuhe sind klein zu.'],
      optionsAreGerman: true,
      explanation: '[[zu klein]] = أصغر من اللازم (شكوى). [[sehr klein]] = صغير جداً فقط.',
    ),
    WordOrderExercise(
      sentence: 'Was ist kaputt? – Die Lampe.',
      translation: 'ما المعطّل؟ – المصباح.',
      explanation: 'نسأل عن الشيء الفاعل بـ[[Was?]]: [[Was ist kaputt?]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Tasche ist schön. ___ ist praktisch.',
      translation: 'الحقيبة جميلة. إنها عمليّة.',
      answer: 'Sie',
      distractors: ['Er', 'Es'],
      topic: 'pronoun',
    ),
    FillBlankExercise(
      sentence: 'Der Fernseher ist neu. ___ ist modern.',
      translation: 'التلفاز جديد. إنه حديث.',
      answer: 'Er',
      distractors: ['Es', 'Sie'],
      topic: 'pronoun',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Die Zimmer sind sauber.',
      distractors: ['Die Zimmer sind saubere.', 'Die Zimmer ist sauber.'],
      optionsAreGerman: true,
      topic: 'adjective',
    ),
    MultipleChoiceExercise(
      prompt: 'المعطف أكبر من مقاسك. ماذا تقول؟',
      answer: 'Der Mantel ist zu groß.',
      distractors: ['Der Mantel ist sehr groß.', 'Der Mantel zu groß ist.'],
      optionsAreGerman: true,
      topic: 'zu',
    ),
    WordOrderExercise(
      sentence: 'Das Hemd ist sehr bequem.',
      translation: 'القميص مريح جداً.',
      topic: 'adjective',
    ),
  ],
  support: [
    // ── الضمير ──
    FillBlankExercise(
      sentence: 'Das Sofa ist alt. ___ ist bequem.',
      translation: 'الأريكة قديمة. إنها مريحة.',
      answer: 'Es',
      distractors: ['Sie', 'Er'],
      topic: 'pronoun',
      explanation: '[[das Sofa]] محايد، فضميره [[es]].',
    ),
    FillBlankExercise(
      sentence: 'Die Stiefel sind neu. ___ sind schwarz.',
      translation: 'الجزمات جديدة. إنها سوداء.',
      answer: 'Sie',
      distractors: ['Er', 'Es'],
      topic: 'pronoun',
      explanation: 'الجمع ضميره [[sie]]، والفعل [[sind]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الضمير المناسب لـ[[der Rucksack]]؟',
      answer: 'er',
      distractors: ['sie', 'es'],
      optionsAreGerman: true,
      topic: 'pronoun',
      explanation:
          'الضمير يتبع أداة الاسم، حتى للأشياء: [[der]] ← [[er]]، و[[die]] ← '
          '[[sie]]، و[[das]] ← [[es]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الضمير المناسب لـ[[die Uhr]]؟',
      answer: 'sie',
      distractors: ['er', 'es'],
      optionsAreGerman: true,
      topic: 'pronoun',
      explanation: '[[die Uhr]] مؤنّث، فضميره [[sie]].',
    ),
    TypingExercise(
      prompt: 'اكتب الضمير: [[Das Radio ist laut. ___ ist neu.]]',
      answer: 'es',
      topic: 'pronoun',
      explanation:
          'الضمير يتبع أداة الاسم: [[das]] ← [[es]]. [[das Radio]] محايد، إذن '
          '[[es]].',
    ),
    // ── الصفة بعد sein ──
    FillBlankExercise(
      sentence: 'Die Straße ist ___.',
      translation: 'الشارع عريض.',
      answer: 'breit',
      distractors: ['breite', 'breiter'],
      topic: 'adjective',
      explanation: 'بعد [[ist]] تبقى الصفة دون نهاية: [[breit]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das Glas ist voll.',
      distractors: ['Das Glas ist volles.', 'Das Glas voll ist.'],
      optionsAreGerman: true,
      topic: 'adjective',
      explanation:
          'الصفة بعد [[sein]] بلا نهاية، والفعل [[ist]] في المكان الثاني.',
    ),
    WordOrderExercise(
      sentence: 'Die Flasche ist leer.',
      translation: 'القارورة فارغة.',
      topic: 'adjective',
      explanation: 'الفاعل، ثم [[ist]]، ثم الصفة بلا نهاية.',
    ),
    FillBlankExercise(
      sentence: 'Die Filme sind ___.',
      translation: 'الأفلام مملّة.',
      answer: 'langweilig',
      distractors: ['langweilige', 'langweiligen'],
      topic: 'adjective',
      explanation: 'حتى في الجمع، الصفة بعد [[sind]] لا تتغيّر.',
    ),
    TypingExercise(
      prompt: 'اكتب الصفة «نظيف»: [[Das Bad ist ___.]]',
      answer: 'sauber',
      topic: 'adjective',
      explanation: '[[sauber]] = نظيف، وبعد [[ist]] بلا نهاية.',
    ),
    // ── zu ──
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Der Kaffee ist zu heiß.',
      answer: 'القهوة ساخنة أكثر من اللازم.',
      distractors: ['القهوة ساخنة قليلاً.', 'القهوة ليست ساخنة.'],
      topic: 'zu',
      explanation: '[[zu]] + صفة = أكثر من اللازم.',
    ),
    FillBlankExercise(
      sentence: 'Ich kaufe die Hose nicht. Sie ist ___ teuer.',
      translation: 'لن أشتري السروال. إنه غالٍ أكثر من اللازم.',
      answer: 'zu',
      distractors: ['sehr', 'nicht'],
      topic: 'zu',
      explanation: 'السبب أن السعر أكثر مما يناسب، فنقول [[zu teuer]].',
    ),
    FillBlankExercise(
      sentence: 'Das Kleid ist ___ schön! Ich nehme es.',
      translation: 'الفستان جميل جداً! سآخذه.',
      answer: 'sehr',
      distractors: ['zu', 'nicht'],
      topic: 'zu',
      explanation: 'هنا مدح، لا شكوى، فنستعمل [[sehr]] (جداً) وليس [[zu]].',
    ),
    WordOrderExercise(
      sentence: 'Der Rock ist zu kurz.',
      translation: 'التنّورة قصيرة جداً.',
      topic: 'zu',
      explanation: '[[zu]] قبل الصفة مباشرة: [[zu kurz]].',
    ),
    MultipleChoiceExercise(
      prompt: 'السترة لا تدفئك. ماذا تقول؟',
      answer: 'Die Jacke ist zu dünn.',
      distractors: ['Die Jacke ist zu dick.', 'Die Jacke ist sehr warm.'],
      optionsAreGerman: true,
      topic: 'zu',
      explanation: '[[zu dünn]] = رقيقة أكثر من اللازم، فلا تدفئ.',
    ),
  ],
  words: a1NominativeWords,
);
