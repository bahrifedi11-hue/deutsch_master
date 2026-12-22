import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_unreal_consequence.dart';

const b2UnrealConsequence = Lesson(
  id: 'b2-20-unreal-consequence',
  levelCode: 'B2',
  title: 'نتيجة لم تحدث: zu … als dass و beinahe',
  titleGerman: 'Irreale Folgen',
  sections: [
    ExplanationSection(
      title: 'zu … als dass',
      body:
          'الدرجة كبيرة جداً، فالنتيجة غير ممكنة. الفعل في الآخر بصيغة '
          'Konjunktiv II:',
      phrases: [
        Phrase(
          'Es ist zu kalt, als dass man baden könnte.',
          'الجوّ أبرد من أن يستطيع المرء السباحة.',
        ),
        Phrase(
          'Der Weg ist zu steil, als dass die Kinder ihn schaffen würden.',
          'الطريق أشدّ انحداراً من أن يقدر عليه الأطفال.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الفاعل نفسه: um … zu',
      body: 'إذا كان الفاعل واحداً نستعمل غالباً [[zu … um … zu]]، وهي أبسط:',
      phrases: [
        Phrase(
          'Ich bin zu müde, um weiterzugehen.',
          'أنا أتعب من أن أواصل السير.',
        ),
        Phrase(
          'Er ist zu klug, um das zu glauben.',
          'هو أذكى من أن يصدّق ذلك.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'النفي موجود في المعنى',
      body: 'الجملة الثانية بلا [[nicht]]، لأنّ معناها منفيّ أصلاً:',
      phrases: [
        Phrase(
          'Er ist zu jung, als dass er allein reisen dürfte.',
          'هو أصغر من أن يُسمح له بالسفر وحده.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'beinahe و fast',
      body: 'شيء كاد يحدث ولم يحدث. نستعمل Konjunktiv II في الماضي:',
      phrases: [
        Phrase('Ich wäre beinahe gefallen.', 'كدت أسقط.'),
        Phrase('Wir hätten fast den Weg verloren.', 'كدنا نفقد الطريق.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Strömung war zu stark, als dass wir hätten schwimmen können.',
      'كان التيّار أقوى من أن نستطيع السباحة.',
    ),
    Phrase(
      'Das Wetter ist zu schlecht, um den Berg zu besteigen.',
      'الطقس أسوأ من أن نصعد الجبل.',
    ),
    Phrase(
      'Der Bergsteiger wäre beinahe erfroren.',
      'كاد متسلّق الجبال يتجمّد من البرد.',
    ),
    Phrase(
      'Die Ausrüstung ist zu teuer, als dass ich sie kaufen könnte.',
      'المعدّات أغلى من أن أستطيع شراءها.',
    ),
    Phrase(
      'Fast hätte uns die Lawine getroffen.',
      'كاد الانهيار الثلجي يصيبنا.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Fluss ist zu tief, ___ man durchgehen könnte.',
      translation: 'النهر أعمق من أن يستطيع المرء عبوره مشياً.',
      answer: 'als dass',
      distractors: ['um zu', 'so dass'],
      explanation: 'بعدها جملة لها فاعل آخر [[man]]: [[als dass]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ist zu krank, ___ zu arbeiten.',
      translation: 'هي مريضة إلى درجة أنّها لا تستطيع العمل.',
      answer: 'um',
      distractors: ['als dass', 'ohne'],
      explanation: 'الفاعل واحد، وبعدها [[zu]] + مصدر: [[um]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Ich wäre beinahe ertrunken.',
      answer: 'Es war knapp, aber ich lebe.',
      distractors: ['Ich bin im See ertrunken.', 'Ich möchte nicht schwimmen.'],
      optionsAreGerman: true,
      explanation: '[[beinahe]] مع Konjunktiv II: كاد يحدث ولم يحدث.',
    ),
    WordOrderExercise(
      sentence: 'Er wäre fast vom Pferd gefallen.',
      translation: 'كاد يسقط عن الحصان.',
      explanation: '[[wäre]] ثانياً، وPartizip II في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بـKonjunktiv II: [[Ich ___ beinahe den Bus verpasst.]] '
          '(haben)',
      answer: 'hätte',
      explanation: '[[verpassen]] مع [[haben]]: [[hätte verpasst]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der Berg ist zu hoch, als dass Anfänger ihn besteigen ___.',
      translation: 'الجبل أعلى من أن يستطيع المبتدئون صعوده.',
      answer: 'könnten',
      distractors: ['gekonnt', 'könnte'],
      topic: 'alsdass',
    ),
    FillBlankExercise(
      sentence: 'Das Wasser ist zu kalt, ___ darin zu schwimmen.',
      translation: 'الماء أبرد من أن نسبح فيه.',
      answer: 'um',
      distractors: ['als', 'als dass'],
      topic: 'umzu',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ uns fast im Wald verirrt.',
      translation: 'كدنا نضلّ الطريق في الغابة.',
      answer: 'hätten',
      distractors: ['wären', 'würden'],
      topic: 'almost',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Die Tasche ist zu schwer, als dass ich sie tragen könnte.',
      answer: 'Ich kann die Tasche nicht tragen.',
      distractors: [
        'Ich kann die Tasche leicht tragen.',
        'Ich soll die Tasche tragen.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
    ),
    WordOrderExercise(
      sentence: 'Sie wäre beinahe zu spät gekommen.',
      translation: 'كادت تتأخّر.',
      topic: 'almost',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Es ist zu dunkel, ___ wir den Weg finden könnten.',
      translation: 'الظلام أشدّ من أن نجد الطريق.',
      answer: 'als dass',
      distractors: ['um', 'so dass'],
      topic: 'alsdass',
      explanation: 'جملة لها فاعل [[wir]] مع Konjunktiv II: [[als dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Es ist zu laut, als dass ich schlafen könnte.',
      distractors: [
        'Es ist zu laut, als dass ich könnte schlafen.',
        'Es ist zu laut, als ich schlafen könnte.',
      ],
      optionsAreGerman: true,
      topic: 'alsdass',
      explanation: 'الفعل المصرَّف [[könnte]] في آخر جملة [[als dass]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمتين: [[Der Koffer ist zu groß, ___ er ins Auto passen '
          'würde.]]',
      answer: 'als dass',
      topic: 'alsdass',
      explanation: 'بعد [[zu]] + صفة، ومع فاعل جديد: [[als dass]].',
    ),
    WordOrderExercise(
      sentence: 'Es ist zu spät, als dass sie käme.',
      translation: 'الوقت متأخّر جداً، فلن تأتي.',
      topic: 'alsdass',
      explanation: '[[als dass]] ثم الفاعل، و[[käme]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Ich bin zu müde, um noch ___.',
      translation: 'أنا أتعب من أن أقرأ بعد.',
      answer: 'zu lesen',
      distractors: ['lesen', 'gelesen'],
      topic: 'umzu',
      explanation: '[[um … zu]] مع المصدر: [[zu lesen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نستعمل [[um … zu]] بعد [[zu]] + صفة؟',
      answer: 'إذا كان الفاعل واحداً',
      distractors: ['إذا كان الفاعلان مختلفين', 'إذا كانت الجملة سؤالاً'],
      topic: 'umzu',
      explanation: 'الفاعل نفسه في الجزأين: [[Ich bin zu müde, um zu lesen.]]',
    ),
    WordOrderExercise(
      sentence: 'Er ist zu klein, um mitzuspielen.',
      translation: 'هو أصغر من أن يلعب معنا.',
      topic: 'umzu',
      explanation: '[[mitspielen]] منفصل: [[mitzuspielen]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Er ist zu müde, ___ weiterzufahren.]]',
      answer: 'um',
      topic: 'umzu',
      explanation: 'الفاعل واحد، وبعد الفراغ [[zu]] + مصدر: [[um]].',
    ),
    FillBlankExercise(
      sentence: 'Er ___ beinahe eingeschlafen.',
      translation: 'كاد ينام.',
      answer: 'wäre',
      distractors: ['hätte', 'würde'],
      topic: 'almost',
      explanation: '[[einschlafen]] مع [[sein]]: [[wäre eingeschlafen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich hätte fast alles vergessen.',
      distractors: [
        'Ich wäre fast alles vergessen.',
        'Ich hätte fast alles vergesse.',
      ],
      optionsAreGerman: true,
      topic: 'almost',
      explanation: '[[vergessen]] مع [[haben]]: [[hätte vergessen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بـKonjunktiv II: [[Das Kind ___ beinahe ins Wasser '
          'gefallen.]] (sein)',
      answer: 'wäre',
      topic: 'almost',
      explanation: '[[fallen]] مع [[sein]]: [[wäre gefallen]].',
    ),
    WordOrderExercise(
      sentence: 'Wir hätten beinahe gewonnen.',
      translation: 'كدنا نفوز.',
      topic: 'almost',
      explanation: '[[hätten]] ثانياً، وPartizip II في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Er hätte fast gewonnen.',
      answer: 'Er hat nicht gewonnen.',
      distractors: ['Er hat gewonnen.', 'Er gewinnt immer.'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[fast]] مع Konjunktiv II: لم يحدث الشيء.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Das Eis ist zu dünn, als dass man darauf gehen könnte.',
      answer: 'Man kann nicht auf dem Eis gehen.',
      distractors: [
        'Man geht gern auf dem Eis.',
        'Man muss auf dem Eis gehen.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[zu … als dass]]: النتيجة غير ممكنة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين المعنى المنفيّ بلا كلمة [[nicht]]؟',
      answer: 'Er ist zu alt, um mitzukommen.',
      distractors: [
        'Er ist alt und kommt mit.',
        'Er ist alt genug, um mitzukommen.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[zu alt, um]] = لا يستطيع المجيء.',
    ),
  ],
  words: b2UnrealConsequenceWords,
);
