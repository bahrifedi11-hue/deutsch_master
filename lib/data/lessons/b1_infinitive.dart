import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_infinitive.dart';

const b1Infinitive = Lesson(
  id: 'b1-37-infinitive',
  levelCode: 'B1',
  title: 'رعاية الصغار: المصدر مع zu وبدونها',
  titleGerman: 'Infinitiv mit und ohne zu',
  sections: [
    ExplanationSection(
      title: 'بلا zu',
      body: 'المصدر وحده في آخر الجملة بعد هذه الأفعال:',
      phrases: [
        Phrase(
          'Ich muss einkaufen.',
          'يجب أن أتسوّق. (الأفعال المساعدة، وwerden، وwürde)',
        ),
        Phrase('Ich lasse das Kind schlafen.', 'أترك الطفل ينام. (lassen)'),
        Phrase(
          'Ich höre das Baby schreien.',
          'أسمع الرضيع يبكي. (hören, sehen)',
        ),
        Phrase('Wir gehen schwimmen.', 'نذهب للسباحة. (gehen)'),
        Phrase('Sie lernt lesen.', 'تتعلّم القراءة. (lernen)'),
        Phrase(
          'Er hilft mir aufräumen.',
          'يساعدني في الترتيب. (helfen، في الجمل القصيرة)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'مع zu',
      body:
          'بعد أفعال وتعابير أخرى كثيرة نحتاج إلى [[zu]]:\n'
          '[[versuchen, anfangen, aufhören, vergessen, hoffen]]\n'
          '[[Lust / Zeit / Angst haben, es ist wichtig, es macht Spaß]]\n'
          'في الفعل المنفصل تأتي [[zu]] في الوسط: [[vorzulesen]].',
      phrases: [
        Phrase('Ich versuche, das Kind zu beruhigen.', 'أحاول تهدئة الطفل.'),
        Phrase(
          'Es ist wichtig, viel vorzulesen.',
          'من المهمّ قراءة الكثير للأطفال.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'brauchen … zu',
      body:
          '[[nicht brauchen … zu]] = لا داعي لأن. و[[nur brauchen … zu]] = '
          'يكفي أن:',
      phrases: [
        Phrase('Du brauchst nicht zu kommen.', 'لا داعي لأن تأتي.'),
        Phrase('Du brauchst nur anzurufen.', 'يكفي أن تتّصل.'),
      ],
    ),
  ],
  examples: [
    Phrase('Hörst du das Baby lachen?', 'هل تسمع الرضيع يضحك؟'),
    Phrase(
      'Ich habe vergessen, die Windeln einzupacken.',
      'نسيت أن أضع الحفاضات في الحقيبة.',
    ),
    Phrase(
      'Am Nachmittag gehen wir mit den Kindern spielen.',
      'نذهب بعد الظهر للعب مع الأطفال.',
    ),
    Phrase(
      'Sie hat keine Zeit, jeden Tag zu kochen.',
      'ليس عندها وقت لتطبخ كلّ يوم.',
    ),
    Phrase(
      'Ihr braucht heute nicht aufzuräumen.',
      'لا داعي لأن ترتّبوا اليوم.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich sehe die Kinder im Garten ___.',
      translation: 'أرى الأطفال يلعبون في الحديقة.',
      answer: 'spielen',
      distractors: ['zu spielen', 'gespielt'],
      explanation: 'بعد [[sehen]] يأتي المصدر بلا [[zu]].',
    ),
    FillBlankExercise(
      sentence: 'Er versucht, das Baby ___.',
      translation: 'يحاول أن يُطعم الرضيع.',
      answer: 'zu füttern',
      distractors: ['füttern', 'gefüttert'],
      explanation: 'بعد [[versuchen]] يأتي المصدر مع [[zu]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Du brauchst nicht zu warten.',
      distractors: [
        'Du brauchst nicht warten zu.',
        'Du brauchst nicht zu wartest.',
      ],
      optionsAreGerman: true,
      explanation: '[[nicht brauchen]] + [[zu]] + المصدر: لا داعي لأن.',
    ),
    WordOrderExercise(
      sentence: 'Wir gehen heute mit den Kindern schwimmen.',
      alsoCorrect: ['Wir gehen mit den Kindern heute schwimmen.'],
      translation: 'نذهب اليوم للسباحة مع الأطفال.',
      explanation: 'بعد [[gehen]] المصدر بلا [[zu]] في آخر الجملة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie hat Angst, allein zu Hause ___ bleiben.]]',
      answer: 'zu',
      explanation: 'بعد [[Angst haben]] يأتي المصدر مع [[zu]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Lass das Kind doch ein bisschen ___!',
      translation: 'دع الطفل ينام قليلاً!',
      answer: 'schlafen',
      distractors: ['zu schlafen', 'schläft'],
      topic: 'without-zu',
    ),
    FillBlankExercise(
      sentence: 'Es macht Spaß, mit Kindern ___.',
      translation: 'من الممتع أن يلعب المرء مع الأطفال.',
      answer: 'zu spielen',
      distractors: ['spielen', 'gespielt'],
      topic: 'with-zu',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Sie brauchen nicht anzurufen.',
      answer: 'Sie müssen nicht anrufen.',
      distractors: ['Sie dürfen nicht anrufen.', 'Sie wollen nicht anrufen.'],
      optionsAreGerman: true,
      topic: 'brauchen',
    ),
    FillBlankExercise(
      sentence: 'Unsere Tochter lernt gerade ___.',
      translation: 'ابنتنا تتعلّم الآن المشي.',
      answer: 'laufen',
      distractors: ['zu laufen', 'gelaufen'],
      topic: 'without-zu',
    ),
    WordOrderExercise(
      sentence: 'Ich habe vergessen, die Tür abzuschließen.',
      translation: 'نسيت أن أقفل الباب.',
      topic: 'with-zu',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Hörst du jemanden ___?',
      translation: 'هل تسمع أحداً يغنّي؟',
      answer: 'singen',
      distractors: ['zu singen', 'gesungen'],
      topic: 'without-zu',
      explanation: 'بعد [[hören]] يأتي المصدر بلا [[zu]].',
    ),
    MultipleChoiceExercise(
      prompt: 'بعد أيّ فعل لا نستعمل [[zu]]؟',
      answer: 'lassen',
      distractors: ['versuchen', 'vergessen'],
      optionsAreGerman: true,
      topic: 'without-zu',
      explanation: '[[Ich lasse ihn schlafen.]]: بلا [[zu]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالمصدر: [[Kommst du mit? Wir gehen ein Eis ___.]] (essen)',
      answer: 'essen',
      topic: 'without-zu',
      explanation: 'بعد [[gehen]] يأتي المصدر بلا [[zu]].',
    ),
    WordOrderExercise(
      sentence: 'Sie hört das Kind im Zimmer weinen.',
      alsoCorrect: ['Sie hört im Zimmer das Kind weinen.'],
      translation: 'تسمع الطفل يبكي في الغرفة.',
      topic: 'without-zu',
      explanation: '[[weinen]] مصدر بلا [[zu]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Hilfst du mir den Tisch ___?',
      translation: 'هل تساعدني في تجهيز المائدة؟',
      answer: 'decken',
      distractors: ['gedeckt', 'deckst'],
      topic: 'without-zu',
      explanation: 'بعد [[helfen]] في جملة قصيرة يأتي المصدر بلا [[zu]].',
    ),
    FillBlankExercise(
      sentence: 'Ich hoffe, dich bald ___.',
      translation: 'آمل أن أراك قريباً.',
      answer: 'zu sehen',
      distractors: ['sehen', 'gesehen'],
      topic: 'with-zu',
      explanation: 'بعد [[hoffen]] يأتي المصدر مع [[zu]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Das Baby hat angefangen ___.]]',
      answer: 'zu weinen',
      distractors: ['weinen', 'geweint'],
      optionsAreGerman: true,
      topic: 'with-zu',
      explanation: 'بعد [[anfangen]]: [[zu]] + المصدر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة؟',
      answer: 'Es ist wichtig, früh aufzustehen.',
      distractors: [
        'Es ist wichtig, früh zu aufstehen.',
        'Es ist wichtig, früh aufstehen.',
      ],
      optionsAreGerman: true,
      topic: 'with-zu',
      explanation: 'الفعل المنفصل: [[zu]] بين البادئة والفعل.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Hast du Lust, ins Kino ___ gehen?]]',
      answer: 'zu',
      topic: 'with-zu',
      explanation: 'بعد [[Lust haben]]: [[zu]] + المصدر.',
    ),
    WordOrderExercise(
      sentence: 'Er hat keine Zeit, mit uns zu essen.',
      translation: 'ليس عنده وقت ليأكل معنا.',
      topic: 'with-zu',
      explanation: '[[zu essen]] في آخر الجملة.',
    ),
    FillBlankExercise(
      sentence: 'Du brauchst mir nicht ___ helfen, ich bin fertig.',
      translation: 'لا داعي لأن تساعدني، فقد انتهيت.',
      answer: 'zu',
      distractors: ['für', 'um'],
      topic: 'brauchen',
      explanation:
          '[[brauchen]] مع النفي يعني «لا داعي»، والفعل بعده يأخذ [[zu]]: '
          '[[nicht brauchen … zu]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعني: يكفي أن تسأل؟',
      answer: 'Du brauchst nur zu fragen.',
      distractors: ['Du brauchst nicht zu fragen.', 'Du darfst nicht fragen.'],
      optionsAreGerman: true,
      topic: 'brauchen',
      explanation: '[[nur brauchen … zu]]: يكفي أن.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Morgen ist frei. Wir ___ nicht früh aufzustehen.]] '
          '(brauchen)',
      answer: 'brauchen',
      topic: 'brauchen',
      explanation: '[[wir brauchen nicht … zu]]: لا داعي.',
    ),
    FillBlankExercise(
      sentence: 'Das Kind ist gesund. Es ___ keine Medikamente zu nehmen.',
      translation: 'الطفل معافى. لا داعي لأن يأخذ دواء.',
      answer: 'braucht',
      distractors: ['muss', 'soll'],
      topic: 'brauchen',
      explanation:
          'مع [[zu nehmen]] لا يصحّ إلّا [[braucht]]؛ فبعد [[muss]] '
          'و[[soll]] لا تأتي [[zu]].',
    ),
    WordOrderExercise(
      sentence: 'Sie brauchen heute nicht zu bezahlen.',
      translation: 'لا داعي لأن تدفعوا اليوم.',
      topic: 'brauchen',
      explanation: '[[brauchen]] في المكان الثاني، و[[zu bezahlen]] في الآخر.',
    ),
  ],
  words: b1InfinitiveWords,
);
