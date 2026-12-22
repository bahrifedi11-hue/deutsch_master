import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_academic_style.dart';

const c1AcademicStyle = Lesson(
  id: 'c1-36-academic-style',
  levelCode: 'C1',
  title: 'أسلوب النصّ العلمي',
  titleGerman: 'Wissenschaftlicher Stil',
  sections: [
    ExplanationSection(
      title: 'بلا «أنا»',
      body:
          'النصّ العلمي يركّز على الموضوع لا على الكاتب: Passiv و[[man]] '
          'و[[lassen sich]] و[[die vorliegende Arbeit]]:',
      phrases: [
        Phrase('Die Daten wurden im Mai gesammelt.', 'جُمعت البيانات في مايو.'),
        Phrase(
          'Die vorliegende Arbeit untersucht das Lesen im Alter.',
          'يدرس هذا البحث القراءة في سنّ متقدّمة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أفعال دقيقة',
      body:
          '[[analysieren]] يحلّل · [[darlegen]] يعرض بالتفصيل · [[beruhen '
          'auf]] + Dativ يستند إلى:',
      phrases: [
        Phrase(
          'Das Ergebnis beruht auf 400 Interviews.',
          'تستند النتيجة إلى 400 مقابلة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الزمن',
      body: 'المضارع للنتائج العامّة، والماضي لما فعلناه نحن:',
      phrases: [
        Phrase(
          'Befragt wurden 80 Personen. Die Ergebnisse zeigen: Musik '
              'beruhigt.',
          'سُئل 80 شخصاً. وتُظهر النتائج أنّ الموسيقى تهدّئ.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الحذر والوضوح',
      body:
          'لا كلمات عاطفية ولا مبالغة. نكتب [[deutlich]] لا '
          '[[wahnsinnig]]، و[[es zeigt sich]] لا [[jeder weiß]]:',
      phrases: [
        Phrase('Es zeigt sich ein deutlicher Unterschied.', 'يظهر فرق واضح.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Im ersten Kapitel wird die Methode dargelegt.',
      'تُعرض المنهجية في الفصل الأول.',
    ),
    Phrase(
      'Daraus lässt sich schließen, dass Schlaf das Lernen fördert.',
      'يمكن أن نستنتج من ذلك أنّ النوم يدعم التعلّم.',
    ),
    Phrase(
      'Diese Annahme beruht auf einem Irrtum.',
      'تقوم هذه الفرضية على خطأ.',
    ),
    Phrase('Man unterscheidet zwei Formen.', 'نميّز بين شكلين.'),
    Phrase('Die Studie wurde 2019 durchgeführt.', 'أُجريت الدراسة سنة 2019.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Die Theorie beruht ___ alten Daten.',
      translation: 'تستند النظرية إلى بيانات قديمة.',
      answer: 'auf',
      distractors: ['aus', 'von'],
      explanation: 'الفعل [[beruhen]] مع [[auf]] + Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب نصّاً علمياً؟',
      answer: 'Die Ergebnisse zeigen einen deutlichen Unterschied.',
      distractors: [
        'Ich finde den Unterschied echt riesig!',
        'Das weiß doch jeder.',
      ],
      optionsAreGerman: true,
      explanation: 'بلا رأي شخصي وبلا مبالغة.',
    ),
    WordOrderExercise(
      sentence: 'Das Problem lässt sich einfach lösen.',
      translation: 'يمكن حلّ المشكلة ببساطة.',
      explanation: '[[lässt sich]] + المصدر = يمكن أن يُفعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بـPartizip II من [[befragen]]: [[Im Juni wurden 90 '
          'Personen ___.]]',
      answer: 'befragt',
      explanation: 'الأفعال مع [[be-]] بلا [[ge-]]: [[befragt]].',
    ),
    FillBlankExercise(
      sentence: 'Die vorliegende ___ untersucht das Schlafverhalten.',
      translation: 'يدرس هذا البحث سلوك النوم.',
      answer: 'Arbeit',
      distractors: ['Mühe', 'Firma'],
      explanation: '[[die vorliegende Arbeit]] = هذا البحث الذي بين أيدينا.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die These beruht auf ___ langen Studie.',
      translation: 'تستند الأطروحة إلى دراسة طويلة.',
      answer: 'einer',
      distractors: ['eine', 'einen'],
      topic: 'verbs',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقولها بأسلوب علمي؟',
      german: 'Ich habe 50 Leute gefragt.',
      answer: 'Es wurden 50 Personen befragt.',
      distractors: ['Ich fragte halt 50 Leute.', '50 Leute fragten mich.'],
      optionsAreGerman: true,
      topic: 'impersonal',
    ),
    FillBlankExercise(
      sentence: 'Die Interviews ___ im letzten Sommer durchgeführt.',
      translation: 'أُجريت المقابلات في الصيف الماضي.',
      answer: 'wurden',
      distractors: ['werden', 'hatten'],
      topic: 'tense',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة تناسب النصّ العلمي؟',
      answer: 'deutlich',
      distractors: ['wahnsinnig', 'mega'],
      optionsAreGerman: true,
      topic: 'style',
    ),
    WordOrderExercise(
      sentence: 'Daraus lässt sich einiges schließen.',
      translation: 'يمكن أن نستنتج من ذلك بعض الأشياء.',
      topic: 'impersonal',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Der Text lässt sich in drei Teile gliedern.',
      distractors: [
        'Der Text lässt in drei Teile gliedern.',
        'Der Text lässt sich in drei Teile gegliedert.',
      ],
      optionsAreGerman: true,
      topic: 'impersonal',
      explanation: '[[lässt sich]] + المصدر.',
    ),
    FillBlankExercise(
      sentence: '___ kann zwei Gruppen unterscheiden.',
      translation: 'يمكن التمييز بين مجموعتين.',
      answer: 'Man',
      distractors: ['Ich persönlich', 'Dich'],
      topic: 'impersonal',
      explanation: '[[man]] فاعل عامّ بلا شخص.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقولها بأسلوب علمي؟',
      german: 'Ich zeige in meiner Arbeit …',
      answer: 'Die vorliegende Arbeit zeigt …',
      distractors: ['Ich will euch zeigen …', 'Schaut mal …'],
      optionsAreGerman: true,
      topic: 'impersonal',
      explanation: 'البحث هو الفاعل لا الكاتب.',
    ),
    FillBlankExercise(
      sentence: 'Der Autor ___ seine Gründe ausführlich dar.',
      translation: 'يعرض الكاتب أسبابه بالتفصيل.',
      answer: 'legt',
      distractors: ['stellt ab', 'liegt'],
      topic: 'verbs',
      explanation: '[[darlegen]] منفصل: [[legt … dar]].',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جرّ: [[Das Urteil beruht ___ Tatsachen.]]',
      answer: 'auf',
      topic: 'verbs',
      explanation: 'المعنى نفسه: [[beruhen auf]] + Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يعني «يفحص بالتفصيل»؟',
      answer: 'analysieren',
      distractors: ['beruhen', 'behaupten'],
      optionsAreGerman: true,
      topic: 'verbs',
      explanation: '[[analysieren]] = يحلّل.',
    ),
    WordOrderExercise(
      sentence: 'Der Bericht analysiert die Lage auf dem Arbeitsmarkt.',
      translation: 'يحلّل التقرير الوضع في سوق العمل.',
      topic: 'verbs',
      explanation: 'المعنى نفسه: [[analysieren]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ زمن للنتيجة العامّة؟',
      answer: 'المضارع',
      distractors: ['الماضي الأسبق', 'المستقبل'],
      topic: 'tense',
      explanation: '[[Die Ergebnisse zeigen …]]: حقيقة عامّة.',
    ),
    FillBlankExercise(
      sentence: 'Im Jahr 2015 ___ das Team 300 Briefe.',
      translation: 'حلّل الفريق سنة 2015 ثلاثمئة رسالة.',
      answer: 'analysierte',
      distractors: ['analysiert', 'wird analysieren'],
      topic: 'tense',
      explanation: 'ما فعلناه في الماضي: Präteritum.',
    ),
    FillBlankExercise(
      sentence:
          'Die Studie von 2018 kommt zu einem klaren Ergebnis: Kaffee ___ '
          'nicht dumm.',
      translation: 'تصل دراسة 2018 إلى نتيجة واضحة: القهوة لا تجعلنا أغبياء.',
      answer: 'macht',
      distractors: ['hatte gemacht', 'würde gemacht haben'],
      topic: 'tense',
      explanation: 'نتيجة عامّة: المضارع.',
    ),
    WordOrderExercise(
      sentence: 'Die Teilnehmer wurden in zwei Gruppen geteilt.',
      translation: 'قُسّم المشاركون إلى مجموعتين.',
      topic: 'tense',
      explanation: 'ما حدث في البحث: Präteritum Passiv.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي لا يناسب النصّ العلمي؟',
      answer: 'علامات تعجّب ومبالغة',
      distractors: ['مصطلحات معرّفة', 'أرقام ومصادر'],
      topic: 'style',
      explanation: 'الأسلوب هادئ وموضوعي.',
    ),
    FillBlankExercise(
      sentence: 'Der Unterschied ist ___.',
      translation: 'الفرق كبير نسبياً.',
      answer: 'erheblich',
      distractors: ['krass', 'der Hammer'],
      topic: 'style',
      explanation: 'صفة محايدة ودقيقة: [[erheblich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نحسّن هذه الجملة؟',
      german: 'Jeder weiß doch, dass Zucker böse ist.',
      answer: 'Studien zeigen, dass viel Zucker der Gesundheit schadet.',
      distractors: [
        'Zucker ist halt böse.',
        'Alle sagen, Zucker ist schlecht.',
      ],
      optionsAreGerman: true,
      topic: 'style',
      explanation: 'مصدر وتعبير دقيق بدل حكم عاطفي.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نتجنّب [[ich finde]]؟',
      answer: 'النصّ يقوم على أدلّة لا على رأي',
      distractors: ['لأنّ [[ich]] خطأ نحوي', 'لأنّه طويل'],
      topic: 'style',
      explanation: 'الدليل أهمّ من الرأي الشخصي.',
    ),
  ],
  words: c1AcademicStyleWords,
);
