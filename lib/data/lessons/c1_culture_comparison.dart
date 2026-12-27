import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_culture_comparison.dart';

const c1CultureComparison = Lesson(
  id: 'c1-45-culture-comparison',
  levelCode: 'C1',
  title: 'مقارنة الثقافات بلا أحكام',
  titleGerman: 'Interkulturelle Kommunikation',
  sections: [
    ExplanationSection(
      title: 'كيف نصف عادة؟',
      body:
          '[[In … ist es üblich, … zu …]] · [[Man … dort häufig …]] · [[Im '
          'Unterschied dazu …]]:',
      phrases: [
        Phrase(
          'In vielen Ländern ist es üblich, die Schuhe auszuziehen.',
          'في بلدان كثيرة من المعتاد أن نخلع الأحذية.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'خطر التعميم',
      body:
          'لا نقول [[die Deutschen sind …]] بل [[viele]]، [[tendenziell]]، '
          '[[meiner Erfahrung nach]]:',
      phrases: [
        Phrase(
          'Meiner Erfahrung nach kommen viele hier sehr pünktlich.',
          'حسب تجربتي يأتي كثيرون هنا في الموعد بدقّة.',
        ),
        Phrase('Das lässt sich nicht verallgemeinern.', 'لا يمكن تعميم هذا.'),
      ],
    ),
    ExplanationSection(
      title: 'مباشر أم غير مباشر؟',
      body:
          'الجملة نفسها قد تعني صراحة لطيفة هنا وفظاظة هناك. والصمت قد '
          'يعني التفكير أو الرفض أو الاحترام:',
      phrases: [
        Phrase(
          'Sein Schweigen bedeutete nicht Zustimmung, sondern Nachdenken.',
          'لم يكن صمته موافقة بل تفكيراً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نغيّر زاوية النظر',
      body: 'نسأل بدل أن نحكم: ماذا يعني هذا عندكم؟',
      phrases: [
        Phrase(
          'Darf ich fragen, was das bei euch bedeutet?',
          'هل لي أن أسأل ماذا يعني هذا عندكم؟',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Dort gilt es als höflich, ein Geschenk zuerst abzulehnen.',
      'هناك من الأدب أن نرفض الهديّة أولاً.',
    ),
    Phrase(
      'Im Unterschied dazu öffnet man hier das Geschenk sofort.',
      'خلافاً لذلك تُفتح الهديّة هنا فوراً.',
    ),
    Phrase(
      'Was mich zuerst befremdete, finde ich heute praktisch.',
      'ما استغربته في البداية أراه اليوم عملياً.',
    ),
    Phrase(
      'Tendenziell wird in der Stadt schneller gesprochen.',
      'يميل الناس في المدينة إلى الكلام بسرعة أكبر.',
    ),
    Phrase(
      'Jeder Mensch ist mehr als seine Kultur.',
      'كل إنسان أكثر من ثقافته.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'In manchen Familien ist es ___, vor dem Essen zu beten.',
      translation: 'في بعض العائلات من المعتاد أن يصلّوا قبل الأكل.',
      answer: 'üblich',
      distractors: ['übel', 'möglichst'],
      explanation: '[[es ist üblich, … zu …]] = من المعتاد.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة بلا تعميم؟',
      answer: 'Viele meiner Kollegen essen früh.',
      distractors: ['Alle Deutschen essen früh.', 'Deutsche essen immer früh.'],
      optionsAreGerman: true,
      explanation: '[[viele meiner Kollegen]] تصف تجربة محدودة.',
    ),
    FillBlankExercise(
      sentence: 'Meiner Erfahrung ___ sind viele am Anfang zurückhaltend.',
      translation: 'حسب تجربتي كثيرون متحفّظون في البداية.',
      answer: 'nach',
      distractors: ['mit', 'aus'],
      explanation:
          '[[nach]] بمعنى «حسب» تأتي هنا بعد الاسم وتطلب Dativ: [[meine '
          'Erfahrung → meiner Erfahrung nach]].',
    ),
    WordOrderExercise(
      sentence: 'Das lässt sich leider nicht verallgemeinern.',
      translation: 'للأسف لا يمكن تعميم هذا.',
      explanation: '[[lässt sich nicht]] + المصدر = لا يمكن.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Im ___ dazu trinkt man dort Tee.]] (خلافاً '
          'لذلك)',
      answer: 'Unterschied',
      explanation: 'القالب: [[im Unterschied dazu]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Bei uns ist es üblich, Gäste zur Tür ___ begleiten.',
      translation: 'من المعتاد عندنا أن نرافق الضيوف إلى الباب.',
      answer: 'zu',
      distractors: ['um', 'für'],
      topic: 'custom',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نحسّن هذه الجملة؟',
      german: 'Alle Menschen dort sind laut.',
      answer: 'Einige Leute, die ich dort traf, sprachen laut.',
      distractors: [
        'Die Menschen dort sind sehr, sehr laut.',
        'Niemand dort ist leise.',
      ],
      optionsAreGerman: true,
      topic: 'general',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا قد يعني الصمت؟',
      answer: 'معاني مختلفة حسب الثقافة والموقف',
      distractors: ['الموافقة دائماً', 'الغضب دائماً'],
      topic: 'silence',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال يغيّر زاوية النظر؟',
      answer: 'Wie wirkt das wohl auf die anderen?',
      distractors: ['Warum sind die so komisch?', 'Wer hat recht?'],
      optionsAreGerman: true,
      topic: 'perspective',
    ),
    WordOrderExercise(
      sentence: 'Dort ist es unüblich, laut zu telefonieren.',
      translation: 'من غير المعتاد هناك أن نتكلّم في الهاتف بصوت عالٍ.',
      topic: 'custom',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Es ist üblich, pünktlich zu kommen.',
      distractors: [
        'Es ist üblich, pünktlich kommen.',
        'Es ist üblich pünktlich gekommen.',
      ],
      optionsAreGerman: true,
      topic: 'custom',
      explanation: 'بعد [[üblich]] يأتي [[zu]] + المصدر.',
    ),
    FillBlankExercise(
      sentence: 'Dort ___ es als unhöflich, mit dem Finger zu zeigen.',
      translation: 'يُعتبر هناك من قلّة الأدب أن نشير بالإصبع.',
      answer: 'gilt',
      distractors: ['gibt', 'geht'],
      topic: 'custom',
      explanation: '[[es gilt als]] = يُعتبر.',
    ),
    FillBlankExercise(
      sentence:
          'Hier gibt man sich die Hand. Im ___ dazu verbeugt man sich dort.',
      translation: 'هنا يتصافح الناس. خلافاً لذلك ينحنون هناك.',
      answer: 'Unterschied',
      distractors: ['Vergleich', 'Abstand'],
      topic: 'custom',
      explanation: '[[im Unterschied dazu]] = خلافاً لذلك.',
    ),
    WordOrderExercise(
      sentence: 'In manchen Ländern isst man spät zu Abend.',
      translation: 'في بعض البلدان يتعشّى الناس متأخّرين.',
      topic: 'custom',
      explanation: '[[in manchen Ländern]]: بلا تعميم.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة تخفّف التعميم؟',
      answer: 'tendenziell',
      distractors: ['immer', 'ausnahmslos'],
      optionsAreGerman: true,
      topic: 'general',
      explanation: '[[tendenziell]] = يميل إلى.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تصف تجربة محدودة؟',
      answer: 'Viele meiner Freunde frühstücken nicht.',
      distractors: [
        'Niemand hier frühstückt.',
        'Die Leute hier frühstücken nie.',
      ],
      optionsAreGerman: true,
      topic: 'general',
      explanation: '[[viele meiner Freunde]]: لا نعمّم على الجميع.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Meiner ___ nach sind die Leute hier '
          'hilfsbereit.]] (تجربة)',
      answer: 'Erfahrung',
      topic: 'general',
      explanation: 'نقول من أين جاء رأينا.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا التعميم خطر؟',
      answer: 'يخفي الفروق بين الأفراد',
      distractors: ['لأنّه طويل', 'لأنّه مسموح في المزاح فقط'],
      topic: 'general',
      explanation: 'كل إنسان أكثر من ثقافته.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُفهم هذه الجملة؟',
      german: '„Das ist falsch.“',
      answer: 'صراحة هنا، وفظاظة هناك',
      distractors: ['مدح في كل مكان', 'شتيمة في كل مكان'],
      topic: 'silence',
      explanation: 'المباشرة تختلف من مكان إلى آخر.',
    ),
    FillBlankExercise(
      sentence:
          'Er sagte nichts. Sein Schweigen war kein Ja, ___ ein höfliches '
          'Nein.',
      translation: 'لم يقل شيئاً. لم يكن صمته نعم بل لا مهذّبة.',
      answer: 'sondern',
      distractors: ['aber', 'oder'],
      topic: 'silence',
      explanation: 'بعد النفي: [[sondern]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نتأكّد من معنى الصمت؟',
      answer: 'نسأل بلطف',
      distractors: ['نعتبره موافقة', 'نغادر فوراً'],
      topic: 'silence',
      explanation: 'السؤال أفضل من التخمين.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني غالباً في ثقافة غير مباشرة؟',
      german: '„Das ist vielleicht ein bisschen schwierig.“',
      answer: 'لا',
      distractors: ['نعم بكل سرور', 'غداً في الثامنة'],
      topic: 'silence',
      explanation: 'رفض مهذّب بلا كلمة [[nein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تغيّر زاوية النظر؟',
      answer: 'Aus ihrer Sicht war ich unhöflich.',
      distractors: ['Sie war einfach unhöflich.', 'Ich habe immer recht.'],
      optionsAreGerman: true,
      topic: 'perspective',
      explanation: 'نرى الموقف بعيني الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Versuch mal, die Sache mit ihren ___ zu sehen.',
      translation: 'حاول أن ترى الأمر بعينيها.',
      answer: 'Augen',
      distractors: ['Händen', 'Ohren'],
      topic: 'perspective',
      explanation: '[[mit anderen Augen sehen]] = من زاوية أخرى.',
    ),
    WordOrderExercise(
      sentence: 'Darf ich fragen, was das bedeutet?',
      translation: 'هل لي أن أسأل ماذا يعني هذا؟',
      topic: 'perspective',
      explanation: 'نسأل بدل أن نحكم.',
    ),
  ],
  words: c1CultureComparisonWords,
);
