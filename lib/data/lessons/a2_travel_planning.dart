import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_travel_planning.dart';

const a2TravelPlanning = Lesson(
  id: 'a2-28-travel-planning',
  levelCode: 'A2',
  title: 'التخطيط للسفر: إلى أين؟ وأين؟',
  titleGerman: 'Reiseplanung: Wohin? und Wo?',
  sections: [
    ExplanationSection(
      title: 'المدن والبلدان بلا أداة',
      body:
          'أغلب المدن والبلدان بلا أداة:\n'
          'إلى أين؟ [[nach]]: [[nach Spanien]]، [[nach Berlin]]\n'
          'أين؟ [[in]]: [[in Spanien]]، [[in Berlin]]',
    ),
    ExplanationSection(
      title: 'البلدان بأداة',
      body:
          'بعض البلدان لها أداة: [[die Türkei]]، [[die Schweiz]]، '
          '[[die USA]]. معها نستعمل [[in]]: Akkusativ للاتّجاه وDativ '
          'للمكان:',
      phrases: [
        Phrase('in die Türkei / in der Türkei', 'إلى تركيا / في تركيا'),
        Phrase('in die Schweiz / in der Schweiz', 'إلى سويسرا / في سويسرا'),
        Phrase('in die USA / in den USA', 'إلى أمريكا / في أمريكا'),
      ],
    ),
    ExplanationSection(
      title: 'البحر والجزر والجبال',
      body:
          'الماء: [[an]]: [[ans Meer]] / [[am Meer]]، [[an die Ostsee]] / '
          '[[an der Ostsee]].\n'
          'الجزر: [[auf]]: [[auf eine Insel]] / [[auf der Insel]].\n'
          'الجبال: [[in die Berge]] / [[in den Bergen]].',
    ),
  ],
  examples: [
    Phrase(
      'Im Sommer fliegen wir nach Marokko.',
      'في الصيف نسافر بالطائرة إلى المغرب.',
    ),
    Phrase('Meine Tante wohnt in der Schweiz.', 'خالتي تسكن في سويسرا.'),
    Phrase(
      'Wir fahren ans Meer und wohnen in einer Ferienwohnung.',
      'نذهب إلى البحر ونسكن في شقّة عطلات.',
    ),
    Phrase(
      'Letztes Jahr waren wir auf einer Insel in Griechenland.',
      'في العام الماضي كنّا في جزيرة في اليونان.',
    ),
    Phrase(
      'Im Winter fahren viele Leute in die Berge.',
      'في الشتاء يذهب كثير من الناس إلى الجبال.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wir fliegen im Mai ___ Italien.',
      translation: 'نسافر بالطائرة في مايو إلى إيطاليا.',
      answer: 'nach',
      distractors: ['in', 'zu'],
      explanation: 'بلد بلا أداة، إلى أين؟ [[nach]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wir machen Urlaub ___ Türkei.]]',
      answer: 'in der',
      distractors: ['nach der', 'in die'],
      optionsAreGerman: true,
      explanation: 'أين؟ والبلد بأداة: [[in der Türkei]].',
    ),
    FillBlankExercise(
      sentence: 'Im August fahren wir ___ Ostsee.',
      translation: 'في أغسطس نذهب إلى بحر البلطيق.',
      answer: 'an die',
      distractors: ['nach der', 'in die'],
      explanation: 'الماء، إلى أين؟ [[an die Ostsee]].',
    ),
    WordOrderExercise(
      sentence: 'Wir wohnen eine Woche auf einer Insel.',
      translation: 'نسكن أسبوعاً في جزيرة.',
      explanation: 'الجزيرة، أين؟ [[auf einer Insel]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir fahren ___ Meer.]] (an + das)',
      answer: 'ans',
      explanation: '[[an das → ans]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Mein Bruder lebt seit zwei Jahren ___ Kanada.',
      translation: 'أخي يعيش في كندا منذ سنتين.',
      answer: 'in',
      distractors: ['nach', 'an'],
      topic: 'countries',
    ),
    FillBlankExercise(
      sentence: 'Nächste Woche fliegen wir ___ Schweiz.',
      translation: 'الأسبوع القادم نسافر إلى سويسرا.',
      answer: 'in die',
      distractors: ['nach der', 'in der'],
      topic: 'countries',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wir fahren nach Spanien.',
      distractors: ['Wir fahren in Spanien.', 'Wir fahren zu Spanien.'],
      optionsAreGerman: true,
      topic: 'countries',
    ),
    FillBlankExercise(
      sentence: 'Im Urlaub waren wir ___ Meer.',
      translation: 'في العطلة كنّا على البحر.',
      answer: 'am',
      distractors: ['ans', 'im'],
      topic: 'water-islands',
    ),
    FillBlankExercise(
      sentence: 'Wir möchten ___ eine Insel fahren.',
      translation: 'نريد أن نذهب إلى جزيرة.',
      answer: 'auf',
      distractors: ['an', 'nach'],
      topic: 'water-islands',
    ),
  ],
  support: [
    // ── البلدان ──
    FillBlankExercise(
      sentence: 'Wir verreisen im Sommer ___ Frankreich.',
      translation: 'نسافر في الصيف إلى فرنسا.',
      answer: 'nach',
      distractors: ['in', 'an'],
      topic: 'countries',
      explanation: 'بلد بلا أداة، إلى أين؟ [[nach]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نقول [[in die]] مع بلد؟',
      answer: 'عندما يكون للبلد أداة ونذهب إليه',
      distractors: ['مع كلّ البلدان', 'عندما نكون فيه'],
      topic: 'countries',
      explanation: '[[in die Türkei]]، لكن [[nach Spanien]].',
    ),
    FillBlankExercise(
      sentence: 'Meine Eltern wohnen ___ Türkei.',
      translation: 'والداي يسكنان في تركيا.',
      answer: 'in der',
      distractors: ['in die', 'nach der'],
      topic: 'countries',
      explanation: 'أين؟ Dativ: [[in der Türkei]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Der Flug ___ Tunis ist schon ausgebucht.]]',
      answer: 'nach',
      topic: 'countries',
      explanation: 'مدينة بلا أداة، إلى أين؟ [[nach]].',
    ),
    WordOrderExercise(
      sentence: 'Wir fliegen nächstes Jahr in die USA.',
      translation: 'نسافر العام القادم إلى أمريكا.',
      topic: 'countries',
      explanation: '[[die USA]] جمع: [[in die USA]].',
    ),
    FillBlankExercise(
      sentence: 'In den Ferien bleibe ich ___ Deutschland.',
      translation: 'في العطلة أبقى في ألمانيا.',
      answer: 'in',
      distractors: ['nach', 'zu'],
      topic: 'countries',
      explanation: 'أين؟ بلد بلا أداة: [[in]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wie lange warst du ___ USA?]]',
      answer: 'in den',
      distractors: ['in die', 'nach den'],
      optionsAreGerman: true,
      topic: 'countries',
      explanation: 'أين؟ جمع في Dativ: [[in den USA]].',
    ),
    // ── الماء والجزر والجبال ──
    FillBlankExercise(
      sentence: 'Der Campingplatz liegt direkt ___ See.',
      translation: 'المخيّم يقع على البحيرة مباشرة.',
      answer: 'am',
      distractors: ['im', 'auf dem'],
      topic: 'water-islands',
      explanation: 'الماء، أين؟ [[am See]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حرف نستعمل مع الجزيرة؟',
      answer: 'auf',
      distractors: ['an', 'nach'],
      optionsAreGerman: true,
      topic: 'water-islands',
      explanation:
          'مع الجزيرة نستعمل [[auf]]: إلى أين؟ Akkusativ [[auf eine Insel]]، '
          'أين؟ Dativ [[auf der Insel]].',
    ),
    FillBlankExercise(
      sentence: 'Am Wochenende fahren wir ___ Berge.',
      translation: 'في نهاية الأسبوع نذهب إلى الجبال.',
      answer: 'in die',
      distractors: ['an die', 'nach die'],
      topic: 'water-islands',
      explanation: 'الجبال، إلى أين؟ [[in die Berge]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir haben zwei Wochen ___ der Ostsee gewohnt.]]',
      answer: 'an',
      topic: 'water-islands',
      explanation: 'الماء، أين؟ [[an der Ostsee]].',
    ),
    WordOrderExercise(
      sentence: 'Im Sommer fahren wir ans Meer.',
      translation: 'في الصيف نذهب إلى البحر.',
      topic: 'water-islands',
      explanation: '[[an das → ans]] للاتّجاه.',
    ),
    FillBlankExercise(
      sentence: 'Auf ___ Insel gibt es keine Autos.',
      translation: 'في الجزيرة لا توجد سيّارات.',
      answer: 'der',
      distractors: ['die', 'den'],
      topic: 'water-islands',
      explanation: 'أين؟ Dativ: [[auf der Insel]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Im Winter waren wir in den Bergen.',
      distractors: [
        'Im Winter waren wir in die Berge.',
        'Im Winter waren wir an den Bergen.',
      ],
      optionsAreGerman: true,
      topic: 'water-islands',
      explanation: 'أين؟ [[in den Bergen]].',
    ),
    FillBlankExercise(
      sentence: 'Wir fahren morgen ___ Nordsee.',
      translation: 'نذهب غداً إلى بحر الشمال.',
      answer: 'an die',
      distractors: ['in die', 'nach der'],
      topic: 'water-islands',
      explanation: 'الماء، إلى أين؟ [[an die Nordsee]].',
    ),
  ],
  words: a2TravelPlanningWords,
);
