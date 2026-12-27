import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_reflexive_prepositions.dart';

const a2ReflexivePrepositions = Lesson(
  id: 'a2-23-reflexive-prepositions',
  levelCode: 'A2',
  title: 'أفعال منعكسة مع حروف جر',
  titleGerman: 'Reflexive Verben mit Präposition',
  sections: [
    ExplanationSection(
      title: 'الفعل وحرفه',
      body: 'كثير من الأفعال المنعكسة لها حرف جرّ ثابت، فنحفظهما معاً:',
      phrases: [
        Phrase('sich freuen auf + Akk.', 'يتشوّق إلى (شيء في المستقبل)'),
        Phrase('sich freuen über + Akk.', 'يفرح بـ (شيء حدث)'),
        Phrase('sich interessieren für + Akk.', 'يهتمّ بـ'),
        Phrase('sich ärgern über + Akk.', 'ينزعج من'),
        Phrase('sich kümmern um + Akk.', 'يعتني بـ'),
        Phrase('sich erinnern an + Akk.', 'يتذكّر'),
        Phrase('sich unterhalten mit + Dat. / über + Akk.', 'يتحادث مع / عن'),
        Phrase('sich verabreden mit + Dat.', 'يتّفق على موعد مع'),
        Phrase('sich entschuldigen bei + Dat. / für + Akk.', 'يعتذر لـ / عن'),
        Phrase('sich beschäftigen mit + Dat.', 'ينشغل بـ'),
      ],
    ),
    ExplanationSection(
      title: 'freuen auf أم über؟',
      body:
          '[[auf]] لشيء سيأتي: [[Ich freue mich auf die Ferien.]]\n'
          '[[über]] لشيء حدث أو موجود: [[Ich freue mich über das Geschenk.]]',
    ),
    ExplanationSection(
      title: 'السؤال: wo(r)- أم حرف + wen؟',
      body:
          'عن شيء: [[wo]] + الحرف (و[[r]] قبل حرف العلّة): '
          '[[Worauf freust du dich?]] · [[Wofür interessierst du dich?]]\n'
          'والجواب: [[da(r)]] + الحرف: [[Darauf freue ich mich auch.]]\n'
          'عن شخص: الحرف + [[wen/wem]]: [[Auf wen wartest du?]] · '
          '[[Mit wem triffst du dich?]]',
    ),
  ],
  examples: [
    Phrase('Ich interessiere mich für Musik.', 'أهتمّ بالموسيقى.'),
    Phrase('Sie kümmert sich um ihre alte Nachbarin.', 'تعتني بجارتها العجوز.'),
    Phrase('Wir freuen uns auf das Fest.', 'نحن متشوّقون للحفل.'),
    Phrase(
      'Erinnerst du dich an den Sommer in Hamburg?',
      'هل تتذكّر الصيف في هامبورغ؟',
    ),
    Phrase(
      'Worüber ärgerst du dich? – Über den Lärm.',
      'ممّ أنت منزعج؟ – من الضجيج.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich interessiere mich ___ Fußball.',
      translation: 'أهتمّ بكرة القدم.',
      answer: 'für',
      distractors: ['auf', 'an'],
      explanation:
          'مع كل فعل حرف جرّ خاصّ به، وهنا: [[sich interessieren für]] + '
          'Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wir freuen uns ___ die Ferien nächste Woche.]]',
      answer: 'auf',
      distractors: ['über', 'für'],
      optionsAreGerman: true,
      explanation: 'العطلة في المستقبل: [[sich freuen auf]].',
    ),
    FillBlankExercise(
      sentence: 'Sie kümmert sich ___ die Kinder.',
      translation: 'تعتني بالأطفال.',
      answer: 'um',
      distractors: ['für', 'mit'],
      explanation:
          'مع كل فعل حرف جرّ خاصّ به، وهنا: [[sich kümmern um]] + Akkusativ.',
    ),
    WordOrderExercise(
      sentence: 'Ich erinnere mich gern an meine Kindheit.',
      translation: 'أتذكّر طفولتي بسرور.',
      explanation: '[[sich erinnern an]] + Akkusativ.',
    ),
    TypingExercise(
      prompt: 'أكمل السؤال: [[___ freust du dich?]] (auf)',
      answer: 'Worauf',
      explanation: 'السؤال عن شيء: [[wo]] + [[r]] + [[auf]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Er ärgert sich ___ das schlechte Wetter.',
      translation: 'ينزعج من الطقس السيّئ.',
      answer: 'über',
      distractors: ['auf', 'um'],
      topic: 'preposition',
    ),
    FillBlankExercise(
      sentence: 'Ich unterhalte mich gern ___ meiner Oma.',
      translation: 'أحبّ التحادث مع جدّتي.',
      answer: 'mit',
      distractors: ['für', 'an'],
      topic: 'preposition',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich freue mich ___ dein Geschenk. Danke!]]',
      answer: 'über',
      distractors: ['auf', 'an'],
      optionsAreGerman: true,
      topic: 'preposition',
    ),
    FillBlankExercise(
      sentence: '___ interessierst du dich? – Für Geschichte.',
      translation: 'بماذا تهتمّ؟ – بالتاريخ.',
      answer: 'Wofür',
      distractors: ['Für wen', 'Worauf'],
      topic: 'question',
    ),
    FillBlankExercise(
      sentence: '___ hast du dich verabredet? – Mit Lena.',
      translation: 'مع من اتّفقت على موعد؟ – مع لينا.',
      answer: 'Mit wem',
      distractors: ['Womit', 'Mit wen'],
      topic: 'question',
    ),
  ],
  support: [
    // ── حرف الجرّ ──
    FillBlankExercise(
      sentence: 'Erinnerst du dich ___ meinen Bruder?',
      translation: 'هل تتذكّر أخي؟',
      answer: 'an',
      distractors: ['auf', 'um'],
      topic: 'preposition',
      explanation:
          'مع كل فعل حرف جرّ خاصّ به، وهنا: [[sich erinnern an]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق بين [[sich freuen auf]] و[[sich freuen über]]؟',
      answer: '[[auf]] لشيء سيأتي، و[[über]] لشيء حدث',
      distractors: ['لا فرق بينهما', '[[auf]] للأشخاص فقط'],
      topic: 'preposition',
      explanation:
          '[[Ich freue mich auf den Urlaub.]] · '
          '[[Ich freue mich über den Brief.]]',
    ),
    FillBlankExercise(
      sentence: 'Ich entschuldige mich ___ die Verspätung.',
      translation: 'أعتذر عن التأخير.',
      answer: 'für',
      distractors: ['bei', 'über'],
      topic: 'preposition',
      explanation: 'نعتذر [[bei]] شخص [[für]] شيء.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er beschäftigt sich ___ Computern.]]',
      answer: 'mit',
      topic: 'preposition',
      explanation: '[[sich beschäftigen mit]] + Dativ.',
    ),
    WordOrderExercise(
      sentence: 'Wir kümmern uns um die Senioren.',
      translation: 'نعتني بالمسنّين.',
      topic: 'preposition',
      explanation:
          'الضمير المنعكس مع [[wir]] هو [[uns]]، وحرف الفعل هو [[um]] + '
          'Akkusativ: [[sich kümmern um]].',
    ),
    FillBlankExercise(
      sentence: 'Sie hat sich ___ einen Kollegen verliebt.',
      translation: 'وقعت في حبّ زميل.',
      answer: 'in',
      distractors: ['an', 'für'],
      topic: 'preposition',
      explanation: '[[sich verlieben in]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich habe mich ___ meiner Lehrerin entschuldigt.]]',
      answer: 'bei',
      distractors: ['für', 'mit'],
      optionsAreGerman: true,
      topic: 'preposition',
      explanation: 'الشخص بعد [[bei]] (Dativ).',
    ),
    FillBlankExercise(
      sentence: 'Wir freuen uns ___ das Fest am Samstag.',
      translation: 'نحن متشوّقون للحفل يوم السبت.',
      answer: 'auf',
      distractors: ['über', 'an'],
      topic: 'preposition',
      explanation: 'الحفل في المستقبل: [[auf]].',
    ),
    // ── السؤال ──
    FillBlankExercise(
      sentence: '___ ärgerst du dich? – Über den Lärm.',
      translation: 'ممّ تنزعج؟ – من الضجيج.',
      answer: 'Worüber',
      distractors: ['Woüber', 'Über wen'],
      topic: 'question',
      explanation: 'عن شيء: [[wo]] + [[r]] + [[über]].',
    ),
    MultipleChoiceExercise(
      prompt: 'نسأل عن شخص. أيّ سؤال صحيح؟',
      answer: 'Um wen kümmerst du dich?',
      distractors: ['Worum kümmerst du dich?', 'Wo um kümmerst du dich?'],
      optionsAreGerman: true,
      topic: 'question',
      explanation: 'عن شخص: الحرف + [[wen]].',
    ),
    TypingExercise(
      prompt: 'أكمل الجواب: [[Freust du dich auf die Reise? – Ja, ich freue mich sehr ___.]]',
      answer: 'darauf',
      topic: 'question',
      explanation: 'الجواب عن شيء: [[da]] + [[r]] + [[auf]].',
    ),
    WordOrderExercise(
      sentence: 'Worauf wartest du?',
      translation: 'ماذا تنتظر؟',
      topic: 'question',
      explanation: '[[warten auf]]: السؤال [[Worauf]].',
    ),
    FillBlankExercise(
      sentence: '___ beschäftigst du dich in der Freizeit?',
      translation: 'بماذا تنشغل في وقت فراغك؟',
      answer: 'Womit',
      distractors: ['Mit wem', 'Wormit'],
      topic: 'question',
      explanation: '[[wo]] + [[mit]] (بلا [[r]] لأنّ [[mit]] يبدأ بحرف ساكن).',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نزيد [[r]] في [[wo-]]؟',
      answer: 'إذا بدأ الحرف بحرف علّة (auf, an, über)',
      distractors: ['دائماً', 'مع الأشخاص'],
      topic: 'question',
      explanation: '[[worauf]]، [[woran]]، لكن [[wofür]]، [[womit]].',
    ),
    FillBlankExercise(
      sentence: '___ erinnerst du dich am liebsten? – An meine Oma.',
      translation: 'من تتذكّر بأكثر حبّ؟ – جدّتي.',
      answer: 'An wen',
      distractors: ['Woran', 'Wen an'],
      topic: 'question',
      explanation: 'عن شخص: [[an wen]].',
    ),
  ],
  words: a2ReflexivePrepositionsWords,
);
