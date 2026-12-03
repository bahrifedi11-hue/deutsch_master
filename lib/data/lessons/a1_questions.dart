import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_questions.dart';

const a1Questions = Lesson(
  id: 'a1-05-questions',
  levelCode: 'A1',
  titleArabic: 'الأسئلة ولغة الصف',
  titleGerman: 'Fragen im Kurs',
  sections: [
    ExplanationSection(
      title: 'سؤال نعم/لا: الفعل أولاً',
      body:
          'في السؤال الذي جوابه «نعم» أو «لا» يأتي الفعل في المكان الأول، ثم '
          'الفاعل: [[Hast du ein Heft?]] — [[Ja.]] / [[Nein.]]',
      phrases: [
        Phrase('Verstehst du das?', 'هل تفهم هذا؟'),
        Phrase('Ist die Übung leicht?', 'هل التمرين سهل؟'),
        Phrase('Haben Sie eine Frage?', 'هل عندك سؤال؟'),
      ],
    ),
    ExplanationSection(
      title: 'doch: «بلى»',
      body:
          'إذا كان السؤال منفياً (فيه [[nicht]] أو [[kein]]) وجوابك إثبات، '
          'تقول [[doch]] وليس [[ja]]:\n'
          '[[Hast du keinen Stift?]] — [[Doch!]] (بلى، عندي).\n'
          '[[Hast du keinen Stift?]] — [[Nein.]] (لا، ليس عندي).',
    ),
    ExplanationSection(
      title: 'أدوات استفهام جديدة',
      body:
          'إلى جانب [[wer, was, wo, wie, wann, woher]] من A0:\n'
          '[[wie lange]] للمدّة، و[[wie oft]] للتكرار، و[[was für ein]] لنوع '
          'الشيء.\n'
          '[[wie viel]] لما لا يُعدّ ([[Wie viel Zeit?]])، و[[wie viele]] لما '
          'يُعدّ، والاسم بعدها في الجمع ([[Wie viele Hefte?]]).',
      phrases: [
        Phrase('Wie lange dauert die Pause?', 'كم تستمرّ الاستراحة؟'),
        Phrase('Wie oft hast du Deutsch?', 'كم مرّة عندك درس الألمانية؟'),
        Phrase('Wie viele Seiten hat das Buch?', 'كم صفحة في الكتاب؟'),
        Phrase('Was für ein Buch ist das?', 'ما نوع هذا الكتاب؟'),
      ],
    ),
    ExplanationSection(
      title: 'جمل مفيدة في الصف',
      body: 'إذا لم تفهم شيئاً في الدرس، فهذه الجمل تساعدك.',
      phrases: [
        Phrase('Wie bitte?', 'عفواً؟ (لم أسمع)'),
        Phrase('Noch einmal, bitte.', 'مرّة أخرى، من فضلك.'),
        Phrase('Was bedeutet …?', 'ماذا تعني …؟'),
        Phrase('Wie schreibt man das?', 'كيف يُكتب هذا؟'),
        Phrase('Können Sie das buchstabieren?', 'هل يمكنك تهجئة هذا؟'),
        Phrase('Sprechen Sie bitte langsam.', 'تكلّم ببطء من فضلك.'),
      ],
    ),
  ],
  examples: [
    Phrase('Machst du die Hausaufgaben?', 'هل تحلّ الواجبات؟'),
    Phrase(
      'Ist das richtig? – Nein, da ist ein Fehler.',
      'هل هذا صحيح؟ – لا، فيه خطأ.',
    ),
    Phrase('Verstehst du das nicht? – Doch!', 'ألا تفهم هذا؟ – بلى!'),
    Phrase('Wie lange dauert die Prüfung?', 'كم يستمرّ الامتحان؟'),
    Phrase('Wie viele Wörter lernst du jeden Tag?', 'كم كلمة تتعلّم كل يوم؟'),
    Phrase('Was bedeutet „Tafel“?', 'ماذا تعني «Tafel»؟'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال صحيح؟',
      answer: 'Hast du ein Wörterbuch?',
      distractors: ['Du hast ein Wörterbuch?', 'Hast ein Wörterbuch du?'],
      optionsAreGerman: true,
      explanation: 'في سؤال نعم/لا يأتي الفعل أولاً ثم الفاعل: [[Hast du …?]]',
    ),
    MultipleChoiceExercise(
      prompt: 'أجب بالإثبات:',
      german: 'Hast du keine Hausaufgaben?',
      answer: 'Doch!',
      distractors: ['Ja!', 'Nein!'],
      optionsAreGerman: true,
      explanation:
          'السؤال منفي ([[keine]]) وجوابك إثبات، فتقول [[Doch!]] وليس [[Ja!]]',
    ),
    FillBlankExercise(
      sentence: '___ Seiten hat das Buch?',
      translation: 'كم صفحة في الكتاب؟',
      answer: 'Wie viele',
      distractors: ['Wie viel', 'Wie lange'],
      explanation: 'الصفحات تُعدّ، فنقول [[wie viele]]، والاسم بعدها في الجمع [[Seiten]].',
    ),
    WordOrderExercise(
      sentence: 'Wie lange dauert die Pause?',
      translation: 'كم تستمرّ الاستراحة؟',
      explanation:
          '[[wie lange]] للمدّة، ثم الفعل [[dauert]]، ثم [[die Pause]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لم تسمع المعلّم جيداً. ماذا تقول؟',
      answer: 'Wie bitte?',
      distractors: ['Wie viel?', 'Was für ein?'],
      optionsAreGerman: true,
      explanation: '[[Wie bitte?]] = عفواً؟ نقولها حين لا نسمع أو لا نفهم.',
    ),
  ],
  quiz: [
    WordOrderExercise(
      sentence: 'Verstehen Sie die Aufgabe?',
      translation: 'هل تفهم حضرتك المهمّة؟',
      topic: 'yes-no',
    ),
    MultipleChoiceExercise(
      prompt: 'أجب بالإثبات:',
      german: 'Kommst du nicht mit?',
      answer: 'Doch, ich komme.',
      distractors: ['Ja, ich komme.', 'Nein, ich komme.'],
      optionsAreGerman: true,
      topic: 'yes-no',
    ),
    FillBlankExercise(
      sentence: '___ Zeit hast du?',
      translation: 'كم من الوقت عندك؟',
      answer: 'Wie viel',
      distractors: ['Wie viele', 'Wie oft'],
      topic: 'question-words',
    ),
    FillBlankExercise(
      sentence: '___ hast du Deutsch? – Dreimal pro Woche.',
      translation: 'كم مرّة عندك الألمانية؟ – ثلاث مرّات في الأسبوع.',
      answer: 'Wie oft',
      distractors: ['Wie lange', 'Wie viel'],
      topic: 'question-words',
    ),
    MultipleChoiceExercise(
      prompt: 'تريد أن تعرف معنى كلمة. ماذا تسأل؟',
      answer: 'Was bedeutet das Wort?',
      distractors: ['Wie heißt das Wort?', 'Wo ist das Wort?'],
      optionsAreGerman: true,
      topic: 'classroom',
    ),
  ],
  support: [
    // ── سؤال نعم/لا و doch ──
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال صحيح؟',
      answer: 'Ist die Prüfung schwer?',
      distractors: ['Die Prüfung ist schwer?', 'Ist schwer die Prüfung?'],
      optionsAreGerman: true,
      topic: 'yes-no',
      explanation: 'الفعل أولاً، ثم الفاعل [[die Prüfung]]، ثم الباقي.',
    ),
    WordOrderExercise(
      sentence: 'Hast du einen Bleistift?',
      translation: 'هل عندك قلم رصاص؟',
      topic: 'yes-no',
      explanation: 'سؤال نعم/لا: [[Hast]] أولاً، ثم [[du]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني الجواب [[Doch!]] هنا؟',
      german: 'Lernst du nicht? – Doch!',
      answer: 'بلى، أتعلّم.',
      distractors: ['لا، لا أتعلّم.', 'ربّما أتعلّم.'],
      topic: 'yes-no',
      explanation: '[[Doch]] جواب إثبات على سؤال منفي: بلى، أتعلّم.',
    ),
    FillBlankExercise(
      sentence: 'Hast du kein Papier? – ___, ich habe Papier.',
      translation: 'أليس عندك ورق؟ – بلى، عندي ورق.',
      answer: 'Doch',
      distractors: ['Ja', 'Nein'],
      topic: 'yes-no',
      explanation: 'السؤال منفي بـ[[kein]] والجواب إثبات، فنقول [[Doch]].',
    ),
    FillBlankExercise(
      sentence: 'Ist das dein Heft? – ___, das ist mein Heft.',
      translation: 'هل هذه كرّاستك؟ – نعم، هذه كرّاستي.',
      answer: 'Ja',
      distractors: ['Doch', 'Nein'],
      topic: 'yes-no',
      explanation: 'السؤال غير منفي، فالإثبات بـ[[Ja]]. أما [[Doch]] فبعد سؤال منفي فقط.',
    ),
    // ── أدوات الاستفهام ──
    FillBlankExercise(
      sentence: '___ Kinder sind im Kurs?',
      translation: 'كم طفلاً في الدورة؟',
      answer: 'Wie viele',
      distractors: ['Wie viel', 'Wie oft'],
      topic: 'question-words',
      explanation: 'الأطفال يُعدّون، فنستعمل [[wie viele]].',
    ),
    FillBlankExercise(
      sentence: '___ dauert der Kurs? – Drei Monate.',
      translation: 'كم تستمرّ الدورة؟ – ثلاثة أشهر.',
      answer: 'Wie lange',
      distractors: ['Wie oft', 'Wie viele'],
      topic: 'question-words',
      explanation: 'الجواب مدّة (ثلاثة أشهر)، فالسؤال بـ[[wie lange]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[wie oft]]؟',
      answer: 'كم مرّة',
      distractors: ['كم من الوقت', 'كم عدد'],
      topic: 'question-words',
      explanation: '[[wie oft]] للتكرار: [[Wie oft …? – Jeden Tag.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال صحيح؟',
      answer: 'Wie viel Geld hast du?',
      distractors: ['Wie viele Geld hast du?', 'Wie oft Geld hast du?'],
      optionsAreGerman: true,
      topic: 'question-words',
      explanation: '[[Geld]] (المال) لا يُعدّ قطعةً قطعةً، فنقول [[wie viel]].',
    ),
    WordOrderExercise(
      sentence: 'Was für ein Buch liest du?',
      translation: 'أيّ نوع من الكتب تقرأ؟',
      topic: 'question-words',
      explanation: '[[Was für ein]] للسؤال عن النوع، ثم الفعل [[liest]].',
    ),
    // ── لغة الصف ──
    MultipleChoiceExercise(
      prompt: 'المعلّم يتكلّم بسرعة. ماذا تقول؟',
      answer: 'Sprechen Sie bitte langsam.',
      distractors: ['Sprechen Sie bitte schnell.', 'Sprechen Sie bitte leise.'],
      optionsAreGerman: true,
      topic: 'classroom',
      explanation: '[[langsam]] = ببطء. [[Sprechen Sie bitte langsam.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'لا تعرف كيف تُكتب كلمة. ماذا تسأل؟',
      answer: 'Wie schreibt man das?',
      distractors: ['Wie spät ist es?', 'Wie geht es Ihnen?'],
      optionsAreGerman: true,
      topic: 'classroom',
      explanation: '[[Wie schreibt man das?]] = كيف يُكتب هذا؟',
    ),
    FillBlankExercise(
      sentence: 'Noch ___, bitte.',
      translation: 'مرّة أخرى، من فضلك.',
      answer: 'einmal',
      distractors: ['nicht', 'mal'],
      topic: 'classroom',
      explanation: '[[Noch einmal, bitte.]] نطلب بها التكرار.',
    ),
    FillBlankExercise(
      sentence: 'Können Sie das bitte ___?',
      translation: 'هل يمكنك تهجئة هذا من فضلك؟',
      answer: 'buchstabieren',
      distractors: ['bedeuten', 'ankreuzen'],
      topic: 'classroom',
      explanation: '[[buchstabieren]] = يتهجّى، أي يقول الكلمة حرفاً حرفاً.',
    ),
    TypingExercise(
      prompt: 'اكتب الكلمة الناقصة: [[Was ___ „Tafel“?]] (ماذا تعني؟)',
      answer: 'bedeutet',
      topic: 'classroom',
      explanation: '[[Was bedeutet …?]] = ماذا تعني …؟',
    ),
  ],
  words: a1QuestionsWords,
);
