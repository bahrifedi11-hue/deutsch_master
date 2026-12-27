import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_food.dart';

const a1Food = Lesson(
  id: 'a1-19-food',
  levelCode: 'A1',
  title: 'الأكل والشرب',
  titleGerman: 'Essen und Trinken',
  sections: [
    ExplanationSection(
      title: 'mögen: أحبّ',
      body:
          '[[mögen]] فعل شاذّ، ويأخذ مفعولاً به (Akkusativ): [[Ich mag Käse.]] '
          '[[Ich mag keinen Fisch.]]',
      phrases: [
        Phrase('ich mag · du magst · er mag', 'أحبّ · تحبّ · يحبّ'),
        Phrase('wir mögen · ihr mögt · sie mögen', 'نحبّ · تحبّون · يحبّون'),
      ],
    ),
    ExplanationSection(
      title: 'gern ← lieber ← am liebsten',
      body:
          'مع فعل آخر نستعمل [[gern]] (بحبّ)، ثم [[lieber]] للتفضيل، و[[am liebsten]] '
          'لأكثر شيء:\n'
          '[[Ich esse gern Obst, lieber Gemüse, am liebsten Suppe.]]\n'
          'و[[nicht gern]] = لا أحبّ: [[Ich koche nicht gern.]]',
      phrases: [
        Phrase('Ich trinke gern Tee.', 'أحبّ شرب الشاي.'),
        Phrase('Ich trinke lieber Saft.', 'أفضّل العصير.'),
        Phrase('Am liebsten trinke ich Wasser.', 'أكثر ما أحبّ شربه الماء.'),
      ],
    ),
    ExplanationSection(
      title: 'ما أأكل وما لا آكل',
      body:
          'للحديث عن طعامك:\n'
          '[[Ich esse kein Schweinefleisch.]] · [[Ich esse vegetarisch.]] · '
          '[[Ich trinke keinen Alkohol.]]\n'
          'لاحظ: [[kein]] لأنّ الاسم بلا أداة.',
    ),
  ],
  examples: [
    Phrase('Was isst du zum Frühstück?', 'ماذا تأكل في الفطور؟'),
    Phrase(
      'Ich esse ein Brötchen mit Butter und Marmelade.',
      'آكل رغيفاً صغيراً بالزبدة والمربّى.',
    ),
    Phrase(
      'Magst du Nudeln? – Ja, sehr gern!',
      'هل تحبّ المعكرونة؟ – نعم، كثيراً!',
    ),
    Phrase(
      'Ich esse lieber Hähnchen als Rindfleisch.',
      'أفضّل الدجاج على لحم البقر.',
    ),
    Phrase(
      'Zum Abendessen gibt es Suppe und Salat.',
      'على العشاء يوجد حساء وسلطة.',
    ),
    Phrase(
      'Er isst kein Fleisch. Er ist Vegetarier.',
      'لا يأكل اللحم. هو نباتي.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich ___ keinen Fisch.',
      translation: 'لا أحبّ السمك.',
      answer: 'mag',
      distractors: ['möge', 'mage'],
      explanation: '[[mögen]] مع [[ich]]: [[mag]] بلا نهاية.',
    ),
    FillBlankExercise(
      sentence: '___ du Kartoffeln?',
      translation: 'هل تحبّ البطاطا؟',
      answer: 'Magst',
      distractors: ['Mögst', 'Mag'],
      explanation: '[[mögen]] مع [[du]]: [[magst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكثر ما تحبّ شربه الشاي. ماذا تقول؟',
      answer: 'Am liebsten trinke ich Tee.',
      distractors: [
        'Gern trinke ich Tee am.',
        'Lieber trinke ich Tee am liebsten.',
      ],
      optionsAreGerman: true,
      explanation:
          '[[am liebsten]] = أكثر شيء أحبّه، ثم الفعل [[trinke]] ثانياً.',
    ),
    FillBlankExercise(
      sentence: 'Ich esse ___ Schweinefleisch.',
      translation: 'لا آكل لحم الخنزير.',
      answer: 'kein',
      distractors: ['nicht', 'keinen'],
      explanation: 'اسم بلا أداة ننفيه بـ[[kein]]. و[[das Schweinefleisch]] محايد: [[kein]].',
    ),
    WordOrderExercise(
      sentence: 'Ich esse gern Obst.',
      translation: 'أحبّ أكل الفواكه.',
      explanation: '[[gern]] بعد الفعل: [[Ich esse gern …]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir ___ Salat.',
      translation: 'نحن نحبّ السلطة.',
      answer: 'mögen',
      distractors: ['mag', 'mögt'],
      topic: 'moegen',
    ),
    FillBlankExercise(
      sentence: 'Er ___ keine Suppe.',
      translation: 'لا يحبّ الحساء.',
      answer: 'mag',
      distractors: ['mögt', 'magt'],
      topic: 'moegen',
    ),
    FillBlankExercise(
      sentence: 'Ich trinke gern Tee, aber ___ trinke ich Kaffee.',
      translation: 'أحبّ الشاي، لكنّي أفضّل القهوة.',
      answer: 'lieber',
      distractors: ['gern', 'am liebsten'],
      topic: 'gern',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich koche nicht gern.',
      distractors: ['Ich koche kein gern.', 'Ich nicht gern koche.'],
      optionsAreGerman: true,
      topic: 'gern',
    ),
    FillBlankExercise(
      sentence: 'Sie isst ___ Fleisch. Sie ist Vegetarierin.',
      translation: 'لا تأكل اللحم. هي نباتية.',
      answer: 'kein',
      distractors: ['nicht', 'keine'],
      topic: 'diet',
    ),
  ],
  support: [
    // ── mögen ──
    FillBlankExercise(
      sentence: 'Ihr ___ Nudeln, oder?',
      translation: 'أنتم تحبّون المعكرونة، أليس كذلك؟',
      answer: 'mögt',
      distractors: ['mögen', 'magt'],
      topic: 'moegen',
      explanation: '[[mögen]] مع [[ihr]]: [[mögt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[sie]] (هي) + [[mögen]]',
      answer: 'sie mag',
      distractors: ['sie mögt', 'sie magt'],
      optionsAreGerman: true,
      topic: 'moegen',
      explanation: 'مع [[er/sie/es]] بلا نهاية: [[sie mag]].',
    ),
    FillBlankExercise(
      sentence: 'Ich mag ___ Salat.',
      translation: 'أحبّ السلطة.',
      answer: 'den',
      distractors: ['der', 'dem'],
      topic: 'moegen',
      explanation:
          '[[mögen]] يأخذ Akkusativ، و[[der Salat]] مذكّر: [[den Salat]].',
    ),
    WordOrderExercise(
      sentence: 'Magst du Eier zum Frühstück?',
      translation: 'هل تحبّ البيض في الفطور؟',
      topic: 'moegen',
      explanation: 'سؤال نعم/لا: [[Magst]] أولاً ثم [[du]].',
    ),
    TypingExercise(
      prompt: 'اكتب [[mögen]] مع [[du]]',
      answer: 'magst',
      topic: 'moegen',
      explanation:
          '[[mögen]] شاذّ: مع المفرد تصير [[ö]] ← [[a]]، ومع [[du]] النهاية '
          '[[-st]]: [[du magst]].',
    ),
    // ── gern / lieber / am liebsten ──
    MultipleChoiceExercise(
      prompt: 'رتّب من الأقل إلى الأكثر:',
      answer: 'gern → lieber → am liebsten',
      distractors: [
        'lieber → gern → am liebsten',
        'am liebsten → gern → lieber',
      ],
      optionsAreGerman: true,
      topic: 'gern',
      explanation: '[[gern]] أحبّ، [[lieber]] أفضّل، [[am liebsten]] أكثر شيء.',
    ),
    FillBlankExercise(
      sentence: 'Was isst du ___? – Pizza!',
      translation: 'ماذا تحبّ أن تأكل أكثر شيء؟ – البيتزا!',
      answer: 'am liebsten',
      distractors: ['lieber', 'gern'],
      topic: 'gern',
      explanation: 'نسأل عن الطعام المفضّل بـ[[am liebsten]].',
    ),
    WordOrderExercise(
      sentence: 'Ich trinke lieber Wasser.',
      translation: 'أفضّل شرب الماء.',
      topic: 'gern',
      explanation: '[[lieber]] بعد الفعل مثل [[gern]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Ich esse nicht gern Fisch.',
      answer: 'لا أحبّ أكل السمك.',
      distractors: ['لا آكل السمك أبداً.', 'أحبّ السمك كثيراً.'],
      topic: 'gern',
      explanation: '[[nicht gern]] = لا أحبّ.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich trinke ___ Saft.]] (أحبّ)',
      answer: 'gern',
      topic: 'gern',
      explanation: '[[gern]] بعد الفعل: [[Ich trinke gern Saft.]]',
    ),
    // ── النظام الغذائي ──
    MultipleChoiceExercise(
      prompt: 'أنت لا تأكل اللحم. ماذا تقول؟',
      answer: 'Ich esse vegetarisch.',
      distractors: ['Ich esse viel Fleisch.', 'Ich mag Rindfleisch.'],
      optionsAreGerman: true,
      topic: 'diet',
      explanation: '[[vegetarisch]] = نباتي.',
    ),
    FillBlankExercise(
      sentence: 'Ich trinke ___ Kaffee.',
      translation: 'لا أشرب القهوة.',
      answer: 'keinen',
      distractors: ['kein', 'nicht'],
      topic: 'diet',
      explanation: '[[der Kaffee]] مذكّر ومفعول به: [[keinen Kaffee]].',
    ),
    FillBlankExercise(
      sentence: 'Wir essen ___ Zucker.',
      translation: 'لا نأكل السكّر.',
      answer: 'keinen',
      distractors: ['keine', 'nicht'],
      topic: 'diet',
      explanation: '[[der Zucker]] مذكّر: [[keinen Zucker]].',
    ),
    WordOrderExercise(
      sentence: 'Mein Vater isst keine Eier.',
      translation: 'أبي لا يأكل البيض.',
      topic: 'diet',
      explanation: 'الجمع [[Eier]] ننفيه بـ[[keine]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich esse ___ Schweinefleisch.]]',
      answer: 'kein',
      topic: 'diet',
      explanation: '[[das Schweinefleisch]] محايد: [[kein]].',
    ),
  ],
  words: a1FoodWords,
);
