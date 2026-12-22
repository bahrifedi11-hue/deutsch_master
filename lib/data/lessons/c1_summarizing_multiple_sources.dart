import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_summarizing_multiple_sources.dart';

const c1SummarizingMultipleSources = Lesson(
  id: 'c1-52-summarizing-multiple-sources',
  levelCode: 'C1',
  title: 'تلخيص أكثر من مصدر',
  titleGerman: 'Quellen zusammenführen',
  sections: [
    ExplanationSection(
      title: 'نقارن',
      body:
          '[[während]]، و[[beide Texte stimmen darin überein, dass]]، '
          'و[[anders als]]:',
      phrases: [
        Phrase(
          'Während Text A die Vorteile betont, vertritt Text B die '
              'Auffassung, die Risiken seien größer.',
          'يؤكّد النصّ أ المزايا، في حين يرى النصّ ب أنّ المخاطر أكبر.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ثلاثة أسئلة',
      body: 'فيمَ اتّفقا؟ فيمَ اختلفا؟ ما الذي لا نعرفه بعد؟',
      phrases: [
        Phrase(
          'Beide Autoren stimmen darin überein, dass Bewegung gesund ist.',
          'يتّفق الكاتبان على أنّ الحركة صحّية.',
        ),
        Phrase(
          'Offen bleibt, wie viel Bewegung nötig ist.',
          'ويبقى السؤال مفتوحاً: كم نحتاج من الحركة؟',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نصّ واحد',
      body:
          'نرتّب حسب المواضيع، لا «النصّ أ ثم النصّ ب». أسلوب واحد '
          'وكلماتنا نحن:',
      phrases: [
        Phrase(
          'Zu den Kosten äußert sich nur Text B.',
          'لا يتكلّم عن التكاليف إلا النصّ ب.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'بلا رأي',
      body: 'الملخّص يعرض آراء غيرنا. رأينا يأتي بعده إن طُلب:',
      phrases: [
        Phrase(
          'Der Autor bezweifelt, dass die Zahlen stimmen.',
          'يشكّ الكاتب في صحّة الأرقام.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Anders als Text A nennt Text B keine Zahlen.',
      'خلافاً للنصّ أ لا يذكر النصّ ب أرقاماً.',
    ),
    Phrase(
      'Beide Quellen warnen vor zu wenig Schlaf.',
      'يحذّر المصدران من قلّة النوم.',
    ),
    Phrase(
      'In einem Punkt gehen die Meinungen auseinander.',
      'تختلف الآراء في نقطة واحدة.',
    ),
    Phrase(
      'Die Autorin vertritt die Auffassung, dass Vorsorge billiger sei.',
      'ترى الكاتبة أنّ الوقاية أرخص.',
    ),
    Phrase(
      'Insgesamt ergibt sich ein gemischtes Bild.',
      'تظهر في المجمل صورة مختلطة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ Text A dafür ist, ist Text B dagegen.',
      translation: 'النصّ أ مؤيّد، في حين أنّ النصّ ب معارض.',
      answer: 'Während',
      distractors: ['Weil', 'Damit'],
      explanation: '[[während]] تقابل بين مصدرين.',
    ),
    FillBlankExercise(
      sentence: 'Beide Texte stimmen ___ überein, dass Sport hilft.',
      translation: 'يتّفق النصّان على أنّ الرياضة تفيد.',
      answer: 'darin',
      distractors: ['daran', 'davon'],
      explanation: 'المعنى نفسه: [[übereinstimmen in]]: [[darin …, dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نرتّب الملخّص؟',
      answer: 'حسب المواضيع',
      distractors: ['النصّ أ كاملاً ثم النصّ ب كاملاً', 'حسب طول الجمل'],
      explanation: 'هكذا يصير النصّ واحداً.',
    ),
    WordOrderExercise(
      sentence: 'Offen bleibt, wer die Kosten trägt.',
      translation: 'ويبقى السؤال مفتوحاً: من يتحمّل التكاليف؟',
      explanation: '[[offen bleibt]] لما لا نعرفه بعد.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Anders ___ Text A lobt Text B die Reform.]]',
      answer: 'als',
      explanation: '[[anders als]] = خلافاً لـ.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Sie vertritt die ___, dass Kinder mehr schlafen sollten.',
      translation: 'ترى أنّ الأطفال ينبغي أن يناموا أكثر.',
      answer: 'Auffassung',
      distractors: ['Fassung', 'Umfassung'],
      topic: 'views',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تذكر نقطة اتّفاق؟',
      answer: 'Beide warnen vor zu viel Zucker.',
      distractors: [
        'Nur Text A warnt vor Zucker.',
        'Text B widerspricht Text A.',
      ],
      optionsAreGerman: true,
      topic: 'agree',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة لا تناسب ملخّصاً محايداً؟',
      answer: 'Text A hat zum Glück völlig recht.',
      distractors: [
        'Text A nennt drei Gründe.',
        'Beide Texte beschreiben das Problem.',
      ],
      optionsAreGerman: true,
      topic: 'neutral',
    ),
    FillBlankExercise(
      sentence: '___ als die erste Studie fand die zweite keinen Effekt.',
      translation: 'خلافاً للدراسة الأولى لم تجد الثانية أثراً.',
      answer: 'Anders',
      distractors: ['Anderes', 'Andere'],
      topic: 'contrast',
    ),
    WordOrderExercise(
      sentence: 'Zu diesem Punkt schweigt der zweite Text.',
      translation: 'يسكت النصّ الثاني عن هذه النقطة.',
      topic: 'structure',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Der Autor vertritt ___ Auffassung, Impfungen seien wichtig.',
      translation: 'يرى الكاتب أنّ التلقيح مهمّ.',
      answer: 'die',
      distractors: ['der', 'den'],
      topic: 'views',
      explanation: 'المعنى نفسه: [[eine Auffassung vertreten]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعرض رأي الكاتب؟',
      answer: 'Nach Auffassung des Autors reicht das nicht.',
      distractors: ['Ich denke, das reicht nicht.', 'Reicht das nicht?'],
      optionsAreGerman: true,
      topic: 'views',
      explanation: 'المعنى نفسه: [[nach Auffassung]] + Genitiv.',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل: [[Sie ___ die Auffassung, dass Lachen gesund ist.]]',
      answer: 'vertritt',
      topic: 'views',
      explanation: 'المعنى نفسه: [[eine Auffassung vertreten, er vertritt]].',
    ),
    FillBlankExercise(
      sentence: 'Die Texte stimmen in diesem Punkt ___.',
      translation: 'يتّفق النصّان في هذه النقطة.',
      answer: 'überein',
      distractors: ['ein', 'zusammen'],
      topic: 'agree',
      explanation: '[[übereinstimmen]] منفصل: [[überein]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Beide Autoren sind sich einig.',
      answer: 'Beide Autoren stimmen überein.',
      distractors: ['Beide Autoren streiten sich.', 'Ein Autor ist einig.'],
      optionsAreGerman: true,
      topic: 'agree',
      explanation: 'اتّفاق في الرأي.',
    ),
    WordOrderExercise(
      sentence: 'Beide Texte nennen das gleiche Problem.',
      translation: 'يذكر النصّان المشكلة نفسها.',
      topic: 'agree',
      explanation: '[[beide]] للنقطة المشتركة.',
    ),
    FillBlankExercise(
      sentence: 'Text A lobt den Plan, Text B ___ kritisiert ihn.',
      translation: 'النصّ أ يمدح الخطّة، أمّا النصّ ب فينتقدها.',
      answer: 'hingegen',
      distractors: ['deshalb', 'ebenfalls'],
      topic: 'contrast',
      explanation: '[[hingegen]] للتقابل.',
    ),
    FillBlankExercise(
      sentence: 'In dieser Frage gehen die Meinungen ___.',
      translation: 'تختلف الآراء في هذه المسألة.',
      answer: 'auseinander',
      distractors: ['zusammen', 'durcheinander'],
      topic: 'contrast',
      explanation: '[[auseinandergehen]] = يختلف.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ رابط يعبّر عن اختلاف بين مصدرين؟',
      answer: 'während',
      distractors: ['ebenso wie', 'sowohl … als auch'],
      optionsAreGerman: true,
      topic: 'contrast',
      explanation: 'الآخران للتشابه.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما عيب «أولاً النصّ أ، ثم النصّ ب»؟',
      answer: 'ملخّصان متجاوران بلا مقارنة',
      distractors: ['نصّ قصير جدّاً', 'لا عيب فيه'],
      topic: 'structure',
      explanation: 'المطلوب نصّ واحد حسب المواضيع.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نذكر في آخر الملخّص؟',
      answer: 'ما بقي مفتوحاً',
      distractors: ['نكتة', 'سيرة الكاتب'],
      topic: 'structure',
      explanation: 'المعنى نفسه: [[offen bleibt, …]]',
    ),
    WordOrderExercise(
      sentence: 'Zu den Risiken äußert sich nur Text B.',
      translation: 'لا يتكلّم عن المخاطر إلا النصّ ب.',
      topic: 'structure',
      explanation: 'الموضوع أولاً: [[zu den Risiken]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة محايدة؟',
      answer: 'Die Autorin bezweifelt die Zahlen.',
      distractors: [
        'Die Autorin versteht nichts von Zahlen.',
        'Zum Glück bezweifelt sie die Zahlen!',
      ],
      optionsAreGerman: true,
      topic: 'neutral',
      explanation: 'نعرض الرأي ولا نحكم عليه.',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نكتب رأينا؟',
      answer: 'بعد الملخّص وإن طُلب ذلك',
      distractors: ['في كل جملة', 'بين النصّين دائماً'],
      topic: 'neutral',
      explanation: 'نفصل بين العرض والرأي.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل محايد لعرض رأي؟',
      answer: 'erklären',
      distractors: ['schwafeln', 'jammern'],
      optionsAreGerman: true,
      topic: 'neutral',
      explanation: 'الآخران فيهما حكم سلبي.',
    ),
  ],
  words: c1SummarizingMultipleSourcesWords,
);
