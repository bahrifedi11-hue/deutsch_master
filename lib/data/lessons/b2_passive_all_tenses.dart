import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_passive_all_tenses.dart';

const b2PassiveAllTenses = Lesson(
  id: 'b2-06-passive-all-tenses',
  levelCode: 'B2',
  title: 'Passiv في كل الأزمنة ومع الأفعال المساعدة',
  titleGerman: 'Passiv: alle Zeiten',
  sections: [
    ExplanationSection(
      title: 'مراجعة سريعة',
      body:
          'نعرف المضارع و[[Präteritum]] و[[Perfekt]]. في Perfekt نستعمل '
          '[[sein]] مع [[worden]]، لا [[geworden]]:',
      phrases: [
        Phrase('Der Patient wird operiert.', 'تُجرى للمريض عملية.'),
        Phrase('Der Patient wurde operiert.', 'أُجريت للمريض عملية.'),
        Phrase('Der Patient ist operiert worden.', 'أُجريت للمريض عملية.'),
      ],
    ),
    ExplanationSection(
      title: 'الجديد: Plusquamperfekt',
      body:
          'حدث مبنيّ للمجهول وقع قبل حدث آخر في الماضي: [[war]] + Partizip '
          'II + [[worden]]:',
      phrases: [
        Phrase(
          'Er war schon operiert worden, als seine Frau kam.',
          'كانت العملية قد أُجريت له عندما جاءت زوجته.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'مع فعل مساعد (Modalverb) في الماضي',
      body:
          'الأسهل والأكثر استعمالاً هو Präteritum: الفعل المساعد في '
          'الماضي، وفي الآخر Partizip II + [[werden]].\n'
          'وفي Perfekt نستعمل [[hat]] وثلاثة أفعال في الآخر: Partizip II '
          'ثم [[werden]] ثم مصدر الفعل المساعد:',
      phrases: [
        Phrase(
          'Sie musste sofort operiert werden.',
          'كان يجب أن تُجرى لها عملية فوراً.',
        ),
        Phrase(
          'Sie hat operiert werden müssen.',
          'كان يجب أن تُجرى لها عملية.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'في الجملة الفرعية',
      body: 'الفعل المصرَّف يأتي في الآخر:',
      phrases: [
        Phrase(
          'Er blieb im Krankenhaus, weil er operiert werden musste.',
          'بقي في المستشفى لأنه كان يجب أن تُجرى له عملية.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Wunde war schon gereinigt worden, als der Arzt kam.',
      'كان الجرح قد نُظّف عندما جاء الطبيب.',
    ),
    Phrase(
      'Das Medikament konnte nicht geliefert werden.',
      'لم يكن توصيل الدواء ممكناً.',
    ),
    Phrase(
      'Die Patienten haben untersucht werden müssen.',
      'كان يجب فحص المرضى.',
    ),
    Phrase(
      'Ich weiß nicht, warum er nicht behandelt wurde.',
      'لا أعرف لماذا لم يُعالَج.',
    ),
    Phrase(
      'Nachdem sie untersucht worden war, durfte sie nach Hause gehen.',
      'بعد أن فُحصت سُمح لها بالعودة إلى البيت.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Als ich ankam, ___ mein Vater schon untersucht worden.',
      translation: 'عندما وصلت كان أبي قد فُحص.',
      answer: 'war',
      distractors: ['hatte', 'wurde'],
      explanation:
          'الفحص وقع قبل الوصول، وPassiv يأخذ [[sein]]: [[war … worden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er musste operiert werden.',
      distractors: ['Er musste operiert worden.', 'Er musste werden operiert.'],
      optionsAreGerman: true,
      explanation:
          'بعد الفعل المساعد: Partizip II ثم المصدر [[werden]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Das Bein hat operiert werden ___.',
      translation: 'كان يجب أن تُجرى عملية للساق.',
      answer: 'müssen',
      distractors: ['gemusst', 'musste'],
      explanation:
          'في Perfekt يأتي الفعل المساعد مصدراً في الآخر: [[hat … werden '
          'müssen]].',
    ),
    WordOrderExercise(
      sentence: 'Der Termin musste verschoben werden.',
      translation: 'كان يجب تأجيل الموعد.',
      explanation:
          'الفعل المساعد في المكان الثاني، ثم [[verschoben werden]] في '
          'الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Das Kind ist gestern geimpft ___.]] '
          '(Perfekt Passiv)',
      answer: 'worden',
      explanation: 'في Passiv نقول [[worden]]، لا [[geworden]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Nachdem er untersucht worden ___, ging er nach Hause.',
      translation: 'بعد أن فُحص ذهب إلى البيت.',
      answer: 'war',
      distractors: ['hatte', 'wurde'],
      topic: 'pluperfect',
    ),
    FillBlankExercise(
      sentence: 'Der Verletzte konnte gerettet ___.',
      translation: 'أمكن إنقاذ الجريح.',
      answer: 'werden',
      distractors: ['worden', 'wurde'],
      topic: 'modal',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er hat operiert werden müssen.',
      distractors: [
        'Er hat operiert worden müssen.',
        'Er ist operiert werden gemusst.',
      ],
      optionsAreGerman: true,
      topic: 'modalperfect',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie weint, weil sie geimpft werden muss.',
      distractors: [
        'Sie weint, weil sie muss geimpft werden.',
        'Sie weint, weil sie geimpft muss werden.',
      ],
      optionsAreGerman: true,
      topic: 'clause',
    ),
    WordOrderExercise(
      sentence: 'Die Wunde musste genäht werden.',
      translation: 'كان يجب خياطة الجرح.',
      topic: 'modal',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Tabletten waren schon verkauft ___, als ich kam.',
      translation: 'كانت الحبوب قد بيعت عندما جئت.',
      answer: 'worden',
      distractors: ['geworden', 'werden'],
      topic: 'pluperfect',
      explanation: '[[war / waren]] + Partizip II + [[worden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة في Plusquamperfekt Passiv؟',
      answer: 'Er war untersucht worden.',
      distractors: ['Er wurde untersucht.', 'Er hatte untersucht.'],
      optionsAreGerman: true,
      topic: 'pluperfect',
      explanation: 'الصيغة هي [[war … worden]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Die Ärztin ___ schon informiert worden, als '
          'ich anrief.]] (Plusquamperfekt)',
      answer: 'war',
      topic: 'pluperfect',
      explanation: 'المفرد المؤنّث مع Passiv في Plusquamperfekt: [[war]].',
    ),
    WordOrderExercise(
      sentence: 'Sie war schon untersucht worden.',
      translation: 'كانت قد فُحصت.',
      topic: 'pluperfect',
      explanation: '[[war]] في المكان الثاني، و[[worden]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Früher ___ viele Krankheiten nicht geheilt werden.',
      translation: 'قديماً لم يكن ممكناً شفاء أمراض كثيرة.',
      answer: 'konnten',
      distractors: ['können', 'gekonnt'],
      topic: 'modal',
      explanation: '[[früher]] تدل على الماضي، والفاعل جمع: [[konnten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Er musste operiert werden.',
      answer: 'Eine Operation war nötig.',
      distractors: [
        'Eine Operation war verboten.',
        'Eine Operation war nicht möglich.',
      ],
      optionsAreGerman: true,
      topic: 'modal',
      explanation: '[[musste]] تعبّر عن الضرورة في الماضي.',
    ),
    WordOrderExercise(
      sentence: 'Der Arzt musste gerufen werden.',
      translation: 'كان يجب استدعاء الطبيب.',
      topic: 'modal',
      explanation: '[[gerufen werden]] في آخر الجملة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Das Rezept muss noch vom Arzt '
          'unterschrieben ___.]]',
      answer: 'werden',
      topic: 'modal',
      explanation: 'بعد الفعل المساعد يأتي المصدر [[werden]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Die Operation ___ verschoben werden müssen.',
      translation: 'كان يجب تأجيل العملية.',
      answer: 'hat',
      distractors: ['ist', 'wird'],
      topic: 'modalperfect',
      explanation:
          'مع الفعل المساعد يتكوّن Perfekt بـ[[haben]]، حتى في Passiv.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما ترتيب الأفعال في الآخر؟',
      german: 'Er hat ___.',
      answer: 'behandelt werden müssen',
      distractors: ['müssen behandelt werden', 'werden behandelt müssen'],
      optionsAreGerman: true,
      topic: 'modalperfect',
      explanation: 'Partizip II ثم [[werden]] ثم الفعل المساعد.',
    ),
    WordOrderExercise(
      sentence: 'Sie hat nicht operiert werden können.',
      translation: 'لم يكن ممكناً إجراء العملية لها.',
      topic: 'modalperfect',
      explanation: '[[hat]] في المكان الثاني، والأفعال الثلاثة في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Er bleibt hier, weil er noch untersucht werden ___.',
      translation: 'يبقى هنا لأنه يجب أن يُفحص بعد.',
      answer: 'muss',
      distractors: ['müssen', 'gemusst'],
      topic: 'clause',
      explanation:
          'الفاعل [[er]]، والفعل المصرَّف في آخر الجملة الفرعية: [[muss]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich weiß, dass er operiert wurde.',
      distractors: [
        'Ich weiß, dass er wurde operiert.',
        'Ich weiß, dass wurde er operiert.',
      ],
      optionsAreGerman: true,
      topic: 'clause',
      explanation: 'الفعل المصرَّف [[wurde]] في آخر الجملة الفرعية.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Sie war froh, dass ihr Sohn gerettet worden '
          '___.]] (Plusquamperfekt)',
      answer: 'war',
      topic: 'clause',
      explanation:
          'الإنقاذ وقع قبل الفرح: [[gerettet worden war]]، والفعل المصرَّف '
          'في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Er weiß, dass er geimpft werden muss.',
      translation: 'يعرف أنه يجب أن يُلقَّح.',
      topic: 'clause',
      explanation: 'في الآخر: [[geimpft]] ثم [[werden]] ثم [[muss]].',
    ),
  ],
  words: b2PassiveAllTensesWords,
);
