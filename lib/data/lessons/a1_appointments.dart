import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_appointments.dart';

const a1Appointments = Lesson(
  id: 'a1-15-appointments',
  levelCode: 'A1',
  titleArabic: 'المواعيد والتواريخ',
  titleGerman: 'Termine und Datum',
  sections: [
    ExplanationSection(
      title: 'um و am و im',
      body:
          'لكلّ نوع من الوقت حرف:\n'
          '[[um]] + الساعة: [[um 10 Uhr]].\n'
          '[[am]] + اليوم أو التاريخ أو جزء اليوم: [[am Montag]]، [[am 3. Mai]]، '
          '[[am Abend]]. لكن: [[in der Nacht]].\n'
          '[[im]] + الشهر أو الفصل: [[im Mai]]، [[im Herbst]].\n'
          'ولمدّة: [[von … bis]]، ولبداية: [[ab]] ([[ab Montag]]).',
      phrases: [
        Phrase('um halb neun', 'في الثامنة والنصف'),
        Phrase('am Freitag', 'يوم الجمعة'),
        Phrase('am Wochenende', 'في نهاية الأسبوع'),
        Phrase('im August', 'في أغسطس'),
        Phrase('im Winter', 'في الشتاء'),
      ],
    ),
    ExplanationSection(
      title: 'الأعداد الترتيبية للتاريخ',
      body:
          'من 1 إلى 19 نضيف [[-te]]، ومن 20 فما فوق [[-ste]]: [[der vierte]]، '
          '[[der zwanzigste]].\n'
          'ثلاثة شاذّة: [[der erste]] (1)، [[der dritte]] (3)، [[der siebte]] (7).\n'
          'نكتب الترتيبي بنقطة: [[der 3. Mai]] = [[der dritte Mai]].\n'
          'ومع [[am]] تصبح النهاية [[-en]]: [[am ersten Mai]]، [[am zwanzigsten Juli]].',
      phrases: [
        Phrase('Heute ist der zweite März.', 'اليوم الثاني من مارس.'),
        Phrase(
          'Am siebten Juni habe ich Geburtstag.',
          'عيد ميلادي في السابع من يونيو.',
        ),
        Phrase('Welches Datum ist heute?', 'ما تاريخ اليوم؟'),
      ],
    ),
    ExplanationSection(
      title: 'تحديد موعد',
      body: 'جمل مفيدة على الهاتف أو في عيادة الطبيب:',
      phrases: [
        Phrase('Ich möchte einen Termin vereinbaren.', 'أريد أن أحدّد موعداً.'),
        Phrase('Haben Sie am Freitag Zeit?', 'هل عندك وقت يوم الجمعة؟'),
        Phrase('Geht es um zehn?', 'هل تناسب الساعة العاشرة؟'),
        Phrase('Das passt gut.', 'هذا يناسب تماماً.'),
        Phrase('Leider nicht. Ich habe keine Zeit.', 'للأسف لا. ليس عندي وقت.'),
        Phrase('Ich muss den Termin absagen.', 'يجب أن ألغي الموعد.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Kurs beginnt am ersten September.',
      'الدورة تبدأ في الأول من سبتمبر.',
    ),
    Phrase('Im Herbst habe ich Ferien.', 'في الخريف عندي عطلة.'),
    Phrase(
      'Haben Sie am Dienstag um neun Zeit?',
      'هل عندك وقت يوم الثلاثاء في التاسعة؟',
    ),
    Phrase(
      'Die Praxis ist ab acht Uhr geöffnet.',
      'العيادة مفتوحة ابتداءً من الثامنة.',
    ),
    Phrase('Können wir den Termin verschieben?', 'هل يمكن أن نؤجّل الموعد؟'),
    Phrase('Nächste Woche passt es gut.', 'الأسبوع القادم يناسب تماماً.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wir treffen uns ___ Samstag.',
      translation: 'نلتقي يوم السبت.',
      answer: 'am',
      distractors: ['im', 'um'],
      explanation: 'مع أيام الأسبوع نستعمل [[am]]: [[am Samstag]].',
    ),
    FillBlankExercise(
      sentence: 'Mein Geburtstag ist ___ April.',
      translation: 'عيد ميلادي في أبريل.',
      answer: 'im',
      distractors: ['am', 'um'],
      explanation: 'مع الشهور نستعمل [[im]]: [[im April]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقرأ: [[am 3. Mai]]؟',
      answer: 'am dritten Mai',
      distractors: ['am dreiten Mai', 'am drei Mai'],
      optionsAreGerman: true,
      explanation: '3. = [[dritte]] (شاذّ)، ومع [[am]] تصبح النهاية [[-en]]: [[am dritten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'الموعد يناسبك. ماذا تقول؟',
      answer: 'Das passt gut.',
      distractors: ['Leider nicht.', 'Ich sage ab.'],
      optionsAreGerman: true,
      explanation: '[[passen]] = يناسب: [[Das passt gut.]]',
    ),
    WordOrderExercise(
      sentence: 'Ich möchte einen Termin vereinbaren.',
      translation: 'أريد أن أحدّد موعداً.',
      explanation:
          '[[möchte]] في المكان الثاني، والمصدر [[vereinbaren]] في الآخر.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Party ist am Freitag ___ acht Uhr.',
      translation: 'الحفلة يوم الجمعة في الثامنة.',
      answer: 'um',
      distractors: ['am', 'im'],
      topic: 'prepositions',
    ),
    FillBlankExercise(
      sentence: '___ Winter ist es kalt.',
      translation: 'في الشتاء الجوّ بارد.',
      answer: 'Im',
      distractors: ['Am', 'Um'],
      topic: 'prepositions',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقرأ: [[der 20. Juli]]؟',
      answer: 'der zwanzigste Juli',
      distractors: ['der zwanzigte Juli', 'der zwanzig Juli'],
      optionsAreGerman: true,
      topic: 'ordinal',
    ),
    FillBlankExercise(
      sentence: 'Ich habe am ___ Januar Geburtstag. (1.)',
      translation: 'عيد ميلادي في الأوّل من يناير.',
      answer: 'ersten',
      distractors: ['einten', 'erste'],
      topic: 'ordinal',
    ),
    MultipleChoiceExercise(
      prompt: 'لا تستطيع الحضور إلى الموعد. ماذا تقول؟',
      answer: 'Ich muss den Termin leider absagen.',
      distractors: [
        'Der Termin passt mir gut.',
        'Ich möchte einen Termin vereinbaren.',
      ],
      optionsAreGerman: true,
      topic: 'booking',
    ),
  ],
  support: [
    // ── um / am / im ──
    FillBlankExercise(
      sentence: 'Der Zug fährt ___ 9:15 Uhr.',
      translation: 'القطار ينطلق في 9:15.',
      answer: 'um',
      distractors: ['am', 'im'],
      topic: 'prepositions',
      explanation: 'مع الساعة: [[um]].',
    ),
    FillBlankExercise(
      sentence: 'Wir fahren ___ Sommer nach Italien.',
      translation: 'نسافر في الصيف إلى إيطاليا.',
      answer: 'im',
      distractors: ['am', 'um'],
      topic: 'prepositions',
      explanation: 'مع الفصول: [[im]].',
    ),
    FillBlankExercise(
      sentence: 'Ich lerne ___ Abend.',
      translation: 'أتعلّم في المساء.',
      answer: 'am',
      distractors: ['im', 'um'],
      topic: 'prepositions',
      explanation:
          'مع أجزاء اليوم: [[am Morgen, am Abend]]. لكن: [[in der Nacht]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة؟',
      answer: 'in der Nacht',
      distractors: ['am Nacht', 'im Nacht'],
      optionsAreGerman: true,
      topic: 'prepositions',
      explanation: '[[Nacht]] استثناء: [[in der Nacht]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die Praxis ist ___ Montag geöffnet.]] (ابتداءً من)',
      answer: 'ab',
      topic: 'prepositions',
      explanation: '[[ab]] = ابتداءً من: [[ab Montag]].',
    ),
    // ── الترتيبي ──
    MultipleChoiceExercise(
      prompt: 'ما الترتيبي للرقم 7؟',
      answer: 'siebte',
      distractors: ['siebente', 'siebzigste'],
      optionsAreGerman: true,
      topic: 'ordinal',
      explanation: '7 شاذّ: [[der siebte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقرأ: [[am 4. Oktober]]؟',
      answer: 'am vierten Oktober',
      distractors: ['am vierte Oktober', 'am vierzigsten Oktober'],
      optionsAreGerman: true,
      topic: 'ordinal',
      explanation: '4 + [[-te]] = [[vierte]]، ومع [[am]]: [[am vierten]].',
    ),
    FillBlankExercise(
      sentence: 'Heute ist der ___ Juni. (3.)',
      translation: 'اليوم الثالث من يونيو.',
      answer: 'dritte',
      distractors: ['dreite', 'dritten'],
      topic: 'ordinal',
      explanation:
          '3 شاذّ: [[dritte]]. وبعد [[der]] (دون [[am]]) تكون النهاية [[-e]].',
    ),
    TypingExercise(
      prompt: 'اكتب الترتيبي للرقم 1 بعد [[der]]: [[der ___ Mai]]',
      answer: 'erste',
      topic: 'ordinal',
      explanation: '1 شاذّ: [[der erste]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقرأ: [[der 31. Dezember]]؟',
      answer: 'der einunddreißigste Dezember',
      distractors: [
        'der einunddreißigte Dezember',
        'der einsunddreißigste Dezember',
      ],
      optionsAreGerman: true,
      topic: 'ordinal',
      explanation: 'من 20 فما فوق [[-ste]]: [[einunddreißigste]].',
    ),
    // ── تحديد موعد ──
    MultipleChoiceExercise(
      prompt: 'تريد أن تسأل الطبيب عن وقت مناسب يوم الأربعاء. ماذا تقول؟',
      answer: 'Haben Sie am Mittwoch Zeit?',
      distractors: [
        'Wie spät ist es am Mittwoch?',
        'Ist Mittwoch ein Feiertag?',
      ],
      optionsAreGerman: true,
      topic: 'booking',
      explanation: '[[Haben Sie … Zeit?]] = هل عندك وقت …؟',
    ),
    FillBlankExercise(
      sentence: 'Geht es um zehn? – Ja, das ___ gut.',
      translation: 'هل تناسب العاشرة؟ – نعم، هذا يناسب تماماً.',
      answer: 'passt',
      distractors: ['kommt', 'sagt'],
      topic: 'booking',
      explanation: '[[Das passt gut.]] = هذا يناسب تماماً.',
    ),
    FillBlankExercise(
      sentence: 'Können wir den Termin auf Freitag ___?',
      translation: 'هل يمكن أن نؤجّل الموعد إلى الجمعة؟',
      answer: 'verschieben',
      distractors: ['absagen', 'passen'],
      topic: 'booking',
      explanation:
          '[[verschieben]] = يؤجّل (إلى وقت آخر). أما [[absagen]] فيلغي.',
    ),
    WordOrderExercise(
      sentence: 'Leider habe ich am Montag keine Zeit.',
      translation: 'للأسف ليس عندي وقت يوم الاثنين.',
      topic: 'booking',
      explanation: 'بعد [[Leider]] يأتي الفعل [[habe]] ثم [[ich]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة «يلغي»: [[Ich muss den Termin ___.]]',
      answer: 'absagen',
      topic: 'booking',
      explanation: '[[absagen]] = يلغي، وبعد [[muss]] يأتي المصدر في الآخر.',
    ),
  ],
  words: a1AppointmentsWords,
);
