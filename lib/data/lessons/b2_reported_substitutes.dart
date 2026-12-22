import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_reported_substitutes.dart';

const b2ReportedSubstitutes = Lesson(
  id: 'b2-14-reported-substitutes',
  levelCode: 'B2',
  title: 'متى نستعمل Konjunktiv II في نقل الكلام؟',
  titleGerman: 'Ersatzformen in der indirekten Rede',
  sections: [
    ExplanationSection(
      title: 'المشكلة: صيغتان متشابهتان',
      body:
          'في الجمع يتشابه Konjunktiv I مع المضارع: [[sie haben]] و[[sie '
          'haben]]. لا نعرف هل هو كلام منقول. لذلك نستعمل Konjunktiv II.',
      phrases: [
        Phrase(
          'Sie sagen, sie hätten keine Zeit.',
          'يقولون إنّه ليس عندهم وقت.',
        ),
        Phrase(
          'Die Nachbarn sagen, sie müssten bald umziehen.',
          'يقول الجيران إنّ عليهم الانتقال قريباً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'مع بقيّة الأفعال: würden',
      body: 'مع الأفعال العادية نستعمل [[würden]] + مصدر:',
      phrases: [
        Phrase(
          'Sie sagen, sie würden morgen kommen.',
          'يقولون إنّهم سيأتون غداً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'متى يبقى Konjunktiv I؟',
      body:
          'إذا كانت صيغته مختلفة عن المضارع تبقى: [[er habe]] · [[sie '
          'komme]] · [[sie seien]].\n'
          'وصيغة [[sein]] واضحة دائماً، فنقول [[sie seien]].',
      phrases: [
        Phrase(
          'Er sagt, er habe Zeit. Sie sagen, sie hätten Zeit.',
          'يقول إنّ عنده وقتاً. يقولون إنّ عندهم وقتاً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'في الماضي وفي الكلام اليومي',
      body:
          'في الماضي مع الجمع: [[sie hätten gesagt]] لأفعال [[haben]]، '
          'و[[sie seien gegangen]] لأفعال [[sein]].\n'
          'في الكلام اليومي يكفي المضارع مع [[dass]]:',
      phrases: [
        Phrase(
          'Die Leute sagen, sie hätten nichts gehört.',
          'يقول الناس إنّهم لم يسمعوا شيئاً.',
        ),
        Phrase(
          'Lisa hat gesagt, dass sie heute nicht kommt.',
          'قالت ليزا إنّها لن تأتي اليوم.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Kollegen behaupten, sie wüssten nichts davon.',
      'يزعم الزملاء أنّهم لا يعرفون شيئاً عن ذلك.',
    ),
    Phrase(
      'Meine Eltern sagen, sie würden uns im Sommer besuchen.',
      'يقول والداي إنّهما سيزوراننا في الصيف.',
    ),
    Phrase(
      'Die Schüler sagten, sie hätten die Aufgabe nicht verstanden.',
      'قال التلاميذ إنّهم لم يفهموا التمرين.',
    ),
    Phrase(
      'Viele Bürger meinen, die Politiker seien zu weit weg.',
      'يرى كثير من المواطنين أنّ السياسيين بعيدون جداً عنهم.',
    ),
    Phrase(
      'Er schreibt, seine Freunde könnten ihm helfen.',
      'يكتب أنّ أصدقاءه يستطيعون مساعدته.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'الجملة كلام منقول. أي صيغة مناسبة؟',
      german: 'Die Eltern sagen, sie ___ kein Auto.',
      answer: 'hätten',
      distractors: ['hättet', 'habe'],
      optionsAreGerman: true,
      explanation:
          '[[sie haben]] تشبه المضارع، فنستعمل Konjunktiv II: [[hätten]].',
    ),
    FillBlankExercise(
      sentence: 'Die Gäste sagen, sie ___ morgen abreisen.',
      translation: 'يقول الضيوف إنّهم سيرحلون غداً.',
      answer: 'würden',
      distractors: ['wären', 'hätten'],
      explanation: 'مع الفعل العادي نستعمل [[würden]] + مصدر.',
    ),
    FillBlankExercise(
      sentence: 'Der Mann sagt, seine Kinder ___ krank.',
      translation: 'يقول الرجل إنّ أطفاله مرضى.',
      answer: 'seien',
      distractors: ['sei', 'hätten'],
      explanation: '[[seien]] واضحة ولا تشبه المضارع، فتبقى Konjunktiv I.',
    ),
    WordOrderExercise(
      sentence: 'Sie sagen, sie hätten kein Geld.',
      translation: 'يقولون إنّه لا مال عندهم.',
      explanation: '[[hätten]] في المكان الثاني بعد [[sie]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بـKonjunktiv II: [[Die Zeugen sagen, sie ___ nichts '
          'gesehen.]] (haben)',
      answer: 'hätten',
      explanation: 'الجمع في الماضي: [[hätten]] + Partizip II.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Nachbarn sagen, sie ___ einen neuen Hund.',
      translation: 'يقول الجيران إنّ عندهم كلباً جديداً.',
      answer: 'hätten',
      distractors: ['habe', 'seien'],
      topic: 'haetten',
    ),
    FillBlankExercise(
      sentence: 'Die Studenten sagen, sie ___ später Medizin studieren.',
      translation: 'يقول الطلّاب إنّهم سيدرسون الطبّ لاحقاً.',
      answer: 'würden',
      distractors: ['wären', 'hätten'],
      topic: 'wuerden',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نقول [[sie hätten]] في هذا الكلام المنقول؟',
      german: 'Sie sagen, sie hätten Angst.',
      answer: 'لأنّ صيغة Konjunktiv I تشبه المضارع',
      distractors: ['لأنّ الجملة أمنية', 'لأنّ الجملة في الماضي'],
      topic: 'why',
    ),
    FillBlankExercise(
      sentence: 'Der Arzt sagt, er ___ heute keine Sprechstunde.',
      translation: 'يقول الطبيب إنّه لا يستقبل المرضى اليوم.',
      answer: 'habe',
      distractors: ['haben', 'hätten'],
      topic: 'keep',
    ),
    WordOrderExercise(
      sentence: 'Sie sagen, sie seien schon zu Hause.',
      translation: 'يقولون إنّهم وصلوا إلى البيت.',
      topic: 'keep',
    ),
  ],
  support: [
    TypingExercise(
      prompt:
          'أكمل بـKonjunktiv II: [[Meine Freunde sagen, sie ___ Hunger.]] '
          '(haben)',
      answer: 'hätten',
      topic: 'haetten',
      explanation: '[[haben]] في الجمع تصير [[hätten]].',
    ),
    FillBlankExercise(
      sentence: 'Die Lehrer sagen, sie ___ die Hefte schon korrigiert.',
      translation: 'يقول المعلّمون إنّهم صحّحوا الدفاتر.',
      answer: 'hätten',
      distractors: ['habe', 'seien'],
      topic: 'haetten',
      explanation: 'ماضٍ مع [[haben]] في الجمع: [[hätten korrigiert]].',
    ),
    WordOrderExercise(
      sentence: 'Sie sagen, sie hätten lange gewartet.',
      translation: 'يقولون إنّهم انتظروا طويلاً.',
      topic: 'haetten',
      explanation: '[[hätten]] ثانياً، وPartizip II في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie sagen, sie hätten alles gegessen.',
      distractors: [
        'Sie sagen, sie wären alles gegessen.',
        'Sie sagen, sie hätten alles essen.',
      ],
      optionsAreGerman: true,
      topic: 'haetten',
      explanation: '[[essen]] مع [[haben]]: [[hätten gegessen]].',
    ),
    FillBlankExercise(
      sentence: 'Die Leute sagen, sie ___ gern hier leben.',
      translation: 'يقول الناس إنّهم يعيشون هنا بسرور.',
      answer: 'würden',
      distractors: ['seien', 'hätten'],
      topic: 'wuerden',
      explanation: 'بعدها مصدر [[leben]]: [[würden]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Sie sagen, sie ___ nächste Woche anrufen.]] (werden, '
          'Konjunktiv II)',
      answer: 'würden',
      topic: 'wuerden',
      explanation: '[[würden]] + المصدر [[anrufen]].',
    ),
    WordOrderExercise(
      sentence: 'Sie sagen, sie würden uns helfen.',
      translation: 'يقولون إنّهم سيساعدوننا.',
      topic: 'wuerden',
      explanation: '[[würden]] في المكان الثاني، والمصدر في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي صيغة نتجنّبها في الكلام المنقول الرسمي؟',
      answer: 'sie haben',
      distractors: ['sie hätten', 'sie seien'],
      optionsAreGerman: true,
      topic: 'why',
      explanation: '[[sie haben]] تشبه المضارع، فلا يظهر أنّه كلام منقول.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي صيغة من Konjunktiv I تشبه المضارع تماماً؟',
      answer: 'sie kommen',
      distractors: ['er komme', 'sie seien'],
      optionsAreGerman: true,
      topic: 'why',
      explanation:
          '[[sie kommen]] هي نفسها في المضارع، أمّا [[er kommt]] فتصير '
          '[[er komme]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يكفي المضارع مع [[dass]] لنقل الكلام؟',
      answer: 'في الحديث اليومي',
      distractors: ['في نشرة الأخبار', 'في تقرير المحكمة'],
      topic: 'why',
      explanation: 'الكلام اليومي أبسط: [[Sie sagt, dass sie kommt.]]',
    ),
    FillBlankExercise(
      sentence: 'Die Chefin sagt, sie ___ heute länger.',
      translation: 'تقول المديرة إنّها تعمل اليوم وقتاً أطول.',
      answer: 'arbeite',
      distractors: ['arbeiten', 'arbeitest'],
      topic: 'keep',
      explanation:
          '[[sie arbeite]] مختلفة عن [[sie arbeitet]]، فتبقى Konjunktiv I.',
    ),
    FillBlankExercise(
      sentence: 'Der Reporter schreibt, die Straßen ___ leer.',
      translation: 'يكتب المراسل أنّ الشوارع خالية.',
      answer: 'seien',
      distractors: ['sei', 'hätten'],
      topic: 'keep',
      explanation: '[[seien]] صيغة واضحة للجمع.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er sagt, er komme später.',
      distractors: ['Er sagt, er kommen später.', 'Er sagt, er kämen später.'],
      optionsAreGerman: true,
      topic: 'keep',
      explanation: 'مع [[er]] صيغة Konjunktiv I واضحة: [[komme]].',
    ),
    TypingExercise(
      prompt: 'أكمل بـKonjunktiv I: [[Er sagt, er ___ kein Handy.]] (haben)',
      answer: 'habe',
      topic: 'keep',
      explanation: '[[er habe]] مختلفة عن [[er hat]]، فتبقى.',
    ),
    WordOrderExercise(
      sentence: 'Er sagt, seine Eltern seien im Urlaub.',
      translation: 'يقول إنّ والديه في إجازة.',
      topic: 'keep',
      explanation: '[[seine Eltern]] جمع: [[seien]].',
    ),
  ],
  words: b2ReportedSubstitutesWords,
);
