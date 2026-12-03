import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_present_irregular.dart';

const a1PresentIrregular = Lesson(
  id: 'a1-03-present-irregular',
  levelCode: 'A1',
  titleArabic: 'المضارع: تغيّر حرف العلّة',
  titleGerman: 'Präsens: Vokalwechsel',
  sections: [
    ExplanationSection(
      title: 'تغيير مع du و er/sie/es فقط',
      body:
          'في بعض الأفعال يتغيّر حرف العلّة في الجذع، لكن مع [[du]] و[[er/sie/es]] '
          'فقط. بقية الضمائر عادية: [[ich nehme, wir nehmen, ihr nehmt]].\n'
          'النهايات نفسها التي تعلّمتها في الدرس السابق.',
    ),
    ExplanationSection(
      title: 'e ← i',
      body:
          'يصبح [[e]] حرف [[i]]: [[nehmen → du nimmst, er nimmt]]، '
          '[[geben → er gibt]]، [[helfen → er hilft]]، [[treffen → er trifft]].\n'
          'وكذلك [[sprechen → er spricht]] و[[essen → er isst]] من A0.',
      phrases: [
        Phrase('ich nehme', 'أنا آخذ'),
        Phrase('du nimmst', 'أنت تأخذ'),
        Phrase('er nimmt', 'هو يأخذ'),
        Phrase('wir nehmen', 'نحن نأخذ'),
      ],
    ),
    ExplanationSection(
      title: 'e ← ie',
      body:
          'يصبح [[e]] حرفين [[ie]] (يُنطق «إي» طويلة): [[sehen → du siehst, er sieht]]، '
          '[[empfehlen → er empfiehlt]]، [[stehlen → er stiehlt]]، '
          'و[[lesen → er liest]].',
      phrases: [Phrase('du siehst', 'أنت ترى'), Phrase('er sieht', 'هو يرى')],
    ),
    ExplanationSection(
      title: 'a ← ä و au ← äu',
      body:
          'يصبح [[a]] حرف [[ä]]: [[tragen → er trägt]]، [[waschen → er wäscht]]، '
          '[[fahren → er fährt]].\n'
          'و[[au]] يصبح [[äu]]: [[laufen → du läufst, er läuft]].',
      phrases: [
        Phrase('du trägst', 'أنت تحمل'),
        Phrase('er wäscht', 'هو يغسل'),
        Phrase('sie läuft', 'هي تجري'),
      ],
    ),
    ExplanationSection(
      title: 'فعلان شاذّان: wissen و werden',
      body:
          '[[wissen]] (يعرف معلومة): [[ich weiß, du weißt, er weiß]]. لاحظ أن '
          '[[ich]] و[[er]] بلا نهاية.\n'
          '[[werden]] (يصبح): [[ich werde, du wirst, er wird]].',
      phrases: [
        Phrase('ich weiß', 'أنا أعرف'),
        Phrase('er weiß', 'هو يعرف'),
        Phrase('du wirst', 'أنت تصبح'),
        Phrase('sie wird', 'هي تصبح'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Nimmst du den Bus oder das Taxi?',
      'هل تأخذ الحافلة أم سيارة الأجرة؟',
    ),
    Phrase('Der Kellner empfiehlt die Suppe.', 'النادل ينصح بالحساء.'),
    Phrase('Lara trägt heute einen Hut.', 'لارا تلبس اليوم قبّعة.'),
    Phrase('Weißt du, wo der Bahnhof ist?', 'هل تعرف أين المحطة؟'),
    Phrase('Mein Sohn wird morgen zehn.', 'ابني سيبلغ العاشرة غداً.'),
    Phrase('Wir helfen dir gern.', 'نساعدك بكل سرور.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Er ___ den Zug um acht.',
      translation: 'يأخذ القطار في الثامنة.',
      answer: 'nimmt',
      distractors: ['nehmt', 'nimm'],
      explanation: '[[nehmen]] يتغيّر مع [[er]]: [[e → i]]، وتتضاعف [[m]]: [[er nimmt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[du]] + [[sehen]]',
      answer: 'du siehst',
      distractors: ['du sehst', 'du sihst'],
      optionsAreGerman: true,
      explanation: '[[sehen]] من نوع [[e → ie]]: [[du siehst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wir fahren nach Hamburg.',
      distractors: ['Wir fähren nach Hamburg.', 'Wir fährt nach Hamburg.'],
      optionsAreGerman: true,
      explanation:
          'التغيير [[a → ä]] مع [[du]] و[[er/sie/es]] فقط. مع [[wir]] يبقى '
          'الفعل عادياً: [[wir fahren]].',
    ),
    WordOrderExercise(
      sentence: 'Weißt du die Antwort?',
      translation: 'هل تعرف الجواب؟',
      explanation:
          '[[wissen]] شاذّ: [[du weißt]]. وفي سؤال نعم/لا يأتي الفعل أولاً.',
    ),
    TypingExercise(
      prompt: 'اكتب: «هي تساعد» ([[helfen]])',
      answer: 'sie hilft',
      explanation: '[[helfen]] من نوع [[e → i]]: [[sie hilft]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Du ___ mir das Buch.',
      translation: 'أنت تعطيني الكتاب.',
      answer: 'gibst',
      distractors: ['gebst', 'gibt'],
      topic: 'e-i',
    ),
    FillBlankExercise(
      sentence: 'Was ___ der Kellner?',
      translation: 'بماذا ينصح النادل؟',
      answer: 'empfiehlt',
      distractors: ['empfehlt', 'empfiehle'],
      topic: 'e-ie',
    ),
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[er]] + [[waschen]]',
      answer: 'er wäscht',
      distractors: ['er wascht', 'er wäschen'],
      optionsAreGerman: true,
      topic: 'a-ae',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ es nicht.',
      translation: 'لا أعرف.',
      answer: 'weiß',
      distractors: ['weiße', 'wisse'],
      topic: 'irregular',
    ),
    WordOrderExercise(
      sentence: 'Triffst du heute deine Freunde?',
      translation: 'هل تلتقي أصدقاءك اليوم؟',
      topic: 'e-i',
    ),
  ],
  support: [
    // ── e → i ──
    FillBlankExercise(
      sentence: 'Sie ___ ihrer Mutter in der Küche.',
      translation: 'هي تساعد أمّها في المطبخ.',
      answer: 'hilft',
      distractors: ['helft', 'helfen'],
      topic: 'e-i',
      explanation: '[[helfen]] مع [[sie]] (هي): [[e → i]]، فنقول [[hilft]].',
    ),
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[du]] + [[vergessen]]',
      answer: 'du vergisst',
      distractors: ['du vergesst', 'du vergissst'],
      optionsAreGerman: true,
      topic: 'e-i',
      explanation:
          '[[vergessen]] من نوع [[e → i]]: [[du vergisst]]. والجذع ينتهي بـ'
          '[[ss]]، فيأخذ [[du]] حرف [[-t]] فقط.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ihr nehmt den Zug.',
      distractors: ['Ihr nimmt den Zug.', 'Ihr nimmst den Zug.'],
      optionsAreGerman: true,
      topic: 'e-i',
      explanation: 'مع [[ihr]] لا يتغيّر حرف العلّة: [[ihr nehmt]]. التغيير مع [[du]] و[[er]] فقط.',
    ),
    TypingExercise(
      prompt: 'اكتب: «هو يرمي» ([[werfen]])',
      answer: 'er wirft',
      topic: 'e-i',
      explanation: '[[werfen]] من نوع [[e → i]]: [[er wirft]].',
    ),
    // ── e → ie ──
    FillBlankExercise(
      sentence: '___ du den Bus dort?',
      translation: 'هل ترى الحافلة هناك؟',
      answer: 'Siehst',
      distractors: ['Sehst', 'Sieht'],
      topic: 'e-ie',
      explanation: '[[sehen]] مع [[du]]: [[siehst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[er]] + [[stehlen]]',
      answer: 'er stiehlt',
      distractors: ['er stehlt', 'er stihlt'],
      optionsAreGerman: true,
      topic: 'e-ie',
      explanation: '[[stehlen]] من نوع [[e → ie]]: [[er stiehlt]].',
    ),
    WordOrderExercise(
      sentence: 'Meine Schwester liest ein Buch.',
      translation: 'أختي تقرأ كتاباً.',
      topic: 'e-ie',
      explanation: '[[lesen]] مع [[sie]] (هي): [[liest]].',
    ),
    TypingExercise(
      prompt: 'اكتب: «هي ترى» ([[sehen]])',
      answer: 'sie sieht',
      topic: 'e-ie',
      explanation: '[[sehen]] من نوع [[e → ie]]: [[sie sieht]].',
    ),
    // ── a → ä ──
    FillBlankExercise(
      sentence: 'Mein Vater ___ eine Brille.',
      translation: 'أبي يلبس نظّارة.',
      answer: 'trägt',
      distractors: ['tragt', 'tragen'],
      topic: 'a-ae',
      explanation: '[[tragen]] مع [[er]]: [[a → ä]]، فنقول [[trägt]].',
    ),
    FillBlankExercise(
      sentence: 'Du ___ sehr schnell!',
      translation: 'أنت تجري بسرعة كبيرة!',
      answer: 'läufst',
      distractors: ['laufst', 'läuft'],
      topic: 'a-ae',
      explanation: '[[laufen]] مع [[du]]: [[au → äu]]، فنقول [[läufst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Oma bäckt einen Kuchen.',
      distractors: ['Oma backt einen Kuchen.', 'Oma bäcken einen Kuchen.'],
      optionsAreGerman: true,
      topic: 'a-ae',
      explanation: '[[backen]] مع [[sie]] (هي): [[bäckt]].',
    ),
    TypingExercise(
      prompt: 'اكتب: «هو يسقط» ([[fallen]])',
      answer: 'er fällt',
      topic: 'a-ae',
      explanation: '[[fallen]] من نوع [[a → ä]]: [[er fällt]].',
    ),
    // ── wissen / werden ──
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[er]] + [[wissen]]',
      answer: 'er weiß',
      distractors: ['er weißt', 'er wisst'],
      optionsAreGerman: true,
      topic: 'irregular',
      explanation: '[[wissen]] شاذّ: [[ich weiß, du weißt, er weiß]]. مع [[er]] بلا نهاية.',
    ),
    FillBlankExercise(
      sentence: 'Meine Tochter ___ bald Ärztin.',
      translation: 'ابنتي ستصبح طبيبة قريباً.',
      answer: 'wird',
      distractors: ['werdet', 'wirdt'],
      topic: 'irregular',
      explanation: '[[werden]] شاذّ: [[du wirst, er/sie wird]].',
    ),
    FillBlankExercise(
      sentence: '___ du, wo Ali wohnt?',
      translation: 'هل تعرف أين يسكن علي؟',
      answer: 'Weißt',
      distractors: ['Weiß', 'Wisst'],
      topic: 'irregular',
      explanation: '[[wissen]] مع [[du]]: [[weißt]].',
    ),
  ],
  words: a1PresentIrregularWords,
);
