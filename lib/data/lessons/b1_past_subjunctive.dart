import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_past_subjunctive.dart';

const b1PastSubjunctive = Lesson(
  id: 'b1-34-past-subjunctive',
  levelCode: 'B1',
  title: 'قرارات وندم: لو أنّني فعلت …',
  titleGerman: 'Konjunktiv II der Vergangenheit',
  sections: [
    ExplanationSection(
      title: 'الشكل',
      body:
          'نتخيّل أنّ الماضي كان مختلفاً. نستعمل [[hätte]] أو [[wäre]] + '
          'Partizip II.\n'
          'نختار [[hätte]] أو [[wäre]] بنفس قاعدة Perfekt: [[ich habe '
          'gekauft → ich hätte gekauft]]، [[ich bin gekommen → ich wäre '
          'gekommen]].',
      phrases: [
        Phrase(
          'Ich hätte das Haus gekauft.',
          'كنت سأشتري البيت. (لكنّني لم أشترِه)',
        ),
        Phrase('Ich wäre früher gekommen.', 'كنت سآتي أبكر. (لكنّني لم آتِ)'),
      ],
    ),
    ExplanationSection(
      title: 'الشرط في الماضي',
      body:
          'Konjunktiv II في الجزأين.\n'
          'لا نستعمل [[würde]] هنا.',
      phrases: [
        Phrase(
          'Wenn ich gelernt hätte, hätte ich die Prüfung bestanden.',
          'لو درست لنجحت في الامتحان.',
        ),
        Phrase(
          'Wenn er langsamer gefahren wäre, wäre nichts passiert.',
          'لو قاد أبطأ لما حدث شيء.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الندم',
      body: 'للندم نقول [[hätte … sollen]]. يأتي المصدران في الآخر:',
      phrases: [
        Phrase('Ich hätte mehr lernen sollen.', 'كان ينبغي أن أدرس أكثر.'),
        Phrase('Du hättest mich anrufen können.', 'كان بإمكانك أن تتّصل بي.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Wenn ich früher aufgestanden wäre, hätte ich den Bus nicht '
          'verpasst.',
      'لو استيقظت أبكر لما فاتتني الحافلة.',
    ),
    Phrase(
      'Ohne deine Hilfe hätte ich das nicht geschafft.',
      'لولا مساعدتك لما نجحت في ذلك.',
    ),
    Phrase(
      'Ich hätte dir gern geholfen, aber ich war krank.',
      'كنت سأساعدك بكلّ سرور، لكنّني كنت مريضاً.',
    ),
    Phrase('Wir hätten früher losfahren sollen.', 'كان ينبغي أن ننطلق أبكر.'),
    Phrase('Wäre ich nur zu Hause geblieben!', 'ليتني بقيت في البيت!'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wenn ich das gewusst ___, wäre ich nicht gekommen.',
      translation: 'لو علمت ذلك لما جئت.',
      answer: 'hätte',
      distractors: ['wäre', 'würde'],
      explanation: '[[wissen]] مع [[haben]] في Perfekt: [[gewusst hätte]].',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ gern länger geblieben, aber es war spät.',
      translation: 'كنّا نودّ البقاء أطول، لكنّ الوقت كان متأخّراً.',
      answer: 'wären',
      distractors: ['hätten', 'würden'],
      explanation: '[[bleiben]] مع [[sein]]: [[wären geblieben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعبّر عن ندم؟',
      answer: 'Ich hätte mehr lernen sollen.',
      distractors: ['Ich soll mehr lernen.', 'Ich habe viel gelernt.'],
      optionsAreGerman: true,
      explanation: 'الندم على الماضي: [[hätte]] + مصدر + [[sollen]].',
    ),
    WordOrderExercise(
      sentence: 'Wenn er gefragt hätte, hätte ich geholfen.',
      translation: 'لو سأل لساعدته.',
      explanation:
          '[[gefragt hätte]] في آخر الجزء الأوّل، ثمّ [[hätte]] مباشرة بعد '
          'الفاصلة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Du hättest mir die Wahrheit sagen ___.]] (كان ينبغي)',
      answer: 'sollen',
      explanation: 'للندم أو اللوم: [[hättest … sagen sollen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ohne den Stau ___ wir pünktlich angekommen.',
      translation: 'لولا الازدحام لوصلنا في الموعد.',
      answer: 'wären',
      distractors: ['hätten', 'würden'],
      topic: 'haette-waere',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ dich angerufen, aber mein Akku war leer.',
      translation: 'كنت سأتّصل بك، لكنّ بطاريتي كانت فارغة.',
      answer: 'hätte',
      distractors: ['wäre', 'habe'],
      topic: 'haette-waere',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wenn sie Zeit gehabt hätte, wäre sie gekommen.',
      distractors: [
        'Wenn sie Zeit gehabt hätte, hätte sie gekommen.',
        'Wenn sie hätte Zeit gehabt, wäre sie gekommen.',
      ],
      optionsAreGerman: true,
      topic: 'condition',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wir hätten ein Taxi ___.]] (كان ينبغي أن نأخذ)',
      answer: 'nehmen sollen',
      distractors: ['sollen nehmen', 'genommen sollen'],
      optionsAreGerman: true,
      topic: 'modal',
    ),
    WordOrderExercise(
      sentence: 'Du hättest die Jacke nicht kaufen sollen.',
      translation: 'ما كان ينبغي أن تشتري السترة.',
      topic: 'modal',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Fast ___ ich den Zug verpasst!',
      translation: 'كاد القطار يفوتني!',
      answer: 'hätte',
      distractors: ['wäre', 'würde'],
      topic: 'haette-waere',
      explanation: '[[verpassen]] مع [[haben]]: [[hätte verpasst]].',
    ),
    FillBlankExercise(
      sentence: 'Beinahe ___ das Kind gefallen.',
      translation: 'كاد الطفل يسقط.',
      answer: 'wäre',
      distractors: ['hätte', 'würde'],
      topic: 'haette-waere',
      explanation: '[[fallen]] مع [[sein]]: [[wäre gefallen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[An deinem Geburtstag ___ ich gern dabei gewesen.]]',
      answer: 'wäre',
      topic: 'haette-waere',
      explanation: '[[sein]] في Perfekt مع [[sein]]: [[wäre gewesen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er wäre gern Arzt geworden.',
      distractors: [
        'Er hätte gern Arzt geworden.',
        'Er würde gern Arzt geworden.',
      ],
      optionsAreGerman: true,
      topic: 'haette-waere',
      explanation: '[[werden]] مع [[sein]]: [[wäre geworden]].',
    ),
    WordOrderExercise(
      sentence: 'Ich hätte das Geld niemals genommen.',
      translation: 'ما كنت لآخذ المال أبداً.',
      topic: 'haette-waere',
      explanation: '[[hätte]] في المكان الثاني، و[[genommen]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Wenn es nicht geregnet ___, hätten wir gegrillt.',
      translation: 'لو لم تمطر لشوينا.',
      answer: 'hätte',
      distractors: ['wäre', 'hat'],
      topic: 'condition',
      explanation: '[[regnen]] مع [[haben]]: [[geregnet hätte]].',
    ),
    FillBlankExercise(
      sentence: 'Wenn du mitgekommen ___, hättest du viel gelacht.',
      translation: 'لو جئت معنا لضحكت كثيراً.',
      answer: 'wärst',
      distractors: ['hättest', 'bist'],
      topic: 'condition',
      explanation: '[[mitkommen]] مع [[sein]]: [[mitgekommen wärst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا حدث في الواقع؟',
      german: 'Wenn sie den Brief gelesen hätte, hätte sie geantwortet.',
      answer: 'لم تقرأ الرسالة ولم تجب.',
      distractors: ['قرأت الرسالة وأجابت.', 'قرأت الرسالة ولم تجب.'],
      topic: 'condition',
      explanation: 'نتخيّل عكس ما حدث في الماضي.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Wenn ich mehr Geld gehabt ___, hätte ich das Rad '
          'gekauft.]]',
      answer: 'hätte',
      topic: 'condition',
      explanation: '[[haben]] في الماضي المتخيَّل: [[gehabt hätte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة عن الماضي؟',
      answer: 'Wenn ich das gesehen hätte, hätte ich gelacht.',
      distractors: [
        'Wenn ich das sehen würde, würde ich lachen.',
        'Wenn ich das sehe, lache ich.',
      ],
      optionsAreGerman: true,
      topic: 'condition',
      explanation: '[[hätte]] + Partizip II للماضي.',
    ),
    FillBlankExercise(
      sentence: 'Ich hätte den Mantel mitnehmen ___.',
      translation: 'كان ينبغي أن آخذ المعطف معي.',
      answer: 'sollen',
      distractors: ['gesollt', 'soll'],
      topic: 'modal',
      explanation: 'مع فعل مساعد يأتي مصدران في الآخر: [[mitnehmen sollen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يقول المتكلّم؟',
      german: 'Du hättest anrufen können.',
      answer: 'Du hast nicht angerufen.',
      distractors: ['Du hast angerufen.', 'Du wirst anrufen.'],
      optionsAreGerman: true,
      topic: 'modal',
      explanation: 'كان الاتّصال ممكناً ولم يحدث.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir hätten früher fragen ___.]] (كان بإمكاننا)',
      answer: 'können',
      topic: 'modal',
      explanation:
          'إمكان لم يتحقّق في الماضي: [[hätte]] + مصدر + [[können]] في الآخر: '
          '[[hätten … fragen können]].',
    ),
    WordOrderExercise(
      sentence: 'Er hätte langsamer fahren sollen.',
      translation: 'كان ينبغي أن يقود أبطأ.',
      topic: 'modal',
      explanation: 'المصدران في الآخر: [[fahren]] ثمّ [[sollen]].',
    ),
    FillBlankExercise(
      sentence: 'Ihr ___ uns warnen müssen!',
      translation: 'كان يجب أن تحذّرونا!',
      answer: 'hättet',
      distractors: ['wärt', 'habt'],
      topic: 'modal',
      explanation:
          'مع الأفعال المساعدة دائماً [[hätte]]، ومع [[ihr]]: [[hättet]].',
    ),
  ],
  words: b1PastSubjunctiveWords,
);
