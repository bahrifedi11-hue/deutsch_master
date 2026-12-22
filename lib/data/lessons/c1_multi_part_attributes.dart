import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_multi_part_attributes.dart';

const c1MultiPartAttributes = Lesson(
  id: 'c1-16-multi-part-attributes',
  levelCode: 'C1',
  title: 'صفات كثيرة قبل اسم واحد',
  titleGerman: 'Mehrfach erweiterte Attribute',
  sections: [
    ExplanationSection(
      title: 'أكثر من وصف',
      body: 'قبل الاسم قد نجد صفتين موسّعتين أو أكثر، ولكل واحدة نهايتها:',
      phrases: [
        Phrase(
          'das seit Jahren leer stehende, inzwischen verfallene Haus',
          'البيت الخالي منذ سنوات والمتداعي الآن',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الفاصلة بين الصفات',
      body:
          'نضع فاصلة إذا أمكن أن نقول [[und]] بين الصفتين. وبلا فاصلة إذا '
          'كانت الثانية مع الاسم وحدة واحدة:',
      phrases: [
        Phrase('ein schlichtes, helles Zimmer', 'غرفة بسيطة ومنيرة'),
        Phrase(
          'ein bekanntes gotisches Bauwerk',
          'مبنى قوطي مشهور (نوع المبنى: قوطي)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التحويل إلى جمل موصولة',
      body: 'كل صفة موسّعة تصير جملة موصولة، ونربطها بـ[[und]]:',
      phrases: [
        Phrase(
          'das Haus, das seit Jahren leer steht und inzwischen verfallen '
              'ist',
          'البيت الذي يخلو منذ سنوات وصار متداعياً',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أيّ Partizip؟',
      body:
          'Partizip I: الحدث جارٍ ([[leer stehend]]). Partizip II: الحدث '
          'انتهى ([[restauriert]]):',
      phrases: [
        Phrase(
          'die 1890 erbaute, heute denkmalgeschützte Halle',
          'القاعة التي بُنيت سنة 1890 وهي اليوم محميّة كتراث',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der prunkvolle, reich geschmückte Saal ist wieder offen.',
      'القاعة الفخمة الغنيّة بالزخارف مفتوحة من جديد.',
    ),
    Phrase(
      'Die vor kurzem restaurierte Fassade leuchtet in der Sonne.',
      'الواجهة التي رُمّمت حديثاً تلمع تحت الشمس.',
    ),
    Phrase(
      'Er kaufte ein altes, halb zerstörtes Bauernhaus.',
      'اشترى بيتاً ريفياً قديماً نصف مهدّم.',
    ),
    Phrase(
      'Das von Touristen oft übersehene Gewölbe ist 600 Jahre alt.',
      'القبو المعقود الذي يغفل عنه السيّاح كثيراً عمره 600 سنة.',
    ),
    Phrase(
      'Sie lebt in einem kleinen, aber sehr schönen Turm.',
      'تعيش في برج صغير لكنّه جميل جدّاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'die seit Monaten ___, laut protestierenden Bewohner',
      translation: 'السكّان المنتظرون منذ شهور والمحتجّون بصوت عالٍ',
      answer: 'wartenden',
      distractors: ['gewarteten', 'wartende sind'],
      explanation: 'الانتظار مستمرّ: Partizip I + النهاية [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'das 1750 ___, später zerstörte Schloss',
      translation: 'القصر الذي بُني سنة 1750 ثم دُمّر',
      answer: 'erbaute',
      distractors: ['erbauende', 'erbaut'],
      explanation: 'البناء انتهى: Partizip II + النهاية [[-e]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين الفاصلة صحيحة؟',
      answer: 'ein altes, dunkles Haus',
      distractors: ['ein, altes dunkles Haus', 'ein altes dunkles, Haus'],
      optionsAreGerman: true,
      explanation: 'يمكن أن نقول [[alt und dunkel]]: الفاصلة بين الصفتين.',
    ),
    WordOrderExercise(
      sentence: 'Die frisch restaurierte Fassade ist schlicht.',
      translation: 'الواجهة المرمّمة حديثاً بسيطة.',
      explanation: 'الأداة، ثم الوصف، ثم الاسم، ثم الفعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بـPartizip II من [[verfallen]]: [[Das alte Haus ist völlig '
          '___.]]',
      answer: 'verfallen',
      explanation: '[[ver-]] غير منفصلة، بلا [[ge-]]: الشكل مثل المصدر.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'der im Krieg ___, nun leere Palast',
      translation: 'القصر الذي تضرّر في الحرب وهو الآن خالٍ',
      answer: 'beschädigte',
      distractors: ['beschädigende', 'beschädigt'],
      topic: 'participle',
    ),
    MultipleChoiceExercise(
      prompt: 'أين الفاصلة صحيحة؟',
      answer: 'ein großer, schöner Garten',
      distractors: ['ein großer schöner, Garten', 'ein, großer schöner Garten'],
      optionsAreGerman: true,
      topic: 'comma',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى جملة موصولة:',
      german: 'die lange vergessene, jetzt entdeckte Säule',
      answer: 'die Säule, die lange vergessen war und jetzt entdeckt wurde',
      distractors: [
        'die Säule, die lange vergisst und jetzt entdeckt',
        'die Säule, lange vergessen, die jetzt entdeckt war und',
      ],
      optionsAreGerman: true,
      topic: 'relative',
    ),
    FillBlankExercise(
      sentence: 'mit einem alten, reich ___ Tor',
      translation: 'ببوّابة قديمة غنيّة بالزخارف',
      answer: 'geschmückten',
      distractors: ['geschmücktes', 'geschmückte'],
      topic: 'ending',
    ),
    WordOrderExercise(
      sentence: 'Das leer stehende Gebäude gehört der Stadt.',
      translation: 'المبنى الخالي ملك للمدينة.',
      topic: 'ending',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'die immer noch ___ Glocke',
      translation: 'الجرس الذي ما زال يدقّ',
      answer: 'läutende',
      distractors: ['geläutete', 'läutet'],
      topic: 'participle',
      explanation: 'الحدث مستمرّ: Partizip I + [[-e]].',
    ),
    FillBlankExercise(
      sentence: 'ein von Hand ___ Bild',
      translation: 'لوحة مرسومة باليد',
      answer: 'gemaltes',
      distractors: ['malendes', 'gemalt'],
      topic: 'participle',
      explanation: 'اللوحة رُسمت: Partizip II + [[-es]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'die sich im Bau befindende Brücke',
      answer: 'الجسر ما زال يُبنى',
      distractors: ['الجسر انتهى بناؤه', 'الجسر هُدم'],
      topic: 'participle',
      explanation: 'Partizip I: الحالة مستمرّة الآن.',
    ),
    TypingExercise(
      prompt:
          'أكمل بـPartizip II من [[restaurieren]]: [[Die Halle ist frisch '
          '___.]]',
      answer: 'restauriert',
      topic: 'participle',
      explanation: 'الأفعال المنتهية بـ[[-ieren]] بلا [[ge-]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نحتاج إلى فاصلة؟',
      answer: 'ein ruhiger ___ billiger Ort',
      distractors: [
        'ein neuer ___ deutscher Film',
        'das beliebte ___ italienische Eis',
      ],
      optionsAreGerman: true,
      topic: 'comma',
      explanation:
          '[[ruhig und billig]] ممكنة، أما [[deutscher Film]] '
          'و[[italienisches Eis]] فوحدة واحدة.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا لا فاصلة هنا؟',
      german: 'eine neue medizinische Studie',
      answer: 'الصفة الثانية تحدّد نوع الدراسة',
      distractors: ['الصفتان متساويتان', 'الاسم مؤنّث'],
      topic: 'comma',
      explanation: '[[medizinische Studie]] وحدة واحدة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'das kleine, von Bäumen umgebene Haus',
      distractors: [
        'das, kleine von Bäumen umgebene Haus',
        'das kleine von Bäumen, umgebene Haus',
      ],
      optionsAreGerman: true,
      topic: 'comma',
      explanation: 'الفاصلة بين الصفتين فقط.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى جملة موصولة:',
      german: 'der schnell wachsende Baum',
      answer: 'der Baum, der schnell wächst',
      distractors: [
        'der Baum, der schnell gewachsen wird',
        'der Baum, schnell er wächst',
      ],
      optionsAreGerman: true,
      topic: 'relative',
      explanation: 'Partizip I = مضارع معلوم.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى صفة موسّعة:',
      german: 'die Kirche, die 1300 erbaut wurde',
      answer: 'die 1300 erbaute Kirche',
      distractors: ['die 1300 erbauende Kirche', 'die erbaute 1300 Kirche'],
      optionsAreGerman: true,
      topic: 'relative',
      explanation: 'Passiv في الماضي = Partizip II، والزمن قبل الصفة.',
    ),
    WordOrderExercise(
      sentence: 'Das Haus, das leer steht, wird verkauft.',
      translation: 'البيت الخالي سيُباع.',
      topic: 'relative',
      explanation: 'الموصول بين فاصلتين، ثم الفعل الرئيسي.',
    ),
    FillBlankExercise(
      sentence: 'in dem seit Jahren ___ Theater',
      translation: 'في المسرح المغلق منذ سنوات',
      answer: 'geschlossenen',
      distractors: ['geschlossenes', 'geschlossene'],
      topic: 'ending',
      explanation: 'بعد [[dem]] تنتهي الصفة بـ[[-en]].',
    ),
    FillBlankExercise(
      sentence: 'ein schlichtes, aber gut ___ Zimmer',
      translation: 'غرفة بسيطة لكنّها مرتّبة جيّداً',
      answer: 'eingerichtetes',
      distractors: ['eingerichtete', 'eingerichteten'],
      topic: 'ending',
      explanation: 'بعد [[ein]] مع اسم محايد: [[-es]] لكلتا الصفتين.',
    ),
    TypingExercise(
      prompt: 'أكمل بالنهاية: [[wegen der hohen, ständig steigend___ Kosten]]',
      answer: 'en',
      topic: 'ending',
      explanation: 'Genitiv الجمع بعد [[der]]: [[-en]].',
    ),
    WordOrderExercise(
      sentence: 'Der prunkvolle Saal wurde vor kurzem renoviert.',
      translation: 'جُدّدت القاعة الفخمة منذ وقت قصير.',
      topic: 'ending',
      explanation: '[[der … Saal]] مع النهاية [[-e]].',
    ),
    FillBlankExercise(
      sentence: 'die beiden alten, längst ___ Fabriken',
      translation: 'المصنعان القديمان المهجوران منذ زمن',
      answer: 'verlassenen',
      distractors: ['verlassene', 'verlassen'],
      topic: 'ending',
      explanation: 'بعد [[die]] في الجمع: [[-en]].',
    ),
  ],
  words: c1MultiPartAttributesWords,
);
