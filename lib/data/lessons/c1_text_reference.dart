import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_text_reference.dart';

const c1TextReference = Lesson(
  id: 'c1-29-text-reference',
  levelCode: 'C1',
  title: 'الإحالة داخل النصّ',
  titleGerman: 'Verweisformen und Textkohärenz',
  sections: [
    ExplanationSection(
      title: 'إلى الوراء',
      body:
          '[[dieser]] القريب · [[jener]] البعيد · [[Ersteres]] الأول · '
          '[[Letzteres]] الثاني (الأخير) · [[besagter]] المذكور:',
      phrases: [
        Phrase(
          'Es gibt Bus und Bahn. Letztere ist schneller.',
          'توجد حافلة وقطار. الأخير أسرع.',
        ),
        Phrase(
          'Er sammelt Uhren und Bücher; Ersteres ist teuer.',
          'يجمع الساعات والكتب؛ الأمر الأول مكلف.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'إلى الأمام',
      body: '[[Folgendes]] و[[dies]] يشيران إلى ما سيأتي بعد النقطتين:',
      phrases: [
        Phrase(
          'Beachten Sie bitte Folgendes: Die Türen schließen um acht.',
          'انتبهوا من فضلكم لما يلي: تُغلق الأبواب في الثامنة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'روابط بين الفقرات',
      body:
          '[[darüber hinaus]] علاوة على ذلك · [[demgegenüber]] في مقابل '
          'ذلك · [[hierzu]] بهذا الشأن · [[dabei]] مع ذلك / أثناء ذلك:',
      phrases: [
        Phrase(
          'Die Städte wachsen. Demgegenüber verlieren die Dörfer Einwohner.',
          'المدن تكبر. في مقابل ذلك تفقد القرى سكّانها.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نعوّض الاسم',
      body:
          'بدل تكرار الكلمة نستعمل اسماً عامّاً: [[dieser Vorgang, diese '
          'Entwicklung, dieses Problem]]:',
      phrases: [
        Phrase(
          'Immer mehr Menschen leben allein. Diese Entwicklung begann vor '
              'Jahrzehnten.',
          'يعيش أناس أكثر فأكثر وحدهم. بدأ هذا التطوّر قبل عقود.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Hierzu gibt es mehrere Studien.', 'هناك عدّة دراسات في هذا الشأن.'),
    Phrase(
      'Darüber hinaus spielt das Einkommen eine Rolle.',
      'علاوة على ذلك للدخل دور.',
    ),
    Phrase(
      'Es geht um Freiheit und Sicherheit. Letzteres ist vielen '
          'wichtiger.',
      'الأمر يتعلّق بالحرّية والأمن. الثاني أهمّ عند كثيرين.',
    ),
    Phrase('Dieser und jener kam vorbei.', 'مرّ بنا هذا وذاك.'),
    Phrase(
      'Die Mieten steigen. Dieses Problem betrifft auch die '
          'Mittelschicht.',
      'الإيجارات ترتفع. هذه المشكلة تصيب الطبقة الوسطى أيضاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence:
          'Er hat Mut und Geld. ___ hat er von seinem Vater geerbt: 5000 '
          'Euro.',
      translation: 'عنده شجاعة ومال. والثاني ورثه عن أبيه: 5000 يورو.',
      answer: 'Letzteres',
      distractors: ['Ersteres', 'Folgendes'],
      explanation: 'المال هو الأخير في القائمة: [[Letzteres]].',
    ),
    FillBlankExercise(
      sentence: 'Ich möchte ___ sagen: Wir haben gewonnen!',
      translation: 'أريد أن أقول ما يلي: لقد فزنا!',
      answer: 'Folgendes',
      distractors: ['Letzteres', 'Ersteres'],
      explanation: 'يشير إلى ما يأتي بعد النقطتين.',
    ),
    MultipleChoiceExercise(
      prompt: 'بماذا نعوّض الجملة الأولى؟',
      german:
          'Immer mehr junge Leute ziehen in die Stadt. ___ macht den '
          'Dörfern Sorgen.',
      answer: 'Diese Entwicklung',
      distractors: ['Dieses Mädchen', 'Dieser Gegenstand'],
      optionsAreGerman: true,
      explanation: 'اسم عامّ يلخّص ما سبق: تطوّر مستمرّ.',
    ),
    WordOrderExercise(
      sentence: 'Darüber hinaus fehlt es an Lehrern.',
      translation: 'علاوة على ذلك هناك نقص في المعلّمين.',
      explanation: 'الرابط أولاً، ثم الفعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Beachten Sie ___: Rauchen ist verboten.]] '
          '(ما يلي)',
      answer: 'Folgendes',
      explanation: 'إحالة إلى الأمام، وتُكتب بحرف كبير.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          'Sie spricht Türkisch und Russisch. ___ lernte sie zuerst, schon '
          'als Kind zu Hause in Ankara.',
      translation:
          'تتكلّم التركية والروسية. تعلّمت الأولى أولاً، في طفولتها في '
          'أنقرة.',
      answer: 'Ersteres',
      distractors: ['Letzteres', 'Folgendes'],
      topic: 'back',
    ),
    FillBlankExercise(
      sentence: 'Bitte lesen Sie ___: Seite 5 bis 9.',
      translation: 'اقرؤوا من فضلكم ما يلي: الصفحات من 5 إلى 9.',
      answer: 'Folgendes',
      distractors: ['Ersteres', 'Letzteres'],
      topic: 'forward',
    ),
    FillBlankExercise(
      sentence: 'Im Norden regnet es viel. ___ ist der Süden sehr trocken.',
      translation: 'في الشمال تمطر كثيراً. في مقابل ذلك الجنوب جافّ جدّاً.',
      answer: 'Demgegenüber',
      distractors: ['Darüber hinaus', 'Hierzu'],
      topic: 'link',
    ),
    MultipleChoiceExercise(
      prompt: 'بماذا نعوّض الجملة الأولى؟',
      german: 'Die Preise fallen seit Monaten. ___ freut die Kunden.',
      answer: 'Dieser Rückgang',
      distractors: ['Dieser Anstieg', 'Diese Person'],
      optionsAreGerman: true,
      topic: 'noun',
    ),
    WordOrderExercise(
      sentence: 'Hierzu habe ich noch eine Frage.',
      translation: 'عندي سؤال آخر في هذا الشأن.',
      topic: 'link',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما المقصود بـ[[Letzteres]]؟',
      german: 'Er mag Schach und Tennis. Letzteres spielt er täglich.',
      answer: 'Tennis',
      distractors: ['Schach', 'beides'],
      optionsAreGerman: true,
      topic: 'back',
      explanation: '[[Letzteres]] = آخر ما ذُكر.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Gold und Silber: ___ ist gelb.]] (الأول)',
      answer: 'Ersteres',
      topic: 'back',
      explanation: 'أول ما ذُكر: [[Gold]].',
    ),
    FillBlankExercise(
      sentence: 'Ein Mann trat ein. ___ Mann trug einen roten Hut.',
      translation: 'دخل رجل. كان هذا الرجل يلبس قبّعة حمراء.',
      answer: 'Dieser',
      distractors: ['Ein anderer als', 'Folgender'],
      topic: 'back',
      explanation: 'إحالة إلى رجل ذكرناه قبل قليل.',
    ),
    MultipleChoiceExercise(
      prompt: 'إلى أين يشير [[Folgendes]]؟',
      answer: 'إلى ما سيأتي',
      distractors: ['إلى ما سبق', 'إلى خارج النصّ'],
      topic: 'forward',
      explanation: 'بعده غالباً نقطتان.',
    ),
    FillBlankExercise(
      sentence: 'Es ist ___ passiert: Der Hund hat den Kuchen gefressen.',
      translation: 'حدث ما يلي: أكل الكلب الكعكة.',
      answer: 'Folgendes',
      distractors: ['Ersteres', 'Letzteres'],
      topic: 'forward',
      explanation: 'الشرح يأتي بعد النقطتين.',
    ),
    WordOrderExercise(
      sentence: 'Mir ist gestern Folgendes passiert.',
      translation: 'حدث لي أمس ما يلي.',
      topic: 'forward',
      explanation: '[[Folgendes]] قبل Partizip II، والشرح بعد ذلك.',
    ),
    FillBlankExercise(
      sentence: 'Das Haus ist groß. ___ hat es einen Garten.',
      translation: 'البيت كبير. وعلاوة على ذلك له حديقة.',
      answer: 'Darüber hinaus',
      distractors: ['Demgegenüber', 'Letzteres'],
      topic: 'link',
      explanation: 'إضافة ميزة أخرى: [[darüber hinaus]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يفيد [[demgegenüber]]؟',
      answer: 'التقابل بين شيئين',
      distractors: ['الإضافة', 'السبب'],
      topic: 'link',
      explanation: '[[demgegenüber]] = في مقابل ذلك.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Das Thema ist wichtig. ___ gibt es viele '
          'Studien.]] (بهذا الشأن، تبدأ بـ hier)',
      answer: 'Hierzu',
      topic: 'link',
      explanation: '[[hierzu]] = بهذا الشأن.',
    ),
    FillBlankExercise(
      sentence:
          'Viele Vögel ziehen im Herbst nach Süden. ___ kann man gut '
          'beobachten.',
      translation:
          'تهاجر طيور كثيرة إلى الجنوب في الخريف. يمكن مراقبة هذه الظاهرة '
          'جيّداً.',
      answer: 'Diesen Vorgang',
      distractors: ['Dieses Gebäude', 'Diese Person'],
      topic: 'noun',
      explanation: 'اسم عامّ يلخّص حدثاً: [[Vorgang]].',
    ),
    MultipleChoiceExercise(
      prompt: 'بماذا نعوّض الجملة الأولى؟',
      german: 'Die Firma will 200 Leute entlassen. ___ löste Proteste aus.',
      answer: 'Diese Entscheidung',
      distractors: ['Diese Krankheit', 'Dieses Gerät'],
      optionsAreGerman: true,
      topic: 'noun',
      explanation: 'التسريح قرار: [[Entscheidung]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نعوّض الاسم بمرادف أو اسم عامّ؟',
      answer: 'لتجنّب التكرار وربط الجمل',
      distractors: ['لتطويل النصّ', 'لإخفاء المعنى'],
      topic: 'noun',
      explanation: 'هكذا يتماسك النصّ.',
    ),
    MultipleChoiceExercise(
      prompt: 'بماذا نعوّض الجملة الأولى؟',
      german: 'In vielen Städten fehlen Wohnungen. ___ wird jedes Jahr größer.',
      answer: 'Dieses Problem',
      distractors: ['Dieser Erfolg', 'Diese Wohnung'],
      optionsAreGerman: true,
      topic: 'noun',
      explanation: 'نقص الشقق مشكلة.',
    ),
    WordOrderExercise(
      sentence: 'Letzteres halte ich für besonders wichtig.',
      translation: 'أعتبر الأخير مهمّاً جدّاً.',
      topic: 'back',
      explanation: 'المفعول أولاً، ثم الفعل، ثم الفاعل.',
    ),
    FillBlankExercise(
      sentence:
          'Sie kaufte Wein und Wasser. Nur ___ trank sie selbst, denn sie '
          'mag keinen Alkohol.',
      translation:
          'اشترت نبيذاً وماءً. لم تشرب هي إلا الثاني، فهي لا تحبّ الكحول.',
      answer: 'Letzteres',
      distractors: ['Ersteres', 'Folgendes'],
      topic: 'back',
      explanation: 'الماء هو آخر ما ذُكر.',
    ),
  ],
  words: c1TextReferenceWords,
);
