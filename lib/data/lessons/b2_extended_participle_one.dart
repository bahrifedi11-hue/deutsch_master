import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_extended_participle_one.dart';

const b2ExtendedParticipleOne = Lesson(
  id: 'b2-26-extended-participle-one',
  levelCode: 'B2',
  title: 'الصفة الموسّعة مع Partizip I',
  titleGerman: 'Erweitertes Partizip I',
  sections: [
    ExplanationSection(
      title: 'من الجملة الموصولة إلى الصفة',
      body:
          'Partizip I هو المصدر مع [[-d]]: [[steigen → steigend]]. نضعه '
          'قبل الاسم بنهاية الصفة، ونضع معه معلومات أخرى:',
      phrases: [
        Phrase(
          'die Preise, die ständig steigen',
          'الأسعار التي ترتفع باستمرار',
        ),
        Phrase('die ständig steigenden Preise', 'الأسعار المرتفعة باستمرار'),
      ],
    ),
    ExplanationSection(
      title: 'المعنى',
      body: 'الفعل يحدث في الوقت نفسه، والاسم هو الفاعل:',
      phrases: [
        Phrase(
          'die in der Stadt lebenden Familien = die Familien, die in der '
              'Stadt leben',
          'العائلات التي تعيش في المدينة',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كيف نقرأ؟',
      body:
          'نبدأ بالأداة، ثم نقفز إلى الاسم، ثم نقرأ ما بينهما. النهاية '
          'تتبع الاسم كأي صفة:',
      phrases: [
        Phrase(
          'der vor dem Haus wartende Investor',
          'المستثمر الذي ينتظر أمام البيت',
        ),
        Phrase(
          'Ich spreche mit dem vor dem Haus wartenden Investor.',
          'أتكلّم مع المستثمر الذي ينتظر أمام البيت.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أين نستعملها؟',
      body:
          'في الجرائد والنصوص العلمية والرسمية. في الكلام نستعمل الجملة '
          'الموصولة، فهي أسهل:',
      phrases: [
        Phrase(
          'Das Haus, das seit Jahren leer steht, wird verkauft.',
          'البيت الفارغ منذ سنوات سيُباع.',
        ),
        Phrase(
          'Das seit Jahren leer stehende Haus wird verkauft.',
          'البيت الفارغ منذ سنوات سيُباع.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die schnell wachsende Stadt braucht mehr Wohnungen.',
      'المدينة التي تنمو بسرعة تحتاج إلى مساكن أكثر.',
    ),
    Phrase(
      'Die gegen das Bauvorhaben protestierenden Anwohner trafen sich '
          'im Park.',
      'التقى السكّان المحتجّون على مشروع البناء في الحديقة.',
    ),
    Phrase(
      'Man spricht über das immer größer werdende Problem.',
      'يتحدّث الناس عن المشكلة التي تكبر باستمرار.',
    ),
    Phrase(
      'Der neben der Schule liegende Park wird größer.',
      'الحديقة الواقعة بجانب المدرسة ستصير أكبر.',
    ),
    Phrase(
      'Den am Rand der Stadt wohnenden Menschen fehlt ein Bus.',
      'الناس الساكنون في طرف المدينة تنقصهم حافلة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'die Kinder, die laut spielen → die laut ___ Kinder',
      translation: 'الأطفال الذين يلعبون بصوت عالٍ',
      answer: 'spielenden',
      distractors: ['spielende', 'gespielten'],
      explanation:
          'المصدر [[spielen]] مع [[-d]]، ونهاية الجمع بعد [[die]]: [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Der seit Stunden ___ Regen macht alle müde.',
      translation: 'المطر الهاطل منذ ساعات يتعب الجميع.',
      answer: 'fallende',
      distractors: ['fallenden', 'gefallen'],
      explanation:
          'بعد [[der]] في Nominativ تكون النهاية [[-e]]: [[fallende]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'das am Fluss liegende Haus',
      answer: 'das Haus, das am Fluss liegt',
      distractors: [
        'das Haus, das am Fluss lag',
        'der Fluss, der am Haus liegt',
      ],
      optionsAreGerman: true,
      explanation: 'الاسم [[Haus]] هو الفاعل، والفعل في الحاضر.',
    ),
    WordOrderExercise(
      sentence: 'Die ständig steigenden Mieten ärgern viele Menschen.',
      translation: 'الإيجارات المرتفعة باستمرار تزعج كثيراً من الناس.',
      explanation: 'الأداة، ثم الصفة الموسّعة، ثم الاسم، وبعده الفعل.',
    ),
    TypingExercise(
      prompt: 'حوّل الفعل إلى Partizip I بلا نهاية: [[lachen → ___]]',
      answer: 'lachend',
      explanation: 'المصدر مع [[-d]]: [[lachend]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'die Leute, die im Park schlafen → die im Park ___ Leute',
      translation: 'الناس الذين ينامون في الحديقة',
      answer: 'schlafenden',
      distractors: ['geschlafenen', 'schlafende'],
      topic: 'form',
    ),
    FillBlankExercise(
      sentence: 'Er hilft der im Regen ___ Frau.',
      translation: 'يساعد المرأة التي تنتظر تحت المطر.',
      answer: 'wartenden',
      distractors: ['wartende', 'gewarteten'],
      topic: 'ending',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'die schnell wachsenden Städte',
      answer: 'die Städte, die schnell wachsen',
      distractors: [
        'die Städte, die schnell gewachsen sind',
        'die Städte, die schnell wachsen sollen',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
    ),
    WordOrderExercise(
      sentence: 'Der laut bellende Hund gehört unseren Nachbarn.',
      translation: 'الكلب الذي ينبح بصوت عالٍ لجيراننا.',
      topic: 'order',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى صفة موسّعة:',
      german: 'der Mann, der neben mir sitzt',
      answer: 'der neben mir sitzende Mann',
      distractors: [
        'der sitzende neben mir Mann',
        'der neben mir gesessene Mann',
      ],
      optionsAreGerman: true,
      topic: 'order',
    ),
  ],
  support: [
    TypingExercise(
      prompt: 'حوّل الفعل إلى Partizip I بلا نهاية: [[wachsen → ___]]',
      answer: 'wachsend',
      topic: 'form',
      explanation: 'المصدر [[wachsen]] مع [[-d]].',
    ),
    FillBlankExercise(
      sentence: 'das Kind, das weint → das ___ Kind',
      translation: 'الطفل الذي يبكي',
      answer: 'weinende',
      distractors: ['geweinte', 'weinen'],
      topic: 'form',
      explanation: 'المصدر مع [[-d]]، والنهاية بعد [[das]]: [[-e]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة هي Partizip I؟',
      answer: 'steigend',
      distractors: ['gestiegen', 'steigen'],
      optionsAreGerman: true,
      topic: 'form',
      explanation: 'Partizip I ينتهي بـ[[-d]].',
    ),
    FillBlankExercise(
      sentence: 'Die ___ Preise machen vielen Sorgen.',
      translation: 'الأسعار المتزايدة تقلق كثيرين.',
      answer: 'steigenden',
      distractors: ['gestiegen', 'steigende'],
      topic: 'form',
      explanation: '[[steigend]] مع نهاية الجمع بعد [[die]]: [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'ein vor dem Laden ___ Auto',
      translation: 'سيارة واقفة أمام المحلّ',
      answer: 'stehendes',
      distractors: ['stehende', 'stehender'],
      topic: 'ending',
      explanation: 'بعد [[ein]] مع اسم محايد تكون النهاية [[-es]].',
    ),
    FillBlankExercise(
      sentence: 'Wir sprechen mit den im Haus ___ Familien.',
      translation: 'نتكلّم مع العائلات الساكنة في البيت.',
      answer: 'wohnenden',
      distractors: ['wohnende', 'wohnender'],
      topic: 'ending',
      explanation: 'بعد [[den]] في Dativ الجمع: [[-en]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بالنهاية الصحيحة: [[der im Garten arbeitend___ Mann]] (حرف '
          'واحد)',
      answer: 'e',
      topic: 'ending',
      explanation: 'بعد [[der]] في Nominativ: [[arbeitende]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich sehe den dort wartenden Bus.',
      distractors: [
        'Ich sehe den dort wartende Bus.',
        'Ich sehe den dort wartender Bus.',
      ],
      optionsAreGerman: true,
      topic: 'ending',
      explanation: 'بعد [[den]] في Akkusativ المذكّر: [[-en]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'der im Zug lesende Mann',
      answer: 'der Mann, der im Zug liest',
      distractors: [
        'der Mann, der im Zug gelesen wird',
        'der Mann, der den Zug liest',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'الاسم [[Mann]] هو الذي يقرأ.',
    ),
    MultipleChoiceExercise(
      prompt: 'من يحتجّ هنا؟',
      german: 'die gegen den Lärm protestierenden Anwohner',
      answer: 'die Anwohner',
      distractors: ['der Lärm', 'die Polizei'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'الاسم الذي بعد Partizip I هو الفاعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'die Familien, die dort leben',
      answer: 'die dort lebenden Familien',
      distractors: [
        'die dort gelebten Familien',
        'die dort zu lebenden Familien',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'الفعل يحدث الآن: Partizip I.',
    ),
    FillBlankExercise(
      sentence: 'Das leer ___ Haus soll saniert werden.',
      translation: 'من المقرّر ترميم البيت الفارغ.',
      answer: 'stehende',
      distractors: ['gestandene', 'stehenden'],
      topic: 'meaning',
      explanation: '[[das Haus, das leer steht]]: الفعل في الحاضر.',
    ),
    WordOrderExercise(
      sentence: 'Die dort spielenden Kinder sind meine Neffen.',
      translation: 'الأطفال الذين يلعبون هناك أبناء أخي.',
      topic: 'order',
      explanation: '[[dort]] قبل Partizip I، والاسم بعده.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'die in Bonn wohnende Frau',
      distractors: ['die wohnende in Bonn Frau', 'die Frau in Bonn wohnende'],
      optionsAreGerman: true,
      topic: 'order',
      explanation: 'المعلومات بين الأداة وPartizip I، والاسم في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الاسم الذي تتبعه الأداة الأولى [[der]]؟',
      german: 'der neben dem Rathaus liegende Platz',
      answer: 'Platz',
      distractors: ['Rathaus', 'liegende'],
      optionsAreGerman: true,
      topic: 'order',
      explanation: 'نقفز من الأداة إلى الاسم في الآخر: [[der … Platz]].',
    ),
  ],
  words: b2ExtendedParticipleOneWords,
);
