import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_noun_verb_two.dart';

const b2NounVerbTwo = Lesson(
  id: 'b2-25-noun-verb-two',
  levelCode: 'B2',
  title: 'أسماء مع أفعال ثابتة (2)',
  titleGerman: 'Nomen-Verb-Verbindungen II',
  sections: [
    ExplanationSection(
      title: 'المعنى في الاسم',
      body:
          'في هذه التعابير يحمل الاسم المعنى، والفعل له وظيفة القواعد فقط. '
          'نحفظ التعبير كوحدة واحدة:',
      phrases: [
        Phrase('Wir treffen heute eine Entscheidung.', 'نتّخذ قراراً اليوم.'),
        Phrase('Sie übte Kritik an dem Plan.', 'انتقدت الخطّة.'),
      ],
    ),
    ExplanationSection(
      title: 'مع حرف جر',
      body: 'الاسم هنا بلا أداة أو مع حرف جر مدمج مثل [[zur]]:',
      phrases: [
        Phrase(
          'Das Gesetz tritt im Januar in Kraft.',
          'يدخل القانون حيّز التنفيذ في يناير.',
        ),
        Phrase('Er brachte das Problem zur Sprache.', 'طرح المشكلة للنقاش.'),
        Phrase(
          'Wir ziehen einen Umzug in Betracht.',
          'نفكّر في الانتقال كخيار ممكن.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'معنى مبني للمجهول',
      body: 'بعض التعابير لها معنى Passiv:',
      phrases: [
        Phrase(
          'Seine Arbeit fand Anerkennung. = Seine Arbeit wurde anerkannt.',
          'نال عمله التقدير.',
        ),
        Phrase('Sie steht unter Druck.', 'هي تحت ضغط.'),
      ],
    ),
    ExplanationSection(
      title: 'أين مكان الاسم؟',
      body:
          'الاسم يبقى قرب آخر الجملة، مثل جزء من الفعل. و[[nicht]] تأتي '
          'قبل حرف الجر:',
      phrases: [
        Phrase(
          'Das neue Gesetz ist noch nicht in Kraft getreten.',
          'لم يدخل القانون الجديد حيّز التنفيذ بعد.',
        ),
        Phrase(
          'Sie hat das Thema nicht zur Sprache gebracht.',
          'لم تطرح الموضوع.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Regierung muss schnell Maßnahmen ergreifen.',
      'على الحكومة أن تتّخذ إجراءات بسرعة.',
    ),
    Phrase(
      'Der Streik hatte lange Wartezeiten zur Folge.',
      'أدّى الإضراب إلى أوقات انتظار طويلة.',
    ),
    Phrase(
      'Ich nehme Bezug auf Ihr Schreiben vom 3. Mai.',
      'أشير إلى رسالتكم بتاريخ 3 مايو.',
    ),
    Phrase('Schenken Sie ihm Ihr Vertrauen!', 'امنحوه ثقتكم!'),
    Phrase('Wir bringen die Arbeit heute noch zu Ende.', 'ننهي العمل اليوم.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wann ___ das neue Gesetz in Kraft?',
      translation: 'متى يدخل القانون الجديد حيّز التنفيذ؟',
      answer: 'tritt',
      distractors: ['kommt', 'geht'],
      explanation:
          'نقول عن القانون إنّه «يدخل» في التنفيذ، فالفعل هو [[treten]]، ومع '
          '[[das Gesetz]] يصير [[tritt]]: [[in Kraft treten]].',
    ),
    FillBlankExercise(
      sentence: 'Wir müssen endlich eine Entscheidung ___.',
      translation: 'يجب أن نتّخذ قراراً أخيراً.',
      answer: 'treffen',
      distractors: ['machen', 'nehmen'],
      explanation: 'في الألمانية: [[eine Entscheidung treffen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Sie übte Kritik an seinem Verhalten.',
      answer: 'Sie kritisierte sein Verhalten.',
      distractors: ['Sie lobte sein Verhalten.', 'Sie übte sein Verhalten.'],
      optionsAreGerman: true,
      explanation: 'المعنى نفسه: [[Kritik üben an]] = [[kritisieren]].',
    ),
    WordOrderExercise(
      sentence: 'Seine Idee fand sofort große Anerkennung.',
      translation: 'نالت فكرته تقديراً كبيراً فوراً.',
      explanation:
          '[[fand]] في المكان الثاني، والاسم [[Anerkennung]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بالاسم: [[Der Fehler hatte einen Unfall zur ___.]] (أدّى '
          'إلى)',
      answer: 'Folge',
      explanation:
          '[[die Folge]] هي النتيجة. [[zu + der = zur]]، والفعل [[haben]]: '
          'السبب [[hat]] شيئاً «كنتيجة»: [[zur Folge haben]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Stadt muss Maßnahmen ___.',
      translation: 'على المدينة أن تتّخذ إجراءات.',
      answer: 'ergreifen',
      distractors: ['fangen', 'bringen'],
      topic: 'verb',
    ),
    FillBlankExercise(
      sentence: 'Bei der Sitzung brachte er das Thema zur ___.',
      translation: 'طرح الموضوع في الاجتماع.',
      answer: 'Sprache',
      distractors: ['Rede', 'Wort'],
      topic: 'noun',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Der Vorschlag fand Anerkennung.',
      answer: 'Der Vorschlag wurde anerkannt.',
      distractors: [
        'Der Vorschlag wurde vergessen.',
        'Der Vorschlag erkannte etwas an.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
    ),
    WordOrderExercise(
      sentence: 'Er hat die Arbeit zu Ende gebracht.',
      translation: 'أنهى العمل.',
      topic: 'order',
    ),
    FillBlankExercise(
      sentence: 'Wir ziehen auch diese Möglichkeit in ___.',
      translation: 'ننظر في هذا الخيار أيضاً.',
      answer: 'Betracht',
      distractors: ['Kraft', 'Folge'],
      topic: 'noun',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Er ___ Kritik an der Regierung.',
      translation: 'ينتقد الحكومة.',
      answer: 'übt',
      distractors: ['tut', 'gibt'],
      topic: 'verb',
      explanation:
          'الاسم [[die Kritik]] يرافقه الفعل [[üben]]، لا [[machen]]، ومن '
          'ننتقده يأتي بعد [[an]] + Dativ: [[Kritik üben an]].',
    ),
    FillBlankExercise(
      sentence: 'Mit diesem Brief ___ ich Bezug auf Ihre Anzeige.',
      translation: 'أشير في هذه الرسالة إلى إعلانكم.',
      answer: 'nehme',
      distractors: ['mache', 'habe'],
      topic: 'verb',
      explanation:
          '[[Bezug nehmen auf]] + Akkusativ تعني «يشير إلى». الفعل [[nehmen]] '
          'يتصرّف، والاسم [[Bezug]] بلا أداة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بالفعل في المصدر: [[jemandem Vertrauen ___]] (الفعل الذي '
          'نستعمله مع الهدايا)',
      answer: 'schenken',
      topic: 'verb',
      explanation:
          'الثقة شيء «نهديه» لشخص، فالفعل هو [[schenken]]، والشخص في Dativ: '
          '[[jemandem Vertrauen schenken]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي فعل مناسب؟',
      german: 'Alle Mitarbeiter ___ unter Druck.',
      answer: 'stehen',
      distractors: ['sitzen', 'liegen'],
      optionsAreGerman: true,
      topic: 'verb',
      explanation: 'التعبير: [[unter Druck stehen]].',
    ),
    FillBlankExercise(
      sentence: 'Das Gesetz tritt morgen in ___.',
      translation: 'يدخل القانون حيّز التنفيذ غداً.',
      answer: 'Kraft',
      distractors: ['Betracht', 'Sprache'],
      topic: 'noun',
      explanation: '[[in Kraft treten]]: يبدأ تطبيقه.',
    ),
    FillBlankExercise(
      sentence: 'Die Krise hatte viele Probleme zur ___.',
      translation: 'أدّت الأزمة إلى مشاكل كثيرة.',
      answer: 'Folge',
      distractors: ['Sprache', 'Kraft'],
      topic: 'noun',
      explanation: '[[zur Folge haben]]: يؤدّي إلى.',
    ),
    TypingExercise(
      prompt: 'أكمل بالاسم: [[Sie bringt jede Arbeit zu ___.]] (تنهيها)',
      answer: 'Ende',
      topic: 'noun',
      explanation: 'المعنى نفسه: [[zu Ende bringen]] = [[beenden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Wir trafen gestern eine Entscheidung.',
      answer: 'Wir entschieden uns gestern.',
      distractors: [
        'Wir unterschieden uns gestern.',
        'Wir trafen uns gestern.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation:
          'المعنى نفسه: [[eine Entscheidung treffen]] = [[sich '
          'entscheiden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Das hat Kosten zur Folge.',
      answer: 'Das führt zu Kosten.',
      distractors: ['Das spart Kosten.', 'Das folgt den Kosten.'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'المعنى نفسه: [[zur Folge haben]] = [[führen zu]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Die Regel tritt am Montag in Kraft.',
      answer: 'Sie gilt ab Montag.',
      distractors: ['Sie gilt nur bis Montag.', 'Sie wird am Montag stärker.'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[in Kraft treten]] = يبدأ تطبيقه.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Er zieht einen Jobwechsel in Betracht.',
      answer: 'Er denkt an einen Jobwechsel.',
      distractors: [
        'Er lehnt einen Jobwechsel ab.',
        'Er hat den Job schon gewechselt.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[in Betracht ziehen]] = يفكّر في الشيء كخيار.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das Gesetz ist nicht in Kraft getreten.',
      distractors: [
        'Das Gesetz ist in Kraft nicht getreten.',
        'Das Gesetz ist in Kraft getreten nicht.',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation: '[[nicht]] قبل حرف الجر [[in]].',
    ),
    WordOrderExercise(
      sentence: 'Sie hat das Problem zur Sprache gebracht.',
      translation: 'طرحت المشكلة.',
      topic: 'order',
      explanation: '[[zur Sprache]] قبل [[gebracht]] مباشرة في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي [[in Betracht]]؟',
      answer: 'Ich habe das nie in Betracht gezogen.',
      distractors: [
        'Ich habe in Betracht das nie gezogen.',
        'Ich habe das in Betracht nie gezogen.',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation: 'الاسم مع حرف الجر يبقى بجانب الفعل الأخير.',
    ),
    WordOrderExercise(
      sentence: 'Er will heute eine Entscheidung treffen.',
      translation: 'يريد أن يتّخذ قراراً اليوم.',
      topic: 'order',
      explanation: 'الاسم والفعل معاً في الآخر: [[eine Entscheidung treffen]].',
    ),
  ],
  words: b2NounVerbTwoWords,
);
