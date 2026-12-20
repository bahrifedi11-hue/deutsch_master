import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_impersonal_passive.dart';

const b2ImpersonalPassive = Lesson(
  id: 'b2-09-impersonal-passive',
  levelCode: 'B2',
  title: 'Passiv بلا فاعل',
  titleGerman: 'Unpersönliches Passiv',
  sections: [
    ExplanationSection(
      title: 'أفعال بلا Akkusativ',
      body:
          'حتى الأفعال التي ليس لها مفعول في Akkusativ لها Passiv. نتكلّم '
          'عن النشاط، لا عن الأشخاص.\n'
          'الفعل دائماً مفرد: [[wird]] أو [[wurde]].',
      phrases: [
        Phrase('Hier wird getanzt.', 'هنا يرقص الناس.'),
        Phrase('Am Sonntag wird nicht gearbeitet.', 'لا عمل يوم الأحد.'),
      ],
    ),
    ExplanationSection(
      title: 'متى نستعمل es؟',
      body:
          '[[es]] تملأ المكان الأول فقط. إذا بدأت الجملة بكلمة أخرى تختفي '
          '[[es]]:',
      phrases: [
        Phrase('Es wurde viel gelacht.', 'ضحك الناس كثيراً.'),
        Phrase('Gestern wurde viel gelacht.', 'أمس ضحك الناس كثيراً.'),
      ],
    ),
    ExplanationSection(
      title: 'الأفعال مع Dativ',
      body: 'يبقى Dativ كما هو، ولا يصير فاعلاً:',
      phrases: [
        Phrase(
          'Man hilft mir. → Mir wird geholfen.',
          'يساعدونني. ← تُقدَّم لي المساعدة.',
        ),
        Phrase('Den Gästen wurde gedankt.', 'شُكر الضيوف.'),
      ],
    ),
    ExplanationSection(
      title: 'حدث أم حالة؟',
      body: '[[werden]] للحدث، و[[sein]] للحالة بعد الحدث:',
      phrases: [
        Phrase(
          'Die Tür wird um acht geschlossen.',
          'يُغلق الباب في الثامنة (حدث).',
        ),
        Phrase('Die Tür ist geschlossen.', 'الباب مغلق (حالة).'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Auf dem Fest wurde bis Mitternacht getanzt.',
      'في الحفلة رقص الناس حتى منتصف الليل.',
    ),
    Phrase('Es wird hier viel gesungen.', 'يغنّي الناس هنا كثيراً.'),
    Phrase(
      'Dem Verletzten wurde sofort geholfen.',
      'قُدّمت المساعدة للجريح فوراً.',
    ),
    Phrase('Im Saal darf nicht geraucht werden.', 'التدخين في القاعة ممنوع.'),
    Phrase('Die Bühne ist schon aufgebaut.', 'المنصّة منصوبة وجاهزة.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Auf der Party ___ viel getanzt.',
      translation: 'في الحفلة رقص الناس كثيراً.',
      answer: 'wurde',
      distractors: ['wurden', 'war'],
      explanation: 'بلا فاعل يكون الفعل مفرداً دائماً: [[wurde]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Mir wurde geholfen.',
      distractors: ['Ich wurde geholfen.', 'Mich wurde geholfen.'],
      optionsAreGerman: true,
      explanation: '[[helfen]] مع Dativ، ويبقى Dativ في Passiv: [[mir]].',
    ),
    FillBlankExercise(
      sentence: '___ wurde viel gelacht.',
      translation: 'ضحك الناس كثيراً.',
      answer: 'Es',
      distractors: ['Sie', 'Man'],
      explanation: 'المكان الأول فارغ، فتملؤه [[es]].',
    ),
    WordOrderExercise(
      sentence: 'Heute wird nicht gearbeitet.',
      translation: 'لا عمل اليوم.',
      explanation: 'بدأت الجملة بـ[[heute]]، فلا نحتاج إلى [[es]].',
    ),
    TypingExercise(
      prompt: 'حوّل إلى Passiv: [[Man dankte dem Arzt. → Dem Arzt wurde ___.]]',
      answer: 'gedankt',
      explanation:
          '[[danken]] مع Dativ: [[dem Arzt]] يبقى، وفي الآخر Partizip II.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Hier ___ abends oft gesungen.',
      translation: 'هنا يغنّي الناس كثيراً في المساء.',
      answer: 'wird',
      distractors: ['werden', 'ist'],
      topic: 'verb',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Gestern wurde viel gegessen.',
      distractors: [
        'Gestern es wurde viel gegessen.',
        'Gestern viel wurde gegessen.',
      ],
      optionsAreGerman: true,
      topic: 'es',
    ),
    FillBlankExercise(
      sentence: '___ wurde nicht geantwortet.',
      translation: 'لم يُجَب عليه.',
      answer: 'Ihm',
      distractors: ['Er', 'Ihn'],
      topic: 'dative',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة تصف حالة؟',
      answer: 'Das Tor ist geschlossen.',
      distractors: [
        'Das Tor wird geschlossen.',
        'Das Tor wurde um acht geschlossen.',
      ],
      optionsAreGerman: true,
      topic: 'state',
    ),
    WordOrderExercise(
      sentence: 'Es wurde die ganze Nacht gefeiert.',
      translation: 'احتفل الناس الليل كله.',
      topic: 'es',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'In diesem Zimmer wird nicht ___.',
      translation: 'التدخين ممنوع في هذه الغرفة.',
      answer: 'geraucht',
      distractors: ['zu rauchen', 'rauchte'],
      topic: 'verb',
      explanation: '[[wird]] + Partizip II: [[geraucht]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Hier wird getanzt.',
      answer: 'Hier tanzen Leute.',
      distractors: ['Hier hat man getanzt.', 'Hier tanzt niemand.'],
      optionsAreGerman: true,
      topic: 'verb',
      explanation: 'النشاط مهمّ، لا الأشخاص، والزمن مضارع.',
    ),
    WordOrderExercise(
      sentence: 'Im Büro wird viel telefoniert.',
      translation: 'تُجرى مكالمات كثيرة في المكتب.',
      topic: 'verb',
      explanation: '[[wird]] في المكان الثاني، وPartizip II في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Gestern ___ lange diskutiert.]] (Passiv)',
      answer: 'wurde',
      topic: 'verb',
      explanation: 'الماضي، وبلا فاعل: المفرد [[wurde]].',
    ),
    FillBlankExercise(
      sentence: '___ wird heute nicht gearbeitet.',
      translation: 'لا عمل اليوم.',
      answer: 'Es',
      distractors: ['Er', 'Man'],
      topic: 'es',
      explanation: 'لا شيء في المكان الأول، فنضع [[es]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى تختفي [[es]]؟',
      answer: 'wenn ein anderes Wort vor dem Verb steht',
      distractors: [
        'wenn der Satz kurz ist',
        'wenn das Verb im Präteritum steht',
      ],
      optionsAreGerman: true,
      topic: 'es',
      explanation: '[[es]] تملأ المكان الأول فقط: [[Heute wird getanzt.]]',
    ),
    WordOrderExercise(
      sentence: 'Es wird zu viel geredet.',
      translation: 'يتكلّم الناس أكثر من اللازم.',
      topic: 'es',
      explanation: '[[es]] في المكان الأول، وPartizip II في الآخر.',
    ),
    FillBlankExercise(
      sentence: '___ Kindern wurde geholfen.',
      translation: 'قُدّمت المساعدة للأطفال.',
      answer: 'Den',
      distractors: ['Die', 'Der'],
      topic: 'dative',
      explanation: '[[helfen]] مع Dativ، والجمع في Dativ: [[den Kindern]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى Passiv.',
      german: 'Man hilft uns.',
      answer: 'Uns wird geholfen.',
      distractors: ['Wir werden geholfen.', 'Uns werden geholfen.'],
      optionsAreGerman: true,
      topic: 'dative',
      explanation: 'يبقى Dativ [[uns]]، والفعل مفرد [[wird]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بالضمير: [[Man glaubte ihr nicht. → ___ wurde nicht '
          'geglaubt.]]',
      answer: 'Ihr',
      topic: 'dative',
      explanation: '[[glauben]] مع Dativ للأشخاص: [[ihr]] تبقى كما هي.',
    ),
    WordOrderExercise(
      sentence: 'Mir wurde nichts gesagt.',
      translation: 'لم يُقل لي شيء.',
      topic: 'dative',
      explanation: 'Dativ [[mir]] في المكان الأول، ثم [[wurde]].',
    ),
    FillBlankExercise(
      sentence:
          'Du kannst nicht hinein, das Museum ___ seit gestern geschlossen.',
      translation: 'لا يمكنك الدخول، فالمتحف مغلق منذ أمس.',
      answer: 'ist',
      distractors: ['wird', 'werden'],
      topic: 'state',
      explanation: 'حالة مستمرة [[seit gestern]]: [[sein]] + Partizip II.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة تصف حدثاً؟',
      answer: 'Der Tisch wird gedeckt.',
      distractors: [
        'Der Tisch ist gedeckt.',
        'Der Tisch ist schon lange gedeckt.',
      ],
      optionsAreGerman: true,
      topic: 'state',
      explanation: '[[werden]] للحدث، و[[sein]] للحالة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Das Fenster wurde geöffnet. Jetzt ___ es '
          'offen.]]',
      answer: 'ist',
      topic: 'state',
      explanation: 'الحدث انتهى، والآن حالة: [[sein]].',
    ),
    WordOrderExercise(
      sentence: 'Die Plätze sind schon reserviert.',
      translation: 'الأماكن محجوزة من قبل.',
      topic: 'state',
      explanation: 'حالة: [[sind]] + Partizip II.',
    ),
  ],
  words: b2ImpersonalPassiveWords,
);
