import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_past_modal_verbs.dart';

const a2PastModalVerbs = Lesson(
  id: 'a2-11-past-modal-verbs',
  levelCode: 'A2',
  title: 'الماضي البسيط للأفعال المساعدة',
  titleGerman: 'Präteritum der Modalverben',
  sections: [
    ExplanationSection(
      title: 'بلا Umlaut و -te',
      body:
          'في الماضي نحذف الـ[[Umlaut]] ونزيد [[-te]]. مع الأفعال المساعدة '
          'نستعمل Präteritum بدل Perfekt عادةً:',
      phrases: [
        Phrase('können → konnte', 'استطاع'),
        Phrase('müssen → musste', 'اضطرّ'),
        Phrase('dürfen → durfte', 'سُمح له'),
        Phrase('wollen → wollte', 'أراد'),
        Phrase('sollen → sollte', 'كان ينبغي'),
        Phrase('mögen → mochte', 'أحبّ'),
      ],
    ),
    ExplanationSection(
      title: 'التصريف',
      body: '[[ich]] و[[er/sie/es]] بلا نهاية، مثل [[war]]:',
      phrases: [
        Phrase('ich konnte · du konntest · er konnte', 'المفرد'),
        Phrase('wir konnten · ihr konntet · sie konnten', 'الجمع'),
      ],
    ),
    ExplanationSection(
      title: 'المصدر في الآخر',
      body:
          'كما في المضارع: الفعل المساعد ثانياً والمصدر في الآخر: '
          '[[Als Kind musste ich früh ins Bett gehen.]]',
    ),
  ],
  examples: [
    Phrase(
      'Als Kind durfte ich nicht lange fernsehen.',
      'في طفولتي لم يكن يُسمح لي بمشاهدة التلفاز طويلاً.',
    ),
    Phrase(
      'Wir mussten jeden Tag Hausaufgaben machen.',
      'كان علينا كلّ يوم أن نقوم بالواجبات.',
    ),
    Phrase(
      'Mein Bruder wollte immer Fußballspieler werden.',
      'كان أخي يريد دائماً أن يصبح لاعب كرة قدم.',
    ),
    Phrase(
      'Konntest du mit sechs Jahren schon lesen?',
      'هل كنت تستطيع القراءة في السادسة؟',
    ),
    Phrase('Ich mochte keinen Spinat.', 'لم أكن أحبّ السبانخ.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Als Kind ___ ich nicht allein in die Stadt gehen.',
      translation: 'في طفولتي لم يكن يُسمح لي بالذهاب وحدي إلى المدينة.',
      answer: 'durfte',
      distractors: ['dürfte', 'darf'],
      explanation: '[[dürfen → durfte]]: بلا [[Umlaut]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Präteritum من [[müssen]] مع [[ich]]؟',
      answer: 'ich musste',
      distractors: ['ich müsste', 'ich mussten'],
      optionsAreGerman: true,
      explanation: '[[ich musste]]: بلا [[Umlaut]] وبلا نهاية بعد [[-te]].',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ den Film sehen, aber wir hatten keine Zeit.',
      translation: 'أردنا مشاهدة الفيلم، لكن لم يكن عندنا وقت.',
      answer: 'wollten',
      distractors: ['wollte', 'wolltet'],
      explanation:
          'ماضي هذه الأفعال: الجذر بلا Umlaut + [[-te]]، ثم نهاية الضمير. مع '
          '[[wir]]: [[-ten]] ← [[wir wollten]].',
    ),
    WordOrderExercise(
      sentence: 'Früher konnte ich nicht schwimmen.',
      translation: 'في الماضي لم أكن أستطيع السباحة.',
      explanation: '[[konnte]] ثانياً، و[[schwimmen]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Du ___ doch dein Zimmer aufräumen!]] (sollen، du)',
      answer: 'solltest',
      explanation:
          'ماضي هذه الأفعال: الجذر بلا Umlaut + [[-te]]، ثم نهاية الضمير. مع '
          '[[du]]: [[-test]] ← [[du solltest]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Mit fünf Jahren ___ meine Tochter schon lesen.',
      translation: 'في الخامسة كانت ابنتي تستطيع القراءة.',
      answer: 'konnte',
      distractors: ['könnte', 'konnten'],
      topic: 'forms',
    ),
    FillBlankExercise(
      sentence: 'Ihr ___ früh ins Bett gehen, oder?',
      translation: 'كان عليكم أن تناموا باكراً، أليس كذلك؟',
      answer: 'musstet',
      distractors: ['musste', 'müsstet'],
      topic: 'forms',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Präteritum من [[mögen]] مع [[er]]؟',
      answer: 'er mochte',
      distractors: ['er mögte', 'er mag'],
      optionsAreGerman: true,
      topic: 'forms',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Als Kind durfte ich keine Cola trinken.',
      distractors: [
        'Als Kind durfte ich trinken keine Cola.',
        'Als Kind ich durfte keine Cola trinken.',
      ],
      optionsAreGerman: true,
      topic: 'word-order',
    ),
    FillBlankExercise(
      sentence: 'Gestern musste ich lange ___.',
      translation: 'أمس كان عليّ أن أعمل طويلاً.',
      answer: 'arbeiten',
      distractors: ['gearbeitet', 'arbeite'],
      topic: 'word-order',
    ),
  ],
  support: [
    // ── الصيغ ──
    FillBlankExercise(
      sentence: 'Früher ___ ich keinen Fisch.',
      translation: 'في الماضي لم أكن أحبّ السمك.',
      answer: 'mochte',
      distractors: ['möchte', 'mag'],
      topic: 'forms',
      explanation: '[[mögen → mochte]]. انتبه: [[möchte]] معناها «أودّ».',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Präteritum من [[können]] مع [[wir]]؟',
      answer: 'wir konnten',
      distractors: ['wir könnten', 'wir konnte'],
      optionsAreGerman: true,
      topic: 'forms',
      explanation:
          'ماضي هذه الأفعال: الجذر بلا Umlaut + [[-te]]، ثم نهاية الضمير. مع '
          '[[wir]]: [[-ten]] ← [[wir konnten]].',
    ),
    FillBlankExercise(
      sentence: '___ du als Kind viel fernsehen?',
      translation: 'هل كان يُسمح لك بمشاهدة التلفاز كثيراً في طفولتك؟',
      answer: 'Durftest',
      distractors: ['Durfte', 'Darfst'],
      topic: 'forms',
      explanation:
          'ماضي هذه الأفعال: الجذر بلا Umlaut + [[-te]]، ثم نهاية الضمير. مع '
          '[[du]]: [[-test]] ← [[du durftest]].',
    ),
    TypingExercise(
      prompt: 'اكتب Präteritum من [[wollen]] مع [[ich]]',
      answer: 'wollte',
      topic: 'forms',
      explanation:
          'ماضي هذه الأفعال: الجذر بلا Umlaut + [[-te]]، ثم نهاية الضمير. مع '
          '[[ich]]: [[-te]] ← [[ich wollte]].',
    ),
    WordOrderExercise(
      sentence: 'Die Kinder mussten im Kindergarten schlafen.',
      translation: 'كان على الأطفال أن يناموا في الروضة.',
      topic: 'forms',
      explanation: '[[sie mussten]] والمصدر في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Er ___ um acht Uhr zu Hause sein.',
      translation: 'كان عليه أن يكون في البيت في الثامنة.',
      answer: 'sollte',
      distractors: ['sollten', 'soll'],
      topic: 'forms',
      explanation:
          'ماضي هذه الأفعال: الجذر بلا Umlaut + [[-te]]، ثم نهاية الضمير. مع '
          '[[er]]: [[-te]] ← [[er sollte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق بين [[musste]] و[[müsste]]؟',
      answer: '[[musste]] ماضٍ: كان عليه',
      distractors: ['لا فرق بينهما', '[[musste]] مستقبل'],
      topic: 'forms',
      explanation:
          '[[musste]] بلا [[Umlaut]] هو الماضي. أمّا [[müsste]] فصيغة أخرى '
          '(لو كان عليه).',
    ),
    // ── ترتيب الجملة ──
    FillBlankExercise(
      sentence: 'Als Kind wollte ich Ärztin ___.',
      translation: 'في طفولتي أردت أن أصبح طبيبة.',
      answer: 'werden',
      distractors: ['geworden', 'wurde'],
      topic: 'word-order',
      explanation: 'بعد الفعل المساعد: المصدر في الآخر: [[werden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي المصدر مع [[konnte]]؟',
      answer: 'في آخر الجملة',
      distractors: ['بعد الفاعل مباشرة', 'في أوّل الجملة'],
      topic: 'word-order',
      explanation: 'مثل: [[Ich konnte gestern nicht kommen.]]',
    ),
    FillBlankExercise(
      sentence: 'Wir durften am Sonntag lange ___.',
      translation: 'كان يُسمح لنا يوم الأحد بالنوم طويلاً.',
      answer: 'schlafen',
      distractors: ['geschlafen', 'schliefen'],
      topic: 'word-order',
      explanation: 'المصدر في الآخر: [[schlafen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich musste meiner Mutter ___.]] (يساعد)',
      answer: 'helfen',
      topic: 'word-order',
      explanation:
          'بعد [[musste]] يأتي الفعل الثاني في المصدر وفي آخر الجملة: [[Ich '
          'musste meiner Mutter helfen.]]',
    ),
    WordOrderExercise(
      sentence: 'Gestern konnte ich nicht zum Kurs kommen.',
      translation: 'أمس لم أستطع المجيء إلى الدورة.',
      topic: 'word-order',
      explanation:
          '[[Gestern]] أوّلاً، ثمّ [[konnte]]، ثمّ الفاعل، والمصدر في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Warum ___ du nicht anrufen?',
      translation: 'لماذا لم تستطع الاتّصال؟',
      answer: 'konntest',
      distractors: ['konnte', 'kannst'],
      topic: 'word-order',
      explanation: 'سؤال W: الفعل ثانياً: [[Warum konntest du …]]',
    ),
    WordOrderExercise(
      sentence: 'Als Kind wollte ich immer Pilot werden.',
      translation: 'في طفولتي أردت دائماً أن أصبح طيّاراً.',
      topic: 'word-order',
      explanation: '[[wollte]] ثانياً، و[[werden]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Meine Eltern ___ mir alles erklären.',
      translation: 'كان على والديّ أن يشرحا لي كلّ شيء.',
      answer: 'mussten',
      distractors: ['musste', 'müssen'],
      topic: 'word-order',
      explanation: 'الجمع: [[sie mussten]].',
    ),
  ],
  words: a2PastModalVerbsWords,
);
