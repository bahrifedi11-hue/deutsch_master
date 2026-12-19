import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_je_desto.dart';

const b1JeDesto = Lesson(
  id: 'b1-21-je-desto',
  levelCode: 'B1',
  title: 'التغذية الصحّية: كلّما … زاد',
  titleGerman: 'Vergleichssätze mit je … desto',
  sections: [
    ExplanationSection(
      title: 'الشكل',
      body:
          '[[je]] + صيغة المقارنة + جملة فرعية (الفعل في الآخر)، ثمّ '
          '[[desto]] + صيغة المقارنة + الفعل مباشرة.\n'
          'يمكن استعمال [[umso]] مكان [[desto]] بنفس المعنى.',
      phrases: [
        Phrase(
          'Je mehr Gemüse du isst, desto gesünder bist du.',
          'كلّما أكلت خضاراً أكثر كانت صحّتك أفضل.',
        ),
        Phrase(
          'Je länger ich warte, desto nervöser werde ich.',
          'كلّما طال انتظاري ازداد توتّري.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'صيغة المقارنة دائماً',
      body: 'بعد [[je]] وبعد [[desto]] نستعمل Komparativ، لا الصفة العادية:',
      phrases: [
        Phrase('gut → besser, viel → mehr, gern → lieber', 'أشكال خاصّة'),
        Phrase('alt → älter, groß → größer, gesund → gesünder', 'مع Umlaut'),
      ],
    ),
    ExplanationSection(
      title: 'الترتيب',
      body:
          'في الجزء الأوّل الفعل في الآخر. وفي الجزء الثاني يأتي الفعل بعد '
          'صيغة المقارنة، ثمّ الفاعل:\n'
          '[[Je schneller du isst, desto später merkst du, dass du satt '
          'bist.]]',
    ),
    ExplanationSection(
      title: 'بلا فعل',
      body:
          'في جمل قصيرة شائعة لا نحتاج إلى فعل: [[Je früher, desto '
          'besser.]] (كلّما كان أبكر كان أفضل).',
    ),
  ],
  examples: [
    Phrase(
      'Je frischer das Obst ist, desto besser schmeckt es.',
      'كلّما كانت الفواكه طازجة أكثر كان طعمها ألذّ.',
    ),
    Phrase(
      'Je mehr Zucker du isst, desto mehr Durst hast du.',
      'كلّما أكلت سكّراً أكثر زاد عطشك.',
    ),
    Phrase(
      'Je älter er wird, desto gesünder kocht er.',
      'كلّما كبر في السنّ صار طبخه صحّياً أكثر.',
    ),
    Phrase(
      'Je weniger ich schlafe, desto mehr esse ich.',
      'كلّما قلّ نومي زاد أكلي.',
    ),
    Phrase(
      'Wann soll ich kommen? – Je früher, desto besser.',
      'متى آتي؟ – كلّما كان أبكر كان أفضل.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Je mehr du übst, ___ besser wirst du.',
      translation: 'كلّما تدرّبت أكثر صرت أفضل.',
      answer: 'desto',
      distractors: ['als', 'so'],
      explanation: 'بعد جملة [[je]] يأتي [[desto]] مع صيغة المقارنة.',
    ),
    FillBlankExercise(
      sentence: 'Je ___ das Wetter ist, desto mehr trinken wir.',
      translation: 'كلّما كان الجوّ أدفأ شربنا أكثر.',
      answer: 'wärmer',
      distractors: ['warm', 'am wärmsten'],
      explanation: 'بعد [[je]] نستعمل Komparativ: [[wärmer]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Je länger ich koche, desto hungriger werde ich.',
      distractors: [
        'Je länger ich koche, desto hungriger ich werde.',
        'Je länger koche ich, desto hungriger werde ich.',
      ],
      optionsAreGerman: true,
      explanation:
          'الفعل في آخر الجزء الأوّل، وبعد صيغة المقارنة مباشرة في الجزء '
          'الثاني.',
    ),
    WordOrderExercise(
      sentence: 'Je älter das Brot ist, desto härter wird es.',
      translation: 'كلّما كان الخبز أقدم صار أقسى.',
      explanation: '[[je älter … ist]] ثمّ [[desto härter]] ثمّ [[wird]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Je schneller, ___ besser!]]',
      answer: 'desto',
      explanation: 'جملة قصيرة شائعة: [[je …, desto …]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Je ___ du gehst, desto länger brauchst du.',
      translation: 'كلّما مشيت أبطأ احتجت إلى وقت أطول.',
      answer: 'langsamer',
      distractors: ['langsam', 'langsamste'],
      topic: 'comparative',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Je mehr ich lese, desto ___.]]',
      answer: 'mehr lerne ich',
      distractors: ['mehr ich lerne', 'ich lerne mehr'],
      optionsAreGerman: true,
      topic: 'order',
    ),
    FillBlankExercise(
      sentence:
          '___ teurer das Restaurant ist, desto kleiner sind die Portionen!',
      translation: 'كلّما كان المطعم أغلى كانت الحصص أصغر!',
      answer: 'Je',
      distractors: ['So', 'Als'],
      topic: 'connector',
    ),
    FillBlankExercise(
      sentence: 'Je mehr Salz im Essen ist, desto ___ schmeckt es mir. (gut)',
      translation: 'كلّما زاد الملح في الطعام أعجبني أكثر.',
      answer: 'besser',
      distractors: ['gut', 'guter'],
      topic: 'comparative',
    ),
    WordOrderExercise(
      sentence: 'Je später es wird, desto müder bin ich.',
      translation: 'كلّما تأخّر الوقت زاد تعبي.',
      topic: 'order',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Je ___ das Kind wird, desto mehr isst es.',
      translation: 'كلّما كبر الطفل أكل أكثر.',
      answer: 'größer',
      distractors: ['groß', 'am größten'],
      topic: 'comparative',
      explanation: 'بعد [[je]] دائماً Komparativ: [[größer]].',
    ),
    TypingExercise(
      prompt:
          'اكتب صيغة المقارنة: [[Je gesünder ich esse, desto ___ fühle ich '
          'mich.]] (gut)',
      answer: 'besser',
      topic: 'comparative',
      explanation: '[[gut → besser]]: شكل خاصّ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Je wärmer es ist, desto weniger esse ich.',
      distractors: [
        'Je warm es ist, desto wenig esse ich.',
        'Je wärmer es ist, desto wenig esse ich.',
      ],
      optionsAreGerman: true,
      topic: 'comparative',
      explanation: 'صيغة المقارنة في الجزأين: [[wärmer]] و[[weniger]].',
    ),
    FillBlankExercise(
      sentence: 'Je öfter ich schwimme, desto ___ werde ich.',
      translation: 'كلّما سبحت أكثر صرت أقوى.',
      answer: 'stärker',
      distractors: ['stark', 'starker'],
      topic: 'comparative',
      explanation: 'Komparativ مع Umlaut: [[stark → stärker]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Je ___ Geld man hat, desto mehr gibt man aus.]] (viel)',
      answer: 'mehr',
      topic: 'comparative',
      explanation: '[[viel → mehr]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي الفعل بعد [[desto besser]]؟',
      answer: 'direkt danach: desto besser schlafe ich',
      distractors: [
        'am Ende: desto besser ich schlafe',
        'davor: schlafe desto besser ich',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation: 'بعد صيغة المقارنة يأتي الفعل مباشرة، ثمّ الفاعل.',
    ),
    FillBlankExercise(
      sentence: 'Je weniger Stress ich habe, desto ruhiger ___ ich.',
      translation: 'كلّما قلّ الضغط عليّ صار نومي أهدأ.',
      answer: 'schlafe',
      distractors: ['schlafen', 'schläft'],
      topic: 'order',
      explanation: 'الفعل بعد [[ruhiger]] مباشرة، ومع [[ich]]: [[schlafe]].',
    ),
    WordOrderExercise(
      sentence: 'Je mehr er isst, desto dicker wird er.',
      translation: 'كلّما أكل أكثر زاد وزنه.',
      topic: 'order',
      explanation: 'الفعل [[isst]] قبل الفاصلة، و[[wird]] بعد [[dicker]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Je näher wir kommen, desto lauter wird die Musik.',
      distractors: [
        'Je näher kommen wir, desto lauter wird die Musik.',
        'Je näher wir kommen, desto lauter die Musik wird.',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation: 'الفعل في آخر الجزء الأوّل، وبعد المقارنة في الجزء الثاني.',
    ),
    WordOrderExercise(
      sentence: 'Je länger du wartest, desto kälter wird die Suppe.',
      translation: 'كلّما انتظرت أكثر برد الحساء.',
      topic: 'order',
      explanation:
          '[[wartest]] في آخر الجزء الأوّل، ثمّ [[desto kälter wird]].',
    ),
    FillBlankExercise(
      sentence: 'Je mehr Wasser du trinkst, ___ besser.',
      translation: 'كلّما شربت ماء أكثر كان أفضل.',
      answer: 'desto',
      distractors: ['als', 'denn'],
      topic: 'connector',
      explanation: 'الجزء الثاني مع [[desto]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة لها نفس معنى [[desto]]؟',
      answer: 'umso',
      distractors: ['sodass', 'sowohl'],
      optionsAreGerman: true,
      topic: 'connector',
      explanation: '[[Je mehr, umso besser.]] = [[Je mehr, desto besser.]]',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[___ kleiner die Stücke sind, desto schneller sind sie '
          'gar.]] (كلّما)',
      answer: 'Je',
      topic: 'connector',
      explanation: '[[je]] + Komparativ في الجزء الأوّل.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Je früher, desto besser.]]؟',
      german: 'Wann soll ich anrufen? – Je früher, desto besser.',
      answer: 'Ruf so früh wie möglich an!',
      distractors: ['Ruf lieber später an!', 'Ruf besser nicht an!'],
      optionsAreGerman: true,
      topic: 'connector',
      explanation: 'كلّما كان أبكر كان أفضل.',
    ),
    FillBlankExercise(
      sentence: '___ mehr Übung, desto weniger Fehler.',
      translation: 'كلّما زاد التدريب قلّت الأخطاء.',
      answer: 'Je',
      distractors: ['Wenn', 'Als'],
      topic: 'connector',
      explanation: 'جملة قصيرة بلا فعل: [[je … desto]].',
    ),
  ],
  words: b1JeDestoWords,
);
