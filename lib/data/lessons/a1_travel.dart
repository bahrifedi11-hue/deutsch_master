import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_travel.dart';

const a1Travel = Lesson(
  id: 'a1-31-travel',
  levelCode: 'A1',
  title: 'السفر والفندق',
  titleGerman: 'Reisen und Hotel',
  sections: [
    ExplanationSection(
      title: 'الحجز في الفندق',
      body: 'نقول في الاستقبال:',
      phrases: [
        Phrase(
          'Ich möchte ein Doppelzimmer reservieren.',
          'أريد أن أحجز غرفة مزدوجة.',
        ),
        Phrase('Für zwei Nächte, bitte.', 'لليلتين من فضلك.'),
        Phrase('Was kostet eine Übernachtung?', 'كم ثمن الليلة؟'),
        Phrase('Ist das Frühstück inklusive?', 'هل الفطور مشمول؟'),
        Phrase('Haben Sie noch ein Zimmer frei?', 'هل عندكم غرفة شاغرة؟'),
      ],
    ),
    ExplanationSection(
      title: 'إلى أين؟ nach و in die',
      body:
          'للمدن والبلدان بلا أداة نقول [[nach]]: [[nach Wien]]، [[nach Spanien]]، [[nach Tunesien]].\n'
          'وللبلدان التي لها أداة نقول [[in die]] (الاتّجاه ← Akkusativ، فلا تتغيّر [[die]]): [[in die Türkei]]، '
          '[[in die Schweiz]]، [[in die USA]].\n'
          'والسؤال: [[Wohin fährst du in den Urlaub?]]',
    ),
    ExplanationSection(
      title: 'أين؟ حرف الجرّ + Dativ',
      body: 'لوصف مكان العطلة:',
      phrases: [
        Phrase('am Meer', 'على البحر'),
        Phrase('am See', 'عند البحيرة'),
        Phrase('in den Bergen', 'في الجبال'),
        Phrase('auf dem Land', 'في الريف'),
        Phrase('im Ausland', 'في الخارج'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Wohin fahrt ihr in den Urlaub? – Nach Italien.',
      'إلى أين تسافرون في العطلة؟ – إلى إيطاليا.',
    ),
    Phrase('Wir machen Urlaub in den Bergen.', 'نقضي العطلة في الجبال.'),
    Phrase(
      'Ich möchte ein Einzelzimmer für drei Nächte.',
      'أريد غرفة فردية لثلاث ليالٍ.',
    ),
    Phrase(
      'Ist das Frühstück inklusive? – Ja, natürlich.',
      'هل الفطور مشمول؟ – نعم، طبعاً.',
    ),
    Phrase(
      'Viele Touristen besichtigen die Altstadt.',
      'سيّاح كثيرون يزورون المدينة القديمة.',
    ),
    Phrase('Im Sommer fahren wir in die Türkei.', 'في الصيف نسافر إلى تركيا.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'تريد أن تعرف هل الفطور ضمن السعر. ماذا تسأل؟',
      answer: 'Ist das Frühstück inklusive?',
      distractors: ['Wo ist das Frühstück?', 'Haben Sie Frühstück gern?'],
      optionsAreGerman: true,
      explanation: '[[inklusive]] = مشمول في السعر.',
    ),
    FillBlankExercise(
      sentence: 'Wir fahren ___ Österreich.',
      translation: 'نسافر إلى النمسا.',
      answer: 'nach',
      distractors: ['in die', 'zu'],
      explanation: 'بلد بلا أداة: [[nach Österreich]].',
    ),
    FillBlankExercise(
      sentence: 'Sie fliegt ___ Türkei.',
      translation: 'تسافر بالطائرة إلى تركيا.',
      answer: 'in die',
      distractors: ['nach', 'nach die'],
      explanation: '[[die Türkei]] لها أداة: [[in die Türkei]].',
    ),
    FillBlankExercise(
      sentence: 'Im Urlaub wandern wir ___ Bergen.',
      translation: 'في العطلة نتجوّل في الجبال.',
      answer: 'in den',
      distractors: ['am', 'auf dem'],
      explanation:
          'السؤال [[Wo?]] (أين؟) ← [[in]] + Dativ. [[die Berge]] جمع، '
          'و[[die]] في الجمع تصير [[den]]، والاسم بـ[[-n]]: [[in den '
          'Bergen]].',
    ),
    WordOrderExercise(
      sentence: 'Ich möchte ein Zimmer reservieren.',
      translation: 'أريد أن أحجز غرفة.',
      explanation: '[[möchte]] ثانياً، و[[reservieren]] في الآخر.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ich möchte ein Einzelzimmer für zwei ___.',
      translation: 'أريد غرفة فردية لليلتين.',
      answer: 'Nächte',
      distractors: ['Nacht', 'Nachten'],
      topic: 'hotel',
    ),
    MultipleChoiceExercise(
      prompt: 'تسأل هل في الفندق غرفة شاغرة. ماذا تقول؟',
      answer: 'Haben Sie noch ein Zimmer frei?',
      distractors: ['Ist das Zimmer inklusive?', 'Wo ist die Grenze?'],
      optionsAreGerman: true,
      topic: 'hotel',
    ),
    FillBlankExercise(
      sentence: 'Im Mai fliegen wir ___ Madrid.',
      translation: 'في مايو نسافر بالطائرة إلى مدريد.',
      answer: 'nach',
      distractors: ['in die', 'am'],
      topic: 'wohin',
    ),
    FillBlankExercise(
      sentence: 'Mein Onkel fährt ___ Schweiz.',
      translation: 'عمّي يسافر إلى سويسرا.',
      answer: 'in die',
      distractors: ['nach', 'nach der'],
      topic: 'wohin',
    ),
    FillBlankExercise(
      sentence: 'Im Sommer liegen wir ___ Meer.',
      translation: 'في الصيف نستلقي على البحر.',
      answer: 'am',
      distractors: ['in den', 'auf dem'],
      topic: 'places',
    ),
  ],
  support: [
    // ── الفندق ──
    FillBlankExercise(
      sentence: 'Was kostet eine ___?',
      translation: 'كم ثمن المبيت ليلة؟',
      answer: 'Übernachtung',
      distractors: ['Rezeption', 'Grenze'],
      topic: 'hotel',
      explanation: '[[die Übernachtung]] = مبيت ليلة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أنت وزوجتك تريدان غرفة. ماذا تحجز؟',
      answer: 'ein Doppelzimmer',
      distractors: ['ein Einzelzimmer', 'eine Jugendherberge'],
      optionsAreGerman: true,
      topic: 'hotel',
      explanation: '[[das Doppelzimmer]] لشخصين.',
    ),
    WordOrderExercise(
      sentence: 'Ist das Frühstück inklusive?',
      translation: 'هل الفطور مشمول؟',
      topic: 'hotel',
      explanation: 'سؤال نعم/لا: [[Ist]] أولاً.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich möchte ein Zimmer ___.]] (أحجز)',
      answer: 'reservieren',
      topic: 'hotel',
      explanation: 'المصدر في الآخر بعد [[möchte]]: [[reservieren]].',
    ),
    FillBlankExercise(
      sentence: 'Der Schlüssel ist an der ___.',
      translation: 'المفتاح في الاستقبال.',
      answer: 'Rezeption',
      distractors: ['Übernachtung', 'Pension'],
      topic: 'hotel',
      explanation: '[[die Rezeption]] = مكتب الاستقبال.',
    ),
    // ── إلى أين؟ ──
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة؟',
      answer: 'nach Tunesien',
      distractors: ['in die Tunesien', 'nach die Tunesien'],
      optionsAreGerman: true,
      topic: 'wohin',
      explanation: 'تونس بلا أداة: [[nach Tunesien]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة؟',
      answer: 'in die USA',
      distractors: ['nach USA', 'nach die USA'],
      optionsAreGerman: true,
      topic: 'wohin',
      explanation: '[[die USA]] لها أداة: [[in die USA]].',
    ),
    FillBlankExercise(
      sentence: '___ fährst du in den Urlaub?',
      translation: 'إلى أين تسافر في العطلة؟',
      answer: 'Wohin',
      distractors: ['Wo', 'Woher'],
      topic: 'wohin',
      explanation: 'الاتّجاه: [[Wohin?]]',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir fahren ___ Berlin.]]',
      answer: 'nach',
      topic: 'wohin',
      explanation: 'مدينة: [[nach Berlin]].',
    ),
    WordOrderExercise(
      sentence: 'Im Winter fliegen wir nach Ägypten.',
      translation: 'في الشتاء نسافر بالطائرة إلى مصر.',
      topic: 'wohin',
      explanation: 'مصر بلا أداة: [[nach Ägypten]].',
    ),
    // ── أين؟ ──
    FillBlankExercise(
      sentence: 'Meine Großeltern wohnen ___ Land.',
      translation: 'جدّاي يسكنان في الريف.',
      answer: 'auf dem',
      distractors: ['am', 'in den'],
      topic: 'places',
      explanation:
          'السؤال [[Wo?]] (أين؟) ← Dativ. مع [[das Land]] بمعنى «الريف» '
          'نستعمل [[auf]]، و[[das]] تصير [[dem]]: [[auf dem Land]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «عند البحيرة»؟',
      answer: 'am See',
      distractors: ['in den See', 'auf dem See'],
      optionsAreGerman: true,
      topic: 'places',
      explanation: '[[am See]] = عند البحيرة.',
    ),
    FillBlankExercise(
      sentence: 'Sie arbeitet seit zwei Jahren ___ Ausland.',
      translation: 'تعمل في الخارج منذ سنتين.',
      answer: 'im',
      distractors: ['am', 'auf dem'],
      topic: 'places',
      explanation: '[[im Ausland]] = في الخارج.',
    ),
    WordOrderExercise(
      sentence: 'Die Kinder spielen am Strand.',
      translation: 'الأطفال يلعبون على الشاطئ.',
      topic: 'places',
      explanation: '[[am Strand]] = على الشاطئ.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir machen Urlaub ___ Meer.]]',
      answer: 'am',
      topic: 'places',
      explanation: '[[am Meer]] = على البحر.',
    ),
  ],
  words: a1TravelWords,
);
