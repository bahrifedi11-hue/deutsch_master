import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_modal_particles.dart';

const b2ModalParticles = Lesson(
  id: 'b2-40-modal-particles',
  levelCode: 'B2',
  title: 'كلمات صغيرة: ja و doch و halt و eben',
  titleGerman: 'Modalpartikeln',
  sections: [
    ExplanationSection(
      title: 'ما هذه الكلمات؟',
      body:
          'اسمها Modalpartikeln. تعطي الجملة نبرة وشعوراً، ولا تغيّر '
          'المعلومة. لا تأتي في أول الجملة، وبلا نبر، ومكانها وسط الجملة. '
          'نستعملها في الكلام اليومي.',
      phrases: [
        Phrase('Komm her! → Komm mal her!', 'تعال! ← تعال لحظة! (ألطف)'),
      ],
    ),
    ExplanationSection(
      title: 'ja و doch',
      body:
          '[[ja]]: معلومة يعرفها الاثنان، أو دهشة. [[doch]]: تذكير أو '
          'إقناع:',
      phrases: [
        Phrase('Das weißt du ja.', 'أنت تعرف هذا طبعاً.'),
        Phrase('Du hast ja neue Schuhe!', 'عندك حذاء جديد إذن!'),
        Phrase('Das habe ich dir doch gesagt!', 'لقد قلت لك ذلك!'),
      ],
    ),
    ExplanationSection(
      title: 'halt و eben',
      body:
          'المعنى واحد: الأمر هكذا ولا يمكن تغييره. [[halt]] أكثر في '
          'الجنوب:',
      phrases: [
        Phrase('Das ist halt so.', 'الأمر هكذا، ماذا نفعل؟'),
        Phrase('Dann müssen wir eben warten.', 'إذن ليس لنا إلا الانتظار.'),
      ],
    ),
    ExplanationSection(
      title: 'wohl و denn و mal',
      body:
          '[[wohl]]: ظنّ. [[denn]]: اهتمام في السؤال فقط. [[mal]]: طلب '
          'ألطف:',
      phrases: [
        Phrase('Er ist wohl krank.', 'يبدو أنّه مريض.'),
        Phrase('Wie heißt du denn?', 'ما اسمك يا ترى؟'),
        Phrase('Kannst du mir mal helfen?', 'هل يمكنك أن تساعدني لحظة؟'),
      ],
    ),
  ],
  examples: [
    Phrase('Das ist ja toll!', 'هذا رائع حقّاً!'),
    Phrase('Setz dich doch!', 'اجلس من فضلك!'),
    Phrase('Kinder sind halt laut.', 'الأطفال هكذا، يُحدثون ضوضاء.'),
    Phrase('Was machst du denn hier?', 'ماذا تفعل هنا يا ترى؟'),
    Phrase('Sie hat wohl den Bus verpasst.', 'يبدو أنّها فوّتت الحافلة.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Woher kommst du ___? Dein Akzent ist interessant!',
      translation: 'من أين أنت يا ترى؟ لهجتك مثيرة للاهتمام!',
      answer: 'denn',
      distractors: ['halt', 'ja'],
      explanation: 'في السؤال مع اهتمام: [[denn]].',
    ),
    FillBlankExercise(
      sentence:
          'Es regnet. Dann bleiben wir ___ zu Hause. Da kann man nichts '
          'machen.',
      translation: 'المطر ينزل. إذن نبقى في البيت، ليس في اليد حيلة.',
      answer: 'halt',
      distractors: ['denn', 'ja nicht'],
      explanation: 'الأمر لا يمكن تغييره: [[halt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[wohl]] هنا؟',
      german: 'Sie ist wohl noch im Büro.',
      answer: 'Ich vermute es.',
      distractors: ['Ich weiß es genau.', 'Ich wünsche es mir.'],
      optionsAreGerman: true,
      explanation: '[[wohl]] = ظنّ.',
    ),
    WordOrderExercise(
      sentence: 'Das habe ich doch schon gesagt!',
      translation: 'لقد قلت ذلك من قبل!',
      explanation: '[[doch]] في وسط الجملة، لا في أولها.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة من ثلاثة أحرف تجعل الطلب ألطف: [[Hör ___ zu!]]',
      answer: 'mal',
      explanation: '[[mal]] تجعل الأمر ألطف.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wie spät ist es ___?',
      translation: 'كم الساعة يا ترى؟',
      answer: 'denn',
      distractors: ['halt', 'ja'],
      topic: 'denn',
    ),
    MultipleChoiceExercise(
      prompt: 'ما وظيفة [[ja]] هنا؟',
      german: 'Wir kennen uns ja schon lange.',
      answer: 'معلومة يعرفها الاثنان',
      distractors: ['جواب عن سؤال', 'طلب لطيف'],
      topic: 'jadoch',
    ),
    FillBlankExercise(
      sentence:
          'Ich habe den Zug verpasst. Na ja, dann nehme ich ___ den '
          'nächsten.',
      translation: 'فوّتُّ القطار. حسناً، سآخذ القطار التالي إذن.',
      answer: 'eben',
      distractors: ['denn', 'wohl nicht'],
      topic: 'halteben',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das ist halt so.',
      distractors: ['Halt das ist so.', 'Das halt ist so.'],
      optionsAreGerman: true,
      topic: 'position',
    ),
    WordOrderExercise(
      sentence: 'Er hat wohl keine Zeit.',
      translation: 'يبدو أنّه لا وقت عنده.',
      topic: 'position',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Wo wohnst du ___ jetzt?',
      translation: 'أين تسكن الآن يا ترى؟',
      answer: 'denn',
      distractors: ['halt', 'ja'],
      topic: 'denn',
      explanation: 'سؤال مع اهتمام: [[denn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'في أي نوع من الجمل نستعمل [[denn]] بهذا المعنى؟',
      answer: 'في السؤال',
      distractors: ['في الأمر', 'في الجملة الخبرية'],
      topic: 'denn',
      explanation: 'مثال: [[Was ist denn passiert?]]',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة تُظهر الاهتمام: [[Was ist ___ los?]]',
      answer: 'denn',
      topic: 'denn',
      explanation: '[[Was ist denn los?]] سؤال شائع جداً.',
    ),
    WordOrderExercise(
      sentence: 'Warum weinst du denn?',
      translation: 'لماذا تبكي يا ترى؟',
      topic: 'denn',
      explanation: '[[denn]] بعد الفعل والفاعل، لا في أول الجملة.',
    ),
    FillBlankExercise(
      sentence: 'Das weißt du ___, wir haben oft darüber gesprochen.',
      translation: 'أنت تعرف هذا طبعاً، فقد تكلّمنا عنه كثيراً.',
      answer: 'ja',
      distractors: ['denn', 'mal'],
      topic: 'jadoch',
      explanation: 'معلومة يعرفها الاثنان: [[ja]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما وظيفة [[doch]] هنا؟',
      german: 'Komm doch mit! Es wird lustig.',
      answer: 'إقناع',
      distractors: ['ظنّ', 'حزن'],
      topic: 'jadoch',
      explanation: '[[doch]] في الطلب تحاول الإقناع بلطف.',
    ),
    FillBlankExercise(
      sentence: 'Du kannst nicht weggehen. Du hast ___ Fieber!',
      translation: 'لا يمكنك الخروج. عندك حمّى!',
      answer: 'doch',
      distractors: ['denn', 'mal'],
      topic: 'jadoch',
      explanation: 'تذكير بسبب يعرفه السامع: [[doch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نقول هذه الجملة؟',
      german: 'Du sprichst ja Arabisch!',
      answer: 'عندما نندهش',
      distractors: ['عندما نأمر', 'عندما نشكّ'],
      topic: 'jadoch',
      explanation: '[[ja]] هنا للدهشة.',
    ),
    FillBlankExercise(
      sentence: 'So ist das Leben ___.',
      translation: 'هكذا هي الحياة.',
      answer: 'eben',
      distractors: ['denn', 'mal'],
      topic: 'halteben',
      explanation: 'الأمر لا يمكن تغييره: [[eben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة لها معنى [[eben]] نفسه هنا؟',
      german: 'Dann gehen wir eben zu Fuß.',
      answer: 'halt',
      distractors: ['denn', 'mal'],
      optionsAreGerman: true,
      topic: 'halteben',
      explanation: '[[halt]] و[[eben]] بالمعنى نفسه، و[[halt]] أكثر في الجنوب.',
    ),
    WordOrderExercise(
      sentence: 'Er ist halt noch sehr jung.',
      translation: 'هو ما زال صغيراً جداً، ماذا نفعل؟',
      topic: 'halteben',
      explanation: '[[halt]] بعد الفعل، في وسط الجملة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das ist ja schön!',
      distractors: ['Ja das schön ist!', 'Das ja ist schön!'],
      optionsAreGerman: true,
      topic: 'position',
      explanation: '[[ja]] بعد الفعل، في وسط الجملة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين لا يمكن أن تأتي هذه الكلمات؟',
      answer: 'في أول الجملة',
      distractors: ['في وسط الجملة', 'بعد الفعل'],
      topic: 'position',
      explanation: 'مكانها وسط الجملة بلا نبر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Kannst du mir mal helfen?',
      distractors: ['Mal kannst du mir helfen?', 'Kannst mal du mir helfen?'],
      optionsAreGerman: true,
      topic: 'position',
      explanation: '[[mal]] بعد الفاعل والضمير.',
    ),
    MultipleChoiceExercise(
      prompt: 'في أي نص لا نستعمل هذه الكلمات عادةً؟',
      answer: 'في رسالة رسمية',
      distractors: ['في رسالة إلى صديق', 'في حديث يومي'],
      topic: 'position',
      explanation: 'هي من الكلام اليومي.',
    ),
  ],
  words: b2ModalParticlesWords,
);
