import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_reflexive_verbs.dart';

const a2ReflexiveVerbs = Lesson(
  id: 'a2-22-reflexive-verbs',
  levelCode: 'A2',
  titleArabic: 'الأفعال المنعكسة',
  titleGerman: 'Reflexive Verben',
  sections: [
    ExplanationSection(
      title: 'الضمير المنعكس',
      body:
          'الفعل المنعكس يعود على الفاعل نفسه: [[Ich wasche mich.]] '
          '(أغسل نفسي). الضمير يتغيّر مع الفاعل:',
      phrases: [
        Phrase('ich → mich · du → dich', '[[Ich wasche mich.]] · [[Du wäschst dich.]]'),
        Phrase('er/sie/es → sich', '[[Er rasiert sich.]]'),
        Phrase('wir → uns · ihr → euch', '[[Wir beeilen uns.]]'),
        Phrase('sie/Sie → sich', '[[Sie ruhen sich aus.]]'),
      ],
    ),
    ExplanationSection(
      title: 'مع مفعول آخر: Dativ',
      body:
          'إذا كان في الجملة مفعول آخر (اليدين، الشعر…) يصير الضمير '
          'Dativ. يتغيّر [[ich]] و[[du]] فقط:\n'
          '[[Ich wasche mir die Hände.]] · [[Du kämmst dir die Haare.]]\n'
          'والباقي كما هو: [[Er putzt sich die Zähne.]]',
    ),
    ExplanationSection(
      title: 'مكان الضمير',
      body:
          'الضمير المنعكس بعد الفعل المصرَّف، وفي السؤال بعد الفاعل:\n'
          '[[Ich ziehe mich an.]] · [[Ziehst du dich an?]]\n'
          'وفي الجملة الفرعية: [[…, weil ich mich beeilen muss.]]',
    ),
  ],
  examples: [
    Phrase(
      'Ich stehe auf und dusche mich.',
      'أستيقظ وأستحمّ.',
    ),
    Phrase(
      'Die Kinder putzen sich die Zähne.',
      'الأطفال يفرشون أسنانهم.',
    ),
    Phrase(
      'Wir müssen uns beeilen.',
      'يجب أن نستعجل.',
    ),
    Phrase(
      'Ich föhne mir die Haare.',
      'أجفّف شعري بالمجفّف.',
    ),
    Phrase(
      'Wie fühlen Sie sich heute?',
      'كيف تشعر اليوم؟',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich wasche ___ jeden Morgen.',
      translation: 'أغتسل كلّ صباح.',
      answer: 'mich',
      distractors: ['mir', 'sich'],
      explanation: 'مع [[ich]] الضمير المنعكس [[mich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Er rasiert ___.]]',
      answer: 'sich',
      distractors: ['ihn', 'ihm'],
      optionsAreGerman: true,
      explanation: 'مع [[er]] الضمير المنعكس [[sich]].',
    ),
    FillBlankExercise(
      sentence: 'Ich putze ___ die Zähne.',
      translation: 'أفرش أسناني.',
      answer: 'mir',
      distractors: ['mich', 'sich'],
      explanation: 'هناك مفعول آخر ([[die Zähne]])، إذن Dativ: [[mir]].',
    ),
    WordOrderExercise(
      sentence: 'Wir müssen uns beeilen.',
      translation: 'يجب أن نستعجل.',
      explanation: 'مع [[wir]]: [[uns]]، والمصدر في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ruht ihr ___ am Wochenende aus?]]',
      answer: 'euch',
      explanation: 'مع [[ihr]]: [[euch]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Du ziehst ___ zu langsam an.',
      translation: 'أنت ترتدي ملابسك ببطء شديد.',
      answer: 'dich',
      distractors: ['dir', 'sich'],
      topic: 'pronoun',
    ),
    FillBlankExercise(
      sentence: 'Wie fühlen Sie ___?',
      translation: 'كيف تشعر؟',
      answer: 'sich',
      distractors: ['Sie', 'Ihnen'],
      topic: 'pronoun',
    ),
    FillBlankExercise(
      sentence: 'Kämmst du ___ die Haare?',
      translation: 'هل تمشّط شعرك؟',
      answer: 'dir',
      distractors: ['dich', 'sich'],
      topic: 'dative',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich wasche mir die Hände.',
      distractors: [
        'Ich wasche mich die Hände.',
        'Ich wasche sich die Hände.',
      ],
      optionsAreGerman: true,
      topic: 'dative',
    ),
    WordOrderExercise(
      sentence: 'Die Kinder ziehen sich schnell an.',
      translation: 'الأطفال يرتدون ملابسهم بسرعة.',
      topic: 'pronoun',
    ),
  ],
  support: [
    // ── الضمير المنعكس ──
    FillBlankExercise(
      sentence: 'Sie schminkt ___ im Bad.',
      translation: 'تضع المساحيق في الحمّام.',
      answer: 'sich',
      distractors: ['ihr', 'sie'],
      topic: 'pronoun',
      explanation: 'مع [[sie]] (هي): [[sich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الضمير المنعكس مع [[wir]]؟',
      answer: 'uns',
      distractors: ['sich', 'euch'],
      optionsAreGerman: true,
      topic: 'pronoun',
      explanation: '[[wir → uns]]: [[Wir beeilen uns.]]',
    ),
    FillBlankExercise(
      sentence: 'Beeil ___, der Zug fährt gleich!',
      translation: 'استعجل، القطار سينطلق حالاً!',
      answer: 'dich',
      distractors: ['dir', 'sich'],
      topic: 'pronoun',
      explanation: 'الأمر لـ[[du]]: [[Beeil dich!]]',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich fühle ___ heute nicht gut.]]',
      answer: 'mich',
      topic: 'pronoun',
      explanation: 'مع [[ich]] بلا مفعول آخر: [[mich]].',
    ),
    WordOrderExercise(
      sentence: 'Am Sonntag ruhen wir uns aus.',
      translation: 'يوم الأحد نستريح.',
      topic: 'pronoun',
      explanation: '[[uns]] بعد الفاعل، و[[aus]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Duscht ihr ___ morgens oder abends?',
      translation: 'هل تستحمّون صباحاً أم مساءً؟',
      answer: 'euch',
      distractors: ['uns', 'sich'],
      topic: 'pronoun',
      explanation: 'مع [[ihr]]: [[euch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich muss ___ beeilen, weil ich spät bin.]]',
      answer: 'mich',
      distractors: ['mir', 'sich'],
      optionsAreGerman: true,
      topic: 'pronoun',
      explanation: '[[ich → mich]].',
    ),
    // ── Dativ مع مفعول آخر ──
    FillBlankExercise(
      sentence: 'Wasch ___ bitte die Hände!',
      translation: 'اغسل يديك من فضلك!',
      answer: 'dir',
      distractors: ['dich', 'sich'],
      topic: 'dative',
      explanation: 'هناك مفعول آخر ([[die Hände]]): [[dir]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نقول [[mir]] بدل [[mich]]؟',
      answer: 'عندما يكون في الجملة مفعول آخر',
      distractors: ['في السؤال', 'في الماضي'],
      topic: 'dative',
      explanation: '[[Ich wasche mich.]] لكن [[Ich wasche mir die Haare.]]',
    ),
    FillBlankExercise(
      sentence: 'Ich föhne ___ die Haare.',
      translation: 'أجفّف شعري.',
      answer: 'mir',
      distractors: ['mich', 'sich'],
      topic: 'dative',
      explanation: '[[die Haare]] مفعول، إذن [[mir]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Putzt du ___ die Zähne?]]',
      answer: 'dir',
      topic: 'dative',
      explanation: '[[du]] مع مفعول آخر: [[dir]].',
    ),
    WordOrderExercise(
      sentence: 'Er putzt sich die Zähne.',
      translation: 'يفرش أسنانه.',
      topic: 'dative',
      explanation: 'مع [[er]] يبقى [[sich]] في Dativ أيضاً.',
    ),
    FillBlankExercise(
      sentence: 'Ich ziehe ___ eine warme Jacke an.',
      translation: 'أرتدي سترة دافئة.',
      answer: 'mir',
      distractors: ['mich', 'sich'],
      topic: 'dative',
      explanation: '[[eine warme Jacke]] مفعول، إذن [[mir]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Kämm dir die Haare!',
      distractors: ['Kämm dich die Haare!', 'Kämm sich die Haare!'],
      optionsAreGerman: true,
      topic: 'dative',
      explanation: 'مع مفعول آخر: [[dir]].',
    ),
    FillBlankExercise(
      sentence: 'Wir waschen ___ die Hände vor dem Essen.',
      translation: 'نغسل أيدينا قبل الأكل.',
      answer: 'uns',
      distractors: ['euch', 'sich'],
      topic: 'dative',
      explanation: '[[uns]] لـ[[wir]] في Akkusativ وDativ.',
    ),
  ],
  words: a2ReflexiveVerbsWords,
);
