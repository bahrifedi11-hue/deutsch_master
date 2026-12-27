import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_dative_pronouns.dart';

const a2DativePronouns = Lesson(
  id: 'a2-02-dative-pronouns',
  levelCode: 'A2',
  title: 'ضمائر Dativ',
  titleGerman: 'Personalpronomen im Dativ',
  sections: [
    ExplanationSection(
      title: 'الضمائر في Dativ',
      body:
          'إذا كان الشخص في Dativ نستعمل هذه الضمائر. انتبه: [[ihr]] تعني '
          '«لها»، و[[euch]] تبقى كما في Akkusativ.',
      phrases: [
        Phrase('ich → mir', 'لي'),
        Phrase('du → dir', 'لك'),
        Phrase('er / es → ihm', 'له'),
        Phrase('sie → ihr', 'لها'),
        Phrase('wir → uns', 'لنا'),
        Phrase('ihr → euch', 'لكم'),
        Phrase('sie → ihnen', 'لهم'),
        Phrase('Sie → Ihnen', 'لحضرتك'),
      ],
    ),
    ExplanationSection(
      title: 'gefallen و stehen و passen',
      body:
          'هذه الأفعال تأخذ الشخص في Dativ، والشيء هو الفاعل. لذلك يتصرّف '
          'الفعل مع الشيء: [[Die Schuhe gefallen mir.]] (الأحذية تعجبني).',
      phrases: [
        Phrase('Das Kleid gefällt mir.', 'الفستان يعجبني.'),
        Phrase('Die Farbe steht dir gut.', 'اللون يليق بك.'),
        Phrase('Die Hose passt ihm nicht.', 'البنطلون لا يناسب مقاسه.'),
      ],
    ),
  ],
  examples: [
    Phrase('Wie gefällt dir die Krawatte?', 'كيف تعجبك ربطة العنق؟'),
    Phrase('Die Ohrringe gefallen ihr sehr.', 'الأقراط تعجبها كثيراً.'),
    Phrase(
      'Kannst du mir helfen? Die Jacke ist zu eng.',
      'هل تستطيع أن تساعدني؟ السترة ضيّقة جدّاً.',
    ),
    Phrase(
      'Der Stoff gefällt uns, aber das Muster nicht.',
      'القماش يعجبنا، أمّا النقش فلا.',
    ),
    Phrase(
      'Steht Ihnen die Farbe? – Ja, sehr gut.',
      'هل يليق بك اللون؟ – نعم، جدّاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das Hemd gefällt ___.',
      translation: 'القميص يعجبني.',
      answer: 'mir',
      distractors: ['mich', 'ich'],
      explanation: '[[gefallen]] مع Dativ: [[ich → mir]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما ضمير Dativ لـ[[er]]؟',
      answer: 'ihm',
      distractors: ['ihn', 'ihr'],
      optionsAreGerman: true,
      explanation: '[[er → ihm]] في Dativ، و[[ihn]] في Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Die Schuhe ___ mir nicht.',
      translation: 'الأحذية لا تعجبني.',
      answer: 'gefallen',
      distractors: ['gefällt', 'gefalle'],
      explanation: 'الفاعل هو [[die Schuhe]] (جمع)، فالفعل [[gefallen]].',
    ),
    WordOrderExercise(
      sentence: 'Die Sonnenbrille steht dir gut.',
      translation: 'النظّارة الشمسية تليق بك.',
      explanation: '[[stehen]] بمعنى «يليق» مع Dativ: [[dir]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wie gefällt ___ der Rock?]] (لها)',
      answer: 'ihr',
      explanation: '[[sie → ihr]] في Dativ.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Kannst du ___ helfen? Wir finden die Kasse nicht.',
      translation: 'هل تستطيع أن تساعدنا؟ لا نجد الصندوق.',
      answer: 'uns',
      distractors: ['wir', 'unser'],
      topic: 'pronoun-forms',
    ),
    FillBlankExercise(
      sentence: 'Die Kinder sind traurig. Das Spiel gefällt ___ nicht.',
      translation: 'الأطفال حزانى. اللعبة لا تعجبهم.',
      answer: 'ihnen',
      distractors: ['sie', 'ihr'],
      topic: 'pronoun-forms',
    ),
    MultipleChoiceExercise(
      prompt: 'تسأل امرأة لا تعرفها بأدب. ماذا تقول؟',
      answer: 'Gefällt Ihnen das Muster?',
      distractors: ['Gefällt Sie das Muster?', 'Gefällt dich das Muster?'],
      optionsAreGerman: true,
      topic: 'pronoun-forms',
    ),
    FillBlankExercise(
      sentence: 'Die Ohrringe ___ dir sehr gut.',
      translation: 'الأقراط تليق بك جدّاً.',
      answer: 'stehen',
      distractors: ['steht', 'stehst'],
      topic: 'taste-verbs',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Der Mantel gefällt ihm.',
      distractors: ['Er gefällt den Mantel.', 'Der Mantel gefällt ihn.'],
      optionsAreGerman: true,
      topic: 'taste-verbs',
    ),
  ],
  support: [
    // ── الضمائر ──
    FillBlankExercise(
      sentence: 'Ich gebe ___ das Buch.',
      translation: 'أعطيك الكتاب.',
      answer: 'dir',
      distractors: ['dich', 'du'],
      topic: 'pronoun-forms',
      explanation: '[[du → dir]] في Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما ضمير Dativ لـ[[wir]]؟',
      answer: 'uns',
      distractors: ['unser', 'wir'],
      optionsAreGerman: true,
      topic: 'pronoun-forms',
      explanation: '[[wir → uns]] في Akkusativ وDativ.',
    ),
    FillBlankExercise(
      sentence: 'Meine Eltern kommen. Ich zeige ___ die Wohnung.',
      translation: 'والداي قادمان. أُريهما الشقّة.',
      answer: 'ihnen',
      distractors: ['ihn', 'sie'],
      topic: 'pronoun-forms',
      explanation: '[[sie]] (جمع) ← [[ihnen]] في Dativ.',
    ),
    TypingExercise(
      prompt: 'اكتب ضمير Dativ لـ[[ich]]',
      answer: 'mir',
      topic: 'pronoun-forms',
      explanation: 'الشخص الذي نعطيه أو نساعده يأتي في Dativ: [[ich → mir]].',
    ),
    FillBlankExercise(
      sentence: 'Herr Weber, kann ich ___ helfen?',
      translation: 'سيّد فيبر، هل أستطيع مساعدتك؟',
      answer: 'Ihnen',
      distractors: ['Sie', 'ihnen'],
      topic: 'pronoun-forms',
      explanation: 'الاحترام: [[Sie → Ihnen]] بحرف كبير.',
    ),
    WordOrderExercise(
      sentence: 'Ich schenke ihr eine Kette.',
      translation: 'أُهديها قلادة.',
      topic: 'pronoun-forms',
      explanation: '[[sie → ihr]] في Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Kinder, ich erkläre ___ die Regel noch einmal.',
      translation: 'يا أطفال، أشرح لكم القاعدة مرّة أخرى.',
      answer: 'euch',
      distractors: ['ihr', 'euer'],
      topic: 'pronoun-forms',
      explanation: '[[ihr → euch]] في Dativ.',
    ),
    // ── gefallen / stehen / passen ──
    FillBlankExercise(
      sentence: 'Die Krawatte ___ mir nicht.',
      translation: 'ربطة العنق لا تعجبني.',
      answer: 'gefällt',
      distractors: ['gefallen', 'gefalle'],
      topic: 'taste-verbs',
      explanation: 'الفاعل [[die Krawatte]] (مفرد): [[gefällt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول: «البنطلون لا يناسب مقاسي»؟',
      answer: 'Die Hose passt mir nicht.',
      distractors: ['Ich passe die Hose nicht.', 'Die Hose passt mich nicht.'],
      optionsAreGerman: true,
      topic: 'taste-verbs',
      explanation: '[[passen]] مع Dativ: [[mir]].',
    ),
    FillBlankExercise(
      sentence: 'Gefallen ___ die Stiefel?',
      translation: 'هل يعجبك الحذاء الطويل؟',
      answer: 'dir',
      distractors: ['du', 'dich'],
      topic: 'taste-verbs',
      explanation: '[[gefallen]] مع Dativ: [[dir]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالفعل: [[Die Farben ___ ihm gut.]] (تليق، stehen)',
      answer: 'stehen',
      topic: 'taste-verbs',
      explanation: 'الفاعل [[die Farben]] جمع: [[stehen]].',
    ),
    WordOrderExercise(
      sentence: 'Gefällt Ihnen das Kleid?',
      translation: 'هل يعجبك الفستان؟',
      topic: 'taste-verbs',
      explanation: 'سؤال نعم/لا: الفعل أوّلاً، ثمّ [[Ihnen]] (Dativ).',
    ),
    FillBlankExercise(
      sentence: 'Der Anzug ___ ihm sehr gut.',
      translation: 'البدلة تليق به جدّاً.',
      answer: 'steht',
      distractors: ['stehen', 'stehe'],
      topic: 'taste-verbs',
      explanation: 'الفاعل [[der Anzug]] مفرد: [[steht]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من الفاعل في [[Das Muster gefällt uns.]]؟',
      answer: 'das Muster',
      distractors: ['uns', 'wir'],
      optionsAreGerman: true,
      topic: 'taste-verbs',
      explanation: 'الشيء الذي يُعجب هو الفاعل، والشخص في Dativ: [[uns]].',
    ),
    FillBlankExercise(
      sentence: 'Wie ___ euch die neuen Schuhe?',
      translation: 'كيف تعجبكم الأحذية الجديدة؟',
      answer: 'gefallen',
      distractors: ['gefällt', 'gefallt'],
      topic: 'taste-verbs',
      explanation: 'الفاعل [[die neuen Schuhe]] جمع: [[gefallen]].',
    ),
  ],
  words: a2DativePronounsWords,
);
