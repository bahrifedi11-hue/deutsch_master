import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_quoting_sources.dart';

const c1QuotingSources = Lesson(
  id: 'c1-37-quoting-sources',
  levelCode: 'C1',
  title: 'الاقتباس والمراجع',
  titleGerman: 'Zitieren und Belegen',
  sections: [
    ExplanationSection(
      title: 'ثلاث طرق',
      body:
          'اقتباس حرفي بين [[„…“]]، أو إعادة صياغة مع [[nach / laut]]، أو '
          'كلام غير مباشر مع Konjunktiv I:',
      phrases: [
        Phrase(
          'Meier (2020) schreibt: „Lesen macht frei.“',
          'يكتب ماير (2020): «القراءة تحرّر».',
        ),
        Phrase(
          'Nach Meier (2020) macht Lesen frei.',
          'حسب ماير (2020) القراءة تحرّر.',
        ),
        Phrase(
          'Meier (2020) meint, Lesen mache frei.',
          'يرى ماير (2020) أنّ القراءة تحرّر.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'لا نكرّر الإحالة مرّتين',
      body:
          'بعد [[nach]] و[[laut]] يكفي المضارع العادي، ولا نضيف Konjunktiv '
          'I ولا [[sagt]]:',
      phrases: [Phrase('Laut Weber steigt die Zahl.', 'حسب فيبر يرتفع العدد.')],
    ),
    ExplanationSection(
      title: 'الاختصارات',
      body:
          '[[vgl.]] قارن · [[ebd.]] المرجع نفسه · [[et al.]] وآخرون · '
          '[[zit. n.]] نقلاً عن:',
      phrases: [Phrase('vgl. Meier 2020, S. 12', 'قارن: ماير 2020، ص 12')],
    ),
    ExplanationSection(
      title: 'اقتباس أم سرقة؟',
      body:
          'كل فكرة من غيرنا تحتاج إلى مصدر، حتى لو غيّرنا الكلمات. '
          'المعلومات العامّة لا تحتاج إلى مصدر:',
      phrases: [
        Phrase(
          'Wer ohne Quelle abschreibt, begeht ein Plagiat.',
          'من ينقل بلا مصدر يرتكب سرقة علمية.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Weber betont, die Frage sei offen.',
      'يؤكّد فيبر أنّ السؤال مفتوح.',
    ),
    Phrase(
      'Die Zahl ist gut belegt (vgl. Kern 2018).',
      'العدد موثّق جيّداً (قارن: كيرن 2018).',
    ),
    Phrase(
      'Das Zitat steht ebd. auf Seite 14.',
      'الاقتباس في المرجع نفسه، صفحة 14.',
    ),
    Phrase(
      'Laut dieser Studie schlafen Kinder zu wenig.',
      'حسب هذه الدراسة ينام الأطفال أقلّ من اللازم.',
    ),
    Phrase(
      'Eigene Worte sind oft besser als ein langes Zitat.',
      'كثيراً ما تكون كلماتنا أفضل من اقتباس طويل.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Kern schreibt, die Methode ___ veraltet.',
      translation: 'يكتب كيرن أنّ الطريقة قديمة.',
      answer: 'sei',
      distractors: ['seien', 'sein'],
      explanation: 'كلام غير مباشر: Konjunktiv I من [[sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني الاختصار [[vgl.]]؟',
      answer: 'قارن',
      distractors: ['وآخرون', 'المرجع نفسه'],
      explanation: 'المعنى نفسه: [[vgl.]] = [[vergleiche]].',
    ),
    FillBlankExercise(
      sentence: '___ einer neuen Studie trinken wir zu wenig.',
      translation: 'حسب دراسة جديدة نشرب أقلّ من اللازم.',
      answer: 'Laut',
      distractors: ['Durch', 'Wegen'],
      explanation: '[[laut]] يعطي المصدر.',
    ),
    WordOrderExercise(
      sentence: 'Weber meint, das Problem sei gelöst.',
      translation: 'يرى فيبر أنّ المشكلة قد حُلّت.',
      explanation: 'بلا [[dass]] يبقى الفعل ثانياً: [[sei]].',
    ),
    TypingExercise(
      prompt: 'اكتب الاختصار الذي يعني «وآخرون» (بلا نقطة): [[Müller et ___.]]',
      answer: 'al',
      explanation: '[[et al.]] من اللاتينية: وآخرون.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Nach Meier ist die These falsch.',
      distractors: [
        'Nach Meier sagt, die These ist falsch.',
        'Nach Meier er meint, die These sei falsch.',
      ],
      optionsAreGerman: true,
      topic: 'ways',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني الاختصار [[ebd.]]؟',
      answer: 'المرجع نفسه',
      distractors: ['قارن', 'نقلاً عن'],
      topic: 'abbr',
    ),
    FillBlankExercise(
      sentence: 'Die Autorin sagt, sie ___ keine Zeit.',
      translation: 'تقول الكاتبة إنّها ليس لديها وقت.',
      answer: 'habe',
      distractors: ['haben', 'hätten'],
      topic: 'indirect',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حالة سرقة علمية؟',
      answer: 'نقل فكرة بكلمات أخرى بلا مصدر',
      distractors: ['اقتباس مع المصدر', 'ذكر معلومة عامّة'],
      topic: 'plag',
    ),
    WordOrderExercise(
      sentence: 'Kern behauptet, die Zahl sinke.',
      translation: 'يدّعي كيرن أنّ العدد ينخفض.',
      topic: 'indirect',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة اقتباس حرفي؟',
      answer: 'Kern schreibt: „Es fehlt an Daten.“',
      distractors: [
        'Laut Kern fehlt es an Daten.',
        'Kern meint, es fehle an Daten.',
      ],
      optionsAreGerman: true,
      topic: 'ways',
      explanation: 'علامتا الاقتباس تدلّان على الكلمات نفسها.',
    ),
    FillBlankExercise(
      sentence: '___ Kern (2018) fehlt es an Daten.',
      translation: 'حسب كيرن (2018) تنقص البيانات.',
      answer: 'Nach',
      distractors: ['Bei der', 'Von der'],
      topic: 'ways',
      explanation: '[[nach]] + الاسم + المضارع العادي.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تكرّر الإحالة بلا داعٍ؟',
      answer: 'Laut Weber sagt er, die Zahl steige.',
      distractors: [
        'Laut Weber steigt die Zahl.',
        'Weber sagt, die Zahl steige.',
      ],
      optionsAreGerman: true,
      topic: 'ways',
      explanation: '[[laut]] تكفي وحدها.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني الاختصار [[zit. n.]]؟',
      answer: 'نقلاً عن',
      distractors: ['صفحة', 'قارن'],
      topic: 'abbr',
      explanation: '[[zitiert nach]]: أخذنا الاقتباس من كتاب آخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني الاختصار [[et al.]]؟',
      german: 'Kern et al. 2018',
      answer: 'كيرن ومؤلّفون آخرون',
      distractors: ['كيرن وحده', 'كيرن الابن'],
      topic: 'abbr',
      explanation: 'عندما يكون للكتاب عدّة مؤلّفين.',
    ),
    TypingExercise(
      prompt:
          'اكتب الاختصار الذي يعني «قارن» (بلا نقطة): [[(___. Meier 2020)]]',
      answer: 'vgl',
      topic: 'abbr',
      explanation: 'المعنى نفسه: [[vgl.]] = [[vergleiche]].',
    ),
    FillBlankExercise(
      sentence: 'Meier schreibt, die Kinder ___ mehr Ruhe.',
      translation: 'يكتب ماير أنّ الأطفال يحتاجون إلى هدوء أكثر.',
      answer: 'bräuchten',
      distractors: ['brauche', 'bräuchte'],
      topic: 'indirect',
      explanation: 'الجمع في Konjunktiv I مثل المضارع، فنستعمل Konjunktiv II.',
    ),
    FillBlankExercise(
      sentence: 'Der Forscher sagt, er ___ nichts davon.',
      translation: 'يقول الباحث إنّه لا يعرف شيئاً عن ذلك.',
      answer: 'wisse',
      distractors: ['wissen', 'weißt'],
      topic: 'indirect',
      explanation: 'Konjunktiv I من [[wissen]]: [[er wisse]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بـKonjunktiv I من [[können]]: [[Sie meint, man ___ das '
          'nicht vergleichen.]]',
      answer: 'könne',
      topic: 'indirect',
      explanation: 'المعنى نفسه: [[man könne]]: Konjunktiv I.',
    ),
    MultipleChoiceExercise(
      prompt: 'متى لا نحتاج إلى مصدر؟',
      answer: 'عند معلومة يعرفها الجميع',
      distractors: ['عند فكرة من كتاب', 'عند رقم من دراسة'],
      topic: 'plag',
      explanation: 'مثل: برلين عاصمة ألمانيا.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نفعل بعد إعادة الصياغة؟',
      answer: 'نذكر المصدر أيضاً',
      distractors: ['لا نذكر شيئاً', 'نضع علامتي اقتباس دائماً'],
      topic: 'plag',
      explanation: 'الفكرة ما زالت ملك صاحبها.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نجد كل المراجع؟',
      answer: 'في قائمة المراجع في آخر البحث',
      distractors: ['في العنوان', 'في المقدّمة فقط'],
      topic: 'plag',
      explanation: '[[das Literaturverzeichnis]] في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Er hat ganze Seiten ohne Quelle abgeschrieben.',
      alsoCorrect: ['Er hat ohne Quelle ganze Seiten abgeschrieben.'],
      translation: 'نقل صفحات كاملة بلا مصدر.',
      topic: 'plag',
      explanation: 'النقل بلا مصدر سرقة علمية.',
    ),
    WordOrderExercise(
      sentence: 'Laut Kern fehlt es an Geld.',
      translation: 'حسب كيرن ينقص المال.',
      topic: 'ways',
      explanation: 'بعد [[laut]] والاسم يأتي الفعل مباشرة.',
    ),
    FillBlankExercise(
      sentence: 'Das Zitat ist im ___ falsch, ein Wort fehlt.',
      translation: 'الاقتباس خاطئ في نصّه، كلمة ناقصة.',
      answer: 'Wortlaut',
      distractors: ['Wortschatz', 'Wortspiel'],
      topic: 'ways',
      explanation: 'الاقتباس الحرفي يحفظ النصّ كلمة كلمة.',
    ),
  ],
  words: c1QuotingSourcesWords,
);
