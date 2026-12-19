import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_passive_past.dart';

const b1PassivePast = Lesson(
  id: 'b1-12-passive-past',
  levelCode: 'B1',
  title: 'أخبار الشرطة: المبني للمجهول في الماضي',
  titleGerman: 'Passiv Präteritum und Perfekt',
  sections: [
    ExplanationSection(
      title: 'Präteritum: في الأخبار المكتوبة',
      body:
          'نستعمل [[wurde]] مع Partizip II.\n'
          'التصريف: [[ich wurde, du wurdest, er wurde, wir wurden, ihr '
          'wurdet, sie wurden]].',
      phrases: [
        Phrase('Der Dieb wurde gestern gefunden.', 'عُثر على اللصّ أمس.'),
        Phrase('Zwei Autos wurden gestohlen.', 'سُرقت سيّارتان.'),
      ],
    ),
    ExplanationSection(
      title: 'Perfekt: في الكلام',
      body: 'نستعمل [[ist / sind]] + Partizip II + [[worden]]:',
      phrases: [
        Phrase('Das Fenster ist repariert worden.', 'أُصلحت النافذة.'),
        Phrase('Die Taschen sind gefunden worden.', 'عُثر على الحقائب.'),
      ],
    ),
    ExplanationSection(
      title: 'انتبه: worden لا geworden',
      body:
          '[[geworden]] من [[werden]] بمعنى «صار»: [[Er ist Arzt '
          'geworden.]]\n'
          'أمّا في Passiv فنقول [[worden]]: [[Er ist gefragt worden.]] '
          'والفعل المساعد دائماً [[sein]]، لا [[haben]].',
    ),
  ],
  examples: [
    Phrase(
      'In der Nacht wurde in einem Laden eine Kasse gestohlen.',
      'سُرق صندوق نقود من محلّ أثناء الليل.',
    ),
    Phrase(
      'Die Straße wurde von der Polizei gesperrt.',
      'أغلقت الشرطة الشارع.',
    ),
    Phrase('Niemand wurde verletzt.', 'لم يُصَب أحد.'),
    Phrase('Mein Fahrrad ist gestern gestohlen worden.', 'سُرقت درّاجتي أمس.'),
    Phrase(
      'Die Papiere sind im Park gefunden worden.',
      'عُثر على الأوراق في الحديقة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Die Nachbarn ___ von der Polizei befragt.',
      translation: 'سألت الشرطة الجيران. (Passiv)',
      answer: 'wurden',
      distractors: ['wurde', 'waren'],
      explanation:
          '[[die Nachbarn]] جمع، وPassiv في Präteritum: [[wurden befragt]].',
    ),
    FillBlankExercise(
      sentence: 'Mein Koffer ist gestern gefunden ___.',
      translation: 'عُثر على حقيبتي أمس.',
      answer: 'worden',
      distractors: ['geworden', 'wurde'],
      explanation: 'Passiv في Perfekt: [[ist gefunden worden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das Auto ist verkauft worden.',
      distractors: [
        'Das Auto hat verkauft worden.',
        'Das Auto ist verkauft geworden.',
      ],
      optionsAreGerman: true,
      explanation: 'الفعل المساعد [[sein]]، وفي الآخر [[worden]] بلا [[ge-]].',
    ),
    WordOrderExercise(
      sentence: 'Das alte Haus wurde im Jahr 1920 gebaut.',
      translation: 'بُني البيت القديم سنة 1920.',
      explanation: '[[wurde]] في المكان الثاني، و[[gebaut]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'حوّل إلى Präteritum: [[Die Bank wird geschlossen. → Die Bank '
          '___ geschlossen.]]',
      answer: 'wurde',
      explanation: '[[wird]] في المضارع تصير [[wurde]] في Präteritum.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Gestern ___ in unserer Straße drei Autos gestohlen.',
      translation: 'سُرقت أمس في شارعنا ثلاث سيّارات.',
      answer: 'wurden',
      distractors: ['wurde', 'worden'],
      topic: 'praeteritum',
    ),
    FillBlankExercise(
      sentence: 'Die Fenster sind schon geputzt ___.',
      translation: 'نُظّفت النوافذ من قبل.',
      answer: 'worden',
      distractors: ['geworden', 'wurden'],
      topic: 'perfekt',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة في Passiv Perfekt؟',
      answer: 'Er ist gesehen worden.',
      distractors: ['Er ist krank geworden.', 'Er hat mich gesehen.'],
      optionsAreGerman: true,
      topic: 'perfekt',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى Passiv: [[Man brachte den Mann ins Krankenhaus.]]',
      answer: 'Der Mann wurde ins Krankenhaus gebracht.',
      distractors: [
        'Den Mann wurde ins Krankenhaus gebracht.',
        'Der Mann wurde ins Krankenhaus bringen.',
      ],
      optionsAreGerman: true,
      topic: 'praeteritum',
    ),
    WordOrderExercise(
      sentence: 'Der Schlüssel ist noch nicht gefunden worden.',
      translation: 'لم يُعثر على المفتاح بعد.',
      topic: 'perfekt',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ich ___ von einer Nachbarin angerufen.',
      translation: 'اتّصلت بي جارة. (Passiv)',
      answer: 'wurde',
      distractors: ['wurden', 'werde'],
      topic: 'praeteritum',
      explanation: 'مع [[ich]] في Präteritum: [[wurde]].',
    ),
    FillBlankExercise(
      sentence: 'Wann ___ diese Kirche gebaut?',
      translation: 'متى بُنيت هذه الكنيسة؟',
      answer: 'wurde',
      distractors: ['wurden', 'worden'],
      topic: 'praeteritum',
      explanation: '[[diese Kirche]] مفرد: [[wurde gebaut]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Die Türen ___ um 20 Uhr geschlossen.]] (werden في '
          'Präteritum)',
      answer: 'wurden',
      topic: 'praeteritum',
      explanation: '[[die Türen]] جمع: [[wurden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ زمن نستعمل عادةً في خبر مكتوب؟',
      answer: 'Präteritum: wurde gefunden',
      distractors: ['Futur: wird finden', 'Präsens: findet'],
      optionsAreGerman: true,
      topic: 'praeteritum',
      explanation: 'في الأخبار المكتوبة عن الماضي نستعمل Präteritum.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى Präteritum: [[Das Geld wird gezählt.]]',
      answer: 'Das Geld wurde gezählt.',
      distractors: ['Das Geld ist gezählt.', 'Das Geld hat gezählt.'],
      optionsAreGerman: true,
      topic: 'praeteritum',
      explanation: '[[wird → wurde]]، وPartizip II يبقى كما هو.',
    ),
    WordOrderExercise(
      sentence: 'Bei dem Unfall wurde niemand verletzt.',
      translation: 'لم يُصَب أحد في الحادث.',
      topic: 'praeteritum',
      explanation:
          '[[bei dem Unfall]] في المكان الأوّل، ثمّ [[wurde]]، '
          'و[[verletzt]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Der Film wurde in Wien ___.',
      translation: 'صُوّر الفيلم في فيينا.',
      answer: 'gedreht',
      distractors: ['drehen', 'drehte'],
      topic: 'praeteritum',
      explanation: 'بعد [[wurde]] في Passiv يأتي Partizip II: [[gedreht]].',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ nicht eingeladen worden.',
      translation: 'لم تُوجَّه إلينا دعوة.',
      answer: 'sind',
      distractors: ['haben', 'werden'],
      topic: 'perfekt',
      explanation: 'Passiv في Perfekt دائماً مع [[sein]].',
    ),
    FillBlankExercise(
      sentence: 'Das Brot ist heute Morgen gebacken ___.',
      translation: 'خُبز الخبز هذا الصباح.',
      answer: 'worden',
      distractors: ['geworden', 'gewesen'],
      topic: 'perfekt',
      explanation: 'في Passiv نستعمل [[worden]] بلا [[ge-]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Paket ist gestern geliefert ___.]]',
      answer: 'worden',
      topic: 'perfekt',
      explanation: '[[ist]] + Partizip II + [[worden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Meine Tasche ist gestohlen worden.',
      distractors: [
        'Meine Tasche hat gestohlen worden.',
        'Meine Tasche ist worden gestohlen.',
      ],
      optionsAreGerman: true,
      topic: 'perfekt',
      explanation: '[[worden]] آخر كلمة، وقبلها Partizip II.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Lena ist Ärztin ___.]]',
      answer: 'geworden',
      distractors: ['worden', 'wurde'],
      optionsAreGerman: true,
      topic: 'perfekt',
      explanation: 'هنا [[werden]] بمعنى «صار»، لا Passiv، فنقول [[geworden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نستعمل Passiv Perfekt أكثر؟',
      answer: 'في الكلام',
      distractors: ['في الأخبار المكتوبة', 'في القصص'],
      topic: 'perfekt',
      explanation:
          'في الكلام: [[Er ist gefragt worden.]]، وفي الكتابة: [[Er wurde '
          'gefragt.]]',
    ),
    WordOrderExercise(
      sentence: 'Das Rathaus ist letztes Jahr renoviert worden.',
      translation: 'جُدّدت البلدية السنة الماضية.',
      topic: 'perfekt',
      explanation: '[[ist]] في المكان الثاني، وفي الآخر [[renoviert worden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى Perfekt: [[Die Briefe wurden geschrieben.]]',
      answer: 'Die Briefe sind geschrieben worden.',
      distractors: [
        'Die Briefe haben geschrieben worden.',
        'Die Briefe sind geschrieben geworden.',
      ],
      optionsAreGerman: true,
      topic: 'perfekt',
      explanation: '[[wurden]] تصير [[sind … worden]].',
    ),
  ],
  words: b1PassivePastWords,
);
