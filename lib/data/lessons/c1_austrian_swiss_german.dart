import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_austrian_swiss_german.dart';

const c1AustrianSwissGerman = Lesson(
  id: 'c1-46-austrian-swiss-german',
  levelCode: 'C1',
  title: 'ألمانية النمسا وسويسرا',
  titleGerman: 'Standardvarietäten: Österreich und Schweiz',
  sections: [
    ExplanationSection(
      title: 'كلمات أخرى، وكلّها فصيحة',
      body:
          'النمسا: [[der Jänner, der Erdapfel, der Paradeiser]]. سويسرا: '
          '[[das Velo, das Trottoir, parkieren]]. هذه ليست أخطاء ولا لهجة:',
      phrases: [
        Phrase(
          'Im Jänner schneit es oft. (A) = Im Januar schneit es oft. (D)',
          'في يناير يتساقط الثلج كثيراً.',
        ),
        Phrase(
          'Das Velo steht auf dem Trottoir. (CH) = Das Fahrrad steht auf '
              'dem Gehweg. (D)',
          'الدرّاجة على الرصيف.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الأفعال',
      body:
          'في النمسا وسويسرا وجنوب ألمانيا: [[ich bin gesessen / gestanden '
          '/ gelegen]] مع [[sein]]:',
      phrases: [
        Phrase(
          'Wir sind lange im Garten gesessen.',
          'جلسنا طويلاً في الحديقة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكتابة',
      body: 'في سويسرا لا يوجد [[ß]]، بل دائماً [[ss]]:',
      phrases: [
        Phrase(
          'Die Strasse ist gross. (CH) = Die Straße ist groß. (D, A)',
          'الشارع كبير.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الأداة قد تختلف',
      body:
          '[[das E-Mail]] (A, CH) و[[die E-Mail]] (D) · [[das Cola]] (A) '
          'و[[die Cola]] (D). في الامتحان نفهم الكل ونكتب بشكل واحد:',
      phrases: [
        Phrase(
          'Hast du mein E-Mail bekommen? (A)',
          'هل وصلك بريدي الإلكتروني؟',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Heuer gibt es viele Marillen. (A)', 'هذه السنة يوجد مشمش كثير.'),
    Phrase('Er liegt im Spital. (A, CH)', 'إنّه في المستشفى.'),
    Phrase('Am Samstag grillieren wir. (CH)', 'نشوي يوم السبت.'),
    Phrase(
      'Ein Apfelstrudel mit Schlagobers, bitte! (A)',
      'شترودل بالتفّاح مع الكريمة المخفوقة من فضلك!',
    ),
    Phrase(
      'Zum Morgenessen nehme ich Brot und Käse. (CH)',
      'في الفطور آكل خبزاً وجبناً.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما المقابل في ألمانيا؟',
      german: 'der Paradeiser',
      answer: 'die Tomate',
      distractors: ['das Paradies', 'die Paprika'],
      optionsAreGerman: true,
      explanation: '[[der Paradeiser]] كلمة نمساوية للطماطم.',
    ),
    FillBlankExercise(
      sentence: 'Zürich, Schweiz: Hier darf man nicht ___.',
      translation: 'زيورخ، سويسرا: هنا الوقوف ممنوع. (سيّارة)',
      answer: 'parkieren',
      distractors: ['grillieren', 'schwätzen'],
      explanation: 'في سويسرا: [[parkieren]] بدل [[parken]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُكتب الكلمة في سويسرا؟',
      german: 'die Straße',
      answer: 'die Strasse',
      distractors: ['die Strase', 'die Strahse'],
      optionsAreGerman: true,
      explanation: 'لا يوجد [[ß]] في سويسرا.',
    ),
    WordOrderExercise(
      sentence: 'Wir sind im Jänner in Wien gewesen.',
      alsoCorrect: ['Wir sind in Wien im Jänner gewesen.'],
      translation: 'كنّا في فيينا في يناير.',
      explanation: '[[der Jänner]] نمساوية، و[[im]] مع الشهور.',
    ),
    TypingExercise(
      prompt: 'اكتب المقابل في ألمانيا: [[der Jänner = der ___]]',
      answer: 'Januar',
      explanation: 'الشهر الأول من السنة.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما المقابل في ألمانيا؟',
      german: 'das Velo',
      answer: 'das Fahrrad',
      distractors: ['das Auto', 'der Zug'],
      optionsAreGerman: true,
      topic: 'words',
    ),
    FillBlankExercise(
      sentence: 'Graz, Österreich: Wir ___ lange auf der Bank gesessen.',
      translation:
          'غراتس، النمسا: جلسنا طويلاً على المقعد. (الاستعمال في الجنوب)',
      answer: 'sind',
      distractors: ['haben', 'werden'],
      topic: 'verbs',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُكتب الكلمة في سويسرا؟',
      german: 'der Fuß',
      answer: 'der Fuss',
      distractors: ['der Fus', 'der Fuhs'],
      optionsAreGerman: true,
      topic: 'spelling',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نقول عن كلمة [[der Erdapfel]]؟',
      answer: 'كلمة فصيحة في النمسا',
      distractors: ['خطأ إملائي', 'كلمة أطفال'],
      topic: 'standard',
    ),
    MultipleChoiceExercise(
      prompt: 'ما المقابل في ألمانيا؟',
      german: 'Heuer ist der Sommer kurz.',
      answer: 'Dieses Jahr ist der Sommer kurz.',
      distractors: [
        'Heute ist der Sommer kurz.',
        'Nächstes Jahr ist der Sommer kurz.',
      ],
      optionsAreGerman: true,
      topic: 'words',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما المقابل في ألمانيا؟',
      german: 'der Topfen',
      answer: 'der Quark',
      distractors: ['der Topf', 'der Tropfen'],
      optionsAreGerman: true,
      topic: 'words',
      explanation: '[[der Topfen]] نمساوية للجبن الطري.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما المقابل في ألمانيا؟',
      german: 'das Trottoir',
      answer: 'der Gehweg',
      distractors: ['der Bahnsteig', 'die Treppe'],
      optionsAreGerman: true,
      topic: 'words',
      explanation: 'كلمة سويسرية من الفرنسية: الرصيف.',
    ),
    TypingExercise(
      prompt: 'اكتب المقابل في ألمانيا: [[das Spital = das ___]]',
      answer: 'Krankenhaus',
      topic: 'words',
      explanation: '[[das Spital]] في النمسا وسويسرا.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة سويسرية؟',
      answer: 'grillieren',
      distractors: ['grillen', 'braten'],
      optionsAreGerman: true,
      topic: 'words',
      explanation: '[[grillieren]] = [[grillen]] في سويسرا.',
    ),
    FillBlankExercise(
      sentence: 'Innsbruck, Österreich: Er ___ stundenlang im Regen gestanden.',
      translation:
          'إنسبروك، النمسا: وقف ساعات تحت المطر. (الاستعمال في الجنوب)',
      answer: 'ist',
      distractors: ['hat', 'wird'],
      topic: 'verbs',
      explanation: 'في الجنوب [[stehen]] مع [[sein]].',
    ),
    FillBlankExercise(
      sentence: 'Hamburg, Norddeutschland: Ich ___ lange im Bett gelegen.',
      translation: 'هامبورغ، شمال ألمانيا: بقيت طويلاً في السرير.',
      answer: 'habe',
      distractors: ['bin', 'werde'],
      topic: 'verbs',
      explanation: 'في الشمال [[liegen]] مع [[haben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ أفعال تختلف بين الشمال والجنوب؟',
      answer: 'sitzen, stehen, liegen',
      distractors: ['gehen, kommen, fahren', 'essen, trinken, kochen'],
      optionsAreGerman: true,
      topic: 'verbs',
      explanation: '[[haben]] في الشمال و[[sein]] في الجنوب.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُكتب الكلمة في سويسرا؟',
      german: 'heißen',
      answer: 'heissen',
      distractors: ['heisen', 'heiszen'],
      optionsAreGerman: true,
      topic: 'spelling',
      explanation: 'دائماً [[ss]] بدل [[ß]].',
    ),
    TypingExercise(
      prompt: 'اكتب بالإملاء السويسري: [[groß = ___]]',
      answer: 'gross',
      topic: 'spelling',
      explanation: 'لا يوجد [[ß]] في سويسرا.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نكتب [[ß]]؟',
      answer: 'في ألمانيا والنمسا',
      distractors: ['في سويسرا فقط', 'في كل البلدان الثلاثة'],
      topic: 'spelling',
      explanation: 'سويسرا وحدها تكتب [[ss]].',
    ),
    MultipleChoiceExercise(
      prompt: 'هل [[das E-Mail]] خطأ؟',
      answer: 'لا، هكذا يقال في النمسا وسويسرا',
      distractors: ['نعم، في كل مكان', 'نعم، لأنّها كلمة إنجليزية'],
      topic: 'standard',
      explanation: 'الأداة قد تختلف من بلد إلى آخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نفعل عند الكتابة؟',
      answer: 'نلتزم بشكل واحد في النصّ كلّه',
      distractors: ['نخلط بين الأشكال', 'نكتب كل كلمة مرّتين'],
      topic: 'standard',
      explanation: 'النصّ الواحد له معيار واحد.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ بلد فيه الألمانية الفصيحة بكلمات خاصّة؟',
      answer: 'النمسا وسويسرا أيضاً',
      distractors: ['ألمانيا وحدها', 'لا يوجد'],
      topic: 'standard',
      explanation: 'لكل بلد فصحاه بفروق صغيرة.',
    ),
    WordOrderExercise(
      sentence: 'Zum Kuchen gibt es Schlagobers.',
      translation: 'مع الكعكة كريمة مخفوقة.',
      topic: 'words',
      explanation:
          '[[das Schlagobers]] في النمسا، و[[die Schlagsahne]] في ألمانيا.',
    ),
    WordOrderExercise(
      sentence: 'Er ist ein Jahr im Spital gelegen.',
      alsoCorrect: ['Er ist im Spital ein Jahr gelegen.'],
      translation: 'بقي سنة في المستشفى.',
      topic: 'verbs',
      explanation: 'هكذا يقال في النمسا: [[ist gelegen]].',
    ),
  ],
  words: c1AustrianSwissGermanWords,
);
