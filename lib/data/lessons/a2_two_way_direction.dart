import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_two_way_direction.dart';

const a2TwoWayDirection = Lesson(
  id: 'a2-07-two-way-direction',
  levelCode: 'A2',
  titleArabic: 'حروف الجرّ المزدوجة: إلى أين؟',
  titleGerman: 'Wechselpräpositionen: Wohin?',
  sections: [
    ExplanationSection(
      title: 'Wohin? ← Akkusativ',
      body:
          'الحروف التسعة نفسها ([[an, auf, hinter, in, neben, über, unter, '
          'vor, zwischen]]) تأخذ Akkusativ إذا كانت هناك حركة نحو مكان، '
          'والسؤال [[Wohin?]] (إلى أين؟):\n'
          '[[Wo liegt das Buch? – Auf dem Tisch.]] (Dativ)\n'
          '[[Wohin legst du das Buch? – Auf den Tisch.]] (Akkusativ)',
    ),
    ExplanationSection(
      title: 'أفعال الحركة وأفعال المكان',
      body: 'كلّ فعل حركة له فعل مكان. أفعال الحركة منتظمة ولها مفعول:',
      phrases: [
        Phrase('stellen → stehen', 'يضع قائماً ← قائم'),
        Phrase('legen → liegen', 'يضع ممدوداً ← ممدود'),
        Phrase('hängen → hängen', 'يعلّق ← معلّق'),
        Phrase('setzen → sitzen', 'يُجلس ← جالس'),
        Phrase('stecken → stecken', 'يُدخل ← داخل'),
      ],
    ),
    ExplanationSection(
      title: 'الدمج',
      body: '[[an das → ans]]، [[in das → ins]]: [[Ich gehe ins Bett.]]',
    ),
  ],
  examples: [
    Phrase(
      'Wohin stellen wir das Sofa? – Vor das Fenster.',
      'أين نضع الأريكة؟ – أمام النافذة.',
    ),
    Phrase('Ich hänge das Bild an die Wand.', 'أعلّق الصورة على الحائط.'),
    Phrase(
      'Leg die Bücher bitte in den Karton!',
      'ضع الكتب في الكرتونة من فضلك!',
    ),
    Phrase(
      'Sie setzt das Kind auf den Hocker.',
      'تُجلس الطفل على المقعد الصغير.',
    ),
    Phrase('Wir tragen die Kisten in die Küche.', 'نحمل الصناديق إلى المطبخ.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich lege das Handy auf ___ Tisch.',
      translation: 'أضع الهاتف على الطاولة.',
      answer: 'den',
      distractors: ['dem', 'der'],
      explanation: 'حركة نحو مكان ([[Wohin?]]) ← Akkusativ: [[den Tisch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما فعل الحركة المقابل لـ[[liegen]]؟',
      answer: 'legen',
      distractors: ['stellen', 'setzen'],
      optionsAreGerman: true,
      explanation: '[[legen]] (يضع ممدوداً) ← [[liegen]] (ممدود).',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ den Schrank an die Wand.',
      translation: 'نضع الخزانة عند الحائط.',
      answer: 'stellen',
      distractors: ['stehen', 'legen'],
      explanation: 'نحرّك الخزانة وهي قائمة: [[stellen]] + Akkusativ.',
    ),
    WordOrderExercise(
      sentence: 'Ich hänge die Lampe über den Tisch.',
      translation: 'أعلّق المصباح فوق الطاولة.',
      explanation: 'حركة: [[über den Tisch]] (Akkusativ).',
    ),
    TypingExercise(
      prompt: 'أكمل بالدمج: [[Die Kinder gehen ___ Bett.]] (in + das)',
      answer: 'ins',
      explanation: '[[in das → ins]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Stell die Flaschen bitte in ___ Kühlschrank!',
      translation: 'ضع القوارير في الثلّاجة من فضلك!',
      answer: 'den',
      distractors: ['dem', 'der'],
      topic: 'wo-wohin',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das Bild hängt an der Wand.',
      distractors: [
        'Das Bild hängt an die Wand.',
        'Das Bild hängt an den Wand.',
      ],
      optionsAreGerman: true,
      topic: 'wo-wohin',
    ),
    FillBlankExercise(
      sentence: 'Wir tragen die Kartons in ___ Keller.',
      translation: 'نحمل الكراتين إلى القبو.',
      answer: 'den',
      distractors: ['dem', 'die'],
      topic: 'wo-wohin',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ das Buch auf das Regal.',
      translation: 'أضع الكتاب على الرفّ.',
      answer: 'lege',
      distractors: ['liege', 'liegt'],
      topic: 'movement-verbs',
    ),
    FillBlankExercise(
      sentence: 'Die Mutter ___ das Baby auf das Sofa.',
      translation: 'الأمّ تُجلس الطفل على الأريكة.',
      answer: 'setzt',
      distractors: ['sitzt', 'sitzen'],
      topic: 'movement-verbs',
    ),
  ],
  support: [
    // ── Wo أم Wohin؟ ──
    FillBlankExercise(
      sentence: 'Wohin legst du den Schlüssel? – Auf ___ Kommode.',
      translation: 'أين تضع المفتاح؟ – على خزانة الأدراج.',
      answer: 'die',
      distractors: ['der', 'dem'],
      topic: 'wo-wohin',
      explanation: '[[Wohin?]] ← Akkusativ، والمؤنّث [[die]] لا يتغيّر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال يأتي مع Akkusativ؟',
      answer: 'Wohin?',
      distractors: ['Wo?', 'Wann?'],
      optionsAreGerman: true,
      topic: 'wo-wohin',
      explanation: '[[Wohin?]] (حركة) ← Akkusativ؛ [[Wo?]] ← Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Der Teppich liegt jetzt vor ___ Sofa.',
      translation: 'السجّادة الآن أمام الأريكة.',
      answer: 'dem',
      distractors: ['das', 'den'],
      topic: 'wo-wohin',
      explanation: '[[liegt]] بلا حركة ← Dativ: [[vor dem Sofa]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich stelle die Leiter an ___ Wand.]]',
      answer: 'die',
      topic: 'wo-wohin',
      explanation: 'حركة ← Akkusativ: [[an die Wand]].',
    ),
    WordOrderExercise(
      sentence: 'Wir tragen das Sofa in das Wohnzimmer.',
      translation: 'نحمل الأريكة إلى غرفة الجلوس.',
      topic: 'wo-wohin',
      explanation: 'حركة: [[in das (ins) Wohnzimmer]].',
    ),
    FillBlankExercise(
      sentence: 'Die Kisten stehen schon in ___ Küche.',
      translation: 'الصناديق في المطبخ.',
      answer: 'der',
      distractors: ['die', 'den'],
      topic: 'wo-wohin',
      explanation: '[[stehen]] بلا حركة ← Dativ: [[in der Küche]].',
    ),
    FillBlankExercise(
      sentence: 'Häng die Jacke bitte an ___ Haken!',
      translation: 'علّق السترة على العلّاقة من فضلك!',
      answer: 'den',
      distractors: ['dem', 'der'],
      topic: 'wo-wohin',
      explanation: 'حركة ← Akkusativ: [[der Haken → den Haken]].',
    ),
    // ── أفعال الحركة ──
    FillBlankExercise(
      sentence: 'Er ___ die Lampe auf den Schreibtisch.',
      translation: 'يضع المصباح على المكتب.',
      answer: 'stellt',
      distractors: ['steht', 'liegt'],
      topic: 'movement-verbs',
      explanation: 'نقل شيء قائم: [[stellen → stellt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما فعل الحركة المقابل لـ[[sitzen]]؟',
      answer: 'setzen',
      distractors: ['stellen', 'sitzt'],
      optionsAreGerman: true,
      topic: 'movement-verbs',
      explanation: '[[setzen]] (يُجلس) ← [[sitzen]] (جالس).',
    ),
    FillBlankExercise(
      sentence: 'Der Laptop ___ jetzt auf dem Bett.',
      translation: 'الحاسوب المحمول الآن على السرير.',
      answer: 'liegt',
      distractors: ['legt', 'stellt'],
      topic: 'movement-verbs',
      explanation: 'مكان ثابت مع Dativ: [[liegt]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ___ das Bild über das Sofa.]] (أعلّق)',
      answer: 'hänge',
      topic: 'movement-verbs',
      explanation: '[[hängen]] للحركة والمكان: [[ich hänge]].',
    ),
    WordOrderExercise(
      sentence: 'Sie legt die Bücher in den Karton.',
      translation: 'تضع الكتب في الكرتونة.',
      topic: 'movement-verbs',
      explanation: '[[legen]] + Akkusativ: [[in den Karton]].',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ den Tisch zwischen die Fenster.',
      translation: 'نضع الطاولة بين النافذتين.',
      answer: 'stellen',
      distractors: ['stehen', 'liegen'],
      topic: 'movement-verbs',
      explanation: 'حركة: [[stellen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich stecke den Schlüssel in die Tasche.',
      distractors: [
        'Ich stecke den Schlüssel in der Tasche.',
        'Ich stehe den Schlüssel in die Tasche.',
      ],
      optionsAreGerman: true,
      topic: 'movement-verbs',
      explanation: 'حركة: [[stecken]] + [[in die]] (Akkusativ).',
    ),
    FillBlankExercise(
      sentence: 'Das Kind ___ jetzt auf dem Stuhl.',
      translation: 'الطفل جالس الآن على الكرسي.',
      answer: 'sitzt',
      distractors: ['setzt', 'setzen'],
      topic: 'movement-verbs',
      explanation: 'بلا حركة مع Dativ: [[sitzt]].',
    ),
  ],
  words: a2TwoWayDirectionWords,
);
