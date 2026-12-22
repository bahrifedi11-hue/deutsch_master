import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_verbs_prep_two.dart';

const b2VerbsPrepTwo = Lesson(
  id: 'b2-34-verbs-prep-two',
  levelCode: 'B2',
  title: 'أفعال مع حروف جر (2)',
  titleGerman: 'Verben mit Präposition II',
  sections: [
    ExplanationSection(
      title: 'مع Akkusativ',
      body:
          'نحفظ الفعل مع حرف الجر والحالة:\n'
          '[[sich auswirken auf]] · [[verzichten auf]] · [[verfügen über]] '
          '· [[zurückführen auf]] · [[sich einsetzen für]]',
      phrases: [
        Phrase(
          'Der Lärm wirkt sich auf die Gesundheit aus.',
          'تؤثّر الضوضاء في الصحّة.',
        ),
        Phrase('Wir verzichten auf Plastik.', 'نستغني عن البلاستيك.'),
      ],
    ),
    ExplanationSection(
      title: 'مع Dativ',
      body:
          '[[beitragen zu]] · [[sich befassen mit]] · [[neigen zu]] · '
          '[[abhängen von]]',
      phrases: [
        Phrase(
          'Jeder kann zum Umweltschutz beitragen.',
          'يمكن لكل واحد أن يساهم في حماية البيئة.',
        ),
        Phrase('Das hängt vom Wetter ab.', 'هذا يتوقّف على الطقس.'),
      ],
    ),
    ExplanationSection(
      title: 'مع جملة: da(r)- + حرف الجر',
      body: 'إذا جاءت بعد الفعل جملة نستعمل [[dazu, darauf, davon …]]:',
      phrases: [
        Phrase(
          'Ich trage dazu bei, dass weniger Müll entsteht.',
          'أساهم في أن تنتج قمامة أقلّ.',
        ),
        Phrase(
          'Er verzichtet darauf, jeden Tag Auto zu fahren.',
          'يستغني عن قيادة السيارة كل يوم.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'في السؤال',
      body:
          'للأشياء [[wo(r)-]] + حرف الجر، وللأشخاص حرف الجر + [[wen / '
          'wem]]:',
      phrases: [
        Phrase(
          'Worauf verzichtest du? – Auf Fleisch.',
          'عمّ تستغني؟ – عن اللحم.',
        ),
        Phrase(
          'Für wen setzt er sich ein? – Für die Kinder.',
          'من أجل من يناضل؟ – من أجل الأطفال.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Firma verfügt über moderne Maschinen.',
      'تملك الشركة آلات حديثة.',
    ),
    Phrase(
      'Der Rückgang ist auf die Verschmutzung zurückzuführen.',
      'يعود التراجع إلى التلوّث.',
    ),
    Phrase(
      'Sie setzt sich seit Jahren für den Naturschutz ein.',
      'تناضل منذ سنوات من أجل حماية الطبيعة.',
    ),
    Phrase('Das Buch befasst sich mit der Umwelt.', 'يتناول الكتاب البيئة.'),
    Phrase('Er neigt dazu, alles aufzuschieben.', 'يميل إلى تأجيل كل شيء.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Im Urlaub verzichte ich ___ mein Handy.',
      translation: 'في الإجازة أستغني عن هاتفي.',
      answer: 'auf',
      distractors: ['über', 'für'],
      explanation: 'الفعل مع حرف الجر: [[verzichten auf]] + Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Der Verkehr trägt ___ Verschmutzung der Luft bei.',
      translation: 'تساهم حركة المرور في تلوّث الهواء.',
      answer: 'zur',
      distractors: ['auf die', 'für die'],
      explanation: '[[beitragen zu]] مع Dativ: [[zu der = zur]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل:',
      german: 'Er verzichtet ___, Fleisch zu essen.',
      answer: 'darauf',
      distractors: ['darüber', 'davon'],
      optionsAreGerman: true,
      explanation: '[[verzichten auf]]، وبعدها جملة: [[darauf]].',
    ),
    WordOrderExercise(
      sentence: 'Der Stress wirkt sich auf den Schlaf aus.',
      translation: 'يؤثّر التوتّر في النوم.',
      explanation: '[[sich auswirken]] منفصل: [[aus]] في آخر الجملة.',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جر: [[Sie setzt sich ___ kranke Tiere ein.]]',
      answer: 'für',
      explanation: 'الفعل مع حرف الجر: [[sich einsetzen für]] + Akkusativ.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das Hotel verfügt ___ hundert Zimmer.',
      translation: 'في الفندق مئة غرفة.',
      answer: 'über',
      distractors: ['auf', 'zu'],
      topic: 'acc',
    ),
    FillBlankExercise(
      sentence: 'Das Projekt befasst sich ___ Wasser.',
      translation: 'يتناول المشروع الماء.',
      answer: 'mit',
      distractors: ['über', 'für'],
      topic: 'dat',
    ),
    FillBlankExercise(
      sentence: 'Sie trägt ___ bei, dass alle zufrieden sind.',
      translation: 'تساهم في أن يكون الجميع راضين.',
      answer: 'dazu',
      distractors: ['darauf', 'dafür'],
      topic: 'da',
    ),
    MultipleChoiceExercise(
      prompt: 'أي سؤال مناسب؟',
      german: 'Er verzichtet auf Zucker.',
      answer: 'Worauf verzichtet er?',
      distractors: ['Auf wen verzichtet er?', 'Wovon verzichtet er?'],
      optionsAreGerman: true,
      topic: 'question',
    ),
    WordOrderExercise(
      sentence: 'Der Preis hängt von der Größe ab.',
      translation: 'يتوقّف السعر على الحجم.',
      topic: 'dat',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Der Arzt führt die Schmerzen ___ den Stress zurück.',
      translation: 'يُرجع الطبيب الآلام إلى التوتّر.',
      answer: 'auf',
      distractors: ['über', 'mit'],
      topic: 'acc',
      explanation: 'الفعل مع حرف الجر: [[zurückführen auf]] + Akkusativ.',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جر: [[Rauchen wirkt sich ___ die ganze Familie aus.]]',
      answer: 'auf',
      topic: 'acc',
      explanation: 'الفعل مع حرف الجر: [[sich auswirken auf]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er setzt sich für den Park ein.',
      distractors: [
        'Er setzt sich für dem Park ein.',
        'Er setzt sich auf den Park ein.',
      ],
      optionsAreGerman: true,
      topic: 'acc',
      explanation: '[[sich einsetzen für]] مع Akkusativ: [[den Park]].',
    ),
    WordOrderExercise(
      sentence: 'Wir verzichten heute auf den Nachtisch.',
      translation: 'نستغني اليوم عن الحلوى.',
      topic: 'acc',
      explanation: 'الفعل ثانياً، ثم [[heute]]، ثم حرف الجر مع الاسم.',
    ),
    FillBlankExercise(
      sentence: 'Alte Autos neigen ___ Pannen.',
      translation: 'السيارات القديمة تتعطّل كثيراً.',
      answer: 'zu',
      distractors: ['auf', 'für'],
      topic: 'dat',
      explanation: 'الفعل مع حرف الجر: [[neigen zu]] + Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Seine Rede trug ___ Frieden bei.',
      translation: 'ساهمت كلمته في السلام.',
      answer: 'zum',
      distractors: ['auf den', 'für den'],
      topic: 'dat',
      explanation: '[[beitragen zu]] مع Dativ: [[zu dem = zum]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wir befassen uns mit dem Thema.',
      distractors: [
        'Wir befassen uns mit das Thema.',
        'Wir befassen uns über das Thema.',
      ],
      optionsAreGerman: true,
      topic: 'dat',
      explanation: '[[sich befassen mit]] مع Dativ: [[dem Thema]].',
    ),
    FillBlankExercise(
      sentence: 'Es hängt ___ ab, ob du Zeit hast.',
      translation: 'يتوقّف الأمر على هل عندك وقت.',
      answer: 'davon',
      distractors: ['darauf', 'dafür'],
      topic: 'da',
      explanation: '[[abhängen von]]، وبعدها جملة: [[davon]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Er neigt ___, zu viel zu arbeiten.]]',
      answer: 'dazu',
      topic: 'da',
      explanation: '[[neigen zu]]، وبعدها جملة: [[dazu]].',
    ),
    FillBlankExercise(
      sentence: 'Sie setzt sich ___ ein, dass der Park bleibt.',
      translation: 'تناضل من أجل أن تبقى الحديقة.',
      answer: 'dafür',
      distractors: ['darauf', 'dazu'],
      topic: 'da',
      explanation: '[[sich einsetzen für]]، وبعدها جملة: [[dafür]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wir tragen dazu bei, Energie zu sparen.',
      distractors: [
        'Wir tragen zu bei, Energie zu sparen.',
        'Wir beitragen dazu, Energie zu sparen.',
      ],
      optionsAreGerman: true,
      topic: 'da',
      explanation: '[[beitragen]] منفصل، وقبل الجملة نضع [[dazu]].',
    ),
    FillBlankExercise(
      sentence: '___ befasst sich das Buch? – Mit Geschichte.',
      translation: 'ماذا يتناول الكتاب؟ – التاريخ.',
      answer: 'Womit',
      distractors: ['Mit wem', 'Worüber'],
      topic: 'question',
      explanation: 'شيء، لا شخص: [[wo-]] + [[mit]].',
    ),
    FillBlankExercise(
      sentence: 'Für ___ setzt sie sich ein? – Für alte Menschen.',
      translation: 'من أجل من تناضل؟ – من أجل كبار السنّ.',
      answer: 'wen',
      distractors: ['was', 'wem'],
      topic: 'question',
      explanation: 'أشخاص مع Akkusativ: [[für wen]].',
    ),
    TypingExercise(
      prompt: 'أكمل بأداة استفهام: [[___ hängt das ab? – Vom Wetter.]]',
      answer: 'Wovon',
      topic: 'question',
      explanation: '[[abhängen von]] وشيء: [[wovon]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي سؤال مناسب؟',
      german: 'Die Firma verfügt über viel Geld.',
      answer: 'Worüber verfügt die Firma?',
      distractors: ['Über wen verfügt die Firma?', 'Womit verfügt die Firma?'],
      optionsAreGerman: true,
      topic: 'question',
      explanation: 'شيء مع [[über]]: [[worüber]].',
    ),
  ],
  words: b2VerbsPrepTwoWords,
);
