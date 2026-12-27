import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_advice.dart';

const b1Advice = Lesson(
  id: 'b1-35-advice',
  levelCode: 'B1',
  title: 'نصائح ضدّ الضغط: لو كنت مكانك …',
  titleGerman: 'Ratschläge und Vorschläge',
  sections: [
    ExplanationSection(
      title: 'أربع طرق للنصيحة',
      body: 'كلّها مع Konjunktiv II، لأنّه ألطف من الأمر:',
      phrases: [
        Phrase('Du solltest mehr schlafen.', 'ينبغي أن تنام أكثر.'),
        Phrase(
          'An deiner Stelle würde ich zum Arzt gehen.',
          'لو كنت مكانك لذهبت إلى الطبيب.',
        ),
        Phrase(
          'Wenn ich du wäre, würde ich weniger arbeiten.',
          'لو كنت أنت لعملت أقلّ.',
        ),
        Phrase(
          'Es wäre besser, wenn du mit ihr reden würdest.',
          'من الأفضل أن تتكلّم معها.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'اقتراحات',
      body: 'لنقترح شيئاً على صديق أو زميل نستعمل هذه الجمل:',
      phrases: [
        Phrase('Du könntest einen Spaziergang machen.', 'يمكنك أن تقوم بنزهة.'),
        Phrase(
          'Wie wäre es mit einem Kaffee?',
          'ما رأيك في قهوة؟ (mit + Dativ)',
        ),
        Phrase(
          'Hast du schon mal daran gedacht, Yoga zu machen?',
          'هل فكّرت في ممارسة اليوغا؟',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الترتيب',
      body:
          'بعد [[an deiner Stelle]] يأتي الفعل مباشرة: [[An deiner Stelle '
          'würde ich …]]\n'
          'ونغيّر الكلمة حسب الشخص: [[an deiner / Ihrer / seiner Stelle]].',
    ),
    ExplanationSection(
      title: 'الردّ',
      body:
          '[[Das ist eine gute Idee!]] · [[Das könnte ich versuchen.]] · '
          '[[Das ist lieb gemeint, aber …]]',
    ),
  ],
  examples: [
    Phrase(
      'An deiner Stelle würde ich eine Pause machen.',
      'لو كنت مكانك لأخذت استراحة.',
    ),
    Phrase(
      'Sie sollten nicht so viel Kaffee trinken.',
      'ينبغي ألّا تشربوا قهوة كثيرة.',
    ),
    Phrase(
      'Wie wäre es mit einem freien Wochenende?',
      'ما رأيك في عطلة نهاية أسبوع حرّة؟',
    ),
    Phrase(
      'Es wäre besser, wenn du das Handy ausmachen würdest.',
      'من الأفضل أن تطفئ الهاتف.',
    ),
    Phrase(
      'Du könntest mit deinem Chef sprechen.',
      'يمكنك أن تتكلّم مع مديرك.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'An ___ Stelle würde ich früher ins Bett gehen.',
      translation: 'لو كنت مكانك لذهبت إلى النوم أبكر.',
      answer: 'deiner',
      distractors: ['dein', 'deinen'],
      explanation:
          '[[die Stelle]] مؤنّث، و[[an]] هنا مع Dativ: [[an deiner '
          'Stelle]].',
    ),
    FillBlankExercise(
      sentence: 'Du ___ weniger arbeiten, du siehst müde aus.',
      translation: 'ينبغي أن تعمل أقلّ، يبدو عليك التعب.',
      answer: 'solltest',
      distractors: ['solltet', 'sollten'],
      explanation: 'النصيحة اللطيفة مع Konjunktiv II: [[solltest]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل الاقتراح: [[Wie wäre es ___?]]',
      answer: 'mit einem Spaziergang',
      distractors: ['mit einen Spaziergang', 'für einen Spaziergang'],
      optionsAreGerman: true,
      explanation: '[[Wie wäre es mit]] + Dativ: [[einem Spaziergang]].',
    ),
    WordOrderExercise(
      sentence: 'An deiner Stelle würde ich den Chef fragen.',
      translation: 'لو كنت مكانك لسألت المدير.',
      explanation: 'بعد [[an deiner Stelle]] يأتي [[würde]] مباشرة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Es ___ besser, wenn du mehr schlafen würdest.]] (sein)',
      answer: 'wäre',
      explanation: 'نصيحة لطيفة: [[es wäre besser, wenn …]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'An Ihrer Stelle ___ ich einen Anwalt fragen.',
      translation: 'لو كنت مكانكم لسألت محامياً.',
      answer: 'würde',
      distractors: ['werde', 'wurde'],
      topic: 'stelle',
    ),
    FillBlankExercise(
      sentence: 'Ihr ___ mehr Wasser trinken.',
      translation: 'ينبغي أن تشربوا ماء أكثر.',
      answer: 'solltet',
      distractors: ['sollten', 'solltest'],
      topic: 'solltest',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة هي اقتراح لطيف؟',
      answer: 'Wie wäre es mit einer Pause?',
      distractors: [
        'Mach sofort eine Pause!',
        'Warum machst du nie eine Pause?',
      ],
      optionsAreGerman: true,
      topic: 'proposal',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Hast du schon mal daran gedacht, ___?]]',
      answer: 'Sport zu machen',
      distractors: ['Sport machen', 'du machst Sport'],
      optionsAreGerman: true,
      topic: 'proposal',
    ),
    WordOrderExercise(
      sentence: 'Wenn ich du wäre, würde ich kündigen.',
      translation: 'لو كنت أنت لاستقلت.',
      topic: 'stelle',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Wenn ich du ___, würde ich das Angebot annehmen.',
      translation: 'لو كنت أنت لقبلت العرض.',
      answer: 'wäre',
      distractors: ['bin', 'hätte'],
      topic: 'stelle',
      explanation:
          'نتخيّل شيئاً غير حقيقي (أنا لست أنت)، فنستعمل Konjunktiv II من '
          '[[sein]]: [[wenn ich du wäre]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'An deiner Stelle würde ich warten.',
      distractors: [
        'An deiner Stelle ich würde warten.',
        'An deiner Stelle würde ich zu warten.',
      ],
      optionsAreGerman: true,
      topic: 'stelle',
      explanation: 'الفعل بعد [[an deiner Stelle]] مباشرة، والمصدر بلا [[zu]].',
    ),
    TypingExercise(
      prompt:
          'أكمل (صيغة الاحترام): [[An ___ Stelle würde ich das nicht '
          'unterschreiben.]]',
      answer: 'Ihrer',
      topic: 'stelle',
      explanation: 'مع [[Sie]]: [[an Ihrer Stelle]].',
    ),
    WordOrderExercise(
      sentence: 'An seiner Stelle wäre ich auch böse.',
      translation: 'لو كنت مكانه لغضبت أنا أيضاً.',
      topic: 'stelle',
      explanation: '[[wäre]] مباشرة بعد [[an seiner Stelle]].',
    ),
    FillBlankExercise(
      sentence: 'Man ___ nicht jeden Tag Überstunden machen.',
      translation: 'لا ينبغي العمل ساعات إضافية كلّ يوم.',
      answer: 'sollte',
      distractors: ['sollten', 'sollst'],
      topic: 'solltest',
      explanation: '[[man]] مع صيغة [[er]]: [[sollte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة ألطف؟',
      answer: 'Du solltest zum Arzt gehen.',
      distractors: ['Geh zum Arzt!', 'Du musst zum Arzt gehen!'],
      optionsAreGerman: true,
      topic: 'solltest',
      explanation: '[[solltest]] نصيحة، والأمر أقوى منها.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie ___ sich ausruhen, Herr Lang.]] (ينبغي)',
      answer: 'sollten',
      topic: 'solltest',
      explanation: 'مع [[Sie]]: [[sollten]].',
    ),
    WordOrderExercise(
      sentence: 'Du solltest dir mehr Zeit für dich nehmen.',
      alsoCorrect: ['Du solltest dir für dich mehr Zeit nehmen.'],
      translation: 'ينبغي أن تخصّص وقتاً أكثر لنفسك.',
      topic: 'solltest',
      explanation: '[[solltest]] في المكان الثاني، و[[nehmen]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ zusammen kochen. Was denkst du?',
      translation: 'يمكننا أن نطبخ معاً. ما رأيك؟',
      answer: 'könnten',
      distractors: ['konnten', 'können wir'],
      topic: 'proposal',
      explanation: 'اقتراح لطيف مع Konjunktiv II: [[könnten]].',
    ),
    FillBlankExercise(
      sentence: 'Wie wäre es mit ___ Tasse Tee?',
      translation: 'ما رأيك في فنجان شاي؟',
      answer: 'einer',
      distractors: ['eine', 'einem'],
      topic: 'proposal',
      explanation: '[[mit]] + Dativ، و[[die Tasse]] مؤنّث: [[einer Tasse]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ ردّ يقبل الاقتراح؟',
      german: 'Wir könnten ans Meer fahren.',
      answer: 'Das ist eine gute Idee!',
      distractors: [
        'Das ist lieb gemeint, aber nein.',
        'Das geht leider nicht.',
      ],
      optionsAreGerman: true,
      topic: 'proposal',
      explanation: '[[gute Idee]] تعني القبول.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wie ___ es mit einem Film?]]',
      answer: 'wäre',
      topic: 'proposal',
      explanation:
          'الاقتراح اللطيف بـKonjunktiv II من [[sein]]، ثم [[mit]] + Dativ: '
          '[[Wie wäre es mit …?]]',
    ),
    WordOrderExercise(
      sentence: 'Du könntest mal einen Tag frei nehmen.',
      translation: 'يمكنك أن تأخذ يوم عطلة.',
      topic: 'proposal',
      explanation:
          '[[könntest]] في المكان الثاني، والمصدر [[nehmen]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Es wäre gut, ___.]]',
      answer: 'wenn du sie anrufen würdest',
      distractors: ['wenn du würdest sie anrufen', 'dass du sie anzurufen'],
      optionsAreGerman: true,
      topic: 'proposal',
      explanation: 'الفعل [[würdest]] في آخر جملة [[wenn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ ردّ يرفض الاقتراح بلطف؟',
      answer: 'Das ist lieb gemeint, aber ich habe keine Zeit.',
      distractors: ['Ja, sehr gern!', 'Das mache ich sofort.'],
      optionsAreGerman: true,
      topic: 'proposal',
      explanation: '[[lieb gemeint, aber …]]: رفض لطيف.',
    ),
  ],
  words: b1AdviceWords,
);
