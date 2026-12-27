import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_shopping.dart';

const a1Shopping = Lesson(
  id: 'a1-21-shopping',
  levelCode: 'A1',
  title: 'التسوّق',
  titleGerman: 'Einkaufen',
  sections: [
    ExplanationSection(
      title: 'الكمّيات',
      body:
          'بعد الكمّية يأتي الاسم مباشرة، دون أداة ودون «من»:\n'
          '[[ein Kilo Äpfel]]، [[ein Liter Milch]]، [[eine Flasche Wasser]]، '
          '[[eine Dose Tomaten]]، [[200 Gramm Käse]].\n'
          'و[[Kilo]] و[[Liter]] و[[Gramm]] لا تتغيّر بعد الأعداد: [[zwei Kilo]].',
      phrases: [
        Phrase('ein Kilo Kartoffeln', 'كيلو بطاطا'),
        Phrase('eine Packung Nudeln', 'علبة معكرونة'),
        Phrase('zwei Flaschen Saft', 'قارورتا عصير'),
        Phrase('ein Stück Käse', 'قطعة جبن'),
      ],
    ),
    ExplanationSection(
      title: 'السعر',
      body:
          'نسأل عن السعر بـ[[kosten]]: [[Was kostet die Dose?]] — '
          '[[Sie kostet zwei Euro.]]\n'
          'وفي الجمع: [[Was kosten die Brötchen?]] — [[Sie kosten 40 Cent.]]\n'
          'ونقرأ السعر هكذا: 2,50 € = [[zwei Euro fünfzig]].',
    ),
    ExplanationSection(
      title: 'dieser: هذا',
      body:
          '[[dieser]] للإشارة إلى شيء أمامك، ونهايته مثل نهاية [[der/die/das]]:\n'
          '[[dieser Pullover]] (der)، [[diese Hose]] (die)، [[dieses Hemd]] (das)، '
          '[[diese Schuhe]] (جمع).\n'
          'السؤال بـ[[welcher]]: [[Welcher Saft? — Dieser hier.]]',
    ),
    ExplanationSection(
      title: 'في المحلّ',
      body: 'جمل يحتاجها الزبون:',
      phrases: [
        Phrase('Kann ich Ihnen helfen?', 'هل يمكن أن أساعدك؟'),
        Phrase('Ich suche eine Jacke.', 'أبحث عن سترة.'),
        Phrase('Kann ich das anprobieren?', 'هل يمكن أن أقيس هذا؟'),
        Phrase('Kann ich mit Karte bezahlen?', 'هل يمكن الدفع بالبطاقة؟'),
        Phrase('Nur bar, bitte.', 'نقداً فقط من فضلك.'),
      ],
    ),
  ],
  examples: [
    Phrase('Ich hätte gern ein Kilo Tomaten.', 'أودّ كيلو طماطم.'),
    Phrase('Was kostet diese Flasche Öl?', 'كم ثمن قارورة الزيت هذه؟'),
    Phrase('Die Äpfel kosten zwei Euro das Kilo.', 'التفاح بيورويين للكيلو.'),
    Phrase('Dieses Brot ist von heute.', 'هذا الخبز من اليوم.'),
    Phrase(
      'Brauchen Sie eine Tüte? – Nein, danke.',
      'هل تحتاج كيساً؟ – لا، شكراً.',
    ),
    Phrase('Ich möchte diese Schuhe umtauschen.', 'أريد أن أستبدل هذا الحذاء.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة؟',
      answer: 'eine Flasche Wasser',
      distractors: ['eine Flasche von Wasser', 'eine Flasche das Wasser'],
      optionsAreGerman: true,
      explanation: 'بعد الكمّية الاسم مباشرة: [[eine Flasche Wasser]].',
    ),
    FillBlankExercise(
      sentence: 'Was ___ die Äpfel?',
      translation: 'كم ثمن التفاح؟',
      answer: 'kosten',
      distractors: ['kostet', 'kostest'],
      explanation: '[[die Äpfel]] جمع، فالفعل [[kosten]].',
    ),
    FillBlankExercise(
      sentence: '___ Hose ist zu teuer.',
      translation: 'هذا السروال غالٍ جداً.',
      answer: 'Diese',
      distractors: ['Dieser', 'Dieses'],
      explanation: '[[die Hose]] مؤنّث، فنقول [[diese]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقرأ السعر 3,50 €؟',
      answer: 'drei Euro fünfzig',
      distractors: ['drei fünfzig Euro Cent', 'fünfzig drei Euro'],
      optionsAreGerman: true,
      explanation: 'اليورو أولاً ثم السنتات: [[drei Euro fünfzig]].',
    ),
    WordOrderExercise(
      sentence: 'Kann ich mit Karte bezahlen?',
      translation: 'هل يمكن أن أدفع بالبطاقة؟',
      explanation: '[[Kann]] أولاً في السؤال، و[[bezahlen]] في الآخر.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة؟',
      answer: 'zwei Kilo Kartoffeln',
      distractors: ['zwei Kilos von Kartoffeln', 'zwei Kilo die Kartoffeln'],
      optionsAreGerman: true,
      topic: 'quantities',
    ),
    FillBlankExercise(
      sentence: 'Was ___ der Käse?',
      translation: 'كم ثمن الجبن؟',
      answer: 'kostet',
      distractors: ['kosten', 'koste'],
      topic: 'price',
    ),
    FillBlankExercise(
      sentence: 'Ich nehme ___ Hemd.',
      translation: 'آخذ هذا القميص.',
      answer: 'dieses',
      distractors: ['dieser', 'diese'],
      topic: 'dieser',
    ),
    FillBlankExercise(
      sentence: '___ Pullover gefällt mir.',
      translation: 'هذه الكنزة تعجبني.',
      answer: 'Dieser',
      distractors: ['Dieses', 'Diese'],
      topic: 'dieser',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Die Brötchen kosten 50 Cent.',
      answer: 'الأرغفة الصغيرة بخمسين سنتاً.',
      distractors: ['الأرغفة الصغيرة بخمسة يوروهات.', 'في الكيس خمسون رغيفاً.'],
      topic: 'price',
    ),
  ],
  support: [
    // ── الكمّيات ──
    FillBlankExercise(
      sentence: 'Ich brauche einen ___ Milch.',
      translation: 'أحتاج لتر حليب.',
      answer: 'Liter',
      distractors: ['Stück', 'Dose'],
      topic: 'quantities',
      explanation: 'الحليب سائل نقيسه بـ[[der Liter]].',
    ),
    FillBlankExercise(
      sentence: 'Eine ___ Tomaten, bitte.',
      translation: 'علبة طماطم من فضلك.',
      answer: 'Dose',
      distractors: ['Liter', 'Kilo'],
      topic: 'quantities',
      explanation: '[[eine Dose]] = علبة معدنية.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة؟',
      answer: '300 Gramm Käse',
      distractors: ['300 Gramme Käse', '300 Gramm von Käse'],
      optionsAreGerman: true,
      topic: 'quantities',
      explanation: '[[Gramm]] لا تتغيّر، والاسم بعدها مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Ich möchte ein Stück Kuchen.',
      translation: 'أودّ قطعة كعك.',
      topic: 'quantities',
      explanation: '[[ein Stück]] + الاسم مباشرة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[eine ___ Wasser]] (قارورة)',
      answer: 'Flasche',
      topic: 'quantities',
      explanation: '[[eine Flasche Wasser]] = قارورة ماء.',
    ),
    // ── السعر ──
    FillBlankExercise(
      sentence: 'Die Tomaten ___ drei Euro.',
      translation: 'الطماطم بثلاثة يوروهات.',
      answer: 'kosten',
      distractors: ['kostet', 'kostest'],
      topic: 'price',
      explanation: 'الجمع [[die Tomaten]]: [[kosten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تسأل عن سعر السترة؟',
      answer: 'Was kostet die Jacke?',
      distractors: ['Wie viel ist die Jacke alt?', 'Was kosten die Jacke?'],
      optionsAreGerman: true,
      topic: 'price',
      explanation: 'المفرد: [[Was kostet …?]]',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقرأ السعر 1,20 €؟',
      answer: 'ein Euro zwanzig',
      distractors: ['zwanzig Euro eins', 'ein zwanzig Euro'],
      optionsAreGerman: true,
      topic: 'price',
      explanation: 'اليورو ثم السنتات: [[ein Euro zwanzig]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Was ___ das Brot?]]',
      answer: 'kostet',
      topic: 'price',
      explanation: '[[das Brot]] مفرد: [[kostet]].',
    ),
    WordOrderExercise(
      sentence: 'Die Schuhe kosten nur zwanzig Euro.',
      translation: 'الحذاء بعشرين يورو فقط.',
      topic: 'price',
      explanation: '[[die Schuhe]] جمع: [[kosten]].',
    ),
    // ── dieser ──
    FillBlankExercise(
      sentence: '___ Schuhe sind bequem.',
      translation: 'هذا الحذاء مريح.',
      answer: 'Diese',
      distractors: ['Dieser', 'Dieses'],
      topic: 'dieser',
      explanation: 'الجمع: [[diese]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الصيغة الصحيحة مع [[das Buch]]؟',
      answer: 'dieses Buch',
      distractors: ['dieser Buch', 'diese Buch'],
      optionsAreGerman: true,
      topic: 'dieser',
      explanation: 'محايد ([[das]]) ← [[dieses]].',
    ),
    FillBlankExercise(
      sentence: 'Welcher Saft? – ___ hier.',
      translation: 'أيّ عصير؟ – هذا هنا.',
      answer: 'Dieser',
      distractors: ['Diese', 'Dieses'],
      topic: 'dieser',
      explanation: '[[der Saft]] مذكّر ← [[dieser]].',
    ),
    WordOrderExercise(
      sentence: 'Diese Jacke ist im Angebot.',
      translation: 'هذه السترة في التخفيض.',
      topic: 'dieser',
      explanation:
          '[[dieser]] تأخذ نهاية الأداة: [[die]] ← [[diese]]. [[die Jacke]] '
          'مؤنّث: [[diese Jacke]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ Tisch ist neu.]] (هذا، مع [[der Tisch]])',
      answer: 'Dieser',
      topic: 'dieser',
      explanation:
          'كلمة الإشارة تأخذ نهاية الأداة: [[der]] ← [[dieser]]، [[die]] ← '
          '[[diese]]، [[das]] ← [[dieses]].',
    ),
  ],
  words: a1ShoppingWords,
);
