import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_concessive_conditional.dart';

const b2ConcessiveConditional = Lesson(
  id: 'b2-44-concessive-conditional',
  levelCode: 'B2',
  title: 'حتى لو ومهما: selbst wenn و wie … auch',
  titleGerman: 'Irrelevanzsätze',
  sections: [
    ExplanationSection(
      title: 'selbst wenn و auch wenn = حتى لو',
      body: 'الشرط لا يغيّر النتيجة. الفعل في الآخر:',
      phrases: [
        Phrase(
          'Selbst wenn es regnet, gehe ich laufen.',
          'أذهب للركض حتى لو نزل المطر.',
        ),
        Phrase(
          'Ich mache weiter, auch wenn es schwer ist.',
          'أواصل حتى لو كان الأمر صعباً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'selbst wenn أم obwohl؟',
      body: '[[obwohl]]: الشيء حقيقي. [[selbst wenn]]: الشيء ممكن أو متخيَّل:',
      phrases: [
        Phrase(
          'Obwohl es regnet, gehe ich.',
          'أذهب رغم نزول المطر. (المطر ينزل الآن)',
        ),
        Phrase(
          'Selbst wenn es regnen würde, ginge ich.',
          'سأذهب حتى لو نزل المطر. (تخيّل)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'مهما: أداة استفهام + auch (immer)',
      body:
          '[[wie … auch]] · [[was … auch]] · [[wer … auch]] · [[wo … '
          'auch]]، والفعل في الآخر:',
      phrases: [
        Phrase(
          'Was du auch sagst, ich glaube dir nicht.',
          'مهما قلت لا أصدّقك.',
        ),
        Phrase(
          'Wo er auch ist, er ruft mich jeden Tag an.',
          'أينما كان يتّصل بي كل يوم.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ترتيب الجملة الرئيسية',
      body:
          'بعد «مهما» و[[egal, ob]] يبقى ترتيب الجملة الرئيسية عادياً: '
          'الفاعل ثم الفعل. أمّا بعد [[selbst wenn]] فيأتي الفعل مباشرة '
          'غالباً:',
      phrases: [
        Phrase(
          'Wie teuer es auch ist, ich kaufe es.',
          'سأشتريه مهما كان غالياً.',
        ),
        Phrase(
          'Egal, ob es klappt oder nicht, wir versuchen es.',
          'سنحاول سواء نجح الأمر أم لا.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Auch wenn du müde bist, musst du noch lernen.',
      'عليك أن تدرس حتى لو كنت متعباً.',
    ),
    Phrase(
      'Wer auch immer anruft, ich bin nicht da.',
      'أيّاً كان المتّصل، أنا غير موجود.',
    ),
    Phrase(
      'Wie sehr er sich auch bemühte, es gelang ihm nicht.',
      'لم ينجح مهما بذل من جهد.',
    ),
    Phrase(
      'Selbst wenn wir verlieren, geben wir nicht auf.',
      'لن نستسلم حتى لو خسرنا.',
    ),
    Phrase('Egal, was passiert, ich helfe dir.', 'سأساعدك مهما حدث.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ er sich entschuldigt, bleibe ich böse.',
      translation: 'سأبقى غاضباً حتى لو اعتذر.',
      answer: 'Selbst wenn',
      distractors: ['Weil', 'Damit'],
      explanation: 'الشرط لا يغيّر النتيجة: [[selbst wenn]].',
    ),
    FillBlankExercise(
      sentence: 'Wie schwer es ___ ist, ich schaffe das.',
      translation: 'سأنجح مهما كان الأمر صعباً.',
      answer: 'auch',
      distractors: ['noch nicht', 'sondern'],
      explanation: '«مهما»: [[wie … auch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Was er auch tut, sie ist unzufrieden.',
      distractors: [
        'Was er auch tut, ist sie unzufrieden.',
        'Was auch tut er, sie ist unzufrieden.',
      ],
      optionsAreGerman: true,
      explanation: 'بعد «مهما» يبقى ترتيب الجملة الرئيسية عادياً.',
    ),
    WordOrderExercise(
      sentence: 'Auch wenn es kalt ist, gehen wir raus.',
      translation: 'نخرج حتى لو كان الجوّ بارداً.',
      explanation: 'بعد جملة [[auch wenn]] يأتي الفعل [[gehen]] مباشرة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[___, ob du kommst oder nicht, ich gehe '
          'hin.]] (سواء)',
      answer: 'Egal',
      explanation: 'التعبير: [[egal, ob … oder nicht]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ich komme, ___ ich nur kurz bleiben kann.',
      translation: 'سآتي حتى لو لم أستطع البقاء إلا قليلاً.',
      answer: 'auch wenn',
      distractors: ['damit', 'bevor'],
      topic: 'wenn',
    ),
    MultipleChoiceExercise(
      prompt: 'المطر ينزل الآن حقّاً. أي كلمة مناسبة؟',
      german: '___ es gerade regnet, spielen sie draußen.',
      answer: 'Obwohl',
      distractors: ['Falls', 'Ob'],
      optionsAreGerman: true,
      topic: 'real',
    ),
    FillBlankExercise(
      sentence: 'Wo du ___ bist, ich finde dich.',
      translation: 'سأجدك أينما كنت.',
      answer: 'auch',
      distractors: ['aber', 'noch nicht'],
      topic: 'auch',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wie laut es auch ist, er schläft.',
      distractors: [
        'Wie laut es auch ist, schläft er.',
        'Wie laut ist es auch, er schläft.',
      ],
      optionsAreGerman: true,
      topic: 'order',
    ),
    WordOrderExercise(
      sentence: 'Selbst wenn wir verlieren, feiern wir.',
      translation: 'نحتفل حتى لو خسرنا.',
      topic: 'wenn',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: '___ ich Millionär wäre, würde ich weiterarbeiten.',
      translation: 'سأواصل العمل حتى لو كنت مليونيراً.',
      answer: 'Selbst wenn',
      distractors: ['Nachdem', 'Damit'],
      topic: 'wenn',
      explanation: 'شرط متخيَّل لا يغيّر النتيجة: [[selbst wenn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Selbst wenn es teuer ist, kaufe ich es.',
      answer: 'Auch wenn es teuer ist, kaufe ich es.',
      distractors: [
        'Weil es teuer ist, kaufe ich es.',
        'Nur wenn es teuer ist, kaufe ich es.',
      ],
      optionsAreGerman: true,
      topic: 'wenn',
      explanation: 'المعنى نفسه: [[selbst wenn]] = [[auch wenn]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Selbst ___ du recht hast, sag jetzt '
          'nichts.]]',
      answer: 'wenn',
      topic: 'wenn',
      explanation: 'التعبير: [[selbst wenn]].',
    ),
    WordOrderExercise(
      sentence: 'Ich helfe dir, auch wenn ich müde bin.',
      translation: 'أساعدك حتى لو كنت متعباً.',
      topic: 'wenn',
      explanation: 'الجملة الرئيسية، ثم [[auch wenn]] والفعل في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق؟ أي جملة تعني أنّه مريض حقّاً؟',
      answer: 'Obwohl er krank ist, arbeitet er.',
      distractors: [
        'Selbst wenn er krank wäre, würde er arbeiten.',
        'Falls er krank ist, arbeitet er nicht.',
      ],
      optionsAreGerman: true,
      topic: 'real',
      explanation: '[[obwohl]] مع شيء حقيقي.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة فيها شيء متخيَّل؟',
      answer: 'Selbst wenn ich Zeit hätte, käme ich nicht.',
      distractors: [
        'Obwohl ich Zeit habe, komme ich nicht.',
        'Weil ich keine Zeit habe, komme ich nicht.',
      ],
      optionsAreGerman: true,
      topic: 'real',
      explanation: '[[hätte]] و[[käme]]: Konjunktiv II للتخيّل.',
    ),
    FillBlankExercise(
      sentence: 'Er hat den Test nicht bestanden, ___ er viel gelernt hat.',
      translation: 'لم ينجح في الاختبار رغم أنّه درس كثيراً.',
      answer: 'obwohl',
      distractors: ['falls', 'damit'],
      topic: 'real',
      explanation: 'درس حقّاً: [[obwohl]].',
    ),
    FillBlankExercise(
      sentence: 'Wer ___ immer das getan hat, er muss sich entschuldigen.',
      translation: 'أيّاً كان من فعل ذلك، عليه أن يعتذر.',
      answer: 'auch',
      distractors: ['noch', 'doch nicht'],
      topic: 'auch',
      explanation: 'التعبير: [[wer auch immer]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Was auch passiert, ich bleibe bei dir.',
      answer: 'Ich bleibe auf jeden Fall.',
      distractors: [
        'Ich bleibe nur, wenn nichts passiert.',
        'Ich bleibe nicht.',
      ],
      optionsAreGerman: true,
      topic: 'auch',
      explanation: '«مهما حدث»: النتيجة لا تتغيّر.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Wie lange es ___ dauert, wir warten.]]',
      answer: 'auch',
      topic: 'auch',
      explanation: '«مهما طال الأمر»: [[wie lange … auch]].',
    ),
    WordOrderExercise(
      sentence: 'Was du auch kochst, es schmeckt mir.',
      translation: 'كل ما تطبخه يعجبني مهما كان.',
      topic: 'auch',
      explanation: '[[was]] ثم الفاعل ثم [[auch]]، والفعل في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Egal, wie spät es ist, ruf mich an!',
      distractors: [
        'Egal, wie spät ist es, ruf mich an!',
        'Egal, es ist wie spät, ruf mich an!',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation: 'بعد [[egal, wie]] الفعل في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Egal, was er sagt, ___ ihm nicht.',
      translation: 'مهما قال لا أصدّقه.',
      answer: 'ich glaube',
      distractors: ['glaube ich', 'ich glauben'],
      topic: 'order',
      explanation: 'بعد [[egal]] يبقى الترتيب عادياً: الفاعل ثم الفعل.',
    ),
    FillBlankExercise(
      sentence: 'Selbst wenn es schneit, ___ mit dem Rad.',
      translation: 'يركب الدراجة حتى لو نزل الثلج.',
      answer: 'fährt er',
      distractors: ['er fahren', 'fahren er'],
      topic: 'order',
      explanation: 'بعد جملة [[selbst wenn]] يأتي الفعل أولاً: [[fährt er]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wie müde ich auch bin, ich lese jeden Abend.',
      distractors: [
        'Wie müde ich auch bin, lese ich jeden Abend.',
        'Wie müde bin ich auch, ich lese jeden Abend.',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation:
          'الفعل [[bin]] في الآخر، ثم الجملة الرئيسية بترتيبها العادي.',
    ),
  ],
  words: b2ConcessiveConditionalWords,
);
