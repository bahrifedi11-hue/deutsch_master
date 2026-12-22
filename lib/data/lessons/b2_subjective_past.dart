import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_subjective_past.dart';

const b2SubjectivePast = Lesson(
  id: 'b2-17-subjective-past',
  levelCode: 'B2',
  title: 'الافتراض عن الماضي: muss و dürfte و mag',
  titleGerman: 'Vermutungen II',
  sections: [
    ExplanationSection(
      title: 'درجات التأكّد',
      body:
          'من الأقوى إلى الأضعف:\n'
          '[[muss]] (أكيد تقريباً) ← [[dürfte]] (على الأرجح) ← [[könnte]] '
          '(ممكن) ← [[mag]] (قد يكون).',
      phrases: [
        Phrase('Das muss ein altes Grab sein.', 'لا بدّ أنّ هذا قبر قديم.'),
        Phrase('Das dürfte ein altes Grab sein.', 'هذا على الأرجح قبر قديم.'),
        Phrase(
          'Das könnte ein altes Grab sein.',
          'يمكن أن يكون هذا قبراً قديماً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'في الماضي',
      body:
          'الفعل المساعد كما هو، وفي الآخر Partizip II مع [[haben]] أو '
          '[[sein]]:',
      phrases: [
        Phrase(
          'Hier müssen viele Menschen gelebt haben.',
          'لا بدّ أنّ كثيراً من الناس عاشوا هنا.',
        ),
        Phrase(
          'Die Stadt dürfte sehr reich gewesen sein.',
          'كانت المدينة على الأرجح غنيّة جداً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'mag: قد يكون صحيحاً، لكن …',
      body: 'نقبل بفكرة الآخر، ثم نقول رأياً مختلفاً مع [[aber]]:',
      phrases: [
        Phrase(
          'Das mag stimmen, aber es gibt keinen Beweis.',
          'قد يكون هذا صحيحاً، لكن لا يوجد دليل.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'بدائل بلا فعل مساعد',
      body:
          '[[bestimmt / sicher]] مثل [[muss]]، و[[wahrscheinlich]] مثل '
          '[[dürfte]]، و[[möglicherweise / vielleicht]] مثل [[könnte]]. '
          'وهناك أيضاً: [[es ist denkbar, dass …]]',
      phrases: [
        Phrase('Er war wahrscheinlich ein König.', 'كان على الأرجح ملكاً.'),
        Phrase(
          'Es ist denkbar, dass die Menschen von hier geflohen sind.',
          'من الممكن أنّ الناس هربوا من هنا.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Fund muss über tausend Jahre alt sein.',
      'لا بدّ أنّ عمر الأثر المكتشَف أكثر من ألف سنة.',
    ),
    Phrase(
      'Der Herrscher dürfte jung gestorben sein.',
      'مات الحاكم على الأرجح شابّاً.',
    ),
    Phrase(
      'Das Feuer könnte die Stadt zerstört haben.',
      'من الممكن أنّ النار دمّرت المدينة.',
    ),
    Phrase(
      'Er mag ein guter Forscher sein, aber hier irrt er sich.',
      'قد يكون باحثاً جيّداً، لكنّه يخطئ هنا.',
    ),
    Phrase(
      'Möglicherweise lebten hier nur Soldaten.',
      'ربّما لم يعش هنا إلا جنود.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence:
          'Die Lichter sind aus. Ich bin fast sicher: Sie ___ schon '
          'schlafen.',
      translation: 'الأنوار مطفأة. أنا شبه متأكّد أنّهم نائمون.',
      answer: 'müssen',
      distractors: ['mögen', 'könnten'],
      explanation: 'شبه متأكّد: أقوى درجة هي [[müssen]].',
    ),
    FillBlankExercise(
      sentence: 'Der König muss sehr reich gewesen ___.',
      translation: 'لا بدّ أنّ الملك كان غنيّاً جداً.',
      answer: 'sein',
      distractors: ['haben', 'werden'],
      explanation: 'الماضي من [[sein]]: [[gewesen sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Das dürfte ein Fehler gewesen sein.',
      answer: 'Das war wahrscheinlich ein Fehler.',
      distractors: ['Das war sicher kein Fehler.', 'Das wird bald ein Fehler.'],
      optionsAreGerman: true,
      explanation: '[[dürfte]] = [[wahrscheinlich]]، والجملة في الماضي.',
    ),
    WordOrderExercise(
      sentence: 'Der Fund könnte sehr alt sein.',
      translation: 'يمكن أن يكون الأثر قديماً جداً.',
      explanation: '[[könnte]] ثانياً، و[[sein]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Das ___ stimmen, aber ich glaube es nicht.]] (قد يكون، '
          'mögen)',
      answer: 'mag',
      explanation: '[[mag … aber]]: نقبل بالفكرة ثم نعارضها.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أي جملة هي الأقوى (أكيد تقريباً)؟',
      answer: 'Er muss der Täter sein.',
      distractors: ['Er dürfte der Täter sein.', 'Er könnte der Täter sein.'],
      optionsAreGerman: true,
      topic: 'degree',
    ),
    FillBlankExercise(
      sentence: 'Die Menschen müssen hier Brot gebacken ___.',
      translation: 'لا بدّ أنّ الناس خبزوا الخبز هنا.',
      answer: 'haben',
      distractors: ['sein', 'werden'],
      topic: 'past',
    ),
    FillBlankExercise(
      sentence: 'Er ___ klug sein, aber freundlich ist er nicht.',
      translation: 'قد يكون ذكيّاً، لكنّه ليس لطيفاً.',
      answer: 'mag',
      distractors: ['darf', 'will'],
      topic: 'mag',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Sie könnten geflohen sein.',
      answer: 'Vielleicht sind sie geflohen.',
      distractors: ['Sie sind bestimmt geflohen.', 'Sie wollen bald fliehen.'],
      optionsAreGerman: true,
      topic: 'alternatives',
    ),
    WordOrderExercise(
      sentence: 'Das Grab muss leer gewesen sein.',
      translation: 'لا بدّ أنّ القبر كان فارغاً.',
      topic: 'past',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence:
          'Ich bin fast sicher: Das ___ ihr Bruder sein. Sie sehen genau '
          'gleich aus.',
      translation: 'لا بدّ أنّ هذا أخوها. يتشابهان تماماً.',
      answer: 'muss',
      distractors: ['mag', 'darf'],
      topic: 'degree',
      explanation: 'دليل قويّ وتأكّد كبير: [[muss]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة هي الأضعف؟',
      answer: 'Er könnte zu Hause sein.',
      distractors: ['Er muss zu Hause sein.', 'Er dürfte zu Hause sein.'],
      optionsAreGerman: true,
      topic: 'degree',
      explanation: '[[könnte]]: مجرّد إمكان.',
    ),
    MultipleChoiceExercise(
      prompt: 'رتّب من الأقوى إلى الأضعف:',
      answer: 'muss – dürfte – könnte',
      distractors: ['könnte – dürfte – muss', 'dürfte – muss – könnte'],
      optionsAreGerman: true,
      topic: 'degree',
      explanation: '[[muss]] ثم [[dürfte]] ثم [[könnte]].',
    ),
    WordOrderExercise(
      sentence: 'Das dürfte sehr teuer sein.',
      translation: 'هذا على الأرجح غالٍ جداً.',
      topic: 'degree',
      explanation: '[[dürfte]] في المكان الثاني، و[[sein]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Die Stadt könnte im Krieg zerstört ___ sein.',
      translation: 'من الممكن أنّ المدينة دُمّرت في الحرب.',
      answer: 'worden',
      distractors: ['geworden', 'werden'],
      topic: 'past',
      explanation: 'Passiv في الماضي: [[zerstört worden sein]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie muss den Bus verpasst ___.]] (في الماضي)',
      answer: 'haben',
      topic: 'past',
      explanation: '[[verpassen]] مع [[haben]].',
    ),
    FillBlankExercise(
      sentence: 'Der Herrscher dürfte hier gestorben ___.',
      translation: 'مات الحاكم هنا على الأرجح.',
      answer: 'sein',
      distractors: ['haben', 'werden'],
      topic: 'past',
      explanation: '[[sterben]] مع [[sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er muss krank gewesen sein.',
      distractors: [
        'Er muss krank sein gewesen.',
        'Er musst krank gewesen sein.',
      ],
      optionsAreGerman: true,
      topic: 'past',
      explanation: 'الترتيب: [[gewesen]] ثم [[sein]].',
    ),
    FillBlankExercise(
      sentence: 'Das ___ sein, aber ich bin trotzdem dagegen.',
      translation: 'قد يكون هذا، لكنّني ضدّه رغم ذلك.',
      answer: 'mag',
      distractors: ['will', 'soll'],
      topic: 'mag',
      explanation: '[[Das mag sein, aber …]] تعبير شائع.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Das mag richtig sein, aber es hilft uns nicht.',
      answer: 'Vielleicht ist es richtig, aber es nützt uns nichts.',
      distractors: [
        'Es gefällt mir und es hilft uns.',
        'Es ist sicher falsch und hilft uns nicht.',
      ],
      optionsAreGerman: true,
      topic: 'mag',
      explanation: '[[mag]] هنا لا تعني «يحبّ»، بل «قد يكون».',
    ),
    WordOrderExercise(
      sentence: 'Das mag stimmen, aber es ist teuer.',
      translation: 'قد يكون هذا صحيحاً، لكنّه غالٍ.',
      topic: 'mag',
      explanation: '[[mag]] في الجزء الأول، ثم [[aber]] في الجزء الثاني.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Er muss der König sein.',
      answer: 'Er ist bestimmt der König.',
      distractors: ['Er ist vielleicht der König.', 'Er ist nicht der König.'],
      optionsAreGerman: true,
      topic: 'alternatives',
      explanation: 'المعنى نفسه: [[muss]] = [[bestimmt]].',
    ),
    FillBlankExercise(
      sentence: 'Es ist ___, dass hier ein Haus stand.',
      translation: 'من الممكن أنّ بيتاً كان هنا.',
      answer: 'denkbar',
      distractors: ['denken', 'gedacht haben'],
      topic: 'alternatives',
      explanation: 'التعبير: [[es ist denkbar, dass …]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Sie dürfte fünfzig sein.',
      answer: 'Sie ist wahrscheinlich fünfzig.',
      distractors: [
        'Sie ist genau fünfzig.',
        'Sie darf noch nicht fünfzig sein.',
      ],
      optionsAreGerman: true,
      topic: 'alternatives',
      explanation: 'المعنى نفسه: [[dürfte]] = [[wahrscheinlich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة مثل [[könnte]] في المعنى؟',
      answer: 'möglicherweise',
      distractors: ['bestimmt', 'keinesfalls'],
      optionsAreGerman: true,
      topic: 'alternatives',
      explanation: '[[möglicherweise]] = ربّما.',
    ),
  ],
  words: b2SubjectivePastWords,
);
