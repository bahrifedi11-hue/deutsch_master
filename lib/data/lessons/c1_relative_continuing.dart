import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_relative_continuing.dart';

const c1RelativeContinuing = Lesson(
  id: 'c1-17-relative-continuing',
  levelCode: 'C1',
  title: 'الموصول الذي يكمل الجملة كلّها: was و weshalb',
  titleGerman: 'Weiterführende Relativsätze',
  sections: [
    ExplanationSection(
      title: 'الموصول يعود إلى الجملة كلّها',
      body:
          'لا نصف اسماً واحداً بل الحدث كلّه. [[was]] للفاعل أو المفعول، '
          'والفعل في الآخر:',
      phrases: [
        Phrase('Er kam nicht, was uns wunderte.', 'لم يأتِ، وهو ما أدهشنا.'),
      ],
    ),
    ExplanationSection(
      title: 'السبب والنتيجة',
      body: '[[weshalb]] / [[weswegen]] = ولذلك. النتيجة في الجملة الثانية:',
      phrases: [
        Phrase(
          'Der Zug fiel aus, weshalb wir zu spät kamen.',
          'أُلغي القطار، ولذلك تأخّرنا.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'wo(r) + حرف الجر',
      body:
          '[[wodurch]] بواسطة ذلك · [[womit]] وبذلك · [[wogegen]] ضدّ ذلك '
          '· [[woraufhin]] وعلى إثر ذلك · [[worüber]] عن ذلك:',
      phrases: [
        Phrase(
          'Er schrie laut, woraufhin alle aufwachten.',
          'صرخ بصوت عالٍ، فاستيقظ الجميع على إثر ذلك.',
        ),
        Phrase(
          'Die Maschine lief schneller, wodurch die Arbeit leichter wurde.',
          'عملت الآلة أسرع، وبذلك صار العمل أسهل.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المكان',
      body:
          'هذه الجملة تأتي دائماً بعد الجملة الرئيسية، ولا تبدأ الكلام '
          'أبداً:',
      phrases: [
        Phrase(
          'Sie hat gewonnen, worüber wir uns sehr freuen.',
          'لقد فازت، وهو ما يسرّنا كثيراً.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Er meldete ein Patent an, womit niemand gerechnet hatte.',
      'سجّل براءة اختراع، وهو ما لم يتوقّعه أحد.',
    ),
    Phrase(
      'Die Fabrik schloss, weshalb viele Menschen wegzogen.',
      'أُغلق المصنع، ولذلك رحل كثير من الناس.',
    ),
    Phrase(
      'Bücher wurden billiger, was die Bildung veränderte.',
      'صارت الكتب أرخص، وهو ما غيّر التعليم.',
    ),
    Phrase(
      'Der Chef wollte Löhne kürzen, wogegen die Arbeiter '
          'protestierten.',
      'أراد الرئيس تخفيض الأجور، فاحتجّ العمّال على ذلك.',
    ),
    Phrase(
      'Jemand löschte das Licht, woraufhin es ganz still wurde.',
      'أطفأ أحد النور، فساد على إثره صمت تامّ.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Sie hat die Prüfung bestanden, ___ alle freut.',
      translation: 'نجحت في الامتحان، وهو ما يسرّ الجميع.',
      answer: 'was',
      distractors: ['das', 'weshalb'],
      explanation: 'يعود إلى الجملة كلّها وهو فاعل [[freut]]: [[was]].',
    ),
    FillBlankExercise(
      sentence: 'Es regnete stark, ___ das Fest ausfiel.',
      translation: 'نزل مطر غزير، ولذلك أُلغي الحفل.',
      answer: 'weshalb',
      distractors: ['was', 'womit'],
      explanation: 'نتيجة للجملة الأولى: [[weshalb]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er half mir, wofür ich ihm danke.',
      distractors: [
        'Er half mir, wofür danke ich ihm.',
        'Er half mir, für was ich danke ihm.',
      ],
      optionsAreGerman: true,
      explanation: '[[danken für → wofür]]، والفعل في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Er lachte, woraufhin sie den Raum verließ.',
      translation: 'ضحك، فغادرت الغرفة على إثر ذلك.',
      explanation: '[[woraufhin]] تُدخل ردّة الفعل، والفعل في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Er gewann den Preis, ___ er nie gerechnet '
          'hatte.]] (rechnen mit)',
      answer: 'womit',
      explanation: 'التحويل: [[rechnen mit → womit]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Er hat gelogen, ___ mich sehr ärgert.',
      translation: 'لقد كذب، وهو ما يغضبني كثيراً.',
      answer: 'was',
      distractors: ['wer', 'weshalb'],
      topic: 'was',
    ),
    FillBlankExercise(
      sentence: 'Die Straße war gesperrt, ___ wir einen Umweg fuhren.',
      translation: 'كان الشارع مغلقاً، ولذلك سلكنا طريقاً أطول.',
      answer: 'weshalb',
      distractors: ['worüber', 'was'],
      topic: 'weshalb',
    ),
    FillBlankExercise(
      sentence: 'Sie öffnete alle Fenster, ___ es schnell kühl wurde.',
      translation: 'فتحت كل النوافذ، وبذلك برد الجوّ بسرعة.',
      answer: 'wodurch',
      distractors: ['wogegen', 'worüber'],
      topic: 'wo',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er schwieg, was niemand verstand.',
      distractors: [
        'Was niemand verstand, er schwieg.',
        'Er schwieg, was verstand niemand.',
      ],
      optionsAreGerman: true,
      topic: 'place',
    ),
    WordOrderExercise(
      sentence: 'Er kam zu spät, weshalb sie wütend war.',
      translation: 'جاء متأخّراً، ولذلك كانت غاضبة.',
      topic: 'weshalb',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'على ماذا تعود [[was]]؟',
      german: 'Sie hat gekündigt, was ich mutig finde.',
      answer: 'على الجملة كلّها',
      distractors: ['على [[sie]]', 'على اسم محايد قبلها'],
      topic: 'was',
      explanation: 'ما أجده شجاعاً هو الحدث كلّه.',
    ),
    FillBlankExercise(
      sentence: 'Er spricht acht Sprachen, ___ mich beeindruckt.',
      translation: 'يتكلّم ثماني لغات، وهو ما يبهرني.',
      answer: 'was',
      distractors: ['die', 'womit'],
      topic: 'was',
      explanation: 'يعود إلى الجملة كلّها، لا إلى [[Sprachen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Der Bus kam pünktlich, ___ selten '
          'passiert.]]',
      answer: 'was',
      topic: 'was',
      explanation: 'الحدث كلّه هو الفاعل: [[was]].',
    ),
    FillBlankExercise(
      sentence: 'Der Strom fiel aus, ___ die Maschinen stillstanden.',
      translation: 'انقطع التيّار، ولذلك توقّفت الآلات.',
      answer: 'weshalb',
      distractors: ['was', 'worüber'],
      topic: 'weshalb',
      explanation: 'النتيجة بعد السبب.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Sie war krank, weshalb sie fehlte.',
      answer: 'Sie fehlte, weil sie krank war.',
      distractors: [
        'Sie war krank, weil sie fehlte.',
        'Sie fehlte, obwohl sie krank war.',
      ],
      optionsAreGerman: true,
      topic: 'weshalb',
      explanation: '[[weshalb]] تُدخل النتيجة، و[[weil]] السبب.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة المعنى؟',
      answer: 'Es war glatt, weshalb er langsam fuhr.',
      distractors: [
        'Er fuhr langsam, weshalb es glatt war.',
        'Es war glatt, weshalb es Winter war.',
      ],
      optionsAreGerman: true,
      topic: 'weshalb',
      explanation: 'السبب أولاً، ثم النتيجة مع [[weshalb]].',
    ),
    FillBlankExercise(
      sentence: 'Der Lehrer stellte eine Frage, ___ es still wurde.',
      translation: 'طرح المعلّم سؤالاً، فساد الصمت على إثره.',
      answer: 'woraufhin',
      distractors: ['worüber', 'wogegen'],
      topic: 'wo',
      explanation: 'ردّة فعل مباشرة: [[woraufhin]].',
    ),
    FillBlankExercise(
      sentence: 'Sie bekam einen Preis, ___ sie sehr stolz ist.',
      translation: 'نالت جائزة، وهي فخورة بذلك جدّاً.',
      answer: 'worauf',
      distractors: ['worüber', 'womit'],
      topic: 'wo',
      explanation: 'التحويل: [[stolz auf → worauf]].',
    ),
    FillBlankExercise(
      sentence: 'Die Firma will den Park bebauen, ___ viele kämpfen.',
      translation:
          'تريد الشركة البناء في الحديقة العامة، وكثيرون يناضلون ضدّ ذلك.',
      answer: 'wogegen',
      distractors: ['wodurch', 'womit'],
      topic: 'wo',
      explanation: 'التحويل: [[kämpfen gegen → wogegen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Er erzählte einen Witz, ___ alle lachten.]] '
          '(lachen über)',
      answer: 'worüber',
      topic: 'wo',
      explanation: 'التحويل: [[lachen über → worüber]].',
    ),
    WordOrderExercise(
      sentence: 'Sie sagte nichts, was mich sehr überraschte.',
      translation: 'لم تقل شيئاً، وهو ما فاجأني كثيراً.',
      topic: 'was',
      explanation: 'الجملة المكمّلة بعد الفاصلة والفعل في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين تقف الجملة مع [[weshalb]]؟',
      answer: 'بعد الجملة الرئيسية',
      distractors: ['في أول الكلام دائماً', 'وسط الجملة الرئيسية'],
      topic: 'place',
      explanation: 'هي تكمل جملة سبقتها.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das Licht ging aus, was alle erschreckte.',
      distractors: [
        'Was alle erschreckte, das Licht ging aus.',
        'Das Licht, was alle erschreckte ging aus.',
      ],
      optionsAreGerman: true,
      topic: 'place',
      explanation: 'الجملة المكمّلة تأتي بعد الحدث.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er kündigte, weshalb wir jemanden suchen.',
      distractors: [
        'Weshalb wir jemanden suchen, er kündigte.',
        'Er kündigte, weshalb suchen wir jemanden.',
      ],
      optionsAreGerman: true,
      topic: 'place',
      explanation: 'بعد الجملة الرئيسية، والفعل في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Es schneite, weshalb wir zu Hause blieben.',
      translation: 'نزل الثلج، ولذلك بقينا في البيت.',
      topic: 'weshalb',
      explanation: 'بعد [[weshalb]] يذهب الفعل [[blieben]] إلى الآخر.',
    ),
  ],
  words: c1RelativeContinuingWords,
);
