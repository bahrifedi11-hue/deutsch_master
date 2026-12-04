import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_two_way_location.dart';

const a2TwoWayLocation = Lesson(
  id: 'a2-06-two-way-location',
  levelCode: 'A2',
  titleArabic: 'حروف الجرّ المزدوجة: أين؟',
  titleGerman: 'Wechselpräpositionen: Wo?',
  sections: [
    ExplanationSection(
      title: 'تسعة حروف مزدوجة',
      body:
          'هذه الحروف تأخذ Dativ أو Akkusativ. في هذا الدرس: المكان الثابت، '
          'والسؤال [[Wo?]] (أين؟) ← Dativ.',
      phrases: [
        Phrase('an der Wand', 'على (الحائط)'),
        Phrase('auf dem Tisch', 'على (السطح)'),
        Phrase('hinter dem Haus', 'خلف'),
        Phrase('in der Küche', 'في'),
        Phrase('neben dem Bett', 'بجانب'),
        Phrase('über dem Sofa', 'فوق'),
        Phrase('unter dem Stuhl', 'تحت'),
        Phrase('vor der Tür', 'أمام'),
        Phrase('zwischen dem Schrank und dem Fenster', 'بين'),
      ],
    ),
    ExplanationSection(
      title: 'أفعال المكان',
      body:
          'كلّها أفعال ثابتة مع [[Wo?]] وDativ:\n'
          '[[stehen]]: الشيء قائم (زجاجة، مصباح، خزانة).\n'
          '[[liegen]]: الشيء ممدود (كتاب، هاتف).\n'
          '[[hängen]]: معلّق (صورة، سترة).\n'
          '[[sitzen]]: جالس، و[[stecken]]: داخل في شيء (مفتاح).\n'
          'والدمج: [[an dem → am]]، [[in dem → im]].',
    ),
  ],
  examples: [
    Phrase(
      'Wo ist mein Handy? – Es liegt auf dem Schreibtisch.',
      'أين هاتفي؟ – إنّه على المكتب.',
    ),
    Phrase(
      'Der Spiegel hängt an der Wand über dem Waschtisch.',
      'المرآة معلّقة على الحائط فوق المغسلة.',
    ),
    Phrase('Die Katze sitzt hinter dem Vorhang.', 'القطّة جالسة خلف الستارة.'),
    Phrase(
      'Die Kommode steht zwischen dem Bett und dem Fenster.',
      'خزانة الأدراج بين السرير والنافذة.',
    ),
    Phrase('Der Schlüssel steckt im Schloss.', 'المفتاح في القفل.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das Buch liegt auf ___ Tisch.',
      translation: 'الكتاب على الطاولة.',
      answer: 'dem',
      distractors: ['den', 'der'],
      explanation: '[[Wo?]] ← Dativ: [[der Tisch → dem Tisch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'الصورة على الحائط. أيّ فعل نستعمل؟',
      answer: 'hängen',
      distractors: ['liegen', 'stehen'],
      optionsAreGerman: true,
      explanation: 'الصورة معلّقة: [[Das Bild hängt an der Wand.]]',
    ),
    FillBlankExercise(
      sentence: 'Die Flasche ___ im Kühlschrank.',
      translation: 'القارورة في الثلّاجة.',
      answer: 'steht',
      distractors: ['liegt', 'sitzt'],
      explanation: 'القارورة قائمة: [[stehen]].',
    ),
    WordOrderExercise(
      sentence: 'Die Schuhe stehen unter dem Bett.',
      translation: 'الأحذية تحت السرير.',
      explanation: '[[unter dem Bett]]: مكان ثابت ← Dativ.',
    ),
    TypingExercise(
      prompt: 'أكمل بالدمج: [[Die Jacke hängt ___ Haken.]] (an + dem)',
      answer: 'am',
      explanation: '[[an dem → am]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der Teppich liegt vor ___ Sofa.',
      translation: 'السجّادة أمام الأريكة.',
      answer: 'dem',
      distractors: ['das', 'den'],
      topic: 'location-dative',
    ),
    FillBlankExercise(
      sentence: 'Die Lampe hängt über ___ Tisch.',
      translation: 'المصباح معلّق فوق الطاولة.',
      answer: 'dem',
      distractors: ['den', 'die'],
      topic: 'location-dative',
    ),
    MultipleChoiceExercise(
      prompt: 'أين المفتاح؟ أيّ جملة صحيحة؟',
      answer: 'Der Schlüssel steckt in der Tür.',
      distractors: [
        'Der Schlüssel steckt in die Tür.',
        'Der Schlüssel steckt in den Tür.',
      ],
      optionsAreGerman: true,
      topic: 'location-dative',
    ),
    FillBlankExercise(
      sentence: 'Das Handy ___ auf dem Nachttisch.',
      translation: 'الهاتف على طاولة السرير.',
      answer: 'liegt',
      distractors: ['steht', 'hängt'],
      topic: 'location-verbs',
    ),
    FillBlankExercise(
      sentence: 'Der Opa ___ im Sessel und liest.',
      translation: 'الجدّ جالس في الكرسي ويقرأ.',
      answer: 'sitzt',
      distractors: ['liegt', 'steckt'],
      topic: 'location-verbs',
    ),
  ],
  support: [
    // ── Wo? + Dativ ──
    FillBlankExercise(
      sentence: 'Die Kinder spielen in ___ Garten.',
      translation: 'الأطفال يلعبون في الحديقة.',
      answer: 'dem',
      distractors: ['den', 'der'],
      topic: 'location-dative',
      explanation: '[[Wo?]] ← Dativ: [[in dem (im) Garten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Das Auto steht ___ Haus.]] (أمام)',
      answer: 'vor dem',
      distractors: ['vor den', 'vor das'],
      optionsAreGerman: true,
      topic: 'location-dative',
      explanation: 'مكان ثابت: [[vor dem Haus]].',
    ),
    FillBlankExercise(
      sentence: 'Die Steckdose ist hinter ___ Kommode.',
      translation: 'المقبس خلف خزانة الأدراج.',
      answer: 'der',
      distractors: ['die', 'dem'],
      topic: 'location-dative',
      explanation: '[[die Kommode]] مؤنّث، وفي Dativ: [[der Kommode]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالدمج: [[Die Milch ist ___ Kühlschrank.]] (in + dem)',
      answer: 'im',
      topic: 'location-dative',
      explanation: '[[in dem → im]].',
    ),
    WordOrderExercise(
      sentence: 'Der Schreibtisch steht zwischen dem Bett und dem Fenster.',
      translation: 'المكتب بين السرير والنافذة.',
      topic: 'location-dative',
      explanation: '[[zwischen]] + Dativ لكلا الاسمين.',
    ),
    FillBlankExercise(
      sentence: 'Die Socken liegen unter ___ Betten.',
      translation: 'الجوارب تحت الأسرّة.',
      answer: 'den',
      distractors: ['die', 'dem'],
      topic: 'location-dative',
      explanation: 'الجمع في Dativ: [[den Betten]].',
    ),
    FillBlankExercise(
      sentence: 'Wo ist der Vogel? – Er sitzt auf ___ Dach.',
      translation: 'أين الطائر؟ – إنّه على السطح.',
      answer: 'dem',
      distractors: ['das', 'den'],
      topic: 'location-dative',
      explanation: '[[das Dach]] محايد: [[auf dem Dach]].',
    ),
    // ── أفعال المكان ──
    FillBlankExercise(
      sentence: 'Das Bild ___ über dem Sofa.',
      translation: 'الصورة معلّقة فوق الأريكة.',
      answer: 'hängt',
      distractors: ['liegt', 'steht'],
      topic: 'location-verbs',
      explanation: 'معلّق: [[hängen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'الكتاب ممدود على الطاولة. أيّ فعل نستعمل؟',
      answer: 'liegen',
      distractors: ['stehen', 'hängen'],
      optionsAreGerman: true,
      topic: 'location-verbs',
      explanation: 'الشيء الممدود: [[liegen]].',
    ),
    FillBlankExercise(
      sentence: 'Der Schrank ___ neben der Tür.',
      translation: 'الخزانة بجانب الباب.',
      answer: 'steht',
      distractors: ['liegt', 'sitzt'],
      topic: 'location-verbs',
      explanation: 'الخزانة قائمة: [[stehen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Der Schlüssel ___ in der Tür.]] (stecken)',
      answer: 'steckt',
      topic: 'location-verbs',
      explanation: 'داخل في شيء: [[stecken → steckt]].',
    ),
    WordOrderExercise(
      sentence: 'Die Zeitung liegt auf dem Boden.',
      translation: 'الجريدة على الأرض.',
      topic: 'location-verbs',
      explanation: 'الجريدة ممدودة: [[liegt]]، و[[auf dem Boden]] Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Die Kinder ___ am Tisch und essen.',
      translation: 'الأطفال جالسون إلى الطاولة ويأكلون.',
      answer: 'sitzen',
      distractors: ['sitzt', 'liegen'],
      topic: 'location-verbs',
      explanation: 'الجمع: [[die Kinder sitzen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'المصباح على المكتب. ماذا تقول؟',
      answer: 'Die Lampe steht auf dem Schreibtisch.',
      distractors: [
        'Die Lampe liegt auf den Schreibtisch.',
        'Die Lampe steht auf den Schreibtisch.',
      ],
      optionsAreGerman: true,
      topic: 'location-verbs',
      explanation: '[[stehen]] + [[auf dem]] (Dativ).',
    ),
    FillBlankExercise(
      sentence: 'Meine Jacke ___ im Flur am Haken.',
      translation: 'سترتي معلّقة في الممرّ على العلّاقة.',
      answer: 'hängt',
      distractors: ['steht', 'liegt'],
      topic: 'location-verbs',
      explanation: 'معلّقة: [[hängt]].',
    ),
  ],
  words: a2TwoWayLocationWords,
);
