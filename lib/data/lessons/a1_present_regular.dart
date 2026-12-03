import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_present_regular.dart';

const a1PresentRegular = Lesson(
  id: 'a1-02-present-regular',
  levelCode: 'A1',
  titleArabic: 'المضارع: الأفعال المنتظمة',
  titleGerman: 'Präsens: regelmäßige Verben',
  sections: [
    ExplanationSection(
      title: 'الجذع والنهاية',
      body:
          'المصدر في الألمانية ينتهي بـ[[-en]]: [[suchen]]. نحذف [[-en]] '
          'فيبقى الجذع [[such-]]، ثم نضيف نهاية حسب الضمير.\n'
          'لاحظ أن [[wir]] و[[sie]] (هم) و[[Sie]] (حضرتك) تأخذ شكل المصدر '
          'نفسه.',
      phrases: [
        Phrase('ich such-e', 'أنا أبحث'),
        Phrase('du such-st', 'أنت تبحث'),
        Phrase('er / sie / es such-t', 'هو / هي يبحث'),
        Phrase('wir such-en', 'نحن نبحث'),
        Phrase('ihr such-t', 'أنتم تبحثون'),
        Phrase('sie / Sie such-en', 'هم يبحثون / حضرتك تبحث'),
      ],
    ),
    ExplanationSection(
      title: 'جذع ينتهي بـ t أو d',
      body:
          'إذا انتهى الجذع بـ[[t]] أو [[d]] نضيف [[e]] قبل [[-st]] و[[-t]] '
          'حتى نستطيع النطق: [[warten → du wartest, er wartet]]، '
          '[[finden → du findest, er findet]].',
      phrases: [
        Phrase('du wartest', 'أنت تنتظر'),
        Phrase('er wartet', 'هو ينتظر'),
        Phrase('ihr findet', 'أنتم تجدون'),
      ],
    ),
    ExplanationSection(
      title: 'جذع ينتهي بـ s أو ß أو z',
      body:
          'إذا انتهى الجذع بـ[[s]] أو [[ß]] أو [[z]]، يأخذ [[du]] حرف [[-t]] '
          'فقط، لأن الصوت [[s]] موجود: [[du tanzt]]، [[du reist]]. فيصبح '
          'شكله مثل [[er]].',
      phrases: [
        Phrase('du tanzt', 'أنت ترقص'),
        Phrase('du reist', 'أنت تسافر'),
        Phrase('du putzt', 'أنت تنظّف'),
      ],
    ),
    ExplanationSection(
      title: 'المضارع للمستقبل القريب',
      body:
          'نستعمل المضارع أيضاً للمستقبل إذا كان في الجملة كلمة تدلّ على '
          'الوقت: [[Morgen besuche ich Oma.]] = غداً سأزور جدّتي.',
    ),
  ],
  examples: [
    Phrase('Ich suche meine Brille.', 'أبحث عن نظّارتي.'),
    Phrase('Du wartest schon lange.', 'أنت تنتظر منذ وقت طويل.'),
    Phrase('Sie erklärt die Aufgabe.', 'هي تشرح التمرين.'),
    Phrase('Wir besuchen morgen unsere Tante.', 'سنزور عمّتنا غداً.'),
    Phrase('Ihr tanzt gern.', 'أنتم تحبّون الرقص.'),
    Phrase('Reist du oft?', 'هل تسافر كثيراً؟'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wir ___ eine Wohnung.',
      translation: 'نحن نبحث عن شقة.',
      answer: 'suchen',
      distractors: ['sucht', 'suchst'],
      explanation: 'مع [[wir]] تكون النهاية [[-en]]، أي شكل المصدر نفسه: [[wir suchen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[er]] + [[warten]]',
      answer: 'er wartet',
      distractors: ['er wartt', 'er warten'],
      optionsAreGerman: true,
      explanation: 'الجذع [[wart-]] ينتهي بـ[[t]]، فنضيف [[e]] قبل النهاية: [[er wartet]].',
    ),
    FillBlankExercise(
      sentence: 'Du ___ sehr gut.',
      translation: 'أنت ترقص جيداً جداً.',
      answer: 'tanzt',
      distractors: ['tanzst', 'tanzen'],
      explanation: 'الجذع [[tanz-]] ينتهي بـ[[z]]، فيأخذ [[du]] حرف [[-t]] فقط: [[du tanzt]].',
    ),
    WordOrderExercise(
      sentence: 'Morgen besuche ich meine Oma.',
      translation: 'غداً سأزور جدّتي.',
      explanation:
          'المضارع يعبّر عن المستقبل مع كلمة وقت مثل [[morgen]]. ولأن الجملة '
          'بدأت بـ[[Morgen]]، جاء الفعل ثانياً ثم [[ich]].',
    ),
    TypingExercise(
      prompt: 'اكتب الفعل [[sagen]] مع [[ich]]: «أنا أقول»',
      answer: 'ich sage',
      explanation:
          'مع [[ich]] النهاية [[-e]]: [[sag-]] + [[e]] = [[ich sage]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ihr ___ Deutsch.',
      translation: 'أنتم تتمرّنون على الألمانية.',
      answer: 'übt',
      distractors: ['üben', 'übst'],
      topic: 'endings',
    ),
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[sie]] (هي) + [[erzählen]]',
      answer: 'sie erzählt',
      distractors: ['sie erzählen', 'sie erzähle'],
      optionsAreGerman: true,
      topic: 'endings',
    ),
    FillBlankExercise(
      sentence: 'Er ___ seinen Schlüssel nicht.',
      translation: 'هو لا يجد مفتاحه.',
      answer: 'findet',
      distractors: ['findt', 'finden'],
      topic: 'extra-e',
    ),
    FillBlankExercise(
      sentence: 'Wohin ___ du im Sommer?',
      translation: 'إلى أين تسافر في الصيف؟',
      answer: 'reist',
      distractors: ['reisst', 'reisen'],
      topic: 'du-s',
    ),
    WordOrderExercise(
      sentence: 'Die Kinder malen ein Bild.',
      translation: 'الأطفال يرسمون صورة.',
      topic: 'endings',
    ),
  ],
  support: [
    // ── النهايات ──
    FillBlankExercise(
      sentence: 'Ich ___ jeden Tag.',
      translation: 'أتمرّن كل يوم.',
      answer: 'übe',
      distractors: ['übt', 'üben'],
      topic: 'endings',
      explanation: 'مع [[ich]] النهاية [[-e]]: [[ich übe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[du]] + [[brauchen]]',
      answer: 'du brauchst',
      distractors: ['du braucht', 'du brauche'],
      optionsAreGerman: true,
      topic: 'endings',
      explanation: 'مع [[du]] النهاية [[-st]]: [[du brauchst]].',
    ),
    FillBlankExercise(
      sentence: 'Herr Weber, was ___ Sie?',
      translation: 'سيد فيبر، ماذا تقول حضرتك؟',
      answer: 'sagen',
      distractors: ['sagt', 'sagst'],
      topic: 'endings',
      explanation: '[[Sie]] للاحترام تأخذ شكل المصدر: [[Sie sagen]]، مثل [[wir]] و[[sie]] (هم).',
    ),
    WordOrderExercise(
      sentence: 'Mein Bruder holt das Brot.',
      translation: 'أخي يُحضر الخبز.',
      topic: 'endings',
      explanation: 'مع [[er]] ([[mein Bruder]]) النهاية [[-t]]: [[holt]].',
    ),
    TypingExercise(
      prompt: 'اكتب: «نحن نبني» ([[bauen]])',
      answer: 'wir bauen',
      topic: 'endings',
      explanation: 'مع [[wir]] شكل المصدر: [[wir bauen]].',
    ),
    // ── جذع بـ t / d ──
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[du]] + [[warten]]',
      answer: 'du wartest',
      distractors: ['du wartst', 'du wartet'],
      optionsAreGerman: true,
      topic: 'extra-e',
      explanation:
          'الجذع [[wart-]] ينتهي بـ[[t]]، فنضيف [[e]]: [[du wartest]].',
    ),
    FillBlankExercise(
      sentence: 'Ihr ___ den Weg nicht.',
      translation: 'أنتم لا تجدون الطريق.',
      answer: 'findet',
      distractors: ['findt', 'finden'],
      topic: 'extra-e',
      explanation:
          'الجذع [[find-]] ينتهي بـ[[d]]، فمع [[ihr]] نقول [[findet]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ___ auf ihre Freundin.',
      translation: 'هي تنتظر صديقتها.',
      answer: 'wartet',
      distractors: ['wartt', 'warte'],
      topic: 'extra-e',
      explanation: 'مع [[sie]] (هي): [[wart-]] + [[e]] + [[t]] = [[wartet]].',
    ),
    TypingExercise(
      prompt: 'اكتب: «أنت تجد» ([[finden]])',
      answer: 'du findest',
      topic: 'extra-e',
      explanation: 'جذع بـ[[d]]، فنضيف [[e]]: [[du findest]].',
    ),
    WordOrderExercise(
      sentence: 'Wartest du schon lange?',
      translation: 'هل تنتظر منذ وقت طويل؟',
      topic: 'extra-e',
      explanation:
          'سؤال نعم/لا: الفعل أولاً. و[[warten]] مع [[du]]: [[wartest]].',
    ),
    // ── جذع بـ s / ß / z ──
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[du]] + [[putzen]]',
      answer: 'du putzt',
      distractors: ['du putzst', 'du putzen'],
      optionsAreGerman: true,
      topic: 'du-s',
      explanation: 'الجذع [[putz-]] ينتهي بـ[[z]]، فيأخذ [[du]] حرف [[-t]] فقط: [[du putzt]].',
    ),
    FillBlankExercise(
      sentence: 'Du ___ gern, oder?',
      translation: 'أنت تحبّ الرقص، أليس كذلك؟',
      answer: 'tanzt',
      distractors: ['tanzst', 'tanze'],
      topic: 'du-s',
      explanation: 'بعد [[z]] لا نضيف [[s]]: [[du tanzt]].',
    ),
    FillBlankExercise(
      sentence: 'Wie ___ du?',
      translation: 'ما اسمك؟',
      answer: 'heißt',
      distractors: ['heißst', 'heißen'],
      topic: 'du-s',
      explanation:
          'الجذع [[heiß-]] ينتهي بـ[[ß]]، فنقول [[du heißt]] وليس [[heißst]].',
    ),
    TypingExercise(
      prompt: 'اكتب: «أنت تسافر» ([[reisen]])',
      answer: 'du reist',
      topic: 'du-s',
      explanation: 'الجذع [[reis-]] ينتهي بـ[[s]]: [[du reist]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Du reist nach Wien.',
      distractors: ['Du reisst nach Wien.', 'Du reisen nach Wien.'],
      optionsAreGerman: true,
      topic: 'du-s',
      explanation: 'مع [[du]] وجذع بـ[[s]]: [[du reist]].',
    ),
  ],
  words: a1PresentRegularWords,
);
