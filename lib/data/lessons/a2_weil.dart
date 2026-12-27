import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_weil.dart';

const a2Weil = Lesson(
  id: 'a2-18-weil',
  levelCode: 'A2',
  title: 'السبب: weil',
  titleGerman: 'Nebensätze mit weil',
  sections: [
    ExplanationSection(
      title: 'weil: الفعل في الآخر',
      body:
          '[[weil]] (لأنّ) تفتح جملة فرعية، والفعل المصرَّف يذهب إلى '
          'آخرها، وقبلها فاصلة:\n'
          '[[Ich bin froh, weil ich die Prüfung bestanden habe.]]\n'
          '[[Er bleibt zu Hause, weil er krank ist.]]\n'
          'والفعل المنفصل يتّصل: [[…, weil der Zug um acht abfährt.]]',
    ),
    ExplanationSection(
      title: 'weil و denn و deshalb',
      body: 'ثلاث طرق للسبب والنتيجة:',
      phrases: [
        Phrase(
          'Ich bin müde, weil ich viel arbeite.',
          '[[weil]]: الفعل في الآخر',
        ),
        Phrase(
          'Ich bin müde, denn ich arbeite viel.',
          '[[denn]]: الترتيب العادي',
        ),
        Phrase(
          'Ich arbeite viel, deshalb bin ich müde.',
          '[[deshalb]] (نتيجة): الفعل بعده مباشرة',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الجواب عن Warum?',
      body:
          '[[Warum bist du sauer?]] – [[Weil du nicht angerufen hast.]]\n'
          'ويمكن أن تبدأ الجملة بـ[[weil]]، ثمّ يأتي الفعل الرئيسي أوّلاً '
          'بعد الفاصلة: [[Weil es regnet, bleiben wir zu Hause.]]',
    ),
  ],
  examples: [
    Phrase(
      'Sie ist nervös, weil sie morgen eine Prüfung hat.',
      'هي متوتّرة لأنّ عندها امتحاناً غداً.',
    ),
    Phrase(
      'Ich bin stolz, weil ich den Kurs bestanden habe.',
      'أنا فخور لأنّي نجحت في الدورة.',
    ),
    Phrase(
      'Er hat schlechte Laune, denn sein Team hat verloren.',
      'مزاجه سيّئ، لأنّ فريقه خسر.',
    ),
    Phrase(
      'Ich habe viel Stress, deshalb schlafe ich schlecht.',
      'عندي ضغط كبير، لذلك أنام بشكل سيّئ.',
    ),
    Phrase(
      'Warum lächelst du? – Weil ich verliebt bin.',
      'لماذا تبتسم؟ – لأنّي واقع في الحبّ.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich bin müde, weil ich wenig geschlafen ___.',
      translation: 'أنا متعب لأنّي نمت قليلاً.',
      answer: 'habe',
      distractors: ['bin', 'hat'],
      explanation:
          'مع [[weil]] يأتي الفعل المصرَّف في الآخر: [[geschlafen habe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er ist sauer, weil er warten muss.',
      distractors: [
        'Er ist sauer, weil er muss warten.',
        'Er ist sauer, weil muss er warten.',
      ],
      optionsAreGerman: true,
      explanation: 'الفعل المصرَّف [[muss]] في آخر جملة [[weil]].',
    ),
    FillBlankExercise(
      sentence: 'Es regnet, ___ bleiben wir zu Hause.',
      translation: 'إنّها تمطر، لذلك نبقى في البيت.',
      answer: 'deshalb',
      distractors: ['weil', 'denn'],
      explanation: 'بعد [[deshalb]] الفعل مباشرة: [[deshalb bleiben wir]].',
    ),
    WordOrderExercise(
      sentence: 'Sie lächelt, weil sie zufrieden ist.',
      translation: 'هي تبتسم لأنّها راضية.',
      explanation: '[[weil]] … الفعل [[ist]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل بالرابط المناسب: [[Ich bin froh, ___ du da bist.]]',
      answer: 'weil',
      explanation: 'الفعل [[bist]] في الآخر، إذن [[weil]] وليس [[denn]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Er ist enttäuscht, weil er die Prüfung nicht bestanden ___.',
      translation: 'هو خائب الأمل لأنّه لم ينجح في الامتحان.',
      answer: 'hat',
      distractors: ['ist', 'haben'],
      topic: 'weil-order',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich komme nicht, weil ich arbeiten muss.',
      distractors: [
        'Ich komme nicht, weil ich muss arbeiten.',
        'Ich komme nicht, weil muss ich arbeiten.',
      ],
      optionsAreGerman: true,
      topic: 'weil-order',
    ),
    FillBlankExercise(
      sentence: 'Ich bin nervös, ___ ich habe morgen ein Vorstellungsgespräch.',
      translation: 'أنا متوتّر لأنّ عندي مقابلة عمل غداً.',
      answer: 'denn',
      distractors: ['weil', 'deshalb'],
      topic: 'weil-denn-deshalb',
    ),
    FillBlankExercise(
      sentence: 'Sie hat Geburtstag, ___ hat sie gute Laune.',
      translation: 'إنّه عيد ميلادها، لذلك مزاجها جيّد.',
      answer: 'deshalb',
      distractors: ['weil', 'denn'],
      topic: 'weil-denn-deshalb',
    ),
    WordOrderExercise(
      sentence: 'Weil es regnet, bleiben wir zu Hause.',
      translation: 'لأنّها تمطر نبقى في البيت.',
      topic: 'weil-order',
    ),
  ],
  support: [
    // ── ترتيب weil ──
    FillBlankExercise(
      sentence: 'Wir sind froh, weil das Wetter schön ___.',
      translation: 'نحن مسرورون لأنّ الطقس جميل.',
      answer: 'ist',
      distractors: ['sind', 'hat'],
      topic: 'weil-order',
      explanation: 'الفعل [[ist]] في آخر جملة [[weil]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي الفعل المصرَّف في جملة [[weil]]؟',
      answer: 'في آخر الجملة',
      distractors: ['بعد [[weil]] مباشرة', 'في المكان الثاني'],
      topic: 'weil-order',
      explanation: '[[…, weil ich krank bin.]]',
    ),
    FillBlankExercise(
      sentence: 'Er ist aufgeregt, weil sein Zug gleich ___.',
      translation: 'هو منفعل لأنّ قطاره سينطلق بعد قليل.',
      answer: 'abfährt',
      distractors: ['fährt ab', 'abfahren'],
      topic: 'weil-order',
      explanation: 'الفعل المنفصل يتّصل في الآخر: [[abfährt]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بالفعل: [[Ich lerne Deutsch, weil ich in Wien arbeiten ___.]] '
          '(möchte)',
      answer: 'möchte',
      topic: 'weil-order',
      explanation: 'الفعل المساعد المصرَّف في الآخر، بعد المصدر.',
    ),
    WordOrderExercise(
      sentence: 'Ich bin gestresst, weil ich viel arbeite.',
      translation: 'أنا تحت الضغط لأنّي أعمل كثيراً.',
      topic: 'weil-order',
      explanation:
          'بعد [[weil]] جملة فرعية، فيذهب الفعل المصرَّف إلى آخرها: [[weil '
          'ich viel arbeite]].',
    ),
    FillBlankExercise(
      sentence: 'Weil ich Hunger habe, ___ ich ein Brot.',
      translation: 'لأنّي جائع آكل خبزاً.',
      answer: 'esse',
      distractors: ['ich esse', 'isst'],
      topic: 'weil-order',
      explanation:
          'بعد جملة [[weil]] في البداية يأتي الفعل الرئيسي أوّلاً: '
          '[[…, esse ich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie weint, weil sie traurig ist.',
      distractors: [
        'Sie weint, weil ist sie traurig.',
        'Sie weint, weil sie ist traurig.',
      ],
      optionsAreGerman: true,
      topic: 'weil-order',
      explanation:
          'بعد [[weil]] جملة فرعية، فيذهب الفعل المصرَّف إلى آخرها: [[weil '
          'sie traurig ist]].',
    ),
    // ── weil أم denn أم deshalb ──
    FillBlankExercise(
      sentence: 'Ich trinke Kaffee, ___ ich bin müde.',
      translation: 'أشرب القهوة لأنّي متعب.',
      answer: 'denn',
      distractors: ['weil', 'deshalb'],
      topic: 'weil-denn-deshalb',
      explanation: 'الفعل [[bin]] في المكان الثاني، إذن [[denn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي يأتي بعد [[deshalb]] مباشرة؟',
      answer: 'الفعل المصرَّف',
      distractors: ['الفاعل', 'آخر الجملة'],
      topic: 'weil-denn-deshalb',
      explanation: '[[…, deshalb bleibe ich zu Hause.]]',
    ),
    FillBlankExercise(
      sentence: 'Der Bus kommt nicht, ___ gehen wir zu Fuß.',
      translation: 'الحافلة لا تأتي، لذلك نمشي على الأقدام.',
      answer: 'deshalb',
      distractors: ['denn', 'weil'],
      topic: 'weil-denn-deshalb',
      explanation: 'نتيجة، والفعل [[gehen]] بعدها مباشرة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich habe viel Stress, ___ schlafe ich schlecht.]]',
      answer: 'deshalb',
      topic: 'weil-denn-deshalb',
      explanation: 'نتيجة، والفعل بعدها: [[deshalb schlafe ich]].',
    ),
    WordOrderExercise(
      sentence: 'Er ist krank, deshalb kommt er nicht.',
      translation: 'هو مريض، لذلك لا يأتي.',
      topic: 'weil-denn-deshalb',
      explanation:
          '[[deshalb]] في المكان الأول، فيأتي الفعل بعدها مباشرة ثم الفاعل: '
          '[[deshalb kommt er]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ist stolz, ___ ihr Sohn hat gewonnen.',
      translation: 'هي فخورة لأنّ ابنها فاز.',
      answer: 'denn',
      distractors: ['weil', 'deshalb'],
      topic: 'weil-denn-deshalb',
      explanation: 'الترتيب العادي ([[hat]] في المكان الثاني): [[denn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich bin sauer, denn du bist zu spät.',
      distractors: [
        'Ich bin sauer, denn du zu spät bist.',
        'Ich bin sauer, deshalb du bist zu spät.',
      ],
      optionsAreGerman: true,
      topic: 'weil-denn-deshalb',
      explanation: 'مع [[denn]] لا يتغيّر الترتيب.',
    ),
    FillBlankExercise(
      sentence: 'Wir haben gewonnen, ___ feiern wir heute.',
      translation: 'فزنا، لذلك نحتفل اليوم.',
      answer: 'deshalb',
      distractors: ['weil', 'denn'],
      topic: 'weil-denn-deshalb',
      explanation:
          'الاحتفال نتيجة الفوز: [[deshalb]]. وبعدها الفعل مباشرة ثم الفاعل: '
          '[[deshalb feiern wir]].',
    ),
  ],
  words: a2WeilWords,
);
