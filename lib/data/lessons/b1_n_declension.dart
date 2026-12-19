import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_n_declension.dart';

const b1NDeclension = Lesson(
  id: 'b1-08-n-declension',
  levelCode: 'B1',
  title: 'مقابلات مع شخصيات: أسماء تأخذ -n',
  titleGerman: 'n-Deklination',
  sections: [
    ExplanationSection(
      title: 'ما هي n-Deklination؟',
      body:
          'بعض الأسماء المذكّرة تأخذ [[-n]] أو [[-en]] في كلّ الحالات ما '
          'عدا Nominativ المفرد:',
      phrases: [
        Phrase('Der Kollege ist nett.', 'الزميل لطيف. (Nominativ)'),
        Phrase('Ich kenne den Kollegen.', 'أعرف الزميل. (Akkusativ)'),
        Phrase('Ich helfe dem Kollegen.', 'أساعد الزميل. (Dativ)'),
        Phrase('das Büro des Kollegen', 'مكتب الزميل (Genitiv)'),
      ],
    ),
    ExplanationSection(
      title: 'أيّ أسماء؟',
      body:
          '1. أشخاص وحيوانات مذكّرة تنتهي بـ[[-e]]: [[der Junge]]، [[der '
          'Kunde]]، [[der Löwe]].\n'
          '2. كلمات بنهايات أجنبية: [[-ist]]، [[-ent]]، [[-ant]]، [[-at]]: '
          '[[der Journalist]]، [[der Student]]، [[der Diplomat]].\n'
          '3. بعض الكلمات القصيرة: [[der Mensch]]، [[der Herr]]، [[der '
          'Nachbar]]، [[der Bauer]].',
    ),
    ExplanationSection(
      title: 'حالات خاصّة',
      body:
          '[[der Herr]] يأخذ في المفرد [[-n]] وفي الجمع [[-en]]: [[den '
          'Herrn]]، [[die Herren]].\n'
          'بعض الأسماء تأخذ في Genitiv [[-ns]]: [[der Name → des Namens]]، '
          '[[der Gedanke → des Gedankens]]، [[der Glaube → des Glaubens]].\n'
          'المؤنّث لا يتغيّر: [[die Kollegin → der Kollegin]].',
    ),
  ],
  examples: [
    Phrase(
      'Die Reporterin spricht mit dem Präsidenten.',
      'تتحدّث الصحفية مع الرئيس.',
    ),
    Phrase('Kennst du den Jungen dort?', 'هل تعرف الولد هناك؟'),
    Phrase('Ich habe Herrn Lang gestern getroffen.', 'التقيت السيّد لانغ أمس.'),
    Phrase(
      'Die Fragen des Journalisten waren schwierig.',
      'كانت أسئلة الصحفي صعبة.',
    ),
    Phrase('Wir haben den Namen des Hotels vergessen.', 'نسينا اسم الفندق.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich habe den ___ nach dem Weg gefragt.',
      translation: 'سألت الولد عن الطريق.',
      answer: 'Jungen',
      distractors: ['Junge', 'Junges'],
      explanation:
          '[[der Junge]] مذكّر ينتهي بـ[[-e]]، فيأخذ [[-n]] في Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Der Student fragt den Professor.',
      distractors: [
        'Den Studenten fragt den Professor.',
        'Der Studenten fragt den Professor.',
      ],
      optionsAreGerman: true,
      explanation: '[[der Student]] هو الفاعل (Nominativ)، فلا يأخذ نهاية.',
    ),
    FillBlankExercise(
      sentence: 'Wir helfen unserem ___.',
      translation: 'نساعد جارنا.',
      answer: 'Nachbarn',
      distractors: ['Nachbar', 'Nachbars'],
      explanation:
          'بعد [[helfen]] تأتي حالة Dativ، و[[der Nachbar]] يأخذ [[-n]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Guten Tag! Ich möchte mit ___ Weber sprechen.]] (السيّد)',
      answer: 'Herrn',
      explanation: 'بعد [[mit]] تأتي حالة Dativ: [[der Herr → Herrn]].',
    ),
    WordOrderExercise(
      sentence: 'Der Reporter stellt dem Präsidenten eine Frage.',
      translation: 'يطرح الصحفي على الرئيس سؤالاً.',
      explanation:
          'الفاعل [[der Reporter]] بلا نهاية، و[[dem Präsidenten]] في '
          'Dativ مع [[-en]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das Geschenk ist für meinen ___ Tim.',
      translation: 'الهدية لزميلي تيم.',
      answer: 'Kollegen',
      distractors: ['Kollege', 'Kolleges'],
      topic: 'acc-dat',
    ),
    FillBlankExercise(
      sentence: 'Im Zoo haben wir einen ___ gesehen.',
      translation: 'رأينا أسداً في حديقة الحيوان.',
      answer: 'Löwen',
      distractors: ['Löwe', 'Löwes'],
      topic: 'acc-dat',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ اسم يأخذ [[-en]] في Akkusativ؟',
      answer: 'der Student',
      distractors: ['der Lehrer', 'der Arzt'],
      optionsAreGerman: true,
      topic: 'which-nouns',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Der Anfang des ___ ist ein A.]] (der Name)',
      answer: 'Namens',
      distractors: ['Namen', 'Names'],
      optionsAreGerman: true,
      topic: 'genitive-special',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Kennen Sie ___ Müller?]] (السيّد)',
      answer: 'Herrn',
      topic: 'acc-dat',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Wir sprechen mit einem ___.',
      translation: 'نتحدّث مع خبير.',
      answer: 'Experten',
      distractors: ['Experte', 'Expertes'],
      topic: 'acc-dat',
      explanation: 'بعد [[mit]] تأتي حالة Dativ: [[einem Experten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich sehe den Polizisten.',
      distractors: ['Ich sehe den Polizist.', 'Ich sehe der Polizisten.'],
      optionsAreGerman: true,
      topic: 'acc-dat',
      explanation:
          '[[der Polizist]] ينتهي بـ[[-ist]]، فيأخذ [[-en]] في Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Der Arzt hilft dem ___.',
      translation: 'يساعد الطبيب المريض.',
      answer: 'Patienten',
      distractors: ['Patient', 'Patients'],
      topic: 'acc-dat',
      explanation: '[[helfen]] + Dativ، و[[-ent]] تأخذ [[-en]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich treffe heute einen ___.]] (der Kunde)',
      answer: 'Kunden',
      topic: 'acc-dat',
      explanation: '[[der Kunde]] في Akkusativ: [[einen Kunden]].',
    ),
    WordOrderExercise(
      sentence: 'Sie schreibt dem Kunden eine E-Mail.',
      translation: 'تكتب للزبون رسالة إلكترونية.',
      topic: 'acc-dat',
      explanation:
          '[[dem Kunden]] في Dativ مع [[-n]]، ثمّ الشيء [[eine E-Mail]].',
    ),
    FillBlankExercise(
      sentence: 'Der ___ gibt ein Interview.',
      translation: 'يُجري الرئيس مقابلة.',
      answer: 'Präsident',
      distractors: ['Präsidenten', 'Präsidents'],
      topic: 'which-nouns',
      explanation: 'هنا الاسم فاعل في Nominativ، فلا يأخذ نهاية.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ اسم لا يأخذ [[-n]] أو [[-en]] في Akkusativ المفرد؟',
      answer: 'der Freund',
      distractors: ['der Mensch', 'der Junge'],
      optionsAreGerman: true,
      topic: 'which-nouns',
      explanation: '[[der Freund → den Freund]]: اسم عادي لا يتغيّر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ نهاية تدلّ على n-Deklination؟',
      answer: '-ist',
      distractors: ['-er', '-or'],
      optionsAreGerman: true,
      topic: 'which-nouns',
      explanation:
          'مثل [[der Tourist → den Touristen]]. أمّا [[der Lehrer]] و[[der '
          'Autor]] فلا يتغيّران في Akkusativ وDativ المفرد.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جنس أسماء n-Deklination؟',
      answer: 'مذكّرة',
      distractors: ['مؤنّثة', 'مؤنّثة ومحايدة'],
      topic: 'which-nouns',
      explanation: 'كلّها تقريباً مذكّرة: [[der Kollege]]، [[der Mensch]].',
    ),
    FillBlankExercise(
      sentence: 'Ich frage meine ___ Lisa.',
      translation: 'أسأل زميلتي ليزا.',
      answer: 'Kollegin',
      distractors: ['Kollegen', 'Kollegins'],
      topic: 'which-nouns',
      explanation: 'المؤنّث لا يتبع هذه القاعدة: [[meine Kollegin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[das Haus des ___]] (der Nachbar)',
      answer: 'Nachbarn',
      distractors: ['Nachbar', 'Nachbares'],
      optionsAreGerman: true,
      topic: 'genitive-special',
      explanation: 'في Genitiv أيضاً [[-n]] بلا [[-s]]: [[des Nachbarn]].',
    ),
    FillBlankExercise(
      sentence: 'Die Stärke seines ___ hat ihm geholfen.',
      translation: 'ساعدته قوّة إيمانه.',
      answer: 'Glaubens',
      distractors: ['Glaube', 'Glauben'],
      topic: 'genitive-special',
      explanation: '[[der Glaube]] يأخذ في Genitiv [[-ns]]: [[des Glaubens]].',
    ),
    TypingExercise(
      prompt: 'اكتب Genitiv: [[der Gedanke → des ___]]',
      answer: 'Gedankens',
      topic: 'genitive-special',
      explanation:
          '[[der Gedanke]] حالة خاصّة تأخذ [[-ns]]: [[des Gedankens]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Zwei ___ warten am Eingang.]] (der Herr)',
      answer: 'Herren',
      distractors: ['Herrn', 'Herr'],
      optionsAreGerman: true,
      topic: 'genitive-special',
      explanation:
          'في الجمع [[-en]]: [[die Herren]]. وفي المفرد [[den Herrn]].',
    ),
    FillBlankExercise(
      sentence: 'Die Antwort des ___ war klar.',
      translation: 'كانت إجابة الصحفي واضحة.',
      answer: 'Journalisten',
      distractors: ['Journalist', 'Journalistens'],
      topic: 'genitive-special',
      explanation: '[[-ist]] تأخذ [[-en]] في Genitiv أيضاً، بلا [[-s]].',
    ),
  ],
  words: b1NDeclensionWords,
);
