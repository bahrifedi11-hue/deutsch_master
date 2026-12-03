import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_plural.dart';

const a1Plural = Lesson(
  id: 'a1-07-plural',
  levelCode: 'A1',
  titleArabic: 'الجمع',
  titleGerman: 'Plural',
  sections: [
    ExplanationSection(
      title: 'أداة الجمع: die دائماً',
      body:
          'في الجمع الأداة دائماً [[die]]، مهما كان جنس المفرد: '
          '[[der Schuh → die Schuhe]]، [[das Hemd → die Hemden]].\n'
          'ولا نكرة في الجمع: [[ein Rock → Röcke]] (تنانير)، دون أداة.',
    ),
    ExplanationSection(
      title: 'أنماط الجمع',
      body: 'لا توجد قاعدة واحدة، لكن هذه أشهر الأنماط:',
      phrases: [
        Phrase('-e: der Schuh → die Schuhe', 'حذاء ← أحذية'),
        Phrase('-(e)n: die Jacke → die Jacken', 'سترة ← سترات'),
        Phrase('-er: das Kleid → die Kleider', 'فستان ← فساتين'),
        Phrase('-s: das T-Shirt → die T-Shirts', 'كلمات أجنبية'),
        Phrase('—: der Pullover → die Pullover', 'بلا تغيير'),
        Phrase('¨: der Mantel → die Mäntel', 'Umlaut فقط'),
        Phrase('¨-e: der Rock → die Röcke', 'Umlaut و -e'),
      ],
    ),
    ExplanationSection(
      title: 'نصائح للحفظ',
      body:
          '- أغلب الأسماء المؤنّثة تأخذ [[-n]] أو [[-en]]: [[die Hose → Hosen]].\n'
          '- الأسماء المذكّرة والمحايدة المنتهية بـ[[-er]] و[[-el]] غالباً لا '
          'تتغيّر: [[der Pullover → Pullover]]، [[der Gürtel → Gürtel]].\n'
          '- كثير من المذكّر يأخذ [[-e]]، وأحياناً Umlaut: [[der Hut → Hüte]].\n'
          'لذلك نحفظ الجمع مع الاسم: [[der Hut, die Hüte]].',
    ),
  ],
  examples: [
    Phrase('Ich habe zwei Jacken.', 'عندي سترتان.'),
    Phrase('Die Schuhe sind zu klein.', 'الحذاء صغير جداً.'),
    Phrase('Im Schrank sind drei Mäntel.', 'في الخزانة ثلاثة معاطف.'),
    Phrase('Wo sind die Socken?', 'أين الجوارب؟'),
    Phrase('Er kauft zwei Hemden.', 'يشتري قميصين.'),
    Phrase('Die Pullover kosten 30 Euro.', 'الكنزات ثمنها 30 يورو.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما جمع [[der Schuh]]؟',
      answer: 'die Schuhe',
      distractors: ['der Schuhe', 'die Schuhen'],
      optionsAreGerman: true,
      explanation: 'الجمع [[Schuhe]] بـ[[-e]]، وأداة الجمع دائماً [[die]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جمع [[der Mantel]]؟',
      answer: 'die Mäntel',
      distractors: ['die Mantels', 'die Mantele'],
      optionsAreGerman: true,
      explanation:
          '[[Mantel]] ينتهي بـ[[-el]]، فلا نضيف نهاية، لكن يتغيّر [[a]] إلى [[ä]]: '
          '[[die Mäntel]].',
    ),
    FillBlankExercise(
      sentence: '___ Jacken sind im Schrank.',
      translation: 'السترات في الخزانة.',
      answer: 'Die',
      distractors: ['Der', 'Das'],
      explanation: 'في الجمع الأداة دائماً [[die]].',
    ),
    FillBlankExercise(
      sentence: 'Ich kaufe zwei ___.',
      translation: 'أشتري سروالين.',
      answer: 'Hosen',
      distractors: ['Hose', 'Hoses'],
      explanation:
          '[[die Hose]] مؤنّث ينتهي بـ[[-e]]، فيأخذ [[-n]]: [[Hosen]].',
    ),
    TypingExercise(
      prompt: 'اكتب جمع [[das Hemd]] (دون الأداة)',
      answer: 'Hemden',
      explanation: '[[das Hemd → die Hemden]] بـ[[-en]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ Stiefel sind schwarz.',
      translation: 'الجزمات سوداء.',
      answer: 'Die',
      distractors: ['Der', 'Eine'],
      topic: 'die-plural',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جمع [[die Socke]]؟',
      answer: 'die Socken',
      distractors: ['die Sockes', 'die Söcke'],
      optionsAreGerman: true,
      topic: 'patterns',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جمع [[das T-Shirt]]؟',
      answer: 'die T-Shirts',
      distractors: ['die T-Shirte', 'die T-Shirten'],
      optionsAreGerman: true,
      topic: 'patterns',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جمع [[der Hut]]؟',
      answer: 'die Hüte',
      distractors: ['die Huten', 'die Hut'],
      optionsAreGerman: true,
      topic: 'umlaut',
    ),
    FillBlankExercise(
      sentence: 'Er hat drei ___.',
      translation: 'عنده ثلاث بدلات.',
      answer: 'Anzüge',
      distractors: ['Anzuge', 'Anzügen'],
      topic: 'umlaut',
    ),
  ],
  support: [
    // ── die في الجمع ──
    FillBlankExercise(
      sentence: '___ Hemden sind sauber.',
      translation: 'القمصان نظيفة.',
      answer: 'Die',
      distractors: ['Das', 'Der'],
      topic: 'die-plural',
      explanation:
          'المفرد [[das Hemd]]، لكن الجمع دائماً بـ[[die]]: [[die Hemden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich habe Handschuhe.',
      distractors: ['Ich habe eine Handschuhe.', 'Ich habe ein Handschuhe.'],
      optionsAreGerman: true,
      topic: 'die-plural',
      explanation: 'لا نكرة في الجمع: [[Ich habe Handschuhe.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Mäntel]] (جمع)؟',
      answer: 'die',
      distractors: ['der', 'das'],
      optionsAreGerman: true,
      topic: 'die-plural',
      explanation:
          'المفرد [[der Mantel]]، والجمع [[die Mäntel]]. كل جمع أداته [[die]].',
    ),
    WordOrderExercise(
      sentence: 'Die Schals sind sehr lang.',
      translation: 'الأوشحة طويلة جداً.',
      topic: 'die-plural',
      explanation: 'الجمع [[die Schals]]، والفعل في الجمع [[sind]].',
    ),
    TypingExercise(
      prompt: 'اكتب أداة الجمع: [[___ Röcke]]',
      answer: 'die',
      topic: 'die-plural',
      explanation: 'كل الأسماء في الجمع أداتها [[die]].',
    ),
    // ── الأنماط ──
    MultipleChoiceExercise(
      prompt: 'ما جمع [[die Bluse]]؟',
      answer: 'die Blusen',
      distractors: ['die Bluses', 'die Bluse'],
      optionsAreGerman: true,
      topic: 'patterns',
      explanation:
          'المؤنّث المنتهي بـ[[-e]] يأخذ غالباً [[-n]]: [[die Blusen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جمع [[der Pullover]]؟',
      answer: 'die Pullover',
      distractors: ['die Pullovers', 'die Pulloveren'],
      optionsAreGerman: true,
      topic: 'patterns',
      explanation:
          'المذكّر المنتهي بـ[[-er]] غالباً لا يتغيّر: [[die Pullover]].',
    ),
    FillBlankExercise(
      sentence: 'Ich brauche zwei ___.',
      translation: 'أحتاج حزامين.',
      answer: 'Gürtel',
      distractors: ['Gürtels', 'Gürteln'],
      topic: 'patterns',
      explanation:
          '[[der Gürtel]] ينتهي بـ[[-el]]، والجمع [[Gürtel]] بلا تغيير.',
    ),
    FillBlankExercise(
      sentence: 'Wir haben zwei ___.',
      translation: 'عندنا مظلّتان.',
      answer: 'Regenschirme',
      distractors: ['Regenschirmen', 'Regenschirms'],
      topic: 'patterns',
      explanation: '[[der Regenschirm → die Regenschirme]] بـ[[-e]].',
    ),
    TypingExercise(
      prompt: 'اكتب جمع [[die Mütze]] (دون الأداة)',
      answer: 'Mützen',
      topic: 'patterns',
      explanation: 'مؤنّث بـ[[-e]] ← [[-n]]: [[Mützen]].',
    ),
    // ── Umlaut ──
    MultipleChoiceExercise(
      prompt: 'ما جمع [[der Rock]]؟',
      answer: 'die Röcke',
      distractors: ['die Rocke', 'die Rocks'],
      optionsAreGerman: true,
      topic: 'umlaut',
      explanation: '[[Rock]] يأخذ Umlaut و[[-e]]: [[o → ö]]، [[die Röcke]].',
    ),
    FillBlankExercise(
      sentence: 'Im Flur hängen zwei ___.',
      translation: 'في الممرّ معطفان معلّقان.',
      answer: 'Mäntel',
      distractors: ['Mantel', 'Mantels'],
      topic: 'umlaut',
      explanation: '[[der Mantel → die Mäntel]]: Umlaut فقط.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جمع [[das Buch]]؟',
      answer: 'die Bücher',
      distractors: ['die Buchen', 'die Buche'],
      optionsAreGerman: true,
      topic: 'umlaut',
      explanation: '[[Buch]] يأخذ [[-er]] مع Umlaut: [[die Bücher]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما مفرد [[die Hüte]]؟',
      answer: 'der Hut',
      distractors: ['der Hüt', 'die Hüt'],
      optionsAreGerman: true,
      topic: 'umlaut',
      explanation: 'في المفرد لا يوجد Umlaut: [[der Hut]]. الجمع [[die Hüte]].',
    ),
    TypingExercise(
      prompt: 'اكتب جمع [[der Anzug]] (دون الأداة)',
      answer: 'Anzüge',
      topic: 'umlaut',
      explanation: '[[der Anzug → die Anzüge]]: Umlaut و[[-e]].',
    ),
  ],
  words: a1PluralWords,
);
