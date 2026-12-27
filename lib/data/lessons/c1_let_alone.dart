import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_let_alone.dart';

const c1LetAlone = Lesson(
  id: 'c1-02-let-alone',
  levelCode: 'C1',
  title: 'فضلاً عن: geschweige denn',
  titleGerman: 'Steigernde Verneinung',
  sections: [
    ExplanationSection(
      title: 'geschweige denn',
      body:
          'تأتي بعد نفي أو معنى سلبي: إذا كان الأسهل غير ممكن، فالأصعب من '
          'باب أولى. نذكر الأسهل أولاً ثم الأصعب:',
      phrases: [
        Phrase(
          'Er kann kaum gehen, geschweige denn laufen.',
          'يكاد لا يستطيع المشي، فضلاً عن الركض.',
        ),
        Phrase(
          'Sie hat kein Fahrrad, geschweige denn ein Auto.',
          'ليس عندها درّاجة، فضلاً عن سيّارة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ماذا بعدها؟',
      body:
          'نفس نوع الكلمة قبلها: فعل مع فعل، واسم مع اسم بالحالة نفسها، '
          'وبلا نفي ثانٍ:',
      phrases: [
        Phrase(
          'Mit einem Freund sprach er nicht, geschweige denn mit einem '
              'Fremden.',
          'لم يتكلّم مع صديق، فضلاً عن غريب.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ganz zu schweigen von',
      body: 'مع Dativ، وتصلح بعد الإيجاب والنفي: «ناهيك عن»:',
      phrases: [
        Phrase(
          'Die Miete ist hoch, ganz zu schweigen von den Heizkosten.',
          'الإيجار مرتفع، ناهيك عن تكاليف التدفئة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'erst recht (nicht)',
      body:
          '«من باب أولى»: مع نفي [[erst recht nicht]]، وبلا نفي [[erst '
          'recht]]:',
      phrases: [
        Phrase(
          'Wenn Erwachsene das nicht verstehen, dann Kinder erst recht '
              'nicht.',
          'إذا لم يفهم الكبار هذا، فالأطفال من باب أولى لا يفهمونه.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Viele können die Miete nicht zahlen, geschweige denn sparen.',
      'كثيرون لا يستطيعون دفع الإيجار، فضلاً عن التوفير.',
    ),
    Phrase(
      'Er liest keine Zeitung, geschweige denn ein Buch.',
      'لا يقرأ جريدة، فضلاً عن كتاب.',
    ),
    Phrase(
      'Das Essen war teuer, ganz zu schweigen vom Wein.',
      'كان الطعام غالياً، ناهيك عن النبيذ.',
    ),
    Phrase('Jetzt bleibe ich erst recht hier!', 'الآن سأبقى هنا بالذات!'),
    Phrase(
      'Sie hatte kaum Geld für Brot, geschweige denn für Fleisch.',
      'كان عندها بالكاد مال للخبز، فضلاً عن اللحم.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Er hat keine Wohnung, ___ ein Haus.',
      translation: 'ليس عنده شقّة، فضلاً عن بيت.',
      answer: 'geschweige denn',
      distractors: ['ganz zu schweigen', 'erst recht nicht von'],
      explanation:
          'بعد النفي ومع اسم بالحالة نفسها: [[geschweige denn ein Haus]].',
    ),
    FillBlankExercise(
      sentence:
          'Der Lohn ist niedrig, ganz zu schweigen ___ den Arbeitszeiten.',
      translation: 'الأجر منخفض، ناهيك عن أوقات العمل.',
      answer: 'von',
      distractors: ['über', 'mit'],
      explanation:
          'نقول [[schweigen von]] (يسكت عن شيء)، لذلك الحرف هنا [[von]] + '
          'Dativ: [[ganz zu schweigen von]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie kann nicht lesen, geschweige denn schreiben.',
      distractors: [
        'Sie kann nicht lesen, geschweige denn nicht schreiben.',
        'Sie kann lesen, geschweige denn schreiben.',
      ],
      optionsAreGerman: true,
      explanation: 'النفي قبل [[geschweige denn]] فقط، ولا نكرّره بعدها.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمتين: [[Er spricht mit niemandem, ___ mit mir.]] (فضلاً '
          'عن)',
      answer: 'geschweige denn',
      explanation: 'الجملة منفية بـ[[niemandem]]: نكمل بـ[[geschweige denn]].',
    ),
    WordOrderExercise(
      sentence: 'Das versteht kein Lehrer, geschweige denn ein Schüler.',
      translation: 'لا يفهم هذا أيّ معلّم، فضلاً عن تلميذ.',
      explanation:
          'الأقرب إلى الإمكان أولاً ([[Lehrer]])، ثم الأبعد ([[Schüler]]).',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ich habe keine Minute Zeit, ___ eine Stunde.',
      translation: 'ليس عندي دقيقة واحدة، فضلاً عن ساعة.',
      answer: 'geschweige denn',
      distractors: ['ganz zu schweigen', 'sowohl als'],
      topic: 'denn',
    ),
    MultipleChoiceExercise(
      prompt: 'أي ترتيب منطقي؟',
      answer: 'Er hat keine tausend Euro, geschweige denn eine Million.',
      distractors: [
        'Er hat keine Million, geschweige denn tausend Euro.',
        'Er hat tausend Euro, geschweige denn eine Million.',
      ],
      optionsAreGerman: true,
      topic: 'order',
    ),
    FillBlankExercise(
      sentence: 'Die Straßen sind schlecht, ganz zu schweigen ___ Verkehr.',
      translation: 'الطرق سيّئة، ناهيك عن حركة المرور.',
      answer: 'vom',
      distractors: ['den', 'mit'],
      topic: 'von',
    ),
    FillBlankExercise(
      sentence:
          'Wenn schon der Meister es nicht schafft, schaffe ich es ___ '
          'nicht.',
      translation: 'إذا لم يقدر المعلّم نفسه، فأنا من باب أولى.',
      answer: 'erst recht',
      distractors: ['geschweige denn', 'ganz zu schweigen'],
      topic: 'recht',
    ),
    WordOrderExercise(
      sentence: 'Ich habe keinen Euro, geschweige denn eine Million.',
      translation: 'ليس عندي يورو واحد، فضلاً عن مليون.',
      topic: 'denn',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Der Hund kann nicht sitzen, ___ tanzen.',
      translation: 'الكلب لا يعرف كيف يجلس، فضلاً عن الرقص.',
      answer: 'geschweige denn',
      distractors: ['ganz zu schweigen', 'erst recht nicht von'],
      topic: 'denn',
      explanation: 'فعل مع فعل بعد نفي: [[geschweige denn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er half keinem Freund, geschweige denn einem Fremden.',
      distractors: [
        'Er half keinem Freund, geschweige denn ein Fremder.',
        'Er half einem Freund, geschweige denn einem Fremden.',
      ],
      optionsAreGerman: true,
      topic: 'denn',
      explanation: 'نفس الحالة قبلها وبعدها: [[helfen]] مع Dativ.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Wir haben kein Brot, ___ denn Kuchen.]]',
      answer: 'geschweige',
      topic: 'denn',
      explanation: 'التعبير من كلمتين: [[geschweige denn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Er grüßt kaum, geschweige denn redet er.',
      answer: 'لا يكاد يُسلّم، ولا يتكلّم أبداً',
      distractors: ['يُسلّم ويتكلّم كثيراً', 'يتكلّم ولا يُسلّم'],
      topic: 'denn',
      explanation:
          '[[kaum]] معناها سلبي، والأصعب ([[reden]]) لا يحدث من باب أولى.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي ترتيب منطقي؟',
      answer: 'Er läuft keinen Kilometer, geschweige denn einen Marathon.',
      distractors: [
        'Er läuft keinen Marathon, geschweige denn einen Kilometer.',
        'Er läuft einen Kilometer, geschweige denn einen Marathon.',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation: 'الأسهل أولاً (كيلومتر)، ثم الأصعب (ماراثون).',
    ),
    FillBlankExercise(
      sentence: 'Ich kann mir kein Fahrrad leisten, geschweige denn ein ___.',
      translation: 'لا أقدر على ثمن درّاجة، فضلاً عن سيّارة.',
      answer: 'Auto',
      distractors: ['Eis', 'Brot'],
      topic: 'order',
      explanation: 'الثاني أغلى وأبعد من الأول.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نذكر أولاً مع [[geschweige denn]]؟',
      answer: 'الأسهل أو الأقرب إلى الإمكان',
      distractors: ['الأصعب', 'ما حدث أولاً'],
      topic: 'order',
      explanation: 'إذا كان الأسهل مستحيلاً فالأصعب من باب أولى.',
    ),
    TypingExercise(
      prompt:
          'أكمل بحرف جر: [[Das Hotel war laut, ganz zu schweigen ___ dem '
          'Essen.]]',
      answer: 'von',
      topic: 'von',
      explanation: '[[ganz zu schweigen von]] مع Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Das Haus ist alt, ganz zu schweigen von ___ Garten.',
      translation: 'البيت قديم، ناهيك عن الحديقة.',
      answer: 'dem',
      distractors: ['den', 'der'],
      topic: 'von',
      explanation: '[[von]] مع Dativ: [[der Garten → dem Garten]].',
    ),
    WordOrderExercise(
      sentence: 'Die Reise war teuer, ganz zu schweigen vom Hotel.',
      translation: 'كانت الرحلة غالية، ناهيك عن الفندق.',
      topic: 'von',
      explanation: 'التعبير بعد الفاصلة: [[ganz zu schweigen von]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Die Fahrt ist lang, ganz zu schweigen von den Kosten.',
      distractors: [
        'Die Fahrt ist lang, geschweige denn die Kosten.',
        'Die Fahrt ist lang, ganz zu schweigen die Kosten.',
      ],
      optionsAreGerman: true,
      topic: 'von',
      explanation:
          'الجملة بلا نفي: [[geschweige denn]] لا تصلح، و[[ganz zu '
          'schweigen]] تحتاج إلى [[von]].',
    ),
    FillBlankExercise(
      sentence: 'Wenn es verboten ist, macht er es ___!',
      translation: 'إذا كان ممنوعاً فسيفعله من باب أولى!',
      answer: 'erst recht',
      distractors: ['geschweige denn', 'ganz zu schweigen'],
      topic: 'recht',
      explanation: '«الآن بالذات»: [[erst recht]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Ich mag keinen Tee, und kalten Tee erst ___ '
          'nicht.]]',
      answer: 'recht',
      topic: 'recht',
      explanation: 'التعبير: [[erst recht nicht]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Wenn du es nicht weißt, weiß ich es erst recht nicht.',
      answer: 'Ich weiß es noch weniger als du.',
      distractors: [
        'Ich weiß es besser als du.',
        'Du weißt es, aber ich nicht.',
      ],
      optionsAreGerman: true,
      topic: 'recht',
      explanation: '[[erst recht nicht]] = من باب أولى لا.',
    ),
    WordOrderExercise(
      sentence: 'Jetzt mache ich es erst recht.',
      translation: 'الآن سأفعله بالذات.',
      topic: 'recht',
      explanation: '[[erst recht]] في آخر الجملة للتأكيد.',
    ),
  ],
  words: c1LetAloneWords,
);
