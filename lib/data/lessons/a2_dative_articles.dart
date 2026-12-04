import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_dative_articles.dart';

const a2DativeArticles = Lesson(
  id: 'a2-01-dative-articles',
  levelCode: 'A2',
  titleArabic: 'حالة Dativ: الأدوات',
  titleGerman: 'Dativ: Artikel',
  sections: [
    ExplanationSection(
      title: 'ما هو Dativ؟',
      body:
          'في جملة [[Ich gebe dem Kind ein Buch.]] شيئان: الكتاب هو المفعول '
          'المباشر (Akkusativ)، والطفل هو الذي يأخذه: المفعول غير المباشر، '
          'وحالته [[Dativ]].\n'
          'نسأل عنه بـ[[Wem?]] (لِمَن؟): [[Wem gibst du das Buch? – Dem Kind.]]',
    ),
    ExplanationSection(
      title: 'أدوات Dativ',
      body:
          'تتغيّر الأداة في Dativ هكذا. وفي الجمع نزيد [[-n]] في آخر الاسم '
          'إذا لم ينتهِ بـ[[-n]] أو [[-s]].',
      phrases: [
        Phrase('der Mann → dem Mann', 'المذكّر'),
        Phrase('die Frau → der Frau', 'المؤنّث'),
        Phrase('das Kind → dem Kind', 'المحايد'),
        Phrase('die Kinder → den Kindern', 'الجمع + n'),
      ],
    ),
    ExplanationSection(
      title: 'einem، einer، meinem',
      body:
          'غير المعرّفة ونفيها وأدوات الملكية لها النهايات نفسها: '
          '[[-em]] للمذكّر والمحايد، و[[-er]] للمؤنّث، و[[-en]] للجمع.',
      phrases: [
        Phrase('einem Freund · einer Freundin · einem Kind', 'غير المعرّفة'),
        Phrase('keinem Kollegen · keiner Kollegin', 'النفي'),
        Phrase('meinem Vater · meiner Mutter · meinen Eltern', 'الملكية'),
      ],
    ),
  ],
  examples: [
    Phrase('Ich schenke der Oma einen Blumenstrauß.', 'أُهدي الجدّة باقة ورد.'),
    Phrase(
      'Der Opa erzählt den Kindern eine Geschichte.',
      'الجدّ يحكي للأطفال قصّة.',
    ),
    Phrase(
      'Wem gehört das Armband? – Meiner Schwester.',
      'لِمَن السوار؟ – لأختي.',
    ),
    Phrase(
      'Wir geben dem Lehrer einen Gutschein.',
      'نُعطي المعلّم قسيمة شراء.',
    ),
    Phrase('Ich leihe einem Freund mein Auto.', 'أُعير صديقاً سيّارتي.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich gebe ___ Mann den Schlüssel.',
      translation: 'أُعطي الرجل المفتاح.',
      answer: 'dem',
      distractors: ['den', 'der'],
      explanation: '[[der Mann]] مذكّر، وهو الذي يأخذ: Dativ ← [[dem Mann]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[die Frau]] في Dativ؟',
      answer: 'der',
      distractors: ['die', 'dem'],
      optionsAreGerman: true,
      explanation: 'المؤنّث في Dativ: [[die → der]]: [[der Frau]].',
    ),
    FillBlankExercise(
      sentence: 'Der Opa erzählt den ___ eine Geschichte.',
      translation: 'الجدّ يحكي للأطفال قصّة.',
      answer: 'Kindern',
      distractors: ['Kinder', 'Kinds'],
      explanation: 'في جمع Dativ نزيد [[-n]] في آخر الاسم: [[den Kindern]].',
    ),
    WordOrderExercise(
      sentence: 'Ich schenke meiner Mutter eine Kette.',
      translation: 'أُهدي أمّي قلادة.',
      explanation:
          'الأمّ تأخذ الهديّة: [[meiner Mutter]] (Dativ)، والقلادة '
          '[[eine Kette]] (Akkusativ).',
    ),
    TypingExercise(
      prompt: 'أكمل بأداة غير معرّفة: [[Ich leihe ___ Freund mein Rad.]]',
      answer: 'einem',
      explanation: '[[der Freund]] مذكّر، وفي Dativ: [[einem Freund]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir schenken ___ Lehrerin einen Gutschein.',
      translation: 'نُهدي المعلّمة قسيمة شراء.',
      answer: 'der',
      distractors: ['die', 'dem'],
      topic: 'dative-articles',
    ),
    FillBlankExercise(
      sentence: 'Das Spielzeug gehört ___ Kind.',
      translation: 'اللعبة للطفل.',
      answer: 'dem',
      distractors: ['das', 'den'],
      topic: 'dative-articles',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich gebe den Gästen Schokolade.',
      distractors: [
        'Ich gebe die Gäste Schokolade.',
        'Ich gebe den Gäste Schokolade.',
      ],
      optionsAreGerman: true,
      topic: 'dative-plural',
    ),
    FillBlankExercise(
      sentence: 'Er zeigt ___ Opa die Fotos.',
      translation: 'يُري جدّه الصور.',
      answer: 'seinem',
      distractors: ['seinen', 'seine'],
      topic: 'dative-possessive',
    ),
    FillBlankExercise(
      sentence: 'Wem gehört die Puppe? – ___ Tochter.',
      translation: 'لِمَن الدمية؟ – لابنتي.',
      answer: 'Meiner',
      distractors: ['Meine', 'Meinem'],
      topic: 'dative-possessive',
    ),
  ],
  support: [
    // ── أدوات Dativ ──
    FillBlankExercise(
      sentence: 'Ich helfe ___ Nachbarn.',
      translation: 'أساعد الجار.',
      answer: 'dem',
      distractors: ['der', 'das'],
      topic: 'dative-articles',
      explanation:
          '[[der Nachbar]] مذكّر: [[dem Nachbarn]] (و[[Nachbar]] يأخذ [[-n]]).',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[das Baby]] في Dativ؟',
      answer: 'dem',
      distractors: ['das', 'der'],
      optionsAreGerman: true,
      topic: 'dative-articles',
      explanation: 'المحايد مثل المذكّر في Dativ: [[dem Baby]].',
    ),
    FillBlankExercise(
      sentence: 'Gib ___ Oma bitte den Blumenstrauß!',
      translation: 'أعطِ الجدّة باقة الورد من فضلك!',
      answer: 'der',
      distractors: ['die', 'dem'],
      topic: 'dative-articles',
      explanation: '[[die Oma]] مؤنّث: [[der Oma]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich gebe ___ Mann das Geld.]] (der Mann)',
      answer: 'dem',
      topic: 'dative-articles',
      explanation: 'المذكّر في Dativ: [[dem Mann]].',
    ),
    WordOrderExercise(
      sentence: 'Der Kellner bringt der Frau einen Tee.',
      translation: 'النادل يُحضر للمرأة شاياً.',
      topic: 'dative-articles',
      explanation:
          '[[der Frau]] Dativ (لمن؟)، و[[einen Tee]] Akkusativ (ماذا؟).',
    ),
    // ── الجمع في Dativ ──
    FillBlankExercise(
      sentence: 'Die Lehrerin hilft den ___.',
      translation: 'المعلّمة تساعد الطلّاب.',
      answer: 'Studenten',
      distractors: ['Student', 'Studente'],
      topic: 'dative-plural',
      explanation: '[[die Studenten]] ينتهي بـ[[-n]]، فلا نزيد شيئاً: [[den Studenten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الصحيح في Dativ الجمع؟',
      answer: 'mit den Freunden',
      distractors: ['mit den Freunde', 'mit die Freunde'],
      optionsAreGerman: true,
      topic: 'dative-plural',
      explanation: '[[den]] + [[-n]]: [[den Freunden]].',
    ),
    FillBlankExercise(
      sentence: 'Wir schreiben ___ Großeltern eine Karte.',
      translation: 'نكتب للجدّين بطاقة.',
      answer: 'den',
      distractors: ['die', 'dem'],
      topic: 'dative-plural',
      explanation: 'الجمع في Dativ: [[den Großeltern]].',
    ),
    TypingExercise(
      prompt: 'اكتب Dativ الجمع لـ[[die Kinder]] (بالأداة)',
      answer: 'den Kindern',
      topic: 'dative-plural',
      explanation: '[[die Kinder → den Kindern]].',
    ),
    FillBlankExercise(
      sentence: 'Sie gibt den ___ die Fahrkarten.',
      translation: 'تُعطي الأطفال التذاكر.',
      answer: 'Kindern',
      distractors: ['Kinder', 'Kind'],
      topic: 'dative-plural',
      explanation: 'بعد [[den]] في الجمع: [[Kindern]].',
    ),
    // ── einem / meinem ──
    FillBlankExercise(
      sentence: 'Ich kaufe ___ Freundin ein Parfüm.',
      translation: 'أشتري لصديقتي عطراً.',
      answer: 'meiner',
      distractors: ['meine', 'meinem'],
      topic: 'dative-possessive',
      explanation: '[[die Freundin]] مؤنّث: [[meiner Freundin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صيغة صحيحة؟ [[Er leiht ___ Kollegen sein Auto.]]',
      answer: 'einem',
      distractors: ['ein', 'einen'],
      optionsAreGerman: true,
      topic: 'dative-possessive',
      explanation: '[[der Kollege]] مذكّر: [[einem Kollegen]].',
    ),
    FillBlankExercise(
      sentence: 'Wir danken ___ Eltern für alles.',
      translation: 'نشكر والدينا على كلّ شيء.',
      answer: 'unseren',
      distractors: ['unsere', 'unserem'],
      topic: 'dative-possessive',
      explanation: 'الجمع: [[unseren Eltern]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Geschenk ist von ___ Bruder.]] (mein)',
      answer: 'meinem',
      topic: 'dative-possessive',
      explanation: '[[von]] + Dativ، و[[der Bruder]] مذكّر: [[meinem Bruder]].',
    ),
    WordOrderExercise(
      sentence: 'Sie zeigt ihrem Sohn die Puppe.',
      translation: 'تُري ابنها الدمية.',
      topic: 'dative-possessive',
      explanation: '[[ihrem Sohn]] Dativ، و[[die Puppe]] Akkusativ.',
    ),
  ],
  words: a2DativeArticlesWords,
);
