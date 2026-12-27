import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_perfect_irregular.dart';

const a1PerfectIrregular = Lesson(
  id: 'a1-33-perfect-irregular',
  levelCode: 'A1',
  title: 'الماضي التام (2): أفعال غير منتظمة',
  titleGerman: 'Perfekt: unregelmäßige Verben',
  sections: [
    ExplanationSection(
      title: 'ge- … -en',
      body:
          'الأفعال غير المنتظمة ينتهي اسم مفعولها بـ[[-en]]، وكثيراً ما يتغيّر '
          'حرف العلّة. لا قاعدة لها: احفظها مع الفعل.',
      phrases: [
        Phrase('essen → gegessen', 'أكل'),
        Phrase('trinken → getrunken', 'شرب'),
        Phrase('sehen → gesehen', 'رأى'),
        Phrase('lesen → gelesen', 'قرأ'),
        Phrase('schreiben → geschrieben', 'كتب'),
        Phrase('sprechen → gesprochen', 'تكلّم'),
        Phrase('nehmen → genommen', 'أخذ'),
        Phrase('treffen → getroffen', 'قابل'),
      ],
    ),
    ExplanationSection(
      title: 'متى؟ كلمات الماضي',
      body:
          '[[gestern]] (أمس)، [[letzte Woche]] (الأسبوع الماضي)، [[letztes Jahr]] '
          '(السنة الماضية)، [[vor zwei Tagen]] (قبل يومين)، [[neulich]] (مؤخّراً).\n'
          'إذا بدأت الجملة بها، يأتي [[haben]] بعدها مباشرة: '
          '[[Gestern habe ich einen Film gesehen.]]',
    ),
  ],
  examples: [
    Phrase(
      'Am Wochenende haben wir einen Ausflug gemacht.',
      'في نهاية الأسبوع قمنا بنزهة.',
    ),
    Phrase(
      'Im Zoo haben die Kinder viele Tiere gesehen.',
      'في حديقة الحيوانات رأى الأطفال حيوانات كثيرة.',
    ),
    Phrase(
      'Wir haben am Fluss gegessen und Tee getrunken.',
      'أكلنا عند النهر وشربنا الشاي.',
    ),
    Phrase(
      'Letzte Woche habe ich ein Buch gelesen.',
      'الأسبوع الماضي قرأت كتاباً.',
    ),
    Phrase(
      'Neulich habe ich meine Lehrerin getroffen.',
      'قابلت معلّمتي مؤخّراً.',
    ),
    Phrase('Hast du ihm eine Nachricht geschrieben?', 'هل كتبت له رسالة؟'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[essen]]؟',
      answer: 'gegessen',
      distractors: ['geesst', 'gegesst'],
      optionsAreGerman: true,
      explanation: '[[essen]] غير منتظم: [[gegessen]].',
    ),
    FillBlankExercise(
      sentence: 'Wir haben im Wald viele Vögel ___.',
      translation: 'رأينا في الغابة طيوراً كثيرة.',
      answer: 'gesehen',
      distractors: ['gesieht', 'geseht'],
      explanation:
          'فعل شاذّ: اسم المفعول بـ[[ge-…-en]]، لا بـ[[-t]]. هنا لا يتغيّر '
          'حرف العلّة: [[sehen → gesehen]].',
    ),
    FillBlankExercise(
      sentence: 'Gestern ___ ich Tee getrunken.',
      translation: 'أمس شربت الشاي.',
      answer: 'habe',
      distractors: ['ich habe', 'bin'],
      explanation: 'بعد [[Gestern]] في الأوّل يأتي [[habe]] ثم [[ich]].',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[schreiben]]',
      answer: 'geschrieben',
      explanation:
          'فعل شاذّ: اسم المفعول بـ[[ge-…-en]]، ويتغيّر حرف العلّة ([[ei → '
          'ie]]): [[schreiben → geschrieben]].',
    ),
    WordOrderExercise(
      sentence: 'Letzte Woche habe ich Lina getroffen.',
      translation: 'الأسبوع الماضي قابلت لينا.',
      explanation:
          'الزمن أوّلاً، ثم [[habe]]، ثم [[ich]]، و[[getroffen]] في الآخر.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[nehmen]]؟',
      answer: 'genommen',
      distractors: ['genehmt', 'genimmt'],
      optionsAreGerman: true,
      topic: 'irregular',
    ),
    FillBlankExercise(
      sentence: 'Hast du die Geschichte schon ___?',
      translation: 'هل قرأت القصّة بعدُ؟',
      answer: 'gelesen',
      distractors: ['gelest', 'geliest'],
      topic: 'irregular',
    ),
    FillBlankExercise(
      sentence: 'Er hat mit dem Chef ___.',
      translation: 'تكلّم مع المدير.',
      answer: 'gesprochen',
      distractors: ['gesprecht', 'gesprechen'],
      topic: 'irregular',
    ),
    FillBlankExercise(
      sentence: 'Vor zwei Tagen ___ wir ein Picknick gemacht.',
      translation: 'قبل يومين قمنا بنزهة.',
      answer: 'haben',
      distractors: ['wir haben', 'sind'],
      topic: 'time',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[letztes Jahr]]؟',
      answer: 'السنة الماضية',
      distractors: ['السنة القادمة', 'آخر يوم في السنة'],
      topic: 'time',
    ),
  ],
  support: [
    // ── الأفعال غير المنتظمة ──
    FillBlankExercise(
      sentence: 'Die Kinder haben Saft ___.',
      translation: 'الأطفال شربوا العصير.',
      answer: 'getrunken',
      distractors: ['getrinkt', 'getrinken'],
      topic: 'irregular',
      explanation:
          'فعل شاذّ: اسم المفعول بـ[[ge-…-en]]، ويتغيّر حرف العلّة ([[i → '
          'u]]): [[trinken → getrunken]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[treffen]]؟',
      answer: 'getroffen',
      distractors: ['getrefft', 'getreffen'],
      optionsAreGerman: true,
      topic: 'irregular',
      explanation:
          'فعل شاذّ: اسم المفعول بـ[[ge-…-en]]، ويتغيّر حرف العلّة ([[e → '
          'o]]): [[treffen → getroffen]].',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[sehen]]',
      answer: 'gesehen',
      topic: 'irregular',
      explanation:
          'فعل شاذّ: اسم المفعول بـ[[ge-…-en]]، لا بـ[[-t]]. هنا لا يتغيّر '
          'حرف العلّة: [[sehen → gesehen]].',
    ),
    FillBlankExercise(
      sentence: 'Sie hat ein Stück Kuchen ___.',
      translation: 'أخذت قطعة كعك.',
      answer: 'genommen',
      distractors: ['genehmen', 'genimmt'],
      topic: 'irregular',
      explanation:
          'فعل شاذّ: اسم المفعول بـ[[ge-…-en]]، ويتغيّر حرف العلّة ([[e → '
          'o]]): [[nehmen → genommen]].',
    ),
    WordOrderExercise(
      sentence: 'Wir haben auf dem Bauernhof gegessen.',
      translation: 'أكلنا في المزرعة.',
      topic: 'irregular',
      explanation: '[[gegessen]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ اسم مفعول ينتهي بـ[[-t]] لا بـ[[-en]]؟',
      answer: 'gemacht',
      distractors: ['gelesen', 'geschrieben'],
      optionsAreGerman: true,
      topic: 'irregular',
      explanation: '[[machen]] منتظم: [[gemacht]]. الآخرون غير منتظمين.',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[lesen]]',
      answer: 'gelesen',
      topic: 'irregular',
      explanation:
          'فعل شاذّ: اسم المفعول بـ[[ge-…-en]]، لا بـ[[-t]]. هنا لا يتغيّر '
          'حرف العلّة: [[lesen → gelesen]].',
    ),
    FillBlankExercise(
      sentence: 'Ich habe dir eine E-Mail ___.',
      translation: 'كتبت لك رسالة إلكترونية.',
      answer: 'geschrieben',
      distractors: ['geschreibt', 'geschrieben hat'],
      topic: 'irregular',
      explanation:
          'فعل شاذّ: اسم المفعول بـ[[ge-…-en]]، ويتغيّر حرف العلّة ([[ei → '
          'ie]]): [[schreiben → geschrieben]].',
    ),
    // ── كلمات الزمن ──
    FillBlankExercise(
      sentence: 'Letztes Jahr ___ ich viele Bücher gelesen.',
      translation: 'السنة الماضية قرأت كتباً كثيرة.',
      answer: 'habe',
      distractors: ['ich habe', 'hat'],
      topic: 'time',
      explanation: 'بعد الزمن يأتي الفعل ثانياً: [[habe ich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Gestern hat sie einen Film gesehen.',
      distractors: [
        'Gestern sie hat einen Film gesehen.',
        'Gestern hat sie gesehen einen Film.',
      ],
      optionsAreGerman: true,
      topic: 'time',
      explanation: 'الزمن، ثم [[hat]]، ثم الفاعل، واسم المفعول في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[vor zwei Tagen]]؟',
      answer: 'قبل يومين',
      distractors: ['بعد يومين', 'منذ يومين حتى الآن'],
      topic: 'time',
      explanation: '[[vor]] + زمن = قبل.',
    ),
    WordOrderExercise(
      sentence: 'Neulich haben wir einen Ausflug gemacht.',
      translation: 'قمنا بنزهة مؤخّراً.',
      topic: 'time',
      explanation: '[[Neulich]] أوّلاً، ثم [[haben]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ Woche habe ich Oma besucht.]] (الأسبوع الماضي)',
      answer: 'Letzte',
      topic: 'time',
      explanation:
          'الزمن بلا حرف جرّ يأتي في Akkusativ. [[die Woche]] مؤنّث، والصفة '
          'بـ[[-e]]: [[letzte Woche]].',
    ),
    FillBlankExercise(
      sentence: '___ habe ich ein Pferd gesehen.',
      translation: 'أمس رأيت حصاناً.',
      answer: 'Gestern',
      distractors: ['Morgen', 'Jetzt'],
      topic: 'time',
      explanation:
          '[[habe … gesehen]] ماضٍ، فتناسبه كلمة عن الماضي: [[gestern]] '
          '(أمس).',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[neulich]]؟',
      answer: 'مؤخّراً',
      distractors: ['دائماً', 'غداً'],
      topic: 'time',
      explanation: '[[neulich]] = قبل وقت قصير.',
    ),
  ],
  words: a1PerfectIrregularWords,
);
