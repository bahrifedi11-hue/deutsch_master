import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_zero_conditional_inversion.dart';

const c1ZeroConditionalInversion = Lesson(
  id: 'c1-04-zero-conditional-inversion',
  levelCode: 'C1',
  title: 'الشرط بلا wenn وأشكال أخرى',
  titleGerman: 'Uneingeleitete Nebensätze',
  sections: [
    ExplanationSection(
      title: 'الفعل أولاً بدل wenn',
      body: 'نحذف [[wenn]] ونضع الفعل في أول الجملة. الأسلوب رسمي أو مكتوب:',
      phrases: [
        Phrase(
          'Sollten Sie Fragen haben, rufen Sie an.',
          'إن كانت لديكم أسئلة فاتّصلوا.',
        ),
        Phrase(
          'Hätte ich das gewusst, wäre ich gekommen.',
          'لو عرفت ذلك لأتيت.',
        ),
        Phrase(
          'Steigt das Wasser weiter, muss man das Dorf räumen.',
          'إن ارتفع الماء أكثر وجب إخلاء القرية.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'mag … auch: التنازل',
      body:
          '[[mögen]] أولاً و[[auch]] بعد الفاعل: «مهما كان …». والجملة '
          'الرئيسية تبقى بترتيبها العادي:',
      phrases: [
        Phrase(
          'Mag er auch reich sein, glücklich ist er nicht.',
          'قد يكون غنيّاً، لكنّه ليس سعيداً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'sei es … sei es …',
      body: '«سواء … أو …»، لذكر احتمالات لا تغيّر النتيجة:',
      phrases: [
        Phrase(
          'Er hilft immer, sei es am Tag, sei es in der Nacht.',
          'يساعد دائماً، سواء في النهار أو في الليل.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'لا نخلط بينهما',
      body:
          'الفعل أولاً قد يكون سؤالاً أيضاً. في الشرط تأتي بعده فاصلة ثم '
          'الجملة الرئيسية، وفيها الفعل أولاً (وقد تسبقه [[so]] أو '
          '[[dann]]):',
      phrases: [
        Phrase(
          'Kommt er nicht, dann fangen wir ohne ihn an.',
          'إن لم يأتِ بدأنا من دونه.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Sollte der Strom ausfallen, bleiben Sie bitte ruhig.',
      'إن انقطع التيّار فابقوا هادئين من فضلكم.',
    ),
    Phrase(
      'Wäre der Alarm früher gekommen, hätte es keine Verletzten '
          'gegeben.',
      'لو جاء الإنذار أبكر لما كان هناك جرحى.',
    ),
    Phrase(
      'Mag die Lage auch schwierig sein, wir geben nicht auf.',
      'مهما كان الوضع صعباً فلن نستسلم.',
    ),
    Phrase(
      'Gibt es keine Lösung, trifft sich der Krisenstab erneut.',
      'إن لم يوجد حلّ اجتمعت خليّة الأزمة من جديد.',
    ),
    Phrase(
      'Jede Hilfe ist willkommen, sei es Geld, sei es Zeit.',
      'كل مساعدة مرحّب بها، سواء كانت مالاً أو وقتاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ Sie Hilfe brauchen, drücken Sie diesen Knopf.',
      translation: 'إن احتجتم إلى مساعدة فاضغطوا هذا الزرّ.',
      answer: 'Sollten',
      distractors: ['Wären', 'Wenn sollten'],
      explanation: 'الشرط بلا [[wenn]]: [[Sollten Sie …]] في أول الجملة.',
    ),
    MultipleChoiceExercise(
      prompt: 'احذف [[wenn]]:',
      german: 'Wenn ich Zeit hätte, käme ich mit.',
      answer: 'Hätte ich Zeit, käme ich mit.',
      distractors: [
        'Ich hätte Zeit, käme ich mit.',
        'Hätte ich Zeit, ich käme mit wenn.',
      ],
      optionsAreGerman: true,
      explanation: 'الفعل [[hätte]] ينتقل إلى مكان [[wenn]].',
    ),
    FillBlankExercise(
      sentence: 'Mag das Haus ___ alt sein, es ist gemütlich.',
      translation: 'قد يكون البيت قديماً، لكنّه مريح.',
      answer: 'auch',
      distractors: ['denn', 'sonst'],
      explanation: 'التنازل: [[mag … auch]].',
    ),
    WordOrderExercise(
      sentence: 'Regnet es morgen, bleiben wir zu Hause.',
      translation: 'إن نزل المطر غداً بقينا في البيت.',
      explanation:
          'الفعل [[regnet]] أولاً بدل [[wenn]]، وبعد الفاصلة فعل الجملة '
          'الرئيسية.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Er ist nie pünktlich, sei es im Beruf, ___ '
          'es privat.]]',
      answer: 'sei',
      explanation: 'الثنائي: [[sei es … sei es …]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ das Wetter schlecht werden, sagen wir das Fest ab.',
      translation: 'إن ساء الطقس ألغينا الحفل.',
      answer: 'Sollte',
      distractors: ['Wäre', 'Hätte'],
      topic: 'zero',
    ),
    MultipleChoiceExercise(
      prompt: 'احذف [[wenn]]:',
      german: 'Wenn du früher gekommen wärst, hättest du sie getroffen.',
      answer: 'Wärst du früher gekommen, hättest du sie getroffen.',
      distractors: [
        'Du wärst früher gekommen, hättest du sie getroffen.',
        'Wärst du früher gekommen, du hättest sie wenn getroffen.',
      ],
      optionsAreGerman: true,
      topic: 'past',
    ),
    FillBlankExercise(
      sentence: '___ er auch müde sein, er arbeitet weiter.',
      translation: 'قد يكون متعباً، لكنّه يواصل العمل.',
      answer: 'Mag',
      distractors: ['Soll', 'Will'],
      topic: 'mag',
    ),
    FillBlankExercise(
      sentence: 'Wir brauchen jeden, ___ es als Fahrer, sei es als Koch.',
      translation: 'نحتاج إلى الجميع، سواء سائقين أو طبّاخين.',
      answer: 'sei',
      distractors: ['ist', 'mag'],
      topic: 'sei',
    ),
    WordOrderExercise(
      sentence: 'Hätten wir Geld, würden wir das Haus kaufen.',
      translation: 'لو كان عندنا مال لاشترينا البيت.',
      topic: 'zero',
    ),
  ],
  support: [
    TypingExercise(
      prompt:
          'أكمل بفعل [[sollen]]: [[___ Sie Fragen haben, schreiben Sie '
          'uns.]]',
      answer: 'Sollten',
      topic: 'zero',
      explanation: 'مع [[Sie]]: [[Sollten Sie …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Kommst du zu spät, ist die Tür zu.',
      answer: 'Wenn du zu spät kommst, ist die Tür zu.',
      distractors: [
        'Weil du zu spät kommst, ist die Tür zu.',
        'Die Tür ist zu, obwohl du zu spät kommst.',
      ],
      optionsAreGerman: true,
      topic: 'zero',
      explanation: 'الفعل أولاً مع جملة رئيسية بعده = [[wenn]].',
    ),
    WordOrderExercise(
      sentence: 'Findet ihr den Schlüssel, ruft bitte an.',
      translation: 'إن وجدتم المفتاح فاتّصلوا من فضلكم.',
      topic: 'zero',
      explanation: '[[findet]] أولاً بدل [[wenn]].',
    ),
    FillBlankExercise(
      sentence: '___ der Damm brechen, wäre die Stadt in Gefahr.',
      translation: 'لو انكسر السدّ لكانت المدينة في خطر.',
      answer: 'Würde',
      distractors: ['Wenn', 'Mag auch'],
      topic: 'zero',
      explanation: 'شرط غير متوقّع: [[würde]] في أول الجملة بدل [[wenn]].',
    ),
    FillBlankExercise(
      sentence: '___ ich das geahnt, hätte ich dich gewarnt.',
      translation: 'لو توقّعت ذلك لحذّرتك.',
      answer: 'Hätte',
      distractors: ['Wäre', 'Würde'],
      topic: 'past',
      explanation: 'Partizip II [[geahnt]] مع [[haben]]: [[hätte … geahnt]].',
    ),
    FillBlankExercise(
      sentence: '___ sie langsamer gefahren, wäre nichts passiert.',
      translation: 'لو قادت أبطأ لما حدث شيء.',
      answer: 'Wäre',
      distractors: ['Hätte', 'Würde'],
      topic: 'past',
      explanation: '[[fahren]] فعل حركة مع [[sein]]: [[wäre … gefahren]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Hätte er gefragt, hätte ich geholfen.',
      answer: 'لم يسأل، ولذلك لم أساعد',
      distractors: ['سأل فساعدته', 'سيسأل وسأساعده'],
      topic: 'past',
      explanation: 'Konjunktiv II في الماضي: الشيء لم يحدث.',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل: [[___ wir früher angefangen, wären wir jetzt '
          'fertig.]]',
      answer: 'Hätten',
      topic: 'past',
      explanation: '[[anfangen]] مع [[haben]]: [[hätten … angefangen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Mag der Weg auch lang sein, wir gehen zu Fuß.',
      distractors: [
        'Mag der Weg auch lang ist, wir gehen zu Fuß.',
        'Mag auch der Weg lang sein, gehen zu Fuß wir.',
      ],
      optionsAreGerman: true,
      topic: 'mag',
      explanation: '[[mag]] فعل مساعد: المصدر [[sein]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Mögen die Preise ___ steigen, die Leute kaufen weiter.',
      translation: 'مهما ارتفعت الأسعار يواصل الناس الشراء.',
      answer: 'auch',
      distractors: ['nur wenn', 'denn'],
      topic: 'mag',
      explanation: 'مع الجمع [[mögen … auch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Mag er auch streng sein, er ist gerecht.',
      answer: 'هو عادل رغم صرامته',
      distractors: ['هو صارم لأنّه عادل', 'ليس عادلاً ولا صارماً'],
      topic: 'mag',
      explanation: '[[mag … auch]] = «رغم أنّ».',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمتين: [[Sie reist viel, ___ beruflich, sei es privat.]]',
      answer: 'sei es',
      topic: 'sei',
      explanation: 'نكرّر [[sei es]] قبل كل احتمال.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Alle helfen mit, sei es alt, sei es jung.',
      distractors: [
        'Alle helfen mit, ist es alt, sei es jung.',
        'Alle helfen mit, sei es alt, ist jung.',
      ],
      optionsAreGerman: true,
      topic: 'sei',
      explanation:
          'نذكر احتمالين والنتيجة واحدة، فنكرّر [[sei es]] قبل كل احتمال: '
          '[[sei es …, sei es …]]',
    ),
    FillBlankExercise(
      sentence:
          'Er findet immer einen Grund, ___ das Wetter, sei es der Verkehr.',
      translation: 'يجد دائماً سبباً، سواء كان الطقس أو حركة المرور.',
      answer: 'sei es',
      distractors: ['es sei denn', 'mag es'],
      topic: 'sei',
      explanation: '[[es sei denn]] تعني «إلا إذا»، وهنا نذكر احتمالين.',
    ),
    WordOrderExercise(
      sentence: 'Man lernt überall, sei es zu Hause, sei es unterwegs.',
      translation: 'نتعلّم في كل مكان، سواء في البيت أو في الطريق.',
      topic: 'sei',
      explanation: 'احتمالان بعد الفاصلة، وقبل كل واحد [[sei es]].',
    ),
  ],
  words: c1ZeroConditionalInversionWords,
);
