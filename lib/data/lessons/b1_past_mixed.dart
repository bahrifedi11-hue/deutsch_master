import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_past_mixed.dart';

const b1PastMixed = Lesson(
  id: 'b1-03-past-mixed',
  levelCode: 'B1',
  title: 'مخترعون وباحثون: أفعال مختلطة ومنفصلة',
  titleGerman: 'Präteritum: Mischverben und trennbare Verben',
  sections: [
    ExplanationSection(
      title: 'الأفعال المختلطة',
      body:
          'بعض الأفعال تجمع بين الاثنين: يتغيّر الجذر، وتأخذ [[-te]] أيضاً. '
          'والنهايات كالأفعال المنتظمة ([[ich wusste, du wusstest, wir '
          'wussten]]):',
      phrases: [
        Phrase('denken → dachte', 'يفكّر'),
        Phrase('bringen → brachte', 'يُحضر'),
        Phrase('kennen → kannte', 'يعرف (شخصاً أو مكاناً)'),
        Phrase('wissen → wusste', 'يعلم (معلومة)'),
        Phrase('nennen → nannte', 'يسمّي'),
      ],
    ),
    ExplanationSection(
      title: 'الأفعال المنفصلة',
      body: 'كالمضارع: الفعل في المكان الثاني، والبادئة في آخر الجملة:',
      phrases: [
        Phrase('Er stand früh auf.', 'استيقظ باكراً. (aufstehen)'),
        Phrase(
          'Sie kam 1990 in Berlin an.',
          'وصلت إلى برلين سنة 1990. (ankommen)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'في الجملة الفرعية',
      body:
          'بعد [[als]] و[[weil]] و[[dass]] يأتي الفعل في الآخر، فتلتصق البادئة '
          'به في كلمة واحدة:\n'
          '[[Als sie in Berlin ankam, war sie zwanzig.]]\n'
          '[[Er war müde, weil er immer früh aufstand.]]',
    ),
  ],
  examples: [
    Phrase(
      'Die Forscherin Clara Wendt stand jeden Tag um fünf Uhr auf.',
      'كانت الباحثة كلارا فِنت تستيقظ كلّ يوم في الساعة الخامسة.',
    ),
    Phrase(
      'Sie dachte Tag und Nacht an ihre Arbeit.',
      'كانت تفكّر في عملها ليلاً ونهاراً.',
    ),
    Phrase(
      'Damals kannte niemand ihren Namen.',
      'في ذلك الوقت لم يكن أحد يعرف اسمها.',
    ),
    Phrase(
      '1930 nahm sie an einem Wettbewerb teil.',
      'شاركت في مسابقة سنة 1930.',
    ),
    Phrase(
      'Als sie in Wien ankam, wusste sie noch nichts von ihrem Erfolg.',
      'عندما وصلت إلى فيينا لم تكن تعلم شيئاً عن نجاحها بعد.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Niemand ___ den jungen Erfinder.',
      translation: 'لم يكن أحد يعرف المخترع الشابّ.',
      answer: 'kannte',
      distractors: ['kennte', 'kannt'],
      explanation: '[[kennen → kannte]]: يتغيّر الجذر مع [[-te]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie stand jeden Tag früh auf.',
      distractors: [
        'Sie aufstand jeden Tag früh.',
        'Sie stand auf jeden Tag früh.',
      ],
      optionsAreGerman: true,
      explanation: 'الفعل [[stand]] ثانياً، والبادئة [[auf]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Als er in Wien ___, war es schon Nacht.',
      translation: 'عندما وصل إلى فيينا كان الليل قد حلّ.',
      answer: 'ankam',
      distractors: ['kam an', 'ankamte'],
      explanation: 'بعد [[als]] يأتي الفعل في الآخر كلمة واحدة: [[ankam]].',
    ),
    WordOrderExercise(
      sentence: 'Sie rief ihren Bruder an.',
      translation: 'اتّصلت بأخيها.',
      explanation: '[[anrufen → rief … an]]: البادئة في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir ___ die Antwort nicht.]] (wissen، Präteritum)',
      answer: 'wussten',
      explanation: '[[wissen → wusste]]، ومع [[wir]] النهاية [[-n]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der Forscher ___ immer an seine Arbeit.',
      translation: 'كان الباحث يفكّر دائماً في عمله.',
      answer: 'dachte',
      distractors: ['denkte', 'dachten'],
      topic: 'mixed-verbs',
    ),
    FillBlankExercise(
      sentence: 'Die Kollegin ___ ihm die Bücher ins Büro.',
      translation: 'أحضرت له الزميلة الكتب إلى المكتب.',
      answer: 'brachte',
      distractors: ['bringte', 'brachten'],
      topic: 'mixed-verbs',
    ),
    FillBlankExercise(
      sentence: 'Der Erfinder stand immer um fünf Uhr ___.',
      translation: 'كان المخترع يستيقظ دائماً في الساعة الخامسة.',
      answer: 'auf',
      distractors: ['an', 'aus'],
      topic: 'separable-past',
    ),
    WordOrderExercise(
      sentence: 'Die Forscherin nahm an dem Wettbewerb teil.',
      translation: 'شاركت الباحثة في المسابقة.',
      topic: 'separable-past',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Als sie in Berlin ankam, war sie zwanzig.',
      distractors: [
        'Als sie in Berlin kam an, war sie zwanzig.',
        'Als sie in Berlin ankam, sie war zwanzig.',
      ],
      optionsAreGerman: true,
      topic: 'separable-subclause',
    ),
  ],
  support: [
    // ── الأفعال المختلطة ──
    FillBlankExercise(
      sentence: 'Ich ___ nicht, dass du krank warst.',
      translation: 'لم أكن أعلم أنّك كنت مريضاً.',
      answer: 'wusste',
      distractors: ['wisste', 'wusst'],
      topic: 'mixed-verbs',
      explanation:
          'فعل مختلط: يتغيّر الجذر ونضيف [[-te]] أيضاً: [[wissen → wusste]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Präteritum من [[bringen]] مع [[er]]؟',
      answer: 'er brachte',
      distractors: ['er bringte', 'er brach'],
      optionsAreGerman: true,
      topic: 'mixed-verbs',
      explanation:
          'فعل مختلط: يتغيّر الجذر ونضيف [[-te]] أيضاً: [[bringen → '
          'brachte]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir ___ die Stadt gut.]] (kennen، Präteritum)',
      answer: 'kannten',
      topic: 'mixed-verbs',
      explanation: '[[kennen → kannte]]، ومع [[wir]]: [[kannten]].',
    ),
    FillBlankExercise(
      sentence: 'Die Eltern ___ ihre Tochter Clara.',
      translation: 'سمّى الوالدان ابنتهما كلارا.',
      answer: 'nannten',
      distractors: ['nennten', 'nannte'],
      topic: 'mixed-verbs',
      explanation: '[[nennen → nannte]]، والفاعل جمع: [[nannten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يحدث في الأفعال المختلطة مثل [[denken]]؟',
      answer: 'يتغيّر الجذر وتأتي [[-te]]',
      distractors: ['يتغيّر الجذر بلا [[-te]]', 'لا يتغيّر شيء في الجذر'],
      topic: 'mixed-verbs',
      explanation: '[[denken → dachte]].',
    ),
    // ── المنفصلة في الجملة الرئيسية ──
    FillBlankExercise(
      sentence: 'Der Film fing um acht Uhr ___.',
      translation: 'بدأ الفيلم في الساعة الثامنة.',
      answer: 'an',
      distractors: ['auf', 'ab'],
      topic: 'separable-past',
      explanation:
          'فعل منفصل: في الجملة الرئيسية تذهب البادئة إلى الآخر: [[anfangen → '
          'fing … an]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er kam um Mitternacht zu Hause an.',
      distractors: [
        'Er ankam um Mitternacht zu Hause.',
        'Er kam an um Mitternacht zu Hause.',
      ],
      optionsAreGerman: true,
      topic: 'separable-past',
      explanation: '[[kam]] في المكان الثاني، و[[an]] في آخر الجملة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie ___ das Fenster auf.]] (aufmachen، هي، Präteritum)',
      answer: 'machte',
      topic: 'separable-past',
      explanation: '[[aufmachen]] منتظم: [[machte … auf]].',
    ),
    WordOrderExercise(
      sentence: 'Wir luden unsere Nachbarn ein.',
      translation: 'دعونا جيراننا.',
      topic: 'separable-past',
      explanation: '[[einladen → lud … ein]]، ومع [[wir]]: [[luden]].',
    ),
    FillBlankExercise(
      sentence: 'Der Zug ___ um neun Uhr ab.',
      translation: 'انطلق القطار في الساعة التاسعة.',
      answer: 'fuhr',
      distractors: ['fahrte', 'abfuhr'],
      topic: 'separable-past',
      explanation:
          'فعل منفصل: في الجملة الرئيسية تذهب البادئة إلى الآخر: [[abfahren → '
          'fuhr … ab]].',
    ),
    // ── المنفصلة في الجملة الفرعية ──
    FillBlankExercise(
      sentence: 'Er war müde, weil er um vier Uhr ___.',
      translation: 'كان متعباً لأنّه استيقظ في الساعة الرابعة.',
      answer: 'aufstand',
      distractors: ['stand auf', 'aufstehte'],
      topic: 'separable-subclause',
      explanation: 'بعد [[weil]] الفعل في الآخر كلمة واحدة: [[aufstand]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Als der Kurs ___, war ich nervös.]] (anfangen)',
      answer: 'anfing',
      distractors: ['fing an', 'anfangte'],
      optionsAreGerman: true,
      topic: 'separable-subclause',
      explanation: 'في جملة [[als]] تلتصق البادئة: [[anfing]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Ich freute mich, als er mich ___.]] (anrufen، Präteritum)',
      answer: 'anrief',
      topic: 'separable-subclause',
      explanation:
          'في الجملة الفرعية يذهب الفعل إلى الآخر وتلتصق به البادئة: [[rief … '
          'an → anrief]].',
    ),
    WordOrderExercise(
      sentence: 'Als der Zug ankam, regnete es.',
      translation: 'عندما وصل القطار كانت السماء تمطر.',
      topic: 'separable-subclause',
      explanation:
          '[[ankam]] في آخر جملة [[als]]، ثمّ الفعل [[regnete]] بعد الفاصلة.',
    ),
    MultipleChoiceExercise(
      prompt: 'متى تلتصق البادئة بالفعل في Präteritum؟',
      answer: 'في الجملة الفرعية',
      distractors: ['في الجملة الرئيسية', 'في السؤال دائماً'],
      topic: 'separable-subclause',
      explanation: '[[Sie kam an.]] لكن [[…, als sie ankam.]]',
    ),
  ],
  words: b1PastMixedWords,
);
