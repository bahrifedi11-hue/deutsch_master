import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_reported_speech_mixed.dart';

const c1ReportedSpeechMixed = Lesson(
  id: 'c1-08-reported-speech-mixed',
  levelCode: 'C1',
  title: 'نقل الكلام في النصّ: اقتباس وتلخيص',
  titleGerman: 'Redewiedergabe im Text',
  sections: [
    ExplanationSection(
      title: 'أربع طرق في نصّ واحد',
      body:
          'اقتباس مباشر، و Konjunktiv I، و[[laut]] + Dativ، وفعل نقل '
          'مناسب. ننوّع بينها:',
      phrases: [
        Phrase(
          'Laut dem Sprecher ist die Lage ruhig.',
          'حسب المتحدّث الوضع هادئ.',
        ),
        Phrase(
          'Die Lage sei ruhig, sagte der Sprecher.',
          'قال المتحدّث إنّ الوضع هادئ.',
        ),
        Phrase(
          'Der Sprecher bezeichnete die Lage als „ruhig“.',
          'وصف المتحدّث الوضع بأنّه «هادئ».',
        ),
      ],
    ),
    ExplanationSection(
      title: 'لا نكرّر النقل مرّتين',
      body:
          'بعد [[laut]] أو [[nach Angaben]] يأتي Indikativ، لأنّ المصدر '
          'مذكور:',
      phrases: [
        Phrase(
          'Laut der Polizei gab es keine Verletzten.',
          'حسب الشرطة لم يكن هناك جرحى.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'فعل النقل يحمل موقفاً',
      body:
          '[[betonen]] يشدّد · [[einräumen]] يعترف على مضض · '
          '[[bestreiten]] ينفي · [[beteuern]] يؤكّد بإلحاح · [[andeuten]] '
          'يلمّح:',
      phrases: [
        Phrase('Der Minister räumte Fehler ein.', 'أقرّ الوزير بوجود أخطاء.'),
        Phrase(
          'Sie bestreitet, das Geld genommen zu haben.',
          'تنفي أنّها أخذت المال.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'رأي الكاتب ورأي غيره',
      body:
          'إذا كتبنا [[Der Plan ist gut]] فهذا رأينا نحن. لنقل رأي غيرنا '
          'نذكر المصدر أو نستعمل Konjunktiv I:',
      phrases: [
        Phrase(
          'Der Plan sei gut, meint die Autorin.',
          'ترى الكاتبة أنّ الخطّة جيّدة.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Firma dementierte den Bericht noch am selben Tag.',
      'نفت الشركة التقرير في اليوم نفسه.',
    ),
    Phrase(
      'Er beteuerte, von nichts gewusst zu haben.',
      'أكّد بإلحاح أنّه لم يكن يعلم بشيء.',
    ),
    Phrase(
      'Nach Angaben der Bahn dauert die Störung bis Mittag.',
      'حسب السكك الحديدية يستمرّ العطل حتى الظهر.',
    ),
    Phrase(
      'Die Zeugin deutete an, dass sie mehr wisse.',
      'لمّحت الشاهدة إلى أنّها تعرف أكثر.',
    ),
    Phrase(
      '„Wir haben zu spät reagiert“, räumte die Direktorin ein.',
      'أقرّت المديرة: «تأخّرنا في الردّ».',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Politiker ___ ein, dass er sich geirrt hatte.',
      translation: 'أقرّ السياسي بأنّه أخطأ.',
      answer: 'räumte',
      distractors: ['bestritt', 'betonte'],
      explanation: 'الجزء [[ein]] يدلّ على [[einräumen]]: يعترف بالخطأ.',
    ),
    FillBlankExercise(
      sentence: 'Laut dem Bericht ___ die Zahl der Unfälle gestiegen.',
      translation: 'حسب التقرير ارتفع عدد الحوادث.',
      answer: 'ist',
      distractors: ['sei gewesen', 'seien'],
      explanation: 'بعد [[laut]] يكفي Indikativ: المصدر مذكور.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يناسب شخصاً ينفي التهمة؟',
      answer: 'bestreiten',
      distractors: ['einräumen', 'bekräftigen'],
      optionsAreGerman: true,
      explanation: '[[bestreiten]] = يقول إنّ الأمر غير صحيح.',
    ),
    WordOrderExercise(
      sentence: 'Sie bestreitet, den Mann zu kennen.',
      translation: 'تنفي أنّها تعرف الرجل.',
      explanation: '[[bestreiten]] + جملة مصدر مع [[zu]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل [[sein]] في Konjunktiv I: [[Die Lage ___ ernst, '
          'betonte der Arzt.]]',
      answer: 'sei',
      explanation: 'نقل غير مباشر: [[sei]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          'Der Zeuge ___, die Wahrheit zu sagen. „Ich schwöre es!“, rief '
          'er.',
      translation:
          'أكّد الشاهد بإلحاح أنّه يقول الحقيقة. وصاح: «أقسم على ذلك!»',
      answer: 'beteuerte',
      distractors: ['bestritt', 'dementierte'],
      topic: 'verbs',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة بعد [[laut]]؟',
      answer: 'Laut dem Wetterdienst wird es kalt.',
      distractors: [
        'Laut dem Wetterdienst es wird kalt.',
        'Laut der Wetterdienst wird es kalt.',
      ],
      optionsAreGerman: true,
      topic: 'laut',
    ),
    MultipleChoiceExercise(
      prompt: 'في أيّ جملة ينقل الكاتب رأي غيره؟',
      answer: 'Das Gesetz sei unnötig, so die Kritiker.',
      distractors: ['Das Gesetz ist unnötig.', 'Das Gesetz war immer unnötig.'],
      optionsAreGerman: true,
      topic: 'voice',
    ),
    FillBlankExercise(
      sentence: 'Er räumte ___, zu spät gekommen zu sein.',
      translation: 'أقرّ بأنّه جاء متأخّراً.',
      answer: 'ein',
      distractors: ['an', 'auf'],
      topic: 'verbs',
    ),
    WordOrderExercise(
      sentence: 'Laut der Studie schlafen viele schlecht.',
      translation: 'حسب الدراسة ينام كثيرون نوماً سيّئاً.',
      topic: 'laut',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Firma ___ den Bericht: „Das ist nicht wahr.“',
      translation: 'نفت الشركة التقرير: «هذا غير صحيح».',
      answer: 'dementierte',
      distractors: ['bekräftigte', 'betonte'],
      topic: 'verbs',
      explanation: 'نفي رسمي: [[dementieren]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني الفعل هنا؟',
      german: 'Er räumte Fehler ein.',
      answer: 'اعترف بأخطاء',
      distractors: ['أخفى أخطاء', 'صحّح أخطاء'],
      topic: 'verbs',
      explanation: '[[einräumen]] = يعترف، وغالباً على مضض.',
    ),
    FillBlankExercise(
      sentence: 'Sie ___ noch einmal: „Ja, wir bleiben bei unserem Plan.“',
      translation: 'أكّدت مرّة أخرى: «نعم، نحن متمسّكون بخطّتنا».',
      answer: 'bekräftigte',
      distractors: ['bestritt', 'dementierte'],
      topic: 'verbs',
      explanation: 'تثبّت ما قيل من قبل: [[bekräftigen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بالجزء المنفصل: [[Der Minister deutete ___, dass er gehen '
          'wolle.]]',
      answer: 'an',
      topic: 'verbs',
      explanation: '[[andeuten]]: يلمّح.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[___ dem Gesetz ist das verboten.]] (حسب)',
      answer: 'Laut',
      topic: 'laut',
      explanation: '[[laut]] + Dativ لذكر المصدر.',
    ),
    FillBlankExercise(
      sentence: 'Nach ___ der Ärzte geht es ihm besser.',
      translation: 'حسب ما يقول الأطبّاء حاله أفضل.',
      answer: 'Angaben',
      distractors: ['Angabe von', 'sagen'],
      topic: 'laut',
      explanation: 'التعبير: [[nach Angaben]] + Genitiv.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Laut der Lehrerin lernt er viel.',
      distractors: [
        'Laut der Lehrerin er lernt viel.',
        'Laut die Lehrerin lernt er viel.',
      ],
      optionsAreGerman: true,
      topic: 'laut',
      explanation: '[[laut]] + Dativ في المكان الأول، ثم الفعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تذكر المصدر مرّة واحدة فقط؟',
      answer: 'Laut der Zeitung ist er krank.',
      distractors: [
        'Laut der Zeitung sagt sie, er sei krank, heißt es.',
        'Laut der Zeitung habe man gesagt, er sei krank.',
      ],
      optionsAreGerman: true,
      topic: 'laut',
      explanation: 'المصدر مع [[laut]] يكفي، والفعل في Indikativ.',
    ),
    WordOrderExercise(
      sentence: 'Laut dem Vertrag endet die Miete im Mai.',
      translation: 'حسب العقد ينتهي الإيجار في مايو.',
      topic: 'laut',
      explanation: '[[laut dem Vertrag]] أولاً، ثم الفعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'من صاحب الرأي في هذه الجملة؟',
      german: 'Der Film sei langweilig, schreibt der Kritiker.',
      answer: 'الناقد',
      distractors: ['كاتب النصّ', 'القارئ'],
      topic: 'voice',
      explanation:
          'Konjunktiv I و[[schreibt der Kritiker]] ينسبان الرأي إلى الناقد.',
    ),
    MultipleChoiceExercise(
      prompt: 'من صاحب الرأي في هذه الجملة؟',
      german: 'Der Film ist langweilig.',
      answer: 'كاتب النصّ',
      distractors: ['الناقد', 'لا أحد'],
      topic: 'voice',
      explanation: 'Indikativ بلا مصدر: الكاتب نفسه يتبنّى الرأي.',
    ),
    FillBlankExercise(
      sentence: 'Die Reform ___ gescheitert, meint die Opposition.',
      translation: 'ترى المعارضة أنّ الإصلاح فشل.',
      answer: 'sei',
      distractors: ['ist gewesen', 'seien'],
      topic: 'voice',
      explanation: 'ننقل رأي المعارضة: [[sei]].',
    ),
    WordOrderExercise(
      sentence: 'Der Plan sei zu teuer, sagen Kritiker.',
      translation: 'يقول منتقدون إنّ الخطّة مكلفة جدّاً.',
      topic: 'voice',
      explanation: 'الرأي أولاً مع [[sei]]، ثم المصدر.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نضع كلمة بين علامتي اقتباس؟',
      german: 'Er nannte das Ergebnis „traurig“.',
      answer: 'هي كلمة قالها غيرنا حرفياً',
      distractors: ['هي كلمة أجنبية', 'هي أهمّ كلمة'],
      topic: 'voice',
      explanation: 'علامتا الاقتباس تفصلان كلام غيرنا عن كلامنا.',
    ),
    FillBlankExercise(
      sentence:
          'Der Anwalt ___, dass sein Mandant schuldig sei. „Er ist '
          'unschuldig“, sagte er.',
      translation: 'أنكر المحامي أن يكون موكّله مذنباً. وقال: «إنّه بريء».',
      answer: 'bestritt',
      distractors: ['räumte ein', 'bekräftigte'],
      topic: 'verbs',
      explanation: 'الجملة الثانية تنفي الذنب: [[bestreiten]].',
    ),
  ],
  words: c1ReportedSpeechMixedWords,
);
