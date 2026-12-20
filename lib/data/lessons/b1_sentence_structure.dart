import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_sentence_structure.dart';

const b1SentenceStructure = Lesson(
  id: 'b1-45-sentence-structure',
  levelCode: 'B1',
  title: 'التكوين المهني: ترتيب الجملة الطويلة',
  titleGerman: 'Satzbau in komplexen Sätzen',
  sections: [
    ExplanationSection(
      title: 'TeKaMoLo: الترتيب في الوسط',
      body:
          'إذا اجتمعت معلومات كثيرة في وسط الجملة، نرتّبها غالباً هكذا:\n'
          'الزمن ([[temporal: wann?]]) ← السبب ([[kausal: warum?]]) ← '
          'الطريقة ([[modal: wie?]]) ← المكان ([[lokal: wo? wohin?]]).\n'
          'يمكن أن نضع واحدة منها في المكان الأوّل، ويبقى ترتيب الباقي: '
          '[[Morgen fahre ich wegen der Prüfung mit dem Zug nach Graz.]]',
      phrases: [
        Phrase(
          'Ich fahre morgen wegen der Prüfung mit dem Zug nach Graz.',
          'أسافر غداً بسبب الامتحان بالقطار إلى غراتس.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الجملة الفرعية أوّلاً',
      body:
          'الجملة الفرعية في البداية تأخذ المكان الأوّل كلّه، فيأتي الفعل '
          'بعد الفاصلة مباشرة:',
      phrases: [
        Phrase(
          'Weil ich krank war, konnte ich nicht kommen.',
          'لم أستطع المجيء لأنّني كنت مريضاً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'جمل متداخلة',
      body:
          'جملة موصولة داخل جملة أخرى: نضعها بعد اسمها مباشرة بين فاصلتين، '
          'ثمّ نكمل الجملة الأولى.\n'
          'نصيحة: اقرأ أوّلاً ما هو خارج الفاصلتين، ثمّ ما بينهما.',
      phrases: [
        Phrase(
          'Ich hoffe, dass ich die Lehre, die ich angefangen habe, schaffe.',
          'آمل أن أُتمّ التكوين الذي بدأته.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Er arbeitet seit Mai mit viel Freude in einer Bäckerei.',
      'يعمل منذ مايو بفرح كبير في مخبز.',
    ),
    Phrase(
      'Obwohl die Arbeit schwer ist, macht sie mir Spaß.',
      'يعجبني العمل رغم أنّه صعب.',
    ),
    Phrase(
      'Die Firma, bei der ich lerne, hat dreißig Mitarbeiter.',
      'في الشركة التي أتعلّم فيها ثلاثون موظّفاً.',
    ),
    Phrase(
      'Ich glaube, dass der Beruf, den du gewählt hast, gut zu dir '
          'passt.',
      'أظنّ أنّ المهنة التي اخترتها تناسبك.',
    ),
    Phrase(
      'Nachdem sie die Schule beendet hatte, suchte sie eine Stelle.',
      'بعد أن أنهت المدرسة بحثت عن عمل.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أيّ ترتيب هو الأفضل؟',
      answer: 'Wir fahren am Montag mit dem Bus nach Linz.',
      distractors: [
        'Wir fahren nach Linz mit dem Bus am Montag.',
        'Wir fahren mit dem Bus nach Linz am Montag.',
      ],
      optionsAreGerman: true,
      explanation:
          'الزمن ([[am Montag]])، ثمّ الطريقة ([[mit dem Bus]])، ثمّ '
          'المكان ([[nach Linz]]).',
    ),
    FillBlankExercise(
      sentence: 'Weil er gut arbeitet, ___ er mehr Geld.',
      translation: 'يحصل على مال أكثر لأنّه يعمل جيّداً.',
      answer: 'bekommt',
      distractors: ['er bekommt', 'bekommen'],
      explanation:
          'الجملة الفرعية في المكان الأوّل، فالفعل بعد الفاصلة مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Der Mann, der dort steht, ist mein Meister.',
      translation: 'الرجل الواقف هناك هو معلّمي في المهنة.',
      explanation:
          'الجملة الموصولة بعد [[der Mann]] مباشرة بين فاصلتين، ثمّ '
          '[[ist]].',
    ),
    FillBlankExercise(
      sentence: 'Ich weiß, dass das Buch, das du suchst, im Regal ___.',
      translation: 'أعلم أنّ الكتاب الذي تبحث عنه على الرفّ.',
      answer: 'steht',
      distractors: ['stehen', 'suchst'],
      explanation:
          'الفعل الأخير تابع لـ[[das Buch]] في جملة [[dass]]: [[steht]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Obwohl ich müde war, ___ ich weiter.]] (lernen, '
          'Präteritum)',
      answer: 'lernte',
      explanation: 'الفعل مباشرة بعد الفاصلة، في Präteritum: [[lernte]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ ترتيب هو الأفضل؟',
      answer: 'Sie geht heute wegen der Kälte schnell nach Hause.',
      distractors: [
        'Sie geht nach Hause schnell wegen der Kälte heute.',
        'Sie geht schnell nach Hause wegen der Kälte heute.',
      ],
      optionsAreGerman: true,
      topic: 'tekamolo',
    ),
    FillBlankExercise(
      sentence: 'Wenn die Lehre vorbei ist, ___ ich ein halbes Jahr.',
      translation: 'حين ينتهي التكوين سأسافر نصف سنة.',
      answer: 'reise',
      distractors: ['ich reise', 'reisen'],
      topic: 'subordinate-first',
    ),
    MultipleChoiceExercise(
      prompt: 'أين تأتي الجملة الموصولة؟',
      german: 'Die Frau ist Köchin. Sie wohnt hier.',
      answer: 'Die Frau, die hier wohnt, ist Köchin.',
      distractors: [
        'Die Frau ist, die hier wohnt, Köchin.',
        'Die hier wohnt, die Frau ist Köchin.',
      ],
      optionsAreGerman: true,
      topic: 'nested',
    ),
    FillBlankExercise(
      sentence: 'Ich hoffe, dass die Stelle, die ich gefunden habe, gut ___.',
      translation: 'آمل أن تكون الوظيفة التي وجدتها جيّدة.',
      answer: 'ist',
      distractors: ['habe', 'sind'],
      topic: 'nested',
    ),
    WordOrderExercise(
      sentence: 'Er fährt jeden Tag mit dem Rad zur Arbeit.',
      translation: 'يذهب كلّ يوم إلى العمل بالدرّاجة.',
      topic: 'tekamolo',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ماذا يأتي أوّلاً في وسط الجملة عادةً؟',
      answer: 'die Zeit: wann?',
      distractors: ['der Ort: wo?', 'die Art: wie?'],
      optionsAreGerman: true,
      topic: 'tekamolo',
      explanation: 'TeKaMoLo: الزمن أوّلاً والمكان آخراً.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة ترتيبها هو الأفضل؟',
      answer: 'Ich war gestern wegen der Grippe im Bett.',
      distractors: [
        'Ich war im Bett wegen der Grippe gestern.',
        'Ich war wegen der Grippe im Bett gestern.',
      ],
      optionsAreGerman: true,
      topic: 'tekamolo',
      explanation: 'الزمن، ثمّ السبب، ثمّ المكان.',
    ),
    WordOrderExercise(
      sentence: 'Wir arbeiten heute in Ruhe zu Hause.',
      translation: 'نعمل اليوم بهدوء في البيت.',
      topic: 'tekamolo',
      explanation:
          'الزمن [[heute]]، ثمّ الطريقة [[in Ruhe]]، ثمّ المكان [[zu '
          'Hause]].',
    ),
    TypingExercise(
      prompt:
          'بأيّ كلمة سؤال نسأل عن [[am Montag]]؟ [[___ fährst du nach '
          'Bern? – Am Montag.]]',
      answer: 'Wann',
      topic: 'tekamolo',
      explanation:
          'الزمن (temporal) يجيب عن السؤال [[wann?]]، ويأتي أوّلاً في وسط '
          'الجملة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال تجيب عنه [[mit großer Mühe]]؟',
      german: 'Er schrieb den Brief mit großer Mühe.',
      answer: 'wie?',
      distractors: ['wann?', 'wo?'],
      optionsAreGerman: true,
      topic: 'tekamolo',
      explanation: 'الطريقة ([[modal]]): كيف؟',
    ),
    FillBlankExercise(
      sentence: 'Als ich sechzehn war, ___ ich eine Ausbildung.',
      translation: 'عندما كنت في السادسة عشرة بدأت تكويناً مهنياً.',
      answer: 'begann',
      distractors: ['ich begann', 'beginne'],
      topic: 'subordinate-first',
      explanation: 'الفعل بعد الفاصلة مباشرة، وفي الماضي.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wenn du fertig bist, ruf mich an!',
      distractors: [
        'Wenn du bist fertig, ruf mich an!',
        'Wenn du fertig bist, mich ruf an!',
      ],
      optionsAreGerman: true,
      topic: 'subordinate-first',
      explanation: 'الفعل في آخر الجملة الفرعية، ثمّ الأمر مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Weil sie Tiere liebt, wird sie Tierärztin.',
      translation: 'ستصبح طبيبة بيطرية لأنّها تحبّ الحيوانات.',
      topic: 'subordinate-first',
      explanation: '[[liebt]] قبل الفاصلة، و[[wird]] بعدها.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Bevor er zur Arbeit geht, ___ er Kaffee.]] (trinken)',
      answer: 'trinkt',
      topic: 'subordinate-first',
      explanation: 'بعد الجملة الفرعية يأتي الفعل مباشرة: [[trinkt er]].',
    ),
    FillBlankExercise(
      sentence: 'Dass du die Prüfung geschafft hast, ___ mich sehr.',
      translation: 'يسعدني كثيراً أنّك نجحت في الامتحان.',
      answer: 'freut',
      distractors: ['freuen', 'es freut'],
      topic: 'subordinate-first',
      explanation: 'جملة [[dass]] كلّها هي الفاعل، والفعل بعدها مباشرة ومفرد.',
    ),
    FillBlankExercise(
      sentence: 'Der Kurs, den ich besuche, ___ bis Juni.',
      translation: 'تستمرّ الدورة التي أحضرها حتى يونيو.',
      answer: 'dauert',
      distractors: ['dauern', 'besuche'],
      topic: 'nested',
      explanation:
          'الفاعل [[der Kurs]]، وفعله بعد الفاصلة الثانية: [[dauert]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الجملة الرئيسية؟',
      german: 'Das Auto, das mein Vater gekauft hat, ist rot.',
      answer: 'Das Auto ist rot.',
      distractors: ['Mein Vater ist rot.', 'Mein Vater hat gekauft.'],
      optionsAreGerman: true,
      topic: 'nested',
      explanation: 'نحذف ما بين الفاصلتين، فتبقى الجملة الرئيسية.',
    ),
    WordOrderExercise(
      sentence: 'Das Kleid, das du trägst, gefällt mir sehr.',
      translation: 'يعجبني كثيراً الفستان الذي تلبسينه.',
      topic: 'nested',
      explanation:
          'الجملة الموصولة بين فاصلتين، ثمّ فعل الجملة الرئيسية '
          '[[gefällt]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Ich glaube, dass der Mann, ___ uns geholfen hat, Arzt '
          'ist.]]',
      answer: 'der',
      topic: 'nested',
      explanation: 'الرجل هو الفاعل في الجملة الموصولة: [[der]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie sagt, dass der Job, den sie hat, gut ist.',
      distractors: [
        'Sie sagt, dass der Job, den sie hat, ist gut.',
        'Sie sagt, dass der Job gut ist, den hat sie.',
      ],
      optionsAreGerman: true,
      topic: 'nested',
      explanation: '[[ist]] في آخر جملة [[dass]]، بعد الجملة الموصولة.',
    ),
  ],
  words: b1SentenceStructureWords,
);
