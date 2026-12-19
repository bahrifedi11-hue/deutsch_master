import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_past_regular.dart';

const b1PastRegular = Lesson(
  id: 'b1-01-past-regular',
  levelCode: 'B1',
  title: 'ذكريات الطفولة: الماضي المنتظم',
  titleGerman: 'Präteritum: regelmäßige Verben',
  sections: [
    ExplanationSection(
      title: 'الجذر + te + النهاية',
      body:
          'نحذف [[-en]] من المصدر، ثمّ نزيد [[-te]] والنهاية. مع [[ich]] '
          'و[[er/sie/es]] لا نهاية بعد [[-te]]، فالصيغتان متشابهتان:',
      phrases: [
        Phrase('ich machte · er/sie/es machte', 'بلا نهاية بعد [[-te]]'),
        Phrase('du machtest · ihr machtet', 'النهاية [[-st]] و[[-t]]'),
        Phrase('wir machten · sie/Sie machten', 'النهاية [[-n]]'),
      ],
    ),
    ExplanationSection(
      title: 'متى نزيد e؟',
      body:
          'إذا انتهى الجذر بـ[[d]] أو [[t]]، نزيد [[e]] قبل [[-te]] ليسهل '
          'النطق:\n'
          '[[arbeiten → arbeitete]]، [[reden → redete]]\n'
          'وكذلك مع أفعال مثل [[öffnen → öffnete]] و[[regnen → regnete]].',
    ),
    ExplanationSection(
      title: 'متى نستعمل Präteritum؟',
      body:
          'في السرد المكتوب: القصص والسيرة والأخبار:\n'
          '[[Als Kind spielte ich jeden Tag draußen.]]\n'
          'وفي الكلام اليومي نستعمل Perfekt عادةً:\n'
          '[[Als Kind habe ich jeden Tag draußen gespielt.]]\n'
          'المعنى واحد، والفرق في الأسلوب. أمّا [[sein]] و[[haben]] والأفعال '
          'المساعدة، فتبقى في Präteritum في الكلام أيضاً.',
    ),
  ],
  examples: [
    Phrase(
      'Als Kind spielte ich jeden Tag draußen.',
      'عندما كنت طفلاً كنت ألعب في الخارج كلّ يوم.',
    ),
    Phrase(
      'Meine Eltern arbeiteten viel, deshalb kochte meine Oma für uns.',
      'كان والداي يعملان كثيراً، لذلك كانت جدّتي تطبخ لنا.',
    ),
    Phrase(
      'Im Sommer besuchten wir oft unsere Großeltern.',
      'في الصيف كنّا نزور جدّينا كثيراً.',
    ),
    Phrase(
      'Abends redeten wir lange und lachten viel.',
      'في المساء كنّا نتحدّث طويلاً ونضحك كثيراً.',
    ),
    Phrase(
      'Es regnete, trotzdem spielten die Kinder im Garten.',
      'كانت السماء تمطر، ومع ذلك كان الأطفال يلعبون في الحديقة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Als Kind ___ ich gern Fußball.',
      translation: 'عندما كنت طفلاً كنت أحبّ لعب كرة القدم.',
      answer: 'spielte',
      distractors: ['spielten', 'spieltet'],
      explanation: 'مع [[ich]]: الجذر + [[-te]] بلا نهاية أخرى: [[spielte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Präteritum من [[arbeiten]] مع [[er]]؟',
      answer: 'er arbeitete',
      distractors: ['er arbeitte', 'er arbeitetet'],
      optionsAreGerman: true,
      explanation: 'الجذر ينتهي بـ[[t]]، فنزيد [[e]]: [[arbeit-e-te]].',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ jeden Sonntag unsere Tante.',
      translation: 'كنّا نزور عمّتنا كلّ يوم أحد.',
      answer: 'besuchten',
      distractors: ['besuchte', 'besuchtet'],
      explanation: 'مع [[wir]] النهاية [[-n]] بعد [[-te]]: [[besuchten]].',
    ),
    WordOrderExercise(
      sentence: 'Mein Vater erzählte uns eine Geschichte.',
      translation: 'حكى لنا أبي قصّة.',
      explanation:
          'الفعل [[erzählte]] في المكان الثاني، ثمّ الشخص في Dativ ([[uns]])، '
          'ثمّ الشيء.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Gestern ___ es den ganzen Tag.]] (regnen، Präteritum)',
      answer: 'regnete',
      explanation: 'نزيد [[e]] قبل [[-te]]: [[regnen → regnete]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ihr ___ damals immer laute Musik.',
      translation: 'كنتم في ذلك الوقت تسمعون موسيقى صاخبة دائماً.',
      answer: 'hörtet',
      distractors: ['hörte', 'hörten'],
      topic: 'regular-endings',
    ),
    FillBlankExercise(
      sentence: 'Meine Großmutter ___ immer ruhig mit uns.',
      translation: 'كانت جدّتي تتحدّث معنا بهدوء دائماً.',
      answer: 'redete',
      distractors: ['redte', 'redeten'],
      topic: 'e-insertion',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نستعمل Präteritum مع أغلب الأفعال؟',
      answer: 'في قصّة مكتوبة',
      distractors: ['في مكالمة مع صديق', 'في خطّة للغد'],
      topic: 'written-or-spoken',
    ),
    WordOrderExercise(
      sentence: 'Als Kind wohnte ich bei meinen Großeltern.',
      translation: 'عندما كنت طفلاً كنت أسكن عند جدّيّ.',
      topic: 'regular-endings',
    ),
    FillBlankExercise(
      sentence: 'Die Lehrerin ___ die Tür und lachte.',
      translation: 'فتحت المعلّمة الباب وضحكت.',
      answer: 'öffnete',
      distractors: ['öffnte', 'öffneten'],
      topic: 'e-insertion',
    ),
  ],
  support: [
    // ── النهايات ──
    FillBlankExercise(
      sentence: 'Du ___ früher sehr gut Klavier.',
      translation: 'كنت في الماضي تعزف البيانو جيّداً جدّاً.',
      answer: 'spieltest',
      distractors: ['spieltet', 'spielte'],
      topic: 'regular-endings',
      explanation: 'مع [[du]] النهاية [[-st]] بعد [[-te]]: [[spieltest]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صيغتين متشابهتان في Präteritum؟',
      answer: 'ich machte / er machte',
      distractors: ['ich machte / wir machte', 'du machte / ihr machte'],
      optionsAreGerman: true,
      topic: 'regular-endings',
      explanation: 'مع [[ich]] و[[er/sie/es]] لا نهاية بعد [[-te]].',
    ),
    FillBlankExercise(
      sentence: 'Meine Geschwister ___ in einem kleinen Dorf.',
      translation: 'كان إخوتي يسكنون في قرية صغيرة.',
      answer: 'wohnten',
      distractors: ['wohnte', 'wohntet'],
      topic: 'regular-endings',
      explanation: 'الفاعل جمع: [[sie wohnten]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Meine Mutter ___ jeden Tag für uns.]] (kochen، Präteritum)',
      answer: 'kochte',
      topic: 'regular-endings',
      explanation: 'مع [[sie]] (هي): [[kochte]]، مثل [[ich kochte]].',
    ),
    WordOrderExercise(
      sentence: 'Wir lernten zusammen für die Prüfung.',
      translation: 'كنّا نتعلّم معاً للامتحان.',
      topic: 'regular-endings',
      explanation: 'مع [[wir]]: [[lernten]]، والفعل في المكان الثاني.',
    ),
    FillBlankExercise(
      sentence: 'Als Kind ___ ich mir einen Hund.',
      translation: 'عندما كنت طفلاً كنت أتمنّى أن يكون لي كلب.',
      answer: 'wünschte',
      distractors: ['wünschten', 'wünschtest'],
      topic: 'regular-endings',
      explanation: 'مع [[ich]]: [[wünschte]] بلا نهاية أخرى.',
    ),
    // ── e زائدة ──
    FillBlankExercise(
      sentence: 'Meine Eltern ___ beide in einer Fabrik.',
      translation: 'كان والداي يعملان كلاهما في مصنع.',
      answer: 'arbeiteten',
      distractors: ['arbeitten', 'arbeitete'],
      topic: 'e-insertion',
      explanation: 'الجذر ينتهي بـ[[t]] والفاعل جمع: [[arbeit-e-te-n]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يحتاج إلى [[e]] قبل [[-te]]؟',
      answer: 'warten',
      distractors: ['lachen', 'wohnen'],
      optionsAreGerman: true,
      topic: 'e-insertion',
      explanation: 'الجذر [[wart-]] ينتهي بـ[[t]]: [[wartete]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ___ lange auf den Bus.]] (warten، Präteritum)',
      answer: 'wartete',
      topic: 'e-insertion',
      explanation: 'الجذر ينتهي بـ[[t]]: [[wart-e-te]].',
    ),
    FillBlankExercise(
      sentence: 'Das Essen ___ früher nur drei Euro.',
      translation: 'كان الطعام في الماضي بثلاثة يوروهات فقط.',
      answer: 'kostete',
      distractors: ['kostte', 'kosteten'],
      topic: 'e-insertion',
      explanation: 'الجذر [[kost-]] ينتهي بـ[[t]]: [[kostete]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Präteritum من [[reden]] مع [[wir]]؟',
      answer: 'wir redeten',
      distractors: ['wir redten', 'wir redete'],
      optionsAreGerman: true,
      topic: 'e-insertion',
      explanation: 'الجذر ينتهي بـ[[d]]: نزيد [[e]]، والنهاية [[-n]].',
    ),
    // ── مكتوب أم محكي ──
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب قصّة مكتوبة عن الماضي؟',
      answer: 'Der Junge lachte und öffnete das Fenster.',
      distractors: [
        'Der Junge lacht und öffnet das Fenster.',
        'Der Junge wird lachen und das Fenster öffnen.',
      ],
      optionsAreGerman: true,
      topic: 'written-or-spoken',
      explanation: 'في السرد المكتوب: Präteritum ([[lachte]]، [[öffnete]]).',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق بين [[ich spielte]] و[[ich habe gespielt]]؟',
      answer: 'المعنى واحد، والأوّل للكتابة غالباً',
      distractors: ['الأوّل للمستقبل', 'الثاني للأمر'],
      topic: 'written-or-spoken',
      explanation:
          'الاثنان للماضي: Präteritum في السرد المكتوب، وPerfekt في الكلام.',
    ),
    FillBlankExercise(
      sentence: 'Hast du gestern Tennis ___?',
      translation: 'هل لعبت التنس أمس؟',
      answer: 'gespielt',
      distractors: ['spielte', 'spieltest'],
      topic: 'written-or-spoken',
      explanation: 'سؤال في الكلام اليومي: Perfekt، [[haben]] + Partizip II.',
    ),
    TypingExercise(
      prompt:
          'حوّل إلى Präteritum: [[Ich habe viel gelacht.]] ← '
          '[[Ich ___ viel.]]',
      answer: 'lachte',
      topic: 'written-or-spoken',
      explanation: '[[ich habe gelacht]] في السرد المكتوب: [[ich lachte]].',
    ),
  ],
  words: b1PastRegularWords,
);
