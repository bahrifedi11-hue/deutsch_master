import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_comparisons.dart';

const b2Comparisons = Lesson(
  id: 'b2-43-comparisons',
  levelCode: 'B2',
  title: 'مقارنات متقدّمة: je nachdem و umso و so … wie möglich',
  titleGerman: 'Vergleiche II',
  sections: [
    ExplanationSection(
      title: 'je nachdem = بحسب',
      body: 'بعدها أداة استفهام أو [[ob]]، والفعل في الآخر:',
      phrases: [
        Phrase(
          'Je nachdem, wie das Wetter wird, gehen wir wandern oder ins '
              'Kino.',
          'بحسب الطقس نذهب للمشي في الطبيعة أو إلى السينما.',
        ),
        Phrase(
          'Je nachdem, ob er Zeit hat, kommt er mit.',
          'يأتي معنا أو لا، بحسب وقته.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'so … wie möglich',
      body:
          'بين الكلمتين صفة في صيغتها العادية. ويمكن أن نقول أيضاً '
          '[[möglichst]] + صفة:',
      phrases: [
        Phrase(
          'Komm so schnell wie möglich! = Komm möglichst schnell!',
          'تعال بأسرع ما يمكن!',
        ),
      ],
    ),
    ExplanationSection(
      title: 'immer + Komparativ, umso',
      body:
          '[[immer]] + Komparativ: تزايد مستمرّ. [[umso]] + Komparativ: '
          '«وهذا أفضل أيضاً»، وبعدها يمكن أن تأتي [[als]] أو [[wenn]]:',
      phrases: [
        Phrase('Alles wird immer teurer.', 'كل شيء يصير أغلى فأغلى.'),
        Phrase('Du kommst mit? Umso besser!', 'ستأتي معنا؟ هذا أفضل!'),
      ],
    ),
    ExplanationSection(
      title: 'المقارنة المطلقة',
      body: 'Komparativ بلا مقارنة حقيقية: المعنى أضعف، لا أقوى:',
      phrases: [
        Phrase(
          'Eine ältere Dame saß im Park. (nicht jung, aber nicht sehr alt)',
          'جلست سيّدة متقدّمة في السنّ قليلاً في الحديقة.',
        ),
        Phrase('Er war längere Zeit krank.', 'كان مريضاً مدّة غير قصيرة.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Je nachdem, wie viel es kostet, kaufe ich eins oder zwei.',
      'أشتري واحداً أو اثنين بحسب السعر.',
    ),
    Phrase(
      'Bitte antworten Sie so bald wie möglich.',
      'أجيبوا في أقرب وقت ممكن من فضلكم.',
    ),
    Phrase(
      'Die Geräte werden immer kleiner und leichter.',
      'تصير الأجهزة أصغر فأصغر وأخفّ فأخفّ.',
    ),
    Phrase(
      'Es ist umso schöner, wenn alle dabei sind.',
      'الأمر أجمل عندما يكون الجميع حاضرين.',
    ),
    Phrase('Wir haben ein größeres Problem.', 'عندنا مشكلة كبيرة نوعاً ما.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___, ob es regnet, nehmen wir das Auto oder das Rad.',
      translation: 'نأخذ السيارة أو الدراجة بحسب المطر.',
      answer: 'Je nachdem',
      distractors: ['Je mehr', 'Nachdem'],
      explanation: 'الاختيار يتوقّف على شيء: [[je nachdem, ob]].',
    ),
    FillBlankExercise(
      sentence: 'Fahr so ___ wie möglich!',
      translation: 'قد بأبطأ ما يمكن!',
      answer: 'langsam',
      distractors: ['langsamer', 'am langsamsten'],
      explanation: 'بين [[so]] و[[wie]] صفة في صيغتها العادية.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Eine jüngere Frau half mir.',
      answer: 'Die Frau war ziemlich jung.',
      distractors: ['Die Frau war ein kleines Kind.', 'Die Frau war sehr alt.'],
      optionsAreGerman: true,
      explanation: 'مقارنة مطلقة: شابّة نوعاً ما.',
    ),
    WordOrderExercise(
      sentence: 'Die Mieten werden immer höher.',
      translation: 'ترتفع الإيجارات أكثر فأكثر.',
      explanation: '[[immer]] + Komparativ: تزايد مستمرّ.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Es kostet nichts? ___ besser!]] (هذا أفضل)',
      answer: 'Umso',
      explanation: 'التعبير: [[Umso besser!]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          'Je nachdem, ___ viel Zeit wir haben, besuchen wir auch das '
          'Schloss.',
      translation: 'نزور القصر أيضاً بحسب الوقت المتاح.',
      answer: 'wie',
      distractors: ['als', 'so'],
      topic: 'jenachdem',
    ),
    FillBlankExercise(
      sentence: 'Ich komme so früh wie ___.',
      translation: 'آتي أبكر ما يمكن.',
      answer: 'möglich',
      distractors: ['möglicher', 'vielleicht möglich'],
      topic: 'sowie',
    ),
    FillBlankExercise(
      sentence: 'Das Kind wird immer ___.',
      translation: 'يكبر الطفل أكثر فأكثر.',
      answer: 'größer',
      distractors: ['groß', 'am größten'],
      topic: 'immer',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Wir machen eine längere Pause.',
      answer: 'Die Pause ist nicht kurz.',
      distractors: [
        'Die Pause ist die längste von allen.',
        'Die Pause ist sehr kurz.',
      ],
      optionsAreGerman: true,
      topic: 'absolute',
    ),
    WordOrderExercise(
      sentence: 'Bitte sprechen Sie so laut wie möglich.',
      translation: 'تكلّموا بأعلى صوت ممكن من فضلكم.',
      topic: 'sowie',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Je nachdem, ___ sie kommt, essen wir früher oder später.',
      translation: 'نأكل أبكر أو متأخّرين بحسب موعد مجيئها.',
      answer: 'wann',
      distractors: ['dass', 'als'],
      topic: 'jenachdem',
      explanation: 'بعد [[je nachdem]] أداة استفهام: [[wann]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Je nachdem, wie teuer es ist, kaufe ich es.',
      distractors: [
        'Je nachdem, wie teuer ist es, kaufe ich es.',
        'Je nachdem, wie teuer es ist, ich kaufe es.',
      ],
      optionsAreGerman: true,
      topic: 'jenachdem',
      explanation: 'الفعل في الآخر، ثم فعل الجملة الرئيسية مباشرة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Je ___, ob du Hunger hast, koche ich '
          'etwas.]]',
      answer: 'nachdem',
      topic: 'jenachdem',
      explanation:
          '[[je nachdem]] تعني «حسب»: الاختيار يتوقّف على شيء. بعدها [[ob]] '
          'أو أداة استفهام، والفعل في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجواب؟',
      german: 'Kommst du morgen? – Je nachdem.',
      answer: 'Das ist noch nicht sicher.',
      distractors: ['Ja, ganz sicher.', 'Nein, auf keinen Fall.'],
      optionsAreGerman: true,
      topic: 'jenachdem',
      explanation: '[[Je nachdem]] وحدها = يتوقّف الأمر على شيء.',
    ),
    FillBlankExercise(
      sentence: 'Schreib so ___ wie möglich!',
      translation: 'اكتب بأوضح ما يمكن!',
      answer: 'deutlich',
      distractors: ['deutlicher', 'am deutlichsten'],
      topic: 'sowie',
      explanation: '[[so]] + الصيغة العادية + [[wie möglich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Antworten Sie möglichst schnell!',
      answer: 'Antworten Sie so schnell wie möglich!',
      distractors: [
        'Antworten Sie schneller als möglich!',
        'Antworten Sie vielleicht schnell!',
      ],
      optionsAreGerman: true,
      topic: 'sowie',
      explanation:
          'المعنى نفسه: [[möglichst schnell]] = [[so schnell wie möglich]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Komm so bald ___ möglich nach Hause!]]',
      answer: 'wie',
      topic: 'sowie',
      explanation: 'الصيغة: [[so … wie möglich]].',
    ),
    FillBlankExercise(
      sentence: 'Im Herbst werden die Tage immer ___.',
      translation: 'تقصر الأيام أكثر فأكثر في الخريف.',
      answer: 'kürzer',
      distractors: ['kurz', 'am kürzesten'],
      topic: 'immer',
      explanation: 'المعنى نفسه: [[immer]] + Komparativ: [[kürzer]].',
    ),
    WordOrderExercise(
      sentence: 'Sein Deutsch wird immer besser.',
      translation: 'تتحسّن ألمانيته أكثر فأكثر.',
      topic: 'immer',
      explanation: '[[immer besser]] في آخر الجملة.',
    ),
    FillBlankExercise(
      sentence: 'Alle helfen mit? Dann sind wir ___ schneller fertig.',
      translation: 'الجميع يساعد؟ إذن ننتهي أسرع من ذلك أيضاً.',
      answer: 'umso',
      distractors: ['je', 'als'],
      topic: 'immer',
      explanation: '[[umso]] + Komparativ: تزيد النتيجة بسبب شيء معروف.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das Leben wird immer teurer.',
      distractors: [
        'Das Leben wird immer teuer.',
        'Das Leben wird mehr teurer.',
      ],
      optionsAreGerman: true,
      topic: 'immer',
      explanation: 'التزايد المستمرّ: [[immer]] + Komparativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'من الأكبر سنّاً على الأرجح؟',
      german: 'ein älterer Mann – ein alter Mann',
      answer: 'ein alter Mann',
      distractors: ['ein älterer Mann', 'beide genau gleich'],
      optionsAreGerman: true,
      topic: 'absolute',
      explanation: 'المقارنة المطلقة أضعف: [[älter]] أقلّ من [[alt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'في أي جملة لا توجد مقارنة حقيقية؟',
      answer: 'Er wohnt in einer größeren Stadt am Rhein.',
      distractors: [
        'Köln ist größer als Bonn.',
        'Er ist größer als sein Vater.',
      ],
      optionsAreGerman: true,
      topic: 'absolute',
      explanation: '[[größere Stadt]] = مدينة كبيرة نوعاً ما، بلا [[als]].',
    ),
    FillBlankExercise(
      sentence: 'Sie war ___ Zeit im Ausland, fast ein Jahr.',
      translation: 'كانت في الخارج مدّة غير قصيرة، نحو سنة.',
      answer: 'längere',
      distractors: ['längste', 'langer'],
      topic: 'absolute',
      explanation: 'مقارنة مطلقة: [[längere Zeit]] = مدّة غير قصيرة.',
    ),
    WordOrderExercise(
      sentence: 'Ein älterer Herr fragte nach dem Weg.',
      translation: 'سأل رجل متقدّم في السنّ قليلاً عن الطريق.',
      topic: 'absolute',
      explanation: '[[älterer]] بلا [[als]]: مقارنة مطلقة.',
    ),
  ],
  words: b2ComparisonsWords,
);
