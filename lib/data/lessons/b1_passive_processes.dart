import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_passive_processes.dart';

const b1PassiveProcesses = Lesson(
  id: 'b1-15-passive-processes',
  levelCode: 'B1',
  title: 'إعادة التدوير: وصف العمليات',
  titleGerman: 'Prozesse beschreiben mit Passiv',
  sections: [
    ExplanationSection(
      title: 'خطوة بعد خطوة',
      body:
          'نصف العملية بـPassiv، ونرتّب الخطوات بهذه الكلمات:\n'
          'كلمة الترتيب في المكان الأوّل، و[[wird]] في المكان الثاني '
          'مباشرة، ثمّ الاسم.',
      phrases: [
        Phrase('Zuerst wird der Müll gesammelt.', 'أوّلاً تُجمَع القمامة.'),
        Phrase('Dann wird er getrennt.', 'ثمّ تُفرَز.'),
        Phrase('Danach wird er gewaschen.', 'بعد ذلك تُغسَل.'),
        Phrase(
          'Zum Schluss wird etwas Neues daraus gemacht.',
          'في النهاية يُصنع منها شيء جديد.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'man: البديل في الكلام',
      body: 'في الكلام نستعمل كثيراً [[man]] مع جملة نشطة، والمعنى نفسه:',
      phrases: [
        Phrase(
          'Man sammelt den Müll. = Der Müll wird gesammelt.',
          'تُجمَع القمامة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'Passiv بلا فاعل',
      body:
          'مع أفعال بلا مفعول يمكن أن تكون الجملة بلا فاعل، والفعل دائماً '
          '[[wird]]:',
      phrases: [
        Phrase('Hier wird viel gearbeitet.', 'يُعمَل هنا كثيراً.'),
        Phrase('Sonntags wird nicht geliefert.', 'لا توصيل يوم الأحد.'),
        Phrase('Es wird viel geredet.', 'يُتكلَّم كثيراً.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Zuerst werden die Flaschen nach Farben getrennt.',
      'أوّلاً تُفرز القوارير حسب الألوان.',
    ),
    Phrase(
      'Danach wird das Papier mit Wasser gemischt.',
      'بعد ذلك يُخلط الورق بالماء.',
    ),
    Phrase(
      'Zum Schluss werden neue Hefte daraus gemacht.',
      'في النهاية تُصنع منه دفاتر جديدة.',
    ),
    Phrase(
      'In diesem Haus wird wenig Plastik benutzt.',
      'يُستعمل في هذا البيت القليل من البلاستيك.',
    ),
    Phrase('Auf der Party wurde viel getanzt.', 'رقص الناس كثيراً في الحفلة.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Zuerst ___ die Äpfel gewaschen.',
      translation: 'أوّلاً يُغسَل التفّاح.',
      answer: 'werden',
      distractors: ['wird', 'haben'],
      explanation: '[[die Äpfel]] جمع: [[werden gewaschen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Dann wird das Glas gereinigt.',
      distractors: [
        'Dann das Glas wird gereinigt.',
        'Dann wird gereinigt das Glas.',
      ],
      optionsAreGerman: true,
      explanation:
          '[[dann]] في المكان الأوّل، ثمّ الفعل مباشرة، وPartizip II في '
          'الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Danach wird das Papier in die Fabrik gebracht.',
      translation: 'بعد ذلك يُنقل الورق إلى المصنع.',
      explanation:
          '[[danach]] ثمّ [[wird]] ثمّ [[das Papier]]، و[[gebracht]] في '
          'الآخر.',
    ),
    TypingExercise(
      prompt:
          'حوّل إلى جملة مع [[man]]: [[Der Müll wird getrennt. → ___ '
          'trennt den Müll.]]',
      answer: 'Man',
      explanation: '[[man]] فاعل عامّ: المعنى نفسه، لكنّ الجملة نشطة.',
    ),
    FillBlankExercise(
      sentence: 'Hier ___ nicht geraucht.',
      translation: 'لا يُدخَّن هنا.',
      answer: 'wird',
      distractors: ['werden', 'ist'],
      explanation: 'Passiv بلا فاعل: الفعل دائماً [[wird]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          'Das Altpapier wird gesammelt. ___ wird es in die Fabrik '
          'gebracht.',
      translation: 'يُجمع الورق القديم. بعد ذلك يُنقل إلى المصنع.',
      answer: 'Danach',
      distractors: ['Vorher', 'Zuerst'],
      topic: 'sequence',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الكلمة المناسبة للخطوة الأخيرة؟',
      answer: 'zum Schluss',
      distractors: ['zuerst', 'danach'],
      optionsAreGerman: true,
      topic: 'sequence',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة لها نفس المعنى؟',
      german: 'Hier werden Flaschen verkauft.',
      answer: 'Man verkauft hier Flaschen.',
      distractors: [
        'Man kauft hier Flaschen.',
        'Man wird hier Flaschen verkaufen.',
      ],
      optionsAreGerman: true,
      topic: 'man',
    ),
    FillBlankExercise(
      sentence: 'In unserer Familie ___ viel gelacht.',
      translation: 'يُضحك كثيراً في عائلتنا.',
      answer: 'wird',
      distractors: ['werden', 'sind'],
      topic: 'subjectless',
    ),
    WordOrderExercise(
      sentence: 'Zuerst werden die Dosen von den Flaschen getrennt.',
      translation: 'أوّلاً تُفصل العلب عن القوارير.',
      topic: 'sequence',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'رتّب: ما الكلمة المناسبة للخطوة الأولى؟',
      answer: 'zuerst',
      distractors: ['danach', 'am Ende'],
      optionsAreGerman: true,
      topic: 'sequence',
      explanation: '[[zuerst]]: أوّلاً.',
    ),
    FillBlankExercise(
      sentence: 'Dann ___ der Kuchen in den Ofen gestellt.',
      translation: 'ثمّ توضع الكعكة في الفرن.',
      answer: 'wird',
      distractors: ['werden', 'hat'],
      topic: 'sequence',
      explanation: '[[der Kuchen]] مفرد: [[wird gestellt]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Zum ___ wird das Glas verkauft.]] (في النهاية)',
      answer: 'Schluss',
      topic: 'sequence',
      explanation: '[[zum Schluss]] تعني: في النهاية.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Zum Schluss werden die Hefte verpackt.',
      distractors: [
        'Zum Schluss die Hefte werden verpackt.',
        'Zum Schluss werden verpackt die Hefte.',
      ],
      optionsAreGerman: true,
      topic: 'sequence',
      explanation: 'بعد كلمة الترتيب يأتي الفعل مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Dann wird alles mit Wasser gemischt.',
      translation: 'ثمّ يُخلط كلّ شيء بالماء.',
      topic: 'sequence',
      explanation: '[[dann]] ثمّ [[wird]]، وPartizip II [[gemischt]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى Passiv: [[Man kocht die Nudeln.]]',
      answer: 'Die Nudeln werden gekocht.',
      distractors: ['Die Nudeln wird gekocht.', 'Die Nudeln werden kochen.'],
      optionsAreGerman: true,
      topic: 'man',
      explanation: '[[die Nudeln]] جمع: [[werden gekocht]].',
    ),
    FillBlankExercise(
      sentence: '___ braucht dafür viel Wasser.',
      translation: 'يحتاج المرء إلى ماء كثير لذلك.',
      answer: 'Man',
      distractors: ['Wird', 'Wem'],
      topic: 'man',
      explanation:
          '[[man]] فاعل عامّ، والفعل معها بصيغة المفرد: [[man braucht]].',
    ),
    TypingExercise(
      prompt:
          'حوّل: [[Die Milch wird erhitzt. → Man ___ die Milch.]] '
          '(erhitzen)',
      answer: 'erhitzt',
      topic: 'man',
      explanation: 'مع [[man]] يتصرّف الفعل مثل [[er]]: [[man erhitzt]].',
    ),
    MultipleChoiceExercise(
      prompt:
          'حوّل إلى جملة مع [[man]]: [[Der Saft wird in Flaschen gefüllt.]]',
      answer: 'Man füllt den Saft in Flaschen.',
      distractors: [
        'Man füllt der Saft in Flaschen.',
        'Man gefüllt den Saft in Flaschen.',
      ],
      optionsAreGerman: true,
      topic: 'man',
      explanation: 'في الجملة النشطة يكون المفعول في Akkusativ: [[den Saft]].',
    ),
    FillBlankExercise(
      sentence: 'Man ___ das Papier in kleine Stücke.',
      translation: 'يقطّع المرء الورق إلى قطع صغيرة.',
      answer: 'schneidet',
      distractors: ['schneiden', 'geschnitten'],
      topic: 'man',
      explanation: '[[man]] + فعل في المفرد: [[schneidet]].',
    ),
    FillBlankExercise(
      sentence: 'Am Wochenende ___ hier nicht gearbeitet.',
      translation: 'لا يُعمَل هنا في نهاية الأسبوع.',
      answer: 'wird',
      distractors: ['werden', 'hat'],
      topic: 'subjectless',
      explanation: 'لا يوجد فاعل، فالفعل [[wird]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Auf dem Fest wurde viel gesungen.',
      distractors: [
        'Auf dem Fest wurden viel gesungen.',
        'Auf dem Fest wurde viel singen.',
      ],
      optionsAreGerman: true,
      topic: 'subjectless',
      explanation: 'بلا فاعل يبقى الفعل مفرداً: [[wurde]]، ثمّ Partizip II.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Es ___ oft über Politik gesprochen.]] (المضارع)',
      answer: 'wird',
      topic: 'subjectless',
      explanation: '[[es]] تملأ المكان الأوّل، والفعل [[wird]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Hier wird Deutsch gesprochen.',
      answer: 'يتكلّم الناس الألمانية هنا.',
      distractors: [
        'ممنوع التكلّم بالألمانية هنا.',
        'كان الناس يتكلّمون الألمانية هنا.',
      ],
      topic: 'subjectless',
      explanation: 'Passiv في المضارع يصف ما يفعله الناس هنا عادةً.',
    ),
    WordOrderExercise(
      sentence: 'Heute wird im Garten gegrillt.',
      translation: 'يُشوى اليوم في الحديقة.',
      topic: 'subjectless',
      explanation:
          '[[heute]] في المكان الأوّل، ثمّ [[wird]]، و[[gegrillt]] في '
          'الآخر.',
    ),
  ],
  words: b1PassiveProcessesWords,
);
