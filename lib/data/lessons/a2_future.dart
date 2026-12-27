import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_future.dart';

const a2Future = Lesson(
  id: 'a2-35-future',
  levelCode: 'A2',
  title: 'المستقبل: Futur I',
  titleGerman: 'Zukunftspläne: Futur I',
  sections: [
    ExplanationSection(
      title: 'werden + المصدر',
      body:
          'المستقبل: [[werden]] مصرَّفاً في المكان الثاني، والمصدر في الآخر:\n'
          '[[Ich werde nächstes Jahr eine Firma gründen.]]',
      phrases: [
        Phrase('ich werde · du wirst · er/sie wird', 'المفرد'),
        Phrase('wir werden · ihr werdet · sie/Sie werden', 'الجمع'),
      ],
    ),
    ExplanationSection(
      title: 'متى نستعمله؟',
      body:
          'لخطّة أو وعد: [[Ich werde dich jeden Tag anrufen.]]\n'
          'لتوقّع: [[Morgen wird es regnen.]]\n'
          'لتخمين في الحاضر مع [[wohl]]: [[Er wird wohl zu Hause sein.]] '
          '(لعلّه في البيت)',
    ),
    ExplanationSection(
      title: 'المضارع يكفي غالباً',
      body:
          'مع كلمة زمن تدلّ على المستقبل نستعمل المضارع عادةً:\n'
          '[[Nächste Woche fange ich an.]] (أبدأ الأسبوع القادم)\n'
          '[[Morgen fahre ich nach Bonn.]]',
    ),
  ],
  examples: [
    Phrase(
      'Ich werde eines Tages selbstständig sein.',
      'سأعمل يوماً ما لحسابي.',
    ),
    Phrase('Wir werden im Sommer heiraten.', 'سنتزوّج في الصيف.'),
    Phrase(
      'Du wirst die Prüfung bestimmt bestehen.',
      'ستنجح في الامتحان بالتأكيد.',
    ),
    Phrase('Was wirst du nach dem Kurs machen?', 'ماذا ستفعل بعد الدورة؟'),
    Phrase(
      'Sie ist nicht da. Sie wird wohl noch arbeiten.',
      'هي ليست هنا. لعلّها لا تزال تعمل.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich ___ nächstes Jahr nach Kanada fliegen.',
      translation: 'سأسافر العام القادم إلى كندا.',
      answer: 'werde',
      distractors: ['wird', 'wirst'],
      explanation: 'مع [[ich]]: [[werde]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Er ___ eine eigene Firma gründen.]]',
      answer: 'wird',
      distractors: ['werde', 'wirst'],
      optionsAreGerman: true,
      explanation: 'مع [[er]]: [[wird]].',
    ),
    FillBlankExercise(
      sentence: 'Wir werden im Mai ___.',
      translation: 'سننتقل في مايو.',
      answer: 'umziehen',
      distractors: ['ziehen um', 'umgezogen'],
      explanation: 'المصدر في الآخر، والفعل المنفصل متّصل: [[umziehen]].',
    ),
    WordOrderExercise(
      sentence: 'Morgen wird es wahrscheinlich regnen.',
      translation: 'غداً ستمطر على الأرجح.',
      explanation: 'توقّع: [[wird … regnen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Du ___ das schaffen!]] (werden)',
      answer: 'wirst',
      explanation: 'مع [[du]]: [[wirst]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ihr ___ bestimmt viel Spaß haben.',
      translation: 'ستستمتعون كثيراً بالتأكيد.',
      answer: 'werdet',
      distractors: ['werden', 'wird'],
      topic: 'forms',
    ),
    FillBlankExercise(
      sentence: 'Meine Eltern ___ nächstes Jahr in Rente gehen.',
      translation: 'سيتقاعد والداي العام القادم.',
      answer: 'werden',
      distractors: ['wird', 'werdet'],
      topic: 'forms',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich werde meinen Traum verwirklichen.',
      distractors: [
        'Ich werde verwirklichen meinen Traum.',
        'Ich wird meinen Traum verwirklichen.',
      ],
      optionsAreGerman: true,
      topic: 'word-order',
    ),
    FillBlankExercise(
      sentence: 'Wir werden eines Tages ein Haus ___.',
      translation: 'سنشتري بيتاً يوماً ما.',
      answer: 'kaufen',
      distractors: ['kauft', 'gekauft'],
      topic: 'word-order',
    ),
    WordOrderExercise(
      sentence: 'Was wirst du nach dem Studium machen?',
      translation: 'ماذا ستفعل بعد الدراسة؟',
      topic: 'word-order',
    ),
  ],
  support: [
    // ── تصريف werden ──
    FillBlankExercise(
      sentence: 'Sie ___ morgen ihre neue Stelle anfangen.',
      translation: 'ستبدأ غداً وظيفتها الجديدة.',
      answer: 'wird',
      distractors: ['werdet', 'wirst'],
      topic: 'forms',
      explanation: 'مع [[sie]] (هي): [[wird]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما صيغة [[werden]] مع [[du]]؟',
      answer: 'wirst',
      distractors: ['wirdst', 'werdest'],
      optionsAreGerman: true,
      topic: 'forms',
      explanation: '[[du wirst]]، شاذّة.',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ euch im Sommer besuchen.',
      translation: 'سنزوركم في الصيف.',
      answer: 'werden',
      distractors: ['werdet', 'wird'],
      topic: 'forms',
      explanation: 'مع [[wir]]: [[werden]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ___ mehr Deutsch sprechen.]] (werden)',
      answer: 'werde',
      topic: 'forms',
      explanation:
          'المستقبل = [[werden]] مصرَّفاً + المصدر في الآخر. مع [[ich]] '
          'النهاية [[-e]]: [[ich werde]].',
    ),
    WordOrderExercise(
      sentence: 'Er wird wohl noch im Büro sein.',
      translation: 'لعلّه لا يزال في المكتب.',
      topic: 'forms',
      explanation: 'تخمين: [[wird wohl … sein]].',
    ),
    FillBlankExercise(
      sentence: '___ ihr nächstes Jahr wieder kommen?',
      translation: 'هل ستأتون مرّة أخرى العام القادم؟',
      answer: 'Werdet',
      distractors: ['Werden', 'Wird'],
      topic: 'forms',
      explanation: 'مع [[ihr]]: [[werdet]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Frau Schmidt, ___ Sie an der Feier teilnehmen?]]',
      answer: 'werden',
      distractors: ['wird', 'werdet'],
      optionsAreGerman: true,
      topic: 'forms',
      explanation: 'مع [[Sie]]: [[werden]].',
    ),
    // ── ترتيب الجملة ──
    FillBlankExercise(
      sentence: 'Ich werde nächsten Monat einen Kurs ___.',
      translation: 'سأحضر دورة الشهر القادم.',
      answer: 'besuchen',
      distractors: ['besuche', 'besucht'],
      topic: 'word-order',
      explanation: 'المصدر في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي المصدر في Futur I؟',
      answer: 'في آخر الجملة',
      distractors: ['بعد [[werden]] مباشرة', 'في أوّل الجملة'],
      topic: 'word-order',
      explanation: '[[Ich werde morgen früh aufstehen.]]',
    ),
    FillBlankExercise(
      sentence: 'Er wird bald eine Entscheidung ___.',
      translation: 'سيتّخذ قراراً قريباً.',
      answer: 'treffen',
      distractors: ['trifft', 'getroffen'],
      topic: 'word-order',
      explanation: 'المصدر [[treffen]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir werden morgen früh ___.]] (aufstehen)',
      answer: 'aufstehen',
      topic: 'word-order',
      explanation: 'المصدر في الآخر، والفعل المنفصل متّصل.',
    ),
    WordOrderExercise(
      sentence: 'Nächstes Jahr werde ich selbstständig sein.',
      translation: 'العام القادم سأعمل لحسابي.',
      topic: 'word-order',
      explanation: 'كلمة الزمن أوّلاً، ثمّ [[werde ich]]، والمصدر في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Ich glaube, dass es morgen schneien ___.',
      translation: 'أظنّ أنّها ستثلج غداً.',
      answer: 'wird',
      distractors: ['werde', 'werden'],
      topic: 'word-order',
      explanation: 'في جملة [[dass]] يأتي [[wird]] في الآخر بعد المصدر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Hoffentlich wirst du bald gesund.',
      distractors: [
        'Hoffentlich du wirst bald gesund.',
        'Hoffentlich wirst bald du gesund.',
      ],
      optionsAreGerman: true,
      topic: 'word-order',
      explanation: 'بعد [[hoffentlich]] الفعل أوّلاً: [[wirst du]].',
    ),
    FillBlankExercise(
      sentence: 'In zehn Jahren werden wir in einem Haus am Meer ___.',
      translation: 'بعد عشر سنوات سنعيش في بيت على البحر.',
      answer: 'wohnen',
      distractors: ['wohnt', 'gewohnt'],
      topic: 'word-order',
      explanation: 'المصدر في الآخر.',
    ),
  ],
  words: a2FutureWords,
);
