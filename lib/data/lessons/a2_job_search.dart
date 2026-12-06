import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_job_search.dart';

const a2JobSearch = Lesson(
  id: 'a2-26-job-search',
  levelCode: 'A2',
  titleArabic: 'البحث عن عمل: الأمنيات',
  titleGerman: 'Arbeitssuche: Wünsche mit würde, hätte, wäre',
  sections: [
    ExplanationSection(
      title: 'würde gern + المصدر',
      body:
          'للأمنية نستعمل [[würde gern]]، والمصدر في الآخر:\n'
          '[[Ich würde gern im Büro arbeiten.]] (كنت أودّ العمل في مكتب)\n'
          '[[Würdest du gern im Ausland leben?]]',
    ),
    ExplanationSection(
      title: 'hätte gern و wäre gern',
      body:
          'مع [[haben]] و[[sein]] نستعمل صيغتهما مباشرة:\n'
          '[[Ich hätte gern eine feste Stelle.]] (كنت أودّ وظيفة ثابتة)\n'
          '[[Ich wäre gern Krankenpfleger.]] (كنت أودّ أن أكون ممرّضاً)',
    ),
    ExplanationSection(
      title: 'التصريف',
      body: 'الصيغ الثلاث:',
      phrases: [
        Phrase(
          'ich würde · du würdest · er würde · wir würden · ihr würdet',
          'مع فعل آخر في المصدر',
        ),
        Phrase(
          'ich hätte · du hättest · er hätte · wir hätten · ihr hättet',
          'بدل [[haben]]',
        ),
        Phrase(
          'ich wäre · du wärst · er wäre · wir wären · ihr wärt',
          'بدل [[sein]]',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Ich würde gern als Koch arbeiten.',
      'كنت أودّ العمل طبّاخاً.',
    ),
    Phrase(
      'Sie hätte gern einen unbefristeten Vertrag.',
      'كانت تودّ عقداً غير محدّد المدّة.',
    ),
    Phrase(
      'Wir wären gern flexibler.',
      'كنّا نودّ أن نكون أكثر مرونة.',
    ),
    Phrase(
      'Würden Sie gern in der Nachtschicht arbeiten?',
      'هل تودّ العمل في الوردية الليلية؟',
    ),
    Phrase(
      'Ich würde mich gern auf die Stelle bewerben.',
      'أودّ أن أترشّح لهذه الوظيفة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich ___ gern in einem Krankenhaus arbeiten.',
      translation: 'كنت أودّ العمل في مستشفى.',
      answer: 'würde',
      distractors: ['hätte', 'wäre'],
      explanation: 'مع فعل آخر ([[arbeiten]]): [[würde gern]] + المصدر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich ___ gern mehr Geld.]]',
      answer: 'hätte',
      distractors: ['würde', 'wäre'],
      optionsAreGerman: true,
      explanation: 'بدل [[haben]]: [[hätte gern]].',
    ),
    FillBlankExercise(
      sentence: 'Er ___ gern Lehrer.',
      translation: 'كان يودّ أن يكون معلّماً.',
      answer: 'wäre',
      distractors: ['würde', 'hätte'],
      explanation: 'بدل [[sein]]: [[wäre gern]].',
    ),
    WordOrderExercise(
      sentence: 'Ich würde gern im Ausland arbeiten.',
      translation: 'كنت أودّ العمل في الخارج.',
      explanation: '[[würde]] في المكان الثاني، والمصدر في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ du gern einen Minijob?]] (haben)',
      answer: 'Hättest',
      explanation: 'مع [[du]]: [[hättest]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir ___ gern in Teilzeit arbeiten.',
      translation: 'كنّا نودّ العمل بدوام جزئي.',
      answer: 'würden',
      distractors: ['würdet', 'würde'],
      topic: 'wuerde',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie würde gern Ärztin werden.',
      distractors: [
        'Sie würde gern werden Ärztin.',
        'Sie würdet gern Ärztin werden.',
      ],
      optionsAreGerman: true,
      topic: 'wuerde',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ gern eine feste Stelle.',
      translation: 'كنت أودّ وظيفة ثابتة.',
      answer: 'hätte',
      distractors: ['wäre', 'würde'],
      topic: 'haette-waere',
    ),
    FillBlankExercise(
      sentence: '___ du gern selbstständig?',
      translation: 'هل تودّ أن تكون صاحب عمل حرّ؟',
      answer: 'Wärst',
      distractors: ['Hättest', 'Würdest'],
      topic: 'haette-waere',
    ),
    WordOrderExercise(
      sentence: 'Ich hätte gern mehr Berufserfahrung.',
      translation: 'كنت أودّ أن تكون لديّ خبرة مهنية أكثر.',
      topic: 'haette-waere',
    ),
  ],
  support: [
    // ── würde ──
    FillBlankExercise(
      sentence: '___ Sie gern bei uns arbeiten?',
      translation: 'هل تودّ العمل عندنا؟',
      answer: 'Würden',
      distractors: ['Würdest', 'Würde'],
      topic: 'wuerde',
      explanation: 'مع [[Sie]]: [[würden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نستعمل [[würde gern]]؟',
      answer: 'مع فعل آخر في المصدر، للأمنية',
      distractors: ['بدل [[haben]] فقط', 'للماضي'],
      topic: 'wuerde',
      explanation: '[[Ich würde gern reisen.]]',
    ),
    FillBlankExercise(
      sentence: 'Du ___ gern Medizin studieren, oder?',
      translation: 'أنت تودّ دراسة الطبّ، أليس كذلك؟',
      answer: 'würdest',
      distractors: ['würde', 'würden'],
      topic: 'wuerde',
      explanation: 'مع [[du]]: [[würdest]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ihr ___ gern mehr Urlaub machen.]] (werden)',
      answer: 'würdet',
      topic: 'wuerde',
      explanation: 'مع [[ihr]]: [[würdet]].',
    ),
    WordOrderExercise(
      sentence: 'Würdest du gern in Berlin wohnen?',
      translation: 'هل تودّ السكن في برلين؟',
      topic: 'wuerde',
      explanation: 'في السؤال: [[Würdest]] أوّلاً، والمصدر في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Ich würde gern mit Kindern ___.',
      translation: 'كنت أودّ العمل مع الأطفال.',
      answer: 'arbeiten',
      distractors: ['arbeite', 'gearbeitet'],
      topic: 'wuerde',
      explanation: 'بعد [[würde]] المصدر في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Meine Schwester ___ gern als Friseurin arbeiten.]]',
      answer: 'würde',
      distractors: ['würdest', 'würden'],
      optionsAreGerman: true,
      topic: 'wuerde',
      explanation: 'مع [[sie]] (هي): [[würde]].',
    ),
    // ── hätte / wäre ──
    FillBlankExercise(
      sentence: 'Wir ___ gern ein größeres Büro.',
      translation: 'كنّا نودّ مكتباً أكبر.',
      answer: 'hätten',
      distractors: ['wären', 'hättet'],
      topic: 'haette-waere',
      explanation: 'بدل [[haben]] مع [[wir]]: [[hätten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الصيغة بدل [[sein]] للأمنية؟',
      answer: 'wäre',
      distractors: ['hätte', 'würde'],
      optionsAreGerman: true,
      topic: 'haette-waere',
      explanation: '[[Ich wäre gern …]]',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ gern schon fertig mit der Ausbildung.',
      translation: 'كنت أودّ أن أكون قد أنهيت التكوين.',
      answer: 'wäre',
      distractors: ['hätte', 'würde'],
      topic: 'haette-waere',
      explanation: '[[fertig sein]] → [[wäre fertig]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er ___ gern eine Schicht am Morgen.]] (haben)',
      answer: 'hätte',
      topic: 'haette-waere',
      explanation: 'مع [[er]]: [[hätte]].',
    ),
    WordOrderExercise(
      sentence: 'Sie wäre gern Krankenschwester.',
      translation: 'كانت تودّ أن تكون ممرّضة.',
      topic: 'haette-waere',
      explanation: '[[wäre gern]] + المهنة.',
    ),
    FillBlankExercise(
      sentence: 'Ihr ___ gern länger im Urlaub, oder?',
      translation: 'كنتم تودّون أن تكونوا في العطلة مدّة أطول، أليس كذلك؟',
      answer: 'wärt',
      distractors: ['wäre', 'hättet'],
      topic: 'haette-waere',
      explanation: 'مع [[ihr]]: [[wärt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[___ Sie gern einen Termin?]]',
      answer: 'Hätten',
      distractors: ['Wären', 'Hättest'],
      optionsAreGerman: true,
      topic: 'haette-waere',
      explanation: '[[einen Termin haben]] → [[Hätten Sie gern …?]]',
    ),
    FillBlankExercise(
      sentence: 'Die Kinder ___ gern einen Hund.',
      translation: 'كان الأطفال يودّون كلباً.',
      answer: 'hätten',
      distractors: ['hätte', 'wären'],
      topic: 'haette-waere',
      explanation: 'جمع: [[hätten]].',
    ),
  ],
  words: a2JobSearchWords,
);
