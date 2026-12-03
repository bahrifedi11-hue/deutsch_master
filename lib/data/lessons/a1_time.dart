import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_time.dart';

const a1Time = Lesson(
  id: 'a1-13-time',
  levelCode: 'A1',
  titleArabic: 'الساعة',
  titleGerman: 'Die Uhrzeit',
  sections: [
    ExplanationSection(
      title: 'كم الساعة؟',
      body:
          'نسأل: [[Wie spät ist es?]] أو [[Wie viel Uhr ist es?]]\n'
          'ونجيب: [[Es ist …]]',
    ),
    ExplanationSection(
      title: 'الصيغة الرسمية (24 ساعة)',
      body:
          'في المحطات والمواعيد والراديو نقول الساعة ثم [[Uhr]] ثم الدقائق، '
          'ونعدّ حتى 24:',
      phrases: [
        Phrase('8:00 · acht Uhr', 'الثامنة'),
        Phrase('14:30 · vierzehn Uhr dreißig', 'الثانية والنصف بعد الظهر'),
        Phrase('20:15 · zwanzig Uhr fünfzehn', 'الثامنة والربع مساءً'),
      ],
    ),
    ExplanationSection(
      title: 'الصيغة اليومية',
      body:
          'في الكلام اليومي نعدّ حتى 12، ونستعمل [[nach]] (بعد) و[[vor]] (قبل) '
          'و[[Viertel]] (ربع):',
      phrases: [
        Phrase('8:10 · zehn nach acht', 'الثامنة وعشر دقائق'),
        Phrase('3:15 · Viertel nach drei', 'الثالثة والربع'),
        Phrase('3:45 · Viertel vor vier', 'الرابعة إلا ربعاً'),
        Phrase('11:55 · fünf vor zwölf', 'الثانية عشرة إلا خمساً'),
      ],
    ),
    ExplanationSection(
      title: 'انتبه: halb',
      body:
          '[[halb drei]] = 2:30، وليس 3:30! معناها «نصف الطريق إلى الثالثة».\n'
          'لذلك نذكر دائماً الساعة القادمة: [[halb acht]] = 7:30.',
      phrases: [
        Phrase('2:30 · halb drei', 'الثانية والنصف'),
        Phrase('7:30 · halb acht', 'السابعة والنصف'),
        Phrase('12:30 · halb eins', 'الثانية عشرة والنصف'),
      ],
    ),
    ExplanationSection(
      title: 'في أيّ ساعة؟ um',
      body:
          'نسأل عن موعد شيء بـ[[Um wie viel Uhr …?]] ونجيب بـ[[um]]: '
          '[[Um wie viel Uhr beginnt der Kurs? – Um neun.]]\n'
          'وللمدّة: [[von … bis]]: [[von neun bis zwölf]].',
    ),
  ],
  examples: [
    Phrase(
      'Wie spät ist es? – Es ist halb sieben.',
      'كم الساعة؟ – السادسة والنصف.',
    ),
    Phrase('Der Zug fährt um 17:45 Uhr.', 'القطار ينطلق في 17:45.'),
    Phrase('Ich stehe um Viertel nach sechs auf.', 'أستيقظ في السادسة والربع.'),
    Phrase(
      'Die Pause dauert zwanzig Minuten.',
      'الاستراحة تستغرق عشرين دقيقة.',
    ),
    Phrase(
      'Der Arzt ist von acht bis zwölf da.',
      'الطبيب موجود من الثامنة حتى الثانية عشرة.',
    ),
    Phrase('Sei bitte pünktlich!', 'كن في الموعد من فضلك!'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'كم الساعة؟',
      german: 'Es ist halb fünf.',
      answer: '4:30',
      distractors: ['5:30', '5:00'],
      explanation: '[[halb fünf]] = نصف الطريق إلى الخامسة، أي 4:30.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول 9:15 في الكلام اليومي؟',
      answer: 'Viertel nach neun',
      distractors: ['Viertel vor neun', 'halb zehn'],
      optionsAreGerman: true,
      explanation:
          '15 دقيقة بعد التاسعة = ربع بعد التاسعة: [[Viertel nach neun]].',
    ),
    FillBlankExercise(
      sentence: 'Der Film beginnt ___ acht Uhr.',
      translation: 'الفيلم يبدأ في الساعة الثامنة.',
      answer: 'um',
      distractors: ['am', 'im'],
      explanation: 'مع الساعة نستعمل [[um]]: [[um acht Uhr]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الساعة؟',
      german: 'achtzehn Uhr zwanzig',
      answer: '18:20',
      distractors: ['8:20', '20:18'],
      explanation: 'الصيغة الرسمية: الساعة ([[achtzehn]]) ثم [[Uhr]] ثم الدقائق ([[zwanzig]]).',
    ),
    WordOrderExercise(
      sentence: 'Wie spät ist es jetzt?',
      translation: 'كم الساعة الآن؟',
      explanation: '[[Wie spät ist es?]] أشهر سؤال عن الساعة.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما الساعة؟',
      german: 'einundzwanzig Uhr zehn',
      answer: '21:10',
      distractors: ['10:21', '20:10'],
      topic: 'official',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول 6:45 في الكلام اليومي؟',
      answer: 'Viertel vor sieben',
      distractors: ['Viertel nach sechs', 'Viertel vor sechs'],
      optionsAreGerman: true,
      topic: 'informal',
    ),
    MultipleChoiceExercise(
      prompt: 'كم الساعة؟',
      german: 'Es ist halb zwölf.',
      answer: '11:30',
      distractors: ['12:30', '12:00'],
      topic: 'halb',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول 1:30؟',
      answer: 'halb zwei',
      distractors: ['halb eins', 'eins halb'],
      optionsAreGerman: true,
      topic: 'halb',
    ),
    FillBlankExercise(
      sentence: '___ wie viel Uhr kommt der Bus?',
      translation: 'في أيّ ساعة تأتي الحافلة؟',
      answer: 'Um',
      distractors: ['Am', 'Von'],
      topic: 'um',
    ),
  ],
  support: [
    // ── الرسمية ──
    MultipleChoiceExercise(
      prompt: 'ما الساعة؟',
      german: 'dreizehn Uhr fünfundvierzig',
      answer: '13:45',
      distractors: ['3:45', '13:54'],
      topic: 'official',
      explanation: '[[dreizehn Uhr]] = 13، ثم [[fünfundvierzig]] = 45 دقيقة.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف يقول المذيع 19:05؟',
      answer: 'neunzehn Uhr fünf',
      distractors: ['fünf nach neunzehn Uhr', 'neun Uhr fünfzehn'],
      optionsAreGerman: true,
      topic: 'official',
      explanation: 'الساعة ثم [[Uhr]] ثم الدقائق: [[neunzehn Uhr fünf]].',
    ),
    FillBlankExercise(
      sentence: 'Der Zug fährt um zehn ___ dreißig.',
      translation: 'القطار ينطلق في العاشرة والنصف.',
      answer: 'Uhr',
      distractors: ['halb', 'nach'],
      topic: 'official',
      explanation: 'في الصيغة الرسمية تأتي [[Uhr]] بين الساعة والدقائق.',
    ),
    TypingExercise(
      prompt: 'اكتب الساعة 7:00 بالألمانية: [[sieben ___]]',
      answer: 'Uhr',
      topic: 'official',
      explanation: '7:00 = [[sieben Uhr]].',
    ),
    // ── اليومية ──
    MultipleChoiceExercise(
      prompt: 'كم الساعة؟',
      german: 'zwanzig nach drei',
      answer: '3:20',
      distractors: ['2:40', '3:40'],
      topic: 'informal',
      explanation: '[[nach]] = بعد: عشرون دقيقة بعد الثالثة = 3:20.',
    ),
    MultipleChoiceExercise(
      prompt: 'كم الساعة؟',
      german: 'zehn vor acht',
      answer: '7:50',
      distractors: ['8:10', '8:50'],
      topic: 'informal',
      explanation: '[[vor]] = قبل: عشر دقائق قبل الثامنة = 7:50.',
    ),
    FillBlankExercise(
      sentence: 'Es ist Viertel ___ zwei. (1:45)',
      translation: 'الساعة الثانية إلا ربعاً.',
      answer: 'vor',
      distractors: ['nach', 'halb'],
      topic: 'informal',
      explanation: '1:45 = ربع قبل الثانية: [[Viertel vor zwei]].',
    ),
    TypingExercise(
      prompt: 'أكمل: 4:15 = [[Viertel ___ vier]]',
      answer: 'nach',
      topic: 'informal',
      explanation: 'ربع بعد الرابعة: [[Viertel nach vier]].',
    ),
    // ── halb ──
    MultipleChoiceExercise(
      prompt: 'كم الساعة؟',
      german: 'Es ist halb neun.',
      answer: '8:30',
      distractors: ['9:30', '9:00'],
      topic: 'halb',
      explanation: '[[halb neun]] = نصف الطريق إلى التاسعة = 8:30.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول 5:30؟',
      answer: 'halb sechs',
      distractors: ['halb fünf', 'fünf halb'],
      optionsAreGerman: true,
      topic: 'halb',
      explanation: 'نذكر الساعة القادمة: 5:30 = [[halb sechs]].',
    ),
    FillBlankExercise(
      sentence: 'Wir essen um halb ___. (12:30)',
      translation: 'نأكل في الثانية عشرة والنصف.',
      answer: 'eins',
      distractors: ['zwölf', 'dreizehn'],
      topic: 'halb',
      explanation: '12:30 = نصف الطريق إلى الواحدة: [[halb eins]].',
    ),
    TypingExercise(
      prompt: 'اكتب 9:30 بالكلام اليومي: [[halb ___]]',
      answer: 'zehn',
      topic: 'halb',
      explanation: '9:30 = [[halb zehn]].',
    ),
    // ── um ──
    FillBlankExercise(
      sentence: 'Ich stehe ___ sechs Uhr auf.',
      translation: 'أستيقظ في السادسة.',
      answer: 'um',
      distractors: ['am', 'im'],
      topic: 'um',
      explanation: 'مع الساعة دائماً [[um]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما السؤال المناسب للجواب: [[Um zehn.]]',
      answer: 'Um wie viel Uhr kommst du?',
      distractors: ['Wie lange bleibst du?', 'Wie spät ist es?'],
      optionsAreGerman: true,
      topic: 'um',
      explanation:
          'الجواب يبدأ بـ[[Um]]، فالسؤال عن موعد: [[Um wie viel Uhr …?]]',
    ),
    WordOrderExercise(
      sentence: 'Der Kurs geht von neun bis zwölf.',
      translation: 'الدورة من التاسعة حتى الثانية عشرة.',
      topic: 'um',
      explanation: '[[von … bis]] للبداية والنهاية.',
    ),
  ],
  words: a1TimeWords,
);
