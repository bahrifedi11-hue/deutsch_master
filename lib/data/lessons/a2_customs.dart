import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_customs.dart';

const a2Customs = Lesson(
  id: 'a2-34-customs',
  levelCode: 'A2',
  titleArabic: 'العادات والذكريات: als و wenn',
  titleGerman: 'Bräuche: als und wenn',
  sections: [
    ExplanationSection(
      title: 'als: مرّة واحدة في الماضي',
      body:
          '[[als]] (عندما) لحدث حصل مرّة واحدة، أو لمرحلة واحدة في الماضي:\n'
          '[[Als ich zehn war, haben wir in Tunis gewohnt.]]\n'
          '[[Als wir in Berlin angekommen sind, war es kalt.]]',
    ),
    ExplanationSection(
      title: 'wenn: كلّما، أو في الحاضر والمستقبل',
      body: '[[wenn]] لحدث يتكرّر في الماضي، أو للحاضر والمستقبل:',
      phrases: [
        Phrase(
          'Wenn Ramadan war, haben wir immer zusammen gegessen.',
          'كلّما جاء رمضان كنّا نأكل معاً دائماً (تكرار في الماضي).',
        ),
        Phrase(
          'Wenn ich Zeit habe, besuche ich meine Oma.',
          'عندما يكون عندي وقت أزور جدّتي (الحاضر).',
        ),
        Phrase(
          'Als ich Kind war, … / Jedes Mal, wenn …',
          'مرّة واحدة: [[als]] · كلّ مرّة: [[wenn]]',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ترتيب الجملة',
      body:
          'الفعل في آخر جملة [[als]] أو [[wenn]]. وإذا بدأنا بها يأتي '
          'الفعل الرئيسي أوّلاً بعد الفاصلة:\n'
          '[[Als ich klein war, habe ich Karneval geliebt.]]',
    ),
  ],
  examples: [
    Phrase(
      'Als ich fünf Jahre alt war, habe ich zum ersten Mal gefastet.',
      'عندما كان عمري خمس سنوات صمتُ لأوّل مرّة.',
    ),
    Phrase(
      'Wenn das Fest war, haben wir immer neue Kleider bekommen.',
      'كلّما جاء العيد كنّا نحصل دائماً على ملابس جديدة.',
    ),
    Phrase(
      'Als wir nach Deutschland gekommen sind, war alles fremd.',
      'عندما جئنا إلى ألمانيا كان كلّ شيء غريباً.',
    ),
    Phrase(
      'Wenn Silvester ist, gibt es ein Feuerwerk.',
      'عندما تكون ليلة رأس السنة تكون هناك ألعاب نارية.',
    ),
    Phrase(
      'Jedes Mal, wenn ich bei meiner Oma war, gab es Süßigkeiten.',
      'في كلّ مرّة كنت عند جدّتي كانت هناك حلوى.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ ich zwölf war, sind wir nach Hamburg gezogen.',
      translation: 'عندما كان عمري اثنتي عشرة سنة انتقلنا إلى هامبورغ.',
      answer: 'Als',
      distractors: ['Wenn', 'Wann'],
      explanation: 'مرحلة واحدة في الماضي: [[als]].',
    ),
    MultipleChoiceExercise(
      prompt:
          'أكمل: [[___ Weihnachten war, haben wir immer Plätzchen gebacken.]]',
      answer: 'Wenn',
      distractors: ['Als', 'Wann'],
      optionsAreGerman: true,
      explanation: 'كلّما (تكرار في الماضي): [[wenn]].',
    ),
    FillBlankExercise(
      sentence: 'Als ich Kind war, ___ ich gern auf den Jahrmarkt gegangen.',
      translation: 'عندما كنت طفلاً كنت أحبّ الذهاب إلى السوق الموسمية.',
      answer: 'bin',
      distractors: ['ich bin', 'habe'],
      explanation:
          'بعد جملة [[als]]: الفعل [[bin]] أوّلاً، و[[gehen]] مع [[sein]].',
    ),
    WordOrderExercise(
      sentence: 'Wenn ich Zeit habe, besuche ich meine Eltern.',
      translation: 'عندما يكون عندي وقت أزور والديّ.',
      explanation: 'الحاضر: [[wenn]]، والفعل الرئيسي أوّلاً بعد الفاصلة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ wir in Berlin angekommen sind, hat es geschneit.]]',
      answer: 'Als',
      explanation: 'حدث واحد في الماضي: [[als]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ meine Schwester geheiratet hat, waren 200 Gäste da.',
      translation: 'عندما تزوّجت أختي حضر مئتا ضيف.',
      answer: 'Als',
      distractors: ['Wenn', 'Wann'],
      topic: 'als-wenn',
    ),
    FillBlankExercise(
      sentence: '___ wir Oma besucht haben, hat sie immer Kuchen gebacken.',
      translation: 'كلّما زرنا جدّتي كانت تخبز الكعك دائماً.',
      answer: 'Wenn',
      distractors: ['Als', 'Wann'],
      topic: 'als-wenn',
    ),
    FillBlankExercise(
      sentence: '___ du morgen kommst, bring bitte Brot mit.',
      translation: 'عندما تأتي غداً أحضر خبزاً معك من فضلك.',
      answer: 'Wenn',
      distractors: ['Als', 'Wann'],
      topic: 'als-wenn',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Als ich jung war, habe ich viel getanzt.',
      distractors: [
        'Als ich jung war, ich habe viel getanzt.',
        'Als ich war jung, habe ich viel getanzt.',
      ],
      optionsAreGerman: true,
      topic: 'word-order',
    ),
    WordOrderExercise(
      sentence: 'Als ich nach Deutschland gekommen bin, war ich zwanzig.',
      translation: 'عندما جئت إلى ألمانيا كان عمري عشرين سنة.',
      topic: 'word-order',
    ),
  ],
  support: [
    // ── als أم wenn ──
    FillBlankExercise(
      sentence: '___ ich das erste Mal Karneval gefeiert habe, war ich sechs.',
      translation: 'عندما احتفلت بالكرنفال أوّل مرّة كان عمري ستّ سنوات.',
      answer: 'Als',
      distractors: ['Wenn', 'Wann'],
      topic: 'als-wenn',
      explanation: 'مرّة واحدة في الماضي: [[als]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نستعمل [[als]]؟',
      answer: 'لحدث واحد أو مرحلة واحدة في الماضي',
      distractors: ['لحدث يتكرّر', 'للمستقبل'],
      topic: 'als-wenn',
      explanation: '[[Als ich klein war, …]]',
    ),
    FillBlankExercise(
      sentence: 'Jedes Mal, ___ es geschneit hat, haben wir draußen gespielt.',
      translation: 'في كلّ مرّة تساقط فيها الثلج كنّا نلعب في الخارج.',
      answer: 'wenn',
      distractors: ['als', 'wann'],
      topic: 'als-wenn',
      explanation: '[[jedes Mal]]: تكرار، إذن [[wenn]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ ich im Urlaub bin, schlafe ich lange.]] (الحاضر)',
      answer: 'Wenn',
      topic: 'als-wenn',
      explanation: 'في الحاضر دائماً [[wenn]].',
    ),
    WordOrderExercise(
      sentence: 'Als mein Sohn geboren wurde, war ich sehr glücklich.',
      translation: 'عندما وُلد ابني كنت سعيداً جدّاً.',
      topic: 'als-wenn',
      explanation: 'حدث واحد: [[als]].',
    ),
    FillBlankExercise(
      sentence:
          '___ das Zuckerfest war, haben wir immer die Verwandten besucht.',
      translation: 'كلّما جاء عيد الفطر كنّا نزور الأقارب دائماً.',
      answer: 'Wenn',
      distractors: ['Als', 'Wann'],
      topic: 'als-wenn',
      explanation: 'كلّ سنة (تكرار): [[wenn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[___ wir 2015 umgezogen sind, war ich traurig.]]',
      answer: 'Als',
      distractors: ['Wenn', 'Wann'],
      optionsAreGerman: true,
      topic: 'als-wenn',
      explanation: 'حدث واحد بتاريخ محدّد: [[als]].',
    ),
    FillBlankExercise(
      sentence: '___ ich nervös bin, trinke ich Tee.',
      translation: 'عندما أكون متوتّراً أشرب الشاي.',
      answer: 'Wenn',
      distractors: ['Als', 'Wann'],
      topic: 'als-wenn',
      explanation: 'الحاضر: [[wenn]].',
    ),
    // ── ترتيب الجملة ──
    FillBlankExercise(
      sentence: 'Als ich in Kairo ___, habe ich Arabisch gelernt.',
      translation: 'عندما كنت في القاهرة تعلّمت العربية.',
      answer: 'war',
      distractors: ['bin', 'ist'],
      topic: 'word-order',
      explanation: 'الفعل في آخر جملة [[als]]: [[war]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يأتي بعد الفاصلة إذا بدأت الجملة بـ[[als]]؟',
      answer: 'الفعل الرئيسي المصرَّف',
      distractors: ['الفاعل', 'المصدر'],
      topic: 'word-order',
      explanation: '[[Als …, habe ich …]]',
    ),
    FillBlankExercise(
      sentence: 'Wenn Besuch da war, ___ meine Mutter immer viel gekocht.',
      translation: 'كلّما جاء الضيوف كانت أمّي تطبخ كثيراً دائماً.',
      answer: 'hat',
      distractors: ['ist', 'meine Mutter hat'],
      topic: 'word-order',
      explanation: 'بعد جملة [[wenn]]: الفعل [[hat]] أوّلاً.',
    ),
    TypingExercise(
      prompt: 'أكمل بالفعل: [[Als ich klein ___, hatte ich Angst vor dem Feuerwerk.]]',
      answer: 'war',
      topic: 'word-order',
      explanation: 'الفعل في آخر جملة [[als]].',
    ),
    WordOrderExercise(
      sentence: 'Wenn es Fastenbrechen gab, ist die ganze Familie gekommen.',
      translation: 'كلّما كان الإفطار تأتي العائلة كلّها.',
      topic: 'word-order',
      explanation: '[[…, ist die ganze Familie gekommen]]: الفعل أوّلاً.',
    ),
    FillBlankExercise(
      sentence: 'Als wir geheiratet ___, war ich 25.',
      translation: 'عندما تزوّجنا كان عمري خمساً وعشرين.',
      answer: 'haben',
      distractors: ['sind', 'hat'],
      topic: 'word-order',
      explanation: 'الفعل المساعد في الآخر: [[geheiratet haben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wenn ich Geburtstag habe, feiere ich mit Freunden.',
      distractors: [
        'Wenn ich habe Geburtstag, feiere ich mit Freunden.',
        'Wenn ich Geburtstag habe, ich feiere mit Freunden.',
      ],
      optionsAreGerman: true,
      topic: 'word-order',
      explanation: 'الفعل في آخر جملة [[wenn]]، ثمّ [[feiere ich]].',
    ),
  ],
  words: a2CustomsWords,
);
