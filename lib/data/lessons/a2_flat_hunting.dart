import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_flat_hunting.dart';

const a2FlatHunting = Lesson(
  id: 'a2-30-flat-hunting',
  levelCode: 'A2',
  title: 'البحث عن شقة: الجملة الموصولة',
  titleGerman: 'Wohnungssuche: Relativsätze',
  sections: [
    ExplanationSection(
      title: 'الضمير الموصول',
      body:
          'الجملة الموصولة تصف اسماً (الذي / التي). الضمير الموصول مثل '
          'الأداة: [[der، die، das]]، والجمع [[die]]. يأخذ جنس الاسم:\n'
          '[[Das ist die Wohnung, die mir gefällt.]] (التي تعجبني)\n'
          '[[Das ist der Makler, der sehr nett ist.]]',
    ),
    ExplanationSection(
      title: 'Nominativ أم Akkusativ؟',
      body:
          'حالة الضمير من دوره في جملته هو. إذا كان مفعولاً فهو Akkusativ، '
          'ويتغيّر المذكّر وحده: [[den]]:',
      phrases: [
        Phrase(
          'der Makler, der mich angerufen hat',
          'السمسار الذي اتّصل بي (Nominativ)',
        ),
        Phrase(
          'der Makler, den ich angerufen habe',
          'السمسار الذي اتّصلتُ به (Akkusativ)',
        ),
        Phrase('die Wohnung, die ich gesehen habe', 'الشقّة التي رأيتها'),
        Phrase('das Haus, das wir kaufen', 'البيت الذي نشتريه'),
      ],
    ),
    ExplanationSection(
      title: 'الفعل في الآخر',
      body:
          'الفعل المصرَّف في آخر الجملة الموصولة، وقبلها فاصلة:\n'
          '[[Ich suche eine Wohnung, die einen Balkon hat.]]\n'
          '[[Die Wohnung, die wir besichtigt haben, ist zu teuer.]]',
    ),
  ],
  examples: [
    Phrase(
      'Wir suchen eine Wohnung, die zentral liegt.',
      'نبحث عن شقّة في موقع مركزي.',
    ),
    Phrase(
      'Der Vermieter, den wir getroffen haben, war sehr freundlich.',
      'المؤجّر الذي قابلناه كان لطيفاً جدّاً.',
    ),
    Phrase(
      'Das ist das Zimmer, das ich mieten möchte.',
      'هذه هي الغرفة التي أريد أن أستأجرها.',
    ),
    Phrase(
      'Die Mieter, die im Erdgeschoss wohnen, haben einen Hund.',
      'المستأجرون الذين يسكنون في الطابق الأرضي لديهم كلب.',
    ),
    Phrase('Ich mag Wohnungen, die renoviert sind.', 'أحبّ الشقق المجدَّدة.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das ist die Wohnung, ___ mir gefällt.',
      translation: 'هذه الشقّة التي تعجبني.',
      answer: 'die',
      distractors: ['der', 'das'],
      explanation: '[[die Wohnung]] مؤنّث، وهي الفاعل: [[die]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Der Makler, ___ ich angerufen habe, ist nicht da.]]',
      answer: 'den',
      distractors: ['der', 'dem'],
      optionsAreGerman: true,
      explanation:
          '[[ich]] هو الفاعل، والسمسار مفعول: Akkusativ المذكّر [[den]].',
    ),
    FillBlankExercise(
      sentence: 'Wir suchen ein Haus, das einen Garten ___.',
      translation: 'نبحث عن بيت فيه حديقة.',
      answer: 'hat',
      distractors: ['haben', 'hast'],
      explanation: 'الفعل في آخر الجملة الموصولة.',
    ),
    WordOrderExercise(
      sentence: 'Das ist der Nachbar, der immer laut ist.',
      translation: 'هذا الجار الذي يكون صاخباً دائماً.',
      explanation:
          'الضمير الموصول يتبع جنس الاسم قبله، والفعل المصرَّف في آخر الجملة '
          'الموصولة: [[der Nachbar, der … ist]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die Leute, ___ hier wohnen, sind nett.]]',
      answer: 'die',
      explanation: 'الجمع: [[die]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das ist der Mietvertrag, ___ ich unterschreiben muss.',
      translation: 'هذا عقد الإيجار الذي يجب أن أوقّعه.',
      answer: 'den',
      distractors: ['der', 'das'],
      topic: 'pronoun',
    ),
    FillBlankExercise(
      sentence: 'Ich kenne eine Frau, ___ eine Wohnung vermietet.',
      translation: 'أعرف امرأة تؤجّر شقّة.',
      answer: 'die',
      distractors: ['der', 'den'],
      topic: 'pronoun',
    ),
    FillBlankExercise(
      sentence: 'Das Haus, ___ wir besichtigt haben, ist ein Altbau.',
      translation: 'البيت الذي عاينّاه مبنى قديم.',
      answer: 'das',
      distractors: ['den', 'der'],
      topic: 'pronoun',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich suche eine Wohnung, die nicht so teuer ist.',
      distractors: [
        'Ich suche eine Wohnung, die ist nicht so teuer.',
        'Ich suche eine Wohnung, ist die nicht so teuer.',
      ],
      optionsAreGerman: true,
      topic: 'verb-end',
    ),
    WordOrderExercise(
      sentence: 'Der Makler, den ich kenne, ist sehr nett.',
      translation: 'السمسار الذي أعرفه لطيف جدّاً.',
      topic: 'verb-end',
    ),
  ],
  support: [
    // ── الضمير الموصول ──
    FillBlankExercise(
      sentence: 'Der Mieter, ___ unten wohnt, hat einen Hund.',
      translation: 'المستأجر الذي يسكن في الأسفل لديه كلب.',
      answer: 'der',
      distractors: ['den', 'die'],
      topic: 'pronoun',
      explanation: 'مذكّر، وهو الفاعل: [[der]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى يكون الضمير الموصول [[den]]؟',
      answer: 'مع المذكّر عندما يكون مفعولاً في جملته',
      distractors: ['مع الجمع دائماً', 'مع المؤنّث'],
      topic: 'pronoun',
      explanation: '[[der Mann, den ich kenne]].',
    ),
    FillBlankExercise(
      sentence: 'Das ist das Zimmer, ___ frei ist.',
      translation: 'هذه الغرفة الشاغرة.',
      answer: 'das',
      distractors: ['der', 'die'],
      topic: 'pronoun',
      explanation: '[[das Zimmer]] محايد: [[das]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Der Kühlschrank, ___ ich gekauft habe, ist kaputt.]]',
      answer: 'den',
      topic: 'pronoun',
      explanation: 'مذكّر ومفعول ([[ich]] الفاعل): [[den]].',
    ),
    WordOrderExercise(
      sentence: 'Die Küche, die wir haben, ist klein.',
      translation: 'المطبخ الذي لدينا صغير.',
      topic: 'pronoun',
      explanation: '[[die Küche]] مؤنّث: [[die]] في Nominativ وAkkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Wo sind die Schlüssel, ___ auf dem Tisch waren?',
      translation: 'أين المفاتيح التي كانت على الطاولة؟',
      answer: 'die',
      distractors: ['der', 'das'],
      topic: 'pronoun',
      explanation: 'الجمع: [[die]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Das ist der Hausmeister, ___ alles repariert.]]',
      answer: 'der',
      distractors: ['den', 'das'],
      optionsAreGerman: true,
      topic: 'pronoun',
      explanation: 'هو الذي يصلح (الفاعل): [[der]].',
    ),
    FillBlankExercise(
      sentence: 'Wie heißt der Makler, ___ du getroffen hast?',
      translation: 'ما اسم السمسار الذي قابلته؟',
      answer: 'den',
      distractors: ['der', 'dem'],
      topic: 'pronoun',
      explanation: '[[du]] الفاعل، والسمسار مفعول: [[den]].',
    ),
    // ── الفعل في الآخر ──
    FillBlankExercise(
      sentence: 'Ich suche eine Wohnung, die einen Balkon ___.',
      translation: 'أبحث عن شقّة فيها شرفة.',
      answer: 'hat',
      distractors: ['haben', 'hatte'],
      topic: 'verb-end',
      explanation: 'الفعل [[hat]] في آخر الجملة الموصولة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي الفعل المصرَّف في الجملة الموصولة؟',
      answer: 'في آخرها',
      distractors: ['بعد الضمير الموصول', 'في أوّل الجملة'],
      topic: 'verb-end',
      explanation: '[[…, die mir gefällt.]]',
    ),
    FillBlankExercise(
      sentence: 'Die Wohnung, die wir gesehen ___, ist zu klein.',
      translation: 'الشقّة التي رأيناها صغيرة جدّاً.',
      answer: 'haben',
      distractors: ['hat', 'sind'],
      topic: 'verb-end',
      explanation: 'الفعل المساعد في الآخر: [[gesehen haben]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالفعل: [[Das ist die Nachbarin, die oben ___.]] (wohnen)',
      answer: 'wohnt',
      topic: 'verb-end',
      explanation:
          'الضمير الموصول يتبع جنس الاسم قبله، والفعل المصرَّف في آخر الجملة '
          'الموصولة: [[…, die oben wohnt]].',
    ),
    WordOrderExercise(
      sentence: 'Ich habe einen Freund, der in Hamburg wohnt.',
      translation: 'لي صديق يسكن في هامبورغ.',
      topic: 'verb-end',
      explanation:
          'الضمير الموصول يتبع جنس الاسم قبله، والفعل المصرَّف في آخر الجملة '
          'الموصولة: [[…, der in Hamburg wohnt]].',
    ),
    FillBlankExercise(
      sentence: 'Das ist ein Zimmer, das man mieten ___.',
      translation: 'هذه غرفة يمكن استئجارها.',
      answer: 'kann',
      distractors: ['können', 'kannst'],
      topic: 'verb-end',
      explanation: 'الفعل المساعد المصرَّف في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Der Mann, der dort steht, ist der Vermieter.',
      distractors: [
        'Der Mann, der steht dort, ist der Vermieter.',
        'Der Mann, steht der dort, ist der Vermieter.',
      ],
      optionsAreGerman: true,
      topic: 'verb-end',
      explanation: '[[der dort steht]]: الفعل في الآخر.',
    ),
  ],
  words: a2FlatHuntingWords,
);
