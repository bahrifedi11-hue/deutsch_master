import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_politeness_conflict.dart';

const c1PolitenessConflict = Lesson(
  id: 'c1-35-politeness-conflict',
  levelCode: 'C1',
  title: 'النقد بلباقة وإدارة الخلاف',
  titleGerman: 'Kritik und Konfliktgespräch',
  sections: [
    ExplanationSection(
      title: 'رسائل «أنا»',
      body:
          'نتكلّم عن شعورنا وملاحظتنا، لا عن عيوب الآخر. نتجنّب [[immer]] '
          'و[[nie]]:',
      phrases: [
        Phrase(
          'Ich habe den Eindruck, dass wir aneinander vorbeireden.',
          'عندي انطباع بأنّنا لا نفهم بعضنا بعضاً.',
        ),
        Phrase(
          'Mir ist aufgefallen, dass der Bericht noch fehlt.',
          'لاحظت أنّ التقرير ما زال ناقصاً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ثلاث خطوات',
      body: 'الملاحظة ← الأثر ← الاقتراح:',
      phrases: [
        Phrase(
          'Der Bericht kam zu spät. Dadurch mussten alle warten. Könnten '
              'wir künftig einen festen Tag ausmachen?',
          'جاء التقرير متأخّراً، فاضطرّ الجميع إلى الانتظار. هل يمكن أن '
              'نتّفق مستقبلاً على يوم ثابت؟',
        ),
      ],
    ),
    ExplanationSection(
      title: 'قبول النقد',
      body: 'لا ندافع عن أنفسنا فوراً:',
      phrases: [
        Phrase('Da ist etwas dran.', 'في هذا شيء من الصحّة.'),
        Phrase(
          'Danke für den Hinweis, das nehme ich gern auf.',
          'شكراً على الملاحظة، سآخذ بها بكل سرور.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التراجع وحفظ ماء الوجه',
      body: 'نترك للآخر وللنفس مخرجاً:',
      phrases: [
        Phrase(
          'Da habe ich mich missverständlich ausgedrückt.',
          'لم أعبّر عن نفسي بوضوح.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Ich würde mir wünschen, dass wir offener reden.',
      'أتمنّى أن نتكلّم بصراحة أكبر.',
    ),
    Phrase(
      'Das ist gut gelungen, nur die Einleitung ist noch etwas lang.',
      'هذا ناجح، غير أنّ المقدّمة ما زالت طويلة قليلاً.',
    ),
    Phrase('Ich verstehe Ihren Ärger.', 'أفهم انزعاجكم.'),
    Phrase(
      'Vielleicht finden wir einen Weg, mit dem alle leben können.',
      'ربّما نجد حلّاً يرضى به الجميع.',
    ),
    Phrase(
      'So habe ich das noch nicht gesehen.',
      'لم أنظر إلى الأمر هكذا من قبل.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة رسالة «أنا»؟',
      answer: 'Ich fühle mich übergangen.',
      distractors: ['Sie übergehen mich immer!', 'Man wird hier nie gefragt!'],
      optionsAreGerman: true,
      explanation: 'نتكلّم عن شعورنا، بلا اتّهام وبلا [[immer]].',
    ),
    FillBlankExercise(
      sentence: 'Ich habe den ___, dass etwas nicht stimmt.',
      translation: 'عندي انطباع بأنّ شيئاً ليس على ما يرام.',
      answer: 'Eindruck',
      distractors: ['Ausdruck', 'Abdruck'],
      explanation: '[[den Eindruck haben, dass]] = عندي انطباع.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الخطوة التي تنقص؟',
      german: 'Sie waren dreimal zu spät. Das Team musste warten. …',
      answer: 'اقتراح للمستقبل',
      distractors: ['اتّهام جديد', 'عقاب'],
      explanation: 'ملاحظة ثم أثر، ويبقى الاقتراح.',
    ),
    WordOrderExercise(
      sentence: 'Mir ist aufgefallen, dass Daten fehlen.',
      translation: 'لاحظت أنّ بيانات ناقصة.',
      explanation: '[[mir ist aufgefallen, dass]] = لاحظت أنّ.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Da ist etwas ___.]] (في هذا شيء من الصحّة)',
      answer: 'dran',
      explanation:
          '[[dran]] هي [[daran]] في الكلام اليومي، والمعنى «في هذا شيء صحيح». '
          'نقبل بها النقد: [[da ist etwas dran]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة أفضل مع زميل يتأخّر؟',
      answer: 'Mir ist aufgefallen, dass du oft später kommst.',
      distractors: ['Du kommst immer zu spät!', 'Du bist unzuverlässig!'],
      optionsAreGerman: true,
      topic: 'imessage',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تصف الأثر؟',
      answer: 'Dadurch mussten die Kunden warten.',
      distractors: ['Der Brief kam am Freitag.', 'Könnten wir das ändern?'],
      optionsAreGerman: true,
      topic: 'steps',
    ),
    FillBlankExercise(
      sentence: 'Danke für den ___, das nehme ich gern auf.',
      translation: 'شكراً على الملاحظة، سآخذ بها.',
      answer: 'Hinweis',
      distractors: ['Beweis', 'Ausweis'],
      topic: 'accept',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تحفظ ماء الوجه للجميع؟',
      answer: 'Da haben wir uns wohl missverstanden.',
      distractors: [
        'Sie haben wieder nichts verstanden.',
        'Ich habe immer recht.',
      ],
      optionsAreGerman: true,
      topic: 'face',
    ),
    WordOrderExercise(
      sentence: 'Ich würde mir mehr Zeit wünschen.',
      translation: 'أتمنّى وقتاً أكثر.',
      topic: 'imessage',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'كيف نحسّن هذه الجملة؟',
      german: 'Sie hören mir nie zu!',
      answer: 'Ich habe das Gefühl, dass ich nicht gehört werde.',
      distractors: ['Sie sollten endlich zuhören!', 'Niemand hört hier zu!'],
      optionsAreGerman: true,
      topic: 'imessage',
      explanation: 'شعوري بدل اتّهام الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ mir wünschen, dass wir mehr miteinander reden.',
      translation: 'أتمنّى أن نتكلّم معاً أكثر.',
      answer: 'würde',
      distractors: ['werde', 'wurde'],
      topic: 'imessage',
      explanation: 'رغبة بلطف: [[ich würde mir wünschen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة نتجنّبها في النقد؟',
      answer: 'immer',
      distractors: ['vielleicht', 'manchmal'],
      optionsAreGerman: true,
      topic: 'imessage',
      explanation: 'المبالغة تجعل الآخر يدافع عن نفسه.',
    ),
    MultipleChoiceExercise(
      prompt: 'رتّب الخطوات:',
      answer: 'الملاحظة، الأثر، الاقتراح',
      distractors: ['الاقتراح، الاتّهام، الأثر', 'الأثر، العقاب، الملاحظة'],
      topic: 'steps',
      explanation: 'نبدأ بما حدث وننتهي بحلّ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة ملاحظة موضوعية؟',
      answer: 'Im Bericht fehlen zwei Tabellen.',
      distractors: [
        'Der Bericht ist eine Katastrophe.',
        'Sie können keine Berichte schreiben.',
      ],
      optionsAreGerman: true,
      topic: 'steps',
      explanation: 'الملاحظة وقائع بلا حكم.',
    ),
    FillBlankExercise(
      sentence: '___ wir künftig einen festen Termin ausmachen?',
      translation: 'هل يمكن أن نتّفق مستقبلاً على موعد ثابت؟',
      answer: 'Könnten',
      distractors: ['Müssten nicht', 'Sind'],
      topic: 'steps',
      explanation: 'اقتراح في صيغة سؤال لطيف.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ ردّ يقبل النقد؟',
      answer: 'So habe ich das noch nicht gesehen.',
      distractors: [
        'Das ist nicht meine Schuld!',
        'Und Sie machen keine Fehler?',
      ],
      optionsAreGerman: true,
      topic: 'accept',
      explanation: 'نفتح الباب لفكرة الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Da haben Sie einen Punkt. Das nehme ich '
          'gern ___.]]',
      answer: 'auf',
      topic: 'accept',
      explanation: '[[aufnehmen]] هنا = يأخذ بالملاحظة.',
    ),
    FillBlankExercise(
      sentence: 'Sie haben recht, da ist etwas ___.',
      translation: 'معكم حق، في هذا شيء من الصحّة.',
      answer: 'dran',
      distractors: ['drauf', 'drin'],
      topic: 'accept',
      explanation:
          '[[dran]] هي [[daran]] في الكلام اليومي، والمعنى «في هذا شيء صحيح». '
          'نقبل بها النقد: [[da ist etwas dran]].',
    ),
    WordOrderExercise(
      sentence: 'Danke, dass Sie das offen ansprechen.',
      translation: 'شكراً على أنّكم تطرحون هذا بصراحة.',
      topic: 'accept',
      explanation: 'نشكر على الصراحة قبل الردّ.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نتراجع بلا خسارة؟',
      answer: 'Da habe ich mich unklar ausgedrückt.',
      distractors: ['Ich sage gar nichts mehr.', 'Das habe ich nie gesagt!'],
      optionsAreGerman: true,
      topic: 'face',
      explanation: 'نعترف بخطأ صغير في التعبير.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نترك للآخر مخرجاً؟',
      answer: 'ليستمرّ التعاون بعد الخلاف',
      distractors: ['لننتصر بسرعة', 'لننهي الحديث'],
      topic: 'face',
      explanation: 'الهدف حلّ لا انتصار.',
    ),
    FillBlankExercise(
      sentence: 'Lassen Sie uns eine Lösung finden, mit der alle ___ können.',
      translation: 'لنبحث عن حلّ يرضى به الجميع.',
      answer: 'leben',
      distractors: ['sterben', 'stehen'],
      topic: 'face',
      explanation: '[[mit etwas leben können]] = يرضى به.',
    ),
    WordOrderExercise(
      sentence: 'Vielleicht haben wir uns einfach missverstanden.',
      translation: 'ربّما أسأنا فهم بعضنا بعضاً ببساطة.',
      topic: 'face',
      explanation: '[[wir]] توزّع المسؤولية على الطرفين.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ بداية أفضل لحديث صعب؟',
      answer: 'Haben Sie kurz Zeit? Ich möchte etwas ansprechen.',
      distractors: [
        'Wir müssen reden, und zwar sofort!',
        'Sie wissen genau, was Sie getan haben!',
      ],
      optionsAreGerman: true,
      topic: 'face',
      explanation: 'بداية هادئة تحترم الآخر.',
    ),
  ],
  words: c1PolitenessConflictWords,
);
