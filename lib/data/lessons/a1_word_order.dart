import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_word_order.dart';

const a1WordOrder = Lesson(
  id: 'a1-04-word-order',
  levelCode: 'A1',
  titleArabic: 'ترتيب الجملة: الفعل في المكان الثاني',
  titleGerman: 'Satzbau: Verb an Position 2',
  sections: [
    ExplanationSection(
      title: 'الفعل دائماً ثانياً',
      body:
          'في الجملة الخبرية الألمانية يأتي الفعل المصرَّف في المكان الثاني '
          'دائماً. المكان الأول قد يكون كلمة واحدة أو عدّة كلمات: '
          '[[Ich | lerne | heute Deutsch.]] و[[Mein großer Bruder | lernt | Deutsch.]]',
    ),
    ExplanationSection(
      title: 'إذا بدأت بكلمة أخرى',
      body:
          'إذا بدأت الجملة بظرف مثل [[heute]] أو [[dann]] أو [[leider]]، يبقى '
          'الفعل ثانياً، ويأتي الفاعل بعده مباشرة:\n'
          '[[Ich lerne heute Deutsch.]] ← [[Heute lerne ich Deutsch.]]\n'
          'وهذا كثير في وصف الترتيب: [[Zuerst dusche ich, dann frühstücke ich.]]',
      phrases: [
        Phrase('Heute lerne ich Deutsch.', 'اليوم أتعلّم الألمانية.'),
        Phrase('Leider habe ich keine Zeit.', 'للأسف ليس عندي وقت.'),
        Phrase('Danach gehen wir ins Kino.', 'بعد ذلك نذهب إلى السينما.'),
      ],
    ),
    ExplanationSection(
      title: 'أدوات ربط لا تُحسب: und, aber, oder, denn, sondern',
      body:
          'هذه الأدوات تربط جملتين، وتقف في «المكان صفر»، فلا تغيّر الترتيب: '
          'بعدها الفاعل ثم الفعل كالعادة.\n'
          '[[Ich bleibe zu Hause, denn ich bin krank.]]\n'
          'أما [[dann]] و[[also]] فظرفان، فيأتي الفعل بعدهما مباشرة: '
          '[[…, also bleibe ich zu Hause.]]',
      phrases: [
        Phrase('…, aber ich habe keine Zeit.', '…، لكن ليس عندي وقت.'),
        Phrase('…, denn er ist müde.', '…، لأنه متعب.'),
        Phrase('…, dann gehe ich nach Hause.', '…، ثمّ أذهب إلى البيت.'),
      ],
    ),
    ExplanationSection(
      title: 'sondern بعد النفي',
      body:
          '[[sondern]] = «بل»، وتأتي بعد جملة منفية لتصحيحها: '
          '[[Ich trinke nicht Kaffee, sondern Tee.]]\n'
          'أما [[aber]] فـ«لكن» دون تصحيح: [[Ich trinke Kaffee, aber nicht viel.]]',
    ),
  ],
  examples: [
    Phrase('Am Montag arbeite ich.', 'يوم الاثنين أعمل.'),
    Phrase('Zuerst lese ich, dann schlafe ich.', 'أولاً أقرأ، ثمّ أنام.'),
    Phrase('Vielleicht kommt Ali morgen.', 'ربّما يأتي علي غداً.'),
    Phrase('Ich komme nicht, denn ich habe Fieber.', 'لن آتي، لأنّ عندي حمّى.'),
    Phrase(
      'Das ist nicht mein Heft, sondern dein Heft.',
      'هذه ليست كرّاستي، بل كرّاستك.',
    ),
    Phrase(
      'Ich mag Tee, aber ich trinke lieber Wasser.',
      'أحبّ الشاي، لكنّي أفضّل الماء.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Heute koche ich.',
      distractors: ['Heute ich koche.', 'Heute kochen ich.'],
      optionsAreGerman: true,
      explanation:
          'الجملة بدأت بـ[[Heute]]، والفعل يبقى في المكان الثاني، ثم الفاعل: '
          '[[Heute koche ich.]]',
    ),
    WordOrderExercise(
      sentence: 'Danach trinken wir Tee.',
      translation: 'بعد ذلك نشرب الشاي.',
      explanation: '[[Danach]] في المكان الأول، ثم الفعل [[trinken]]، ثم الفاعل [[wir]].',
    ),
    FillBlankExercise(
      sentence: 'Ich bleibe zu Hause, ___ ich bin müde.',
      translation: 'أبقى في البيت، لأنّي متعب.',
      answer: 'denn',
      distractors: ['sondern', 'also'],
      explanation: '[[denn]] = لأنّ، وتذكر السبب. وبعدها الترتيب العادي: [[ich bin müde]].',
    ),
    FillBlankExercise(
      sentence: 'Das ist nicht Tee, ___ Kaffee.',
      translation: 'هذا ليس شاياً، بل قهوة.',
      answer: 'sondern',
      distractors: ['aber', 'oder'],
      explanation:
          'بعد النفي نصحّح بـ[[sondern]] (بل). أما [[aber]] فـ«لكن» دون تصحيح.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Es regnet, aber wir gehen spazieren.',
      distractors: [
        'Es regnet, aber gehen wir spazieren.',
        'Es regnet, aber wir spazieren gehen.',
      ],
      optionsAreGerman: true,
      explanation:
          '[[aber]] لا تُحسب مكاناً، فبعدها الفاعل [[wir]] ثم الفعل [[gehen]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Morgen besuchen wir Oma.',
      distractors: ['Morgen wir besuchen Oma.', 'Morgen besuchen Oma wir.'],
      optionsAreGerman: true,
      topic: 'position2',
    ),
    WordOrderExercise(
      sentence: 'Leider habe ich keine Zeit.',
      translation: 'للأسف ليس عندي وقت.',
      topic: 'position2',
    ),
    FillBlankExercise(
      sentence: 'Ich lerne Deutsch, ___ ich wohne in Berlin.',
      translation: 'أتعلّم الألمانية، لأنّي أسكن في برلين.',
      answer: 'denn',
      distractors: ['dann', 'sondern'],
      topic: 'connectors',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich bin krank, also bleibe ich im Bett.',
      distractors: [
        'Ich bin krank, also ich bleibe im Bett.',
        'Ich bin krank, also im Bett ich bleibe.',
      ],
      optionsAreGerman: true,
      topic: 'connectors',
    ),
    FillBlankExercise(
      sentence: 'Er wohnt nicht in Köln, ___ in Bonn.',
      translation: 'لا يسكن في كولونيا، بل في بون.',
      answer: 'sondern',
      distractors: ['aber', 'denn'],
      topic: 'sondern',
    ),
  ],
  support: [
    // ── الفعل في المكان الثاني ──
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Am Abend sehe ich fern.',
      distractors: ['Am Abend ich sehe fern.', 'Am Abend fern ich sehe.'],
      optionsAreGerman: true,
      topic: 'position2',
      explanation: '[[Am Abend]] كلمتان لكنهما «مكان» واحد، ثم الفعل [[sehe]]، ثم [[ich]].',
    ),
    WordOrderExercise(
      sentence: 'Zuerst dusche ich.',
      translation: 'أولاً أستحمّ.',
      topic: 'position2',
      explanation: '[[Zuerst]] أولاً، ثم الفعل [[dusche]]، ثم الفاعل [[ich]].',
    ),
    FillBlankExercise(
      sentence: 'Vielleicht ___ Sara heute.',
      translation: 'ربّما تأتي سارة اليوم.',
      answer: 'kommt',
      distractors: ['kommst', 'kommen'],
      topic: 'position2',
      explanation: 'بعد [[Vielleicht]] يأتي الفعل مباشرة: [[Vielleicht kommt Sara heute.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Mein kleiner Bruder spielt Fußball.',
      distractors: [
        'Mein kleiner spielt Bruder Fußball.',
        'Spielt mein kleiner Bruder Fußball.',
      ],
      optionsAreGerman: true,
      topic: 'position2',
      explanation:
          '[[Mein kleiner Bruder]] ثلاث كلمات في المكان الأول، ثم الفعل [[spielt]]. '
          'أما الجملة التي تبدأ بالفعل فهي سؤال، وتحتاج علامة استفهام.',
    ),
    WordOrderExercise(
      sentence: 'Jetzt lernen wir Deutsch.',
      translation: 'الآن نتعلّم الألمانية.',
      topic: 'position2',
      explanation: '[[Jetzt]] ثم الفعل [[lernen]] ثم [[wir]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالفعل [[arbeiten]] مع [[ich]]: [[Heute ___ ich nicht.]]',
      answer: 'arbeite',
      topic: 'position2',
      explanation: 'بعد [[Heute]] يأتي الفعل: [[Heute arbeite ich nicht.]]',
    ),
    // ── أدوات الربط ──
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich komme nicht, denn ich bin krank.',
      distractors: [
        'Ich komme nicht, denn bin ich krank.',
        'Ich komme nicht, denn ich krank bin.',
      ],
      optionsAreGerman: true,
      topic: 'connectors',
      explanation:
          '[[denn]] لا تُحسب مكاناً: بعدها الفاعل [[ich]] ثم الفعل [[bin]].',
    ),
    FillBlankExercise(
      sentence: 'Zuerst esse ich, ___ trinke ich Tee.',
      translation: 'أولاً آكل، ثمّ أشرب الشاي.',
      answer: 'dann',
      distractors: ['denn', 'oder'],
      topic: 'connectors',
      explanation: '[[dann]] = ثمّ، وهو ظرف، فيأتي الفعل بعده مباشرة: [[dann trinke ich]].',
    ),
    FillBlankExercise(
      sentence: 'Trinkst du Tee ___ Saft?',
      translation: 'هل تشرب الشاي أو العصير؟',
      answer: 'oder',
      distractors: ['aber', 'denn'],
      topic: 'connectors',
      explanation: '[[oder]] = أو، للاختيار بين شيئين.',
    ),
    WordOrderExercise(
      sentence: 'Das Hotel ist alt, aber es ist schön.',
      translation: 'الفندق قديم، لكنه جميل.',
      topic: 'connectors',
      explanation: 'بعد [[aber]] الترتيب العادي: [[es ist schön]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[denn]] في هذه الجملة؟',
      german: 'Ich esse, denn ich habe Hunger.',
      answer: 'لأنّ',
      distractors: ['ثمّ', 'لكن'],
      topic: 'connectors',
      explanation: '[[denn]] تذكر السبب: آكل لأنّي جائع.',
    ),
    // ── sondern ──
    FillBlankExercise(
      sentence: 'Wir fahren nicht mit dem Bus, ___ mit dem Zug.',
      translation: 'لا نسافر بالحافلة، بل بالقطار.',
      answer: 'sondern',
      distractors: ['aber', 'oder'],
      topic: 'sondern',
      explanation: 'بعد النفي [[nicht]] نصحّح بـ[[sondern]].',
    ),
    FillBlankExercise(
      sentence: 'Das Zimmer ist klein, ___ schön.',
      translation: 'الغرفة صغيرة، لكنها جميلة.',
      answer: 'aber',
      distractors: ['sondern', 'denn'],
      topic: 'sondern',
      explanation:
          'لا يوجد نفي نصحّحه هنا، فنستعمل [[aber]] (لكن)، لا [[sondern]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich heiße nicht Tom, sondern Tim.',
      distractors: [
        'Ich heiße nicht Tom, aber Tim.',
        'Ich heiße Tom, sondern Tim.',
      ],
      optionsAreGerman: true,
      topic: 'sondern',
      explanation:
          '[[sondern]] تأتي بعد جملة منفية فقط: [[nicht Tom, sondern Tim]].',
    ),
    WordOrderExercise(
      sentence: 'Sie ist nicht Lehrerin, sondern Ärztin.',
      translation: 'هي ليست معلّمة، بل طبيبة.',
      topic: 'sondern',
      explanation: 'النفي [[nicht Lehrerin]] ثم التصحيح [[sondern Ärztin]].',
    ),
  ],
  words: a1WordOrderWords,
);
