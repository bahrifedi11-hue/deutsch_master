import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_accusative.dart';

const a1Accusative = Lesson(
  id: 'a1-09-accusative',
  levelCode: 'A1',
  titleArabic: 'الحالة الثانية: المفعول به',
  titleGerman: 'Akkusativ',
  sections: [
    ExplanationSection(
      title: 'ما هو المفعول به؟',
      body:
          'المفعول به هو الشيء أو الشخص الذي يقع عليه الفعل: [[Ich schicke '
          'einen Brief.]] (أرسل ماذا؟ رسالة).\n'
          'نسأل عنه بـ[[Was?]] للأشياء و[[Wen?]] للأشخاص: [[Was schickst du?]] '
          '— [[Wen besuchst du?]]',
    ),
    ExplanationSection(
      title: 'يتغيّر المذكّر فقط',
      body:
          'في Akkusativ يتغيّر المذكّر وحده: [[der → den]]، [[ein → einen]].\n'
          'أما المؤنّث والمحايد والجمع فتبقى كما هي.',
      phrases: [
        Phrase('der Brief → Ich schicke den Brief.', 'أرسل الرسالة.'),
        Phrase('ein Brief → Ich schicke einen Brief.', 'أرسل رسالة.'),
        Phrase('die Karte → Ich schicke die Karte.', 'لا تغيير'),
        Phrase('das Paket → Ich schicke ein Paket.', 'لا تغيير'),
        Phrase('die Pakete → Ich schicke die Pakete.', 'لا تغيير'),
      ],
    ),
    ExplanationSection(
      title: 'أفعال مع Akkusativ',
      body:
          'أغلب الأفعال التي لها مفعول به تأخذ Akkusativ، مثل: [[haben, brauchen, '
          'suchen, finden, bekommen, bestellen, schicken, verlieren]].\n'
          'والعبارة [[es gibt]] (يوجد) تأخذ Akkusativ أيضاً: [[Hier gibt es einen '
          'Briefkasten.]]',
    ),
  ],
  examples: [
    Phrase('Ich brauche einen Umschlag.', 'أحتاج ظرفاً.'),
    Phrase('Er bekommt ein Paket.', 'يتلقّى طرداً.'),
    Phrase('Wir suchen den Briefkasten.', 'نبحث عن صندوق البريد.'),
    Phrase('Hast du eine Briefmarke?', 'هل عندك طابع بريدي؟'),
    Phrase('Gibt es hier einen Briefkasten?', 'هل يوجد هنا صندوق بريد؟'),
    Phrase('Wen besuchst du am Sonntag?', 'مَن تزور يوم الأحد؟'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich schreibe ___ Brief.',
      translation: 'أكتب رسالة.',
      answer: 'einen',
      distractors: ['ein', 'eine'],
      explanation:
          '[[der Brief]] مذكّر وهو مفعول به، فـ[[ein]] تصبح [[einen]].',
    ),
    FillBlankExercise(
      sentence: 'Er schickt ___ Postkarte.',
      translation: 'يرسل بطاقة بريدية.',
      answer: 'eine',
      distractors: ['einen', 'ein'],
      explanation: '[[die Postkarte]] مؤنّث، والمؤنّث لا يتغيّر: [[eine]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich suche den Briefkasten.',
      distractors: ['Ich suche der Briefkasten.', 'Ich suche dem Briefkasten.'],
      optionsAreGerman: true,
      explanation:
          '[[der Briefkasten]] مفعول به لـ[[suchen]]، فتصبح الأداة [[den]].',
    ),
    FillBlankExercise(
      sentence: '___ besuchst du heute? – Meine Tante.',
      translation: 'مَن تزور اليوم؟ – عمّتي.',
      answer: 'Wen',
      distractors: ['Wer', 'Was'],
      explanation: 'نسأل عن الشخص المفعول به بـ[[Wen]]. أما [[Wer]] فللفاعل.',
    ),
    WordOrderExercise(
      sentence: 'Hier gibt es einen Briefkasten.',
      translation: 'هنا يوجد صندوق بريد.',
      explanation: '[[es gibt]] + Akkusativ: [[einen Briefkasten]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir bestellen ___ Computer.',
      translation: 'نطلب حاسوباً.',
      answer: 'einen',
      distractors: ['ein', 'eine'],
      topic: 'den-einen',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich verliere den Schlüssel.',
      distractors: [
        'Ich verliere der Schlüssel.',
        'Ich verliere dem Schlüssel.',
      ],
      optionsAreGerman: true,
      topic: 'den-einen',
    ),
    FillBlankExercise(
      sentence: 'Sie bekommt ___ Paket.',
      translation: 'تتلقّى طرداً.',
      answer: 'ein',
      distractors: ['einen', 'eine'],
      topic: 'no-change',
    ),
    FillBlankExercise(
      sentence: '___ siehst du? – Den Postboten.',
      translation: 'مَن ترى؟ – ساعي البريد.',
      answer: 'Wen',
      distractors: ['Wer', 'Wo'],
      topic: 'wen-was',
    ),
    WordOrderExercise(
      sentence: 'Gibt es hier eine Post?',
      translation: 'هل يوجد هنا مكتب بريد؟',
      topic: 'no-change',
    ),
  ],
  support: [
    // ── den / einen ──
    FillBlankExercise(
      sentence: 'Ich brauche ___ Umschlag.',
      translation: 'أحتاج ظرفاً.',
      answer: 'einen',
      distractors: ['ein', 'eine'],
      topic: 'den-einen',
      explanation: '[[der Umschlag]] مذكّر ومفعول به: [[einen Umschlag]].',
    ),
    FillBlankExercise(
      sentence: 'Siehst du ___ Bus?',
      translation: 'هل ترى الحافلة؟',
      answer: 'den',
      distractors: ['der', 'die'],
      topic: 'den-einen',
      explanation: '[[der Bus]] مذكّر ومفعول به لـ[[sehen]]: [[den Bus]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة هي المفعول به؟',
      german: 'Der Mann schickt den Brief.',
      answer: 'den Brief',
      distractors: ['der Mann', 'schickt'],
      optionsAreGerman: true,
      topic: 'den-einen',
      explanation: '[[der Mann]] الفاعل (من يرسل؟)، و[[den Brief]] المفعول به (يرسل ماذا؟).',
    ),
    WordOrderExercise(
      sentence: 'Ich habe einen Bruder.',
      translation: 'عندي أخ.',
      topic: 'den-einen',
      explanation: '[[haben]] يأخذ Akkusativ: [[einen Bruder]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er kauft ___ Pullover.]] (أداة النكرة)',
      answer: 'einen',
      topic: 'den-einen',
      explanation: '[[der Pullover]] مذكّر ومفعول به: [[einen Pullover]].',
    ),
    // ── لا تغيير ──
    FillBlankExercise(
      sentence: 'Ich klebe ___ Briefmarke auf den Brief.',
      translation: 'ألصق الطابع على الرسالة.',
      answer: 'die',
      distractors: ['den', 'der'],
      topic: 'no-change',
      explanation: '[[die Briefmarke]] مؤنّث، والمؤنّث لا يتغيّر في Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Wir schicken ___ Päckchen.',
      translation: 'نرسل الطرد الصغير.',
      answer: 'das',
      distractors: ['den', 'dem'],
      topic: 'no-change',
      explanation: '[[das Päckchen]] محايد، والمحايد لا يتغيّر في Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er bekommt die Briefe.',
      distractors: ['Er bekommt den Briefe.', 'Er bekommt der Briefe.'],
      optionsAreGerman: true,
      topic: 'no-change',
      explanation: 'الجمع لا يتغيّر في Akkusativ: [[die Briefe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ اسم تتغيّر أداته إذا صار مفعولاً به؟',
      answer: 'der Laden',
      distractors: ['die Post', 'das Hotel'],
      optionsAreGerman: true,
      topic: 'no-change',
      explanation:
          'المذكّر وحده يتغيّر: [[Ich suche den Laden.]] أما [[die Post]] و[[das '
          'Hotel]] فتبقيان كما هما.',
    ),
    WordOrderExercise(
      sentence: 'Hast du eine Briefmarke?',
      translation: 'هل عندك طابع بريدي؟',
      topic: 'no-change',
      explanation: '[[die Briefmarke]] مؤنّث، فتبقى [[eine]].',
    ),
    // ── wen / was ──
    FillBlankExercise(
      sentence: '___ bestellst du? – Eine Pizza.',
      translation: 'ماذا تطلب؟ – بيتزا.',
      answer: 'Was',
      distractors: ['Wen', 'Wer'],
      topic: 'wen-was',
      explanation: 'نسأل عن الشيء بـ[[Was]].',
    ),
    FillBlankExercise(
      sentence: '___ kommt heute? – Der Postbote.',
      translation: 'مَن يأتي اليوم؟ – ساعي البريد.',
      answer: 'Wer',
      distractors: ['Wen', 'Was'],
      topic: 'wen-was',
      explanation:
          'ساعي البريد هنا فاعل (هو من يأتي)، فنسأل بـ[[Wer]] لا [[Wen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما السؤال المناسب للجواب: [[Ich rufe meinen Vater an.]]',
      answer: 'Wen rufst du an?',
      distractors: ['Wer rufst du an?', 'Was rufst du an?'],
      optionsAreGerman: true,
      topic: 'wen-was',
      explanation: 'الأب شخص ومفعول به، فنسأل بـ[[Wen]].',
    ),
    WordOrderExercise(
      sentence: 'Wen triffst du heute?',
      translation: 'مَن تلتقي اليوم؟',
      topic: 'wen-was',
      explanation: '[[Wen]] للشخص المفعول به، ثم الفعل [[triffst]].',
    ),
    TypingExercise(
      prompt: 'اكتب أداة الاستفهام: [[___ liebst du?]] (مَن تحبّ؟)',
      answer: 'wen',
      topic: 'wen-was',
      explanation: 'المحبوب مفعول به، فنقول [[Wen liebst du?]]',
    ),
  ],
  words: a1AccusativeWords,
);
