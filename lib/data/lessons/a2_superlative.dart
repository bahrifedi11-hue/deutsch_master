import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_superlative.dart';

const a2Superlative = Lesson(
  id: 'a2-14-superlative',
  levelCode: 'A2',
  title: 'صيغة التفضيل',
  titleGerman: 'Superlativ',
  sections: [
    ExplanationSection(
      title: 'am … -sten',
      body:
          'بعد الفعل نستعمل [[am]] + الصفة + [[-sten]]:\n'
          '[[Der Nil ist am längsten.]] (النيل هو الأطول)\n'
          'بعد [[-d, -t, -s, -ß, -z]] نزيد [[e]]: [[am ältesten]]، '
          '[[am heißesten]].',
    ),
    ExplanationSection(
      title: 'قبل الاسم: der/die/das … -ste',
      body:
          'قبل الاسم تأتي الأداة، والصفة تنتهي بـ[[-ste]] (أو [[-sten]] '
          'في الحالات الأخرى):\n'
          '[[der höchste Berg]]، [[die größte Wüste]]، [[das kälteste Land]]\n'
          '[[in der größten Stadt]].',
    ),
    ExplanationSection(
      title: 'الشاذّة',
      body: 'احفظ هذه:',
      phrases: [
        Phrase('gut → besser → am besten', 'الأفضل'),
        Phrase('viel → mehr → am meisten', 'الأكثر'),
        Phrase('gern → lieber → am liebsten', 'الأحبّ'),
        Phrase('hoch → höher → am höchsten', 'الأعلى'),
        Phrase('nah → näher → am nächsten', 'الأقرب'),
        Phrase('groß → größer → am größten', 'الأكبر'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Sahara ist die größte Wüste in Afrika.',
      'الصحراء الكبرى أكبر صحراء في أفريقيا.',
    ),
    Phrase('Welcher Berg ist am höchsten?', 'أيّ جبل هو الأعلى؟'),
    Phrase(
      'Im Juli ist es am heißesten.',
      'في يوليو يكون الجوّ في أشدّ حرارته.',
    ),
    Phrase(
      'Der Pazifik ist der tiefste Ozean der Welt.',
      'المحيط الهادئ أعمق محيط في العالم.',
    ),
    Phrase(
      'Am liebsten reise ich an die Küste.',
      'أحبّ أكثر شيء السفر إلى الساحل.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Nil ist am ___.',
      translation: 'النيل هو الأطول.',
      answer: 'längsten',
      distractors: ['langsten', 'längste'],
      explanation:
          'صيغة التفضيل: [[am]] + الصفة + [[-sten]]، وهنا مع Umlaut: [[lang → '
          'am längsten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما صيغة التفضيل من [[gut]]؟',
      answer: 'am besten',
      distractors: ['am gutesten', 'am bessersten'],
      optionsAreGerman: true,
      explanation: 'شاذّة: [[gut → am besten]].',
    ),
    FillBlankExercise(
      sentence: 'Asien ist der ___ Kontinent.',
      translation: 'آسيا أكبر قارّة.',
      answer: 'größte',
      distractors: ['größten', 'großeste'],
      explanation: 'قبل الاسم في Nominativ: [[der größte Kontinent]].',
    ),
    WordOrderExercise(
      sentence: 'Im Winter ist es am kältesten.',
      translation: 'في الشتاء يكون الجوّ في أشدّ برودته.',
      explanation: '[[kalt → am kältesten]] (مع [[e]] بعد [[-t]]).',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Welcher Berg ist am ___?]] (hoch)',
      answer: 'höchsten',
      explanation:
          'صيغة التفضيل: [[am]] + الصفة + [[-sten]]، وهنا مع Umlaut: [[hoch → '
          'am höchsten]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Im August ist es hier am ___.',
      translation: 'في أغسطس يكون الجوّ هنا في أشدّ حرارته.',
      answer: 'heißesten',
      distractors: ['heißsten', 'heißeste'],
      topic: 'am-sten',
    ),
    FillBlankExercise(
      sentence: 'Wer von euch ist am ___?',
      translation: 'من منكم الأكبر سنّاً؟',
      answer: 'ältesten',
      distractors: ['altesten', 'ältsten'],
      topic: 'am-sten',
    ),
    MultipleChoiceExercise(
      prompt: 'ما صيغة التفضيل من [[viel]]؟',
      answer: 'am meisten',
      distractors: ['am vielsten', 'am mehrsten'],
      optionsAreGerman: true,
      topic: 'irregular',
    ),
    FillBlankExercise(
      sentence: 'Die Zugspitze ist der ___ Berg in Deutschland.',
      translation: 'تسوغشبيتسه أعلى جبل في ألمانيا.',
      answer: 'höchste',
      distractors: ['hochste', 'höchsten'],
      topic: 'before-noun',
    ),
    FillBlankExercise(
      sentence: 'Tokio ist eine der ___ Städte der Welt.',
      translation: 'طوكيو من أكبر مدن العالم.',
      answer: 'größten',
      distractors: ['größte', 'großten'],
      topic: 'before-noun',
    ),
  ],
  support: [
    // ── am … -sten ──
    FillBlankExercise(
      sentence: 'Das Flugzeug ist am ___.',
      translation: 'الطائرة هي الأسرع.',
      answer: 'schnellsten',
      distractors: ['schnellesten', 'schnellste'],
      topic: 'am-sten',
      explanation:
          'صيغة التفضيل: [[am]] + الصفة + [[-sten]]: [[schnell → am '
          'schnellsten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نزيد [[e]] قبل [[-sten]]؟',
      answer: 'بعد [[-d, -t, -s, -ß, -z]]',
      distractors: ['دائماً', 'بعد كلّ حرف علّة'],
      topic: 'am-sten',
      explanation: 'مثل [[am ältesten]]، [[am heißesten]].',
    ),
    FillBlankExercise(
      sentence: 'Dieser See ist am ___.',
      translation: 'هذه البحيرة هي الأعمق.',
      answer: 'tiefsten',
      distractors: ['tiefesten', 'tiefste'],
      topic: 'am-sten',
      explanation:
          'صيغة التفضيل: [[am]] + الصفة + [[-sten]]: [[tief → am tiefsten]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Im Januar ist es am ___.]] (kalt)',
      answer: 'kältesten',
      topic: 'am-sten',
      explanation:
          'بعد [[t]] أو [[d]] نضيف [[-esten]] ليسهل النطق، وهنا مع Umlaut: '
          '[[kalt → am kältesten]].',
    ),
    WordOrderExercise(
      sentence: 'Der Turm in Dubai ist am höchsten.',
      translation: 'البرج في دبي هو الأعلى.',
      topic: 'am-sten',
      explanation: '[[am höchsten]] بعد الفعل.',
    ),
    // ── الشاذّة ──
    FillBlankExercise(
      sentence: 'Am ___ esse ich Couscous.',
      translation: 'أحبّ أكثر شيء أكل الكسكسي.',
      answer: 'liebsten',
      distractors: ['gernsten', 'meisten'],
      topic: 'irregular',
      explanation:
          'تفضيل شاذّ، لا يتبع القاعدة العادية: [[gern → am liebsten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما صيغة التفضيل من [[nah]]؟',
      answer: 'am nächsten',
      distractors: ['am nahsten', 'am nähesten'],
      optionsAreGerman: true,
      topic: 'irregular',
      explanation:
          'تفضيل شاذّ، لا يتبع القاعدة العادية: [[nah → am nächsten]].',
    ),
    FillBlankExercise(
      sentence: 'Wer hat am ___ Punkte?',
      translation: 'من عنده أكثر النقاط؟',
      answer: 'meisten',
      distractors: ['vielsten', 'mehrsten'],
      topic: 'irregular',
      explanation:
          'تفضيل شاذّ، لا يتبع القاعدة العادية: [[viel → am meisten]].',
    ),
    TypingExercise(
      prompt: 'اكتب صيغة التفضيل من [[gut]] (مع am)',
      answer: 'am besten',
      topic: 'irregular',
      explanation:
          'تفضيل شاذّ، لا يتبع القاعدة العادية: [[gut → besser → am besten]].',
    ),
    WordOrderExercise(
      sentence: 'Dieses Hotel ist am besten.',
      translation: 'هذا الفندق هو الأفضل.',
      topic: 'irregular',
      explanation: 'تفضيل شاذّ، لا يتبع القاعدة العادية: [[gut → am besten]].',
    ),
    // ── قبل الاسم ──
    FillBlankExercise(
      sentence: 'Die Sahara ist die ___ Wüste in Afrika.',
      translation: 'الصحراء الكبرى أكبر صحراء في أفريقيا.',
      answer: 'größte',
      distractors: ['größten', 'großte'],
      topic: 'before-noun',
      explanation: 'في Nominativ: [[die größte Wüste]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صيغة صحيحة؟',
      answer: 'der längste Fluss',
      distractors: ['der am längsten Fluss', 'der längsten Fluss'],
      optionsAreGerman: true,
      topic: 'before-noun',
      explanation: 'قبل الاسم بلا [[am]]: [[der längste Fluss]].',
    ),
    FillBlankExercise(
      sentence: 'Wir wohnen in der ___ Stadt im Land.',
      translation: 'نسكن في أصغر مدينة في البلد.',
      answer: 'kleinsten',
      distractors: ['kleinste', 'kleineste'],
      topic: 'before-noun',
      explanation: 'بعد [[in der]] (Dativ): [[-sten]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das ist das ___ Haus im Dorf.]] (alt)',
      answer: 'älteste',
      topic: 'before-noun',
      explanation:
          'قبل الاسم: الأداة + الصفة + [[-st-]] + نهاية الصفة. [[das Haus]] '
          'محايد، فالنهاية [[-e]]: [[das älteste Haus]].',
    ),
    WordOrderExercise(
      sentence: 'Berlin ist die größte Stadt in Deutschland.',
      translation: 'برلين أكبر مدينة في ألمانيا.',
      topic: 'before-noun',
      explanation:
          'قبل الاسم: الأداة + الصفة + [[-st-]] + نهاية الصفة. [[die Stadt]] '
          'مؤنّث، فالنهاية [[-e]]: [[die größte Stadt]].',
    ),
  ],
  words: a2SuperlativeWords,
);
