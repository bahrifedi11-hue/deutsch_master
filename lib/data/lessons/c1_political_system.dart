import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_political_system.dart';

const c1PoliticalSystem = Lesson(
  id: 'c1-48-political-system',
  levelCode: 'C1',
  title: 'النظام السياسي في البلدان الثلاثة',
  titleGerman: 'Politische Systeme',
  sections: [
    ExplanationSection(
      title: 'المؤسّسات',
      body:
          'ألمانيا: [[der Bundestag, der Bundesrat]]. النمسا: [[der '
          'Nationalrat, der Bundesrat]]. سويسرا: [[der Nationalrat, der '
          'Ständerat]]، و[[der Bundesrat]] هناك هو الحكومة:',
      phrases: [
        Phrase(
          'In der Schweiz besteht die Regierung, der Bundesrat, aus sieben '
              'Mitgliedern.',
          'في سويسرا تتكوّن الحكومة، أي المجلس الاتّحادي، من سبعة أعضاء.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'لغة الدستور',
      body:
          'Passiv ومدد زمنية: [[wird auf vier Jahre gewählt]]، [[wird '
          'vorgeschlagen]]، [[obliegt]] + Dativ:',
      phrases: [
        Phrase(
          'Der Bundestag wird auf vier Jahre gewählt.',
          'يُنتخب البوندستاغ لأربع سنوات.',
        ),
        Phrase(
          'Der Nationalrat in Österreich wird auf fünf Jahre gewählt.',
          'يُنتخب المجلس الوطني في النمسا لخمس سنوات.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الأسلوب الاسمي',
      body: '[[die Wahl des Kanzlers]] بدل [[der Kanzler wird gewählt]]:',
      phrases: [
        Phrase(
          'Die Wahl der Bundeskanzlerin erfolgt durch den Bundestag.',
          'يتمّ انتخاب المستشارة من قبل البوندستاغ.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نقارن بلا حكم',
      body: '[[während]]، [[im Unterschied zu]]، [[ebenso wie]]:',
      phrases: [
        Phrase(
          'Während das Volk in Österreich den Präsidenten direkt wählt, '
              'wählt ihn in Deutschland die Bundesversammlung.',
          'في النمسا ينتخب الشعب الرئيس مباشرة، أمّا في ألمانيا فتنتخبه '
              'الجمعية الاتّحادية.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Alle drei Länder sind föderal aufgebaut.',
      'البلدان الثلاثة كلّها ذات بناء اتّحادي.',
    ),
    Phrase(
      'In der Schweiz gibt es mehrmals im Jahr Volksabstimmungen.',
      'في سويسرا استفتاءات شعبية عدّة مرّات في السنة.',
    ),
    Phrase(
      'Die Gesetze werden vom Parlament beschlossen.',
      'تُقرّ القوانين من قبل البرلمان.',
    ),
    Phrase(
      'Die Wahlbeteiligung lag bei 76 Prozent.',
      'بلغت نسبة المشاركة في الانتخابات 76 بالمئة.',
    ),
    Phrase(
      'Der Bundespräsident hat vor allem repräsentative Aufgaben.',
      'للرئيس الاتّحادي مهامّ تمثيلية قبل كل شيء.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Bundestag wird ___ vier Jahre gewählt.',
      translation: 'يُنتخب البوندستاغ لأربع سنوات.',
      answer: 'auf',
      distractors: ['in', 'seit'],
      explanation: 'مدّة الولاية: [[auf vier Jahre]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأسلوب الاسمي المناسب؟',
      german: 'Das Parlament wird gewählt.',
      answer: 'die Wahl des Parlaments',
      distractors: ['das Parlament der Wahl', 'das gewählte Wort'],
      optionsAreGerman: true,
      explanation: 'الفعل [[wählen]] ← الاسم [[die Wahl]] + Genitiv.',
    ),
    FillBlankExercise(
      sentence:
          '___ Unterschied zu Deutschland ist der Bundesrat in der Schweiz '
          'die Regierung.',
      translation:
          'خلافاً لألمانيا فإنّ المجلس الاتّحادي في سويسرا هو الحكومة.',
      answer: 'Im',
      distractors: ['Am', 'Beim'],
      explanation: 'القالب: [[im Unterschied zu]] + Dativ.',
    ),
    WordOrderExercise(
      sentence: 'Die Gesetze werden vom Parlament beschlossen.',
      translation: 'يقرّ البرلمان القوانين.',
      explanation: 'Passiv: [[werden … beschlossen]]، والفاعل مع [[von]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بأداة: [[___ Nationalrat hat in Österreich 183 '
          'Abgeordnete.]]',
      answer: 'Der',
      explanation: '[[der Rat]] مذكّر، وكذلك كل ما يتركّب معه.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Präsidentin wird ___ sechs Jahre gewählt.',
      translation: 'تُنتخب الرئيسة لستّ سنوات.',
      answer: 'auf',
      distractors: ['vor', 'seit'],
      topic: 'passive',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأسلوب الاسمي المناسب؟',
      german: 'Das Gesetz wird geändert.',
      answer: 'die Änderung des Gesetzes',
      distractors: ['das Gesetz der Änderung', 'das geänderte Wort'],
      optionsAreGerman: true,
      topic: 'nominal',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني [[Bundesrat]] في سويسرا؟',
      answer: 'الحكومة',
      distractors: ['المحكمة', 'الرئيس السابق'],
      topic: 'institutions',
    ),
    FillBlankExercise(
      sentence: 'Während Land A einen König hat, ___ Land B eine Präsidentin.',
      translation: 'في البلد أ ملك، أمّا في البلد ب فرئيسة.',
      answer: 'hat',
      distractors: ['haben', 'habe'],
      topic: 'compare',
    ),
    WordOrderExercise(
      sentence: 'Der Kanzler wird vom Bundestag gewählt.',
      translation: 'ينتخب البوندستاغ المستشار.',
      topic: 'passive',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أيّ مؤسّسة في ألمانيا ينتخبها الشعب مباشرة؟',
      answer: 'der Bundestag',
      distractors: ['der Bundesrat', 'die Bundesversammlung'],
      optionsAreGerman: true,
      topic: 'institutions',
      explanation: 'يختار الشعب نوّاب البوندستاغ.',
    ),
    MultipleChoiceExercise(
      prompt: 'في أيّ بلدين يوجد [[Nationalrat]]؟',
      answer: 'في النمسا وسويسرا',
      distractors: ['في ألمانيا والنمسا', 'في ألمانيا فقط'],
      topic: 'institutions',
      explanation: 'في ألمانيا اسمه [[Bundestag]].',
    ),
    TypingExercise(
      prompt: 'أكمل بأداة: [[___ Bundestag tagt in Berlin.]]',
      answer: 'Der',
      topic: 'institutions',
      explanation: '[[der Tag]] هنا اجتماع، مذكّر.',
    ),
    FillBlankExercise(
      sentence: 'Das neue Gesetz ___ gestern beschlossen.',
      translation: 'أُقرّ القانون الجديد أمس.',
      answer: 'wurde',
      distractors: ['würde', 'hat'],
      topic: 'passive',
      explanation: 'Passiv في الماضي: [[wurde … beschlossen]].',
    ),
    FillBlankExercise(
      sentence: 'Die Minister werden vom Kanzler ___.',
      translation: 'يقترح المستشار الوزراء.',
      answer: 'vorgeschlagen',
      distractors: ['vorschlagen', 'vorschlägt'],
      topic: 'passive',
      explanation: 'المعنى نفسه: Passiv: [[werden]] + Partizip II.',
    ),
    WordOrderExercise(
      sentence: 'Der Präsident wird direkt vom Volk gewählt.',
      translation: 'ينتخب الشعب الرئيس مباشرة.',
      topic: 'passive',
      explanation: 'الفاعل في Passiv مع [[von]] + Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأسلوب الاسمي المناسب؟',
      german: 'Man zählt die Stimmen.',
      answer: 'die Zählung der Stimmen',
      distractors: ['die Stimmen der Zählung', 'die gezählte Wahl'],
      optionsAreGerman: true,
      topic: 'nominal',
      explanation: 'المعنى نفسه: [[zählen]] ← [[die Zählung]].',
    ),
    FillBlankExercise(
      sentence: 'Die ___ des Präsidenten dauerte zwei Tage. (wählen)',
      translation: 'استغرق انتخاب الرئيس يومين.',
      answer: 'Wahl',
      distractors: ['Wähler', 'Auswahl'],
      topic: 'nominal',
      explanation: 'الاسم من [[wählen]]: [[die Wahl]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالاسم من [[gründen]]: [[Die ___ der Partei war 1998.]]',
      answer: 'Gründung',
      topic: 'nominal',
      explanation: 'فعل ← اسم مع [[-ung]].',
    ),
    FillBlankExercise(
      sentence:
          '___ die einen direkt wählen, wählen die anderen über das '
          'Parlament.',
      translation: 'بعضهم ينتخب مباشرة، أمّا الآخرون فعن طريق البرلمان.',
      answer: 'Während',
      distractors: ['Weil', 'Damit'],
      topic: 'compare',
      explanation: '[[während]] للتقابل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تقارن بلا حكم؟',
      answer: 'In A wählt das Volk, in B das Parlament.',
      distractors: ['System A ist viel besser.', 'System B ist lächerlich.'],
      optionsAreGerman: true,
      topic: 'compare',
      explanation: 'نصف الفرق ولا نمدح ولا نذمّ.',
    ),
    FillBlankExercise(
      sentence: 'Ebenso ___ Österreich ist auch Deutschland eine Republik.',
      translation: 'ألمانيا جمهورية مثلها مثل النمسا.',
      answer: 'wie',
      distractors: ['als', 'so'],
      topic: 'compare',
      explanation: 'تشابه: [[ebenso wie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من يراقب من في الفصل بين السلطات؟',
      answer: 'كل سلطة تراقب الأخرى',
      distractors: ['الحكومة تراقب الجميع وحدها', 'لا أحد'],
      topic: 'institutions',
      explanation: 'البرلمان والحكومة والقضاء مستقلّون.',
    ),
    WordOrderExercise(
      sentence: 'Im Unterschied dazu wählt hier das Volk.',
      translation: 'خلافاً لذلك ينتخب الشعب هنا.',
      topic: 'compare',
      explanation: 'الرابط أولاً ثم الفعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نجد Passiv كثيراً؟',
      answer: 'في الدستور والقوانين',
      distractors: ['في رسائل الأصدقاء', 'في الأغاني'],
      topic: 'passive',
      explanation: 'المهمّ هو الإجراء لا الشخص.',
    ),
  ],
  words: c1PoliticalSystemWords,
);
