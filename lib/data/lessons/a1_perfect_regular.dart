import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_perfect_regular.dart';

const a1PerfectRegular = Lesson(
  id: 'a1-32-perfect-regular',
  levelCode: 'A1',
  title: 'الماضي التام (1): مع haben',
  titleGerman: 'Perfekt mit haben',
  sections: [
    ExplanationSection(
      title: 'ما هو Perfekt؟',
      body:
          '[[Perfekt]] هو الماضي الذي نستعمله في الكلام اليومي. يتكوّن من جزأين:\n'
          '[[haben]] في المكان الثاني، واسم المفعول ([[Partizip II]]) في آخر الجملة:\n'
          '[[Ich habe die Wohnung geputzt.]] = نظّفت الشقّة.',
      phrases: [
        Phrase('ich habe … gemacht', 'فعلتُ'),
        Phrase('du hast … gemacht', 'فعلتَ'),
        Phrase('er/sie hat … gemacht', 'فعل / فعلت'),
        Phrase('wir haben … gemacht', 'فعلنا'),
      ],
    ),
    ExplanationSection(
      title: 'الأفعال المنتظمة: ge- … -t',
      body:
          'نأخذ الجذع ونضيف [[ge-]] في الأوّل و[[-t]] في الآخر:\n'
          '[[putzen → geputzt]] · [[spülen → gespült]] · [[kaufen → gekauft]]\n'
          'إذا انتهى الجذع بـ[[t]] أو [[d]] نضيف [[-et]]: [[arbeiten → gearbeitet]]',
    ),
    ExplanationSection(
      title: 'بلا ge-',
      body:
          'الأفعال المنتهية بـ[[-ieren]]: [[reparieren → repariert]] · '
          '[[telefonieren → telefoniert]]\n'
          'والأفعال التي تبدأ بـ[[be-]] أو [[ver-]] أو [[er-]]: '
          '[[erledigen → erledigt]] · [[bezahlen → bezahlt]]',
    ),
    ExplanationSection(
      title: 'الفعل المنفصل: ge في الوسط',
      body:
          '[[ge]] بين السابقة والجذع: [[aufräumen → aufgeräumt]] · '
          '[[einkaufen → eingekauft]] · [[wegbringen]] ← [[Ich habe den Müll weggebracht.]]',
    ),
  ],
  examples: [
    Phrase('Ich habe gestern gespült und gebügelt.', 'أمس غسلت الأواني وكويت.'),
    Phrase('Hast du die Blumen gegossen?', 'هل سقيت الزهور؟'),
    Phrase('Mein Bruder hat das Fahrrad repariert.', 'أخي أصلح الدرّاجة.'),
    Phrase('Wir haben am Samstag eingekauft.', 'تسوّقنا يوم السبت.'),
    Phrase('Sie hat alles erledigt.', 'أنجزت كلّ شيء.'),
    Phrase('Habt ihr das Zimmer aufgeräumt?', 'هل رتّبتم الغرفة؟'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich ___ die Küche geputzt.',
      translation: 'نظّفت المطبخ.',
      answer: 'habe',
      distractors: ['bin', 'hat'],
      explanation: '[[Perfekt]]: [[haben]] في المكان الثاني، و[[ich habe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[spülen]]؟',
      answer: 'gespült',
      distractors: ['gespülen', 'spült'],
      optionsAreGerman: true,
      explanation: 'منتظم: [[ge-]] + [[spül]] + [[-t]].',
    ),
    FillBlankExercise(
      sentence: 'Der Mechaniker hat das Auto ___.',
      translation: 'الميكانيكي أصلح السيارة.',
      answer: 'repariert',
      distractors: ['gerepariert', 'reparieren'],
      explanation: 'الأفعال المنتهية بـ[[-ieren]] بلا [[ge-]]: [[repariert]].',
    ),
    WordOrderExercise(
      sentence: 'Wir haben gestern eingekauft.',
      translation: 'تسوّقنا أمس.',
      explanation: '[[haben]] ثانياً، و[[eingekauft]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[aufräumen]]',
      answer: 'aufgeräumt',
      explanation: 'فعل منفصل: [[ge]] في الوسط: [[auf-ge-räumt]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Er ___ den Müll weggebracht.',
      translation: 'أخذ القمامة إلى الخارج.',
      answer: 'hat',
      distractors: ['ist', 'habe'],
      topic: 'haben',
    ),
    WordOrderExercise(
      sentence: 'Hast du die Wäsche gebügelt?',
      translation: 'هل كويت الغسيل؟',
      topic: 'haben',
    ),
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[füttern]]؟',
      answer: 'gefüttert',
      distractors: ['gefütteren', 'füttert'],
      optionsAreGerman: true,
      topic: 'regular',
    ),
    FillBlankExercise(
      sentence: 'Ich habe alle Aufgaben ___.',
      translation: 'أنجزت كلّ المهام.',
      answer: 'erledigt',
      distractors: ['geerledigt', 'erledigen'],
      topic: 'no-ge',
    ),
    FillBlankExercise(
      sentence: 'Hast du schon ___?',
      translation: 'هل تسوّقت بعدُ؟',
      answer: 'eingekauft',
      distractors: ['geeinkauft', 'einkaufen'],
      topic: 'no-ge',
    ),
  ],
  support: [
    // ── haben في المكان الثاني ──
    FillBlankExercise(
      sentence: 'Wir ___ das Bad sauber gemacht.',
      translation: 'نظّفنا الحمّام.',
      answer: 'haben',
      distractors: ['hat', 'sind'],
      topic: 'haben',
      explanation:
          'الماضي التام = [[haben]] مصرَّفاً + اسم المفعول في الآخر. مع '
          '[[wir]]: [[wir haben]].',
    ),
    FillBlankExercise(
      sentence: '___ ihr die Pflanzen gegossen?',
      translation: 'هل سقيتم النباتات؟',
      answer: 'Habt',
      distractors: ['Hat', 'Haben'],
      topic: 'haben',
      explanation: '[[ihr habt]]، وفي السؤال [[Habt]] أولاً.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie hat gestern gebügelt.',
      distractors: ['Sie gebügelt hat gestern.', 'Sie hat gebügelt gestern.'],
      optionsAreGerman: true,
      topic: 'haben',
      explanation: 'اسم المفعول في آخر الجملة.',
    ),
    WordOrderExercise(
      sentence: 'Mein Vater hat den Tisch repariert.',
      translation: 'أبي أصلح الطاولة.',
      topic: 'haben',
      explanation: '[[hat]] ثانياً، و[[repariert]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Du ___ gespült.]]',
      answer: 'hast',
      topic: 'haben',
      explanation:
          'الماضي التام = [[haben]] مصرَّفاً + اسم المفعول في الآخر. مع '
          '[[du]]: [[du hast]].',
    ),
    // ── المنتظم: ge- … -t ──
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[putzen]]؟',
      answer: 'geputzt',
      distractors: ['geputzen', 'putzt'],
      optionsAreGerman: true,
      topic: 'regular',
      explanation: 'فعل منتظم: [[ge-]] + الجذر + [[-t]] ← [[ge-putz-t]].',
    ),
    FillBlankExercise(
      sentence: 'Ich habe bis acht Uhr ___.',
      translation: 'عملت حتى الثامنة.',
      answer: 'gearbeitet',
      distractors: ['gearbeitt', 'arbeitet'],
      topic: 'regular',
      explanation: 'الجذع ينتهي بـ[[t]]: نضيف [[-et]]: [[gearbeitet]].',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[kaufen]]',
      answer: 'gekauft',
      topic: 'regular',
      explanation: 'فعل منتظم: [[ge-]] + الجذر + [[-t]] ← [[ge-kauf-t]].',
    ),
    FillBlankExercise(
      sentence: 'Hast du die Wäsche ___?',
      translation: 'هل كويت الغسيل؟',
      answer: 'gebügelt',
      distractors: ['gebügeln', 'bügelt'],
      topic: 'regular',
      explanation: 'فعل منتظم: [[ge-]] + الجذر + [[-t]] ← [[ge-bügel-t]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[gießen]]؟ (شاذّ، احفظه)',
      answer: 'gegossen',
      distractors: ['gegießt', 'gießt'],
      optionsAreGerman: true,
      topic: 'regular',
      explanation:
          '[[gießen]] شاذّ: [[gegossen]]. أغلب الأفعال منتظمة بـ[[-t]].',
    ),
    // ── بلا ge- والمنفصل ──
    MultipleChoiceExercise(
      prompt: 'أيّ اسم مفعول صحيح؟',
      answer: 'telefoniert',
      distractors: ['getelefoniert', 'telefonieren'],
      optionsAreGerman: true,
      topic: 'no-ge',
      explanation: '[[-ieren]] بلا [[ge-]].',
    ),
    FillBlankExercise(
      sentence: 'Wir haben die Rechnung ___.',
      translation: 'دفعنا الفاتورة.',
      answer: 'bezahlt',
      distractors: ['gebezahlt', 'bezahlen'],
      topic: 'no-ge',
      explanation: '[[be-]] في الأوّل: بلا [[ge-]].',
    ),
    FillBlankExercise(
      sentence: 'Er hat sein Zimmer ___.',
      translation: 'رتّب غرفته.',
      answer: 'aufgeräumt',
      distractors: ['geaufräumt', 'aufräumt'],
      topic: 'no-ge',
      explanation:
          'الفعل منفصل، فتأتي [[ge]] بين السابقة والجذر: [[auf-ge-räum-t]].',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[reparieren]]',
      answer: 'repariert',
      topic: 'no-ge',
      explanation:
          'أفعال [[-ieren]] لا تأخذ [[ge-]]، بل النهاية [[-t]] فقط: '
          '[[reparieren → repariert]].',
    ),
    WordOrderExercise(
      sentence: 'Hast du den Müll weggebracht?',
      translation: 'هل أخذت القمامة إلى الخارج؟',
      topic: 'no-ge',
      explanation: '[[weg-ge-bracht]] في الآخر.',
    ),
  ],
  words: a1PerfectRegularWords,
);
