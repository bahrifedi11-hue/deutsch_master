import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_konjunktiv_two_polite.dart';

const c1KonjunktivTwoPolite = Lesson(
  id: 'c1-07-konjunktiv-two-polite',
  levelCode: 'C1',
  title: 'الكلام الدبلوماسي بـKonjunktiv II',
  titleGerman: 'Höfliche Distanz',
  sections: [
    ExplanationSection(
      title: 'نخفّف الرأي',
      body: 'بدل حكم مباشر نستعمل [[würde]] أو [[hätte]] أو [[dürfte]]:',
      phrases: [
        Phrase(
          'Ich würde meinen, dass wir mehr Zeit brauchen.',
          'أرى أنّنا نحتاج إلى وقت أكثر.',
        ),
        Phrase('Ich hätte da einen Einwand.', 'عندي هنا اعتراض، لو سمحتم.'),
        Phrase('Das dürfte schwierig werden.', 'الأغلب أنّ هذا سيكون صعباً.'),
      ],
    ),
    ExplanationSection(
      title: 'أسئلة لطيفة',
      body:
          '[[Wäre es denkbar, dass …?]] · [[Könnten Sie sich vorstellen, … '
          'zu …?]] · [[Dürfte ich …?]]',
      phrases: [
        Phrase(
          'Wäre es denkbar, dass wir den Termin verschieben?',
          'هل من الممكن أن نؤجّل الموعد؟',
        ),
        Phrase(
          'Könnten Sie sich vorstellen, das Projekt zu leiten?',
          'هل يمكنكم تصوّر أن تديروا المشروع؟',
        ),
      ],
    ),
    ExplanationSection(
      title: 'عند الانتهاء من شيء',
      body:
          '[[Das hätten wir (geschafft)!]] الشيء حدث فعلاً، والصيغة تعبّر '
          'عن الارتياح:',
      phrases: [Phrase('So, das hätten wir!', 'حسناً، انتهينا من هذا!')],
    ),
    ExplanationSection(
      title: 'لا، ولكن بلطف',
      body:
          'لا نقول [[Nein, das ist falsch]]، بل [[Da wäre ich vorsichtig]] '
          'أو [[Das sehe ich etwas anders]]:',
      phrases: [
        Phrase(
          'Da wäre ich an Ihrer Stelle vorsichtig.',
          'لو كنت مكانكم لكنت حذراً في هذا.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Ich würde vorschlagen, dass wir eine Pause machen.',
      'أقترح أن نأخذ استراحة.',
    ),
    Phrase(
      'Wir hätten gern noch einige Informationen.',
      'نودّ الحصول على بعض المعلومات الأخرى.',
    ),
    Phrase(
      'Es wäre schön, wenn beide Seiten miteinander sprächen.',
      'سيكون جميلاً لو تكلّم الطرفان معاً.',
    ),
    Phrase(
      'Das dürfte den Partnern nicht gefallen.',
      'الأغلب أنّ هذا لن يعجب الشركاء.',
    ),
    Phrase('Dürfte ich kurz unterbrechen?', 'هل تسمحون لي بمقاطعة قصيرة؟'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich ___ sagen, dass der Preis zu hoch ist.',
      translation: 'أقول، لو سمحتم، إنّ السعر أعلى من اللازم.',
      answer: 'würde',
      distractors: ['werde', 'wurde'],
      explanation: 'تخفيف الرأي: [[ich würde sagen]].',
    ),
    FillBlankExercise(
      sentence: '___ es denkbar, dass Sie uns morgen antworten?',
      translation: 'هل من الممكن أن تجيبونا غداً؟',
      answer: 'Wäre',
      distractors: ['Hätte', 'Würde'],
      explanation: 'السؤال اللطيف: [[Wäre es denkbar, dass …?]] مع [[sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ ردّ أكثر دبلوماسية في مفاوضات؟',
      answer: 'Das sehe ich etwas anders.',
      distractors: ['Das ist Unsinn.', 'Sie haben keine Ahnung.'],
      optionsAreGerman: true,
      explanation: 'نرفض الفكرة بلا هجوم على الشخص.',
    ),
    WordOrderExercise(
      sentence: 'Ich hätte da noch eine Frage.',
      translation: 'عندي سؤال آخر، لو سمحتم.',
      explanation: '[[hätte]] تخفّف [[habe]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل [[haben]] في Konjunktiv II: [[So, das ___ wir '
          'geschafft!]]',
      answer: 'hätten',
      explanation: 'بعد الانتهاء من عمل: [[Das hätten wir geschafft!]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das ___ nicht einfach werden.',
      translation: 'الأغلب أنّ هذا لن يكون سهلاً.',
      answer: 'dürfte',
      distractors: ['hätte', 'durfte'],
      topic: 'soften',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال ألطف في رسالة رسمية؟',
      answer: 'Wäre es möglich, das Treffen zu verschieben?',
      distractors: [
        'Verschieben Sie das Treffen!',
        'Warum verschieben Sie das Treffen nicht?',
      ],
      optionsAreGerman: true,
      topic: 'question',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نقول [[Das hätten wir!]]؟',
      answer: 'بعد الانتهاء من عمل',
      distractors: ['قبل بداية عمل', 'عندما نفقد شيئاً'],
      topic: 'done',
    ),
    FillBlankExercise(
      sentence: 'Da ___ ich an Ihrer Stelle vorsichtig.',
      translation: 'لو كنت مكانكم لكنت حذراً.',
      answer: 'wäre',
      distractors: ['hätte', 'würde'],
      topic: 'object',
    ),
    WordOrderExercise(
      sentence: 'Ich würde gern etwas dazu sagen.',
      alsoCorrect: [
        'Ich würde gern dazu etwas sagen.',
        'Ich würde dazu gern etwas sagen.',
      ],
      translation: 'أودّ أن أقول شيئاً في هذا الشأن.',
      topic: 'soften',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ich ___ einen kleinen Vorschlag.',
      translation: 'عندي اقتراح صغير، لو سمحتم.',
      answer: 'hätte',
      distractors: ['wäre', 'würde'],
      topic: 'soften',
      explanation: '[[einen Vorschlag haben]] بأسلوب لطيف: [[hätte]].',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل: [[Ich ___ meinen, dass das reicht.]] (تخفيف الرأي)',
      answer: 'würde',
      topic: 'soften',
      explanation: '[[würde]] + المصدر [[meinen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Das dürfte stimmen.',
      answer: 'هذا صحيح على الأغلب',
      distractors: ['هذا مسموح به', 'هذا خاطئ'],
      topic: 'soften',
      explanation: '[[dürfte]] تعطي احتمالاً كبيراً، لا إذناً.',
    ),
    FillBlankExercise(
      sentence: '___ ich Sie kurz etwas fragen?',
      translation: 'هل تسمحون لي بسؤال قصير؟',
      answer: 'Dürfte',
      distractors: ['Wäre', 'Hätte'],
      topic: 'question',
      explanation: 'طلب إذن بلطف: [[Dürfte ich …?]] مع المصدر.',
    ),
    FillBlankExercise(
      sentence: 'Könnten Sie sich ___, bei uns zu arbeiten?',
      translation: 'هل يمكنكم تصوّر العمل عندنا؟',
      answer: 'vorstellen',
      distractors: ['vorgestellt', 'vorzustellen'],
      topic: 'question',
      explanation: 'بعد [[könnten]] المصدر بلا [[zu]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال هو الأكثر لطفاً؟',
      answer: 'Wäre es denkbar, dass Sie uns helfen?',
      distractors: ['Helfen Sie uns jetzt?', 'Sie helfen uns, oder?'],
      optionsAreGerman: true,
      topic: 'question',
      explanation: '[[Wäre es denkbar, dass …?]] تترك للآخر حرّية الرفض.',
    ),
    WordOrderExercise(
      sentence: 'Wäre es denkbar, dass wir tauschen?',
      translation: 'هل من الممكن أن نتبادل؟',
      topic: 'question',
      explanation: 'جملة [[dass]]: الفعل [[tauschen]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Das hätten wir geschafft!',
      answer: 'نجحنا وانتهينا',
      distractors: ['لم ننجح', 'كنّا سننجح لو حاولنا'],
      topic: 'done',
      explanation: 'مع هذه النبرة الشيء حدث فعلاً.',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل: [[Fertig! Das ___ wir!]]',
      answer: 'hätten',
      topic: 'done',
      explanation: 'العبارة: [[Das hätten wir!]]',
    ),
    MultipleChoiceExercise(
      prompt: 'في أيّ موقف تناسب هذه الجملة؟',
      german: 'So, das hätten wir. Was kommt als Nächstes?',
      answer: 'انتهينا من نقطة في الاجتماع',
      distractors: ['لم يبدأ الاجتماع بعد', 'أُلغي الاجتماع'],
      topic: 'done',
      explanation: 'نغلق نقطة وننتقل إلى التالية.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة ترفض بلطف؟',
      answer: 'Da bin ich nicht ganz Ihrer Meinung.',
      distractors: ['Das ist völlig falsch!', 'Sie irren sich immer.'],
      optionsAreGerman: true,
      topic: 'object',
      explanation: '[[nicht ganz]] تخفّف الرفض.',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ da eine andere Idee.',
      translation: 'عندي هنا فكرة أخرى، لو سمحتم.',
      answer: 'hätte',
      distractors: ['wäre', 'dürfte'],
      topic: 'object',
      explanation: 'نقابل الفكرة بفكرة: [[ich hätte da …]]',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل [[sein]]: [[Es ___ besser, noch einmal zu '
          'verhandeln.]]',
      answer: 'wäre',
      topic: 'object',
      explanation: '[[es wäre besser]] اقتراح لا أمر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الردّ الدبلوماسي على اقتراح ضعيف؟',
      answer: 'Der Vorschlag ist interessant, wirft aber Fragen auf.',
      distractors: ['Der Vorschlag ist dumm.', 'Wer hat das denn geschrieben?'],
      optionsAreGerman: true,
      topic: 'object',
      explanation: 'نذكر شيئاً إيجابياً ثم التحفّظ.',
    ),
    WordOrderExercise(
      sentence: 'Das würde ich etwas anders sehen.',
      translation: 'أنا أرى هذا بشكل مختلف قليلاً.',
      topic: 'object',
      explanation: 'رفض لطيف: [[würde … sehen]].',
    ),
  ],
  words: c1KonjunktivTwoPoliteWords,
);
