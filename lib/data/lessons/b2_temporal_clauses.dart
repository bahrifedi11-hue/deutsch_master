import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_temporal_clauses.dart';

const b2TemporalClauses = Lesson(
  id: 'b2-01-temporal-clauses',
  levelCode: 'B2',
  title: 'جمل الزمن: sobald و solange و sooft و ehe',
  titleGerman: 'Temporalsätze II',
  sections: [
    ExplanationSection(
      title: 'أربع روابط جديدة للزمن',
      body:
          'كلها تبدأ جملة فرعية، فيأتي الفعل المصرَّف في آخرها.\n'
          'إذا بدأت الجملة الفرعية يأتي فعل الجملة الرئيسية بعد الفاصلة '
          'مباشرة.',
      phrases: [
        Phrase(
          'Sobald es hell wird, stehe ich auf.',
          'حالما يطلع الضوء أستيقظ.',
        ),
        Phrase(
          'Solange du hier wohnst, hilfst du im Haushalt.',
          'طالما تسكن هنا فإنّك تساعد في أعمال البيت.',
        ),
        Phrase('Sooft ich kann, gehe ich zu Fuß.', 'كلما استطعت أذهب مشياً.'),
        Phrase(
          'Ehe ich gehe, mache ich das Licht aus.',
          'قبل أن أذهب أطفئ النور.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أي رابطة لأي معنى؟',
      body:
          '[[sobald]]: حدث يبدأ بعد الآخر مباشرة. [[solange]]: حدثان '
          'يستمرّان المدّة نفسها. [[sooft]]: في كل مرّة. [[ehe]] مثل '
          '[[bevor]]، لكنّها أكثر في اللغة المكتوبة.',
    ),
    ExplanationSection(
      title: 'الأزمنة',
      body:
          'مع [[solange]] نستعمل الزمن نفسه في الجملتين. ومع [[sobald]] '
          'يكون الحدث الأول غالباً في Perfekt، والثاني في المضارع:',
      phrases: [
        Phrase(
          'Sobald ich angekommen bin, rufe ich dich an.',
          'حالما أصل أتّصل بك.',
        ),
        Phrase(
          'Solange er krank war, blieb er im Bett.',
          'طالما كان مريضاً بقي في السرير.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'انتبه: كلمة واحدة أم كلمتان؟',
      body:
          'رابطة الجملة كلمة واحدة: [[solange du lernst]]. أمّا السؤال أو '
          'الوصف فكلمتان: [[so lange]] (مدّة طويلة هكذا) و[[so oft]] '
          '(مرّات كثيرة هكذا):',
      phrases: [
        Phrase(
          'Warum hat das so lange gedauert?',
          'لماذا استغرق ذلك كل هذا الوقت؟',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Sobald der Film zu Ende ist, gehen wir schlafen.',
      'حالما ينتهي الفيلم نذهب إلى النوم.',
    ),
    Phrase(
      'Solange die Sonne scheint, sitzen wir draußen.',
      'طالما الشمس ساطعة نجلس في الخارج.',
    ),
    Phrase(
      'Sooft sie nach Wien fährt, besucht sie ihre Tante.',
      'كلما سافرت إلى فيينا تزور خالتها.',
    ),
    Phrase(
      'Er las den Vertrag genau, ehe er ihn unterschrieb.',
      'قرأ العقد بدقّة قبل أن يوقّعه.',
    ),
    Phrase(
      'Sobald sie das Geld gespart hat, kauft sie ein Fahrrad.',
      'حالما توفّر المال تشتري دراجة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ ich zu Hause bin, schicke ich dir die Fotos.',
      translation: 'حالما أكون في البيت أرسل إليك الصور.',
      answer: 'Sobald',
      distractors: ['Ehe', 'Obwohl'],
      explanation: 'الإرسال يأتي بعد الوصول مباشرة: [[sobald]].',
    ),
    FillBlankExercise(
      sentence:
          '___ das Baby schläft, können wir in Ruhe reden. Danach geht es '
          'nicht mehr.',
      translation: 'طالما الطفل نائم يمكننا أن نتحدّث بهدوء. بعد ذلك لن يمكن.',
      answer: 'Solange',
      distractors: ['Ehe', 'Damit'],
      explanation: 'الحدثان يستمرّان المدّة نفسها: [[solange]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sooft ich ihn sehe, lacht er.',
      distractors: [
        'Sooft ich sehe ihn, lacht er.',
        'Sooft ich ihn sehe, er lacht.',
      ],
      optionsAreGerman: true,
      explanation:
          'الفعل [[sehe]] في آخر الجملة الفرعية، ثم يأتي [[lacht]] بعد '
          'الفاصلة مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Ehe du kochst, musst du einkaufen.',
      translation: 'قبل أن تطبخ عليك أن تتسوّق.',
      explanation:
          '[[ehe]] = [[bevor]]: الفعل [[kochst]] في آخر الجملة الفرعية.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[___ ich den Brief gelesen habe, antworte '
          'ich.]] (حالما)',
      answer: 'Sobald',
      explanation: 'القراءة أولاً ثم الجواب مباشرة: [[sobald]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ der Regen aufgehört hat, gehen wir los.',
      translation: 'حالما يتوقّف المطر ننطلق.',
      answer: 'Sobald',
      distractors: ['Ehe', 'Obwohl'],
      topic: 'sobald',
    ),
    FillBlankExercise(
      sentence: '___ du Fieber hast, darfst du nicht schwimmen gehen.',
      translation: 'طالما عندك حمّى لا يجوز لك أن تذهب للسباحة.',
      answer: 'Solange',
      distractors: ['Ehe', 'Damit'],
      topic: 'solange',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[sooft]] في هذه الجملة؟',
      german: 'Sooft ich Zeit habe, lese ich.',
      answer: 'jedes Mal, wenn',
      distractors: ['nur einmal, als', 'kurz bevor'],
      optionsAreGerman: true,
      topic: 'sooft',
    ),
    WordOrderExercise(
      sentence: 'Ehe er geht, trinkt er einen Kaffee.',
      translation: 'قبل أن يذهب يشرب قهوة.',
      topic: 'ehe',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Solange es regnet, bleiben wir hier.',
      distractors: [
        'Solange es regnet, wir bleiben hier.',
        'Solange regnet es, bleiben wir hier.',
      ],
      optionsAreGerman: true,
      topic: 'order',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ich rufe dich an, ___ ich mehr weiß.',
      translation: 'أتّصل بك حالما أعرف أكثر.',
      answer: 'sobald',
      distractors: ['ehe', 'obwohl'],
      topic: 'sobald',
      explanation: 'أعرف أولاً، ثم أتّصل مباشرة: [[sobald]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة معناها «حالما»؟',
      answer: 'Sobald du fertig bist, essen wir.',
      distractors: [
        'Ehe du fertig bist, essen wir.',
        'Solange du fertig bist, essen wir.',
      ],
      optionsAreGerman: true,
      topic: 'sobald',
      explanation: '[[sobald]]: الأكل يبدأ بعد الانتهاء مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Sobald der Bus kommt, steigen wir ein.',
      translation: 'حالما تأتي الحافلة نصعد.',
      topic: 'sobald',
      explanation:
          'الفعل [[kommt]] في آخر الجملة الفرعية، ثم [[steigen]] مباشرة.',
    ),
    FillBlankExercise(
      sentence: 'Bitte warte hier, ___ ich im Laden bin.',
      translation: 'انتظر هنا من فضلك طالما أنا في المتجر.',
      answer: 'solange',
      distractors: ['ehe', 'obwohl'],
      topic: 'solange',
      explanation: 'الانتظار يستمرّ مدّة وجودي في المتجر: [[solange]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[___ ich lebe, vergesse ich das nicht.]] '
          '(طالما)',
      answer: 'Solange',
      topic: 'solange',
      explanation: 'رابطة الجملة تُكتب كلمة واحدة: [[solange]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين تُكتب كلمتان منفصلتان؟',
      answer: 'Warum dauert das so lange?',
      distractors: [
        'Bleib, so lange du willst.',
        'So lange es regnet, warte ich.',
      ],
      optionsAreGerman: true,
      topic: 'solange',
      explanation:
          'هنا لا توجد جملة فرعية، بل وصف للمدّة: [[so lange]]. الرابطة '
          '[[solange]] كلمة واحدة.',
    ),
    FillBlankExercise(
      sentence:
          '___ wir uns treffen, sprechen wir über Fußball. Das ist immer '
          'so.',
      translation: 'كلما التقينا نتحدّث عن كرة القدم. هذا هو الحال دائماً.',
      answer: 'Sooft',
      distractors: ['Ehe', 'Damit'],
      topic: 'sooft',
      explanation: '[[immer]] تدلّ على التكرار: [[sooft]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Du darfst mich besuchen, ___ du willst.]] '
          '(كلما)',
      answer: 'sooft',
      topic: 'sooft',
      explanation: 'في كل مرّة تريد: [[sooft]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة تعبّر عن التكرار؟',
      answer: 'Sooft er anruft, freue ich mich.',
      distractors: [
        'Sobald er heute anruft, gehe ich.',
        'Ehe er anruft, esse ich.',
      ],
      optionsAreGerman: true,
      topic: 'sooft',
      explanation: '[[sooft]] = في كل مرّة.',
    ),
    FillBlankExercise(
      sentence: 'Wasch dir die Hände, ___ du isst!',
      translation: 'اغسل يديك قبل أن تأكل!',
      answer: 'ehe',
      distractors: ['sobald', 'solange'],
      topic: 'ehe',
      explanation: 'الغسل أولاً ثم الأكل: [[ehe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة لها معنى [[ehe]]؟',
      answer: 'bevor',
      distractors: ['nachdem', 'seitdem'],
      optionsAreGerman: true,
      topic: 'ehe',
      explanation: '[[ehe]] و[[bevor]] بالمعنى نفسه: قبل أن.',
    ),
    WordOrderExercise(
      sentence: 'Ehe wir abfahren, tanken wir noch.',
      translation: 'قبل أن ننطلق نملأ الخزّان.',
      topic: 'ehe',
      explanation:
          '[[abfahren]] فعل منفصل، وفي الجملة الفرعية يُكتب كلمة واحدة في '
          'الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sobald ich Geld habe, kaufe ich es.',
      distractors: [
        'Sobald ich habe Geld, kaufe ich es.',
        'Sobald ich Geld habe, ich kaufe es.',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation:
          'الفعل في آخر الجملة الفرعية، ثم فعل الجملة الرئيسية مباشرة.',
    ),
    FillBlankExercise(
      sentence: 'Solange der Laden offen ___, kannst du einkaufen.',
      translation: 'طالما المتجر مفتوح يمكنك أن تتسوّق.',
      answer: 'ist',
      distractors: ['war', 'sein'],
      topic: 'order',
      explanation: 'الزمن نفسه في الجملتين، والفعل المصرَّف في الآخر: [[ist]].',
    ),
    WordOrderExercise(
      sentence: 'Sooft ich ihn frage, sagt er nichts.',
      translation: 'كلما سألته لا يقول شيئاً.',
      topic: 'order',
      explanation: 'الفعلان متجاوران، وبينهما فاصلة: [[frage, sagt]].',
    ),
  ],
  words: b2TemporalClausesWords,
);
