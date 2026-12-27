import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_arguments.dart';

const b1Arguments = Lesson(
  id: 'b1-42-arguments',
  levelCode: 'B1',
  title: 'نقاشات حول المدرسة: الحجّة والرأي',
  titleGerman: 'Argumentieren',
  sections: [
    ExplanationSection(
      title: 'الرأي',
      body:
          'بعد [[meiner Meinung nach]] يأتي الفعل مباشرة، لأنّ التعبير في '
          'المكان الأوّل.',
      phrases: [
        Phrase('Meiner Meinung nach ist das falsch.', 'هذا خطأ في رأيي.'),
        Phrase('Ich bin der Ansicht, dass das falsch ist.', 'أرى أنّ هذا خطأ.'),
        Phrase(
          'Ich finde es richtig, dass wir darüber reden.',
          'أجد أنّ حديثنا عن هذا صواب.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الموازنة',
      body:
          '[[einerseits …, andererseits …]] (من جهة … ومن جهة أخرى). بعد '
          'كلّ منهما يأتي الفعل مباشرة:',
      phrases: [
        Phrase(
          'Einerseits spart man Zeit, andererseits kostet es viel.',
          'من جهة يوفّر المرء الوقت، ومن جهة أخرى يكلّف الأمر كثيراً.',
        ),
        Phrase(
          'Ein Vorteil ist der Preis, ein Nachteil ist die Qualität.',
          'السعر ميزة، والجودة عيب.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الموافقة والاعتراض',
      body: 'نبدأ بردّ قصير، ثمّ نشرح السبب:',
      phrases: [
        Phrase('Da stimme ich dir zu.', 'أوافقك الرأي. (Dativ)'),
        Phrase('Da hast du recht.', 'معك حقّ.'),
        Phrase('Das sehe ich anders, weil …', 'رأيي مختلف، لأنّ …'),
        Phrase(
          'Ich bin dagegen. / Ich bin dafür.',
          'أنا ضدّ ذلك. / أنا مع ذلك.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'بناء الرأي',
      body:
          'رأي، ثمّ سبب، ثمّ مثال: [[Ich bin dafür, weil … . Zum Beispiel '
          '…]]',
    ),
  ],
  examples: [
    Phrase(
      'Meiner Meinung nach haben Kinder zu viele Hausaufgaben.',
      'في رأيي على الأطفال واجبات أكثر من اللازم.',
    ),
    Phrase(
      'Ich bin der Ansicht, dass jeder ein Instrument lernen sollte.',
      'أرى أنّ على كلّ واحد أن يتعلّم آلة موسيقية.',
    ),
    Phrase(
      'Einerseits mag ich die Schule, andererseits bin ich oft müde.',
      'من جهة أحبّ المدرسة، ومن جهة أخرى كثيراً ما أكون متعباً.',
    ),
    Phrase('Da stimme ich Ihnen nicht zu.', 'لا أوافقكم الرأي في هذا.'),
    Phrase(
      'Viele Eltern sind dafür, aber die Lehrer sind dagegen.',
      'كثير من الآباء مع ذلك، لكنّ المعلّمين ضدّه.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ Meinung nach ist das keine gute Idee.',
      translation: 'في رأيي هذه ليست فكرة جيّدة.',
      answer: 'Meiner',
      distractors: ['Meine', 'Meinen'],
      explanation:
          '[[nach]] هنا بعد الاسم وتطلب Dativ. [[die Meinung]] مؤنّث، فتصير '
          '[[meine]] ← [[meiner]]: [[meiner Meinung nach]].',
    ),
    FillBlankExercise(
      sentence: 'Einerseits ist es praktisch, ___ ist es teuer.',
      translation: 'من جهة هو عملي، ومن جهة أخرى هو غالٍ.',
      answer: 'andererseits',
      distractors: ['außerdem', 'deshalb'],
      explanation: 'الجزء الثاني من [[einerseits]] هو [[andererseits]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Meiner Meinung nach ist der Test zu schwer.',
      distractors: [
        'Meiner Meinung nach der Test ist zu schwer.',
        'Meiner Meinung nach der Test zu schwer ist.',
      ],
      optionsAreGerman: true,
      explanation: 'التعبير في المكان الأوّل، فالفعل في المكان الثاني.',
    ),
    WordOrderExercise(
      sentence: 'Ich bin der Ansicht, dass Kinder mehr spielen sollten.',
      translation: 'أرى أنّ على الأطفال أن يلعبوا أكثر.',
      explanation: 'بعد [[dass]] يأتي الفعل المصرَّف [[sollten]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Da stimme ich dir ___.]] (أوافق)',
      answer: 'zu',
      explanation: 'الفعل [[zustimmen]] منفصل، والبادئة في الآخر.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ich bin der ___, dass der Unterricht später beginnen sollte.',
      translation: 'أرى أنّ الدرس ينبغي أن يبدأ متأخّراً أكثر.',
      answer: 'Ansicht',
      distractors: ['Nachteil', 'Beispiel'],
      topic: 'opinion',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Einerseits ist das Zimmer billig, ___.]]',
      answer: 'andererseits ist es sehr klein',
      distractors: [
        'andererseits es ist sehr klein',
        'andererseits sehr klein es ist',
      ],
      optionsAreGerman: true,
      topic: 'balance',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعبّر عن الموافقة؟',
      answer: 'Da hast du recht.',
      distractors: ['Das sehe ich anders.', 'Ich bin dagegen.'],
      optionsAreGerman: true,
      topic: 'agree',
    ),
    FillBlankExercise(
      sentence: 'Ich stimme ___ zu, Frau Maier.',
      translation: 'أوافقكِ الرأي يا سيّدة ماير.',
      answer: 'Ihnen',
      distractors: ['Sie', 'Ihr'],
      topic: 'agree',
    ),
    WordOrderExercise(
      sentence: 'Meiner Meinung nach sollte der Bus kostenlos sein.',
      translation: 'في رأيي ينبغي أن تكون الحافلة مجّانية.',
      topic: 'opinion',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ich finde ___ gut, dass es in der Schule Mittagessen gibt.',
      translation: 'أجد وجود غداء في المدرسة أمراً جيّداً.',
      answer: 'es',
      distractors: ['er', 'sie'],
      topic: 'opinion',
      explanation: '[[ich finde es gut, dass …]]: [[es]] تمهّد لجملة [[dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich bin der Ansicht, dass das stimmt.',
      distractors: [
        'Ich bin die Ansicht, dass das stimmt.',
        'Ich habe der Ansicht, dass das stimmt.',
      ],
      optionsAreGerman: true,
      topic: 'opinion',
      explanation:
          'الرأي هنا بـ[[sein]] + Genitiv: [[die Ansicht → der Ansicht]]. '
          'وبعد [[dass]] يذهب الفعل إلى الآخر: [[Ich bin der Ansicht, dass '
          '…]]',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Meiner Meinung ___ ist das zu teuer.]]',
      answer: 'nach',
      topic: 'opinion',
      explanation:
          '[[nach]] هنا بعد الاسم وتطلب Dativ. [[die Meinung]] مؤنّث، فتصير '
          '[[meine]] ← [[meiner]]: [[meiner Meinung nach]].',
    ),
    WordOrderExercise(
      sentence: 'Ich finde es falsch, dass Kinder Noten bekommen.',
      translation: 'أجد إعطاء الأطفال درجات أمراً خاطئاً.',
      topic: 'opinion',
      explanation: '[[es]] تمهّد، وبعد [[dass]] الفعل في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة هي رأي، لا معلومة؟',
      answer: 'Ich finde die Ferien zu kurz.',
      distractors: [
        'Die Ferien beginnen am 3. Juli.',
        'Die Ferien dauern sechs Wochen.',
      ],
      optionsAreGerman: true,
      topic: 'opinion',
      explanation: '[[ich finde]] تعبّر عن الرأي.',
    ),
    FillBlankExercise(
      sentence: '___ lernt man viel, andererseits hat man wenig Freizeit.',
      translation: 'من جهة يتعلّم المرء الكثير، ومن جهة أخرى وقت فراغه قليل.',
      answer: 'Einerseits',
      distractors: ['Deshalb', 'Trotzdem'],
      topic: 'balance',
      explanation: 'مع [[andererseits]] نبدأ بـ[[einerseits]].',
    ),
    FillBlankExercise(
      sentence:
          'Ein ___ ist, dass man mit dem Rad kein Geld für Benzin braucht.',
      translation: 'الميزة أنّ المرء لا يحتاج مع الدرّاجة إلى مال للبنزين.',
      answer: 'Vorteil',
      distractors: ['Nachteil', 'Einwand'],
      topic: 'balance',
      explanation: 'عدم دفع المال أمر إيجابي: [[der Vorteil]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Einerseits regnet es oft, ___ ist alles grün.]]',
      answer: 'andererseits',
      topic: 'balance',
      explanation:
          '[[einerseits]] للجانب الأول، و[[andererseits]] للجانب المقابل: '
          '[[einerseits … andererseits]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي الفعل بعد [[andererseits]]؟',
      answer: 'direkt danach',
      distractors: ['am Ende', 'vor „andererseits“'],
      optionsAreGerman: true,
      topic: 'balance',
      explanation: '[[andererseits ist es teuer]]: الفعل مباشرة بعده.',
    ),
    WordOrderExercise(
      sentence: 'Einerseits ist sie streng, andererseits hilft sie jedem.',
      translation: 'من جهة هي صارمة، ومن جهة أخرى تساعد الجميع.',
      topic: 'balance',
      explanation: 'الفعل بعد [[einerseits]] وبعد [[andererseits]] مباشرة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعبّر عن الاعتراض؟',
      answer: 'Das sehe ich anders.',
      distractors: ['Das sehe ich auch so.', 'Du hast recht.'],
      optionsAreGerman: true,
      topic: 'agree',
      explanation: '[[anders]] = بشكل مختلف.',
    ),
    FillBlankExercise(
      sentence: 'Du willst die Pause kürzen? Ich bin ___.',
      translation: 'تريد تقصير الاستراحة؟ أنا ضدّ ذلك.',
      answer: 'dagegen',
      distractors: ['dafür', 'damit'],
      topic: 'agree',
      explanation: '[[dagegen]]: ضدّ ذلك.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das ist eine tolle Idee, ich bin ___!]] (مع ذلك)',
      answer: 'dafür',
      topic: 'agree',
      explanation: '[[dafür sein]]: يؤيّد.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جواب مناسب؟',
      german: 'Die Schule beginnt zu früh. – ___',
      answer: 'Da stimme ich dir zu.',
      distractors: ['Da stimme ich dich zu.', 'Da stimme ich zu dir.'],
      optionsAreGerman: true,
      topic: 'agree',
      explanation: '[[zustimmen]] + Dativ: [[dir]].',
    ),
    WordOrderExercise(
      sentence: 'Das sehe ich anders, weil viele Kinder früh wach sind.',
      translation: 'رأيي مختلف، لأنّ أطفالاً كثيرين يستيقظون باكراً.',
      topic: 'agree',
      explanation: 'بعد [[weil]] يأتي الفعل [[sind]] في الآخر.',
    ),
  ],
  words: b1ArgumentsWords,
);
