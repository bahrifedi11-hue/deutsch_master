import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_accusative_pronouns.dart';

const a1AccusativePronouns = Lesson(
  id: 'a1-10-accusative-pronouns',
  levelCode: 'A1',
  title: 'ضمائر المفعول به',
  titleGerman: 'mich, dich, ihn …',
  sections: [
    ExplanationSection(
      title: 'ضمائر Akkusativ',
      body:
          'حين يكون الضمير مفعولاً به يتغيّر شكله، كما نقول في العربية «يزورني» '
          'و«يزورك»:',
      phrases: [
        Phrase('ich → mich', 'ـني'),
        Phrase('du → dich', 'ـك'),
        Phrase('er → ihn', 'ـه'),
        Phrase('sie → sie', 'ـها'),
        Phrase('es → es', 'ـه (محايد)'),
        Phrase('wir → uns', 'ـنا'),
        Phrase('ihr → euch', 'ـكم'),
        Phrase('sie / Sie → sie / Sie', 'ـهم / حضرتك'),
      ],
    ),
    ExplanationSection(
      title: 'ihn و sie و es حسب جنس الاسم',
      body:
          'كما في الفاعل، نختار الضمير حسب أداة الاسم. والمذكّر وحده يتغيّر: '
          '[[er → ihn]].\n'
          '[[Der Kollege? Ich kenne ihn.]] · [[Die Party? Ich finde sie toll.]] · '
          '[[Das Geschenk? Ich mag es.]]',
    ),
    ExplanationSection(
      title: 'für + Akkusativ',
      body:
          'بعد [[für]] (لِـ، من أجل) نستعمل دائماً Akkusativ: [[für mich]]، '
          '[[für dich]]، [[für ihn]]، [[für den Gast]].',
      phrases: [
        Phrase('Das ist für dich.', 'هذا لك.'),
        Phrase('Ich koche für euch.', 'أطبخ لكم.'),
        Phrase('Der Kaffee ist für den Gast.', 'القهوة للضيف.'),
      ],
    ),
  ],
  examples: [
    Phrase('Ruf mich bitte an!', 'اتصل بي من فضلك!'),
    Phrase('Ich vermisse dich.', 'أشتاق إليك.'),
    Phrase(
      'Kennst du Herrn Roth? – Ja, ich kenne ihn.',
      'هل تعرف السيد روت؟ – نعم، أعرفه.',
    ),
    Phrase('Wir laden euch zur Hochzeit ein.', 'ندعوكم إلى الزفاف.'),
    Phrase('Besuchst du uns am Wochenende?', 'هل تزورنا في نهاية الأسبوع؟'),
    Phrase('Das Geschenk ist für sie.', 'الهدية لها.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich liebe ___.',
      translation: 'أحبّك.',
      answer: 'dich',
      distractors: ['du', 'dir'],
      explanation: '[[du]] في Akkusativ تصبح [[dich]]: [[Ich liebe dich.]]',
    ),
    FillBlankExercise(
      sentence: 'Der Kollege ist nett. Ich mag ___.',
      translation: 'الزميل لطيف. أحبّه.',
      answer: 'ihn',
      distractors: ['er', 'es'],
      explanation:
          '[[der Kollege]] مذكّر ومفعول به هنا، فنقول [[ihn]] وليس [[er]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Besuchst du uns morgen?',
      distractors: ['Besuchst du wir morgen?', 'Besuchst du unser morgen?'],
      optionsAreGerman: true,
      explanation: '[[wir]] في Akkusativ تصبح [[uns]].',
    ),
    FillBlankExercise(
      sentence: 'Die Blumen sind für ___.',
      translation: 'الأزهار لي.',
      answer: 'mich',
      distractors: ['ich', 'mir'],
      explanation: 'بعد [[für]] نستعمل Akkusativ: [[für mich]].',
    ),
    WordOrderExercise(
      sentence: 'Ich lade euch zur Party ein.',
      translation: 'أدعوكم إلى الحفلة.',
      explanation: '[[euch]] مفعول به، والسابقة [[ein]] تذهب إلى آخر الجملة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wo bist du? Ich sehe ___ nicht.',
      translation: 'أين أنت؟ لا أراك.',
      answer: 'dich',
      distractors: ['du', 'dein'],
      topic: 'pronouns',
    ),
    FillBlankExercise(
      sentence: 'Kennst du ___? – Nein, wir kennen euch nicht.',
      translation: 'هل تعرفنا؟ – لا، لا نعرفكم.',
      answer: 'uns',
      distractors: ['wir', 'unser'],
      topic: 'pronouns',
    ),
    FillBlankExercise(
      sentence: 'Die Einladung ist schön. Ich finde ___ toll.',
      translation: 'الدعوة جميلة. أجدها رائعة.',
      answer: 'sie',
      distractors: ['ihn', 'es'],
      topic: 'third-person',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wo ist der Gast? Ich suche ___.]]',
      answer: 'ihn',
      distractors: ['er', 'sie'],
      optionsAreGerman: true,
      topic: 'third-person',
    ),
    FillBlankExercise(
      sentence: 'Der Kuchen ist für ___ Gäste.',
      translation: 'الكعكة للضيوف.',
      answer: 'die',
      distractors: ['den', 'dem'],
      topic: 'fuer',
    ),
  ],
  support: [
    // ── mich, dich, uns, euch ──
    FillBlankExercise(
      sentence: 'Ruf ___ morgen an!',
      translation: 'اتصل بي غداً!',
      answer: 'mich',
      distractors: ['ich', 'mein'],
      topic: 'pronouns',
      explanation: '[[ich]] في Akkusativ: [[mich]].',
    ),
    FillBlankExercise(
      sentence: 'Kinder, ich vermisse ___!',
      translation: 'يا أطفال، أشتاق إليكم!',
      answer: 'euch',
      distractors: ['ihr', 'uns'],
      topic: 'pronouns',
      explanation: '[[ihr]] (أنتم) في Akkusativ: [[euch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Akkusativ للضمير [[wir]]؟',
      answer: 'uns',
      distractors: ['euch', 'unser'],
      optionsAreGerman: true,
      topic: 'pronouns',
      explanation:
          'الضمير يتغيّر عندما يكون مفعولاً به: [[wir → uns]]، و[[ihr → '
          'euch]].',
    ),
    WordOrderExercise(
      sentence: 'Ich lerne dich gern kennen.',
      translation: 'يسعدني أن أتعرّف عليك.',
      topic: 'pronouns',
      explanation: '[[dich]] مفعول به لـ[[kennenlernen]].',
    ),
    TypingExercise(
      prompt: 'اكتب: «أحبّك» ([[lieben]])',
      answer: 'Ich liebe dich',
      topic: 'pronouns',
      explanation:
          'الشخص الذي نحبّه مفعول به، فيأتي في Akkusativ: [[du → dich]]. '
          '[[Ich liebe dich.]]',
    ),
    // ── ihn / sie / es ──
    FillBlankExercise(
      sentence: 'Das Geschenk ist toll. Ich mag ___.',
      translation: 'الهدية رائعة. أحبّها.',
      answer: 'es',
      distractors: ['ihn', 'sie'],
      topic: 'third-person',
      explanation: '[[das Geschenk]] محايد، فالضمير [[es]].',
    ),
    FillBlankExercise(
      sentence: 'Herr Weber? Ja, ich kenne ___.',
      translation: 'السيد فيبر؟ نعم، أعرفه.',
      answer: 'ihn',
      distractors: ['er', 'sie'],
      topic: 'third-person',
      explanation: 'رجل ومفعول به: [[er → ihn]].',
    ),
    FillBlankExercise(
      sentence: 'Meine Gäste kommen um sechs. Ich hole ___ ab.',
      translation: 'ضيوفي يصلون في السادسة. سأُقلّهم.',
      answer: 'sie',
      distractors: ['ihn', 'es'],
      topic: 'third-person',
      explanation: 'الجمع في Akkusativ: [[sie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wo ist mein Rucksack? Ich finde ___ nicht.]]',
      answer: 'ihn',
      distractors: ['er', 'es'],
      optionsAreGerman: true,
      topic: 'third-person',
      explanation: '[[der Rucksack]] مذكّر ومفعول به: [[ihn]].',
    ),
    TypingExercise(
      prompt: 'اكتب الضمير: [[Die Kollegin ist nett. Ich mag ___.]]',
      answer: 'sie',
      topic: 'third-person',
      explanation: 'المؤنّث لا يتغيّر: [[sie → sie]].',
    ),
    // ── für ──
    FillBlankExercise(
      sentence: 'Ich kaufe Blumen für ___ Freundin.',
      translation: 'أشتري أزهاراً لصديقتي.',
      answer: 'meine',
      distractors: ['meinen', 'mein'],
      topic: 'fuer',
      explanation:
          'بعد [[für]] Akkusativ، والمؤنّث لا يتغيّر: [[für meine Freundin]].',
    ),
    FillBlankExercise(
      sentence: 'Der Tee ist für ___ Gast.',
      translation: 'الشاي للضيف.',
      answer: 'den',
      distractors: ['der', 'dem'],
      topic: 'fuer',
      explanation: '[[der Gast]] بعد [[für]] يصبح [[den Gast]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das Essen ist für euch.',
      distractors: ['Das Essen ist für ihr.', 'Das Essen ist für euer.'],
      optionsAreGerman: true,
      topic: 'fuer',
      explanation: 'بعد [[für]] Akkusativ: [[ihr → euch]].',
    ),
    WordOrderExercise(
      sentence: 'Ich koche heute für dich.',
      translation: 'أطبخ لك اليوم.',
      topic: 'fuer',
      explanation: '[[für dich]]: الضمير بعد [[für]] في Akkusativ.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Buch ist für ___.]] (له)',
      answer: 'ihn',
      topic: 'fuer',
      explanation: '[[für]] + [[er]] = [[für ihn]].',
    ),
  ],
  words: a1AccusativePronounsWords,
);
