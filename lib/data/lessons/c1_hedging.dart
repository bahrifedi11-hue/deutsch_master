import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_hedging.dart';

const c1Hedging = Lesson(
  id: 'c1-10-hedging',
  levelCode: 'C1',
  title: 'التحفّظ والدقّة في الكلام',
  titleGerman: 'Vagheit und Präzision',
  sections: [
    ExplanationSection(
      title: 'نتحفّظ عندما لا نكون متأكّدين',
      body:
          '[[tendenziell]] يميل إلى · [[gewissermaßen]] نوعاً ما · [[unter '
          'Umständen]] في بعض الظروف · [[es deutet darauf hin, dass …]] '
          'يشير ذلك إلى أنّ:',
      phrases: [
        Phrase(
          'Ältere Menschen schlafen tendenziell weniger.',
          'يميل كبار السنّ إلى النوم أقلّ.',
        ),
        Phrase(
          'Die Daten deuten darauf hin, dass das Mittel wirkt.',
          'تشير البيانات إلى أنّ الدواء فعّال.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ندقّق عندما يكون المعنى واسعاً',
      body:
          '[[im engeren Sinne]] بالمعنى الضيّق · [[genau genommen]] '
          'بالمعنى الدقيق · [[sprich]] أي:',
      phrases: [
        Phrase(
          'Genau genommen ist eine Tomate eine Frucht.',
          'بالمعنى الدقيق الطماطم فاكهة.',
        ),
        Phrase(
          'Er ist Vegetarier, sprich, er isst kein Fleisch.',
          'هو نباتي، أي لا يأكل اللحم.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'لا نبالغ',
      body: 'تحفّظ واحد في الجملة يكفي. ثلاثة تحفّظات تجعل الجملة بلا معنى:',
      phrases: [
        Phrase(
          'Das Mittel kann unter Umständen müde machen.',
          'قد يسبّب الدواء التعب في بعض الظروف.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'درجة الحكم',
      body:
          '[[Das beweist, dass …]] أقوى من [[Das zeigt, dass …]]، وهذه '
          'أقوى من [[Das deutet darauf hin, dass …]]:',
      phrases: [
        Phrase(
          'Ein einzelner Versuch beweist noch nichts.',
          'تجربة واحدة لا تثبت شيئاً بعد.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Das Ergebnis ist im engeren Sinne keine Überraschung.',
      'النتيجة بالمعنى الدقيق ليست مفاجأة.',
    ),
    Phrase(
      'Er ist gewissermaßen der Vater des Projekts.',
      'هو نوعاً ما أبو المشروع.',
    ),
    Phrase(
      'Unter Umständen muss der Patient länger bleiben.',
      'في بعض الظروف قد يبقى المريض مدّة أطول.',
    ),
    Phrase(
      'Alles deutet darauf hin, dass sie recht hat.',
      'كل شيء يشير إلى أنّها على حق.',
    ),
    Phrase(
      'Frauen gehen tendenziell früher zum Arzt.',
      'تميل النساء إلى زيارة الطبيب أبكر.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Die Zahlen deuten darauf ___, dass die Therapie hilft.',
      translation: 'تشير الأرقام إلى أنّ العلاج يفيد.',
      answer: 'hin',
      distractors: ['an', 'aus'],
      explanation:
          'الفعل المنفصل: [[hindeuten auf]]، والجملة مع [[darauf hin, '
          'dass]].',
    ),
    FillBlankExercise(
      sentence: '___ genommen ist der Wal kein Fisch.',
      translation: 'بالمعنى الدقيق الحوت ليس سمكة.',
      answer: 'Genau',
      distractors: ['Streng gesagt', 'Gut'],
      explanation:
          '[[genau]] تصف الطريقة، و[[genommen]] هو Partizip II من [[nehmen]]. '
          'المعنى «إذا أخذنا الأمر بدقّة»: [[genau genommen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة أكثر حذراً؟',
      answer: 'Das deutet darauf hin, dass Kaffee gesund ist.',
      distractors: [
        'Das beweist, dass Kaffee gesund ist.',
        'Kaffee ist gesund.',
      ],
      optionsAreGerman: true,
      explanation: '[[es deutet darauf hin]] لا تدّعي اليقين.',
    ),
    WordOrderExercise(
      sentence: 'Unter Umständen dauert die Operation länger.',
      translation: 'في بعض الظروف تطول العملية.',
      explanation: '[[unter Umständen]] أولاً، ثم الفعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة تعني «أي»: [[Sie ist Veganerin, ___, sie isst '
          'auch keine Eier.]]',
      answer: 'sprich',
      explanation: '[[sprich]] تشرح ما قبلها، مثل [[das heißt]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Kinder in Städten bewegen sich ___ weniger, aber nicht alle.',
      translation: 'يميل أطفال المدن إلى الحركة أقلّ، لكن ليس كلّهم.',
      answer: 'tendenziell',
      distractors: ['immer', 'keinesfalls'],
      topic: 'hedge',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Unter Umständen hilft das Mittel nicht.',
      answer: 'Es ist möglich, dass das Mittel nicht hilft.',
      distractors: ['Das Mittel hilft nie.', 'Das Mittel hilft sicher.'],
      optionsAreGerman: true,
      topic: 'hedge',
    ),
    FillBlankExercise(
      sentence: 'Im engeren ___ ist das keine Lüge.',
      translation: 'بالمعنى الضيّق هذه ليست كذبة.',
      answer: 'Sinne',
      distractors: ['Seite', 'Gedanken'],
      topic: 'precise',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تحفّظها مبالغ فيه؟',
      answer: 'Es könnte vielleicht unter Umständen eventuell regnen.',
      distractors: ['Es könnte regnen.', 'Unter Umständen regnet es.'],
      optionsAreGerman: true,
      topic: 'much',
    ),
    WordOrderExercise(
      sentence: 'Alles deutet darauf hin, dass er lügt.',
      translation: 'كل شيء يشير إلى أنّه يكذب.',
      topic: 'degree',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Er ist ___ mein zweiter Vater.',
      translation: 'هو نوعاً ما أبي الثاني.',
      answer: 'gewissermaßen',
      distractors: ['genau genommen', 'unter Umständen'],
      topic: 'hedge',
      explanation: 'تشبيه لا حقيقة: [[gewissermaßen]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[___ Umständen müssen wir umziehen.]]',
      answer: 'Unter',
      topic: 'hedge',
      explanation:
          '[[unter]] هنا تعني «في ظلّ» وتطلب Dativ، فيأخذ الجمع [[-n]]: [[die '
          'Umstände → unter Umständen]] (ربّما).',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Reiche leben tendenziell länger.',
      answer: 'في العموم يعيش الأغنياء أطول',
      distractors: ['كل غنيّ يعيش طويلاً', 'الأغنياء لا يعيشون طويلاً'],
      topic: 'hedge',
      explanation: '[[tendenziell]] = اتّجاه عام فيه استثناءات.',
    ),
    FillBlankExercise(
      sentence: 'Genau ___ sind es nur 58 Minuten, nicht eine Stunde.',
      translation: 'بالضبط هي 58 دقيقة فقط، لا ساعة.',
      answer: 'genommen',
      distractors: ['genehmigt', 'gegeben'],
      topic: 'precise',
      explanation: 'التعبير للتدقيق: [[genau genommen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Im engeren ___ gehört nur die Familie '
          'dazu.]]',
      answer: 'Sinne',
      topic: 'precise',
      explanation: '[[im engeren Sinne]] بالمعنى الضيّق.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يأتي بعد [[sprich]]؟',
      german: 'Der Kurs ist voll, sprich, …',
      answer: 'شرح لما سبق',
      distractors: ['سبب لما سبق', 'عكس ما سبق'],
      topic: 'precise',
      explanation: '[[sprich]] = [[das heißt]]: أي.',
    ),
    WordOrderExercise(
      sentence: 'Genau genommen gehört das Haus der Bank.',
      translation: 'بالمعنى الدقيق البيت ملك للمصرف.',
      topic: 'precise',
      explanation: 'التعبير أولاً، ثم الفعل، ثم الفاعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نحسّن هذه الجملة؟',
      german: 'Das ist vielleicht möglicherweise eventuell falsch.',
      answer: 'Das ist möglicherweise falsch.',
      distractors: [
        'Das ist vielleicht unter Umständen falsch.',
        'Das ist eventuell vielleicht falsch.',
      ],
      optionsAreGerman: true,
      topic: 'much',
      explanation: 'تحفّظ واحد يكفي.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نتجنّب ثلاثة تحفّظات في جملة واحدة؟',
      answer: 'لا يبقى للجملة معنى واضح',
      distractors: ['تصير الجملة فعلاً ماضياً', 'هذا ممنوع في القانون'],
      topic: 'much',
      explanation: 'القارئ لا يعرف بعدها ماذا نقصد.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة متوازنة (تحفّظ واحد)؟',
      answer: 'Das Medikament dürfte helfen.',
      distractors: [
        'Das Medikament dürfte vielleicht eventuell helfen.',
        'Das Medikament könnte unter Umständen vielleicht helfen.',
      ],
      optionsAreGerman: true,
      topic: 'much',
      explanation: '[[dürfte]] وحدها تكفي.',
    ),
    FillBlankExercise(
      sentence: 'Dieser Versuch ___ noch nichts, wir brauchen mehr Daten.',
      translation: 'هذه التجربة لا تثبت شيئاً بعد، نحتاج إلى بيانات أكثر.',
      answer: 'beweist',
      distractors: ['deutet', 'vermutet'],
      topic: 'degree',
      explanation: 'الحكم القويّ [[beweisen]] يحتاج إلى أدلّة كثيرة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة هي الأقوى؟',
      answer: 'Das beweist die These.',
      distractors: ['Das passt zur These.', 'Das deutet auf die These hin.'],
      optionsAreGerman: true,
      topic: 'degree',
      explanation: '[[beweisen]] = يثبت بلا شكّ.',
    ),
    FillBlankExercise(
      sentence: 'Vieles deutet ___ hin, dass das Bild echt ist.',
      translation: 'أمور كثيرة تشير إلى أنّ اللوحة أصلية.',
      answer: 'darauf',
      distractors: ['daran', 'damit'],
      topic: 'degree',
      explanation: 'التحويل: [[hindeuten auf]] → [[darauf … hin]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بالجزء المنفصل: [[Die Spuren deuten auf einen Einbruch '
          '___.]]',
      answer: 'hin',
      topic: 'degree',
      explanation: '[[hindeuten auf]] مع Akkusativ.',
    ),
    WordOrderExercise(
      sentence: 'Die Studie zeigt nur eine Tendenz.',
      translation: 'الدراسة تُظهر اتّجاهاً فقط.',
      topic: 'degree',
      explanation: 'حكم معتدل: [[zeigt nur eine Tendenz]].',
    ),
  ],
  words: c1HedgingWords,
);
