import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_long_sentences.dart';

const c1LongSentences = Lesson(
  id: 'c1-28-long-sentences',
  levelCode: 'C1',
  title: 'الجملة المتشعّبة',
  titleGerman: 'Komplexe Satzgefüge',
  sections: [
    ExplanationSection(
      title: 'كيف نقرؤها؟',
      body:
          'نبحث أولاً عن الفعل الرئيسي في المكان الثاني، ثم عن أدوات '
          'الربط، ثم عن فعل كل جملة فرعية في آخرها:',
      phrases: [
        Phrase(
          'Der Philosoph glaubt, dass der Mensch, obwohl er oft irrt, die '
              'Wahrheit suchen muss.',
          'يعتقد الفيلسوف أنّ على الإنسان، مع أنّه يخطئ كثيراً، أن يبحث عن '
              'الحقيقة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'جملة داخل جملة',
      body: 'الجملة الداخلية تقف بين فاصلتين، ولها فعلها في آخرها:',
      phrases: [
        Phrase(
          'Das Buch, das er schrieb, als er krank war, wurde berühmt.',
          'الكتاب الذي كتبه وهو مريض صار مشهوراً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نمسك القطع واحدة واحدة',
      body:
          'نحذف الجمل الداخلية فتبقى الجملة الأساسية: [[Das Buch wurde '
          'berühmt.]] ثم نضيف الباقي:',
      phrases: [
        Phrase(
          'Welches Buch? Das, das er schrieb. Wann? Als er krank war.',
          'أيّ كتاب؟ الذي كتبه. متى؟ عندما كان مريضاً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كيف نكتبها؟',
      body: 'مستويان على الأكثر. وإلا نوزّع المعنى على جملتين أو ثلاث:',
      phrases: [
        Phrase(
          'Er war krank, als er das Buch schrieb. Später wurde es berühmt.',
          'كان مريضاً عندما كتب الكتاب. وصار مشهوراً فيما بعد.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Ich weiß, dass die Frau, die dort steht, Philosophin ist.',
      'أعرف أنّ المرأة الواقفة هناك فيلسوفة.',
    ),
    Phrase(
      'Er sagte, er komme, sobald er könne.',
      'قال إنّه سيأتي حالما يستطيع.',
    ),
    Phrase(
      'Wer behauptet, dass alles vorbestimmt sei, leugnet die '
          'Willensfreiheit.',
      'من يدّعي أنّ كل شيء مقدّر ينكر حرّية الإرادة.',
    ),
    Phrase(
      'Der Gedanke, dass das Dasein keinen Sinn hat, macht vielen '
          'Angst.',
      'فكرة أنّ الوجود بلا معنى تخيف كثيرين.',
    ),
    Phrase(
      'Weil sie wusste, dass er lügt, schwieg sie.',
      'سكتت لأنّها كانت تعرف أنّه يكذب.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما الجملة الأساسية؟',
      german: 'Der Mann, der gestern anrief, als wir aßen, ist mein Onkel.',
      answer: 'Der Mann ist mein Onkel.',
      distractors: ['Der Mann rief gestern an.', 'Wir aßen gestern.'],
      optionsAreGerman: true,
      explanation: 'نحذف ما بين الفواصل.',
    ),
    FillBlankExercise(
      sentence: 'Ich glaube, dass das Kind, das dort weint, seine Mutter ___.',
      translation: 'أعتقد أنّ الطفل الذي يبكي هناك يبحث عن أمّه.',
      answer: 'sucht',
      distractors: ['suchen', 'sucht es'],
      explanation: 'فعل جملة [[dass]] في آخرها، وفاعله [[das Kind]].',
    ),
    FillBlankExercise(
      sentence: 'Das Haus, in ___ er geboren wurde, steht leer.',
      translation: 'البيت الذي وُلد فيه خالٍ.',
      answer: 'dem',
      distractors: ['das', 'den'],
      explanation: '[[in]] + Dativ محايد: [[in dem]].',
    ),
    WordOrderExercise(
      sentence: 'Ich weiß, dass er kommt, wenn er kann.',
      translation: 'أعرف أنّه سيأتي إن استطاع.',
      explanation: 'الجملة الرئيسية، ثم [[dass]]، ثم [[wenn]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بأداة ربط: [[Die Idee, ___ alle Menschen gleich sind, ist '
          'alt.]]',
      answer: 'dass',
      explanation: 'جملة [[dass]] تشرح الاسم [[Idee]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما الجملة الأساسية؟',
      german: 'Die Frage, die er stellte, bevor er ging, blieb offen.',
      answer: 'Die Frage blieb offen.',
      distractors: ['Er stellte die Frage.', 'Er ging.'],
      optionsAreGerman: true,
      topic: 'main',
    ),
    FillBlankExercise(
      sentence: 'Sie sagt, dass der Text, den sie gelesen ___, schwierig war.',
      translation: 'تقول إنّ النصّ الذي قرأته كان صعباً.',
      answer: 'hat',
      distractors: ['war', 'haben'],
      topic: 'verb',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نبسّط الجملة؟',
      german: 'Der Mann, der, weil er müde war, einschlief, verpasste den Zug.',
      answer: 'Der Mann war müde und schlief ein. So verpasste er den Zug.',
      distractors: [
        'Der Mann verpasste den Zug und war deshalb müde.',
        'Der Zug, der einschlief, verpasste den Mann.',
      ],
      optionsAreGerman: true,
      topic: 'split',
    ),
    FillBlankExercise(
      sentence: 'Der Gedanke, ___ er allein bleiben könnte, quälte ihn.',
      translation: 'كانت فكرة أنّه قد يبقى وحيداً تعذّبه.',
      answer: 'dass',
      distractors: ['der', 'ob nicht'],
      topic: 'link',
    ),
    WordOrderExercise(
      sentence: 'Er fragt, ob der, der klingelt, warten kann.',
      translation: 'يسأل إن كان من يدقّ الجرس يستطيع الانتظار.',
      topic: 'verb',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما الجملة الأساسية؟',
      german: 'Das Kleid, das sie trug, als sie heiratete, war blau.',
      answer: 'Das Kleid war blau.',
      distractors: ['Sie trug das Kleid.', 'Sie heiratete.'],
      optionsAreGerman: true,
      topic: 'main',
      explanation: 'نحذف جملتي [[das …]] و[[als …]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفعل الرئيسي؟',
      german: 'Wer liest, was er versteht, lernt schnell.',
      answer: 'lernt',
      distractors: ['liest', 'versteht'],
      optionsAreGerman: true,
      topic: 'main',
      explanation: 'الجملة الرئيسية بعد الفاصلة الأخيرة: [[lernt schnell]].',
    ),
    TypingExercise(
      prompt:
          'اكتب الفعل الرئيسي: [[Der Hund, der bellte, weil es klingelte, '
          'schläft jetzt.]]',
      answer: 'schläft',
      topic: 'main',
      explanation: 'الفاعل [[der Hund]]، وفعله بعد الجمل الداخلية.',
    ),
    MultipleChoiceExercise(
      prompt: 'كم جملة فرعية في هذه الجملة؟',
      german: 'Ich hoffe, dass du kommst, wenn du Zeit hast.',
      answer: 'اثنتان',
      distractors: ['واحدة', 'ثلاث'],
      topic: 'main',
      explanation:
          'كل رابطة تفتح جملة فرعية لها فعل في آخرها: [[dass du kommst]] '
          'و[[wenn du Zeit hast]].',
    ),
    FillBlankExercise(
      sentence: 'Er weiß, dass die Leute, die hier wohnen, ihn nicht ___.',
      translation: 'يعرف أنّ الناس الساكنين هنا لا يحبّونه.',
      answer: 'mögen',
      distractors: ['mag', 'mögen sie'],
      topic: 'verb',
      explanation: 'الفاعل [[die Leute]] جمع: [[mögen]].',
    ),
    FillBlankExercise(
      sentence: 'Das Bild, das sie malte, bevor sie starb, ___ im Museum.',
      translation: 'اللوحة التي رسمتها قبل أن تموت معلّقة في المتحف.',
      answer: 'hängt',
      distractors: ['hängen', 'hing es'],
      topic: 'verb',
      explanation: 'الفعل الرئيسي بعد آخر فاصلة، وفاعله [[das Bild]].',
    ),
    WordOrderExercise(
      sentence: 'Sie sagt, dass sie wartet, bis er kommt.',
      translation: 'تقول إنّها تنتظر حتى يأتي.',
      topic: 'verb',
      explanation: 'كل جملة فرعية فعلها في آخرها.',
    ),
    FillBlankExercise(
      sentence: 'Er hofft, ___ er gesund ist, wenn die Ferien beginnen.',
      translation: 'يأمل أن يكون بصحّة جيّدة عندما تبدأ العطلة.',
      answer: 'dass',
      distractors: ['ob', 'der'],
      topic: 'link',
      explanation: 'بعد [[hoffen]] تأتي [[dass]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بأداة: [[Die Philosophin, ___ das Buch schrieb, lebt in '
          'Zürich.]]',
      answer: 'die',
      topic: 'link',
      explanation: 'الموصول المؤنّث في Nominativ: [[die]].',
    ),
    FillBlankExercise(
      sentence: 'Die Tatsache, ___ niemand fragte, wunderte sie.',
      translation: 'أدهشها كون لا أحد سأل.',
      answer: 'dass',
      distractors: ['die', 'was'],
      topic: 'link',
      explanation: 'جملة تشرح الاسم [[Tatsache]]: [[dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كم مستوى يكفي في جملة نكتبها؟',
      answer: 'مستويان على الأكثر',
      distractors: ['أربعة على الأقلّ', 'لا حدّ لذلك'],
      topic: 'split',
      explanation: 'أكثر من ذلك يضيّع القارئ.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نبسّط الجملة؟',
      german: 'Ich glaube, dass er, weil er Angst hat, schweigt.',
      answer: 'Er schweigt. Ich glaube, er hat Angst.',
      distractors: [
        'Ich habe Angst, weil er schweigt.',
        'Er glaubt, dass ich schweige.',
      ],
      optionsAreGerman: true,
      topic: 'split',
      explanation: 'نوزّع المعنى على جملتين قصيرتين.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نقسم الجملة الطويلة؟',
      answer: 'ليصل المعنى من أول قراءة',
      distractors: ['لأنّ الجمل الفرعية خاطئة', 'ليصير النصّ أطول'],
      topic: 'split',
      explanation: 'الوضوح أهمّ من التعقيد.',
    ),
    WordOrderExercise(
      sentence: 'Das Buch, das er schrieb, war schwer.',
      translation: 'كان الكتاب الذي كتبه صعباً.',
      topic: 'verb',
      explanation: 'الموصول بين فاصلتين، ثم الفعل الرئيسي.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين تقف الفاصلتان؟',
      answer: 'Der Satz, den du suchst, steht auf Seite drei.',
      distractors: [
        'Der Satz den du suchst, steht auf Seite drei.',
        'Der Satz, den du suchst steht auf Seite drei.',
      ],
      optionsAreGerman: true,
      topic: 'link',
      explanation: 'الجملة الداخلية بين فاصلتين دائماً.',
    ),
  ],
  words: c1LongSentencesWords,
);
