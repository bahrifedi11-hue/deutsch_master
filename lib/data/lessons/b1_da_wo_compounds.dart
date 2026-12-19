import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_da_wo_compounds.dart';

const b1DaWoCompounds = Lesson(
  id: 'b1-24-da-wo-compounds',
  levelCode: 'B1',
  title: 'الإعلام والإنترنت: darauf و worauf',
  titleGerman: 'Präpositionaladverbien: darauf und worauf',
  sections: [
    ExplanationSection(
      title: 'للأشياء: da(r) + الحرف',
      body:
          'حين نعرف الشيء ولا نريد تكراره، نضع [[da]] قبل الحرف. وإذا بدأ '
          'الحرف بصوت علّة نضيف [[r]]:',
      phrases: [
        Phrase(
          'Ich warte auf die Antwort. → Ich warte darauf.',
          'أنتظرها (الإجابة).',
        ),
        Phrase(
          'Er spricht über den Film. → Er spricht darüber.',
          'يتحدّث عنه (الفيلم).',
        ),
        Phrase(
          'Sie ist mit dem Handy zufrieden. → Sie ist damit zufrieden.',
          'هي راضية عنه (الهاتف).',
        ),
      ],
    ),
    ExplanationSection(
      title: 'السؤال عن شيء: wo(r) + الحرف',
      body: 'نسأل عن شيء بـ[[wo]] قبل الحرف، مع [[r]] قبل صوت العلّة:',
      phrases: [
        Phrase('Worauf wartest du? – Auf den Bus.', 'ماذا تنتظر؟ – الحافلة.'),
        Phrase('Worüber redet ihr?', 'عمّ تتحدّثون؟'),
        Phrase('Womit schreibst du?', 'بماذا تكتب؟'),
      ],
    ),
    ExplanationSection(
      title: 'للأشخاص: الحرف + الضمير',
      body: 'مع الأشخاص لا نستعمل [[da]] ولا [[wo]]:',
      phrases: [
        Phrase('Auf wen wartest du? – Auf ihn.', 'من تنتظر؟ – أنتظره.'),
        Phrase('Mit wem sprichst du? – Mit ihr.', 'مع من تتكلّم؟ – معها.'),
      ],
    ),
    ExplanationSection(
      title: 'darauf, dass …',
      body:
          'إذا كان الشيء جملة كاملة، نضع [[darauf]] أو [[darüber]] أوّلاً، '
          'ثمّ جملة [[dass]]:\n'
          '[[Ich freue mich darauf, dass du kommst.]]',
    ),
  ],
  examples: [
    Phrase(
      'Worüber habt ihr im Interview gesprochen?',
      'عمّ تحدّثتم في المقابلة؟',
    ),
    Phrase(
      'Ich habe die Nachricht gelesen und mich darüber geärgert.',
      'قرأت الخبر وانزعجت منه.',
    ),
    Phrase('An wen denkst du gerade?', 'في من تفكّر الآن؟'),
    Phrase(
      'Wir freuen uns darauf, dass bald Ferien sind.',
      'نتطلّع إلى أن تأتي العطلة قريباً.',
    ),
    Phrase(
      'Das ist ein gutes Programm. Damit arbeite ich gern.',
      'هذا برنامج جيّد. أحبّ العمل به.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ wartest du? – Auf eine E-Mail.',
      translation: 'ماذا تنتظر؟ – رسالة إلكترونية.',
      answer: 'Worauf',
      distractors: ['Auf wen', 'Darauf'],
      explanation: 'نسأل عن شيء مع [[warten auf]]: [[worauf]].',
    ),
    FillBlankExercise(
      sentence: 'Der Artikel ist interessant. Wir haben lange ___ diskutiert.',
      translation: 'المقال مثير للاهتمام. ناقشناه طويلاً.',
      answer: 'darüber',
      distractors: ['über ihn', 'worüber'],
      explanation:
          'المقال شيء لا شخص، والفعل [[diskutieren über]]: [[darüber]].',
    ),
    MultipleChoiceExercise(
      prompt: 'السؤال عن شخص: أيّ سؤال صحيح؟',
      german: 'Ich denke an meine Schwester.',
      answer: 'An wen denkst du?',
      distractors: ['Woran denkst du an?', 'Daran denkst du?'],
      optionsAreGerman: true,
      explanation: 'الأخت شخص: الحرف + [[wen]].',
    ),
    WordOrderExercise(
      sentence: 'Ich ärgere mich darüber, dass das Internet langsam ist.',
      translation: 'يزعجني أنّ الإنترنت بطيء.',
      explanation: '[[darüber]] يمهّد لجملة [[dass]]، والفعل [[ist]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Ich habe ein neues Handy. Ich bin sehr zufrieden ___.]] '
          '(mit)',
      answer: 'damit',
      explanation: 'شيء مع الحرف [[mit]]: [[damit]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Morgen beginnt der Kurs. Ich freue mich ___.',
      translation: 'تبدأ الدورة غداً. أنا أتطلّع إليها.',
      answer: 'darauf',
      distractors: ['auf sie', 'worauf'],
      topic: 'da',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل السؤال: [[___ sprecht ihr? – Über das Wetter.]]',
      answer: 'Worüber',
      distractors: ['Über wen', 'Darüber'],
      optionsAreGerman: true,
      topic: 'wo',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Das ist Jonas. Ich habe dir ___ erzählt.]]',
      answer: 'von ihm',
      distractors: ['davon', 'wovon'],
      optionsAreGerman: true,
      topic: 'person',
    ),
    FillBlankExercise(
      sentence: 'Sie denkt ___, dass sie morgen früh aufstehen muss.',
      translation: 'تتذكّر أنّ عليها أن تستيقظ باكراً غداً.',
      answer: 'daran',
      distractors: ['woran', 'an'],
      topic: 'da-dass',
    ),
    WordOrderExercise(
      sentence: 'Wir freuen uns darauf, dass ihr uns besucht.',
      translation: 'نتطلّع إلى زيارتكم لنا.',
      topic: 'da-dass',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Das Spiel war toll. Alle reden ___.',
      translation: 'كانت المباراة رائعة. الجميع يتحدّث عنها.',
      answer: 'darüber',
      distractors: ['worüber', 'über sie'],
      topic: 'da',
      explanation: 'المباراة شيء: [[reden über → darüber]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Hier ist ein Messer. Du kannst das Brot ___ '
          'schneiden.]] (mit)',
      answer: 'damit',
      topic: 'da',
      explanation: '[[mit dem Messer → damit]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نكتب [[daran]] وليس [[daan]]؟',
      german: 'denken an → daran',
      answer: 'Weil „an“ mit einem Vokal beginnt.',
      distractors: ['Weil „an“ kurz ist.', 'Weil „denken“ ein Verb ist.'],
      optionsAreGerman: true,
      topic: 'da',
      explanation:
          'إذا بدأ الحرف بصوت علّة نضيف [[r]]: [[daran, darauf, darüber]].',
    ),
    FillBlankExercise(
      sentence: 'Ich brauche deine Hilfe. ___ hängt alles ab.',
      translation: 'أحتاج إلى مساعدتك. كلّ شيء يتوقّف عليها.',
      answer: 'Davon',
      distractors: ['Wovon', 'Darauf'],
      topic: 'da',
      explanation: 'الفعل [[abhängen von]]، والمساعدة شيء: [[davon]].',
    ),
    FillBlankExercise(
      sentence: '___ besteht dieser Saft? – Aus Äpfeln.',
      translation: 'ممّ يتكوّن هذا العصير؟ – من التفّاح.',
      answer: 'Woraus',
      distractors: ['Daraus', 'Aus wem'],
      topic: 'wo',
      explanation: '[[bestehen aus]] والسؤال عن شيء: [[woraus]].',
    ),
    TypingExercise(
      prompt: 'أكمل السؤال: [[___ interessierst du dich? – Für Musik.]] (für)',
      answer: 'Wofür',
      topic: 'wo',
      explanation: 'نسأل عن شيء مع [[für]]: [[wofür]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال يناسب الجواب؟',
      german: 'Er fürchtet sich vor der Prüfung.',
      answer: 'Wovor fürchtet er sich?',
      distractors: ['Vor wem fürchtet er sich?', 'Davor fürchtet er sich?'],
      optionsAreGerman: true,
      topic: 'wo',
      explanation: 'الامتحان شيء: [[wo + vor = wovor]].',
    ),
    WordOrderExercise(
      sentence: 'Worüber hat die Zeitung gestern berichtet?',
      translation: 'عمّ كتبت الصحيفة أمس؟',
      topic: 'wo',
      explanation:
          'كلمة السؤال أوّلاً، ثمّ الفعل [[hat]]، وPartizip II في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Wo bleibt Anna? Ich warte schon lange ___.',
      translation: 'أين آنا؟ أنتظرها منذ وقت طويل.',
      answer: 'auf sie',
      distractors: ['darauf', 'worauf'],
      topic: 'person',
      explanation: 'آنا شخص: الحرف + الضمير.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال يسأل عن شخص؟',
      answer: 'Mit wem telefonierst du?',
      distractors: ['Womit telefonierst du?', 'Worüber telefonierst du?'],
      optionsAreGerman: true,
      topic: 'person',
      explanation: '[[wem]] و[[wen]] للأشخاص، و[[wo-]] للأشياء.',
    ),
    TypingExercise(
      prompt: 'أكمل السؤال: [[Auf ___ wartet ihr? – Auf unsere Lehrerin.]]',
      answer: 'wen',
      topic: 'person',
      explanation: 'شخص مع [[warten auf]] + Akkusativ: [[auf wen]].',
    ),
    FillBlankExercise(
      sentence: 'Mein Chef ist nett. Ich bin zufrieden ___.',
      translation: 'مديري لطيف. أنا راضٍ عنه.',
      answer: 'mit ihm',
      distractors: ['damit', 'womit'],
      topic: 'person',
      explanation: 'المدير شخص: [[mit ihm]]، لا [[damit]].',
    ),
    FillBlankExercise(
      sentence: 'Er ärgert sich ___, dass der Bus zu spät kommt.',
      translation: 'يزعجه أنّ الحافلة متأخّرة.',
      answer: 'darüber',
      distractors: ['über', 'worüber'],
      topic: 'da-dass',
      explanation: '[[sich ärgern über]] قبل جملة [[dass]]: [[darüber]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich warte darauf, dass er anruft.',
      distractors: [
        'Ich warte auf, dass er anruft.',
        'Ich warte worauf, dass er anruft.',
      ],
      optionsAreGerman: true,
      topic: 'da-dass',
      explanation: 'قبل جملة [[dass]] نحتاج إلى [[darauf]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Es hängt ___ ab, ob es regnet.]] (von)',
      answer: 'davon',
      topic: 'da-dass',
      explanation: '[[abhängen von]] قبل جملة فرعية: [[davon]].',
    ),
  ],
  words: b1DaWoCompoundsWords,
);
