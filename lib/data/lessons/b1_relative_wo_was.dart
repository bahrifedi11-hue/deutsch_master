import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_relative_wo_was.dart';

const b1RelativeWoWas = Lesson(
  id: 'b1-30-relative-wo-was',
  levelCode: 'B1',
  title: 'المدينة والريف: wo و was',
  titleGerman: 'Relativsätze mit wo und was',
  sections: [
    ExplanationSection(
      title: 'wo: بعد المكان',
      body:
          'بعد مكان يمكن أن نستعمل [[wo]] بدل الحرف مع الضمير.\n'
          'ومع أسماء المدن والبلدان بلا أداة نستعمل [[wo]] فقط: [[Er lebt '
          'in Bremen, wo seine Eltern ein Geschäft haben.]]',
      phrases: [
        Phrase('die Stadt, wo ich geboren bin', 'المدينة التي وُلدت فيها'),
        Phrase(
          'die Stadt, in der ich geboren bin',
          'المدينة التي وُلدت فيها (المعنى نفسه)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'was: بعد كلمات عامّة',
      body:
          'بعد [[alles, nichts, etwas, vieles, das]] نستعمل [[was]].\n'
          'وبعد صيغة التفضيل المستعملة اسماً: [[Das Schönste, was ich '
          'gesehen habe, war das Meer.]]',
      phrases: [
        Phrase('Das ist alles, was ich weiß.', 'هذا كلّ ما أعرفه.'),
        Phrase('Es gibt nichts, was ihm gefällt.', 'لا يوجد شيء يعجبه.'),
      ],
    ),
    ExplanationSection(
      title: 'was: بعد جملة كاملة',
      body:
          'إذا كان الكلام عن الجملة كلّها، لا عن اسم واحد، نستعمل [[was]] '
          '(وهذا / الأمر الذي):',
      phrases: [
        Phrase(
          'Er kam zu spät, was mich ärgerte.',
          'وصل متأخّراً، وهذا أزعجني.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'انتبه',
      body:
          'بعد اسم عادي لا نستعمل [[was]]: [[das Haus, das ich kaufe]]، لا '
          '[[das Haus, was ich kaufe]].',
    ),
  ],
  examples: [
    Phrase(
      'Das ist der Platz, wo wir uns immer treffen.',
      'هذا هو المكان الذي نلتقي فيه دائماً.',
    ),
    Phrase(
      'Ich habe alles gekauft, was auf der Liste steht.',
      'اشتريت كلّ ما في القائمة.',
    ),
    Phrase(
      'Sie zog nach Graz, wo sie Arbeit fand.',
      'انتقلت إلى غراتس حيث وجدت عملاً.',
    ),
    Phrase(
      'Auf dem Land ist es ruhig, was mir sehr gefällt.',
      'الريف هادئ، وهذا يعجبني كثيراً.',
    ),
    Phrase(
      'Das Beste, was es hier gibt, ist die frische Luft.',
      'أفضل ما هنا هو الهواء النقيّ.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das ist das Dorf, ___ meine Großeltern leben.',
      translation: 'هذه هي القرية التي يعيش فيها جدّي وجدّتي.',
      answer: 'wo',
      distractors: ['was', 'das'],
      explanation: 'القرية مكان يعيشان فيه: [[wo]] (أو [[in dem]]).',
    ),
    FillBlankExercise(
      sentence: 'Das ist alles, ___ ich habe.',
      translation: 'هذا كلّ ما عندي.',
      answer: 'was',
      distractors: ['das', 'wo'],
      explanation: 'بعد [[alles]] نستعمل [[was]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Sie hat die Prüfung bestanden, ___.]]',
      answer: 'was alle freut',
      distractors: ['das alle freut', 'wo alle freut'],
      optionsAreGerman: true,
      explanation: 'الكلام عن الجملة كلّها (النجاح): [[was]].',
    ),
    WordOrderExercise(
      sentence: 'Es gibt nichts, was er nicht kann.',
      translation: 'لا يوجد شيء لا يستطيع فعله.',
      explanation: 'بعد [[nichts]] يأتي [[was]]، والفعل [[kann]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er wohnt in Köln, ___ auch sein Bruder lebt.]]',
      answer: 'wo',
      explanation: 'بعد اسم مدينة بلا أداة: [[wo]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ich mag Orte, ___ es ruhig ist.',
      translation: 'أحبّ الأماكن الهادئة.',
      answer: 'wo',
      distractors: ['was', 'die'],
      topic: 'wo',
    ),
    FillBlankExercise(
      sentence: 'Gibt es etwas, ___ du brauchst?',
      translation: 'هل تحتاج إلى شيء؟',
      answer: 'was',
      distractors: ['das', 'wo'],
      topic: 'was-word',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er hat mich nicht gegrüßt, was ich komisch finde.',
      distractors: [
        'Er hat mich nicht gegrüßt, das ich komisch finde.',
        'Er hat mich nicht gegrüßt, was finde ich komisch.',
      ],
      optionsAreGerman: true,
      topic: 'was-sentence',
    ),
    FillBlankExercise(
      sentence: 'Der Park, ___ neben der Schule liegt, ist neu.',
      translation: 'الحديقة التي بجانب المدرسة جديدة.',
      answer: 'der',
      distractors: ['was', 'wo'],
      topic: 'which',
    ),
    WordOrderExercise(
      sentence: 'Das ist das Schönste, was ich je gesehen habe.',
      translation: 'هذا أجمل ما رأيته في حياتي.',
      topic: 'was-word',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Wir fahren nach Italien, ___ immer die Sonne scheint.',
      translation: 'نسافر إلى إيطاليا حيث الشمس مشرقة دائماً.',
      answer: 'wo',
      distractors: ['was', 'das'],
      topic: 'wo',
      explanation: 'بعد اسم بلد بلا أداة: [[wo]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة لها نفس المعنى؟',
      german: 'das Café, wo wir uns treffen',
      answer: 'das Café, in dem wir uns treffen',
      distractors: [
        'das Café, das wir uns treffen',
        'das Café, für das wir uns treffen',
      ],
      optionsAreGerman: true,
      topic: 'wo',
      explanation: '[[wo]] هنا = [[in dem]]: المكان الذي نلتقي فيه.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Das ist die Straße, ___ ich als Kind gespielt habe.]] '
          '(حيث)',
      answer: 'wo',
      topic: 'wo',
      explanation: 'مكان: [[wo]].',
    ),
    WordOrderExercise(
      sentence: 'Kennst du einen Ort, wo man gut essen kann?',
      translation: 'هل تعرف مكاناً يأكل فيه المرء جيّداً؟',
      topic: 'wo',
      explanation: '[[wo]] بعد الفاصلة، وفي الآخر [[essen kann]].',
    ),
    FillBlankExercise(
      sentence: 'Vieles, ___ in der Zeitung steht, ist interessant.',
      translation: 'كثير ممّا في الصحيفة مثير للاهتمام.',
      answer: 'was',
      distractors: ['die', 'wo'],
      topic: 'was-word',
      explanation: 'بعد [[vieles]] نستعمل [[was]].',
    ),
    FillBlankExercise(
      sentence: 'Das, ___ du sagst, stimmt.',
      translation: 'ما تقوله صحيح.',
      answer: 'was',
      distractors: ['das', 'wo'],
      topic: 'was-word',
      explanation: 'بعد [[das]] (ذلك): [[was]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich glaube nichts, was er sagt.',
      distractors: [
        'Ich glaube nichts, das sagt er.',
        'Ich glaube nichts, wo er sagt.',
      ],
      optionsAreGerman: true,
      topic: 'was-word',
      explanation: 'بعد [[nichts]]: [[was]]، والفعل في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Wichtigste, ___ ich gelernt habe, ist Geduld.]]',
      answer: 'was',
      topic: 'was-word',
      explanation: 'بعد صيغة التفضيل المستعملة اسماً: [[was]].',
    ),
    FillBlankExercise(
      sentence: 'Der Bus kam nicht, ___ mich nervös machte.',
      translation: 'لم تأتِ الحافلة، وهذا وتّرني.',
      answer: 'was',
      distractors: ['der', 'wo'],
      topic: 'was-sentence',
      explanation: 'ما وتّرني هو الأمر كلّه، لا الحافلة: [[was]].',
    ),
    MultipleChoiceExercise(
      prompt: 'إلى ماذا يعود [[was]]؟',
      german: 'Sie hilft mir immer, was ich nett finde.',
      answer: 'إلى الجملة كلّها',
      distractors: ['إلى [[sie]]', 'إلى [[mir]]'],
      topic: 'was-sentence',
      explanation: 'اللطيف هو أنّها تساعدني دائماً.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er hat Deutsch gelernt, ___ ihm im Beruf hilft.]]',
      answer: 'was',
      topic: 'was-sentence',
      explanation: 'الكلام عن الجملة كلّها: [[was]].',
    ),
    WordOrderExercise(
      sentence: 'Er ruft nie an, was mich traurig macht.',
      translation: 'لا يتّصل أبداً، وهذا يحزنني.',
      topic: 'was-sentence',
      explanation: '[[was]] بعد الفاصلة، والفعل [[macht]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Das Buch, ___ ich lese, ist spannend.',
      translation: 'الكتاب الذي أقرؤه مشوّق.',
      answer: 'das',
      distractors: ['was', 'wo'],
      topic: 'which',
      explanation: 'بعد اسم عادي نستعمل ضمير الموصول [[das]]، لا [[was]].',
    ),
    MultipleChoiceExercise(
      prompt:
          'أيّ كلمة تناسب؟ [[Die Stadt, ___ mir am besten gefällt, ist '
          'Wien.]]',
      answer: 'die',
      distractors: ['wo', 'was'],
      optionsAreGerman: true,
      topic: 'which',
      explanation:
          'هنا المدينة هي الفاعل ([[die Stadt gefällt mir]])، وليست مكاناً '
          'يحدث فيه شيء.',
    ),
    FillBlankExercise(
      sentence: 'Das Haus, ___ ich kaufen will, hat einen Garten.',
      translation: 'للبيت الذي أريد شراءه حديقة.',
      answer: 'das',
      distractors: ['wo', 'was'],
      topic: 'which',
      explanation: '[[das Haus]] مفعول الفعل [[kaufen]]: [[das]].',
    ),
  ],
  words: b1RelativeWoWasWords,
);
