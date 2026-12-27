import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_citing_sources.dart';

const b2CitingSources = Lesson(
  id: 'b2-15-citing-sources',
  levelCode: 'B2',
  title: 'ذكر المصدر: zufolge و nach و wie',
  titleGerman: 'Quellen nennen',
  sections: [
    ExplanationSection(
      title: 'الكلمة zufolge',
      body: 'تأتي بعد الاسم، والاسم في Dativ. معناها «حسب»، وهي رسمية:',
      phrases: [
        Phrase(
          'Dem Bericht zufolge steigen die Preise.',
          'حسب التقرير ترتفع الأسعار.',
        ),
        Phrase(
          'Einer Studie zufolge schlafen wir zu wenig.',
          'حسب دراسة ننام قليلاً جداً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكلمة nach',
      body:
          'تأتي غالباً قبل الاسم مع Dativ. وفي بعض التعابير تأتي بعده: '
          '[[meiner Meinung nach]].',
      phrases: [
        Phrase(
          'Nach Angaben der Polizei gab es keine Verletzten.',
          'حسب معلومات الشرطة لم يكن هناك جرحى.',
        ),
        Phrase('Meiner Meinung nach ist das falsch.', 'في رأيي هذا خطأ.'),
      ],
    ),
    ExplanationSection(
      title: 'الجملة المعترضة مع wie',
      body:
          'نذكر المصدر في جملة بـ[[wie]]، والفعل في آخرها. ثم يأتي فعل '
          'الجملة الرئيسية مباشرة:',
      phrases: [
        Phrase(
          'Wie die Zeitung berichtet, streiken die Fahrer.',
          'كما تذكر الجريدة، يُضرب السائقون.',
        ),
        Phrase(
          'Die Fahrer streiken, wie die Zeitung berichtet.',
          'يُضرب السائقون كما تذكر الجريدة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'بلا Konjunktiv I',
      body:
          'المصدر مذكور بوضوح، فلا نحتاج إلى Konjunktiv I. نستعمل الصيغة '
          'العادية (Indikativ):',
      phrases: [
        Phrase(
          'Laut dem Institut ist die Zahl gesunken.',
          'حسب المعهد انخفض العدد.',
        ),
        Phrase(
          'Das Institut sagt, die Zahl sei gesunken.',
          'يقول المعهد إنّ العدد انخفض.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Auswertung zufolge lesen Jugendliche weniger Bücher.',
      'حسب التحليل يقرأ الشباب كتباً أقلّ.',
    ),
    Phrase(
      'Nach Ansicht vieler Ärzte ist Bewegung die beste Medizin.',
      'في رأي كثير من الأطبّاء الحركة أفضل دواء.',
    ),
    Phrase(
      'Wie eine Umfrage zeigt, trinken viele zu wenig Wasser.',
      'كما يبيّن استطلاع، يشرب كثيرون ماءً أقلّ من اللازم.',
    ),
    Phrase(
      'Laut der Studie hilft Musik beim Lernen.',
      'حسب الدراسة تساعد الموسيقى في التعلّم.',
    ),
    Phrase(
      'Den Forschern zufolge gibt es mehrere Gründe.',
      'حسب الباحثين توجد أسباب عديدة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ zufolge ist die Lage besser.',
      translation: 'حسب التقرير الوضع أفضل.',
      answer: 'Dem Bericht',
      distractors: ['Der Bericht', 'Den Bericht'],
      explanation:
          'مع [[zufolge]] نستعمل Dativ قبلها: [[dem Bericht zufolge]].',
    ),
    FillBlankExercise(
      sentence: 'Nach ___ der Firma ist das Produkt sicher.',
      translation: 'حسب معلومات الشركة المنتج آمن.',
      answer: 'Angaben',
      distractors: ['Angabe', 'geben'],
      explanation:
          'المعلومات من مصدر رسمي اسمها [[die Angaben]] في الجمع، و[[nach]] '
          'تطلب Dativ: [[nach Angaben]] + Genitiv.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Laut dem Bericht ist die Zahl gestiegen.',
      distractors: [
        'Laut dem Bericht sei die Zahl gestiegen.',
        'Laut dem Bericht die Zahl ist gestiegen.',
      ],
      optionsAreGerman: true,
      explanation: 'بعد [[laut]] نستعمل Indikativ، والفعل في المكان الثاني.',
    ),
    WordOrderExercise(
      sentence: 'Wie die Zeitung schreibt, regnet es morgen.',
      translation: 'كما تكتب الجريدة، سينزل المطر غداً.',
      explanation: 'بعد جملة [[wie]] يأتي الفعل [[regnet]] مباشرة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Meiner Meinung ___ ist das eine gute Idee.]]',
      answer: 'nach',
      explanation:
          '[[nach]] هنا بعد الاسم وتطلب Dativ. [[die Meinung]] مؤنّث، فتصير '
          '[[meine]] ← [[meiner]]: [[meiner Meinung nach]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ zufolge sind viele Menschen müde.',
      translation: 'حسب الدراسة كثير من الناس متعبون.',
      answer: 'Der Studie',
      distractors: ['Die Studie', 'Den Studie'],
      topic: 'zufolge',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Der Polizei zufolge war es ein Unfall.',
      distractors: [
        'Zufolge die Polizei war es ein Unfall.',
        'Die Polizei zufolge war es ein Unfall.',
      ],
      optionsAreGerman: true,
      topic: 'zufolge',
    ),
    FillBlankExercise(
      sentence: '___ Angaben des Arztes geht es ihr gut.',
      translation: 'حسب معلومات الطبيب حالتها جيّدة.',
      answer: 'Nach',
      distractors: ['Zufolge', 'Wie'],
      topic: 'nach',
    ),
    WordOrderExercise(
      sentence: 'Wie der Bericht zeigt, fehlen viele Lehrer.',
      translation: 'كما يبيّن التقرير، ينقص كثير من المعلّمين.',
      topic: 'wie',
    ),
    FillBlankExercise(
      sentence: 'Laut der Umfrage ___ die meisten Leute zufrieden.',
      translation: 'حسب الاستطلاع معظم الناس راضون.',
      answer: 'sind',
      distractors: ['seien', 'sei'],
      topic: 'mood',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: '___ zufolge hilft das Medikament.',
      translation: 'حسب الطبيب يساعد الدواء.',
      answer: 'Dem Arzt',
      distractors: ['Der Arzt', 'Den Arzt'],
      topic: 'zufolge',
      explanation: 'Dativ قبل [[zufolge]]: [[dem Arzt zufolge]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Dem Wetterbericht ___ wird es kalt.]] (حسب، '
          'بعد الاسم)',
      answer: 'zufolge',
      topic: 'zufolge',
      explanation: 'الكلمة التي تأتي بعد الاسم مع Dativ: [[zufolge]].',
    ),
    WordOrderExercise(
      sentence: 'Dem Lehrer zufolge ist die Prüfung leicht.',
      translation: 'حسب المعلّم الامتحان سهل.',
      topic: 'zufolge',
      explanation: 'المصدر في المكان الأول، ثم الفعل [[ist]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين تأتي [[zufolge]]؟',
      answer: 'nach dem Nomen',
      distractors: ['vor dem Nomen', 'am Ende des Satzes'],
      optionsAreGerman: true,
      topic: 'zufolge',
      explanation: '[[dem Bericht zufolge]]: بعد الاسم.',
    ),
    FillBlankExercise(
      sentence: 'Meiner Meinung ___ ist der Film zu lang.',
      translation: 'في رأيي الفيلم طويل جداً.',
      answer: 'nach',
      distractors: ['laut', 'wie'],
      topic: 'nach',
      explanation: '[[meiner Meinung nach]]: الكلمة [[nach]] بعد الاسم.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Nach Angaben der Stadt ist die Brücke sicher.',
      distractors: [
        'Nach Angaben die Stadt ist die Brücke sicher.',
        'Nach Angaben der Stadt die Brücke ist sicher.',
      ],
      optionsAreGerman: true,
      topic: 'nach',
      explanation: '[[der Stadt]] في Genitiv، والفعل في المكان الثاني.',
    ),
    WordOrderExercise(
      sentence: 'Nach Angaben der Bahn fährt kein Zug.',
      translation: 'حسب معلومات شركة القطارات لا يسير أي قطار.',
      topic: 'nach',
      explanation: 'المصدر كلّه في المكان الأول، ثم [[fährt]].',
    ),
    FillBlankExercise(
      sentence: 'Nach ___ der Experten ist das gefährlich.',
      translation: 'في رأي الخبراء هذا خطير.',
      answer: 'Ansicht',
      distractors: ['sehen', 'ansehen'],
      topic: 'nach',
      explanation: '[[nach Ansicht]] + Genitiv: في رأي.',
    ),
    FillBlankExercise(
      sentence: '___ die Zeitung berichtet, bleibt das Museum zu.',
      translation: 'كما تذكر الجريدة، يبقى المتحف مغلقاً.',
      answer: 'Wie',
      distractors: ['Laut', 'Nach'],
      topic: 'wie',
      explanation: 'بعدها جملة فيها فعل، فنستعمل [[wie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wie der Arzt sagt, ist alles in Ordnung.',
      distractors: [
        'Wie der Arzt sagt, alles ist in Ordnung.',
        'Wie sagt der Arzt, ist alles in Ordnung.',
      ],
      optionsAreGerman: true,
      topic: 'wie',
      explanation: 'الفعل في آخر جملة [[wie]]، ثم فعل الجملة الرئيسية مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Das Hotel ist gut, wie Freunde sagen.',
      translation: 'الفندق جيّد كما يقول أصدقاء.',
      topic: 'wie',
      explanation: 'الجملة الرئيسية، ثم [[wie]] والفعل في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[___ die Studie zeigt, ist Sport gesund.]]',
      answer: 'Wie',
      topic: 'wie',
      explanation: 'جملة معترضة لذكر المصدر: [[wie die Studie zeigt]].',
    ),
    FillBlankExercise(
      sentence: 'Dem Bericht zufolge ___ die Firma zu wenig Geld.',
      translation: 'حسب التقرير عند الشركة مال قليل جداً.',
      answer: 'hat',
      distractors: ['habe', 'hätte'],
      topic: 'mood',
      explanation: 'بعد [[zufolge]] نستعمل Indikativ: [[hat]].',
    ),
    MultipleChoiceExercise(
      prompt: 'في أي جملة نضع [[sei]] مكان الفراغ؟',
      answer: 'Der Autor sagt, das ___ falsch.',
      distractors: [
        'Laut dem Autor ___ das falsch.',
        'Dem Autor zufolge ___ das falsch.',
      ],
      optionsAreGerman: true,
      topic: 'mood',
      explanation: 'مع [[Der Autor sagt]] ننقل كلامه: [[das sei falsch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Nach Angaben der Firma läuft alles gut.',
      distractors: [
        'Nach Angaben der Firma laufe alles gut.',
        'Nach Angaben der Firma alles läuft gut.',
      ],
      optionsAreGerman: true,
      topic: 'mood',
      explanation: 'المصدر مذكور، فالفعل في Indikativ وفي المكان الثاني.',
    ),
  ],
  words: b2CitingSourcesWords,
);
