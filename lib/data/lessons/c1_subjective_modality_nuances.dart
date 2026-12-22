import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_subjective_modality_nuances.dart';

const c1SubjectiveModalityNuances = Lesson(
  id: 'c1-09-subjective-modality-nuances',
  levelCode: 'C1',
  title: 'درجات اليقين: will و soll و mag و dürfte',
  titleGerman: 'Feinheiten der Modalität',
  sections: [
    ExplanationSection(
      title: 'سلّم اليقين',
      body:
          'من الأقوى إلى الأضعف: [[muss]] (متأكّد) ← [[dürfte]] (على '
          'الأغلب) ← [[könnte]] / [[mag]] (ممكن). والنفي القويّ [[kann '
          'nicht]]:',
      phrases: [
        Phrase(
          'Er muss der Täter sein, alle Spuren führen zu ihm.',
          'لا بدّ أنّه الفاعل، فكل الآثار تقود إليه.',
        ),
        Phrase(
          'Sie dürfte jetzt zu Hause sein.',
          'الأغلب أنّها في البيت الآن.',
        ),
        Phrase(
          'Das mag stimmen, aber es hilft uns nicht.',
          'قد يكون هذا صحيحاً، لكنّه لا يفيدنا.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'من يقول؟ will و soll',
      body:
          '[[will]]: هو نفسه يدّعي. [[soll]]: الناس يقولون. وللماضي: '
          'المصدر التامّ [[… haben / sein]]:',
      phrases: [
        Phrase('Er will nichts gesehen haben.', 'يدّعي أنّه لم يرَ شيئاً.'),
        Phrase(
          'Er soll ins Ausland geflohen sein.',
          'يُقال إنّه فرّ إلى الخارج.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'anscheinend أم scheinbar؟',
      body:
          '[[anscheinend]]: يبدو كذلك، وهو صحيح على الأرجح. [[scheinbar]]: '
          'يبدو كذلك، لكنّ الحقيقة غير ذلك:',
      phrases: [
        Phrase(
          'Es ist dunkel, anscheinend ist niemand da.',
          'المكان مظلم، يبدو أنّه لا أحد هناك.',
        ),
        Phrase(
          'Die Sonne dreht sich nur scheinbar um die Erde.',
          'الشمس تدور حول الأرض في الظاهر فقط.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أفعال مع zu',
      body:
          '[[scheinen … zu]] يبدو أنّه · [[drohen … zu]] يوشك (شيء سيّئ) · '
          '[[pflegen … zu]] اعتاد:',
      phrases: [
        Phrase('Das Haus droht einzustürzen.', 'البيت يوشك أن ينهار.'),
        Phrase('Er pflegt früh aufzustehen.', 'اعتاد أن يستيقظ باكراً.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der mutmaßliche Täter soll einen Komplizen gehabt haben.',
      'يُقال إنّ الفاعل المشتبه به كان له شريك.',
    ),
    Phrase(
      'Die Zeugin will das Auto genau gesehen haben.',
      'تدّعي الشاهدة أنّها رأت السيّارة جيّداً.',
    ),
    Phrase(
      'Der Dieb kann nicht durch das Fenster gekommen sein.',
      'لا يمكن أن يكون السارق قد دخل من النافذة.',
    ),
    Phrase('Die Lage scheint sich zu beruhigen.', 'يبدو أنّ الوضع يهدأ.'),
    Phrase('Seine Geduld war nur scheinbar.', 'كان صبره ظاهرياً فقط.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Man sagt, dass er reich ist. Er ___ reich sein.',
      translation: 'يُقال إنّه غنيّ.',
      answer: 'soll',
      distractors: ['will', 'muss'],
      explanation: 'كلام الناس عنه: [[soll]].',
    ),
    FillBlankExercise(
      sentence: 'Er behauptet, dass er Arzt ist. Er ___ Arzt sein.',
      translation: 'يدّعي أنّه طبيب.',
      answer: 'will',
      distractors: ['soll', 'dürfte'],
      explanation: 'ادّعاؤه عن نفسه: [[will]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة مناسبة؟ (الوضع ليس كما يبدو)',
      german: 'Er schlief nur ___, in Wahrheit hörte er alles.',
      answer: 'scheinbar',
      distractors: ['anscheinend', 'mutmaßlich'],
      optionsAreGerman: true,
      explanation: 'الجملة الثانية تكشف أنّ الظاهر غير صحيح: [[scheinbar]].',
    ),
    WordOrderExercise(
      sentence: 'Die Mauer droht auf die Straße zu fallen.',
      translation: 'الجدار يوشك أن يسقط على الشارع.',
      explanation: '[[drohen … zu]] + مصدر في الآخر لخطر قريب.',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل [[pflegen]]: [[Sonntags ___ er lange zu schlafen.]]',
      answer: 'pflegt',
      explanation: '[[pflegen … zu]] = عادة ثابتة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das Licht brennt, sie ___ zu Hause sein. Ich bin ganz sicher.',
      translation: 'الضوء مشتعل، لا بدّ أنّها في البيت. أنا متأكّد تماماً.',
      answer: 'muss',
      distractors: ['mag', 'soll'],
      topic: 'scale',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Sie will ihn nie getroffen haben.',
      answer: 'تدّعي أنّها لم تلتقِ به قطّ',
      distractors: ['لا تريد أن تلتقي به', 'يقول الناس إنّها لم تلتقِ به'],
      topic: 'willsoll',
    ),
    FillBlankExercise(
      sentence: '___ regnet es, denn alle tragen Schirme.',
      translation: 'يبدو أنّها تمطر، فالجميع يحملون مظلّات.',
      answer: 'Anscheinend',
      distractors: ['Scheinbar nicht', 'Geschweige'],
      topic: 'schein',
    ),
    FillBlankExercise(
      sentence: 'Der Streit ___ zu eskalieren.',
      translation: 'الخلاف يوشك أن يتصاعد.',
      answer: 'droht',
      distractors: ['pflegt', 'soll'],
      topic: 'zu',
    ),
    WordOrderExercise(
      sentence: 'Der Täter soll sehr jung gewesen sein.',
      translation: 'يُقال إنّ الفاعل كان صغيراً جدّاً.',
      topic: 'willsoll',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence:
          'Es ist spät, die Geschäfte ___ schon geschlossen sein. Fast '
          'sicher!',
      translation: 'الوقت متأخّر، والأغلب أنّ المحلات أُغلقت. شبه أكيد!',
      answer: 'dürften',
      distractors: ['wollen', 'mögen nicht'],
      topic: 'scale',
      explanation: 'احتمال كبير: [[dürfte]]، ومع الجمع [[dürften]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعبّر عن أقوى يقين؟',
      answer: 'Das muss ein Irrtum sein.',
      distractors: [
        'Das könnte ein Irrtum sein.',
        'Das dürfte ein Irrtum sein.',
      ],
      optionsAreGerman: true,
      topic: 'scale',
      explanation: 'الترتيب: [[muss]] ثم [[dürfte]] ثم [[könnte]].',
    ),
    FillBlankExercise(
      sentence:
          'Er war gestern in Rom. Er ___ den Mord in Berlin nicht begangen '
          'haben.',
      translation: 'كان أمس في روما. لا يمكن أن يكون ارتكب الجريمة في برلين.',
      answer: 'kann',
      distractors: ['muss', 'soll'],
      topic: 'scale',
      explanation: 'استحالة منطقية: [[kann nicht … haben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Das mag sein.',
      answer: 'هذا ممكن',
      distractors: ['هذا يعجبني', 'هذا أكيد'],
      topic: 'scale',
      explanation: '[[mögen]] هنا للاحتمال، لا للإعجاب.',
    ),
    FillBlankExercise(
      sentence:
          'In der Zeitung steht, dass der Star heiratet. Er ___ bald '
          'heiraten.',
      translation: 'في الجريدة أنّ النجم سيتزوّج. يُقال إنّه سيتزوّج قريباً.',
      answer: 'soll',
      distractors: ['will', 'mag'],
      topic: 'willsoll',
      explanation: 'الخبر من الجريدة، لا منه هو: [[soll]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل: [[Er sagt, er war im Kino. Er ___ im Kino gewesen '
          'sein.]]',
      answer: 'will',
      topic: 'willsoll',
      explanation: 'ادّعاء منه عن نفسه: [[will]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie soll das Geld versteckt haben.',
      distractors: [
        'Sie soll das Geld versteckt hat.',
        'Sie soll haben das Geld versteckt.',
      ],
      optionsAreGerman: true,
      topic: 'willsoll',
      explanation: 'المصدر التامّ في الآخر: [[versteckt haben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق؟',
      german: 'Der Mond ist scheinbar größer als die Sterne.',
      answer: 'يبدو أكبر، وليس كذلك',
      distractors: ['هو أكبر فعلاً', 'لا نعرف'],
      topic: 'schein',
      explanation: '[[scheinbar]] = في الظاهر فقط.',
    ),
    FillBlankExercise(
      sentence: 'Er kommt nicht. ___ hat er den Zug verpasst.',
      translation: 'لم يأتِ. يبدو أنّه فاته القطار.',
      answer: 'Anscheinend',
      distractors: ['Sprichwörtlich', 'Gleichwohl'],
      topic: 'schein',
      explanation: 'تخمين معقول ممّا نراه: [[anscheinend]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة تعني «في الظاهر فقط»: [[Der Riese im Film ist nur '
          '___ groß.]]',
      answer: 'scheinbar',
      topic: 'schein',
      explanation: 'الحقيقة غير الظاهر: [[scheinbar]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ___ jeden Abend zu lesen. Das macht sie seit Jahren.',
      translation: 'اعتادت أن تقرأ كل مساء. تفعل ذلك منذ سنوات.',
      answer: 'pflegt',
      distractors: ['droht', 'scheint'],
      topic: 'zu',
      explanation: 'عادة قديمة: [[pflegen … zu]].',
    ),
    FillBlankExercise(
      sentence: 'Das Wetter ___ besser zu werden.',
      translation: 'يبدو أنّ الطقس يتحسّن.',
      answer: 'scheint',
      distractors: ['droht', 'pflegt'],
      topic: 'zu',
      explanation: 'شيء إيجابي ننتظره: [[scheinen]]، أما [[drohen]] فللخطر.',
    ),
    WordOrderExercise(
      sentence: 'Der alte Baum scheint krank zu sein.',
      translation: 'يبدو أنّ الشجرة القديمة مريضة.',
      topic: 'zu',
      explanation: '[[scheinen]] + [[zu]] + المصدر في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das Schiff droht zu sinken.',
      distractors: ['Das Schiff droht sinken.', 'Das Schiff droht zum sinken.'],
      optionsAreGerman: true,
      topic: 'zu',
      explanation: 'بعد [[drohen]] المصدر مع [[zu]].',
    ),
    WordOrderExercise(
      sentence: 'Er pflegte abends Tee zu trinken.',
      translation: 'كان معتاداً أن يشرب الشاي مساءً.',
      topic: 'zu',
      explanation: 'المصدر مع [[zu]] في آخر الجملة.',
    ),
  ],
  words: c1SubjectiveModalityNuancesWords,
);
