import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_adjective_definite.dart';

const a2AdjectiveDefinite = Lesson(
  id: 'a2-15-adjective-definite',
  levelCode: 'A2',
  titleArabic: 'نهايات الصفة بعد der/die/das',
  titleGerman: 'Adjektivdeklination: bestimmter Artikel',
  sections: [
    ExplanationSection(
      title: 'الصفة قبل الاسم',
      body:
          'إذا جاءت الصفة بعد الفعل فلا تتغيّر: [[Der Mann ist groß.]]\n'
          'أمّا قبل الاسم فتأخذ نهاية. بعد [[der/die/das]] النهاية '
          '[[-e]] أو [[-en]] فقط:\n'
          '[[der große Mann]]، [[den großen Mann]].',
    ),
    ExplanationSection(
      title: 'متى -e؟',
      body:
          '[[-e]] في Nominativ المفرد كلّه، وفي Akkusativ للمؤنّث والمحايد:',
      phrases: [
        Phrase('der große Mann', 'الرجل الطويل (Nominativ)'),
        Phrase('die blonde Frau', 'المرأة الشقراء'),
        Phrase('das kleine Kind', 'الطفل الصغير'),
        Phrase('Ich sehe die blonde Frau.', 'أرى المرأة الشقراء (Akkusativ)'),
        Phrase('Ich sehe das kleine Kind.', 'أرى الطفل الصغير (Akkusativ)'),
      ],
    ),
    ExplanationSection(
      title: 'وفي كل الباقي -en',
      body:
          'Akkusativ المذكّر، وDativ كلّه، والجمع كلّه:\n'
          '[[Ich kenne den großen Mann.]]\n'
          '[[mit dem kleinen Kind]]، [[mit der blonden Frau]]\n'
          '[[die jungen Leute]].\n'
          'و[[dieser]] و[[welcher]] مثل [[der]]: [[dieser junge Mann]]، '
          '[[Welche neue Frisur?]]',
    ),
  ],
  examples: [
    Phrase(
      'Der junge Mann hat einen langen Bart.',
      'للشابّ لحية طويلة.',
    ),
    Phrase(
      'Die schlanke Frau mit den lockigen Haaren ist meine Lehrerin.',
      'المرأة الرشيقة ذات الشعر المجعّد هي معلّمتي.',
    ),
    Phrase(
      'Kennst du das hübsche Mädchen?',
      'هل تعرف البنت الجميلة؟',
    ),
    Phrase(
      'Ich spreche mit dem neuen Kollegen.',
      'أتحدّث مع الزميل الجديد.',
    ),
    Phrase(
      'Dieser alte Mann ist sehr nett.',
      'هذا الرجل العجوز لطيف جدّاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der ___ Mann ist mein Nachbar.',
      translation: 'الرجل الطويل جاري.',
      answer: 'große',
      distractors: ['großen', 'großer'],
      explanation: 'Nominativ مفرد بعد [[der]]: [[-e]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich kenne den ___ Mann.]]',
      answer: 'jungen',
      distractors: ['junge', 'junger'],
      optionsAreGerman: true,
      explanation: 'Akkusativ المذكّر ([[den]]): [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Ich wohne mit der ___ Frau zusammen.',
      translation: 'أسكن مع المرأة اللطيفة.',
      answer: 'netten',
      distractors: ['nette', 'netter'],
      explanation: 'بعد [[mit]] (Dativ): [[-en]] دائماً.',
    ),
    WordOrderExercise(
      sentence: 'Die blonde Frau trägt eine Brille.',
      translation: 'المرأة الشقراء تلبس نظّارة.',
      explanation: 'Nominativ مؤنّث: [[die blonde Frau]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Siehst du das ___ Kind?]] (klein)',
      answer: 'kleine',
      explanation: 'Akkusativ المحايد مثل Nominativ: [[das kleine Kind]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das ___ Mädchen heißt Mia.',
      translation: 'البنت الصغيرة اسمها ميا.',
      answer: 'kleine',
      distractors: ['kleinen', 'kleines'],
      topic: 'ending-e',
    ),
    FillBlankExercise(
      sentence: 'Ich mag die ___ Frisur.',
      translation: 'تعجبني التسريحة الجديدة.',
      answer: 'neue',
      distractors: ['neuen', 'neuer'],
      topic: 'ending-e',
    ),
    FillBlankExercise(
      sentence: 'Wir suchen den ___ Mann mit der Glatze.',
      translation: 'نبحث عن الرجل الطويل الأصلع.',
      answer: 'großen',
      distractors: ['große', 'großer'],
      topic: 'ending-en',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich spreche mit dem jungen Arzt.',
      distractors: [
        'Ich spreche mit dem junge Arzt.',
        'Ich spreche mit dem junger Arzt.',
      ],
      optionsAreGerman: true,
      topic: 'ending-en',
    ),
    FillBlankExercise(
      sentence: 'Die ___ Leute dort sind Studenten.',
      translation: 'الشباب هناك طلّاب.',
      answer: 'jungen',
      distractors: ['junge', 'junger'],
      topic: 'ending-en',
    ),
  ],
  support: [
    // ── -e ──
    FillBlankExercise(
      sentence: 'Die ___ Frau ist meine Tante.',
      translation: 'المرأة الرشيقة هي خالتي.',
      answer: 'schlanke',
      distractors: ['schlanken', 'schlanker'],
      topic: 'ending-e',
      explanation: 'Nominativ مؤنّث: [[-e]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى تنتهي الصفة بـ[[-e]] بعد [[der/die/das]]؟',
      answer: 'في Nominativ المفرد، وAkkusativ المؤنّث والمحايد',
      distractors: ['في الجمع كلّه', 'بعد [[mit]] وحروف Dativ'],
      topic: 'ending-e',
      explanation: 'خمسة مواضع فقط لـ[[-e]]، والباقي [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Das ___ Haus gehört meinem Opa.',
      translation: 'البيت القديم ملك جدّي.',
      answer: 'alte',
      distractors: ['alten', 'altes'],
      topic: 'ending-e',
      explanation: 'Nominativ محايد: [[das alte Haus]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich nehme die ___ Jacke.]] (blau)',
      answer: 'blaue',
      topic: 'ending-e',
      explanation: 'Akkusativ المؤنّث مثل Nominativ: [[die blaue Jacke]].',
    ),
    WordOrderExercise(
      sentence: 'Der alte Mann hat einen weißen Bart.',
      translation: 'للرجل العجوز لحية بيضاء.',
      topic: 'ending-e',
      explanation: 'Nominativ مذكّر: [[der alte Mann]].',
    ),
    FillBlankExercise(
      sentence: 'Dieser ___ Schauspieler ist sehr berühmt.',
      translation: 'هذا الممثّل الجذّاب مشهور جدّاً.',
      answer: 'attraktive',
      distractors: ['attraktiven', 'attraktiver'],
      topic: 'ending-e',
      explanation: '[[dieser]] مثل [[der]]: [[-e]] في Nominativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich finde das ___ Kleid schön.]]',
      answer: 'rote',
      distractors: ['roten', 'rotes'],
      optionsAreGerman: true,
      topic: 'ending-e',
      explanation: 'Akkusativ المحايد: [[das rote Kleid]].',
    ),
    // ── -en ──
    FillBlankExercise(
      sentence: 'Kennst du den ___ Lehrer?',
      translation: 'هل تعرف المعلّم الجديد؟',
      answer: 'neuen',
      distractors: ['neue', 'neuer'],
      topic: 'ending-en',
      explanation: 'Akkusativ المذكّر: [[den neuen Lehrer]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صيغة صحيحة؟',
      answer: 'mit dem kleinen Kind',
      distractors: ['mit dem kleine Kind', 'mit dem kleines Kind'],
      optionsAreGerman: true,
      topic: 'ending-en',
      explanation: 'في Dativ دائماً [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Die ___ Kinder spielen im Park.',
      translation: 'الأطفال الصغار يلعبون في الحديقة.',
      answer: 'kleinen',
      distractors: ['kleine', 'kleiner'],
      topic: 'ending-en',
      explanation: 'في الجمع بعد [[die]]: [[-en]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Mädchen mit den ___ Haaren]] (lockig)',
      answer: 'lockigen',
      topic: 'ending-en',
      explanation: 'جمع في Dativ: [[mit den lockigen Haaren]].',
    ),
    WordOrderExercise(
      sentence: 'Ich helfe der alten Frau.',
      translation: 'أساعد المرأة العجوز.',
      topic: 'ending-en',
      explanation: '[[helfen]] + Dativ: [[der alten Frau]].',
    ),
    FillBlankExercise(
      sentence: 'Er spricht mit dem ___ Polizisten.',
      translation: 'يتحدّث مع الشرطي الشابّ.',
      answer: 'jungen',
      distractors: ['junge', 'junger'],
      topic: 'ending-en',
      explanation: 'Dativ: [[dem jungen Polizisten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wir besuchen die ___ Großeltern.]]',
      answer: 'alten',
      distractors: ['alte', 'alter'],
      optionsAreGerman: true,
      topic: 'ending-en',
      explanation: 'الجمع: [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Welchen ___ Mann meinst du?',
      translation: 'أيّ رجل طويل تقصد؟',
      answer: 'großen',
      distractors: ['große', 'großer'],
      topic: 'ending-en',
      explanation: '[[welchen]] مثل [[den]]: [[-en]].',
    ),
  ],
  words: a2AdjectiveDefiniteWords,
);
