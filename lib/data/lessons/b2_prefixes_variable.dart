import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_prefixes_variable.dart';

const b2PrefixesVariable = Lesson(
  id: 'b2-33-prefixes-variable',
  levelCode: 'B2',
  title: 'منفصل أم لا؟ über- و um- و durch- و unter-',
  titleGerman: 'Trennbar oder untrennbar',
  sections: [
    ExplanationSection(
      title: 'النبر يحدّد',
      body:
          'هذه البادئات تنفصل أحياناً. إذا كان النبر على البادئة فالفعل '
          'منفصل. وإذا كان على الفعل فهو غير منفصل:',
      phrases: [
        Phrase('Ich stelle das Sofa um. (úmstellen)', 'أغيّر مكان الأريكة.'),
        Phrase('Er übersetzt den Text. (übersétzen)', 'يترجم النص.'),
      ],
    ),
    ExplanationSection(
      title: 'المعنى يساعد',
      body:
          'المعنى الحرفي (حركة في المكان) منفصل غالباً، والمعنى المجازي '
          'غير منفصل غالباً:',
      phrases: [
        Phrase(
          'Das Boot setzt uns zum anderen Ufer über.',
          'ينقلنا القارب إلى الضفّة الأخرى.',
        ),
        Phrase(
          'Sie übersetzt den Brief ins Arabische.',
          'تترجم الرسالة إلى العربية.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'فعل واحد بمعنيين',
      body: '[[umfahren]] من أشهر الأمثلة:',
      phrases: [
        Phrase('Er fährt das Schild um.', 'يصدم اللافتة فتسقط.'),
        Phrase('Er umfährt das Schild.', 'يلتفّ حول اللافتة.'),
      ],
    ),
    ExplanationSection(
      title: 'Partizip II والمصدر مع zu',
      body:
          'المنفصل: [[umgestellt, umzustellen]]. غير المنفصل بلا [[ge-]]: '
          '[[übersetzt, zu übersetzen]].',
      phrases: [
        Phrase('Ich habe die Möbel umgestellt.', 'غيّرت مكان الأثاث.'),
        Phrase('Ich habe den Text übersetzt.', 'ترجمت النص.'),
      ],
    ),
  ],
  examples: [
    Phrase('Er unterbricht mich immer.', 'يقاطعني دائماً.'),
    Phrase(
      'Sie blättert die Zeitschrift nur kurz durch.',
      'تتصفّح المجلّة بسرعة فقط.',
    ),
    Phrase(
      'Bitte umschreiben Sie das Wort, wenn Sie es nicht kennen.',
      'اشرحوا الكلمة بكلمات أخرى إذا لم تعرفوها.',
    ),
    Phrase(
      'Die Sonne geht heute um acht Uhr unter.',
      'تغرب الشمس اليوم في الثامنة.',
    ),
    Phrase(
      'Ich habe den Artikel nur überflogen.',
      'قرأت المقال قراءة سريعة فقط.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Sie hat das Buch aus dem Spanischen ___.',
      translation: 'ترجمت الكتاب من الإسبانية.',
      answer: 'übersetzt',
      distractors: ['übergesetzt', 'geübersetzt'],
      explanation: '«يترجم» غير منفصل، فلا [[ge-]]: [[übersetzt]].',
    ),
    FillBlankExercise(
      sentence: 'Wir haben gestern alle Möbel ___.',
      translation: 'غيّرنا أمس مكان كل الأثاث.',
      answer: 'umgestellt',
      distractors: ['umstellt', 'geumstellt'],
      explanation: 'حركة في المكان: منفصل، و[[ge]] في الوسط.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Der Fahrer umfährt die Baustelle.',
      answer: 'Er fährt um die Baustelle herum.',
      distractors: [
        'Er fährt gegen die Baustelle.',
        'Er hält auf der Baustelle an.',
      ],
      optionsAreGerman: true,
      explanation: 'غير منفصل: يلتفّ حولها.',
    ),
    WordOrderExercise(
      sentence: 'Er unterbricht mich ständig.',
      translation: 'يقاطعني باستمرار.',
      explanation:
          '[[unterbrechen]] غير منفصل، فيبقى كلمة واحدة في المكان الثاني.',
    ),
    TypingExercise(
      prompt:
          'أكمل بـ[[zu]] + المصدر: [[Es ist schwer, Gedichte ___.]] '
          '(übersetzen)',
      answer: 'zu übersetzen',
      explanation: 'غير منفصل: [[zu]] قبل الفعل وليس في وسطه.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Entschuldigung, ich habe Sie ___.',
      translation: 'عذراً، قاطعتك.',
      answer: 'unterbrochen',
      distractors: ['untergebrochen', 'geunterbrochen'],
      topic: 'participle',
    ),
    FillBlankExercise(
      sentence: 'Die Sonne ___ im Winter früh unter.',
      translation: 'تغرب الشمس مبكّراً في الشتاء.',
      answer: 'geht',
      distractors: ['untergeht', 'gehen'],
      topic: 'separable',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Er hat den Baum umgefahren.',
      answer: 'Er ist gegen den Baum gefahren und der Baum ist gefallen.',
      distractors: [
        'Er ist um den Baum herumgefahren.',
        'Er hat neben dem Baum geparkt.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
    ),
    MultipleChoiceExercise(
      prompt: 'أين النبر في [[übersetzen]] بمعنى «يترجم»؟',
      answer: 'übersétzen',
      distractors: ['ǘbersetzen', 'übersetzén'],
      optionsAreGerman: true,
      topic: 'stress',
    ),
    WordOrderExercise(
      sentence: 'Sie blättert den Katalog durch.',
      translation: 'تتصفّح الكتالوج.',
      topic: 'separable',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Er hat den Vertrag schon ___.',
      translation: 'وقّع العقد.',
      answer: 'unterschrieben',
      distractors: ['untergeschrieben', 'geunterschrieben'],
      topic: 'participle',
      explanation: '[[unterschreiben]] غير منفصل: بلا [[ge-]].',
    ),
    TypingExercise(
      prompt:
          'اكتب Partizip II: [[durchblättern (trennbar) → ich habe das '
          'Heft ___]]',
      answer: 'durchgeblättert',
      topic: 'participle',
      explanation: 'منفصل، فتأتي [[ge]] بين الجزأين.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich habe die Frage überlegt.',
      distractors: [
        'Ich habe die Frage übergelegt.',
        'Ich habe die Frage geüberlegt.',
      ],
      optionsAreGerman: true,
      topic: 'participle',
      explanation: '[[überlegen]] بمعنى «يفكّر» غير منفصل.',
    ),
    FillBlankExercise(
      sentence: 'Es ist wichtig, niemanden ___.',
      translation: 'من المهمّ ألّا نقاطع أحداً.',
      answer: 'zu unterbrechen',
      distractors: ['unterzubrechen', 'unterbrechen zu'],
      topic: 'participle',
      explanation: 'غير منفصل: [[zu]] قبل الفعل.',
    ),
    FillBlankExercise(
      sentence: 'Morgen ___ wir in eine neue Wohnung um.',
      translation: 'غداً ننتقل إلى شقّة جديدة.',
      answer: 'ziehen',
      distractors: ['umziehen', 'umzogen'],
      topic: 'separable',
      explanation: '[[umziehen]] منفصل، و[[um]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي فعل منفصل؟',
      answer: 'umsteigen',
      distractors: ['unterbrechen', 'überraschen'],
      optionsAreGerman: true,
      topic: 'separable',
      explanation: '[[Ich steige um]]: البادئة تذهب إلى الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Das Schiff geht im Sturm unter.',
      translation: 'تغرق السفينة في العاصفة.',
      topic: 'separable',
      explanation: '[[untergehen]] منفصل، و[[unter]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[In Köln steigen wir ___.]] (umsteigen)',
      answer: 'um',
      topic: 'separable',
      explanation: 'البادئة المنفصلة في آخر الجملة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Sie überfliegt den Bericht.',
      answer: 'Sie liest ihn schnell.',
      distractors: ['Sie liest ihn sehr genau.', 'Sie schreibt ihn neu.'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'المعنى مجازي: قراءة سريعة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي معنى حرفي (حركة في المكان)؟',
      answer: 'Das Boot setzt uns über.',
      distractors: ['Er übersetzt den Roman.', 'Sie überlegt lange.'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'المعنى الحرفي مع فعل منفصل: [[setzt … über]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Ich umschreibe das Wort.',
      answer: 'Ich erkläre es mit anderen Worten.',
      distractors: ['Ich schreibe es noch einmal.', 'Ich lösche es.'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[umschreiben]] غير منفصل = يشرح بكلمات أخرى.',
    ),
    FillBlankExercise(
      sentence: 'Das Schild steht im Weg. Fahr es nicht ___!',
      translation: 'اللافتة في الطريق. لا تصدمها!',
      answer: 'um',
      distractors: ['über', 'durch'],
      topic: 'meaning',
      explanation: '[[úmfahren]] منفصل = يصدم ويُسقط.',
    ),
    MultipleChoiceExercise(
      prompt: 'إذا كان النبر على البادئة، فالفعل:',
      answer: 'منفصل',
      distractors: ['غير منفصل', 'منعكس'],
      topic: 'stress',
      explanation: 'مثال: [[úmsteigen → ich steige um]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين النبر في [[umstellen]] بمعنى «يغيّر المكان»؟',
      answer: 'úmstellen',
      distractors: ['umstéllen', 'umstellén'],
      optionsAreGerman: true,
      topic: 'stress',
      explanation: 'الفعل منفصل، فالنبر على البادئة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين النبر في [[unterbrechen]]؟',
      answer: 'unterbréchen',
      distractors: ['únterbrechen', 'unterbrechén'],
      optionsAreGerman: true,
      topic: 'stress',
      explanation: 'الفعل غير منفصل، فالنبر على الفعل نفسه.',
    ),
  ],
  words: b2PrefixesVariableWords,
);
