import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_haben_zu_brauchen.dart';

const b2HabenZuBrauchen = Lesson(
  id: 'b2-42-haben-zu-brauchen',
  levelCode: 'B2',
  title: 'يجب ولا يجب: haben + zu و brauchen + zu',
  titleGerman: 'haben/sein/brauchen + zu',
  sections: [
    ExplanationSection(
      title: 'haben + zu = يجب',
      body: 'الفاعل هو الذي يفعل الشيء. الأسلوب رسمي وفيه أمر:',
      phrases: [
        Phrase('Sie haben die Regeln zu beachten.', 'عليكم مراعاة القواعد.'),
        Phrase('Ich habe noch viel zu tun.', 'ما زال عندي عمل كثير.'),
      ],
    ),
    ExplanationSection(
      title: 'haben + zu أم sein + zu؟',
      body:
          '[[haben + zu]] نشِط: من يفعل. [[sein + zu]] مبني للمجهول: ماذا '
          'يُفعل (الدرس 7):',
      phrases: [
        Phrase(
          'Der Fahrer hat den Ausweis zu zeigen.',
          'على السائق أن يُظهر الهويّة.',
        ),
        Phrase('Der Ausweis ist zu zeigen.', 'يجب إظهار الهويّة.'),
      ],
    ),
    ExplanationSection(
      title: 'nichts zu … haben',
      body: 'تعبير قويّ معناه «ليس لك الحقّ» أو «لا شيء»:',
      phrases: [
        Phrase('Du hast hier nichts zu suchen!', 'لا شأن لك هنا!'),
        Phrase('Er hat uns nichts zu sagen.', 'ليس له أن يأمرنا.'),
      ],
    ),
    ExplanationSection(
      title: 'brauchen + zu',
      body: 'مع نفي أو مع [[nur]]. معناها «لا داعي» أو «يكفي»:',
      phrases: [
        Phrase(
          'Du brauchst nicht zu kommen. = Du musst nicht kommen.',
          'لا داعي لأن تأتي.',
        ),
        Phrase('Sie brauchen nur anzurufen.', 'يكفي أن تتّصلوا.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Alle Freiwilligen haben sich am Eingang zu melden.',
      'على كل المتطوّعين أن يتوجّهوا إلى المدخل.',
    ),
    Phrase(
      'Wir haben heute keine Zeit zu verlieren.',
      'ليس عندنا اليوم وقت نضيّعه.',
    ),
    Phrase('Du brauchst keine Angst zu haben.', 'لا داعي لأن تخاف.'),
    Phrase(
      'Die Sanitäter haben den Verletzten sofort zu versorgen.',
      'على المسعفين أن يعتنوا بالجريح فوراً.',
    ),
    Phrase('Ihr braucht nur zu warten.', 'يكفي أن تنتظروا.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Jeder Mitarbeiter ___ pünktlich zu sein.',
      translation: 'على كل موظّف أن يأتي في الموعد.',
      answer: 'hat',
      distractors: ['ist', 'muss'],
      explanation: 'الفاعل يفعل الشيء بنفسه، وبعده [[zu]]: [[hat … zu]].',
    ),
    FillBlankExercise(
      sentence: 'Du ___ dich nicht zu entschuldigen.',
      translation: 'لا داعي لأن تعتذر.',
      answer: 'brauchst',
      distractors: ['musst', 'sollst'],
      explanation:
          'مع نفي و[[zu]]: [[brauchen]]. بعد [[müssen]] لا تأتي [[zu]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Sie haben das Formular auszufüllen.',
      answer: 'Sie müssen das Formular ausfüllen.',
      distractors: [
        'Sie dürfen das Formular nicht ausfüllen.',
        'Sie haben das Formular ausgefüllt.',
      ],
      optionsAreGerman: true,
      explanation: 'المعنى نفسه: [[haben + zu]] = [[müssen]].',
    ),
    WordOrderExercise(
      sentence: 'Sie brauchen nur hier zu unterschreiben.',
      alsoCorrect: ['Sie brauchen hier nur zu unterschreiben.'],
      translation: 'يكفي أن توقّعوا هنا.',
      explanation: '[[brauchen]] مع [[nur]]، و[[zu]] + المصدر في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Heute ist Sonntag. Du brauchst nicht früh '
          '___.]] (aufstehen مع zu)',
      answer: 'aufzustehen',
      explanation: 'الفعل منفصل، فتأتي [[zu]] في الوسط: [[aufzustehen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Besucher ___ die Taschen zu öffnen.',
      translation: 'على الزوّار أن يفتحوا حقائبهم.',
      answer: 'haben',
      distractors: ['sind', 'müssen'],
      topic: 'haben',
    ),
    FillBlankExercise(
      sentence: 'Die Taschen ___ am Eingang zu öffnen.',
      translation: 'يجب فتح الحقائب عند المدخل.',
      answer: 'sind',
      distractors: ['haben', 'müssen'],
      topic: 'sein',
    ),
    FillBlankExercise(
      sentence: 'Morgen ist frei, ihr ___ nicht zu arbeiten.',
      translation: 'غداً عطلة، لا داعي لأن تعملوا.',
      answer: 'braucht',
      distractors: ['müsst', 'habt keine'],
      topic: 'brauchen',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Du hast mir nichts zu befehlen!',
      answer: 'Du darfst mir keine Befehle geben.',
      distractors: [
        'Du hast mir schon alles befohlen.',
        'Du musst mir etwas befehlen.',
      ],
      optionsAreGerman: true,
      topic: 'nichts',
    ),
    WordOrderExercise(
      sentence: 'Wir haben viel zu besprechen.',
      translation: 'عندنا الكثير لنناقشه.',
      topic: 'haben',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ich ___ heute noch zwei Briefe zu schreiben.',
      translation: 'عليّ أن أكتب رسالتين اليوم.',
      answer: 'habe',
      distractors: ['bin', 'muss'],
      topic: 'haben',
      explanation: 'الفاعل يكتب بنفسه، وبعده [[zu]]: [[habe … zu]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل من كلمة واحدة: [[Ihr müsst leise sein. = Ihr ___ '
          'leise zu sein.]]',
      answer: 'habt',
      topic: 'haben',
      explanation: '[[müssen]] = [[haben + zu]]، ومع [[ihr]]: [[habt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er hat die Tür abzuschließen.',
      distractors: [
        'Er hat die Tür zu abschließen.',
        'Er hat die Tür abschließen zu.',
      ],
      optionsAreGerman: true,
      topic: 'haben',
      explanation: 'الفعل منفصل: [[zu]] في الوسط.',
    ),
    FillBlankExercise(
      sentence: 'Der Müll ___ jeden Abend hinauszubringen.',
      translation: 'يجب إخراج القمامة كل مساء.',
      answer: 'ist',
      distractors: ['hat', 'muss'],
      topic: 'sein',
      explanation: 'القمامة لا تفعل، بل يُفعل بها: [[ist … zu]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة تقول من يفعل الشيء؟',
      answer: 'Der Soldat hat das Zimmer aufzuräumen.',
      distractors: [
        'Das Zimmer ist aufzuräumen.',
        'Das Zimmer wird aufgeräumt.',
      ],
      optionsAreGerman: true,
      topic: 'sein',
      explanation: 'مع [[haben + zu]] الفاعل هو من يفعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى [[sein + zu]]:',
      german: 'Man muss den Antrag heute abgeben.',
      answer: 'Der Antrag ist heute abzugeben.',
      distractors: [
        'Der Antrag hat heute abzugeben.',
        'Der Antrag ist heute zu abgeben.',
      ],
      optionsAreGerman: true,
      topic: 'sein',
      explanation: '[[den Antrag]] يصير فاعلاً، والفعل المنفصل: [[abzugeben]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ___ sich keine Sorgen zu machen.',
      translation: 'لا داعي لأن تقلقوا.',
      answer: 'brauchen',
      distractors: ['müssen', 'sollen'],
      topic: 'brauchen',
      explanation: 'مع نفي و[[zu]]: [[brauchen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Du musst nicht warten.',
      answer: 'Du brauchst nicht zu warten.',
      distractors: ['Du darfst nicht warten.', 'Du hast zu warten.'],
      optionsAreGerman: true,
      topic: 'brauchen',
      explanation: '[[nicht müssen]] = [[nicht brauchen zu]]: لا داعي.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Du brauchst ___ zu klingeln, dann öffne '
          'ich.]] (فقط)',
      answer: 'nur',
      topic: 'brauchen',
      explanation: '[[brauchen]] مع [[nur]]: يكفي أن.',
    ),
    WordOrderExercise(
      sentence: 'Du brauchst mir nicht zu helfen.',
      translation: 'لا داعي لأن تساعدني.',
      topic: 'brauchen',
      explanation: '[[nicht]] قبل [[zu helfen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Sie haben hier nichts zu suchen!',
      answer: 'Gehen Sie bitte weg!',
      distractors: ['Suchen Sie bitte weiter!', 'Hier finden Sie alles.'],
      optionsAreGerman: true,
      topic: 'nichts',
      explanation: 'تعبير قويّ: لا شأن لكم هنا.',
    ),
    FillBlankExercise(
      sentence: 'Das hat mit dir ___ zu tun.',
      translation: 'هذا لا علاقة له بك.',
      answer: 'nichts',
      distractors: ['nicht', 'nie'],
      topic: 'nichts',
      explanation: 'التعبير: [[nichts zu tun haben mit]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Wir haben nichts zu verlieren.',
      answer: 'Es kann uns nichts Schlimmes passieren.',
      distractors: ['Wir haben alles verloren.', 'Wir verlieren immer etwas.'],
      optionsAreGerman: true,
      topic: 'nichts',
      explanation: '[[nichts zu verlieren haben]] = لا يوجد خطر علينا.',
    ),
    WordOrderExercise(
      sentence: 'Er hat hier nichts zu sagen.',
      translation: 'ليس له أي سلطة هنا.',
      topic: 'nichts',
      explanation: '[[nichts]] ثم [[zu sagen]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Die Fahrgäste ___ ihre Fahrkarten zu zeigen.',
      translation: 'على الركّاب أن يُظهروا تذاكرهم.',
      answer: 'haben',
      distractors: ['sind', 'werden'],
      topic: 'haben',
      explanation: 'الركّاب هم من يفعل: [[haben … zu]].',
    ),
  ],
  words: b2HabenZuBrauchenWords,
);
