import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_as_if.dart';

const b2AsIf = Lesson(
  id: 'b2-19-as-if',
  levelCode: 'B2',
  title: 'كأنّ: als ob و als',
  titleGerman: 'Irreale Vergleiche',
  sections: [
    ExplanationSection(
      title: 'als ob: الفعل في الآخر',
      body:
          'نقارن بشيء غير حقيقي. الفعل في الآخر بصيغة Konjunktiv II. [[als '
          'wenn]] لها المعنى نفسه:',
      phrases: [
        Phrase('Er tut so, als ob er schliefe.', 'يتظاهر كأنّه نائم.'),
        Phrase('Sie sieht aus, als ob sie krank wäre.', 'تبدو كأنّها مريضة.'),
      ],
    ),
    ExplanationSection(
      title: 'als وحدها: الفعل بعدها مباشرة',
      body: 'بلا [[ob]] يأتي الفعل المصرَّف بعد [[als]] مباشرة:',
      phrases: [
        Phrase('Sie sieht aus, als wäre sie krank.', 'تبدو كأنّها مريضة.'),
        Phrase('Er redet, als wüsste er alles.', 'يتكلّم كأنّه يعرف كل شيء.'),
      ],
    ),
    ExplanationSection(
      title: 'في الماضي',
      body: '[[hätte]] أو [[wäre]] مع Partizip II:',
      phrases: [
        Phrase(
          'Er tut so, als ob nichts passiert wäre.',
          'يتصرّف كأنّ شيئاً لم يحدث.',
        ),
        Phrase('Sie lächelt, als hätte sie gewonnen.', 'تبتسم كأنّها فازت.'),
      ],
    ),
    ExplanationSection(
      title: 'بعد أي أفعال؟',
      body:
          'غالباً بعد [[so tun]] و[[aussehen]] و[[sich anhören]] و[[sich '
          'fühlen]] و[[es scheint (so)]]:',
      phrases: [
        Phrase(
          'Es hört sich an, als ob jemand weinen würde.',
          'يبدو من الصوت كأنّ أحداً يبكي.',
        ),
        Phrase('Ich fühle mich, als hätte ich Fieber.', 'أشعر كأنّ عندي حمّى.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Er tut so, als ob er mich nicht kennen würde.',
      'يتظاهر بأنّه لا يعرفني.',
    ),
    Phrase(
      'Du siehst aus, als hättest du nicht geschlafen.',
      'تبدو كأنّك لم تنم.',
    ),
    Phrase(
      'Sie sprach so leise, als hätte sie Angst.',
      'تكلّمت بصوت منخفض جداً كأنّها خائفة.',
    ),
    Phrase(
      'Es scheint so, als ob der Laden geschlossen wäre.',
      'يبدو كأنّ المحلّ مغلق.',
    ),
    Phrase(
      'Er nickte, als ob er alles verstanden hätte.',
      'هزّ رأسه كأنّه فهم كل شيء.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Er tut so, als ob er keine Zeit ___.',
      translation: 'يتظاهر بأنّه لا وقت عنده.',
      answer: 'hätte',
      distractors: ['hätten', 'gehabt'],
      explanation:
          'مع [[als ob]] الفعل في الآخر بصيغة Konjunktiv II: [[hätte]].',
    ),
    FillBlankExercise(
      sentence: 'Sie redet, als ___ sie meine Chefin.',
      translation: 'تتكلّم كأنّها مديرتي.',
      answer: 'wäre',
      distractors: ['ob', 'wenn'],
      explanation: 'بعد [[als]] وحدها يأتي الفعل مباشرة: [[als wäre sie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er sieht aus, als ob er müde wäre.',
      distractors: [
        'Er sieht aus, als ob wäre er müde.',
        'Er sieht aus, als er müde wäre.',
      ],
      optionsAreGerman: true,
      explanation: 'مع [[als ob]] يأتي الفعل في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Sie tut so, als wüsste sie nichts.',
      translation: 'تتظاهر بأنّها لا تعرف شيئاً.',
      explanation: 'الفعل [[wüsste]] بعد [[als]] مباشرة.',
    ),
    TypingExercise(
      prompt:
          'حوّل إلى جملة بـ[[als]] وحدها: [[Er tut so, als ob er krank '
          'wäre. → Er tut so, als ___ er krank.]]',
      answer: 'wäre',
      explanation: 'بلا [[ob]] ينتقل الفعل إلى ما بعد [[als]] مباشرة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Du siehst aus, als ob du Hunger ___.',
      translation: 'تبدو كأنّك جائع.',
      answer: 'hättest',
      distractors: ['hätte', 'gehabt'],
      topic: 'alsob',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie lacht, als wäre alles gut.',
      distractors: [
        'Sie lacht, als alles gut wäre.',
        'Sie lacht, als ob wäre alles gut.',
      ],
      optionsAreGerman: true,
      topic: 'als',
    ),
    FillBlankExercise(
      sentence: 'Er tut so, als ob er die Frage nicht gehört ___.',
      translation: 'يتظاهر بأنّه لم يسمع السؤال.',
      answer: 'hätte',
      distractors: ['wäre', 'würde'],
      topic: 'past',
    ),
    WordOrderExercise(
      sentence: 'Er geht, als hätte er Schmerzen.',
      translation: 'يمشي كأنّ عنده آلاماً.',
      topic: 'als',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نفهم من هذه الجملة؟',
      german: 'Er tut so, als ob er reich wäre.',
      answer: 'هو ليس غنيّاً في الحقيقة',
      distractors: ['هو غنيّ في الحقيقة', 'يريد أن يصير غنيّاً'],
      topic: 'meaning',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Sie tut so, als ob sie mich nicht sehen ___.',
      translation: 'تتظاهر بأنّها لا تراني.',
      answer: 'würde',
      distractors: ['wäre', 'hätte'],
      topic: 'alsob',
      explanation: 'بعد المصدر [[sehen]] نستعمل [[würde]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بـKonjunktiv II: [[Er sieht aus, als ob er traurig ___.]] '
          '(sein)',
      answer: 'wäre',
      topic: 'alsob',
      explanation: '[[sein]] في Konjunktiv II مع [[er]]: [[wäre]].',
    ),
    WordOrderExercise(
      sentence: 'Er spricht, als ob er Angst hätte.',
      translation: 'يتكلّم كأنّه خائف.',
      topic: 'alsob',
      explanation: '[[hätte]] في آخر الجملة مع [[als ob]].',
    ),
    FillBlankExercise(
      sentence: 'Es hört sich an, ___ das Auto kaputt wäre.',
      translation: 'يبدو من الصوت كأنّ السيارة معطّلة.',
      answer: 'als ob',
      distractors: ['ob', 'wenn'],
      topic: 'alsob',
      explanation: 'الفعل في الآخر والمعنى «كأنّ»: [[als ob]].',
    ),
    FillBlankExercise(
      sentence: 'Er benimmt sich, als ___ er der Chef.',
      translation: 'يتصرّف كأنّه المدير.',
      answer: 'wäre',
      distractors: ['ob', 'wenn'],
      topic: 'als',
      explanation: 'بعد [[als]] وحدها يأتي الفعل: [[als wäre er]].',
    ),
    TypingExercise(
      prompt:
          'حوّل: [[Sie tut so, als ob sie Zeit hätte. → Sie tut so, als '
          '___ sie Zeit.]]',
      answer: 'hätte',
      topic: 'als',
      explanation: 'الفعل [[hätte]] بعد [[als]] مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Du redest, als wäre ich taub.',
      translation: 'تتكلّم كأنّني أصمّ.',
      topic: 'als',
      explanation: '[[wäre]] بعد [[als]] مباشرة، ثم الفاعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Es scheint, als hätte er recht.',
      distractors: [
        'Es scheint, als er hätte recht.',
        'Es scheint, als recht hätte er.',
      ],
      optionsAreGerman: true,
      topic: 'als',
      explanation: 'الترتيب: [[als]] ثم الفعل ثم الفاعل.',
    ),
    FillBlankExercise(
      sentence:
          'Er sieht aus, als wäre er gerade aufgestanden. Sie sieht aus, '
          'als ___ sie gerade geweint.',
      translation: 'يبدو كأنّه استيقظ الآن. تبدو كأنّها بكت الآن.',
      answer: 'hätte',
      distractors: ['wäre', 'würde'],
      topic: 'past',
      explanation: '[[weinen]] مع [[haben]]: [[hätte geweint]].',
    ),
    FillBlankExercise(
      sentence: 'Es ist so still, als ob alle gegangen ___.',
      translation: 'المكان هادئ كأنّ الجميع ذهبوا.',
      answer: 'wären',
      distractors: ['hätten', 'würden'],
      topic: 'past',
      explanation: '[[gehen]] مع [[sein]] والفاعل جمع: [[wären]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Er tut so, als wäre nichts geschehen.',
      answer: 'Etwas ist geschehen, aber er zeigt es nicht.',
      distractors: [
        'Es ist nichts geschehen.',
        'Es wird bald etwas geschehen.',
      ],
      optionsAreGerman: true,
      topic: 'past',
      explanation: 'المقارنة غير حقيقية: في الواقع حدث شيء.',
    ),
    WordOrderExercise(
      sentence: 'Er isst, als hätte er lange gehungert.',
      translation: 'يأكل كأنّه جاع طويلاً.',
      topic: 'past',
      explanation: '[[hätte]] بعد [[als]]، وPartizip II في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نفهم من هذه الجملة؟',
      german: 'Sie tut so, als ob sie Französisch könnte.',
      answer: 'هي لا تتكلّم الفرنسية',
      distractors: ['هي تتكلّم الفرنسية جيّداً', 'هي تتعلّم الفرنسية'],
      topic: 'meaning',
      explanation: '[[so tun, als ob]]: تتظاهر فقط.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نفهم من هذه الجملة؟',
      german: 'Er spricht Deutsch, als wäre er in Berlin geboren.',
      answer: 'هو لم يولد في برلين',
      distractors: ['هو من مواليد برلين', 'هو لا يتكلّم الألمانية'],
      topic: 'meaning',
      explanation: 'مقارنة غير حقيقية: يتكلّم جيّداً جداً فقط.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة هي مقارنة حقيقية؟',
      answer: 'Er ist so groß wie sein Vater.',
      distractors: [
        'Er redet, als wäre er mein Vater.',
        'Er tut so, als ob er groß wäre.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[so … wie]] مقارنة حقيقية بلا Konjunktiv II.',
    ),
  ],
  words: b2AsIfWords,
);
