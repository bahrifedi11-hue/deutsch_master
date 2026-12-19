import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_participles.dart';

const b1Participles = Lesson(
  id: 'b1-31-participles',
  levelCode: 'B1',
  title: 'وصفات ومطبخ: Partizip كصفة',
  titleGerman: 'Partizip I und II als Adjektive',
  sections: [
    ExplanationSection(
      title: 'Partizip II: ما انتهى',
      body: 'Partizip II قبل الاسم يصف شيئاً تمّ:',
      phrases: [
        Phrase('Ich habe das Ei gekocht. → das gekochte Ei', 'البيضة المسلوقة'),
        Phrase(
          'Man hat die Zwiebeln geschnitten. → die geschnittenen Zwiebeln',
          'البصل المقطّع',
        ),
      ],
    ),
    ExplanationSection(
      title: 'Partizip I: ما يحدث الآن',
      body: 'نأخذ المصدر ونضيف [[-d]]. هذا الشكل يصف شيئاً يحدث في نفس الوقت:',
      phrases: [
        Phrase('kochen → kochend: kochendes Wasser', 'ماء يغلي'),
        Phrase('weinen → weinend: das weinende Kind', 'الطفل الباكي'),
      ],
    ),
    ExplanationSection(
      title: 'نهايات الصفة',
      body:
          'الاثنان صفتان عاديتان ويأخذان نفس النهايات (الدرس 9):\n'
          '[[der gebackene Kuchen]] · [[ein gebackener Kuchen]] · [[mit '
          'geriebenem Käse]]',
    ),
    ExplanationSection(
      title: 'قارن',
      body: 'الفرق في الزمن: هل يحدث الأمر الآن، أم انتهى؟',
      phrases: [
        Phrase('das kochende Wasser', 'الماء الذي يغلي الآن'),
        Phrase('das gekochte Wasser', 'الماء الذي غُلي من قبل'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Geben Sie die geschnittenen Tomaten in die Schüssel!',
      'ضع الطماطم المقطّعة في الوعاء!',
    ),
    Phrase(
      'Die Nudeln kommen in das kochende Wasser.',
      'توضع المعكرونة في الماء المغلي.',
    ),
    Phrase('Dazu passt frisch gebackenes Brot.', 'يناسبه خبز طازج من الفرن.'),
    Phrase(
      'Auf dem Tisch standen gefüllte Gläser.',
      'كانت على الطاولة كؤوس مملوءة.',
    ),
    Phrase('Das schlafende Baby hörte uns nicht.', 'لم يسمعنا الرضيع النائم.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Zum Frühstück gibt es ___ Eier.',
      translation: 'للفطور بيض مسلوق.',
      answer: 'gekochte',
      distractors: ['kochende', 'kochen'],
      explanation: 'البيض سُلق وانتهى: Partizip II مع نهاية الجمع [[-e]].',
    ),
    FillBlankExercise(
      sentence: 'Vorsicht mit dem ___ Wasser!',
      translation: 'انتبه من الماء الذي يغلي!',
      answer: 'kochenden',
      distractors: ['gekochten', 'kochende'],
      explanation: 'الماء يغلي الآن: Partizip I، وبعد [[dem]] النهاية [[-en]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Der ___ Kuchen riecht gut.]] (خُبز وانتهى)',
      answer: 'gebackene',
      distractors: ['backende', 'gebacken'],
      optionsAreGerman: true,
      explanation: 'Partizip II مع نهاية الصفة بعد [[der]]: [[-e]].',
    ),
    WordOrderExercise(
      sentence: 'Die gebratenen Kartoffeln schmecken allen gut.',
      translation: 'البطاطا المقلية تعجب الجميع.',
      explanation:
          '[[gebratenen]] صفة قبل الاسم، والفعل [[schmecken]] في المكان '
          'الثاني.',
    ),
    TypingExercise(
      prompt: 'كوّن Partizip I من [[weinen]]: [[das ___ Kind]]',
      answer: 'weinende',
      explanation: 'المصدر + [[-d]] + نهاية الصفة: [[weinende]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das ___ Kind hört die Musik nicht.',
      translation: 'الطفل النائم لا يسمع الموسيقى.',
      answer: 'schlafende',
      distractors: ['geschlafene', 'schlafen'],
      topic: 'which',
    ),
    FillBlankExercise(
      sentence: 'Wir essen heute ___ Fisch.',
      translation: 'نأكل اليوم سمكاً مشوياً.',
      answer: 'gegrillten',
      distractors: ['grillenden', 'grillen'],
      topic: 'which',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[eine Suppe mit frisch ___ Zwiebeln]]',
      answer: 'geschnittenen',
      distractors: ['geschnittene', 'geschnittener'],
      optionsAreGerman: true,
      topic: 'ending',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Partizip I من [[lachen]]؟',
      answer: 'lachend',
      distractors: ['gelacht', 'lachte'],
      optionsAreGerman: true,
      topic: 'form',
    ),
    WordOrderExercise(
      sentence: 'Sie stellt die gewaschenen Teller in den Schrank.',
      translation: 'تضع الصحون المغسولة في الخزانة.',
      topic: 'ending',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Man hört die ___ Vögel im Garten.',
      translation: 'تُسمع العصافير المغرّدة في الحديقة.',
      answer: 'singenden',
      distractors: ['gesungenen', 'singen'],
      topic: 'which',
      explanation: 'العصافير تغنّي الآن: Partizip I.',
    ),
    FillBlankExercise(
      sentence: 'Die Polizei fand das ___ Auto.',
      translation: 'عثرت الشرطة على السيّارة المسروقة.',
      answer: 'gestohlene',
      distractors: ['stehlende', 'stehlen'],
      topic: 'which',
      explanation: 'السيّارة سُرقت: Partizip II.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق؟',
      german: 'das brennende Haus',
      answer: 'البيت يحترق الآن',
      distractors: ['البيت احترق وانتهى الحريق', 'البيت سيحترق غداً'],
      topic: 'which',
      explanation: 'Partizip I ([[-end]]): يحدث الآن.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نقول عن رسالة كُتبت أمس؟',
      answer: 'der geschriebene Brief',
      distractors: ['der schreibende Brief', 'der schreiben Brief'],
      optionsAreGerman: true,
      topic: 'which',
      explanation: 'الرسالة كُتبت: Partizip II. ([[schreibend]] يصف من يكتب.)',
    ),
    FillBlankExercise(
      sentence: 'Der Film hat ein ___ Ende.',
      translation: 'للفيلم نهاية مفاجئة.',
      answer: 'überraschendes',
      distractors: ['überraschtes', 'überraschen'],
      topic: 'which',
      explanation:
          'النهاية تفاجئ المشاهد: Partizip I. ([[überrascht]] يصف من فوجئ.)',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نكوّن Partizip I؟',
      answer: 'Infinitiv + d',
      distractors: ['ge- + Infinitiv', 'Präteritum + d'],
      optionsAreGerman: true,
      topic: 'form',
      explanation: '[[kochen + d → kochend]]، ثمّ نهاية الصفة.',
    ),
    TypingExercise(
      prompt: 'كوّن Partizip I من [[spielen]] (بلا نهاية)',
      answer: 'spielend',
      topic: 'form',
      explanation: 'المصدر + [[-d]]: [[spielend]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة هي Partizip II؟',
      answer: 'geöffnet',
      distractors: ['öffnend', 'öffnen'],
      optionsAreGerman: true,
      topic: 'form',
      explanation: '[[öffnen → geöffnet]].',
    ),
    TypingExercise(
      prompt: 'أكمل بـPartizip II من [[kochen]]: [[die ___ Kartoffeln]]',
      answer: 'gekochten',
      topic: 'form',
      explanation: '[[gekocht]] + نهاية الجمع بعد [[die]]: [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Der Koch serviert den ___ Reis.',
      translation: 'يقدّم الطبّاخ الأرزّ المطبوخ.',
      answer: 'gekochten',
      distractors: ['kochten', 'gekocht'],
      topic: 'form',
      explanation: 'Partizip II [[gekocht]] + نهاية Akkusativ المذكّر [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Ein ___ Tisch wartet auf die Gäste.',
      translation: 'مائدة جاهزة تنتظر الضيوف.',
      answer: 'gedeckter',
      distractors: ['gedeckte', 'gedeckten'],
      topic: 'ending',
      explanation: 'بعد [[ein]] مع المذكّر في Nominativ: [[-er]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich mag gebratenes Fleisch.',
      distractors: ['Ich mag gebraten Fleisch.', 'Ich mag gebratene Fleisch.'],
      optionsAreGerman: true,
      topic: 'ending',
      explanation: '[[das Fleisch]] بلا أداة: نهاية [[das]]، أي [[-es]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Nehmen Sie ein ___ Ei!]] (gekocht)',
      answer: 'gekochtes',
      topic: 'ending',
      explanation: '[[ein]] مع المحايد: [[-es]].',
    ),
    FillBlankExercise(
      sentence: 'Er trinkt Tee mit ___ Milch.',
      translation: 'يشرب الشاي بحليب ساخن (سُخّن).',
      answer: 'erwärmter',
      distractors: ['erwärmte', 'erwärmten'],
      topic: 'ending',
      explanation:
          '[[die Milch]] في Dativ بلا أداة: نهاية [[der]]، أي [[-er]].',
    ),
    WordOrderExercise(
      sentence: 'Wir kaufen eine Tüte mit gemischten Nüssen.',
      translation: 'نشتري كيساً من المكسّرات المشكّلة.',
      topic: 'ending',
      explanation: 'بعد [[mit]] جمع في Dativ بلا أداة: [[gemischten Nüssen]].',
    ),
  ],
  words: b1ParticiplesWords,
);
