import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_health.dart';

const a2Health = Lesson(
  id: 'a2-24-health',
  levelCode: 'A2',
  title: 'الصحّة: النصيحة بـ sollte',
  titleGerman: 'Gesundheit: Ratschläge mit sollte',
  sections: [
    ExplanationSection(
      title: 'النصيحة',
      body:
          'نعطي نصيحة بـ[[sollte]] (Konjunktiv II من [[sollen]])، والمصدر '
          'في الآخر:\n'
          '[[Du solltest mehr schlafen.]] (عليك أن تنام أكثر)\n'
          '[[Sie sollten weniger Zucker essen.]]',
    ),
    ExplanationSection(
      title: 'التصريف',
      body: 'مثل Präteritum من [[sollen]]:',
      phrases: [
        Phrase('ich sollte · du solltest', 'عليّ · عليك'),
        Phrase('er/sie/es sollte', 'عليه / عليها'),
        Phrase('wir sollten · ihr solltet', 'علينا · عليكم'),
        Phrase('sie/Sie sollten', 'عليهم / عليك (للاحترام)'),
      ],
    ),
    ExplanationSection(
      title: 'النفي',
      body:
          'بـ[[nicht]] أو [[kein]]:\n'
          '[[Du solltest nicht so viel rauchen.]]\n'
          '[[Sie sollten keinen Alkohol trinken.]]',
    ),
  ],
  examples: [
    Phrase(
      'Du solltest mehr Obst und Gemüse essen.',
      'عليك أن تأكل فواكه وخضاراً أكثر.',
    ),
    Phrase('Sie sollten jeden Tag spazieren gehen.', 'عليك أن تتمشّى كلّ يوم.'),
    Phrase(
      'Ihr solltet nicht so spät ins Bett gehen.',
      'يجب ألّا تناموا متأخّرين هكذا.',
    ),
    Phrase(
      'Was sollte ich tun, wenn ich nicht schlafen kann?',
      'ماذا عليّ أن أفعل إذا لم أستطع النوم؟',
    ),
    Phrase('Man sollte fettiges Essen vermeiden.', 'يجب تجنّب الأكل الدسم.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Du ___ mehr Wasser trinken.',
      translation: 'عليك أن تشرب ماءً أكثر.',
      answer: 'solltest',
      distractors: ['sollte', 'sollten'],
      explanation: 'مع [[du]]: [[solltest]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie sollten weniger Zucker essen.',
      distractors: [
        'Sie sollten essen weniger Zucker.',
        'Sie sollen weniger Zucker essen sollten.',
      ],
      optionsAreGerman: true,
      explanation: '[[sollten]] في المكان الثاني، والمصدر [[essen]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Er sollte ___ Zigaretten mehr rauchen.',
      translation: 'يجب ألّا يدخّن السجائر بعد الآن.',
      answer: 'keine',
      distractors: ['nicht', 'kein'],
      explanation: 'نفي الاسم بلا أداة: [[keine Zigaretten]].',
    ),
    WordOrderExercise(
      sentence: 'Ihr solltet mehr Sport machen.',
      translation: 'عليكم أن تمارسوا الرياضة أكثر.',
      explanation: 'مع [[ihr]]: [[solltet]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ___ mich gesünder ernähren.]]',
      answer: 'sollte',
      explanation: 'مع [[ich]]: [[sollte]] بلا نهاية.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir ___ öfter zu Fuß gehen.',
      translation: 'علينا أن نمشي على الأقدام أكثر.',
      answer: 'sollten',
      distractors: ['solltet', 'sollte'],
      topic: 'forms',
    ),
    FillBlankExercise(
      sentence: 'Du ___ früher ins Bett gehen.',
      translation: 'عليك أن تذهب إلى السرير أبكر.',
      answer: 'solltest',
      distractors: ['sollst', 'sollte'],
      topic: 'forms',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie sollten mehr schlafen.',
      distractors: [
        'Sie sollten mehr schlafen sollen.',
        'Sie sollten schlafen mehr.',
      ],
      optionsAreGerman: true,
      topic: 'word-order',
    ),
    WordOrderExercise(
      sentence: 'Man sollte nicht so viel Fleisch essen.',
      translation: 'يجب ألّا يأكل المرء الكثير من اللحم.',
      topic: 'word-order',
    ),
    FillBlankExercise(
      sentence: 'Sie sollten ___ Alkohol trinken.',
      translation: 'يجب ألّا تشرب الكحول.',
      answer: 'keinen',
      distractors: ['nicht', 'keine'],
      topic: 'word-order',
    ),
  ],
  support: [
    // ── التصريف ──
    FillBlankExercise(
      sentence: 'Ich ___ abnehmen.',
      translation: 'عليّ أن أخسر بعض الوزن.',
      answer: 'sollte',
      distractors: ['solltest', 'sollten'],
      topic: 'forms',
      explanation: '[[ich sollte]] بلا نهاية.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما صيغة [[sollte]] مع [[ihr]]؟',
      answer: 'solltet',
      distractors: ['sollten', 'solltest'],
      optionsAreGerman: true,
      topic: 'forms',
      explanation:
          'النصيحة بـ[[sollt-]] + النهاية. مع [[ihr]]: [[-et]] ← [[ihr '
          'solltet]].',
    ),
    FillBlankExercise(
      sentence: 'Meine Mutter ___ weniger Kaffee trinken.',
      translation: 'على أمّي أن تشرب قهوة أقلّ.',
      answer: 'sollte',
      distractors: ['solltest', 'sollten'],
      topic: 'forms',
      explanation: 'مع [[sie]] (هي): [[sollte]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Du ___ mehr Obst essen.]]',
      answer: 'solltest',
      topic: 'forms',
      explanation:
          'النصيحة بـ[[sollt-]] + النهاية. مع [[du]]: [[-est]] ← [[du '
          'solltest]].',
    ),
    WordOrderExercise(
      sentence: 'Wir sollten gesünder essen.',
      translation: 'علينا أن نأكل بشكل صحّي أكثر.',
      topic: 'forms',
      explanation:
          'النصيحة بـ[[sollt-]] + النهاية. مع [[wir]]: [[-en]] ← [[wir '
          'sollten]].',
    ),
    FillBlankExercise(
      sentence: 'Herr Weber, Sie ___ Ihren Blutdruck messen.',
      translation: 'سيّد فيبر، عليك أن تقيس ضغط دمك.',
      answer: 'sollten',
      distractors: ['solltest', 'sollte'],
      topic: 'forms',
      explanation: '[[Sie]] للاحترام: [[sollten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نستعمل [[sollte]] وليس [[soll]] في النصيحة؟',
      answer: 'لأنّها أكثر تهذيباً وتعني «من الأفضل أن…»',
      distractors: ['لأنّها للماضي فقط', 'لأنّها للأمر الصارم'],
      topic: 'forms',
      explanation: '[[Du solltest …]] نصيحة لطيفة.',
    ),
    // ── ترتيب الجملة والنفي ──
    FillBlankExercise(
      sentence: 'Du solltest mehr Gemüse ___.',
      translation: 'عليك أن تأكل خضاراً أكثر.',
      answer: 'essen',
      distractors: ['isst', 'gegessen'],
      topic: 'word-order',
      explanation: 'المصدر في آخر الجملة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي المصدر مع [[sollte]]؟',
      answer: 'في آخر الجملة',
      distractors: ['بعد [[sollte]] مباشرة', 'في أوّل الجملة'],
      topic: 'word-order',
      explanation: '[[Du solltest jeden Tag Sport machen.]]',
    ),
    FillBlankExercise(
      sentence: 'Du solltest ___ so viel Fast Food essen.',
      translation: 'يجب ألّا تأكل الوجبات السريعة كثيراً.',
      answer: 'nicht',
      distractors: ['kein', 'keine'],
      topic: 'word-order',
      explanation: 'قبل [[so viel]] نستعمل [[nicht]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie sollten ___ Zigaretten rauchen.]] (النفي)',
      answer: 'keine',
      topic: 'word-order',
      explanation: 'نفي اسم بلا أداة: [[keine Zigaretten]].',
    ),
    WordOrderExercise(
      sentence: 'Du solltest abends nicht so viel essen.',
      translation: 'يجب ألّا تأكل كثيراً في المساء.',
      topic: 'word-order',
      explanation: '[[nicht]] قبل [[so viel]]، والمصدر في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Wenn du müde bist, solltest du früher ___.',
      translation: 'إذا كنت متعباً فعليك أن تنام أبكر.',
      answer: 'schlafen',
      distractors: ['schläfst', 'geschlafen'],
      topic: 'word-order',
      explanation: 'المصدر [[schlafen]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ihr solltet keine Süßigkeiten essen.',
      distractors: [
        'Ihr solltet nicht Süßigkeiten essen.',
        'Ihr solltet essen keine Süßigkeiten.',
      ],
      optionsAreGerman: true,
      topic: 'word-order',
      explanation: '[[keine Süßigkeiten]]، والمصدر في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Man sollte jeden Tag acht Stunden ___.',
      translation: 'يجب أن ينام المرء ثماني ساعات كلّ يوم.',
      answer: 'schlafen',
      distractors: ['schläft', 'schlaft'],
      topic: 'word-order',
      explanation: 'المصدر في الآخر.',
    ),
  ],
  words: a2HealthWords,
);
