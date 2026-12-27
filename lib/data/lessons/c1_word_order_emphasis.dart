import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_word_order_emphasis.dart';

const c1WordOrderEmphasis = Lesson(
  id: 'c1-26-word-order-emphasis',
  levelCode: 'C1',
  title: 'التقديم والتأكيد في الجملة',
  titleGerman: 'Thema, Rhema und Hervorhebung',
  sections: [
    ExplanationSection(
      title: 'المكان الأول',
      body:
          'نضع في أول الجملة ما نعرفه أو ما نريد أن نؤكّده. والفعل يبقى '
          'ثانياً:',
      phrases: [
        Phrase(
          'Diesen Fehler mache ich nie wieder.',
          'هذا الخطأ لن أكرّره أبداً.',
        ),
        Phrase('Mir hat das niemand gesagt.', 'أنا لم يخبرني أحد بهذا.'),
      ],
    ),
    ExplanationSection(
      title: 'إبراز جزء واحد',
      body:
          '[[was … betrifft, …]] «أمّا بخصوص …»، و[[es ist / war …, der / '
          'die / das …]] «إنّ … هو من …»:',
      phrases: [
        Phrase(
          'Was den Preis betrifft, sind wir uns einig.',
          'أمّا بخصوص السعر فنحن متّفقون.',
        ),
        Phrase(
          'Es war meine Schwester, die angerufen hat.',
          'أختي هي من اتّصل.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المهمّ في الآخر',
      body: 'المعلوم يأتي باكراً، والجديد المهمّ في آخر وسط الجملة:',
      phrases: [
        Phrase(
          'Er hat seiner Tochter ein Pferd geschenkt.',
          'أهدى ابنته حصاناً. (الجديد: حصان)',
        ),
        Phrase(
          'Er hat das Pferd seiner Tochter geschenkt.',
          'أهدى الحصان لابنته. (الجديد: لمن)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أدوات الخطيب',
      body: 'التكرار، والسؤال البلاغي، وثلاثة أجزاء متتالية:',
      phrases: [
        Phrase(
          'Wir brauchen Mut, wir brauchen Geduld, wir brauchen einander.',
          'نحتاج إلى الشجاعة، ونحتاج إلى الصبر، ونحتاج بعضنا إلى بعض.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Genau dieses Wort habe ich gesucht.',
      'هذه الكلمة بالذات كنت أبحث عنها.',
    ),
    Phrase(
      'Was die Zukunft betrifft, bin ich optimistisch.',
      'أمّا المستقبل فأنا متفائل بشأنه.',
    ),
    Phrase(
      'Es sind die kleinen Dinge, die zählen.',
      'الأشياء الصغيرة هي المهمّة.',
    ),
    Phrase(
      'Schöner kann ein Tag nicht beginnen.',
      'لا يمكن أن يبدأ يوم بشكل أجمل.',
    ),
    Phrase('Wer von uns hat noch nie gelogen?', 'من منّا لم يكذب قطّ؟'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ die Kosten betrifft, gibt es gute Nachrichten.',
      translation: 'أمّا بخصوص التكاليف فهناك أخبار جيّدة.',
      answer: 'Was',
      distractors: ['Wer', 'Das'],
      explanation:
          '[[was]] تُدخل جملة فرعية تعلن الموضوع، والفعل [[betrifft]] في '
          'آخرها: [[was … betrifft]] = أمّا بخصوص.',
    ),
    FillBlankExercise(
      sentence: 'Es war der Nachbar, ___ die Polizei rief.',
      translation: 'الجار هو من استدعى الشرطة.',
      answer: 'der',
      distractors: ['den', 'was'],
      explanation: 'الموصول يتبع [[der Nachbar]] وهو الفاعل: [[der]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تؤكّد هذه الجملة؟',
      german: 'Morgen fahre ich nach Köln.',
      answer: 'متى أسافر',
      distractors: ['من يسافر', 'كيف أسافر'],
      explanation: 'المكان الأول للزمن: [[morgen]].',
    ),
    WordOrderExercise(
      sentence: 'Diesen Film habe ich schon gesehen.',
      translation: 'هذا الفيلم شاهدته من قبل.',
      explanation: 'المفعول في المكان الأول للتأكيد، ثم الفعل، ثم الفاعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل: [[Was mich ___, habe ich keine Fragen mehr.]] (أمّا '
          'أنا)',
      answer: 'betrifft',
      explanation: '[[was mich betrifft]] = أمّا بالنسبة إليّ.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Was das Essen ___, war alles perfekt.',
      translation: 'أمّا بخصوص الطعام فكان كل شيء رائعاً.',
      answer: 'betrifft',
      distractors: ['betreffen', 'trifft'],
      topic: 'was',
    ),
    FillBlankExercise(
      sentence: 'Es sind die Kinder, ___ am meisten leiden.',
      translation: 'الأطفال هم من يعانون أكثر.',
      answer: 'die',
      distractors: ['den', 'was'],
      topic: 'cleft',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Dich habe ich nicht gemeint.',
      distractors: [
        'Dich ich habe nicht gemeint.',
        'Dich nicht gemeint habe ich.',
      ],
      optionsAreGerman: true,
      topic: 'front',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تجيب عن السؤال «لمن أعطى الكتاب؟»؟',
      answer: 'Er hat das Buch der Lehrerin gegeben.',
      distractors: [
        'Er hat der Lehrerin das Buch gegeben.',
        'Das Buch hat er gestern gegeben.',
      ],
      optionsAreGerman: true,
      topic: 'end',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة سؤال بلاغي؟',
      answer: 'Wer will schon ewig warten? Niemand!',
      distractors: [
        'Wann fährt der letzte Bus?',
        'Wo wohnen Ihre Eltern jetzt?',
      ],
      optionsAreGerman: true,
      topic: 'rhet',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Was die Schule ___, hat sie keine Probleme.',
      translation: 'أمّا المدرسة فليس عندها فيها مشاكل.',
      answer: 'betrifft',
      distractors: ['betrifft es', 'betroffen'],
      topic: 'was',
      explanation: 'الفعل في آخر الجملة الفرعية: [[betrifft]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[___ den Termin betrifft, rufe ich Sie an.]]',
      answer: 'Was',
      topic: 'was',
      explanation: 'المعنى نفسه: [[was … betrifft]] + Akkusativ.',
    ),
    WordOrderExercise(
      sentence: 'Was mich betrifft, bin ich zufrieden.',
      translation: 'أمّا أنا فراضٍ.',
      topic: 'was',
      explanation: 'الجملة الفرعية أولاً، ثم الفعل [[bin]].',
    ),
    FillBlankExercise(
      sentence: 'Es ist der Ton, ___ mich stört.',
      translation: 'النبرة هي ما يزعجني.',
      answer: 'der',
      distractors: ['den', 'was'],
      topic: 'cleft',
      explanation: 'الموصول فاعل ويتبع [[der Ton]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[___ war mein Vater, der das Haus gebaut '
          'hat.]]',
      answer: 'Es',
      topic: 'cleft',
      explanation: 'الإبراز: [[es war …, der …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تؤكّد الجملة؟',
      german: 'Es war Tom, der die Tür öffnete.',
      answer: 'توم لا غيره',
      distractors: ['الباب لا غيره', 'متى فُتح الباب'],
      topic: 'cleft',
      explanation: '[[es war …, der]] تبرز الشخص.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Diesen Brief schreibe ich selbst.',
      distractors: [
        'Diesen Brief ich schreibe selbst.',
        'Dieser Brief schreibe ich selbst.',
      ],
      optionsAreGerman: true,
      topic: 'front',
      explanation: 'المفعول المقدّم يبقى في Akkusativ والفعل ثانٍ.',
    ),
    FillBlankExercise(
      sentence: '___ hat er nichts gesagt, nur seinem Bruder.',
      translation: 'لي أنا لم يقل شيئاً، بل لأخيه فقط.',
      answer: 'Mir',
      distractors: ['Mich', 'Ich'],
      topic: 'front',
      explanation: '[[sagen]] مع Dativ: [[mir]] في أول الجملة للتأكيد.',
    ),
    WordOrderExercise(
      sentence: 'Diese Stadt werde ich nie vergessen.',
      translation: 'هذه المدينة لن أنساها أبداً.',
      topic: 'front',
      explanation: 'المفعول أولاً، ثم [[werde]]، ثم الفاعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جزء هو الجديد المهمّ؟',
      german: 'Sie hat ihrem Mann eine Uhr gekauft.',
      answer: 'eine Uhr',
      distractors: ['ihrem Mann', 'Sie'],
      optionsAreGerman: true,
      topic: 'end',
      explanation: 'الجديد في آخر وسط الجملة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تجيب عن السؤال «ماذا أعطى أمّه؟»؟',
      answer: 'Er gab seiner Mutter eine Rose.',
      distractors: ['Er gab die Rose seiner Mutter.', 'Seine Mutter gab er.'],
      optionsAreGerman: true,
      topic: 'end',
      explanation: 'الجديد [[eine Rose]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأداة البلاغية هنا؟',
      german: 'Wer möchte nicht glücklich sein?',
      answer: 'سؤال بلاغي لا ينتظر جواباً',
      distractors: ['سؤال للحصول على معلومة', 'أمر'],
      topic: 'rhet',
      explanation: 'الجواب معروف: الجميع يريد.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأداة البلاغية هنا؟',
      german: 'Kein Brot, kein Licht, keine Hoffnung.',
      answer: 'ثلاثة أجزاء مع تكرار',
      distractors: ['سؤال بلاغي', 'مقارنة'],
      topic: 'rhet',
      explanation: 'التكرار يقوّي الأثر.',
    ),
    FillBlankExercise(
      sentence: 'Mehr Lohn, mehr Zeit, ___ Respekt: Das fordern wir!',
      translation: 'أجر أكثر، ووقت أكثر، واحترام أكثر: هذا ما نطالب به!',
      answer: 'mehr',
      distractors: ['viel', 'sehr'],
      topic: 'rhet',
      explanation: 'نكرّر الكلمة نفسها ثلاث مرّات.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة سؤال بلاغي؟',
      answer: 'Wollen wir wirklich so weiterleben? Nein!',
      distractors: [
        'Um wie viel Uhr beginnt der Kurs?',
        'Wo haben Sie den Schlüssel gelassen?',
      ],
      optionsAreGerman: true,
      topic: 'rhet',
      explanation: 'الخطيب يجيب بنفسه ولا ينتظر جواباً.',
    ),
  ],
  words: c1WordOrderEmphasisWords,
);
