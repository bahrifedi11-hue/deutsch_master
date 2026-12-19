import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_noun_verb.dart';

const b1NounVerb = Lesson(
  id: 'b1-26-noun-verb',
  levelCode: 'B1',
  title: 'اجتماعات العمل: أسماء مع أفعال',
  titleGerman: 'Nomen-Verb-Verbindungen',
  sections: [
    ExplanationSection(
      title: 'ما هي؟',
      body:
          'اسم وفعل معاً بمعنى واحد. الفعل وحده لا يعطي المعنى، لذلك '
          'نحفظهما معاً:',
      phrases: [
        Phrase('eine Rolle spielen', 'يكون مهمّاً (يلعب دوراً)'),
        Phrase('zur Verfügung stehen', 'يكون متاحاً'),
        Phrase('in Frage kommen', 'يكون ممكناً / مقبولاً'),
        Phrase('Rücksicht nehmen auf (+ Akkusativ)', 'يراعي'),
        Phrase('Stellung nehmen zu (+ Dativ)', 'يبدي رأيه في'),
      ],
    ),
    ExplanationSection(
      title: 'رسمي أكثر',
      body:
          'كثيراً ما يقابلها فعل بسيط. التعبير المركّب أنسب للرسائل '
          'والاجتماعات:',
      phrases: [
        Phrase('einen Antrag stellen = beantragen', 'يقدّم طلباً'),
        Phrase('zum Ausdruck bringen = ausdrücken', 'يعبّر عن'),
        Phrase('Abschied nehmen = sich verabschieden', 'يودّع'),
      ],
    ),
    ExplanationSection(
      title: 'الترتيب',
      body:
          'الفعل وحده يتصرّف ويأتي في مكانه العادي، والاسم قرب آخر الجملة:\n'
          '[[Der Raum steht uns ab neun Uhr zur Verfügung.]]\n'
          'وفي الجملة الفرعية يجتمعان في الآخر: [[…, weil der Preis eine '
          'große Rolle spielt.]]',
    ),
    ExplanationSection(
      title: 'النفي',
      body:
          'إذا كان الاسم مع [[ein]] أو بلا أداة ننفيه غالباً بـ[[kein]]: '
          '[[Das spielt keine Rolle.]] · [[Er nimmt keine Rücksicht.]]\n'
          'ومع حرف الجرّ ننفي بـ[[nicht]]: [[Das kommt nicht in Frage.]]',
    ),
  ],
  examples: [
    Phrase('Das Alter spielt bei uns keine Rolle.', 'العمر لا يهمّ عندنا.'),
    Phrase(
      'Der Besprechungsraum steht bis 12 Uhr zur Verfügung.',
      'غرفة الاجتماعات متاحة حتى الثانية عشرة.',
    ),
    Phrase(
      'Ein Umzug kommt für mich nicht in Frage.',
      'الانتقال غير وارد بالنسبة إليّ.',
    ),
    Phrase(
      'Bitte nehmen Sie Rücksicht auf die Kollegen!',
      'الرجاء مراعاة الزملاء!',
    ),
    Phrase(
      'Die Chefin nahm zu dem Vorschlag Stellung.',
      'أبدت المديرة رأيها في الاقتراح.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Preis spielt eine große ___.',
      translation: 'للسعر أهمّية كبيرة.',
      answer: 'Rolle',
      distractors: ['Frage', 'Verfügung'],
      explanation: 'التعبير الكامل: [[eine Rolle spielen]].',
    ),
    FillBlankExercise(
      sentence: 'Ein Laptop ___ Ihnen im Büro zur Verfügung.',
      translation: 'يوجد حاسوب محمول متاح لكم في المكتب.',
      answer: 'steht',
      distractors: ['kommt', 'nimmt'],
      explanation: 'التعبير الكامل: [[zur Verfügung stehen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف ننفي؟ [[Das spielt ___.]]',
      answer: 'keine Rolle',
      distractors: ['nicht Rolle', 'nicht eine Rolle'],
      optionsAreGerman: true,
      explanation: 'الاسم مع [[ein]]، فننفيه بـ[[kein]].',
    ),
    WordOrderExercise(
      sentence: 'Sie macht in Deutsch große Fortschritte.',
      translation: 'تتقدّم كثيراً في الألمانية.',
      explanation:
          '[[macht]] في المكان الثاني، و[[große Fortschritte]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Bitte ___ Sie Rücksicht auf die Nachbarn!]]',
      answer: 'nehmen',
      explanation: 'التعبير: [[Rücksicht nehmen auf]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wann ___ du endlich einen Antrag?',
      translation: 'متى تقدّم طلباً أخيراً؟',
      answer: 'stellst',
      distractors: ['machst', 'bringst'],
      topic: 'verb',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Das kommt nicht in Frage.',
      answer: 'Das ist nicht möglich.',
      distractors: ['Ich habe keine Frage.', 'Das ist nicht teuer.'],
      optionsAreGerman: true,
      topic: 'meaning',
    ),
    FillBlankExercise(
      sentence: 'Ich habe ___ für deine Situation.',
      translation: 'أتفهّم وضعك.',
      answer: 'Verständnis',
      distractors: ['Rücksicht', 'Einfluss'],
      topic: 'noun',
    ),
    FillBlankExercise(
      sentence: 'Am letzten Tag ___ wir Abschied von den Kollegen.',
      translation: 'ودّعنا الزملاء في اليوم الأخير.',
      answer: 'nahmen',
      distractors: ['machten', 'standen'],
      topic: 'verb',
    ),
    WordOrderExercise(
      sentence: 'Die Küche steht allen zur Verfügung.',
      translation: 'المطبخ متاح للجميع.',
      topic: 'noun',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Stadt will Einfluss auf die Preise ___.',
      translation: 'تريد المدينة التأثير في الأسعار.',
      answer: 'nehmen',
      distractors: ['stehen', 'spielen'],
      topic: 'verb',
      explanation: '[[Einfluss nehmen auf]] + Akkusativ: يؤثّر في.',
    ),
    FillBlankExercise(
      sentence: 'Dein Vorschlag ___ für uns in Frage.',
      translation: 'اقتراحك وارد بالنسبة إلينا.',
      answer: 'kommt',
      distractors: ['steht', 'spielt'],
      topic: 'verb',
      explanation: '[[in Frage kommen]]: يكون ممكناً.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Wetter ___ heute keine Rolle.]]',
      answer: 'spielt',
      topic: 'verb',
      explanation: '[[eine Rolle spielen]]، والفاعل مفرد: [[spielt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يناسب؟ [[Er will seinen Dank zum Ausdruck ___.]]',
      answer: 'bringen',
      distractors: ['kommen', 'stehen'],
      optionsAreGerman: true,
      topic: 'verb',
      explanation: '[[zum Ausdruck bringen]]: يعبّر عن.',
    ),
    WordOrderExercise(
      sentence: 'Er macht jeden Monat gute Fortschritte.',
      translation: 'يتقدّم جيّداً كلّ شهر.',
      topic: 'verb',
      explanation: '[[Fortschritte machen]]: الفعل ثانياً، والاسم في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل له نفس المعنى؟ [[einen Antrag stellen]]',
      answer: 'beantragen',
      distractors: ['beantworten', 'besuchen'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[einen Antrag stellen]] = [[beantragen]]: يطلب رسمياً.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Abschied nehmen]]؟',
      answer: 'يودّع',
      distractors: ['يستقبل', 'يستعير'],
      topic: 'meaning',
      explanation: '[[Abschied nehmen]] = [[sich verabschieden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Der Parkplatz steht den Gästen zur Verfügung.',
      answer: 'Die Gäste dürfen hier parken.',
      distractors: [
        'Die Gäste stehen auf dem Parkplatz.',
        'Der Parkplatz ist für Gäste verboten.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[zur Verfügung stehen]]: متاح للاستعمال.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يفعل من [[nimmt Stellung]]؟',
      answer: 'يقول رأيه في موضوع',
      distractors: ['يقف في مكانه', 'يبحث عن وظيفة'],
      topic: 'meaning',
      explanation: '[[Stellung nehmen zu]]: يبدي رأيه في.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعني: «هذا غير مهمّ»؟',
      answer: 'Das spielt keine Rolle.',
      distractors: [
        'Das kommt nicht in Frage.',
        'Das steht nicht zur Verfügung.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[keine Rolle spielen]]: لا أهمّية له.',
    ),
    FillBlankExercise(
      sentence: 'Man muss auf alte Menschen ___ nehmen.',
      translation: 'يجب مراعاة كبار السنّ.',
      answer: 'Rücksicht',
      distractors: ['Verständnis', 'Fortschritte'],
      topic: 'noun',
      explanation: '[[Rücksicht nehmen auf]] + Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Sie können unseren Service kostenlos in ___ nehmen.',
      translation: 'يمكنكم الاستفادة من خدمتنا مجّاناً.',
      answer: 'Anspruch',
      distractors: ['Frage', 'Verfügung'],
      topic: 'noun',
      explanation: '[[in Anspruch nehmen]]: يستفيد من (خدمة).',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Mein Chef hat kein ___ für meine Probleme.]] (تفهّم)',
      answer: 'Verständnis',
      topic: 'noun',
      explanation: '[[Verständnis haben für]]: يتفهّم.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Der Betrieb hat zu der Kritik ___ genommen.]]',
      answer: 'Stellung',
      distractors: ['Rolle', 'Antrag'],
      optionsAreGerman: true,
      topic: 'noun',
      explanation: '[[Stellung nehmen zu]] + Dativ.',
    ),
    WordOrderExercise(
      sentence: 'Der Chef hat für die Eltern viel Verständnis.',
      translation: 'للمدير تفهّم كبير للآباء والأمّهات.',
      topic: 'noun',
      explanation: '[[hat]] في المكان الثاني، و[[viel Verständnis]] في الآخر.',
    ),
  ],
  words: b1NounVerbWords,
);
