import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_unreal_conditions.dart';

const b1UnrealConditions = Lesson(
  id: 'b1-33-unreal-conditions',
  levelCode: 'B1',
  title: 'البيئة والمناخ: لو … لـ',
  titleGerman: 'Irreale Bedingungen',
  sections: [
    ExplanationSection(
      title: 'واقعي أم غير واقعي؟',
      body:
          'تعلّمت الشرط الواقعي: [[Wenn es regnet, bleiben wir zu Hause.]] '
          '(المطر ممكن).\n'
          'أمّا إذا كان الشرط غير متحقّق الآن، فنستعمل Konjunktiv II في '
          'الجزأين:',
      phrases: [
        Phrase(
          'Wenn ich Zeit hätte, würde ich dir helfen.',
          'لو كان عندي وقت لساعدتك. (لكن ليس عندي وقت)',
        ),
        Phrase(
          'Wenn alle Rad fahren würden, wäre die Luft sauberer.',
          'لو ركب الجميع الدرّاجة لكان الهواء أنقى.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أيّ شكل؟',
      body:
          'مع [[sein]] و[[haben]] والأفعال المساعدة نستعمل [[wäre, hätte, '
          'könnte, müsste]]. ومع بقيّة الأفعال [[würde]] + المصدر.',
    ),
    ExplanationSection(
      title: 'بلا wenn',
      body:
          'يمكن حذف [[wenn]]، فيأتي الفعل المصرَّف أوّلاً. وكثيراً ما نبدأ '
          'الجزء الثاني بـ[[dann]]:',
      phrases: [
        Phrase(
          'Würden alle Rad fahren, gäbe es weniger Staus.',
          'لو ركب الجميع الدرّاجة لقلّ الازدحام.',
        ),
        Phrase(
          'Hätte ich Zeit, dann würde ich helfen.',
          'لو كان عندي وقت لساعدت.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الترتيب',
      body:
          'الفعل في آخر جملة [[wenn]]، وبعد الفاصلة يأتي فعل الجملة '
          'الرئيسية مباشرة. ويمكن عكس الجزأين: [[Ich würde dir helfen, '
          'wenn ich Zeit hätte.]]',
    ),
  ],
  examples: [
    Phrase(
      'Wenn Benzin teurer wäre, würden viele den Bus nehmen.',
      'لو كان البنزين أغلى لركب كثيرون الحافلة.',
    ),
    Phrase(
      'Wenn wir weniger Müll machen würden, wäre das Meer sauberer.',
      'لو أنتجنا قمامة أقلّ لكان البحر أنظف.',
    ),
    Phrase(
      'Was würdest du tun, wenn du Bürgermeister wärst?',
      'ماذا كنت ستفعل لو كنت رئيس بلدية؟',
    ),
    Phrase(
      'Hätten wir mehr Bäume, wäre es in der Stadt kühler.',
      'لو كانت عندنا أشجار أكثر لكان الجوّ في المدينة أبرد.',
    ),
    Phrase(
      'Ich würde mit dem Zug fahren, wenn er billiger wäre.',
      'كنت سأسافر بالقطار لو كان أرخص.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wenn ich reich ___, würde ich viele Bäume pflanzen.',
      translation: 'لو كنت غنياً لغرست أشجاراً كثيرة.',
      answer: 'wäre',
      distractors: ['bin', 'hätte'],
      explanation: 'الشرط غير واقعي، و[[reich sein]] من [[sein]]: [[wäre]].',
    ),
    FillBlankExercise(
      sentence: 'Wenn es mehr Busse gäbe, ___ ich das Auto verkaufen.',
      translation: 'لو كانت هناك حافلات أكثر لبعت السيّارة.',
      answer: 'würde',
      distractors: ['werde', 'wurde'],
      explanation: 'النتيجة أيضاً في Konjunktiv II: [[würde … verkaufen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعني أنّه ليس عندي وقت؟',
      answer: 'Wenn ich Zeit hätte, würde ich kommen.',
      distractors: [
        'Wenn ich Zeit habe, komme ich.',
        'Weil ich Zeit habe, komme ich.',
      ],
      optionsAreGerman: true,
      explanation: 'Konjunktiv II: الشرط غير متحقّق الآن.',
    ),
    WordOrderExercise(
      sentence: 'Wenn wir weniger fliegen würden, wäre die Luft besser.',
      translation: 'لو قلّلنا السفر بالطائرة لكان الهواء أفضل.',
      explanation:
          '[[fliegen würden]] في آخر جملة [[wenn]]، ثمّ [[wäre]] مباشرة.',
    ),
    TypingExercise(
      prompt:
          'أكمل (بلا [[wenn]]): [[___ ich ein Haus, würde ich Solarenergie '
          'nutzen.]] (haben)',
      answer: 'Hätte',
      explanation: 'بلا [[wenn]] يأتي الفعل أوّلاً: [[Hätte ich …]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          'Wenn die Stadt mehr Radwege ___, würden mehr Leute Rad fahren.',
      translation:
          'لو كانت في المدينة مسارات درّاجات أكثر لركب ناس أكثر الدرّاجة.',
      answer: 'hätte',
      distractors: ['hat', 'wäre'],
      topic: 'form',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ شرط واقعي وممكن؟',
      answer: 'Wenn es morgen regnet, bleiben wir hier.',
      distractors: [
        'Wenn es jetzt regnen würde, blieben wir hier.',
        'Wenn ich ein Vogel wäre, würde ich fliegen.',
      ],
      optionsAreGerman: true,
      topic: 'real-unreal',
    ),
    FillBlankExercise(
      sentence: 'Was würdest du machen, wenn du kein Handy ___?',
      translation: 'ماذا كنت ستفعل لو لم يكن عندك هاتف؟',
      answer: 'hättest',
      distractors: ['hast', 'wärst'],
      topic: 'form',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wäre das Wetter besser, würden wir baden.',
      distractors: [
        'Das Wetter wäre besser, wenn würden wir baden.',
        'Wäre das Wetter besser, wir würden baden wenn.',
      ],
      optionsAreGerman: true,
      topic: 'without-wenn',
    ),
    WordOrderExercise(
      sentence: 'Hätte ich mehr Geld, würde ich weniger arbeiten.',
      translation: 'لو كان عندي مال أكثر لعملت أقلّ.',
      topic: 'without-wenn',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Wenn alle das Licht ausmachen ___, würden wir Strom sparen.',
      translation: 'لو أطفأ الجميع الضوء لوفّرنا الكهرباء.',
      answer: 'würden',
      distractors: ['werden', 'wurden'],
      topic: 'form',
      explanation: '[[alle]] جمع: [[würden]] + المصدر.',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ dir helfen, wenn ich könnte.',
      translation: 'كنت سأساعدك لو استطعت.',
      answer: 'würde',
      distractors: ['werde', 'wurde'],
      topic: 'form',
      explanation: 'النتيجة غير الواقعية: [[würde]] + المصدر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wenn es weniger Autos gäbe, ___ es leiser.]] (sein)',
      answer: 'wäre',
      topic: 'form',
      explanation: 'Konjunktiv II من [[sein]]: [[wäre]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wenn ich du wäre, ___.]]',
      answer: 'würde ich das Rad nehmen',
      distractors: ['ich würde das Rad nehmen', 'nehme das Rad ich'],
      optionsAreGerman: true,
      topic: 'form',
      explanation: 'بعد الفاصلة يأتي الفعل مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Wenn ich älter wäre, dürfte ich Auto fahren.',
      translation: 'لو كنت أكبر سنّاً لجاز لي أن أقود السيّارة.',
      topic: 'form',
      explanation: '[[wäre]] في آخر الجزء الأوّل، و[[dürfte]] بعد الفاصلة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الواقع؟',
      german: 'Wenn ich einen Garten hätte, würde ich Gemüse pflanzen.',
      answer: 'ليس عند المتكلّم حديقة.',
      distractors: ['عند المتكلّم حديقة كبيرة.', 'كانت عند المتكلّم حديقة.'],
      topic: 'real-unreal',
      explanation: '[[hätte]]: الشرط غير متحقّق الآن.',
    ),
    FillBlankExercise(
      sentence: 'Wenn du morgen Zeit ___, gehen wir ins Museum.',
      translation: 'إذا كان عندك وقت غداً نذهب إلى المتحف.',
      answer: 'hast',
      distractors: ['hättest', 'wärst'],
      topic: 'real-unreal',
      explanation:
          'الشرط ممكن، والنتيجة في المضارع [[gehen]]: نستعمل [[hast]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Schade, ich bin krank. Wenn ich gesund wäre, ___.]]',
      answer: 'würde ich mitkommen',
      distractors: ['komme ich mit', 'kam ich mit'],
      optionsAreGerman: true,
      topic: 'real-unreal',
      explanation: 'المتكلّم مريض، فالنتيجة غير واقعية: [[würde]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق بين [[wenn es schneit]] و[[wenn es schneien würde]]؟',
      answer: 'Das Erste ist möglich, das Zweite nur gedacht.',
      distractors: [
        'Das Erste ist Vergangenheit, das Zweite Zukunft.',
        'Es gibt keinen Unterschied.',
      ],
      optionsAreGerman: true,
      topic: 'real-unreal',
      explanation: 'المضارع للشرط الممكن، وKonjunktiv II للشرط المتخيَّل.',
    ),
    TypingExercise(
      prompt:
          'أكمل (غير واقعي): [[Wenn die Erde eine Scheibe ___, würden wir '
          'hinunterfallen.]] (sein)',
      answer: 'wäre',
      topic: 'real-unreal',
      explanation: 'الأرض ليست مسطّحة: [[wäre]].',
    ),
    FillBlankExercise(
      sentence: '___ du näher, könnten wir uns öfter sehen.',
      translation: 'لو كنت تسكن أقرب لاستطعنا أن نلتقي أكثر.',
      answer: 'Wohntest',
      distractors: ['Wenn', 'Wohnen'],
      topic: 'without-wenn',
      explanation:
          'بلا [[wenn]] الفعل أوّلاً. وKonjunktiv II من [[wohnen]] هو '
          '[[wohntest]] (مثل Präteritum).',
    ),
    FillBlankExercise(
      sentence: '___ ich fliegen, wäre ich schnell bei dir.',
      translation: 'لو استطعت الطيران لكنت عندك بسرعة.',
      answer: 'Könnte',
      distractors: ['Kann', 'Wenn'],
      topic: 'without-wenn',
      explanation: 'الفعل أوّلاً في Konjunktiv II: [[könnte]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[___ wir in der Stadt, bräuchten wir kein Auto.]] (لو '
          'كنّا: sein)',
      answer: 'Wären',
      topic: 'without-wenn',
      explanation: 'بلا [[wenn]]: [[Wären wir …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'احذف [[wenn]]: [[Wenn er Hilfe hätte, wäre er froh.]]',
      answer: 'Hätte er Hilfe, wäre er froh.',
      distractors: [
        'Er hätte Hilfe, wäre er froh.',
        'Hätte er Hilfe, er wäre froh wenn.',
      ],
      optionsAreGerman: true,
      topic: 'without-wenn',
      explanation: 'الفعل أوّلاً، ثمّ الفاعل.',
    ),
    WordOrderExercise(
      sentence: 'Wäre das Brot billiger, würde ich mehr kaufen.',
      translation: 'لو كان الخبز أرخص لاشتريت أكثر.',
      topic: 'without-wenn',
      explanation: '[[wäre]] أوّلاً، وبعد الفاصلة [[würde]].',
    ),
  ],
  words: b1UnrealConditionsWords,
);
