import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_obwohl.dart';

const b1Obwohl = Lesson(
  id: 'b1-16-obwohl',
  levelCode: 'B1',
  title: 'رياضة رغم التعب: obwohl و trotzdem',
  titleGerman: 'Konzessivsätze: obwohl und trotzdem',
  sections: [
    ExplanationSection(
      title: 'obwohl: رغم أنّ',
      body: '[[obwohl]] تبدأ جملة فرعية، والفعل المصرَّف في آخرها:',
      phrases: [
        Phrase(
          'Ich gehe ins Training, obwohl ich müde bin.',
          'أذهب إلى التمرين رغم أنّني متعب.',
        ),
        Phrase(
          'Obwohl ich müde bin, gehe ich ins Training.',
          'رغم أنّني متعب أذهب إلى التمرين.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'trotzdem: ومع ذلك',
      body:
          '[[trotzdem]] في الجملة الرئيسية. إذا جاءت أوّلاً، يأتي الفعل '
          'بعدها مباشرة:',
      phrases: [
        Phrase(
          'Ich bin müde. Trotzdem gehe ich ins Training.',
          'أنا متعب. ومع ذلك أذهب إلى التمرين.',
        ),
        Phrase(
          'Ich bin müde. Ich gehe trotzdem ins Training.',
          'أنا متعب. أذهب مع ذلك إلى التمرين.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'لا تخلط بينها',
      body:
          '[[obwohl]] تأتي مع المعلومة التي نتوقّع أن تمنع شيئاً، '
          'و[[trotzdem]] مع النتيجة غير المتوقّعة. و[[trotz]] يأتي بعدها '
          'اسم في Genitiv:\n'
          'وعكس [[obwohl]] هو [[weil]]: السبب الذي يفسّر النتيجة.',
      phrases: [
        Phrase('obwohl es regnet', 'رغم أنّها تمطر (جملة)'),
        Phrase('trotz des Regens', 'رغم المطر (اسم)'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Obwohl er verletzt war, spielte er weiter.',
      'واصل اللعب رغم أنّه كان مصاباً.',
    ),
    Phrase(
      'Wir haben verloren, obwohl wir gut gespielt haben.',
      'خسرنا رغم أنّنا لعبنا جيّداً.',
    ),
    Phrase(
      'Es war sehr heiß. Trotzdem liefen alle bis zum Ziel.',
      'كان الجوّ حارّاً جدّاً. ومع ذلك ركض الجميع حتى خطّ النهاية.',
    ),
    Phrase(
      'Sie trainiert jeden Tag, obwohl sie wenig Zeit hat.',
      'تتمرّن كلّ يوم رغم أنّ وقتها قليل.',
    ),
    Phrase('Trotz der Kälte schwimmt er im See.', 'يسبح في البحيرة رغم البرد.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Er joggt, ___ es stark regnet.',
      translation: 'يركض رغم أنّها تمطر بغزارة.',
      answer: 'obwohl',
      distractors: ['trotzdem', 'trotz'],
      explanation:
          'المطر لا يمنعه، وبعد الفراغ جملة فعلها في الآخر: [[obwohl]].',
    ),
    FillBlankExercise(
      sentence: 'Es regnet stark. ___ joggt er im Park.',
      translation: 'تمطر بغزارة. ومع ذلك يركض في الحديقة.',
      answer: 'Trotzdem',
      distractors: ['Obwohl', 'Weil'],
      explanation:
          'الفعل [[joggt]] يأتي مباشرة بعد الفراغ، فهذه جملة رئيسية: '
          '[[trotzdem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Obwohl sie krank ist, arbeitet sie.',
      distractors: [
        'Obwohl sie ist krank, arbeitet sie.',
        'Obwohl sie krank ist, sie arbeitet.',
      ],
      optionsAreGerman: true,
      explanation:
          'الفعل [[ist]] في آخر الجملة الفرعية، ثمّ الفعل [[arbeitet]] '
          'مباشرة بعد الفاصلة.',
    ),
    WordOrderExercise(
      sentence: 'Wir gewannen, obwohl wir weniger Spieler hatten.',
      translation: 'فزنا رغم أنّ عدد لاعبينا كان أقلّ.',
      explanation: '[[obwohl]] بعد الفاصلة، والفعل [[hatten]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Training ist hart. ___ macht es Spaß.]] (ومع ذلك)',
      answer: 'Trotzdem',
      explanation: 'ومع ذلك: [[trotzdem]]، والفعل [[macht]] بعدها مباشرة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ das Spiel langweilig war, blieben wir bis zum Ende.',
      translation: 'رغم أنّ المباراة كانت مملّة بقينا حتى النهاية.',
      answer: 'Obwohl',
      distractors: ['Trotzdem', 'Trotz'],
      topic: 'obwohl',
    ),
    FillBlankExercise(
      sentence: 'Das Ticket war teuer. ___ habe ich es gekauft.',
      translation: 'كانت التذكرة غالية. ومع ذلك اشتريتها.',
      answer: 'Trotzdem',
      distractors: ['Obwohl', 'Weil'],
      topic: 'trotzdem',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة لها نفس المعنى؟',
      german: 'Er ist alt. Trotzdem läuft er schnell.',
      answer: 'Obwohl er alt ist, läuft er schnell.',
      distractors: [
        'Weil er alt ist, läuft er schnell.',
        'Obwohl er schnell läuft, ist er jung.',
      ],
      optionsAreGerman: true,
      topic: 'difference',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[___ des schlechten Wetters kamen viele Zuschauer.]]',
      answer: 'Trotz',
      distractors: ['Obwohl', 'Trotzdem'],
      optionsAreGerman: true,
      topic: 'difference',
    ),
    WordOrderExercise(
      sentence: 'Obwohl ich wenig trainiere, bin ich fit.',
      translation: 'رغم أنّني أتمرّن قليلاً فأنا في لياقة جيّدة.',
      topic: 'obwohl',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Sie kommt mit, obwohl sie keine Lust ___.',
      translation: 'ستأتي معنا رغم أنّه لا رغبة لها.',
      answer: 'hat',
      distractors: ['haben', 'habt'],
      topic: 'obwohl',
      explanation: 'الفعل المصرَّف في آخر الجملة الفرعية: [[sie … hat]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er spielt, obwohl sein Bein wehtut.',
      distractors: [
        'Er spielt, obwohl sein Bein tut weh.',
        'Er spielt, obwohl tut sein Bein weh.',
      ],
      optionsAreGerman: true,
      topic: 'obwohl',
      explanation: 'الفعل المنفصل يلتصق في آخر الجملة الفرعية: [[wehtut]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Obwohl er lange schlief, war er müde.',
      answer: 'نام طويلاً، ومع ذلك كان متعباً.',
      distractors: [
        'كان متعباً لأنّه نام قليلاً.',
        'نام طويلاً، فلم يكن متعباً.',
      ],
      topic: 'obwohl',
      explanation: '[[obwohl]]: النتيجة عكس ما نتوقّع.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich mag ihn, ___ er oft zu spät kommt.]] (رغم أنّ)',
      answer: 'obwohl',
      topic: 'obwohl',
      explanation: 'رغم أنّ: [[obwohl]]، والفعل [[kommt]] في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Er kauft das Rad, obwohl es teuer ist.',
      translation: 'يشتري الدرّاجة رغم أنّها غالية.',
      topic: 'obwohl',
      explanation: '[[ist]] آخر كلمة في الجملة الفرعية.',
    ),
    FillBlankExercise(
      sentence: 'Ich habe Angst. Trotzdem ___ ich ins Wasser.',
      translation: 'أنا خائف. ومع ذلك أقفز في الماء.',
      answer: 'springe',
      distractors: ['springen', 'springst'],
      topic: 'trotzdem',
      explanation: 'الفعل بعد [[trotzdem]] مباشرة، ومع [[ich]]: [[springe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er war krank. Trotzdem kam er.',
      distractors: [
        'Er war krank. Trotzdem er kam.',
        'Er war krank. Trotzdem kommen er.',
      ],
      optionsAreGerman: true,
      topic: 'trotzdem',
      explanation: '[[trotzdem]] في المكان الأوّل، والفعل في الثاني.',
    ),
    WordOrderExercise(
      sentence: 'Trotzdem haben wir nicht aufgegeben.',
      translation: 'ومع ذلك لم نستسلم.',
      topic: 'trotzdem',
      explanation:
          '[[trotzdem]] ثمّ [[haben]] ثمّ الفاعل [[wir]]، وPartizip II في '
          'الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Die Mannschaft hat verloren. Die Fans sind ___ zufrieden.',
      translation: 'خسر الفريق. المشجّعون راضون مع ذلك.',
      answer: 'trotzdem',
      distractors: ['obwohl', 'trotz'],
      topic: 'trotzdem',
      explanation: 'يمكن أن تأتي [[trotzdem]] بعد الفعل أيضاً.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Es ist spät. Wir üben ___ weiter.]] (مع ذلك)',
      answer: 'trotzdem',
      topic: 'trotzdem',
      explanation: 'مع ذلك: [[trotzdem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة يأتي بعدها اسم في Genitiv؟',
      answer: 'trotz',
      distractors: ['obwohl', 'trotzdem'],
      optionsAreGerman: true,
      topic: 'difference',
      explanation: '[[trotz des Regens]]: حرف جرّ + اسم.',
    ),
    FillBlankExercise(
      sentence: '___ der Verletzung spielte sie weiter.',
      translation: 'واصلت اللعب رغم الإصابة.',
      answer: 'Trotz',
      distractors: ['Obwohl', 'Trotzdem'],
      topic: 'difference',
      explanation: 'بعد الفراغ اسم فقط بلا فعل: [[trotz]] + Genitiv.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Er bleibt zu Hause, ___ er krank ist.]]',
      answer: 'weil',
      distractors: ['obwohl', 'trotzdem'],
      optionsAreGerman: true,
      topic: 'difference',
      explanation: 'المرض سبب منطقي للبقاء في البيت، فالرابط [[weil]].',
    ),
    MultipleChoiceExercise(
      prompt:
          'حوّل إلى جملة مع [[obwohl]]: [[Sie ist klein. Trotzdem spielt '
          'sie gut Basketball.]]',
      answer: 'Obwohl sie klein ist, spielt sie gut Basketball.',
      distractors: [
        'Obwohl sie gut Basketball spielt, sie ist klein.',
        'Obwohl sie ist klein, spielt sie gut Basketball.',
      ],
      optionsAreGerman: true,
      topic: 'difference',
      explanation:
          '[[obwohl]] مع المعلومة الأولى ([[klein]])، والفعل في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Er hat gewonnen, ___ er viel trainiert hat.',
      translation: 'فاز لأنّه تمرّن كثيراً.',
      answer: 'weil',
      distractors: ['obwohl', 'trotzdem'],
      topic: 'difference',
      explanation: 'التمرين سبب الفوز: [[weil]].',
    ),
  ],
  words: b1ObwohlWords,
);
