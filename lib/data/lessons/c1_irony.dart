import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_irony.dart';

const c1Irony = Lesson(
  id: 'c1-31-irony',
  levelCode: 'C1',
  title: 'السخرية والتلميح',
  titleGerman: 'Ironie und Zwischentöne',
  sections: [
    ExplanationSection(
      title: 'كيف نعرف السخرية؟',
      body:
          'الكلام إيجابي والواقع سلبي. والعلامات: المبالغة، و[[ja]]، '
          'و[[mal wieder]]، و[[na toll]]:',
      phrases: [
        Phrase('Das hast du ja toll gemacht!', 'أحسنت حقّاً! (وقد كسرت الكأس)'),
        Phrase(
          'Na prima, der Zug hat mal wieder Verspätung.',
          'رائع، القطار متأخّر مرّة أخرى!',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نقول أقلّ ممّا نعني',
      body: '[[die Untertreibung]]: كلام خفيف عن شيء كبير، وغالباً مع نفي:',
      phrases: [
        Phrase(
          'Das Auto war nicht ganz billig.',
          'لم تكن السيّارة رخيصة تماماً. (أي غالية جدّاً)',
        ),
        Phrase(
          'Er ist nicht gerade der Fleißigste.',
          'ليس أكثر الناس اجتهاداً. (أي كسول)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نقول أكثر ممّا نعني',
      body: '[[die Übertreibung]]: مبالغة لا يصدّقها أحد:',
      phrases: [
        Phrase(
          'Ich habe dir das schon tausendmal gesagt!',
          'قلت لك هذا ألف مرّة!',
        ),
      ],
    ),
    ExplanationSection(
      title: 'في النصّ المكتوب',
      body:
          'لا نسمع النبرة، فنقارن الكلام بالواقع. وعلامتا الاقتباس قد '
          'تدلّان على السخرية:',
      phrases: [
        Phrase(
          'Unser „Luxushotel“ hatte kein warmes Wasser.',
          '«فندقنا الفاخر» لم يكن فيه ماء ساخن.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Schönes Wetter heute! Man braucht nur ein Boot.',
      'طقس جميل اليوم! لا ينقصنا إلا قارب.',
    ),
    Phrase(
      'Pünktlich wie immer: Er kam nur zwei Stunden zu spät.',
      'دقيق كالعادة: لم يتأخّر إلا ساعتين.',
    ),
    Phrase('Das ist ja mal wieder typisch.', 'هذا طبعه كالعادة.'),
    Phrase('Er ist nicht unbedingt ein Genie.', 'ليس عبقرياً بالضرورة.'),
    Phrase('Du bist mir ja ein schöner Freund!', 'يا لك من صديق رائع!'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ماذا يقصد المتكلّم؟',
      german: '(Es regnet durchs Dach.) Was für ein wunderbares Haus!',
      answer: 'البيت سيّئ',
      distractors: ['البيت رائع', 'البيت جديد'],
      explanation: 'الواقع سلبي والكلام إيجابي: سخرية.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يقصد المتكلّم؟',
      german: 'Das Essen war nicht gerade billig.',
      answer: 'كان غالياً',
      distractors: ['كان رخيصاً', 'كان مجّانياً'],
      explanation: 'نقول أقلّ ممّا نعني: [[nicht gerade billig]] = غالٍ.',
    ),
    FillBlankExercise(
      sentence: 'Na ___, jetzt ist auch noch der Akku leer!',
      translation: 'رائع، والآن فرغت البطّارية أيضاً!',
      answer: 'toll',
      distractors: ['schlecht', 'traurig'],
      explanation:
          'البطّارية فرغت، وهذا أمر سيّئ. الكلمة الإيجابية [[toll]] تقول '
          'العكس، وهذه هي السخرية: [[na toll!]]',
    ),
    WordOrderExercise(
      sentence: 'Das hast du ja prima hingekriegt!',
      translation: 'أحسنت فعلاً! (ساخراً)',
      explanation: 'الكلمة [[ja]] مع النبرة تكشف السخرية.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Der Bus kommt ___ wieder zu spät.]] '
          '(كالعادة، بضجر)',
      answer: 'mal',
      explanation: '[[mal wieder]] تعبّر عن الضجر من شيء يتكرّر.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة ساخرة؟',
      german: 'Tim hat den ganzen Kuchen allein gegessen.',
      answer: 'Wie nett, dass du uns etwas übrig gelassen hast!',
      distractors: [
        'Tim, du hast den Kuchen gegessen.',
        'Der Kuchen ist leider weg.',
      ],
      optionsAreGerman: true,
      topic: 'irony',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يقصد المتكلّم؟',
      german: 'Er ist nicht unbedingt der Schnellste.',
      answer: 'هو بطيء',
      distractors: ['هو سريع جدّاً', 'هو الأسرع'],
      topic: 'under',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة فيها مبالغة؟',
      answer: 'Ich sterbe vor Hunger!',
      distractors: ['Ich habe etwas Hunger.', 'Ich habe schon gegessen.'],
      optionsAreGerman: true,
      topic: 'over',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي يكشف السخرية هنا؟',
      german: 'Seine „kurze“ Rede dauerte drei Stunden.',
      answer: 'علامتا الاقتباس والمدّة الطويلة',
      distractors: ['زمن الفعل', 'كلمة [[Rede]] وحدها'],
      topic: 'written',
    ),
    WordOrderExercise(
      sentence: 'Das ist ja mal wieder typisch!',
      translation: 'هذا طبعه كالعادة!',
      topic: 'irony',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ماذا يقصد المتكلّم؟',
      german: '(Der Freund kommt zu spät.) Schön, dass du auch schon da bist!',
      answer: 'أنا منزعج من تأخّرك',
      distractors: ['أنا سعيد لأنّك جئت باكراً', 'شكراً على الدعوة'],
      topic: 'irony',
      explanation: '[[auch schon]] تلمّح إلى التأخّر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي يكشف السخرية؟',
      german: '(Alles ist nass.) Ein herrlicher Sommertag!',
      answer: 'التناقض مع الواقع',
      distractors: ['زمن الفعل', 'طول الجملة'],
      topic: 'irony',
      explanation: 'الكلام عكس ما نراه.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة صغيرة: [[Das fängt ___ gut an!]] (سخرية)',
      answer: 'ja',
      topic: 'irony',
      explanation: '[[ja]] تعطي النبرة الساخرة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Du bist mir ein schöner Helfer!',
      answer: 'لم تساعدني',
      distractors: ['ساعدتني كثيراً', 'أنت جميل'],
      topic: 'irony',
      explanation: '[[ein schöner …]] مع هذه النبرة تعني العكس.',
    ),
    FillBlankExercise(
      sentence: 'Er ist ___ gerade ein guter Koch. Alles war verbrannt.',
      translation: 'ليس طبّاخاً ماهراً بالضبط. كان كل شيء محروقاً.',
      answer: 'nicht',
      distractors: ['noch', 'ganz'],
      topic: 'under',
      explanation: '[[nicht gerade]] تخفّف حكماً سلبياً.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تقول أقلّ ممّا تعني؟',
      german: 'Ein Mann hat zehn Millionen gewonnen.',
      answer: 'Er hat jetzt keine Geldsorgen mehr.',
      distractors: [
        'Er ist der reichste Mensch aller Zeiten!',
        'Er hat zehn Millionen gewonnen.',
      ],
      optionsAreGerman: true,
      topic: 'under',
      explanation: 'كلام خفيف عن شيء كبير.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Das war keine schlechte Leistung.',
      answer: 'Das war eine gute Leistung.',
      distractors: [
        'Das war eine schlechte Leistung.',
        'Das war keine Leistung.',
      ],
      optionsAreGerman: true,
      topic: 'under',
      explanation: 'نفي السلبي مدح خفيف.',
    ),
    WordOrderExercise(
      sentence: 'Der Film war nicht gerade spannend.',
      translation: 'لم يكن الفيلم مشوّقاً بالضبط.',
      topic: 'under',
      explanation: '[[nicht gerade]] قبل الصفة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأسلوب هنا؟',
      german: 'Der Koffer wiegt eine Tonne!',
      answer: 'مبالغة',
      distractors: ['تلطيف', 'معلومة دقيقة'],
      topic: 'over',
      explanation: 'لا أحد يصدّق أنّ الحقيبة تزن طنّاً.',
    ),
    FillBlankExercise(
      sentence: 'Ich habe ___ Mal angerufen, und du gehst nie ran!',
      translation: 'اتّصلت ألف مرّة وأنت لا تردّ أبداً!',
      answer: 'tausend',
      distractors: ['zwei', 'kein'],
      topic: 'over',
      explanation: 'رقم مبالغ فيه للتعبير عن الغضب.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Ich warte schon eine ___!]] (دهراً)',
      answer: 'Ewigkeit',
      topic: 'over',
      explanation: '[[eine Ewigkeit]] = دهر، مبالغة شائعة.',
    ),
    MultipleChoiceExercise(
      prompt: 'على ماذا تدلّ علامتا الاقتباس هنا؟',
      german: 'Der „Experte“ kannte nicht einmal den Namen.',
      answer: 'الكاتب لا يعتبره خبيراً',
      distractors: ['هو خبير معروف', 'هذا عنوان كتاب'],
      topic: 'written',
      explanation: 'علامتا الاقتباس تسخران من الكلمة.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نعرف السخرية في نصّ مكتوب؟',
      answer: 'نقارن الكلام بالواقع في النصّ',
      distractors: ['نعدّ الكلمات', 'نبحث عن علامة خاصّة دائماً'],
      topic: 'written',
      explanation: 'لا نبرة في الكتابة، فالسياق هو الدليل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة ساخرة هنا؟',
      german: '(Das Zimmer hat kein Fenster.)',
      answer: 'Die Aussicht ist herrlich.',
      distractors: ['Das Zimmer ist dunkel.', 'Hier fehlt ein Fenster.'],
      optionsAreGerman: true,
      topic: 'written',
      explanation: 'بلا نافذة لا يوجد منظر: الكلام عكس الواقع.',
    ),
    WordOrderExercise(
      sentence: 'Unser „Meerblick“ war ein kleines Poster.',
      translation: '«إطلالتنا على البحر» كانت ملصقاً صغيراً.',
      topic: 'written',
      explanation: 'علامتا الاقتباس تكشفان السخرية.',
    ),
  ],
  words: c1IronyWords,
);
