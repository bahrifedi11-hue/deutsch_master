import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_film_theatre_review.dart';

const c1FilmTheatreReview = Lesson(
  id: 'c1-44-film-theatre-review',
  levelCode: 'C1',
  title: 'نقد فيلم أو مسرحية',
  titleGerman: 'Die Rezension',
  sections: [
    ExplanationSection(
      title: 'البناء',
      body:
          'معلومات (العنوان، المخرج، السنة) ← ملخّص قصير بلا كشف النهاية ← '
          'تحليل ← حكم معلّل:',
      phrases: [
        Phrase(
          'Der Film „Nordwind“ erzählt von einer Lehrerin auf einer Insel.',
          'يحكي فيلم «ريح الشمال» عن معلّمة في جزيرة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'صفات دقيقة',
      body:
          'لا نكتفي بـ[[gut]] و[[schlecht]]: [[packend]] مشوّق · '
          '[[langatmig]] مملّ لطوله · [[vielschichtig]] متعدّد الطبقات · '
          '[[vorhersehbar]] متوقّع:',
      phrases: [
        Phrase(
          'Die ersten Szenen sind packend, der Mittelteil ist langatmig.',
          'المشاهد الأولى مشوّقة، والجزء الأوسط مملّ لطوله.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'مدح مع تحفّظ',
      body: '[[zwar …, doch …]] · [[so … auch …, so …]] = مهما كان … فإنّ …:',
      phrases: [
        Phrase(
          'So schön die Bilder auch sind, so leer bleibt die Handlung.',
          'مهما كانت الصور جميلة، تبقى القصّة فارغة.',
        ),
        Phrase(
          'Zwar ist der Film lang, doch er langweilt nie.',
          'الفيلم طويل حقّاً، لكنّه لا يُملّ أبداً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الحكم المعلّل',
      body: 'نذكر السبب ولمن يناسب العمل:',
      phrases: [
        Phrase(
          'Wer leise Filme mag, wird diesen lieben.',
          'من يحبّ الأفلام الهادئة سيحبّ هذا.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Regisseurin verzichtet auf Musik.',
      'تستغني المخرجة عن الموسيقى.',
    ),
    Phrase(
      'Besonders überzeugt die Hauptdarstellerin.',
      'الممثّلة الرئيسية مقنعة بشكل خاصّ.',
    ),
    Phrase('Das Ende soll hier nicht verraten werden.', 'لن نكشف النهاية هنا.'),
    Phrase(
      'Das Bühnenbild besteht nur aus einem Tisch.',
      'يتكوّن ديكور المسرح من طاولة واحدة فقط.',
    ),
    Phrase(
      'Trotz kleiner Schwächen ist das Stück sehenswert.',
      'المسرحية تستحقّ المشاهدة رغم نقاط ضعف صغيرة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ spannend das Buch auch ist, so schwach ist der Film.',
      translation: 'مهما كان الكتاب مشوّقاً، فالفيلم ضعيف.',
      answer: 'So',
      distractors: ['Zwar', 'Sehr'],
      explanation: 'القالب: [[so … auch …, so …]]',
    ),
    FillBlankExercise(
      sentence: 'Zwar ist das Stück kurz, ___ es bleibt im Kopf.',
      translation: 'المسرحية قصيرة حقّاً، لكنّها تبقى في الذاكرة.',
      answer: 'doch',
      distractors: ['weil', 'dass'],
      explanation: 'القالب: [[zwar …, doch …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي لا يُكتب في النقد؟',
      answer: 'النهاية المفاجئة',
      distractors: ['اسم المخرجة', 'رأي معلّل'],
      explanation: 'لا نفسد المفاجأة على القارئ.',
    ),
    WordOrderExercise(
      sentence: 'Die Schauspieler überzeugen bis zur letzten Minute.',
      translation: 'الممثّلون مقنعون حتى آخر دقيقة.',
      explanation: '[[überzeugen]] هنا بلا مفعول: يكون مقنعاً.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صفة تعني «مشوّق جدّاً»؟',
      answer: 'packend',
      distractors: ['langatmig', 'vorhersehbar'],
      optionsAreGerman: true,
      explanation: '[[packend]] = يشدّ المشاهد.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          'So gut die Schauspieler ___ sind, so schwach ist die Geschichte.',
      translation: 'مهما كان الممثّلون جيّدين، فالقصّة ضعيفة.',
      answer: 'auch',
      distractors: ['doch', 'aber'],
      topic: 'concede',
    ),
    MultipleChoiceExercise(
      prompt: 'بأيّ جزء يبدأ النقد عادةً؟',
      answer: 'بمعلومات عن العمل',
      distractors: ['بالحكم النهائي', 'بالنهاية'],
      topic: 'structure',
    ),
    FillBlankExercise(
      sentence: 'Drei Stunden, und kaum etwas passiert: Der Film ist ___.',
      translation: 'ثلاث ساعات ولا يكاد يحدث شيء: الفيلم مملّ لطوله.',
      answer: 'langatmig',
      distractors: ['packend', 'kurzweilig'],
      topic: 'adjectives',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حكم معلّل؟',
      answer: 'Der Film lohnt sich, weil die Figuren echt wirken.',
      distractors: ['Der Film ist halt gut.', 'Super Film, unbedingt ansehen!'],
      optionsAreGerman: true,
      topic: 'verdict',
    ),
    WordOrderExercise(
      sentence: 'Zwar ist das Ende traurig, doch es überzeugt.',
      translation: 'النهاية حزينة حقّاً، لكنّها مقنعة.',
      topic: 'concede',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Zwar kennt man die Geschichte, ___ sie berührt noch immer.',
      translation: 'القصّة معروفة حقّاً، لكنّها ما زالت مؤثّرة.',
      answer: 'doch',
      distractors: ['denn', 'ob'],
      topic: 'concede',
      explanation: '[[zwar …, doch …]]: نعترف ثم نعارض.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[So alt der Film auch ist, ___ modern wirkt '
          'er.]]',
      answer: 'so',
      topic: 'concede',
      explanation: 'المعنى نفسه: [[so … auch …, so …]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'So teuer der Film auch war, so langweilig ist er.',
      answer: 'Der Film war teuer, aber er ist langweilig.',
      distractors: [
        'Der Film ist billig und langweilig.',
        'Der Film ist teuer, weil er langweilig ist.',
      ],
      optionsAreGerman: true,
      topic: 'concede',
      explanation: 'تحفّظ: الكلفة لم تنفع.',
    ),
    MultipleChoiceExercise(
      prompt: 'رتّب أجزاء النقد:',
      answer: 'معلومات، ملخّص، تحليل، حكم',
      distractors: ['حكم، نهاية، معلومات، ملخّص', 'تحليل، معلومات، نهاية، حكم'],
      topic: 'structure',
      explanation: 'من المعلومة إلى الرأي.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما طول الملخّص المناسب؟',
      answer: 'بضع جمل بلا كشف النهاية',
      distractors: ['كل المشاهد بالتفصيل', 'كلمة واحدة'],
      topic: 'structure',
      explanation: 'الملخّص يعرّف بالقصّة فقط.',
    ),
    FillBlankExercise(
      sentence: 'Das ___ wird hier natürlich nicht verraten.',
      translation: 'لن نكشف النهاية هنا طبعاً.',
      answer: 'Ende',
      distractors: ['Titel', 'Kino'],
      topic: 'structure',
      explanation: 'لا نفسد المفاجأة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صفة تعني «كنت أعرف ما سيحدث»؟',
      answer: 'vorhersehbar',
      distractors: ['packend', 'vielschichtig'],
      optionsAreGerman: true,
      topic: 'adjectives',
      explanation: '[[vorhersehen]] = يتوقّع مسبقاً.',
    ),
    FillBlankExercise(
      sentence: 'Die Figur hat viele Seiten und Geheimnisse. Sie ist ___.',
      translation: 'للشخصية جوانب وأسرار كثيرة. إنّها متعدّدة الطبقات.',
      answer: 'vielschichtig',
      distractors: ['langatmig', 'flach'],
      topic: 'adjectives',
      explanation: '[[viel + Schicht]]: طبقات كثيرة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صفة مدح؟',
      answer: 'packend',
      distractors: ['langatmig', 'vorhersehbar'],
      optionsAreGerman: true,
      topic: 'adjectives',
      explanation: '[[packend]] = مشوّق.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة أدقّ من [[gut]] لتمثيل جيّد؟',
      answer: 'überzeugend',
      distractors: ['nett', 'okay'],
      optionsAreGerman: true,
      topic: 'adjectives',
      explanation: 'صفة دقيقة تقول لماذا أعجبنا.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي ينقص هذا الحكم؟',
      german: 'Das Stück ist schlecht.',
      answer: 'السبب',
      distractors: ['الفعل', 'العنوان'],
      topic: 'verdict',
      explanation: 'كل حكم يحتاج إلى تعليل.',
    ),
    FillBlankExercise(
      sentence:
          'Der Film ist sehenswert, ___ er ein schwieriges Thema leicht '
          'erzählt.',
      translation: 'الفيلم يستحقّ المشاهدة لأنّه يحكي موضوعاً صعباً بخفّة.',
      answer: 'weil',
      distractors: ['obwohl', 'damit'],
      topic: 'verdict',
      explanation: 'نعلّل الحكم بـ[[weil]].',
    ),
    WordOrderExercise(
      sentence: 'Wer Action erwartet, wird enttäuscht sein.',
      translation: 'من يتوقّع الحركة سيخيب ظنّه.',
      topic: 'verdict',
      explanation: 'نقول لمن لا يناسب الفيلم.',
    ),
    WordOrderExercise(
      sentence: 'Das Stück eignet sich auch für Jugendliche.',
      translation: 'المسرحية مناسبة للشباب أيضاً.',
      topic: 'verdict',
      explanation: 'المعنى نفسه: [[sich eignen für]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تجمع المدح والتحفّظ؟',
      answer: 'Schöne Bilder, doch das Tempo fehlt.',
      distractors: [
        'Schöne Bilder und tolle Musik.',
        'Keine Bilder, kein Tempo.',
      ],
      optionsAreGerman: true,
      topic: 'concede',
      explanation: '[[doch]] تُدخل التحفّظ.',
    ),
  ],
  words: c1FilmTheatreReviewWords,
);
