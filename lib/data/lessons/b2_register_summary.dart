import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_register_summary.dart';

const b2RegisterSummary = Lesson(
  id: 'b2-55-register-summary',
  levelCode: 'B2',
  title: 'الأسلوب والتلخيص ومراجعة المستوى',
  titleGerman: 'Stilebenen und Zusammenfassung',
  sections: [
    ExplanationSection(
      title: 'معنى واحد وأساليب مختلفة',
      body: 'نختار الكلمة حسب الموقف: محكيّ ← عادي ← رسمي:',
      phrases: [
        Phrase(
          'kriegen → bekommen → erhalten',
          'يحصل على (محكيّ ← عادي ← رسمي)',
        ),
        Phrase('Ich hab dein Paket gekriegt.', 'وصلني طردك. (محكيّ)'),
        Phrase('Wir haben Ihr Schreiben erhalten.', 'تلقّينا رسالتكم. (رسمي)'),
      ],
    ),
    ExplanationSection(
      title: 'التلخيص',
      body: 'في المضارع (Präsens)، وبكلماتنا نحن، وبلا رأي ولا تفاصيل صغيرة:',
      phrases: [
        Phrase(
          'Der Text handelt von der Arbeit in der Zukunft.',
          'يدور النص حول العمل في المستقبل.',
        ),
        Phrase(
          'Der Autor vertritt die Meinung, dass wir weniger arbeiten '
              'sollten.',
          'يرى الكاتب أنّ علينا أن نعمل أقلّ.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'Verbalstil وNominalstil',
      body:
          'الجملة مع الفعل أسهل للكلام، والأسلوب الاسمي للنصوص الرسمية '
          '(الوحدة 5):',
      phrases: [
        Phrase(
          'Weil es stark regnete, fiel der Kurs aus.',
          'أُلغيت الدورة لأنّ المطر نزل بشدّة.',
        ),
        Phrase(
          'Wegen starken Regens fiel der Kurs aus.',
          'أُلغيت الدورة بسبب المطر الشديد.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'مراجعة المستوى',
      body: 'نفس المعنى بصيغ تعلّمناها في B2:',
      phrases: [
        Phrase(
          'Man kann das leicht erklären. = Das ist leicht zu erklären. = '
              'Das lässt sich leicht erklären.',
          'يمكن شرح ذلك بسهولة.',
        ),
        Phrase(
          'Er soll krank sein. = Man sagt, er sei krank.',
          'يُقال إنّه مريض.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Im ersten Abschnitt beschreibt die Autorin ihre Schulzeit.',
      'تصف الكاتبة في الفقرة الأولى أيام دراستها.',
    ),
    Phrase(
      'Abschließend betont er die Bedeutung der Weiterbildung.',
      'في الختام يؤكّد أهمّية التعلّم المستمرّ.',
    ),
    Phrase(
      'Der Artikel befasst sich mit dem lebenslangen Lernen.',
      'يتناول المقال التعلّم مدى الحياة.',
    ),
    Phrase(
      'Könnten Sie mir bitte Auskunft geben? (formell)',
      'هل يمكنكم أن تعطوني معلومات من فضلكم؟ (رسمي)',
    ),
    Phrase(
      'Sag mal, weißt du das? (umgangssprachlich)',
      'قل لي، هل تعرف ذلك؟ (محكيّ)',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما الكلمة الأكثر رسمية؟',
      answer: 'erhalten',
      distractors: ['kriegen', 'bekommen'],
      optionsAreGerman: true,
      explanation:
          'الترتيب: [[kriegen]] محكيّ، [[bekommen]] عادي، [[erhalten]] '
          'رسمي.',
    ),
    FillBlankExercise(
      sentence: 'Der Text ___ von einer Reise nach Island.',
      translation: 'يدور النص حول رحلة إلى آيسلندا.',
      answer: 'handelt',
      distractors: ['geht', 'zeigt'],
      explanation: 'لبداية التلخيص: [[handeln von]] + Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة مناسبة للتلخيص؟',
      answer: 'Der Autor beschreibt das Leben im Dorf.',
      distractors: [
        'Ich finde das Dorf langweilig.',
        'Der Autor beschrieb mir gestern das Dorf.',
      ],
      optionsAreGerman: true,
      explanation: 'التلخيص في المضارع وبلا رأي.',
    ),
    WordOrderExercise(
      sentence: 'Die Autorin vertritt eine klare Meinung.',
      translation: 'للكاتبة رأي واضح.',
      explanation:
          'مع [[die Meinung]] نستعمل الفعل [[vertreten]] (يتبنّى رأياً)، وهو '
          'غير منفصل: [[er vertritt die Meinung, dass …]]',
    ),
    TypingExercise(
      prompt:
          'حوّل إلى أسلوب اسمي: [[Weil sie krank ist, … → ___ ihrer '
          'Krankheit …]]',
      answer: 'Wegen',
      explanation: 'التحويل: [[weil → wegen]] + Genitiv.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما الكلمة المحكية؟',
      answer: 'kriegen',
      distractors: ['erhalten', 'empfangen'],
      optionsAreGerman: true,
      topic: 'register',
    ),
    FillBlankExercise(
      sentence: 'Der Artikel handelt ___ der Erziehung.',
      translation: 'يدور المقال حول التربية.',
      answer: 'von',
      distractors: ['über', 'mit'],
      topic: 'summary',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي لا نكتبه في التلخيص؟',
      answer: 'رأينا الشخصي',
      distractors: ['الفكرة الأساسية', 'موضوع النص'],
      topic: 'summary',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى Nominalstil:',
      german: 'nachdem er angekommen war',
      answer: 'nach seiner Ankunft',
      distractors: ['vor seiner Ankunft', 'nach er Ankunft'],
      optionsAreGerman: true,
      topic: 'style',
    ),
    FillBlankExercise(
      sentence: 'Das Problem lässt sich leicht ___.',
      translation: 'يمكن حلّ المشكلة بسهولة.',
      answer: 'lösen',
      distractors: ['zu lösen', 'gelöst'],
      topic: 'review',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما الكلمة الأكثر رسمية؟',
      answer: 'beginnen',
      distractors: ['loslegen', 'losgehen'],
      optionsAreGerman: true,
      topic: 'register',
      explanation: '[[loslegen]] و[[losgehen]] من الكلام اليومي.',
    ),
    MultipleChoiceExercise(
      prompt: 'لمن نكتب هذه الجملة؟',
      german: 'Hiermit teile ich Ihnen mit, dass ich umziehe.',
      answer: 'لدائرة أو شركة',
      distractors: ['لصديق', 'لأخ صغير'],
      topic: 'register',
      explanation: '[[hiermit]] و[[mitteilen]] من الأسلوب الرسمي.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب محكيّ:',
      german: 'Ich habe Ihre Nachricht erhalten.',
      answer: 'Ich hab deine Nachricht gekriegt.',
      distractors: [
        'Ihr Schreiben ist bei mir eingegangen.',
        'Der Erhalt Ihrer Nachricht wird bestätigt.',
      ],
      optionsAreGerman: true,
      topic: 'register',
      explanation: '[[kriegen]] و[[du]] من الكلام اليومي.',
    ),
    TypingExercise(
      prompt:
          'اكتب الفعل العادي (لا المحكيّ ولا الرسمي): [[kriegen / ___ / '
          'erhalten]]',
      answer: 'bekommen',
      topic: 'register',
      explanation: 'الكلمة المناسبة لكل موقف: [[bekommen]].',
    ),
    WordOrderExercise(
      sentence: 'Der Text handelt von einem alten Lehrer.',
      translation: 'يدور النص حول معلّم مسنّ.',
      topic: 'summary',
      explanation:
          'المعنى نفسه: [[handeln von]] + Dativ: [[einem alten Lehrer]].',
    ),
    MultipleChoiceExercise(
      prompt: 'في أي زمن نكتب التلخيص؟',
      answer: 'Präsens',
      distractors: ['Präteritum', 'Futur II'],
      optionsAreGerman: true,
      topic: 'summary',
      explanation: 'نكتب التلخيص في المضارع حتى لو كان النص في الماضي.',
    ),
    FillBlankExercise(
      sentence: 'Der Autor ___ die Meinung, dass Lesen klug macht.',
      translation: 'يرى الكاتب أنّ القراءة تجعل المرء ذكيّاً.',
      answer: 'vertritt',
      distractors: ['vertreibt', 'betritt'],
      topic: 'summary',
      explanation:
          'مع [[die Meinung]] نستعمل الفعل [[vertreten]] (يتبنّى رأياً)، وهو '
          'غير منفصل: [[er vertritt die Meinung, dass …]]',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جر: [[Der Bericht handelt ___ einem Unfall.]]',
      answer: 'von',
      topic: 'summary',
      explanation: 'الفعل مع حرف الجر: [[handeln von]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة من Nominalstil؟',
      answer: 'Trotz seiner Müdigkeit las er weiter.',
      distractors: [
        'Obwohl er müde war, las er weiter.',
        'Er war müde, aber er las weiter.',
      ],
      optionsAreGerman: true,
      topic: 'style',
      explanation: 'المعنى في اسم مع حرف جر، لا في جملة فرعية.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى Verbalstil:',
      german: 'bei schlechtem Wetter',
      answer: 'wenn das Wetter schlecht ist',
      distractors: [
        'obwohl das Wetter schlecht ist',
        'bevor das Wetter schlecht ist',
      ],
      optionsAreGerman: true,
      topic: 'style',
      explanation: 'التحويل: [[bei → wenn]].',
    ),
    FillBlankExercise(
      sentence: 'Wir helfen, weil wir Freunde sind. → Wir helfen aus ___.',
      translation: 'نساعد بدافع الصداقة.',
      answer: 'Freundschaft',
      distractors: ['Freunde', 'freundlich'],
      topic: 'style',
      explanation: 'السبب الإرادي مع اسم: [[aus Freundschaft]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Er soll im Ausland leben.',
      answer: 'Man sagt, dass er im Ausland lebt.',
      distractors: ['Er muss ins Ausland gehen.', 'Er will ins Ausland gehen.'],
      optionsAreGerman: true,
      topic: 'review',
      explanation: '[[sollen]] لنقل ما يُقال (الدرس 16).',
    ),
    FillBlankExercise(
      sentence: 'Die Regeln ___ zu beachten.',
      translation: 'يجب مراعاة القواعد.',
      answer: 'sind',
      distractors: ['haben', 'werden'],
      topic: 'review',
      explanation: '[[sein + zu]] لمعنى Passiv مع الوجوب (الدرس 7).',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'das von ihr gemalte Bild',
      answer: 'das Bild, das sie gemalt hat',
      distractors: [
        'das Bild, das sie malen wird',
        'das Bild, auf dem sie ist',
      ],
      optionsAreGerman: true,
      topic: 'review',
      explanation: 'Partizip II كصفة موسّعة (الدرس 27).',
    ),
    FillBlankExercise(
      sentence: 'Er tut so, als ob er alles ___.',
      translation: 'يتظاهر بأنّه يعرف كل شيء.',
      answer: 'wüsste',
      distractors: ['gewusst', 'wissen'],
      topic: 'review',
      explanation: '[[als ob]] مع Konjunktiv II (الدرس 19).',
    ),
  ],
  words: b2RegisterSummaryWords,
);
