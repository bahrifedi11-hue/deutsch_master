import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_conditional_clauses.dart';

const b2ConditionalClauses = Lesson(
  id: 'b2-05-conditional-clauses',
  levelCode: 'B2',
  title: 'الشرط: falls و sofern و es sei denn',
  titleGerman: 'Konditionalsätze II',
  sections: [
    ExplanationSection(
      title: 'الرابطتان falls و sofern',
      body:
          'كلتاهما تشبه [[wenn]]، والفعل في الآخر. [[falls]] (في حال): '
          'ربّما يحدث وربّما لا. [[sofern]] (بشرط أن): شرط ضروري، وهي '
          'رسمية:',
      phrases: [
        Phrase(
          'Falls es regnet, nehmen wir das Auto.',
          'في حال نزل المطر نأخذ السيارة.',
        ),
        Phrase(
          'Die Versicherung zahlt, sofern Sie den Schaden sofort melden.',
          'يدفع التأمين بشرط أن تبلّغوا عن الضرر فوراً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التعبير es sei denn',
      body:
          '[[es sei denn]] يعني «إلّا إذا». نضع بعده فاصلة ثم جملة رئيسية '
          'عادية:',
      phrases: [
        Phrase(
          'Ich komme, es sei denn, ich bin krank.',
          'سآتي، إلّا إذا كنت مريضاً.',
        ),
        Phrase(
          'Wir zahlen nicht, es sei denn, der Schaden ist neu.',
          'لا ندفع، إلّا إذا كان الضرر جديداً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكلمة vorausgesetzt',
      body:
          '[[vorausgesetzt]] تعني «بشرط». بعدها [[dass]] والفعل في الآخر، '
          'أو جملة رئيسية بلا [[dass]]:',
      phrases: [
        Phrase(
          'Wir unterschreiben, vorausgesetzt, dass der Preis stimmt.',
          'نوقّع بشرط أن يكون السعر صحيحاً.',
        ),
        Phrase(
          'Wir unterschreiben, vorausgesetzt, der Preis stimmt.',
          'نوقّع بشرط أن يكون السعر صحيحاً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكلمة angenommen',
      body:
          '[[angenommen]] تعني «لنفترض». تبدأ الكلام، وبعدها فاصلة وجملة '
          'رئيسية:',
      phrases: [
        Phrase(
          'Angenommen, du verlierst den Schlüssel. Wer bezahlt dann?',
          'لنفترض أنّك أضعت المفتاح. من يدفع عندئذ؟',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Falls du Fragen hast, ruf mich an!',
      'في حال كانت عندك أسئلة اتّصل بي!',
    ),
    Phrase(
      'Sofern nichts dazwischenkommt, beginnen wir am Montag.',
      'إذا لم يطرأ شيء نبدأ يوم الاثنين.',
    ),
    Phrase(
      'Der Vertrag läuft weiter, es sei denn, Sie kündigen.',
      'يستمرّ العقد، إلّا إذا فسختموه.',
    ),
    Phrase(
      'Du kannst mein Rad nehmen, vorausgesetzt, dass du vorsichtig '
          'fährst.',
      'يمكنك أن تأخذ دراجتي بشرط أن تقود بحذر.',
    ),
    Phrase(
      'Angenommen, es brennt. Was machst du zuerst?',
      'لنفترض أنّ حريقاً اندلع. ماذا تفعل أولاً؟',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ der Zug ausfällt, nehmen wir ein Taxi.',
      translation: 'في حال أُلغي القطار نأخذ سيارة أجرة.',
      answer: 'Falls',
      distractors: ['Es sei denn', 'Damit'],
      explanation:
          'ربّما يُلغى القطار، والفعل [[ausfällt]] في الآخر: [[falls]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich gehe, es sei denn, es regnet.',
      distractors: [
        'Ich gehe, es sei denn, es regnen.',
        'Ich gehe, es sei denn, regnet es.',
      ],
      optionsAreGerman: true,
      explanation: 'بعد [[es sei denn]] فاصلة ثم جملة رئيسية: الفاعل ثم الفعل.',
    ),
    FillBlankExercise(
      sentence:
          'Sie bekommen das Geld, vorausgesetzt, ___ Sie eine Rechnung '
          'haben.',
      translation: 'تحصلون على المال بشرط أن تكون عندكم فاتورة.',
      answer: 'dass',
      distractors: ['ob', 'denn'],
      explanation: 'الفعل [[haben]] في الآخر: [[vorausgesetzt, dass …]].',
    ),
    WordOrderExercise(
      sentence: 'Wir zahlen, sofern Sie uns informieren.',
      translation: 'ندفع بشرط أن تبلّغونا.',
      explanation:
          '[[sofern]] تبدأ جملة فرعية، والفعل [[informieren]] في آخرها.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___, du gewinnst im Lotto. Was machst du?]] (لنفترض)',
      answer: 'Angenommen',
      explanation: '[[angenommen]] في أول الكلام، ثم فاصلة وجملة رئيسية.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ jemand klingelt, mach bitte die Tür auf!',
      translation: 'في حال رنّ أحد الجرس افتح الباب من فضلك!',
      answer: 'Falls',
      distractors: ['Es sei denn', 'Damit'],
      topic: 'falls',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[sofern]]؟',
      german: 'Er darf fahren, sofern er gesund ist.',
      answer: 'nur wenn',
      distractors: ['obwohl', 'bis'],
      optionsAreGerman: true,
      topic: 'sofern',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er kommt, es sei denn, er muss arbeiten.',
      distractors: [
        'Er kommt, es sei denn, er arbeiten muss.',
        'Er kommt, es sei denn, muss er arbeiten.',
      ],
      optionsAreGerman: true,
      topic: 'denn',
    ),
    FillBlankExercise(
      sentence:
          'Wir kaufen das Haus, vorausgesetzt, dass die Bank uns Geld ___.',
      translation: 'نشتري البيت بشرط أن يعطينا البنك مالاً.',
      answer: 'gibt',
      distractors: ['geben', 'gegeben'],
      topic: 'vorausgesetzt',
    ),
    WordOrderExercise(
      sentence: 'Falls du Hunger hast, koche ich etwas.',
      translation: 'في حال كنت جائعاً أطبخ شيئاً.',
      topic: 'falls',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Nimm einen Schirm mit, ___ es regnet!',
      translation: 'خذ مظلّة معك في حال نزل المطر!',
      answer: 'falls',
      distractors: ['es sei denn', 'damit'],
      topic: 'falls',
      explanation: 'ربّما ينزل المطر: [[falls]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Falls er kommt, sag es mir!',
      distractors: [
        'Falls er kommt, sag es mich!',
        'Falls kommt er, sag es mir!',
      ],
      optionsAreGerman: true,
      topic: 'falls',
      explanation:
          'الفعل [[kommt]] في آخر الجملة الفرعية، و[[sagen]] مع Dativ: '
          '[[mir]].',
    ),
    WordOrderExercise(
      sentence: 'Falls ich zu spät bin, fangt ohne mich an.',
      translation: 'في حال تأخّرت ابدؤوا من دوني.',
      topic: 'falls',
      explanation:
          'الفعل [[bin]] في آخر الجملة الفرعية، ثم الأمر [[fangt … an]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[___ Sie Hilfe brauchen, fragen Sie mich!]] (في حال، '
          'تبدأ بـ[[F]])',
      answer: 'Falls',
      topic: 'falls',
      explanation: '[[falls]]: ربّما تحتاجون إلى مساعدة وربّما لا.',
    ),
    FillBlankExercise(
      sentence: 'Das Gerät wird repariert, ___ noch Garantie besteht.',
      translation: 'يُصلَّح الجهاز بشرط أن يكون الضمان ما زال سارياً.',
      answer: 'sofern',
      distractors: ['obwohl', 'es sei denn'],
      topic: 'sofern',
      explanation: 'شرط ضروري، والفعل [[besteht]] في الآخر: [[sofern]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة رسمية تعبّر عن شرط؟',
      answer: 'Sofern Sie zustimmen, beginnen wir.',
      distractors: [
        'Obwohl Sie zustimmen, beginnen wir.',
        'Während Sie zustimmen, beginnen wir.',
      ],
      optionsAreGerman: true,
      topic: 'sofern',
      explanation: '[[sofern]] = بشرط أن، وهي من اللغة الرسمية.',
    ),
    WordOrderExercise(
      sentence: 'Sofern das Wetter gut ist, grillen wir.',
      translation: 'إذا كان الطقس جيداً نشوي.',
      topic: 'sofern',
      explanation: 'الفعل [[ist]] في الآخر، ثم [[grillen]] مباشرة.',
    ),
    FillBlankExercise(
      sentence: 'Wir gehen spazieren, es sei ___, es regnet.',
      translation: 'نذهب للتنزّه، إلّا إذا نزل المطر.',
      answer: 'denn',
      distractors: ['wenn', 'dass'],
      topic: 'denn',
      explanation:
          '[[es sei denn]] تعني «إلّا إذا»، وتذكر الاستثناء الوحيد. وبعد '
          'الفاصلة جملة عادية والفعل في المكان الثاني: [[…, es regnet]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Ich komme, es sei denn, ich bin krank.',
      answer: 'Ich komme nur dann nicht, wenn ich krank bin.',
      distractors: [
        'Ich komme nur dann, wenn ich krank bin.',
        'Ich komme, weil ich krank bin.',
      ],
      optionsAreGerman: true,
      topic: 'denn',
      explanation: '[[es sei denn]] يذكر الاستثناء الوحيد: المرض.',
    ),
    WordOrderExercise(
      sentence: 'Er hilft dir, es sei denn, er schläft.',
      translation: 'يساعدك، إلّا إذا كان نائماً.',
      topic: 'denn',
      explanation: 'بعد [[es sei denn]] جملة رئيسية عادية: [[er schläft]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة: [[Das Büro ist offen, es ___ denn, es ist '
          'Feiertag.]]',
      answer: 'sei',
      topic: 'denn',
      explanation:
          '[[sei]] هنا Konjunktiv I من [[sein]] مع [[es]]، والمعنى «إلّا إذا '
          'كان»: [[es sei denn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي الفعل بعد [[es sei denn,]]؟',
      answer: 'an Position 2',
      distractors: ['am Ende', 'direkt nach dem Komma'],
      optionsAreGerman: true,
      topic: 'denn',
      explanation: 'بعد الفاصلة جملة رئيسية: الفاعل ثم الفعل.',
    ),
    FillBlankExercise(
      sentence: 'Du darfst mitkommen, ___, dass du leise bist.',
      translation: 'يجوز لك أن تأتي معنا بشرط أن تكون هادئاً.',
      answer: 'vorausgesetzt',
      distractors: ['obwohl', 'sofern'],
      topic: 'vorausgesetzt',
      explanation:
          'قبل [[dass]] تأتي [[vorausgesetzt]]. أمّا [[sofern]] فبلا '
          '[[dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wir fahren, vorausgesetzt, das Auto ist fertig.',
      distractors: [
        'Wir fahren, vorausgesetzt, das Auto fertig ist.',
        'Wir fahren, vorausgesetzt, dass das Auto ist fertig.',
      ],
      optionsAreGerman: true,
      topic: 'vorausgesetzt',
      explanation:
          'بلا [[dass]] تأتي جملة رئيسية، ومع [[dass]] يأتي الفعل في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Er kauft es, vorausgesetzt, dass es billig ist.',
      translation: 'يشتريه بشرط أن يكون رخيصاً.',
      topic: 'vorausgesetzt',
      explanation: 'مع [[dass]] يأتي الفعل [[ist]] في الآخر.',
    ),
  ],
  words: b2ConditionalClausesWords,
);
