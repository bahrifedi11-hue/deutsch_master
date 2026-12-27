import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_hospital.dart';

const a2Hospital = Lesson(
  id: 'a2-25-hospital',
  levelCode: 'A2',
  title: 'في المستشفى: Dativ مع الجسم',
  titleGerman: 'Im Krankenhaus: Dativ beim Körper',
  sections: [
    ExplanationSection(
      title: 'الضمير في Dativ مع عضو الجسم',
      body:
          'في الألمانية لا نقول «ذراعي» عادةً، بل «كسرتُ لنفسي الذراع»: '
          'الضمير المنعكس في Dativ، والعضو بالأداة:\n'
          '[[Ich habe mir den Arm gebrochen.]] (كسرت ذراعي)\n'
          '[[Er hat sich am Knie verletzt.]] (جُرح في ركبته)',
    ),
    ExplanationSection(
      title: 'wehtun مع Dativ',
      body: 'الشخص الذي يتألّم في Dativ، والعضو هو الفاعل:',
      phrases: [
        Phrase('Mir tut der Rücken weh.', 'ظهري يؤلمني.'),
        Phrase('Mir tun die Füße weh.', 'قدماي تؤلمانني (جمع: [[tun]]).'),
        Phrase('Tut Ihnen das weh?', 'هل يؤلمك هذا؟'),
        Phrase('Dem Kind tut der Bauch weh.', 'بطن الطفل يؤلمه.'),
      ],
    ),
    ExplanationSection(
      title: 'الألم في الماضي',
      body:
          '[[wehtun]] فعل منفصل، وفي Perfekt: [[wehgetan]] مع [[haben]]:\n'
          '[[Mir hat der Bauch wehgetan.]]\n'
          '[[Hat dir der Kopf wehgetan?]]',
    ),
  ],
  examples: [
    Phrase(
      'Ich habe mir beim Fußball das Bein gebrochen.',
      'كسرت ساقي أثناء لعب كرة القدم.',
    ),
    Phrase('Mir tut der Hals seit gestern weh.', 'حلقي يؤلمني منذ أمس.'),
    Phrase('Sie hat sich in den Finger geschnitten.', 'جرحت إصبعها.'),
    Phrase('Wo tut es Ihnen weh?', 'أين يؤلمك؟'),
    Phrase(
      'Nach der Operation hat mir der Rücken wehgetan.',
      'بعد العملية آلمني ظهري.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich habe ___ den Arm gebrochen.',
      translation: 'كسرت ذراعي.',
      answer: 'mir',
      distractors: ['mich', 'mein'],
      explanation: 'مع عضو الجسم: الضمير في Dativ [[mir]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[___ tut der Kopf weh.]] (أنا)',
      answer: 'Mir',
      distractors: ['Ich', 'Mich'],
      optionsAreGerman: true,
      explanation: '[[wehtun]] + Dativ: [[Mir tut … weh.]]',
    ),
    FillBlankExercise(
      sentence: 'Mir ___ die Augen weh.',
      translation: 'عيناي تؤلمانني.',
      answer: 'tun',
      distractors: ['tut', 'tue'],
      explanation: 'الفاعل [[die Augen]] جمع: [[tun]].',
    ),
    WordOrderExercise(
      sentence: 'Er hat sich am Knie verletzt.',
      translation: 'جُرح في ركبته.',
      explanation:
          'الأفعال المنعكسة تأخذ [[haben]]، والضمير مع [[er/sie/es]] هو '
          '[[sich]]: [[hat sich … verletzt]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Gestern hat mir der Bauch ___.]]',
      answer: 'wehgetan',
      explanation: 'Perfekt من [[wehtun]]: [[wehgetan]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Hast du ___ die Hand verletzt?',
      translation: 'هل جرحت يدك؟',
      answer: 'dir',
      distractors: ['dich', 'dein'],
      topic: 'reflexive-dative',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie hat sich das Bein gebrochen.',
      distractors: [
        'Sie hat ihr Bein sich gebrochen.',
        'Sie hat sich ihr Bein gebricht.',
      ],
      optionsAreGerman: true,
      topic: 'reflexive-dative',
    ),
    FillBlankExercise(
      sentence: 'Tut ___ der Rücken weh, Frau Klein?',
      translation: 'هل يؤلمك ظهرك يا سيّدة كلاين؟',
      answer: 'Ihnen',
      distractors: ['Sie', 'Ihr'],
      topic: 'wehtun',
    ),
    FillBlankExercise(
      sentence: 'Dem Kind ___ die Zähne weh.',
      translation: 'أسنان الطفل تؤلمه.',
      answer: 'tun',
      distractors: ['tut', 'tue'],
      topic: 'wehtun',
    ),
    WordOrderExercise(
      sentence: 'Mir hat der Kopf wehgetan.',
      translation: 'آلمني رأسي.',
      topic: 'wehtun',
    ),
  ],
  support: [
    // ── الضمير في Dativ مع الجسم ──
    FillBlankExercise(
      sentence: 'Er hat ___ den Fuß gebrochen.',
      translation: 'كسر قدمه.',
      answer: 'sich',
      distractors: ['ihm', 'sein'],
      topic: 'reflexive-dative',
      explanation: 'مع [[er]] الضمير المنعكس [[sich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقول «كسرتُ ذراعي» بالألمانية؟',
      answer: 'Ich habe mir den Arm gebrochen.',
      distractors: [
        'Ich habe meinen Arm mich gebrochen.',
        'Ich habe mich den Arm gebrochen.',
      ],
      optionsAreGerman: true,
      topic: 'reflexive-dative',
      explanation: 'الضمير في Dativ [[mir]]، والعضو بالأداة [[den Arm]].',
    ),
    FillBlankExercise(
      sentence: 'Wir haben ___ beim Sport verletzt.',
      translation: 'أُصبنا أثناء الرياضة.',
      answer: 'uns',
      distractors: ['euch', 'sich'],
      topic: 'reflexive-dative',
      explanation: 'الضمير المنعكس يتبع الفاعل: [[wir → uns]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich habe ___ in den Finger geschnitten.]]',
      answer: 'mir',
      topic: 'reflexive-dative',
      explanation: 'مع عضو الجسم: [[mir]].',
    ),
    WordOrderExercise(
      sentence: 'Hast du dir wehgetan?',
      translation: 'هل تأذّيت؟',
      topic: 'reflexive-dative',
      explanation: '[[sich wehtun]]: [[dir]] مع [[du]].',
    ),
    FillBlankExercise(
      sentence: 'Das Kind hat ___ am Kopf verletzt.',
      translation: 'أُصيب الطفل في رأسه.',
      answer: 'sich',
      distractors: ['ihm', 'es'],
      topic: 'reflexive-dative',
      explanation: '[[das Kind]] (هو): [[sich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Du hast ___ das Knie verletzt.]]',
      answer: 'dir',
      distractors: ['dich', 'dein'],
      optionsAreGerman: true,
      topic: 'reflexive-dative',
      explanation: 'مع مفعول آخر ([[das Knie]]): [[dir]].',
    ),
    // ── wehtun ──
    FillBlankExercise(
      sentence: '___ tut der Hals weh.',
      translation: 'حلقه يؤلمه.',
      answer: 'Ihm',
      distractors: ['Er', 'Ihn'],
      topic: 'wehtun',
      explanation: '[[er]] في Dativ: [[ihm]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نقول [[tun]] بدل [[tut]] مع [[weh]]؟',
      answer: 'عندما يكون العضو جمعاً',
      distractors: ['مع [[ich]]', 'في السؤال'],
      topic: 'wehtun',
      explanation: '[[Mir tun die Füße weh.]] لكن [[Mir tut der Fuß weh.]]',
    ),
    FillBlankExercise(
      sentence: 'Mir ___ das Ohr weh.',
      translation: 'أذني تؤلمني.',
      answer: 'tut',
      distractors: ['tun', 'tue'],
      topic: 'wehtun',
      explanation: '[[das Ohr]] مفرد: [[tut]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wo tut es ___ weh?]] (أنت، بصيغة du)',
      answer: 'dir',
      topic: 'wehtun',
      explanation: '[[du]] في Dativ: [[dir]].',
    ),
    WordOrderExercise(
      sentence: 'Meiner Mutter tut der Rücken weh.',
      translation: 'ظهر أمّي يؤلمها.',
      topic: 'wehtun',
      explanation: 'الشخص في Dativ: [[meiner Mutter]].',
    ),
    FillBlankExercise(
      sentence: 'Hat ___ der Arm lange wehgetan?',
      translation: 'هل آلمك ذراعك مدّة طويلة؟',
      answer: 'dir',
      distractors: ['du', 'dich'],
      topic: 'wehtun',
      explanation:
          'مع [[wehtun]] يأتي الشخص في Dativ: [[du → dir]]. [[Hat dir … '
          'wehgetan?]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Perfekt من [[wehtun]]؟',
      answer: 'hat wehgetan',
      distractors: ['ist wehgetan', 'hat geweht'],
      optionsAreGerman: true,
      topic: 'wehtun',
      explanation: 'مع [[haben]]، و[[ge]] بين [[weh]] و[[tan]].',
    ),
    FillBlankExercise(
      sentence: 'Nach der Wanderung ___ uns die Beine wehgetan.',
      translation: 'بعد الرحلة الجبلية آلمتنا سيقاننا.',
      answer: 'haben',
      distractors: ['hat', 'sind'],
      topic: 'wehtun',
      explanation:
          'الفاعل [[die Beine]] جمع، و[[wehtun]] مع [[haben]]: '
          '[[haben … wehgetan]].',
    ),
  ],
  words: a2HospitalWords,
);
