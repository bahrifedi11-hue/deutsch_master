import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_causal_clauses.dart';

const b2CausalClauses = Lesson(
  id: 'b2-02-causal-clauses',
  levelCode: 'B2',
  title: 'السبب: da و zumal و nämlich',
  titleGerman: 'Kausale Konnektoren',
  sections: [
    ExplanationSection(
      title: 'الرابطة da',
      body:
          '[[da]] مثل [[weil]]: الفعل في آخر الجملة. تأتي غالباً في أول '
          'الكلام، والسبب معروف للسامع. وهي أكثر في اللغة المكتوبة.\n'
          'على سؤال [[warum?]] نجيب بـ[[weil]]، لا بـ[[da]].',
      phrases: [
        Phrase(
          'Da die Mieten hoch sind, ziehen viele aufs Land.',
          'بما أنّ الإيجارات مرتفعة ينتقل كثيرون إلى الريف.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الرابطة zumal',
      body:
          '[[zumal]] (خاصّة أنّ) تضيف سبباً آخر قويّاً. تأتي بعد الجملة '
          'الرئيسية، والفعل في الآخر:',
      phrases: [
        Phrase(
          'Wir bleiben hier, zumal die Schule gleich um die Ecke ist.',
          'نبقى هنا، خاصّة أنّ المدرسة قريبة جداً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكلمة nämlich',
      body:
          '[[nämlich]] تشرح السبب في جملة رئيسية جديدة. لا تأتي أبداً في '
          'أول الجملة، بل بعد الفعل (وبعد الضمير إذا جاء بعد الفعل):',
      phrases: [
        Phrase(
          'Ich muss gehen, ich habe nämlich einen Termin.',
          'عليّ أن أذهب، فعندي موعد.',
        ),
        Phrase(
          'Sie zieht um. In der Stadt ist es ihr nämlich zu laut.',
          'ستنتقل، فالمدينة صاخبة جداً بالنسبة إليها.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'مقارنة سريعة',
      body: 'ثلاث طرق للسبب نفسه، ومكان الفعل هو الفرق:',
      phrases: [
        Phrase('Da ich müde bin, gehe ich.', 'بما أنّني متعب سأذهب.'),
        Phrase('Ich gehe, denn ich bin müde.', 'سأذهب لأنّني متعب.'),
        Phrase('Ich gehe, ich bin nämlich müde.', 'سأذهب، فأنا متعب.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Da es auf dem Land wenig Arbeit gibt, ziehen viele junge Leute '
          'weg.',
      'بما أنّ العمل قليل في الريف يرحل كثير من الشباب.',
    ),
    Phrase(
      'Ich nehme die Wohnung, zumal sie einen Balkon hat.',
      'آخذ الشقّة، خاصّة أنّ لها شرفة.',
    ),
    Phrase(
      'Er kommt heute nicht, er ist nämlich krank.',
      'لن يأتي اليوم، فهو مريض.',
    ),
    Phrase(
      'Da der Bus nur zweimal am Tag fährt, brauchen wir ein Auto.',
      'بما أنّ الحافلة تسير مرّتين فقط في اليوم نحتاج إلى سيارة.',
    ),
    Phrase(
      'Wir suchen etwas Größeres. Wir bekommen nämlich ein Kind.',
      'نبحث عن شيء أكبر، فنحن ننتظر طفلاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ das Dorf keinen Arzt hat, müssen die Leute weit fahren.',
      translation: 'بما أنّ القرية بلا طبيب على الناس أن يسافروا بعيداً.',
      answer: 'Da',
      distractors: ['Nämlich', 'Deshalb'],
      explanation: 'سبب معروف في أول الكلام، والفعل [[hat]] في الآخر: [[da]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich gehe, ich bin nämlich müde.',
      distractors: [
        'Ich gehe, nämlich ich bin müde.',
        'Ich gehe, ich nämlich müde bin.',
      ],
      optionsAreGerman: true,
      explanation: '[[nämlich]] بعد الفعل، ولا تأتي في أول الجملة.',
    ),
    FillBlankExercise(
      sentence: 'Das Haus gefällt uns, ___ es auch noch günstig ist.',
      translation: 'البيت يعجبنا، خاصّة أنّه رخيص أيضاً.',
      answer: 'zumal',
      distractors: ['nämlich', 'denn'],
      explanation:
          '[[zumal]] تضيف سبباً قويّاً، والفعل [[ist]] في الآخر. بعد '
          '[[denn]] يأتي الفعل في المكان الثاني.',
    ),
    WordOrderExercise(
      sentence: 'Da es schneit, fährt kein Zug.',
      translation: 'بما أنّ الثلج يتساقط لا يسير أي قطار.',
      explanation: 'بعد الجملة الفرعية يأتي الفعل [[fährt]] مباشرة.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Sie lernt viel, sie hat ___ bald eine Prüfung.]] (تشرح '
          'السبب)',
      answer: 'nämlich',
      explanation: 'بعد الفعل [[hat]] في جملة رئيسية: [[nämlich]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ die Miete zu hoch war, zog die Familie um.',
      translation: 'بما أنّ الإيجار كان مرتفعاً جداً انتقلت العائلة.',
      answer: 'Da',
      distractors: ['Nämlich', 'Deshalb'],
      topic: 'da',
    ),
    FillBlankExercise(
      sentence: 'Ich bleibe zu Hause, ___ es heute regnet.',
      translation: 'أبقى في البيت، خاصّة أنّ المطر ينزل اليوم.',
      answer: 'zumal',
      distractors: ['nämlich', 'denn'],
      topic: 'zumal',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er kommt später, er muss nämlich arbeiten.',
      distractors: [
        'Er kommt später, nämlich er muss arbeiten.',
        'Er kommt später, er nämlich arbeiten muss.',
      ],
      optionsAreGerman: true,
      topic: 'naemlich',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي الفعل المصرَّف بعد [[da]] و[[zumal]]؟',
      answer: 'am Ende des Nebensatzes',
      distractors: ['direkt nach „da“ oder „zumal“', 'vor „da“ oder „zumal“'],
      optionsAreGerman: true,
      topic: 'order',
    ),
    WordOrderExercise(
      sentence: 'Da sie Ruhe sucht, wohnt sie auf dem Land.',
      translation: 'بما أنّها تبحث عن الهدوء تسكن في الريف.',
      topic: 'da',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: '___ heute Sonntag ist, sind die Läden zu.',
      translation: 'بما أنّ اليوم الأحد فالمتاجر مغلقة.',
      answer: 'Da',
      distractors: ['Deshalb', 'Nämlich'],
      topic: 'da',
      explanation: 'سبب معروف للجميع، والفعل [[ist]] في الآخر: [[da]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جواب مناسب؟',
      german: 'Warum ziehst du um? – ___',
      answer: 'Weil die Wohnung zu klein ist.',
      distractors: [
        'Da die Wohnung zu klein ist.',
        'Zumal die Wohnung zu klein ist.',
      ],
      optionsAreGerman: true,
      topic: 'da',
      explanation: 'على سؤال [[warum?]] نجيب بـ[[weil]].',
    ),
    WordOrderExercise(
      sentence: 'Da er kein Auto hat, nimmt er den Bus.',
      translation: 'بما أنّه بلا سيارة يركب الحافلة.',
      topic: 'da',
      explanation: 'الفعل [[hat]] في آخر الجملة الفرعية، ثم [[nimmt]] مباشرة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة من حرفين: [[___ ich krank bin, bleibe ich im Bett.]] '
          '(بما أنّ)',
      answer: 'Da',
      topic: 'da',
      explanation: '[[da]] في أول الكلام، والفعل [[bin]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Wir nehmen das Rad, ___ die Sonne scheint.',
      translation: 'نأخذ الدراجة، خاصّة أنّ الشمس ساطعة.',
      answer: 'zumal',
      distractors: ['nämlich', 'denn'],
      topic: 'zumal',
      explanation: 'الفعل [[scheint]] في الآخر، والسبب إضافي: [[zumal]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[zumal]]؟',
      german: 'Sie zieht gern nach Bonn, zumal sie dort Freunde hat.',
      answer: 'besonders weil',
      distractors: ['obwohl', 'sodass'],
      optionsAreGerman: true,
      topic: 'zumal',
      explanation: '[[zumal]] = خاصّة أنّ: سبب إضافي قويّ.',
    ),
    WordOrderExercise(
      sentence: 'Ich kaufe das Buch, zumal es wenig kostet.',
      translation: 'أشتري الكتاب، خاصّة أنّ ثمنه قليل.',
      topic: 'zumal',
      explanation: 'الجملة الرئيسية أولاً، ثم [[zumal]]، والفعل في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Wir müssen leise sein, das Baby schläft ___.',
      translation: 'يجب أن نكون هادئين، فالطفل نائم.',
      answer: 'nämlich',
      distractors: ['zumal', 'weil'],
      topic: 'naemlich',
      explanation: 'بعد الفعل في جملة رئيسية: [[nämlich]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Ich esse kein Fleisch, ich bin ___ Vegetarier.]] (تشرح '
          'السبب)',
      answer: 'nämlich',
      topic: 'naemlich',
      explanation: '[[nämlich]] بعد الفعل [[bin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين مكان [[nämlich]]؟',
      answer: 'nach dem Verb',
      distractors: ['am Anfang des Satzes', 'vor dem Subjekt'],
      optionsAreGerman: true,
      topic: 'naemlich',
      explanation: 'لا تبدأ [[nämlich]] الجملة: [[ich habe nämlich Zeit]].',
    ),
    WordOrderExercise(
      sentence: 'Er ist nämlich mein Bruder.',
      translation: 'فهو أخي.',
      topic: 'naemlich',
      explanation: '[[nämlich]] بعد الفعل [[ist]] مباشرة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Da ich Zeit habe, helfe ich dir.',
      distractors: [
        'Da ich habe Zeit, helfe ich dir.',
        'Da ich Zeit habe, ich helfe dir.',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation: 'الفعل في آخر جملة [[da]]، ثم فعل الجملة الرئيسية مباشرة.',
    ),
    FillBlankExercise(
      sentence: 'Er bleibt im Dorf, zumal er dort Arbeit ___.',
      translation: 'يبقى في القرية، خاصّة أنّ عنده عملاً هناك.',
      answer: 'hat',
      distractors: ['haben', 'gehabt'],
      topic: 'order',
      explanation: 'الفعل المصرَّف مع [[er]] في آخر الجملة: [[hat]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة تبدأ بـ[[denn]] وهي صحيحة؟',
      german: 'Ich gehe, ___',
      answer: 'denn es ist spät.',
      distractors: ['denn es spät ist.', 'denn ist es spät.'],
      optionsAreGerman: true,
      topic: 'order',
      explanation: '[[denn]] لا تغيّر ترتيب الجملة: الفاعل ثم الفعل.',
    ),
    WordOrderExercise(
      sentence: 'Da das Haus alt ist, kostet es wenig.',
      translation: 'بما أنّ البيت قديم فثمنه قليل.',
      topic: 'order',
      explanation: 'الفعلان متجاوران، وبينهما فاصلة: [[ist, kostet]].',
    ),
  ],
  words: b2CausalClausesWords,
);
