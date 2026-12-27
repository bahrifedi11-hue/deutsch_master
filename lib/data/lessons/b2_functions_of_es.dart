import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_functions_of_es.dart';

const b2FunctionsOfEs = Lesson(
  id: 'b2-36-functions-of-es',
  levelCode: 'B2',
  title: 'كلمة es: متى تبقى ومتى تُحذف؟',
  titleGerman: 'Das Wort „es“',
  sections: [
    ExplanationSection(
      title: 'es ضمير',
      body: 'تحلّ محلّ اسم محايد أو جملة كاملة:',
      phrases: [
        Phrase(
          'Wo ist das Buch? – Es liegt auf dem Tisch.',
          'أين الكتاب؟ – هو على الطاولة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'es فاعل شكلي: لا تُحذف',
      body:
          'مع الطقس والوقت وبعض التعابير الثابتة. تبقى [[es]] حتى إذا بدأت '
          'الجملة بكلمة أخرى:',
      phrases: [
        Phrase(
          'Es regnet. → Heute regnet es.',
          'ينزل المطر. ← ينزل المطر اليوم.',
        ),
        Phrase(
          'Es geht um die Umwelt. → Hier geht es um die Umwelt.',
          'الموضوع هو البيئة. ← الموضوع هنا هو البيئة.',
        ),
        Phrase(
          'Es gibt ein Problem. → Leider gibt es ein Problem.',
          'توجد مشكلة. ← توجد مشكلة للأسف.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'es تمهيد لجملة',
      body:
          '[[es]] تشير إلى جملة تأتي بعدها. إذا بدأنا بهذه الجملة تُحذف '
          '[[es]]:',
      phrases: [
        Phrase('Es freut mich, dass du kommst.', 'يسعدني أنّك ستأتي.'),
        Phrase('Dass du kommst, freut mich.', 'أنّك ستأتي يسعدني.'),
      ],
    ),
    ExplanationSection(
      title: 'es تملأ المكان الأول',
      body:
          'لا معنى لها هنا، والفعل يتبع الفاعل الحقيقي. إذا جاءت كلمة أخرى '
          'أولاً تُحذف [[es]]:',
      phrases: [
        Phrase(
          'Es kamen viele Gäste. → Viele Gäste kamen.',
          'جاء ضيوف كثيرون.',
        ),
        Phrase(
          'Es wurde viel getanzt. → Gestern wurde viel getanzt.',
          'رُقص كثيراً. ← رُقص كثيراً أمس.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Bei uns hagelt es selten.', 'نادراً ما ينزل البَرَد عندنا.'),
    Phrase(
      'Es ist schade, dass der Ausflug ausfällt.',
      'من المؤسف أنّ الرحلة أُلغيت.',
    ),
    Phrase('Es dämmert schon.', 'بدأ الظلام يحلّ.'),
    Phrase('In dem Film geht es um einen Vulkan.', 'موضوع الفيلم بركان.'),
    Phrase('Es meldeten sich viele Helfer.', 'تقدّم مساعدون كثيرون.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Im Winter schneit ___ hier viel.',
      translation: 'ينزل الثلج هنا كثيراً في الشتاء.',
      answer: 'es',
      distractors: ['er', 'das'],
      explanation: 'مع أفعال الطقس تبقى [[es]] دائماً.',
    ),
    MultipleChoiceExercise(
      prompt: 'ابدأ بـ[[gestern]]:',
      german: 'Es wurde viel gelacht.',
      answer: 'Gestern wurde viel gelacht.',
      distractors: [
        'Gestern wurde es viel gelacht.',
        'Gestern es wurde viel gelacht.',
      ],
      optionsAreGerman: true,
      explanation: '[[es]] هنا تملأ المكان الأول فقط، فتُحذف.',
    ),
    FillBlankExercise(
      sentence: 'In diesem Text geht ___ um das Wetter.',
      translation: 'موضوع هذا النص الطقس.',
      answer: 'es',
      distractors: ['er', 'sich'],
      explanation:
          '[[es geht um]] + Akkusativ تعني «الموضوع هو». [[es]] هي الفاعل '
          'الشكلي، ولا يوجد فاعل آخر، فلا تُحذف.',
    ),
    WordOrderExercise(
      sentence: 'Es kamen viele Leute zum Konzert.',
      translation: 'جاء ناس كثيرون إلى الحفلة الموسيقية.',
      explanation:
          '[[es]] في المكان الأول، والفعل [[kamen]] يتبع [[viele Leute]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Morgen gibt ___ ein Gewitter.]]',
      answer: 'es',
      explanation:
          'في [[es gibt]] الفاعل هو [[es]]، والشيء الموجود مفعول به. لذلك '
          'تبقى [[es]] حتى إذا بدأت الجملة بكلمة أخرى.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Hoffentlich regnet ___ morgen nicht.',
      translation: 'نأمل ألّا ينزل المطر غداً.',
      answer: 'es',
      distractors: ['er', 'sie'],
      topic: 'formal',
    ),
    MultipleChoiceExercise(
      prompt: 'ابدأ بالجملة الفرعية:',
      german: 'Es ist gut, dass du hier bist.',
      answer: 'Dass du hier bist, ist gut.',
      distractors: [
        'Dass du hier bist, ist es gut.',
        'Dass du hier bist, es ist gut.',
      ],
      optionsAreGerman: true,
      topic: 'intro',
    ),
    FillBlankExercise(
      sentence: 'Es ___ drei Fenster offen.',
      translation: 'كانت ثلاث نوافذ مفتوحة.',
      answer: 'standen',
      distractors: ['stand', 'stehend'],
      topic: 'place',
    ),
    MultipleChoiceExercise(
      prompt: 'ابدأ بـ[[viele Kinder]]:',
      german: 'Es spielten viele Kinder im Park.',
      answer: 'Viele Kinder spielten im Park.',
      distractors: [
        'Viele Kinder spielten es im Park.',
        'Viele Kinder es spielten im Park.',
      ],
      optionsAreGerman: true,
      topic: 'place',
    ),
    WordOrderExercise(
      sentence: 'Leider gibt es heute kein Brot.',
      translation: 'لا يوجد خبز اليوم للأسف.',
      topic: 'formal',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Um acht Uhr klingelte ___ an der Tür.',
      translation: 'في الثامنة رنّ الجرس.',
      answer: 'es',
      distractors: ['sie', 'ihn'],
      topic: 'formal',
      explanation:
          'لا نعرف من يدقّ الجرس، والجملة تحتاج إلى فاعل: [[es]]. وتبقى بعد '
          'الفعل أيضاً: [[es klingelt]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Mir geht ___ heute besser.]]',
      answer: 'es',
      topic: 'formal',
      explanation: 'التعبير [[es geht mir gut]]: تبقى [[es]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Heute ist es sehr schwül.',
      distractors: ['Heute ist sehr schwül.', 'Heute es ist sehr schwül.'],
      optionsAreGerman: true,
      topic: 'formal',
      explanation: 'الطقس يحتاج إلى فاعل شكلي [[es]].',
    ),
    WordOrderExercise(
      sentence: 'Heute Nacht hat es stark gedonnert.',
      translation: 'رعدت بشدّة الليلة الماضية.',
      topic: 'formal',
      explanation: 'بعد [[hat]] تأتي [[es]] لأنّها فاعل شكلي.',
    ),
    MultipleChoiceExercise(
      prompt: 'ابدأ بالجملة الفرعية:',
      german: 'Es ist klar, dass er recht hat.',
      answer: 'Dass er recht hat, ist klar.',
      distractors: [
        'Dass er recht hat, ist es klar.',
        'Dass er hat recht, ist klar.',
      ],
      optionsAreGerman: true,
      topic: 'intro',
      explanation: 'إذا جاءت جملة [[dass]] أولاً تُحذف [[es]].',
    ),
    FillBlankExercise(
      sentence: '___ freut uns, dass alles geklappt hat.',
      translation: 'يسعدنا أنّ كل شيء نجح.',
      answer: 'Es',
      distractors: ['Er', 'Uns'],
      topic: 'intro',
      explanation: '[[es]] تمهّد لجملة [[dass]].',
    ),
    FillBlankExercise(
      sentence: 'Dass sie krank ist, ___ mir leid.',
      translation: 'يؤسفني أنّها مريضة.',
      answer: 'tut',
      distractors: ['tut es', 'es tut'],
      topic: 'intro',
      explanation: 'الجملة الفرعية هي الفاعل، فلا نحتاج إلى [[es]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[___ ist wichtig, dass du kommst.]]',
      answer: 'Es',
      topic: 'intro',
      explanation: '[[es]] في المكان الأول تمهّد لجملة [[dass]].',
    ),
    FillBlankExercise(
      sentence: 'Es ___ gestern zwei Unfälle passiert.',
      translation: 'وقع حادثان أمس.',
      answer: 'sind',
      distractors: ['ist', 'hat'],
      topic: 'place',
      explanation: 'الفعل يتبع الفاعل الحقيقي [[zwei Unfälle]]: جمع.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفاعل الحقيقي في هذه الجملة؟',
      german: 'Es kommen heute viele Gäste.',
      answer: 'viele Gäste',
      distractors: ['es', 'heute'],
      optionsAreGerman: true,
      topic: 'place',
      explanation:
          '[[es]] تملأ المكان الأول فقط، والفعل جمع مع [[viele Gäste]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ابدأ بـ[[niemand]]:',
      german: 'Es war niemand da.',
      answer: 'Niemand war da.',
      distractors: ['Niemand war es da.', 'Niemand es war da.'],
      optionsAreGerman: true,
      topic: 'place',
      explanation: 'كلمة أخرى في المكان الأول، فتُحذف [[es]].',
    ),
    WordOrderExercise(
      sentence: 'Es fehlen noch zwei Stühle.',
      translation: 'ما زال كرسيّان ناقصين.',
      topic: 'place',
      explanation: '[[es]] أولاً، والفعل [[fehlen]] جمع مع [[zwei Stühle]].',
    ),
    FillBlankExercise(
      sentence: 'Wo ist mein Handy? – ___ liegt im Auto.',
      translation: 'أين هاتفي؟ – هو في السيارة.',
      answer: 'Es',
      distractors: ['Er', 'Das Handy es'],
      topic: 'formal',
      explanation: '[[das Handy]] محايد، والضمير [[es]].',
    ),
    MultipleChoiceExercise(
      prompt: 'في أي جملة لا يمكن حذف [[es]]؟',
      answer: 'Heute schneit es.',
      distractors: ['Es kamen drei Männer.', 'Es ist schön, dass du da bist.'],
      optionsAreGerman: true,
      topic: 'formal',
      explanation: 'مع الطقس تبقى [[es]] دائماً.',
    ),
    MultipleChoiceExercise(
      prompt: 'في أي جملة [[es]] تملأ المكان الأول فقط؟',
      answer: 'Es wartet jemand auf dich.',
      distractors: ['Es regnet seit Stunden.', 'Es geht um viel Geld.'],
      optionsAreGerman: true,
      topic: 'place',
      explanation: '[[Jemand wartet auf dich.]] صحيحة بلا [[es]].',
    ),
  ],
  words: b2FunctionsOfEsWords,
);
