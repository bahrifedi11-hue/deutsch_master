import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_apposition_complex.dart';

const c1AppositionComplex = Lesson(
  id: 'c1-20-apposition-complex',
  levelCode: 'C1',
  title: 'الاعتراض والبدل: الفاصلة والشرطة والقوسان',
  titleGerman: 'Parenthesen und Appositionen',
  sections: [
    ExplanationSection(
      title: 'الجملة المعترضة',
      body:
          'نقطع الجملة بملاحظة كاملة ثم نكملها. ترتيب الجملة الأصلية لا '
          'يتغيّر:',
      phrases: [
        Phrase(
          'Er hat – so behauptet er – nichts gewusst.',
          'لم يكن يعلم شيئاً، هكذا يدّعي.',
        ),
        Phrase(
          'Das Konzert, ich war selbst dort, dauerte vier Stunden.',
          'دام الحفل أربع ساعات، وقد كنت هناك بنفسي.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أيّ علامة نختار؟',
      body:
          'الفاصلتان: إضافة عادية. الشرطتان: تأكيد أو مفاجأة. القوسان: '
          'معلومة جانبية يمكن حذفها:',
      phrases: [
        Phrase(
          'Sie spielte – ohne Noten! – zwei Stunden lang.',
          'عزفت ساعتين كاملتين، وبلا نوتة!',
        ),
        Phrase(
          'Die Dirigentin (geboren 1970) lebt in Basel.',
          'قائدة الأوركسترا (مولودة سنة 1970) تعيش في بازل.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'البدل الطويل',
      body: 'البدل بين فاصلتين وبحالة الاسم نفسها:',
      phrases: [
        Phrase(
          'Wir sprachen mit Jana Roth, der jungen Komponistin aus Linz.',
          'تكلّمنا مع يانا روت، المؤلّفة الموسيقية الشابّة من لينتس.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الألقاب والأرقام',
      body:
          'الأرقام بعد أسماء الملوك تُقرأ رقماً ترتيبياً وتتصرّف: [[Ludwig '
          'II. = Ludwig der Zweite]]',
      phrases: [
        Phrase(
          'das Schloss Ludwigs II. (Ludwigs des Zweiten)',
          'قصر لودفيغ الثاني',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Taktstock – ein Geschenk seines Lehrers – brach entzwei.',
      'انكسرت عصا القيادة، وهي هديّة من معلّمه.',
    ),
    Phrase(
      'Ihre dritte Sinfonie, ein Werk von 1921, ist kaum bekannt.',
      'سيمفونيتها الثالثة، وهي عمل من سنة 1921، لا تكاد تُعرف.',
    ),
    Phrase(
      'Das Werk hat (wie alle ihre Quartette) vier Teile.',
      'للعمل أربعة أجزاء (مثل كل رباعياتها).',
    ),
    Phrase(
      'Er dankte seinem Lehrer, einem strengen Virtuosen.',
      'شكر معلّمه، وهو عازف بارع صارم.',
    ),
    Phrase(
      'Die Uraufführung war – man glaubt es kaum – halb leer.',
      'كان العرض الأول نصف فارغ، ولا يكاد المرء يصدّق ذلك.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich schrieb Frau Klee, ___ Leiterin des Chors.',
      translation: 'كتبت إلى السيّدة كليه، مديرة الجوقة.',
      answer: 'der',
      distractors: ['die', 'den'],
      explanation:
          'البدل بحالة الاسم: [[schreiben]] مع Dativ → [[der Leiterin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تفيد الشرطتان هنا؟',
      german: 'Er gewann – mit 90 Jahren! – den Preis.',
      answer: 'التأكيد والمفاجأة',
      distractors: ['حذف المعلومة', 'بداية جملة جديدة'],
      explanation: 'الشرطة تلفت الانتباه إلى ما بينها.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين الجملة المعترضة صحيحة؟',
      answer: 'Er ist – so sagt man – sehr reich.',
      distractors: [
        'Er ist – so man sagt sehr – reich.',
        'Er – ist so sagt – man sehr reich.',
      ],
      optionsAreGerman: true,
      explanation:
          'نحذف ما بين الشرطتين فتبقى جملة كاملة: [[Er ist sehr reich]].',
    ),
    WordOrderExercise(
      sentence: 'Er kennt Herrn Lohse, den alten Dirigenten.',
      translation: 'يعرف السيّد لوزه، قائد الأوركسترا العجوز.',
      explanation: 'البدل في Akkusativ مثل [[Herrn Lohse]].',
    ),
    TypingExercise(
      prompt: 'اكتب كما نقرأ: [[Ludwig II. = Ludwig der ___]]',
      answer: 'Zweite',
      explanation: 'الرقم بعد اسم الملك ترتيبي: [[der Zweite]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das ist das Haus von Emil Horn, ___ bekannten Komponisten.',
      translation: 'هذا بيت إميل هورن، المؤلّف الموسيقي المعروف.',
      answer: 'dem',
      distractors: ['der', 'den'],
      topic: 'case',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ علامة لمعلومة جانبية يمكن حذفها؟',
      answer: 'القوسان',
      distractors: ['علامة السؤال', 'النقطتان'],
      topic: 'marks',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das Stück ist – finde ich – zu lang.',
      distractors: [
        'Das Stück – finde ich ist – zu lang.',
        'Das Stück ist zu – finde lang ich.',
      ],
      optionsAreGerman: true,
      topic: 'insert',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقرأ [[Karl V.]]؟',
      answer: 'Karl der Fünfte',
      distractors: ['Karl fünf', 'Karl V Punkt'],
      optionsAreGerman: true,
      topic: 'number',
    ),
    WordOrderExercise(
      sentence: 'Wir trafen Anna, die jüngste Musikerin.',
      translation: 'التقينا بآنا، أصغر الموسيقيات.',
      topic: 'case',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Er half seinem Freund, ___ jungen Geiger.',
      translation: 'ساعد صديقه، وهو عازف كمان شابّ.',
      answer: 'einem',
      distractors: ['ein', 'einen'],
      topic: 'case',
      explanation: '[[helfen]] مع Dativ: البدل [[einem jungen Geiger]].',
    ),
    FillBlankExercise(
      sentence: 'Sie besuchte Herrn Voss, ___ früheren Lehrer.',
      translation: 'زارت السيّد فوس، معلّمها السابق.',
      answer: 'ihren',
      distractors: ['ihr', 'ihrem'],
      topic: 'case',
      explanation: '[[besuchen]] مع Akkusativ: [[ihren früheren Lehrer]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بأداة: [[Mit Lea Kunz, ___ Dirigentin des Abends, sprach '
          'niemand.]]',
      answer: 'der',
      topic: 'case',
      explanation: '[[mit]] + Dativ مؤنّث: [[der Dirigentin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يحدث إذا حذفنا ما بين القوسين؟',
      german: 'Das Konzert (Beginn: 20 Uhr) ist ausverkauft.',
      answer: 'تبقى الجملة كاملة',
      distractors: ['تصير الجملة خاطئة', 'يتغيّر الفاعل'],
      topic: 'marks',
      explanation: 'القوسان لمعلومة جانبية.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ علامة تلفت الانتباه بقوّة؟',
      answer: 'الشرطتان',
      distractors: ['القوسان', 'الفاصلة المفردة'],
      topic: 'marks',
      explanation: 'الشرطة للتأكيد والمفاجأة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Mein Bruder, ein guter Koch, lebt in Bern.',
      distractors: [
        'Mein Bruder ein guter Koch, lebt in Bern.',
        'Mein Bruder, ein guter Koch lebt in Bern.',
      ],
      optionsAreGerman: true,
      topic: 'marks',
      explanation: 'البدل بين فاصلتين، واحدة قبله وأخرى بعده.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الجملة الأصلية بلا الاعتراض؟',
      german: 'Sie hat, wie jeder weiß, viel geübt.',
      answer: 'Sie hat viel geübt.',
      distractors: ['Wie jeder weiß.', 'Jeder hat viel geübt.'],
      optionsAreGerman: true,
      topic: 'insert',
      explanation: 'نحذف ما بين الفاصلتين.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Der Saal war – zum Glück – geheizt.',
      distractors: [
        'Der Saal war – zum Glück geheizt.',
        'Der Saal – war zum Glück – geheizt.',
      ],
      optionsAreGerman: true,
      topic: 'insert',
      explanation: 'الشرطة تفتح الاعتراض وتغلقه، وما بينهما يمكن حذفه.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نفعل بترتيب الجملة بعد الاعتراض؟',
      answer: 'نكمله كما كان',
      distractors: ['نضع الفعل أولاً', 'نعيد الفاعل'],
      topic: 'insert',
      explanation: 'الاعتراض لا يغيّر الجملة الأصلية.',
    ),
    TypingExercise(
      prompt: 'اكتب كما نقرأ: [[Friedrich III. = Friedrich der ___]]',
      answer: 'Dritte',
      topic: 'number',
      explanation: 'رقم ترتيبي بحرف كبير.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقرأ [[mit Karl IV.]]؟',
      answer: 'mit Karl dem Vierten',
      distractors: ['mit Karl der Vierte', 'mit Karl den Vierte'],
      optionsAreGerman: true,
      topic: 'number',
      explanation: 'المعنى نفسه: [[mit]] + Dativ: [[dem Vierten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تعني النقطة بعد الرقم؟',
      german: 'Otto I.',
      answer: 'رقم ترتيبي (الأول)',
      distractors: ['نهاية الجملة', 'اختصار كلمة'],
      topic: 'number',
      explanation: 'المعنى نفسه: [[Otto der Erste]].',
    ),
    WordOrderExercise(
      sentence: 'Er heiratete Eva, eine bekannte Sängerin.',
      translation: 'تزوّج إيفا، وهي مغنّية معروفة.',
      topic: 'case',
      explanation: 'البدل بعد الاسم وبحالته (Akkusativ).',
    ),
    WordOrderExercise(
      sentence: 'Sie dankte Paul, ihrem ältesten Bruder.',
      translation: 'شكرت باول، أخاها الأكبر.',
      topic: 'case',
      explanation: '[[danken]] مع Dativ: [[ihrem ältesten Bruder]].',
    ),
    FillBlankExercise(
      sentence: 'Er wohnt bei Frau Lang, ___ Tante seiner Frau.',
      translation: 'يسكن عند السيّدة لانغ، خالة زوجته.',
      answer: 'der',
      distractors: ['die', 'den'],
      topic: 'case',
      explanation: '[[bei]] + Dativ مؤنّث: [[der Tante]].',
    ),
  ],
  words: c1AppositionComplexWords,
);
