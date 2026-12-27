import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_dative_verbs.dart';

const a2DativeVerbs = Lesson(
  id: 'a2-03-dative-verbs',
  levelCode: 'A2',
  title: 'أفعال تأخذ Dativ',
  titleGerman: 'Verben mit Dativ',
  sections: [
    ExplanationSection(
      title: 'أفعال مع Dativ وحده',
      body:
          'بعض الأفعال تأخذ مفعولها في Dativ، ولو كان في العربية مفعولاً '
          'مباشراً: [[Ich helfe dem Mann.]] (أساعد الرجل)، وليس '
          '[[den Mann]]. احفظها مع [[mir]]:',
      phrases: [
        Phrase('helfen: Hilf mir!', 'يساعد'),
        Phrase('danken: Ich danke dir.', 'يشكر'),
        Phrase('gehören: Das gehört mir.', 'يخصّ'),
        Phrase('schmecken: Das schmeckt mir.', 'يكون لذيذاً'),
        Phrase('fehlen: Du fehlst mir.', 'يفتقد'),
        Phrase('zuhören: Hör mir zu!', 'يُصغي'),
        Phrase('vertrauen, folgen, begegnen', 'يثق، يتبع، يصادف'),
        Phrase('zustimmen, widersprechen', 'يوافق، يعارض'),
      ],
    ),
    ExplanationSection(
      title: 'leidtun و fehlen',
      body:
          'في [[Es tut mir leid.]] (أنا آسف) الشخص في Dativ. وكذلك '
          '[[Was fehlt Ihnen?]] (ممّ تشكو؟) عند الطبيب.\n'
          'مع [[fehlen]] الشيء الناقص هو الفاعل: [[Mir fehlen zwei Euro.]]',
    ),
  ],
  examples: [
    Phrase(
      'Kannst du mir einen Gefallen tun? Hilf mir bitte beim Tragen.',
      'هل تقدّم لي خدمة؟ ساعدني في الحمل من فضلك.',
    ),
    Phrase(
      'Wem gehört der Schlüssel? – Er gehört dem Hausmeister.',
      'لِمَن المفتاح؟ – إنّه للبوّاب.',
    ),
    Phrase(
      'Ich danke meinen Nachbarn für die Hilfe.',
      'أشكر جيراني على المساعدة.',
    ),
    Phrase(
      'Es tut mir leid, der Lärm war gestern zu laut.',
      'آسف، كان الضجيج أمس عالياً جدّاً.',
    ),
    Phrase(
      'Schmeckt dir die Suppe? – Ja, sehr!',
      'هل تعجبك الشوربة؟ – نعم، كثيراً!',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich helfe ___ Nachbarin.',
      translation: 'أساعد الجارة.',
      answer: 'der',
      distractors: ['die', 'den'],
      explanation: '[[helfen]] يأخذ Dativ: [[die Nachbarin → der Nachbarin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يأخذ Dativ؟',
      answer: 'danken',
      distractors: ['besuchen', 'fragen'],
      optionsAreGerman: true,
      explanation:
          '[[danken]] مع Dativ: [[Ich danke dir.]] أمّا [[besuchen]] '
          'و[[fragen]] فمع Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Das Fahrrad gehört ___.',
      translation: 'الدرّاجة لي.',
      answer: 'mir',
      distractors: ['mich', 'ich'],
      explanation: '[[gehören]] مع Dativ: [[mir]].',
    ),
    WordOrderExercise(
      sentence: 'Es tut mir sehr leid.',
      translation: 'أنا آسف جدّاً.',
      explanation: '[[leidtun]]: [[tut … leid]]، والشخص [[mir]] في Dativ.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Hör ___ bitte zu!]] (لي)',
      answer: 'mir',
      explanation: '[[zuhören]] مع Dativ: [[Hör mir zu!]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir danken ___ Hausmeister für die Reparatur.',
      translation: 'نشكر البوّاب على الإصلاح.',
      answer: 'dem',
      distractors: ['den', 'der'],
      topic: 'dative-verbs',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich vertraue meinem Bruder.',
      distractors: ['Ich vertraue meinen Bruder.', 'Ich vertraue mein Bruder.'],
      optionsAreGerman: true,
      topic: 'dative-verbs',
    ),
    FillBlankExercise(
      sentence: 'Entschuldigung, kann ich ___ helfen?',
      translation: 'عفواً، هل أستطيع أن أساعدك؟',
      answer: 'Ihnen',
      distractors: ['Sie', 'Ihr'],
      topic: 'dative-verbs',
    ),
    FillBlankExercise(
      sentence: 'Mir ___ noch zwei Teller für die Party.',
      translation: 'ما زال ينقصني صحنان للحفلة.',
      answer: 'fehlen',
      distractors: ['fehlt', 'fehle'],
      topic: 'fehlen-leidtun',
    ),
    MultipleChoiceExercise(
      prompt: 'تأخّرت عن موعد. ماذا تقول؟',
      answer: 'Es tut mir leid.',
      distractors: ['Es tut mich leid.', 'Ich tue mir leid.'],
      optionsAreGerman: true,
      topic: 'fehlen-leidtun',
    ),
  ],
  support: [
    // ── أفعال مع Dativ ──
    FillBlankExercise(
      sentence: 'Der Kuchen schmeckt ___ Kindern.',
      translation: 'الكعكة تعجب الأطفال.',
      answer: 'den',
      distractors: ['die', 'dem'],
      topic: 'dative-verbs',
      explanation: '[[schmecken]] مع Dativ، والجمع: [[den Kindern]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يأخذ Akkusativ وليس Dativ؟',
      answer: 'besuchen',
      distractors: ['helfen', 'folgen'],
      optionsAreGerman: true,
      topic: 'dative-verbs',
      explanation: '[[besuchen]] مع Akkusativ: [[Ich besuche den Opa.]]',
    ),
    FillBlankExercise(
      sentence: 'Ich stimme ___ zu. Das ist eine gute Idee.',
      translation: 'أوافقك. هذه فكرة جيّدة.',
      answer: 'dir',
      distractors: ['dich', 'du'],
      topic: 'dative-verbs',
      explanation: '[[zustimmen]] مع Dativ: [[dir]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wem gehört die Tasche? – Sie gehört ___ Frau dort.]]',
      answer: 'der',
      topic: 'dative-verbs',
      explanation: '[[gehören]] مع Dativ، و[[die Frau]] مؤنّث: [[der Frau]].',
    ),
    WordOrderExercise(
      sentence: 'Ich bin dem Nachbarn im Treppenhaus begegnet.',
      translation: 'صادفت الجار على الدرج.',
      topic: 'dative-verbs',
      explanation: '[[begegnen]] مع Dativ: [[dem Nachbarn]].',
    ),
    FillBlankExercise(
      sentence: 'Folgen Sie ___ Weg bis zur Kirche.',
      translation: 'اتبع الطريق حتّى الكنيسة.',
      answer: 'dem',
      distractors: ['den', 'der'],
      topic: 'dative-verbs',
      explanation: '[[folgen]] مع Dativ، و[[der Weg]] مذكّر: [[dem Weg]].',
    ),
    FillBlankExercise(
      sentence: 'Die Kinder hören ___ Lehrerin gut zu.',
      translation: 'الأطفال يُصغون إلى المعلّمة جيّداً.',
      answer: 'der',
      distractors: ['die', 'dem'],
      topic: 'dative-verbs',
      explanation: '[[zuhören]] مع Dativ: [[der Lehrerin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول: «أعارض رئيسي»؟',
      answer: 'Ich widerspreche meinem Chef.',
      distractors: [
        'Ich widerspreche meinen Chef.',
        'Ich widerspreche mein Chef.',
      ],
      optionsAreGerman: true,
      topic: 'dative-verbs',
      explanation: '[[widersprechen]] مع Dativ: [[meinem Chef]].',
    ),
    // ── fehlen و leidtun ──
    FillBlankExercise(
      sentence: 'Was ___ Ihnen? – Ich habe Kopfschmerzen.',
      translation: 'ممّ تشكو؟ – عندي صداع.',
      answer: 'fehlt',
      distractors: ['fehlen', 'fehlst'],
      topic: 'fehlen-leidtun',
      explanation: 'السؤال عند الطبيب: [[Was fehlt Ihnen?]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Du fehlst mir.]]؟',
      answer: 'أفتقدك.',
      distractors: ['أنت تنقصك أشياء.', 'أنت مخطئ.'],
      topic: 'fehlen-leidtun',
      explanation: 'مع [[fehlen]] الشخص الذي يشعر بالنقص في Dativ ([[mir]]).',
    ),
    FillBlankExercise(
      sentence: 'Der arme Mann tut ___ leid.',
      translation: 'أشفق على الرجل المسكين.',
      answer: 'mir',
      distractors: ['mich', 'ich'],
      topic: 'fehlen-leidtun',
      explanation: '[[leidtun]] مع Dativ: [[tut mir leid]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Es ___ uns leid, wir kommen zu spät.]]',
      answer: 'tut',
      topic: 'fehlen-leidtun',
      explanation: '[[Es tut uns leid.]]: الفاعل [[es]].',
    ),
    WordOrderExercise(
      sentence: 'Mir fehlt noch ein Stuhl.',
      translation: 'ما زال ينقصني كرسي.',
      topic: 'fehlen-leidtun',
      explanation: 'الشيء الناقص فاعل: [[ein Stuhl]]، والشخص [[mir]].',
    ),
    FillBlankExercise(
      sentence: 'Meine Familie ___ mir sehr.',
      translation: 'أفتقد عائلتي كثيراً.',
      answer: 'fehlt',
      distractors: ['fehle', 'fehlen'],
      topic: 'fehlen-leidtun',
      explanation: 'الفاعل [[meine Familie]] (مفرد): [[fehlt]].',
    ),
    FillBlankExercise(
      sentence: 'Es tut ___ leid, Frau Berger.',
      translation: 'آسف يا سيّدة برغر.',
      answer: 'mir',
      distractors: ['ich', 'mein'],
      topic: 'fehlen-leidtun',
      explanation:
          '[[leidtun]] يطلب Dativ للشخص، والفاعل هو [[es]]: [[Es tut mir '
          'leid.]]',
    ),
  ],
  words: a2DativeVerbsWords,
);
