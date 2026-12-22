import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_mediation_translation.dart';

const c1MediationTranslation = Lesson(
  id: 'c1-55-mediation-translation',
  levelCode: 'C1',
  title: 'نقل المعنى بين لغتين',
  titleGerman: 'Sprachmittlung',
  sections: [
    ExplanationSection(
      title: 'القصد لا الكلمات',
      body: 'نسأل: ماذا يحتاج السامع أن يعرف؟ نختصر ونوضّح ولا نضيف رأينا:',
      phrases: [
        Phrase(
          'Der Arzt sagt, Sie sollen die Tabletten nach dem Essen nehmen.',
          'يقول الطبيب إنّ عليكم تناول الأقراص بعد الأكل.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ما لا مقابل له',
      body:
          'نشرحه: [[das ist eine Art …]] · [[vergleichbar mit …]] · '
          '[[wörtlich heißt das …, gemeint ist …]]:',
      phrases: [
        Phrase(
          'Eine Schultüte ist eine Art große Papiertüte mit Süßigkeiten '
              'für den ersten Schultag.',
          '«Schultüte» نوع من قرطاس ورقي كبير فيه حلوى لأول يوم في المدرسة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'مصيدات',
      body:
          'الفعل في مكانه الألماني، والزمن حسب السياق، والمجاز بمجاز مثله '
          'أو بمعناه:',
      phrases: [
        Phrase(
          'Er hat mir den Kopf verdreht. = Ich habe mich in ihn verliebt.',
          'جعلني أعشقه. (لا: أدار رأسي)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المتوسّط محايد',
      body: 'ننقل كلام الطرفين بلا تجميل وبلا انحياز، ونسأل إن لم نفهم:',
      phrases: [
        Phrase(
          'Entschuldigung, was genau meinen Sie damit?',
          'عفواً، ماذا تقصدون بذلك بالضبط؟',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Wörtlich heißt das „Möge Gott deine Hände schützen“, gemeint '
          'ist: Danke, das Essen war köstlich.',
      'حرفياً: «سلّم الله يديك»، والمقصود: شكراً، كان الأكل لذيذاً.',
    ),
    Phrase(
      'Das ist vergleichbar mit einer Bürgerversicherung.',
      'هذا يشبه تأميناً لكل المواطنين.',
    ),
    Phrase(
      'Sie möchte wissen, ob Sie morgen Zeit haben.',
      'تريد أن تعرف هل عندكم وقت غداً.',
    ),
    Phrase(
      'Dafür gibt es im Deutschen kein genaues Wort.',
      'لا توجد لهذا كلمة دقيقة بالألمانية.',
    ),
    Phrase('Kurz gesagt: Der Termin fällt aus.', 'باختصار: أُلغي الموعد.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما أفضل نقل للمعنى؟',
      german: '„Ich drücke dir die Daumen!“',
      answer: 'أتمنّى لك التوفيق!',
      distractors: ['أضغط لك إبهامي!', 'أصابعي تؤلمني!'],
      explanation: 'ننقل القصد لا الكلمات.',
    ),
    FillBlankExercise(
      sentence: 'Ein Riad ist eine ___ Stadthaus mit einem Hof in der Mitte.',
      translation: 'الرياض نوع من البيوت في وسطه فناء.',
      answer: 'Art',
      distractors: ['Weise', 'Sorte'],
      explanation: 'لشرح ما لا مقابل له: [[eine Art]].',
    ),
    MultipleChoiceExercise(
      prompt: 'الطبيب تكلّم خمس دقائق. ماذا ننقل للمريض؟',
      answer: 'المهمّ: ماذا عليه أن يفعل',
      distractors: ['كل كلمة وكل وقفة', 'رأينا في الطبيب'],
      explanation: 'السامع يحتاج إلى المعلومة المفيدة.',
    ),
    WordOrderExercise(
      sentence: 'Gemeint ist etwas ganz anderes.',
      translation: 'المقصود شيء آخر تماماً.',
      explanation: '[[gemeint ist]] تقدّم المعنى المقصود.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Das ist vergleichbar ___ einem Kloster.]]',
      answer: 'mit',
      explanation: 'المعنى نفسه: [[vergleichbar mit]] + Dativ.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما أفضل نقل للمعنى؟',
      german: '„Das ist nicht mein Bier.“',
      answer: 'هذا ليس شأني.',
      distractors: ['هذه ليست جعتي.', 'لا أشرب الجعة.'],
      topic: 'sense',
    ),
    FillBlankExercise(
      sentence:
          '___ heißt das „Morgen des Lichts“, gemeint ist einfach „Guten '
          'Morgen“.',
      translation: 'حرفياً «صباح النور»، والمقصود ببساطة: صباح الخير.',
      answer: 'Wörtlich',
      distractors: ['Endlich', 'Zufällig'],
      topic: 'explain',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يفعل المتوسّط إذا لم يفهم؟',
      answer: 'يسأل المتكلّم',
      distractors: ['يخمّن', 'يسكت'],
      topic: 'role',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الترجمة الصحيحة للزمن؟',
      german: 'Ich wohne seit drei Jahren hier.',
      answer: 'أسكن هنا منذ ثلاث سنوات.',
      distractors: ['سكنت هنا ثلاث سنوات ثم رحلت.', 'سأسكن هنا ثلاث سنوات.'],
      topic: 'traps',
    ),
    WordOrderExercise(
      sentence: 'Dafür gibt es kein genaues Wort.',
      translation: 'لا توجد لهذا كلمة دقيقة.',
      topic: 'explain',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما أفضل نقل للمعنى؟',
      german: '„Mach dir keinen Kopf!“',
      answer: 'لا تقلق!',
      distractors: ['لا تصنع رأساً!', 'رأسك يؤلمك!'],
      topic: 'sense',
      explanation: 'تعبير محكي = لا تشغل بالك.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يقول الألماني لصديق خرج من عند الحلّاق؟',
      answer: 'Schicke Frisur!',
      distractors: ['Willkommen im Paradies!', 'Gute Besserung!'],
      optionsAreGerman: true,
      topic: 'sense',
      explanation: 'ننقل ما يُقال في الموقف نفسه، لا كلمة «نعيماً» حرفياً.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا ننقل من رسالة طويلة؟',
      answer: 'القصد والمعلومات المهمّة',
      distractors: ['كل كلمة بترتيبها', 'التحيّة فقط'],
      topic: 'sense',
      explanation: 'نسأل ماذا يحتاج السامع.',
    ),
    FillBlankExercise(
      sentence: '___ gesagt: Die Prüfung ist verschoben.',
      translation: 'باختصار: أُجّل الامتحان.',
      answer: 'Kurz',
      distractors: ['Lang', 'Klein'],
      topic: 'sense',
      explanation: '[[kurz gesagt]] = باختصار.',
    ),
    FillBlankExercise(
      sentence: 'Couscous ist ___ mit sehr feinen Nudeln.',
      translation: 'الكسكسي يشبه معكرونة دقيقة جدّاً.',
      answer: 'vergleichbar',
      distractors: ['verglichen', 'ungleich'],
      topic: 'explain',
      explanation: 'المعنى نفسه: [[vergleichbar mit]] + Dativ.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Das ist eine ___ Suppe aus Linsen.]] (نوع '
          'من)',
      answer: 'Art',
      topic: 'explain',
      explanation: '[[eine Art]] + اسم بلا أداة.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نشرح [[Feierabend]] بالعربية؟',
      answer: 'وقت الراحة بعد انتهاء عمل اليوم',
      distractors: ['عيد في المساء', 'حفلة ليلية'],
      topic: 'explain',
      explanation: '[[Feier]] هنا ليست حفلة.',
    ),
    WordOrderExercise(
      sentence: 'Eine Laube ist eine Art Gartenhaus.',
      translation: '«Laube» نوع من بيوت الحدائق.',
      topic: 'explain',
      explanation: '[[eine Art]] ثم الاسم بلا أداة.',
    ),
    MultipleChoiceExercise(
      prompt: 'هل يضيف المتوسّط رأيه؟',
      answer: 'لا، ينقل كلام الطرفين فقط',
      distractors: ['نعم، دائماً', 'نعم، إذا كان غاضباً'],
      topic: 'role',
      explanation: 'المتوسّط محايد.',
    ),
    FillBlankExercise(
      sentence: 'Er möchte ___, ob der Preis noch gilt.',
      translation: 'يريد أن يعرف هل ما زال السعر ساري المفعول.',
      answer: 'wissen',
      distractors: ['kennen', 'können'],
      topic: 'role',
      explanation: 'ننقل السؤال: [[er möchte wissen, ob …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف ننقل السؤال؟',
      german: '„Haben Sie Kinder?“',
      answer: 'Sie fragt, ob Sie Kinder haben.',
      distractors: [
        'Sie fragt, dass Sie Kinder haben.',
        'Sie fragt, haben ob Sie Kinder.',
      ],
      optionsAreGerman: true,
      topic: 'role',
      explanation: 'سؤال بلا أداة استفهام: [[ob]].',
    ),
    WordOrderExercise(
      sentence: 'Entschuldigung, was meinen Sie damit genau?',
      translation: 'عفواً، ماذا تقصدون بذلك بالضبط؟',
      topic: 'role',
      explanation: 'نسأل قبل أن ننقل معنى خاطئاً.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما المصيدة هنا؟',
      german: '„bekommen“ und das englische „become“',
      answer: 'كلمتان متشابهتان بمعنى مختلف',
      distractors: ['كلمتان بالمعنى نفسه', 'خطأ إملائي'],
      topic: 'traps',
      explanation: '[[bekommen]] = يحصل على.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الترجمة الصحيحة؟',
      german: 'Er will Arzt werden.',
      answer: 'يريد أن يصير طبيباً.',
      distractors: ['سيكون طبيباً غداً.', 'هو طبيب.'],
      topic: 'traps',
      explanation: '[[will]] من [[wollen]]: يريد، وليست للمستقبل.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الجملة الألمانية الصحيحة لـ«ذهبت أمس إلى السوق»؟',
      answer: 'Gestern bin ich zum Markt gegangen.',
      distractors: [
        'Gestern ich bin zum Markt gegangen.',
        'Ging ich gestern zum Markt.',
      ],
      optionsAreGerman: true,
      topic: 'traps',
      explanation: 'الفعل المتصرّف في المكان الثاني، لا ترتيب العربية.',
    ),
  ],
  words: c1MediationTranslationWords,
);
