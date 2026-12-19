import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_relative_dative.dart';

const b1RelativeDative = Lesson(
  id: 'b1-27-relative-dative',
  levelCode: 'B1',
  title: 'أشخاص مهمّون في حياتنا: الموصول في Dativ',
  titleGerman: 'Relativsätze im Dativ',
  sections: [
    ExplanationSection(
      title: 'متى Dativ؟',
      body:
          'تعلّمت في A2 الضمائر [[der, die, das, den]]. إذا كان الفعل في '
          'الجملة الموصولة يطلب Dativ (مثل [[helfen, danken, vertrauen, '
          'gefallen, gehören]])، نستعمل ضمائر Dativ:',
      phrases: [
        Phrase('der Mann, dem ich helfe', 'الرجل الذي أساعده (مذكّر)'),
        Phrase('das Kind, dem ich helfe', 'الطفل الذي أساعده (محايد)'),
        Phrase('die Frau, der ich helfe', 'المرأة التي أساعدها (مؤنّث)'),
        Phrase('die Leute, denen ich helfe', 'الناس الذين أساعدهم (جمع)'),
      ],
    ),
    ExplanationSection(
      title: 'سؤالان لاختيار الضمير',
      body:
          '1. ما جنس الاسم قبل الفاصلة؟ وهل هو مفرد أم جمع؟\n'
          '2. ما الحالة التي يطلبها الفعل في الجملة الموصولة؟\n'
          '[[Das ist der Kollege, dem ich geholfen habe.]] الاسم [[der '
          'Kollege]] مذكّر، و[[helfen]] مع Dativ، إذن [[dem]].',
    ),
    ExplanationSection(
      title: 'قارن',
      body: 'الاسم واحد، لكنّ الضمير يتغيّر حسب الفعل في الجملة الموصولة:',
      phrases: [
        Phrase(
          'der Freund, der mir hilft',
          'الصديق الذي يساعدني (فاعل: Nominativ)',
        ),
        Phrase('der Freund, den ich kenne', 'الصديق الذي أعرفه (Akkusativ)'),
        Phrase('der Freund, dem ich danke', 'الصديق الذي أشكره (Dativ)'),
      ],
    ),
    ExplanationSection(
      title: 'الترتيب',
      body:
          'الفعل المصرَّف في آخر الجملة الموصولة، وهي تأتي بعد الاسم '
          'مباشرة بين فاصلتين: [[Die Frau, der das Haus gehört, wohnt in '
          'Rom.]]',
    ),
  ],
  examples: [
    Phrase(
      'Mein Opa ist der Mensch, dem ich am meisten vertraue.',
      'جدّي هو الإنسان الذي أثق به أكثر من غيره.',
    ),
    Phrase(
      'Die Nachbarin, der wir die Blumen schenken, hat uns oft '
          'geholfen.',
      'الجارة التي نهديها الأزهار ساعدتنا كثيراً.',
    ),
    Phrase('Das Kind, dem der Ball gehört, weint.', 'الطفل صاحب الكرة يبكي.'),
    Phrase(
      'Es gibt Leute, denen man alles erzählen kann.',
      'هناك ناس يمكن أن تحكي لهم كلّ شيء.',
    ),
    Phrase(
      'Die Lehrerin, der ich geschrieben habe, hat schon geantwortet.',
      'المعلّمة التي كتبت لها أجابت من قبل.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das ist der Freund, ___ ich alles erzähle.',
      translation: 'هذا هو الصديق الذي أحكي له كلّ شيء.',
      answer: 'dem',
      distractors: ['den', 'der'],
      explanation:
          '[[erzählen]] لشخص مع Dativ، و[[der Freund]] مذكّر: [[dem]].',
    ),
    FillBlankExercise(
      sentence: 'Die Kinder, ___ wir helfen, sind sehr nett.',
      translation: 'الأطفال الذين نساعدهم لطفاء جدّاً.',
      answer: 'denen',
      distractors: ['die', 'den'],
      explanation: 'جمع مع [[helfen]]: [[denen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Die Frau, der ich danke, ist Ärztin.',
      distractors: [
        'Die Frau, die ich danke, ist Ärztin.',
        'Die Frau, der ich danke ist Ärztin, sie.',
      ],
      optionsAreGerman: true,
      explanation: '[[danken]] + Dativ، و[[die Frau]] مؤنّث: [[der]].',
    ),
    WordOrderExercise(
      sentence: 'Das ist die Kollegin, der das Auto gehört.',
      translation: 'هذه هي الزميلة صاحبة السيّارة.',
      explanation: '[[gehören]] + Dativ: [[der]]، والفعل [[gehört]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Der Mann, ___ ich vertraue, heißt Karl.]] (Dativ)',
      answer: 'dem',
      explanation: 'مذكّر في Dativ: [[dem]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das Mädchen, ___ ich den Weg gezeigt habe, kam aus Polen.',
      translation: 'الفتاة التي أريتها الطريق كانت من بولندا.',
      answer: 'dem',
      distractors: ['der', 'das'],
      topic: 'singular',
    ),
    FillBlankExercise(
      sentence: 'Die Gäste, ___ das Essen nicht schmeckte, gingen früh.',
      translation: 'الضيوف الذين لم يعجبهم الطعام ذهبوا باكراً.',
      answer: 'denen',
      distractors: ['den', 'die'],
      topic: 'plural',
    ),
    MultipleChoiceExercise(
      prompt:
          'أكمل: [[Der Lehrer, ___ wir so viel verdanken, geht in Rente.]] '
          '(Dativ)',
      answer: 'dem',
      distractors: ['den', 'der'],
      optionsAreGerman: true,
      topic: 'which-case',
    ),
    FillBlankExercise(
      sentence: 'Meine Tante, ___ ich oft schreibe, wohnt in Bern.',
      translation: 'خالتي التي أكتب لها كثيراً تسكن في برن.',
      answer: 'der',
      distractors: ['die', 'dem'],
      topic: 'singular',
    ),
    WordOrderExercise(
      sentence: 'Das sind die Freunde, denen ich alles glaube.',
      translation: 'هؤلاء هم الأصدقاء الذين أصدّقهم في كلّ شيء.',
      topic: 'plural',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Der Junge, ___ das Rad gehört, ist dort.',
      translation: 'الولد صاحب الدرّاجة هناك.',
      answer: 'dem',
      distractors: ['den', 'der'],
      topic: 'singular',
      explanation: '[[gehören]] + Dativ، مذكّر: [[dem]].',
    ),
    FillBlankExercise(
      sentence: 'Die Ärztin, ___ ich vertraue, arbeitet hier.',
      translation: 'الطبيبة التي أثق بها تعمل هنا.',
      answer: 'der',
      distractors: ['die', 'den'],
      topic: 'singular',
      explanation: 'مؤنّث في Dativ: [[der]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Kind, ___ ich ein Eis kaufe, lacht.]]',
      answer: 'dem',
      topic: 'singular',
      explanation:
          '[[das Kind]] محايد، والشخص الذي نشتري له في Dativ: [[dem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Der Kollege, dem ich helfe, ist neu.',
      distractors: [
        'Der Kollege, den ich helfe, ist neu.',
        'Der Kollege, dem ich helfe ist, neu.',
      ],
      optionsAreGerman: true,
      topic: 'singular',
      explanation: '[[helfen]] + Dativ: [[dem]]، والفعل قبل الفاصلة الثانية.',
    ),
    WordOrderExercise(
      sentence: 'Sie ist die Freundin, der ich alles sage.',
      translation: 'هي الصديقة التي أقول لها كلّ شيء.',
      topic: 'singular',
      explanation: 'مؤنّث في Dativ: [[der]]، والفعل [[sage]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Es gibt Menschen, ___ das Geld nie reicht.',
      translation: 'هناك ناس لا يكفيهم المال أبداً.',
      answer: 'denen',
      distractors: ['die', 'deren'],
      topic: 'plural',
      explanation: 'جمع في Dativ: [[denen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما ضمير الموصول للجمع في Dativ؟',
      answer: 'denen',
      distractors: ['den', 'die'],
      optionsAreGerman: true,
      topic: 'plural',
      explanation: 'انتبه: الأداة [[den]]، لكنّ ضمير الموصول [[denen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die Nachbarn, ___ wir danken, sind sehr nett.]]',
      answer: 'denen',
      topic: 'plural',
      explanation: '[[danken]] + Dativ، جمع: [[denen]].',
    ),
    FillBlankExercise(
      sentence: 'Die Schüler, ___ ich Deutsch beibringe, lernen schnell.',
      translation: 'التلاميذ الذين أعلّمهم الألمانية يتعلّمون بسرعة.',
      answer: 'denen',
      distractors: ['den', 'der'],
      topic: 'plural',
      explanation: '[[beibringen]] لشخص مع Dativ: [[denen]].',
    ),
    WordOrderExercise(
      sentence: 'Die Leute, denen das Haus gehört, sind verreist.',
      translation: 'أصحاب البيت مسافرون.',
      topic: 'plural',
      explanation: '[[denen … gehört]] بين الفاصلتين، ثمّ فعل الجملة الرئيسية.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يطلب Dativ؟',
      answer: 'vertrauen',
      distractors: ['sehen', 'kennen'],
      optionsAreGerman: true,
      topic: 'which-case',
      explanation:
          '[[jemandem vertrauen]]، لكن [[jemanden sehen]] و[[jemanden '
          'kennen]].',
    ),
    FillBlankExercise(
      sentence: 'Der Mann, ___ ich gestern gesehen habe, ist Maler.',
      translation: 'الرجل الذي رأيته أمس رسّام.',
      answer: 'den',
      distractors: ['dem', 'der'],
      topic: 'which-case',
      explanation: '[[sehen]] + Akkusativ: [[den]].',
    ),
    FillBlankExercise(
      sentence: 'Der Mann, ___ mir geholfen hat, war sehr nett.',
      translation: 'الرجل الذي ساعدني كان لطيفاً جدّاً.',
      answer: 'der',
      distractors: ['dem', 'den'],
      topic: 'which-case',
      explanation: 'هنا الرجل هو الفاعل: Nominativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Das ist der Hund, ___ ich Wasser gebe.]]',
      answer: 'dem',
      distractors: ['den', 'der'],
      optionsAreGerman: true,
      topic: 'which-case',
      explanation: '[[geben]] لشخص أو حيوان في Dativ: [[dem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي يحدّد حالة ضمير الموصول؟',
      answer: 'الفعل في الجملة الموصولة',
      distractors: ['الفعل في الجملة الرئيسية', 'مكان الفاصلة'],
      topic: 'which-case',
      explanation: 'الجنس من الاسم، والحالة من فعل الجملة الموصولة.',
    ),
  ],
  words: b1RelativeDativeWords,
);
