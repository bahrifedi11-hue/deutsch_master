import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_accusative_prepositions.dart';

const a2AccusativePrepositions = Lesson(
  id: 'a2-05-accusative-prepositions',
  levelCode: 'A2',
  titleArabic: 'حروف الجرّ مع Akkusativ',
  titleGerman: 'Präpositionen mit Akkusativ',
  sections: [
    ExplanationSection(
      title: 'دائماً مع Akkusativ',
      body:
          'هذه الحروف تأخذ Akkusativ دائماً. التغيير يظهر في المذكّر فقط: '
          '[[der → den]]، [[ein → einen]].',
      phrases: [
        Phrase('durch den Park', 'عبر'),
        Phrase('für meinen Sohn', 'لـ / من أجل'),
        Phrase('gegen den Verein', 'ضدّ'),
        Phrase('ohne einen Trainer', 'بدون'),
        Phrase('um den See', 'حول'),
        Phrase('bis nächsten Montag', 'حتّى'),
        Phrase('den Fluss entlang', 'على طول (بعد الاسم)'),
      ],
    ),
    ExplanationSection(
      title: 'الضمائر والدمج',
      body:
          'مع الضمائر: [[für mich, ohne dich, gegen ihn]].\n'
          'الدمج في الكلام: [[durch das → durchs]]، [[für das → fürs]]، '
          '[[um das → ums]].',
    ),
  ],
  examples: [
    Phrase(
      'Am Sonntag spielen wir gegen den Tabellenersten.',
      'يوم الأحد نلعب ضدّ متصدّر الترتيب.',
    ),
    Phrase(
      'Ohne meinen Trainer trainiere ich nicht gern.',
      'لا أحبّ التدريب بدون مدرّبي.',
    ),
    Phrase('Wir laufen zweimal um den See.', 'نجري مرّتين حول البحيرة.'),
    Phrase(
      'Das Geschenk ist für den Spieler mit der Nummer zehn.',
      'الهديّة للّاعب صاحب الرقم عشرة.',
    ),
    Phrase(
      'Die Zuschauer gehen durch das Tor ins Stadion.',
      'المتفرّجون يدخلون الملعب عبر البوّابة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wir spielen heute gegen ___ Verein aus Bonn.',
      translation: 'نلعب اليوم ضدّ النادي من بون.',
      answer: 'den',
      distractors: ['dem', 'der'],
      explanation: '[[gegen]] مع Akkusativ: [[der Verein → den Verein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حرف يأخذ Akkusativ؟',
      answer: 'ohne',
      distractors: ['mit', 'bei'],
      optionsAreGerman: true,
      explanation:
          '[[durch, für, gegen, ohne, um]] مع Akkusativ؛ [[mit]] و[[bei]] '
          'مع Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Das Training ist zu schwer für ___.',
      translation: 'التدريب صعب جدّاً بالنسبة لي.',
      answer: 'mich',
      distractors: ['mir', 'ich'],
      explanation: '[[für]] + Akkusativ: [[ich → mich]].',
    ),
    WordOrderExercise(
      sentence: 'Wir laufen jeden Morgen durch den Park.',
      translation: 'نجري كلّ صباح عبر الحديقة.',
      explanation: '[[durch den Park]]: [[der Park]] في Akkusativ.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich gehe nie ohne ___ Handy aus dem Haus.]] (mein)',
      answer: 'mein',
      explanation:
          '[[das Handy]] محايد، وفي Akkusativ لا يتغيّر: [[ohne mein Handy]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Blumen sind für ___ Trainer.',
      translation: 'الورود للمدرّب.',
      answer: 'den',
      distractors: ['dem', 'der'],
      topic: 'accusative-prepositions',
    ),
    FillBlankExercise(
      sentence: 'Ohne ___ Mannschaft kann ich nicht gewinnen.',
      translation: 'بدون الفريق لا أستطيع الفوز.',
      answer: 'die',
      distractors: ['der', 'den'],
      topic: 'accusative-prepositions',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wir fahren mit dem Rad um den See.',
      distractors: [
        'Wir fahren mit den Rad um dem See.',
        'Wir fahren mit dem Rad um dem See.',
      ],
      optionsAreGerman: true,
      topic: 'case-choice',
    ),
    FillBlankExercise(
      sentence: 'Spielst du gegen ___ oder mit mir?',
      translation: 'هل تلعب ضدّي أم معي؟',
      answer: 'mich',
      distractors: ['mir', 'ich'],
      topic: 'accusative-pronouns',
    ),
    FillBlankExercise(
      sentence: 'Das Geschenk ist für ___. Er hat heute Geburtstag.',
      translation: 'الهديّة له. اليوم عيد ميلاده.',
      answer: 'ihn',
      distractors: ['ihm', 'er'],
      topic: 'accusative-pronouns',
    ),
  ],
  support: [
    // ── حروف Akkusativ ──
    FillBlankExercise(
      sentence: 'Wir gehen durch ___ Wald.',
      translation: 'نمشي عبر الغابة.',
      answer: 'den',
      distractors: ['dem', 'der'],
      topic: 'accusative-prepositions',
      explanation: '[[durch]] + Akkusativ: [[den Wald]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wir sitzen ___ den Tisch.]] (حول)',
      answer: 'um',
      distractors: ['durch', 'gegen'],
      optionsAreGerman: true,
      topic: 'accusative-prepositions',
      explanation: '«حول»: [[um]] + Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Ich trinke Kaffee ohne ___.',
      translation: 'أشرب القهوة بدون سكّر.',
      answer: 'Zucker',
      distractors: ['dem Zucker', 'einem Zucker'],
      topic: 'accusative-prepositions',
      explanation: 'بلا أداة مع المواد: [[ohne Zucker]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Tor ist für ___ Fußballverein.]] (unser)',
      answer: 'unseren',
      topic: 'accusative-prepositions',
      explanation: '[[der Verein]] مذكّر، وبعد [[für]]: [[unseren]].',
    ),
    WordOrderExercise(
      sentence: 'Die Kinder laufen um das Haus.',
      translation: 'الأطفال يجرون حول البيت.',
      topic: 'accusative-prepositions',
      explanation: '[[um das Haus]]: المحايد لا يتغيّر في Akkusativ.',
    ),
    // ── Dativ أم Akkusativ؟ ──
    FillBlankExercise(
      sentence: 'Ich fahre mit ___ Fahrrad zum Training.',
      translation: 'أذهب بالدرّاجة إلى التدريب.',
      answer: 'dem',
      distractors: ['das', 'den'],
      topic: 'case-choice',
      explanation: '[[mit]] مع Dativ: [[dem Fahrrad]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حرف يأخذ Dativ؟',
      answer: 'seit',
      distractors: ['für', 'durch'],
      optionsAreGerman: true,
      topic: 'case-choice',
      explanation: '[[seit]] مع Dativ؛ [[für]] و[[durch]] مع Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Nach ___ Spiel gehen wir für eine Stunde ins Café.',
      translation: 'بعد المباراة نذهب ساعة إلى المقهى.',
      answer: 'dem',
      distractors: ['das', 'den'],
      topic: 'case-choice',
      explanation: '[[nach]] مع Dativ: [[dem Spiel]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir spielen gegen ___ Mannschaft aus Kiel.]]',
      answer: 'die',
      topic: 'case-choice',
      explanation: '[[gegen]] + Akkusativ، والمؤنّث لا يتغيّر: [[die]].',
    ),
    WordOrderExercise(
      sentence: 'Ohne den Trainer fahren wir mit dem Bus.',
      translation: 'بدون المدرّب نذهب بالحافلة.',
      topic: 'case-choice',
      explanation: '[[ohne den]] (Akkusativ) و[[mit dem]] (Dativ).',
    ),
    // ── الضمائر بعد حروف Akkusativ ──
    FillBlankExercise(
      sentence: 'Ich habe ein Geschenk für ___, Lisa!',
      translation: 'عندي هديّة لكِ يا ليزا!',
      answer: 'dich',
      distractors: ['dir', 'du'],
      topic: 'accusative-pronouns',
      explanation: '[[für]] + Akkusativ: [[du → dich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ohne ___ gehe ich nicht ins Stadion.]] (بدونكم)',
      answer: 'euch',
      distractors: ['ihr', 'euer'],
      optionsAreGerman: true,
      topic: 'accusative-pronouns',
      explanation: '[[ihr → euch]] في Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Die Fans sind für ___. Sie ist die Beste.',
      translation: 'المشجّعون معها. هي الأفضل.',
      answer: 'sie',
      distractors: ['ihr', 'ihn'],
      topic: 'accusative-pronouns',
      explanation: '[[sie]] في Akkusativ تبقى [[sie]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir spielen heute gegen ___.]] (ضدّكم، ihr)',
      answer: 'euch',
      topic: 'accusative-pronouns',
      explanation: '[[gegen]] + Akkusativ: [[euch]].',
    ),
    FillBlankExercise(
      sentence: 'Das Training ohne ___ ist langweilig, Paul.',
      translation: 'التدريب بدونك مملّ يا باول.',
      answer: 'dich',
      distractors: ['dir', 'du'],
      topic: 'accusative-pronouns',
      explanation: '[[ohne]] + Akkusativ: [[dich]].',
    ),
  ],
  words: a2AccusativePrepositionsWords,
);
