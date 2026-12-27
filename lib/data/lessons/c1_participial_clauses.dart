import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_participial_clauses.dart';

const c1ParticipialClauses = Lesson(
  id: 'c1-19-participial-clauses',
  levelCode: 'C1',
  title: 'جمل Partizip: kaum angekommen, …',
  titleGerman: 'Partizipialsätze',
  sections: [
    ExplanationSection(
      title: 'جملة بلا أداة ولا فاعل',
      body: 'نحذف الفاعل والفعل المساعد، ويبقى [[Partizip]] في آخر العبارة:',
      phrases: [
        Phrase('Kaum angekommen, rief sie an.', 'ما إن وصلت حتى اتّصلت.'),
        Phrase(
          'Von allen geliebt, starb er 1890.',
          'مات سنة 1890 محبوباً من الجميع.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'من الفاعل؟',
      body:
          'فاعل [[Partizip]] هو نفسه فاعل الجملة الرئيسية. وإلا فالجملة '
          'خاطئة أو مضحكة:',
      phrases: [
        Phrase(
          'Laut singend, lief er durch den Regen.',
          'ركض تحت المطر وهو يغنّي بصوت عالٍ.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'Partizip I أم II؟',
      body:
          'Partizip I: في الوقت نفسه ([[singend]]). Partizip II: حدث انتهى '
          'أو معنى مبني للمجهول ([[angekommen, geliebt]]):',
      phrases: [
        Phrase(
          'In Rom geboren, wuchs sie in Wien auf.',
          'وُلدت في روما وكبرت في فيينا.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'تعابير ثابتة',
      body:
          'لا تتبع قاعدة الفاعل: [[genau betrachtet]] · [[offen gesagt]] · '
          '[[streng genommen]] · [[abgesehen von]] + Dativ:',
      phrases: [
        Phrase(
          'Offen gesagt, gefällt mir das Buch nicht.',
          'بصراحة، لا يعجبني الكتاب.',
        ),
        Phrase(
          'Abgesehen vom Wetter war die Reise schön.',
          'باستثناء الطقس كانت الرحلة جميلة.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Vom Fernweh getrieben, verließ er das Dorf.',
      'غادر القرية يدفعه الشوق إلى البعيد.',
    ),
    Phrase(
      'Ein Lied summend, packte sie den Koffer.',
      'حزمت الحقيبة وهي تدندن بأغنية.',
    ),
    Phrase(
      'Streng genommen ist das kein Roman.',
      'بالمعنى الصارم هذه ليست رواية.',
    ),
    Phrase('Kaum eingeschlafen, wurde er geweckt.', 'ما إن نام حتى أُوقظ.'),
    Phrase(
      'Auf den Stock gestützt, ging der Alte weiter.',
      'واصل الشيخ المشي متّكئاً على عصاه.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Kaum zu Hause ___, schlief er ein.',
      translation: 'ما إن وصل إلى البيت حتى نام.',
      answer: 'angekommen',
      distractors: ['ankommend', 'ankam'],
      explanation: 'الوصول انتهى قبل النوم: Partizip II.',
    ),
    FillBlankExercise(
      sentence: 'Laut ___, rannten die Kinder ins Wasser.',
      translation: 'ركض الأطفال إلى الماء وهم يضحكون بصوت عالٍ.',
      answer: 'lachend',
      distractors: ['gelacht', 'lachten'],
      explanation: 'في الوقت نفسه: Partizip I.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الجملة المقابلة؟',
      german: 'In Prag geboren, zog er früh nach Berlin.',
      answer: 'Er wurde in Prag geboren und zog früh nach Berlin.',
      distractors: [
        'Er zog nach Prag und wurde in Berlin geboren.',
        'Seine Eltern wurden in Prag geboren.',
      ],
      optionsAreGerman: true,
      explanation: 'فاعل [[Partizip]] هو [[er]]، فاعل الجملة الرئيسية.',
    ),
    WordOrderExercise(
      sentence: 'Offen gesagt, habe ich keine Lust.',
      translation: 'بصراحة، ليست لي رغبة.',
      explanation:
          '[[offen gesagt]] جملة مختصرة (إذا قلنا بصراحة) وتأخذ المكان الأول، '
          'فيأتي بعدها الفعل ثم الفاعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بحرف جر: [[Abgesehen ___ einem kleinen Fehler ist alles '
          'richtig.]]',
      answer: 'von',
      explanation: 'المعنى نفسه: [[abgesehen von]] + Dativ.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Von der Reise ___, legte sie sich hin.',
      translation: 'استلقت متعبة من الرحلة.',
      answer: 'erschöpft',
      distractors: ['erschöpfend', 'erschöpfte'],
      topic: 'form',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة المنطق؟',
      answer: 'Kaum erwacht, trank er Kaffee.',
      distractors: [
        'Kaum erwacht, war der Kaffee kalt.',
        'Kaum erwacht, klingelte das Telefon laut.',
      ],
      optionsAreGerman: true,
      topic: 'subject',
    ),
    FillBlankExercise(
      sentence: '___ gesagt, war der Film schlecht.',
      translation: 'بصراحة، كان الفيلم سيّئاً.',
      answer: 'Offen',
      distractors: ['Genau', 'Laut'],
      topic: 'fixed',
    ),
    FillBlankExercise(
      sentence: 'Abgesehen von ___ Preis gefällt mir die Wohnung.',
      translation: 'باستثناء السعر تعجبني الشقّة.',
      answer: 'dem',
      distractors: ['den', 'der'],
      topic: 'except',
    ),
    WordOrderExercise(
      sentence: 'Kaum gestartet, landete das Flugzeug wieder.',
      translation: 'ما إن أقلعت الطائرة حتى هبطت من جديد.',
      topic: 'form',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Leise ___, verließ sie das Zimmer.',
      translation: 'غادرت الغرفة وهي تبكي بصمت.',
      answer: 'weinend',
      distractors: ['geweint', 'weinte'],
      topic: 'form',
      explanation: 'الحدثان في الوقت نفسه: Partizip I.',
    ),
    FillBlankExercise(
      sentence: 'Von allen ___, saß er allein am Tisch.',
      translation: 'جلس وحده إلى الطاولة وقد تركه الجميع.',
      answer: 'verlassen',
      distractors: ['verlassend', 'verließ'],
      topic: 'form',
      explanation: 'معنى مبني للمجهول: Partizip II.',
    ),
    TypingExercise(
      prompt:
          'أكمل بـPartizip II من [[ankommen]]: [[Endlich ___, tranken wir '
          'Tee.]]',
      answer: 'angekommen',
      topic: 'form',
      explanation: 'حدث انتهى قبل الشرب: [[angekommen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Müde geworden, setzte er sich.',
      distractors: [
        'Müde geworden er, setzte er sich.',
        'Müde werden, setzte er sich.',
      ],
      optionsAreGerman: true,
      topic: 'form',
      explanation: 'لا فاعل داخل عبارة [[Partizip]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من الذي يغنّي؟',
      german: 'Fröhlich singend, begrüßte sie ihren Bruder.',
      answer: 'هي',
      distractors: ['أخوها', 'الاثنان'],
      topic: 'subject',
      explanation: 'فاعل الجملة الرئيسية: [[sie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا هذه الجملة خاطئة؟',
      german: 'Laut bellend, sah ich den Hund.',
      answer: 'يبدو أنّ المتكلّم هو الذي ينبح',
      distractors: ['الفعل ليس في الآخر', 'الزمن خاطئ'],
      topic: 'subject',
      explanation: 'فاعل [[Partizip]] هو [[ich]]، وهذا غير منطقي.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نصحّح الجملة؟',
      german: 'Laut bellend, sah ich den Hund.',
      answer: 'Ich sah den Hund, der laut bellte.',
      distractors: [
        'Ich sah laut bellend den Hund.',
        'Laut gebellt, sah ich den Hund.',
      ],
      optionsAreGerman: true,
      topic: 'subject',
      explanation: 'الموصول يبيّن أنّ الكلب هو الذي ينبح.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Streng ___ ist das keine Pause.]]',
      answer: 'genommen',
      topic: 'fixed',
      explanation:
          'نختصر «إذا أخذنا الأمر بصرامة» بـPartizip II من [[nehmen]]: '
          '[[streng genommen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تعني العبارة؟',
      german: 'Genau betrachtet, ist der Plan riskant.',
      answer: 'إذا دقّقنا النظر',
      distractors: ['إذا لم ننظر', 'بصراحة'],
      topic: 'fixed',
      explanation: '[[genau betrachtet]] = عند التدقيق.',
    ),
    FillBlankExercise(
      sentence: 'Offen ___, habe ich Angst.',
      translation: 'بصراحة، أنا خائف.',
      answer: 'gesagt',
      distractors: ['sagend', 'sagen'],
      topic: 'fixed',
      explanation:
          'نختصر «إذا قلت بصراحة» بـPartizip II من [[sagen]]، لا بالمصدر: '
          '[[offen gesagt]].',
    ),
    WordOrderExercise(
      sentence: 'Streng genommen hast du völlig recht.',
      translation: 'بالمعنى الصارم معك كل الحق.',
      topic: 'fixed',
      explanation: 'التعبير أولاً، ثم الفعل.',
    ),
    FillBlankExercise(
      sentence: 'Abgesehen ___ Lärm war das Hotel gut.',
      translation: 'باستثناء الضجيج كان الفندق جيّداً.',
      answer: 'vom',
      distractors: ['den', 'mit'],
      topic: 'except',
      explanation: 'التحويل: [[von dem → vom]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Abgesehen von Tim kamen alle.',
      answer: 'تيم وحده لم يأتِ',
      distractors: ['تيم وحده جاء', 'تيم جاء مع الجميع'],
      topic: 'except',
      explanation: '[[abgesehen von]] = باستثناء.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[___ von den Kosten ist die Idee gut.]]',
      answer: 'Abgesehen',
      topic: 'except',
      explanation:
          '[[absehen von]] تعني «يستثني»، وPartizip II منها [[abgesehen]]، '
          'وبعده [[von]] + Dativ: [[abgesehen von]].',
    ),
    WordOrderExercise(
      sentence: 'Abgesehen von Montag bin ich immer hier.',
      translation: 'باستثناء الاثنين أنا هنا دائماً.',
      topic: 'except',
      explanation: 'العبارة أولاً، ثم الفعل [[bin]].',
    ),
  ],
  words: c1ParticipialClausesWords,
);
