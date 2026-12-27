import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_work.dart';

const a1Work = Lesson(
  id: 'a1-25-work',
  levelCode: 'A1',
  title: 'العمل والمهن',
  titleGerman: 'Arbeit und Beruf',
  sections: [
    ExplanationSection(
      title: 'المهنة بلا أداة',
      body:
          'مع [[sein]] نقول المهنة دون أداة: [[Ich bin Ingenieurin.]] '
          '[[Er ist Koch.]]\n'
          'والسؤال: [[Was sind Sie von Beruf?]] أو [[Was machst du beruflich?]]',
    ),
    ExplanationSection(
      title: 'المؤنّث بـ -in',
      body:
          'نضيف [[-in]] للمؤنّث، والجمع [[-innen]]:\n'
          '[[der Verkäufer → die Verkäuferin]] · [[der Ingenieur → die Ingenieurin]]\n'
          'وأحياناً يأتي Umlaut: [[der Koch → die Köchin]] · [[der Arzt → die Ärztin]]',
    ),
    ExplanationSection(
      title: 'als: بصفة',
      body:
          'مع [[arbeiten]] نستعمل [[als]] + المهنة دون أداة: '
          '[[Ich arbeite als Fahrer.]] [[Sie arbeitet als Krankenpflegerin.]]',
    ),
    ExplanationSection(
      title: 'أين ومتى؟',
      body: 'نقول أين نعمل ومتى نعمل هكذا:',
      phrases: [
        Phrase('Ich arbeite bei einer Firma.', 'أعمل في شركة.'),
        Phrase('Ich arbeite in einem Büro.', 'أعمل في مكتب.'),
        Phrase(
          'Ich arbeite von acht bis vier.',
          'أعمل من الثامنة إلى الرابعة.',
        ),
        Phrase('Ich arbeite Teilzeit.', 'أعمل بدوام جزئي.'),
        Phrase('Ich bin arbeitslos.', 'أنا عاطل عن العمل.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Was sind Sie von Beruf? – Ich bin Mechaniker.',
      'ما مهنتك؟ – أنا ميكانيكي.',
    ),
    Phrase('Meine Schwester ist Verkäuferin.', 'أختي بائعة.'),
    Phrase(
      'Er arbeitet als Koch in einem Restaurant.',
      'يعمل طبّاخاً في مطعم.',
    ),
    Phrase('Ich mache eine Ausbildung als Friseur.', 'أتكوّن لأصبح حلّاقاً.'),
    Phrase(
      'Sie arbeitet Vollzeit, von neun bis fünf.',
      'تعمل بدوام كامل، من التاسعة إلى الخامسة.',
    ),
    Phrase('Wie viel verdienst du?', 'كم تكسب؟'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich bin Ingenieur.',
      distractors: [
        'Ich bin ein Ingenieur von Beruf als.',
        'Ich bin der Ingenieur.',
      ],
      optionsAreGerman: true,
      explanation: 'المهنة مع [[sein]] بلا أداة: [[Ich bin Ingenieur.]]',
    ),
    FillBlankExercise(
      sentence: 'Sie ist ___ von Beruf.',
      translation: 'هي طبّاخة.',
      answer: 'Köchin',
      distractors: ['Kochin', 'Kochen'],
      explanation: '[[der Koch → die Köchin]]، مع Umlaut.',
    ),
    FillBlankExercise(
      sentence: 'Mein Bruder arbeitet ___ Mechaniker.',
      translation: 'أخي يعمل ميكانيكياً.',
      answer: 'als',
      distractors: ['wie', 'bei'],
      explanation: '[[arbeiten als]] + المهنة.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تسأل شخصاً بأدب عن مهنته؟',
      answer: 'Was sind Sie von Beruf?',
      distractors: ['Wer sind Sie von Beruf?', 'Wo ist Ihr Beruf?'],
      optionsAreGerman: true,
      explanation:
          'نسأل عن المهنة بـ[[von Beruf]]، ومع شخص لا نعرفه نستعمل [[Sie]] '
          'والفعل [[sind]]: [[Was sind Sie von Beruf?]]',
    ),
    WordOrderExercise(
      sentence: 'Ich arbeite von acht bis vier.',
      translation: 'أعمل من الثامنة إلى الرابعة.',
      explanation: '[[von … bis …]] = من … إلى …',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Herr Weber ist ___.',
      translation: 'السيّد فيبر سائق.',
      answer: 'Fahrer',
      distractors: ['ein Fahrer von', 'als Fahrer'],
      topic: 'profession',
    ),
    FillBlankExercise(
      sentence: 'Frau Lind ist ___.',
      translation: 'السيّدة ليند بائعة.',
      answer: 'Verkäuferin',
      distractors: ['Verkäufer', 'Verkäuferinnen'],
      topic: 'feminine',
    ),
    MultipleChoiceExercise(
      prompt: 'ما المؤنّث من [[der Koch]]؟',
      answer: 'die Köchin',
      distractors: ['die Kochin', 'die Kochfrau'],
      optionsAreGerman: true,
      topic: 'feminine',
    ),
    FillBlankExercise(
      sentence: 'Ich arbeite ___ Krankenpfleger im Krankenhaus.',
      translation: 'أعمل ممرّضاً في المستشفى.',
      answer: 'als',
      distractors: ['wie', 'von'],
      topic: 'als',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Ich arbeite Teilzeit bei einer Firma.',
      answer: 'أعمل بدوام جزئي في شركة.',
      distractors: ['أعمل بدوام كامل في مكتب.', 'أبحث عن عمل في شركة.'],
      topic: 'als',
    ),
  ],
  support: [
    // ── المهنة بلا أداة ──
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Meine Mutter ist Ingenieurin.',
      distractors: [
        'Meine Mutter ist eine von Ingenieurin.',
        'Meine Mutter ist die Ingenieurin von Beruf.',
      ],
      optionsAreGerman: true,
      topic: 'profession',
      explanation: 'المهنة بعد [[ist]] بلا أداة.',
    ),
    FillBlankExercise(
      sentence: 'Was ___ du von Beruf?',
      translation: 'ما مهنتك؟',
      answer: 'bist',
      distractors: ['machst', 'hast'],
      topic: 'profession',
      explanation: '[[Was bist du von Beruf?]] مع [[sein]].',
    ),
    WordOrderExercise(
      sentence: 'Was sind Sie von Beruf?',
      translation: 'ما مهنتك (احترام)؟',
      topic: 'profession',
      explanation: '[[Was]] أولاً ثم [[sind]] ثم [[Sie]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er ist ___.]] (ميكانيكي)',
      answer: 'Mechaniker',
      topic: 'profession',
      explanation: 'بلا أداة: [[Er ist Mechaniker.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[arbeitslos]]؟',
      answer: 'عاطل عن العمل',
      distractors: ['يعمل كثيراً', 'في عطلة'],
      topic: 'profession',
      explanation: '[[-los]] = بلا: [[arbeitslos]] = بلا عمل.',
    ),
    // ── المؤنّث ──
    FillBlankExercise(
      sentence: 'Die ___ heißt Frau Brandt.',
      translation: 'المديرة اسمها السيّدة براندت.',
      answer: 'Chefin',
      distractors: ['Chef', 'Chefinnen'],
      topic: 'feminine',
      explanation:
          'المهنة للمرأة: نضيف [[-in]] والأداة [[die]]: [[der Chef → die '
          'Chefin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جمع [[die Ingenieurin]]؟',
      answer: 'die Ingenieurinnen',
      distractors: ['die Ingenieurins', 'die Ingenieure'],
      optionsAreGerman: true,
      topic: 'feminine',
      explanation: '[[-in]] ← [[-innen]] في الجمع.',
    ),
    TypingExercise(
      prompt: 'اكتب المؤنّث من [[Krankenpfleger]]',
      answer: 'Krankenpflegerin',
      topic: 'feminine',
      explanation: 'نضيف [[-in]]: [[Krankenpflegerin]].',
    ),
    FillBlankExercise(
      sentence: 'Meine Tante ist ___.',
      translation: 'خالتي مهندسة.',
      answer: 'Ingenieurin',
      distractors: ['Ingenieur', 'Ingenieurinnen'],
      topic: 'feminine',
      explanation:
          'امرأة واحدة: نضيف [[-in]]. أمّا [[-innen]] فلعدّة نساء: '
          '[[Ingenieurin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما المذكّر من [[die Verkäuferin]]؟',
      answer: 'der Verkäufer',
      distractors: ['der Verkauf', 'der Verkäuferin'],
      optionsAreGerman: true,
      topic: 'feminine',
      explanation: 'نحذف [[-in]]: [[der Verkäufer]].',
    ),
    // ── als ومكان العمل ووقته ──
    FillBlankExercise(
      sentence: 'Sie arbeitet ___ einer Firma in Bremen.',
      translation: 'تعمل في شركة في بريمن.',
      answer: 'bei',
      distractors: ['als', 'von'],
      topic: 'als',
      explanation: 'عند جهة العمل: [[bei einer Firma]].',
    ),
    WordOrderExercise(
      sentence: 'Er arbeitet als Friseur.',
      translation: 'يعمل حلّاقاً.',
      topic: 'als',
      explanation: '[[als]] + المهنة بلا أداة.',
    ),
    MultipleChoiceExercise(
      prompt: 'تعمل 40 ساعة في الأسبوع. ماذا تقول؟',
      answer: 'Ich arbeite Vollzeit.',
      distractors: ['Ich arbeite Teilzeit.', 'Ich bin arbeitslos.'],
      optionsAreGerman: true,
      topic: 'als',
      explanation: '[[Vollzeit]] = دوام كامل.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich arbeite ___ Koch.]] (بصفة)',
      answer: 'als',
      topic: 'als',
      explanation: '[[arbeiten als]] + المهنة.',
    ),
    FillBlankExercise(
      sentence: 'Wir arbeiten von neun ___ fünf.',
      translation: 'نعمل من التاسعة إلى الخامسة.',
      answer: 'bis',
      distractors: ['als', 'um'],
      topic: 'als',
      explanation: '[[von … bis …]] = من … إلى …',
    ),
  ],
  words: a1WorkWords,
);
