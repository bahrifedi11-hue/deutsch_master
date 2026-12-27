import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_separable_verbs.dart';

const a1SeparableVerbs = Lesson(
  id: 'a1-14-separable-verbs',
  levelCode: 'A1',
  title: 'يومي العادي: الأفعال المنفصلة',
  titleGerman: 'Tagesablauf: trennbare Verben',
  sections: [
    ExplanationSection(
      title: 'فعل بسابقة',
      body:
          'بعض الأفعال تبدأ بسابقة مثل [[auf-]] أو [[an-]]: [[aufstehen]] = '
          '[[auf]] + [[stehen]].\n'
          'في الجملة تنفصل السابقة وتذهب إلى آخر الجملة، ويبقى الفعل '
          'المصرَّف في المكان الثاني:\n'
          '[[Ich stehe um sieben Uhr auf.]]',
      phrases: [
        Phrase('aufstehen → Ich stehe auf.', 'أنهض.'),
        Phrase('anrufen → Er ruft mich an.', 'يتّصل بي.'),
        Phrase('einkaufen → Wir kaufen heute ein.', 'نتسوّق اليوم.'),
      ],
    ),
    ExplanationSection(
      title: 'كأنهما قوسان',
      body:
          'الفعل في المكان الثاني والسابقة في الآخر يحيطان ببقية الجملة:\n'
          '[[Ich | rufe | heute Abend meine Mutter | an.]]\n'
          'وفي سؤال نعم/لا يأتي الفعل أولاً، والسابقة تبقى في الآخر: '
          '[[Kommst du mit?]]',
    ),
    ExplanationSection(
      title: 'السوابق المنفصلة',
      body:
          'أشهرها: [[an-, auf-, aus-, ein-, mit-, fern-, zu-, zurück-, ab-, los-, vor-]].\n'
          'والنبرة في النطق تكون على السابقة: [[ANrufen]]، [[EINkaufen]].',
    ),
    ExplanationSection(
      title: 'سوابق لا تنفصل',
      body:
          'السوابق [[be-, ver-, er-]] لا تنفصل أبداً: [[Ich bekomme einen Brief.]] '
          '[[Ich verstehe dich.]] [[Er erklärt die Regel.]]',
    ),
  ],
  examples: [
    Phrase('Um sieben stehe ich auf.', 'في السابعة أنهض.'),
    Phrase('Dann frühstücke ich und dusche.', 'ثمّ أتناول الفطور وأستحمّ.'),
    Phrase('Die Arbeit fängt um neun an.', 'العمل يبدأ في التاسعة.'),
    Phrase('Nach der Arbeit kaufe ich ein.', 'بعد العمل أتسوّق.'),
    Phrase('Abends sehe ich fern.', 'مساءً أشاهد التلفاز.'),
    Phrase('Um elf schlafe ich ein.', 'في الحادية عشرة أغفو.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich stehe um sechs auf.',
      distractors: ['Ich aufstehe um sechs.', 'Ich stehe auf um sechs.'],
      optionsAreGerman: true,
      explanation:
          'السابقة [[auf]] تذهب إلى آخر الجملة: [[Ich stehe um sechs auf.]]',
    ),
    WordOrderExercise(
      sentence: 'Ich rufe meine Mutter an.',
      translation: 'أتّصل بأمّي.',
      explanation: '[[rufe]] ثانياً، و[[an]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Wann fängt der Film ___?',
      translation: 'متى يبدأ الفيلم؟',
      answer: 'an',
      distractors: ['auf', 'ein'],
      explanation: '[[anfangen]]: [[fängt … an]]. السابقة [[an]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Er ___ das Licht aus.',
      translation: 'يطفئ الضوء.',
      answer: 'schaltet',
      distractors: ['ausschaltet', 'schalten'],
      explanation: 'في المكان الثاني الفعل دون السابقة ومصرَّفاً مع [[er]]: [[schaltet]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل لا ينفصل؟',
      answer: 'verstehen',
      distractors: ['aufstehen', 'anrufen'],
      optionsAreGerman: true,
      explanation: 'السابقة [[ver-]] لا تنفصل أبداً: [[Ich verstehe.]]',
    ),
  ],
  quiz: [
    WordOrderExercise(
      sentence: 'Wir kaufen am Samstag ein.',
      translation: 'نتسوّق يوم السبت.',
      topic: 'split',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Kommst du heute mit?',
      distractors: ['Mitkommst du heute?', 'Kommst du mit heute?'],
      optionsAreGerman: true,
      topic: 'split',
    ),
    FillBlankExercise(
      sentence: 'Du ___ immer spät ein.',
      translation: 'أنت تغفو متأخّراً دائماً.',
      answer: 'schläfst',
      distractors: ['schlafst', 'einschläfst'],
      topic: 'conjugation',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich bekomme ein Paket.',
      distractors: ['Ich komme ein Paket be.', 'Ich bekomme ein Paket be.'],
      optionsAreGerman: true,
      topic: 'inseparable',
    ),
    FillBlankExercise(
      sentence: 'Machst du bitte die Tür ___?',
      translation: 'هل تفتح الباب من فضلك؟',
      answer: 'auf',
      distractors: ['an', 'mit'],
      topic: 'split',
    ),
  ],
  support: [
    // ── الانفصال ──
    WordOrderExercise(
      sentence: 'Der Kurs hört um zwölf auf.',
      translation: 'الدورة تنتهي في الثانية عشرة.',
      topic: 'split',
      explanation: '[[aufhören]]: [[hört]] ثانياً، و[[auf]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich hole dich um acht ab.',
      distractors: ['Ich abhole dich um acht.', 'Ich hole ab dich um acht.'],
      optionsAreGerman: true,
      topic: 'split',
      explanation: '[[abholen]]: [[hole … ab]]، والسابقة في آخر الجملة.',
    ),
    FillBlankExercise(
      sentence: 'Wann kommst du ___?',
      translation: 'متى تعود؟',
      answer: 'zurück',
      distractors: ['mit', 'an'],
      topic: 'split',
      explanation: '[[zurückkommen]] = يعود: [[kommst … zurück]].',
    ),
    FillBlankExercise(
      sentence: 'Abends sehen wir ___.',
      translation: 'مساءً نشاهد التلفاز.',
      answer: 'fern',
      distractors: ['an', 'aus'],
      topic: 'split',
      explanation:
          '[[fernsehen]] فعل منفصل: الجذر في مكان الفعل، والسابقة في آخر '
          'الجملة: [[sehen … fern]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالسابقة: [[Räum bitte dein Zimmer ___!]] (رتّب)',
      answer: 'auf',
      topic: 'split',
      explanation: '[[aufräumen]]: السابقة [[auf]] في الآخر.',
    ),
    // ── تصريف الفعل في المكان الثاني ──
    FillBlankExercise(
      sentence: 'Der Zug ___ um zehn an.',
      translation: 'القطار يصل في العاشرة.',
      answer: 'kommt',
      distractors: ['ankommt', 'kommen'],
      topic: 'conjugation',
      explanation:
          'نصرّف الجزء الأساسي [[kommen]] مع [[der Zug]] ([[er]]): [[kommt]]، '
          'و[[an]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Sie ___ das Frühstück vor.',
      translation: 'هي تحضّر الفطور.',
      answer: 'bereitet',
      distractors: ['vorbereitet', 'bereitest'],
      topic: 'conjugation',
      explanation: '[[vorbereiten]]: الجذع [[bereit-]] ينتهي بـ[[t]]، فمع [[sie]] (هي): [[bereitet]].',
    ),
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[du]] + [[anfangen]]',
      answer: 'du fängst an',
      distractors: ['du anfängst', 'du fangst an'],
      optionsAreGerman: true,
      topic: 'conjugation',
      explanation: '[[fangen]] يتغيّر مع [[du]]: [[a → ä]]، والسابقة منفصلة: [[du fängst an]].',
    ),
    WordOrderExercise(
      sentence: 'Wann stehst du morgen auf?',
      translation: 'متى تنهض غداً؟',
      topic: 'conjugation',
      explanation: '[[stehst]] مع [[du]] بعد [[Wann]]، و[[auf]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er ___ seine Freundin an.]] ([[anrufen]])',
      answer: 'ruft',
      topic: 'conjugation',
      explanation: '[[rufen]] مع [[er]]: [[ruft]]، و[[an]] في الآخر.',
    ),
    // ── سوابق لا تنفصل ──
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich verstehe die Frage nicht.',
      distractors: [
        'Ich stehe die Frage nicht ver.',
        'Ich verstehe nicht die Frage ver.',
      ],
      optionsAreGerman: true,
      topic: 'inseparable',
      explanation: '[[ver-]] لا تنفصل: [[Ich verstehe …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل ينفصل؟',
      answer: 'einschlafen',
      distractors: ['bezahlen', 'erklären'],
      optionsAreGerman: true,
      topic: 'inseparable',
      explanation: '[[ein-]] تنفصل: [[Ich schlafe ein.]] أما [[be-]] و[[er-]] فلا تنفصلان.',
    ),
    FillBlankExercise(
      sentence: 'Die Lehrerin ___ die Aufgabe.',
      translation: 'المعلّمة تشرح المهمّة.',
      answer: 'erklärt',
      distractors: ['klärt', 'erklären'],
      topic: 'inseparable',
      explanation: '[[erklären]] لا ينفصل: [[sie erklärt]].',
    ),
    WordOrderExercise(
      sentence: 'Wir bezahlen die Rechnung.',
      translation: 'ندفع الفاتورة.',
      topic: 'inseparable',
      explanation: '[[be-]] لا تنفصل: [[bezahlen → wir bezahlen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ___ einen Brief.]] ([[bekommen]])',
      answer: 'bekomme',
      topic: 'inseparable',
      explanation: '[[bekommen]] لا ينفصل: [[ich bekomme]].',
    ),
  ],
  words: a1SeparableVerbsWords,
);
