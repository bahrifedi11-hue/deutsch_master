import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_register_youth_slang.dart';

const c1RegisterYouthSlang = Lesson(
  id: 'c1-33-register-youth-slang',
  levelCode: 'C1',
  title: 'لغة الشباب ولغة المهن',
  titleGerman: 'Jugendsprache und Fachsprache',
  sections: [
    ExplanationSection(
      title: 'لغة الشباب',
      body: 'تتغيّر كل بضع سنوات. نفهمها، ولا نستعملها في رسالة رسمية:',
      phrases: [
        Phrase(
          'Das ist voll krass! = Das ist sehr beeindruckend.',
          'هذا مذهل!',
        ),
        Phrase('Chill mal! = Beruhige dich.', 'هدّئ أعصابك!'),
      ],
    ),
    ExplanationSection(
      title: 'لغة المهن',
      body: 'مصطلح واحد لمعنى واحد. وللقارئ العادي نضيف شرحاً:',
      phrases: [
        Phrase(
          'Der Patient hat eine Fraktur, also einen Knochenbruch.',
          'عند المريض «فراكتور»، أي كسر في العظم.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كلمات إنجليزية في الألمانية',
      body:
          'الفعل يتصرّف ألمانياً: [[ich google, du googelst, er hat '
          'gegoogelt, sie hat gedownloadet]]. والاسم يأخذ أداة وجمعاً: '
          '[[das Meeting, die Meetings]]:',
      phrases: [
        Phrase(
          'Ich habe die Datei gestern downgeloadet.',
          'حمّلت الملفّ أمس. (الشكلان [[gedownloadet]] و[[downgeloadet]] '
              'مستعملان)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'من نخاطب؟',
      body: 'نسأل دائماً: هل يفهم القارئ هذه الكلمة؟ وهل تناسب الموقف؟',
      phrases: [
        Phrase(
          'Mit Kollegen: „das Update“, im Brief an Kunden: „die '
              'Aktualisierung“.',
          'مع الزملاء [[Update]]، وفي رسالة إلى الزبائن [[Aktualisierung]].',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Digga, das war echt nice! = Mein Freund, das war wirklich schön.',
      'يا صاحبي، كان هذا جميلاً حقّاً!',
    ),
    Phrase('Hast du das schon gegoogelt?', 'هل بحثت عن هذا في غوغل؟'),
    Phrase(
      '„Fachbegriff“ heißt: ein Wort mit einer festen Bedeutung im '
          'Fach.',
      '«مصطلح» يعني كلمة لها معنى ثابت في التخصّص.',
    ),
    Phrase(
      'Viele Lehnwörter kommen aus dem Lateinischen, zum Beispiel '
          '„Fenster“.',
      'كلمات دخيلة كثيرة من اللاتينية، مثل «Fenster».',
    ),
    Phrase(
      'Der Sprachwandel lässt sich nicht aufhalten.',
      'لا يمكن إيقاف تغيّر اللغة.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما المقابل بالألمانية العادية؟',
      german: 'Der Film war mega!',
      answer: 'Der Film war sehr gut.',
      distractors: ['Der Film war sehr lang.', 'Der Film war schlecht.'],
      optionsAreGerman: true,
      explanation: '[[mega]] في لغة الشباب = رائع جدّاً.',
    ),
    FillBlankExercise(
      sentence: 'Gestern hat sie den Namen ___.',
      translation: 'بحثت أمس عن الاسم في غوغل.',
      answer: 'gegoogelt',
      distractors: ['googeln', 'googelt'],
      explanation: 'Partizip II منتظم: [[ge- … -t]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب رسالة إلى الجامعة؟',
      answer: 'Vielen Dank für Ihre Hilfe.',
      distractors: ['Danke, voll nett von euch!', 'Mega Support, danke!'],
      optionsAreGerman: true,
      explanation: 'الموقف رسمي: لغة محايدة ومؤدّبة.',
    ),
    WordOrderExercise(
      sentence: 'Der Arzt erklärt den Fachbegriff ganz einfach.',
      translation: 'يشرح الطبيب المصطلح ببساطة.',
      explanation: 'لغة المهنة تحتاج إلى شرح للقارئ العادي.',
    ),
    TypingExercise(
      prompt: 'أكمل بأداة: [[___ Meeting beginnt um neun.]]',
      answer: 'Das',
      explanation:
          'كلمات [[-ing]] من الإنجليزية محايدة غالباً: [[das Meeting]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما المقابل بالألمانية العادية؟',
      german: 'Ich hab null Bock.',
      answer: 'Ich habe keine Lust.',
      distractors: ['Ich habe viel Zeit.', 'Ich habe kein Geld.'],
      optionsAreGerman: true,
      topic: 'youth',
    ),
    FillBlankExercise(
      sentence:
          'Der Techniker sagt „Defekt“, für Kunden erklärt er: „Das Gerät '
          'ist ___.“',
      translation: 'يقول الفنّي «Defekt» ويشرح للزبائن: «الجهاز معطّل».',
      answer: 'kaputt',
      distractors: ['neu', 'billig'],
      topic: 'tech',
    ),
    FillBlankExercise(
      sentence: 'Er hat die Datei auf den Server ___.',
      translation: 'رفع الملفّ على الخادم.',
      answer: 'hochgeladen',
      distractors: ['hochladen', 'geladen hoch'],
      topic: 'english',
    ),
    MultipleChoiceExercise(
      prompt: 'أين تناسب هذه الجملة؟',
      german: 'Ey, was geht?',
      answer: 'بين أصدقاء شباب',
      distractors: ['في مقابلة عمل', 'في رسالة إلى المحكمة'],
      topic: 'context',
    ),
    WordOrderExercise(
      sentence: 'Jugendliche erfinden ständig neue Wörter.',
      translation: 'يخترع الشباب كلمات جديدة باستمرار.',
      topic: 'youth',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما المقابل بالألمانية العادية؟',
      german: 'Das ist ja krass!',
      answer: 'Das ist ja unglaublich!',
      distractors: ['Das ist ja langweilig!', 'Das ist ja verboten!'],
      optionsAreGerman: true,
      topic: 'youth',
      explanation: '[[krass]] = لا يُصدَّق، بمعنى إيجابي أو سلبي.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نعرف عن لغة الشباب؟',
      answer: 'تتغيّر بسرعة',
      distractors: ['لا تتغيّر أبداً', 'تُكتب في القوانين'],
      topic: 'youth',
      explanation: 'كلمة اليوم قد تبدو قديمة بعد خمس سنوات.',
    ),
    FillBlankExercise(
      sentence: 'Chill mal! Du musst dich nicht so ___.',
      translation: 'هدّئ أعصابك! لا داعي لأن تنفعل هكذا.',
      answer: 'aufregen',
      distractors: ['ausruhen', 'freuen'],
      topic: 'youth',
      explanation: '[[chill mal]] = اهدأ: عكس [[sich aufregen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما فائدة المصطلح في المهنة؟',
      answer: 'معنى واحد دقيق للجميع',
      distractors: ['يجعل النصّ أطول', 'يخفي الأخطاء'],
      topic: 'tech',
      explanation: 'مصطلح واحد = معنى واحد.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف يشرح الطبيب لمريض؟',
      answer: 'Sie haben zu hohen Blutdruck.',
      distractors: [
        'Es besteht eine arterielle Hypertonie.',
        'Diagnose: Hypertonie Grad 2.',
      ],
      optionsAreGerman: true,
      topic: 'tech',
      explanation: 'للمريض كلمات يفهمها.',
    ),
    FillBlankExercise(
      sentence: 'Ein Fachbegriff braucht für Laien eine ___.',
      translation: 'يحتاج المصطلح إلى شرح لغير المختصّين.',
      answer: 'Erklärung',
      distractors: ['Abkürzung', 'Entschuldigung'],
      topic: 'tech',
      explanation: 'القارئ العادي لا يعرف المصطلح.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie hat mir gestern gemailt.',
      distractors: [
        'Sie hat mir gestern gemailed.',
        'Sie hat mir gestern mailen.',
      ],
      optionsAreGerman: true,
      topic: 'english',
      explanation: 'الفعل يتصرّف ألمانياً: [[gemailt]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالجمع: [[Heute habe ich drei ___.]] (das Meeting)',
      answer: 'Meetings',
      topic: 'english',
      explanation: 'كلمات كثيرة من الإنجليزية جمعها بـ[[-s]].',
    ),
    FillBlankExercise(
      sentence: 'Du ___ alles, statt mich zu fragen.',
      translation: 'تبحث عن كل شيء في غوغل بدل أن تسألني.',
      answer: 'googelst',
      distractors: ['googelt', 'google'],
      topic: 'english',
      explanation: 'مع [[du]]: [[googelst]].',
    ),
    WordOrderExercise(
      sentence: 'Er hat das Programm gestern heruntergeladen.',
      alsoCorrect: ['Er hat gestern das Programm heruntergeladen.'],
      translation: 'حمّل البرنامج أمس.',
      topic: 'english',
      explanation: 'المقابل الألماني لـ[[downloaden]]: [[herunterladen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة أنسب في إعلان موجّه لكبار السنّ؟',
      answer: 'Beratung',
      distractors: ['Coaching', 'Consulting'],
      optionsAreGerman: true,
      topic: 'context',
      explanation: 'كلمة ألمانية مفهومة للجميع.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب مقابلة عمل؟',
      answer: 'Ich arbeite gern im Team.',
      distractors: ['Ich hab voll Bock auf Team.', 'Team ist mega nice.'],
      optionsAreGerman: true,
      topic: 'context',
      explanation: 'الموقف رسمي.',
    ),
    FillBlankExercise(
      sentence:
          'In einem Brief an die Bank schreibt man nicht „Hi Leute“, '
          'sondern „Sehr ___ Damen und Herren“.',
      translation: 'في رسالة إلى المصرف لا نكتب «Hi Leute» بل التحيّة الرسمية.',
      answer: 'geehrte',
      distractors: ['liebe', 'nette'],
      topic: 'context',
      explanation: 'التحيّة الرسمية: [[Sehr geehrte Damen und Herren]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نشرح الاختصار؟',
      answer: 'عندما يظهر أول مرّة في النصّ',
      distractors: ['في آخر النصّ فقط', 'لا نشرحه أبداً'],
      topic: 'context',
      explanation: 'القارئ يحتاج إلى الشرح من البداية.',
    ),
    WordOrderExercise(
      sentence: 'Diese Wörter versteht meine Oma nicht.',
      translation: 'هذه الكلمات لا تفهمها جدّتي.',
      topic: 'context',
      explanation: 'نسأل دائماً: من القارئ؟',
    ),
  ],
  words: c1RegisterYouthSlangWords,
);
