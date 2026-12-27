import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_adjective_no_article.dart';

const a2AdjectiveNoArticle = Lesson(
  id: 'a2-17-adjective-no-article',
  levelCode: 'A2',
  title: 'الصفة بلا أداة',
  titleGerman: 'Adjektive ohne Artikel',
  sections: [
    ExplanationSection(
      title: 'الصفة تأخذ نهاية الأداة',
      body: 'إذا لم تكن هناك أداة، تأخذ الصفة نهاية الأداة نفسها:',
      phrases: [
        Phrase('der → guter Zustand', 'حالة جيّدة'),
        Phrase('die → frische Milch', 'حليب طازج'),
        Phrase('das → neues Sofa', 'أريكة جديدة'),
        Phrase('die (Pl.) → günstige Preise', 'أسعار مناسبة'),
      ],
    ),
    ExplanationSection(
      title: 'في الإعلانات الصغيرة',
      body:
          'هذه الصيغة شائعة في الإعلانات والقوائم:\n'
          '[[Verkaufe gebrauchtes Fahrrad, sehr guter Zustand.]]\n'
          'وفي Akkusativ يتغيّر المذكّر: [[Suche günstigen Kühlschrank.]] '
          '([[den → -en]]).',
    ),
    ExplanationSection(
      title: 'Dativ',
      body:
          'في Dativ: [[dem → -em]]، [[der → -er]]، والجمع [[-en]]:\n'
          '[[Wohnung mit großem Balkon]]، [[mit kleiner Küche]]\n'
          '[[mit netten Leuten]].',
    ),
  ],
  examples: [
    Phrase(
      'Verkaufe neuwertigen Kinderwagen, nur 80 Euro.',
      'أبيع عربة أطفال كالجديدة، بثمانين يورو فقط.',
    ),
    Phrase(
      'Suche gebrauchte Möbel für mein Zimmer.',
      'أبحث عن أثاث مستعمل لغرفتي.',
    ),
    Phrase('Ich trinke gern heißen Tee.', 'أحبّ شرب الشاي الساخن.'),
    Phrase('Zimmer mit eigenem Bad zu vermieten.', 'غرفة بحمّام خاصّ للإيجار.'),
    Phrase(
      'Hier gibt es günstige Preise und gute Qualität.',
      'هنا أسعار مناسبة وجودة جيّدة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Verkaufe ___ Fahrrad.',
      translation: 'أبيع درّاجة مستعملة.',
      answer: 'gebrauchtes',
      distractors: ['gebrauchte', 'gebrauchten'],
      explanation: '[[das Fahrrad]] بلا أداة: [[-es]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Das Handy ist in sehr ___ Zustand.]]',
      answer: 'gutem',
      distractors: ['guten', 'guter'],
      optionsAreGerman: true,
      explanation: 'بعد [[in]] (Dativ) مع [[der Zustand]]: [[-em]].',
    ),
    FillBlankExercise(
      sentence: 'Ich kaufe nur ___ Gemüse.',
      translation: 'أشتري الخضار الطازجة فقط.',
      answer: 'frisches',
      distractors: ['frische', 'frischen'],
      explanation:
          'بلا أداة تأخذ الصفة نهاية الأداة: [[das Gemüse]] ← [[-es]]: '
          '[[frisches Gemüse]].',
    ),
    WordOrderExercise(
      sentence: 'Wir verkaufen alte Bücher auf dem Flohmarkt.',
      translation: 'نبيع كتباً قديمة في سوق الأغراض المستعملة.',
      explanation: 'الجمع بلا أداة: [[alte Bücher]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wohnung mit ___ Balkon]] (groß)',
      answer: 'großem',
      explanation: 'Dativ مذكّر بلا أداة: [[-em]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Suche ___ Kühlschrank.',
      translation: 'أبحث عن ثلّاجة رخيصة.',
      answer: 'billigen',
      distractors: ['billiger', 'billiges'],
      topic: 'nom-akk',
    ),
    FillBlankExercise(
      sentence: 'Hier gibt es ___ Milch vom Bauernhof.',
      translation: 'هنا حليب طازج من المزرعة.',
      answer: 'frische',
      distractors: ['frischer', 'frisches'],
      topic: 'nom-akk',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ إعلان صحيح؟',
      answer: 'Verkaufe neues Sofa.',
      distractors: ['Verkaufe neue Sofa.', 'Verkaufe neuer Sofa.'],
      optionsAreGerman: true,
      topic: 'nom-akk',
    ),
    FillBlankExercise(
      sentence: 'Zimmer mit ___ Küche zu vermieten.',
      translation: 'غرفة بمطبخ صغير للإيجار.',
      answer: 'kleiner',
      distractors: ['kleinen', 'kleinem'],
      topic: 'dative',
    ),
    FillBlankExercise(
      sentence: 'Wir wohnen in einer WG mit ___ Leuten.',
      translation: 'نسكن في سكن مشترك مع أناس لطفاء.',
      answer: 'netten',
      distractors: ['nette', 'netter'],
      topic: 'dative',
    ),
  ],
  support: [
    // ── Nominativ وAkkusativ ──
    FillBlankExercise(
      sentence: 'Das Auto ist in Ordnung: ___ Zustand, wenig Kilometer.',
      translation: 'السيّارة جيّدة: حالة جيّدة، كيلومترات قليلة.',
      answer: 'guter',
      distractors: ['gute', 'gutes'],
      topic: 'nom-akk',
      explanation: '[[der Zustand]] في Nominativ: [[guter Zustand]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من أين تأتي نهاية الصفة بلا أداة؟',
      answer: 'من نهاية الأداة نفسها (der → -er، das → -es)',
      distractors: ['دائماً [[-e]]', 'دائماً [[-en]]'],
      topic: 'nom-akk',
      explanation:
          'بلا أداة لا يظهر الجنس، فتأخذ الصفة نهاية [[der/die/das]]: [[guter '
          'Wein]]، [[frische Milch]]، [[neues Sofa]].',
    ),
    FillBlankExercise(
      sentence: 'Wir verkaufen ___ Kleidung für Kinder.',
      translation: 'نبيع ملابس مستعملة للأطفال.',
      answer: 'gebrauchte',
      distractors: ['gebrauchter', 'gebrauchtes'],
      topic: 'nom-akk',
      explanation:
          'بلا أداة تأخذ الصفة نهاية الأداة: [[die Kleidung]] ← [[-e]]: '
          '[[gebrauchte Kleidung]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich trinke gern ___ Kaffee.]] (stark)',
      answer: 'starken',
      topic: 'nom-akk',
      explanation: 'Akkusativ مذكّر ([[den]]): [[starken Kaffee]].',
    ),
    WordOrderExercise(
      sentence: 'Im Onlineshop gibt es günstige Preise.',
      translation: 'في المتجر الإلكتروني أسعار مناسبة.',
      topic: 'nom-akk',
      explanation: 'الجمع بلا أداة: [[günstige Preise]].',
    ),
    FillBlankExercise(
      sentence: 'Verkaufe ___ Laptop, nur ein Jahr alt.',
      translation: 'أبيع حاسوباً محمولاً كالجديد، عمره سنة فقط.',
      answer: 'neuwertigen',
      distractors: ['neuwertiger', 'neuwertiges'],
      topic: 'nom-akk',
      explanation: 'Akkusativ مذكّر ([[den Laptop]]): [[-en]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[___ Brot ist gesund.]]',
      answer: 'Frisches',
      distractors: ['Frische', 'Frischer'],
      optionsAreGerman: true,
      topic: 'nom-akk',
      explanation:
          'بلا أداة تأخذ الصفة نهاية الأداة: [[das Brot]] ← [[-es]]: '
          '[[frisches Brot]].',
    ),
    // ── Dativ ──
    FillBlankExercise(
      sentence: 'Haus mit ___ Garten zu verkaufen.',
      translation: 'بيت بحديقة كبيرة للبيع.',
      answer: 'großem',
      distractors: ['großen', 'großer'],
      topic: 'dative',
      explanation: '[[der Garten]] في Dativ بلا أداة: [[-em]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صيغة صحيحة؟',
      answer: 'mit kostenloser Lieferung',
      distractors: ['mit kostenlose Lieferung', 'mit kostenlosem Lieferung'],
      optionsAreGerman: true,
      topic: 'dative',
      explanation: '[[die Lieferung]] في Dativ: [[-er]].',
    ),
    FillBlankExercise(
      sentence: 'Tee mit ___ Milch, bitte.',
      translation: 'شاي بحليب ساخن، من فضلك.',
      answer: 'heißer',
      distractors: ['heiße', 'heißem'],
      topic: 'dative',
      explanation: '[[die Milch]] في Dativ: [[heißer Milch]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Zimmer mit ___ Bad]] (eigen)',
      answer: 'eigenem',
      topic: 'dative',
      explanation: '[[das Bad]] في Dativ: [[-em]].',
    ),
    WordOrderExercise(
      sentence: 'Ich wohne mit netten Leuten zusammen.',
      translation: 'أسكن مع أناس لطفاء.',
      topic: 'dative',
      explanation: 'الجمع في Dativ: [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Ein Schnäppchen mit ___ Rabatt!',
      translation: 'صفقة رابحة بتخفيض كبير!',
      answer: 'hohem',
      distractors: ['hohen', 'hoher'],
      topic: 'dative',
      explanation: '[[der Rabatt]] في Dativ: [[hohem Rabatt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Schuhe aus ___ Leder]]',
      answer: 'echtem',
      distractors: ['echtes', 'echte'],
      optionsAreGerman: true,
      topic: 'dative',
      explanation: '[[aus]] + Dativ، [[das Leder]]: [[echtem Leder]].',
    ),
    FillBlankExercise(
      sentence: 'Wir bezahlen mit ___ Karten.',
      translation: 'ندفع ببطاقات مختلفة.',
      answer: 'verschiedenen',
      distractors: ['verschiedene', 'verschiedener'],
      topic: 'dative',
      explanation: 'الجمع في Dativ: [[-en]].',
    ),
  ],
  words: a2AdjectiveNoArticleWords,
);
