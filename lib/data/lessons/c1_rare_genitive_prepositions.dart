import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_rare_genitive_prepositions.dart';

const c1RareGenitivePrepositions = Lesson(
  id: 'c1-13-rare-genitive-prepositions',
  levelCode: 'C1',
  title: 'حروف جر نادرة في العقود والقوانين',
  titleGerman: 'Seltene Präpositionen',
  sections: [
    ExplanationSection(
      title: 'مع Genitiv',
      body:
          '[[seitens]] من جانب · [[kraft]] بقوّة (القانون) · [[zeit]] طوال '
          '(الحياة) · [[binnen]] خلال · [[unbeschadet]] دون المساس بـ · '
          '[[betreffs]] بخصوص:',
      phrases: [
        Phrase(
          'Seitens des Mieters gab es keine Einwände.',
          'لم تكن هناك اعتراضات من جانب المستأجر.',
        ),
        Phrase(
          'Kraft Gesetzes sind beide gleichberechtigt.',
          'الاثنان متساويان في الحقوق بقوّة القانون.',
        ),
        Phrase(
          'Zeit ihres Lebens kämpfte sie für Frauenrechte.',
          'كافحت طوال حياتها من أجل حقوق النساء.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'binnen',
      body: 'مع Genitiv أو Dativ. قبل الرقم نستعمل Dativ غالباً:',
      phrases: [
        Phrase(
          'Zahlen Sie bitte binnen zehn Tagen.',
          'ادفعوا من فضلكم خلال عشرة أيام.',
        ),
        Phrase('Binnen eines Jahres war alles fertig.', 'تمّ كل شيء خلال سنة.'),
      ],
    ),
    ExplanationSection(
      title: 'مع Dativ',
      body:
          '[[gemäß]] وفقاً لـ (قبل الاسم أو بعده) · [[entsprechend]] بحسب '
          '(قبله أو بعده) · [[samt]] و[[nebst]] مع كلّ ما يتبع:',
      phrases: [
        Phrase(
          'Dem Vertrag gemäß endet die Frist heute.',
          'وفقاً للعقد تنتهي المهلة اليوم.',
        ),
        Phrase(
          'Er verkaufte das Haus samt dem Garten.',
          'باع البيت مع الحديقة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'في الكلام العادي',
      body:
          'نقول [[von]] بدل [[seitens]]، و[[in]] بدل [[binnen]]، و[[mit]] '
          'بدل [[samt]]، و[[nach]] بدل [[gemäß]]:',
      phrases: [
        Phrase('Vom Mieter kam keine Antwort.', 'لم يأتِ جواب من المستأجر.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Unbeschadet weiterer Ansprüche zahlt die Firma 500 Euro.',
      'تدفع الشركة 500 يورو دون المساس بمطالب أخرى.',
    ),
    Phrase(
      'Gemäß Paragraf 3 darf der Schuldner widersprechen.',
      'وفقاً للمادّة 3 يحقّ للمدين أن يعترض.',
    ),
    Phrase(
      'Sie kam nebst Mann und drei Kindern.',
      'جاءت مع زوجها وثلاثة أطفال.',
    ),
    Phrase(
      'Betreffs Ihrer Anfrage teilen wir Folgendes mit.',
      'بخصوص استفساركم نبلّغكم بما يلي.',
    ),
    Phrase(
      'Seitens der Firma liegt eine Vollmacht vor.',
      'يوجد توكيل من جانب الشركة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ des Verkäufers gab es keine Antwort.',
      translation: 'لم يكن هناك جواب من جانب البائع.',
      answer: 'Seitens',
      distractors: ['Samt', 'Gemäß'],
      explanation: 'من جانب طرف في العقد: [[seitens]] + Genitiv.',
    ),
    FillBlankExercise(
      sentence: 'Bitte antworten Sie ___ einer Woche.',
      translation: 'أجيبوا من فضلكم خلال أسبوع.',
      answer: 'binnen',
      distractors: ['samt', 'seitens'],
      explanation: 'مدّة لا نتجاوزها: [[binnen]].',
    ),
    FillBlankExercise(
      sentence: 'Gemäß ___ Vertrag ist das verboten.',
      translation: 'وفقاً للعقد هذا ممنوع.',
      answer: 'dem',
      distractors: ['des', 'den'],
      explanation: '[[gemäß]] مع Dativ: [[dem Vertrag]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقولها في الكلام العادي؟',
      german: 'Er kam samt seiner Familie.',
      answer: 'Er kam mit seiner Familie.',
      distractors: [
        'Er kam ohne seine Familie.',
        'Er kam wegen seiner Familie.',
      ],
      optionsAreGerman: true,
      explanation: '[[samt]] = [[mit]] (مع كل ما يتبع).',
    ),
    WordOrderExercise(
      sentence: 'Kraft seines Amtes entscheidet der Richter.',
      translation: 'يقرّر القاضي بحكم منصبه.',
      explanation: '[[kraft]] + Genitiv أولاً، ثم الفعل.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ der Schule wurde nichts unternommen.',
      translation: 'لم يُتّخذ أيّ إجراء من جانب المدرسة.',
      answer: 'Seitens',
      distractors: ['Binnen', 'Nebst'],
      topic: 'genitive',
    ),
    FillBlankExercise(
      sentence: 'Den Regeln ___ zahlt jeder das Gleiche.',
      translation: 'وفقاً للقواعد يدفع كل واحد المبلغ نفسه.',
      answer: 'gemäß',
      distractors: ['seitens', 'binnen'],
      topic: 'dative',
    ),
    FillBlankExercise(
      sentence: 'Das Geld muss ___ 14 Tagen da sein.',
      translation: 'يجب أن يصل المال خلال 14 يوماً.',
      answer: 'binnen',
      distractors: ['samt', 'betreffs'],
      topic: 'time',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقولها في الكلام العادي؟',
      german: 'Seitens der Nachbarn kam keine Hilfe.',
      answer: 'Von den Nachbarn kam keine Hilfe.',
      distractors: [
        'Mit den Nachbarn kam keine Hilfe.',
        'Trotz der Nachbarn kam keine Hilfe.',
      ],
      optionsAreGerman: true,
      topic: 'plain',
    ),
    WordOrderExercise(
      sentence: 'Er verschwand samt dem Geld.',
      translation: 'اختفى مع المال كلّه.',
      topic: 'dative',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Seitens ___ Gläubigers gibt es Zweifel.',
      translation: 'هناك شكّ من جانب الدائن.',
      answer: 'des',
      distractors: ['dem', 'den'],
      topic: 'genitive',
      explanation: '[[seitens]] مع Genitiv: [[des Gläubigers]].',
    ),
    FillBlankExercise(
      sentence: '___ Gesetzes ist die Tür zu schließen.',
      translation: 'بقوّة القانون يجب إغلاق الباب.',
      answer: 'Kraft',
      distractors: ['Samt', 'Nebst'],
      topic: 'genitive',
      explanation: '[[kraft Gesetzes]] تعبير قانوني مع Genitiv.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[___ seines Lebens blieb er arm.]] (طوال '
          'حياته)',
      answer: 'Zeit',
      topic: 'genitive',
      explanation: 'التعبير: [[zeit seines Lebens]] + Genitiv.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Unbeschadet seiner Rechte zahlt er.',
      answer: 'يدفع ولا يفقد حقوقه',
      distractors: ['يدفع لأنّه بلا حقوق', 'لا يدفع أبداً'],
      topic: 'genitive',
      explanation: '[[unbeschadet]] = دون المساس بـ.',
    ),
    FillBlankExercise(
      sentence: 'Dem Gesetz ___ sind Haustiere erlaubt.',
      translation: 'بحسب القانون الحيوانات المنزلية مسموحة.',
      answer: 'entsprechend',
      distractors: ['seitens', 'kraft'],
      topic: 'dative',
      explanation: '[[entsprechend]] + Dativ، ويمكن أن تأتي بعد الاسم.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie verkaufte das Auto samt allen Schlüsseln.',
      distractors: [
        'Sie verkaufte das Auto samt die Schlüssel.',
        'Sie verkaufte das Auto samt alle Schlüssel.',
      ],
      optionsAreGerman: true,
      topic: 'dative',
      explanation: '[[samt]] مع Dativ: [[allen Schlüsseln]].',
    ),
    TypingExercise(
      prompt: 'أكمل بأداة: [[gemäß ___ Verordnung]] (die Verordnung)',
      answer: 'der',
      topic: 'dative',
      explanation: 'Dativ المؤنّث: [[der Verordnung]].',
    ),
    FillBlankExercise(
      sentence: '___ weniger Minuten war die Halle leer.',
      translation: 'خلال دقائق قليلة خلت القاعة.',
      answer: 'Binnen',
      distractors: ['Nebst', 'Seitens'],
      topic: 'time',
      explanation: 'مدّة قصيرة: [[binnen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Zahlen Sie binnen eines Monats.',
      answer: 'Zahlen Sie in höchstens einem Monat.',
      distractors: [
        'Zahlen Sie nach einem Monat.',
        'Zahlen Sie seit einem Monat.',
      ],
      optionsAreGerman: true,
      topic: 'time',
      explanation: '[[binnen]] تعطي آخر مهلة ممكنة.',
    ),
    WordOrderExercise(
      sentence: 'Binnen einer Stunde war alles vorbei.',
      translation: 'خلال ساعة انتهى كل شيء.',
      topic: 'time',
      explanation: '[[binnen]] + المدّة أولاً، ثم الفعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقولها في الكلام العادي؟',
      german: 'Antworten Sie binnen drei Tagen.',
      answer: 'Antworten Sie in den nächsten drei Tagen.',
      distractors: [
        'Antworten Sie vor drei Tagen.',
        'Antworten Sie nach drei Tagen.',
      ],
      optionsAreGerman: true,
      topic: 'plain',
      explanation: 'المعنى نفسه: [[binnen]] = [[in]] / [[innerhalb von]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقولها في الكلام العادي؟',
      german: 'Gemäß dem Plan beginnen wir um acht.',
      answer: 'Nach dem Plan beginnen wir um acht.',
      distractors: [
        'Ohne den Plan beginnen wir um acht.',
        'Trotz des Plans beginnen wir um acht.',
      ],
      optionsAreGerman: true,
      topic: 'plain',
      explanation: '[[gemäß]] = [[nach]] مع Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين تناسب كلمة [[betreffs]]؟',
      answer: 'في رسالة إدارية قديمة الأسلوب',
      distractors: ['في رسالة إلى صديق', 'في قصّة للأطفال'],
      topic: 'plain',
      explanation: 'كلمة إدارية: نقول عادةً [[wegen]].',
    ),
    FillBlankExercise(
      sentence: 'Er reiste mit Koffer und Hund, ja sogar ___ Klavier.',
      translation: 'سافر بحقيبة وكلب، بل وبالبيانو أيضاً.',
      answer: 'nebst',
      distractors: ['binnen', 'seitens'],
      topic: 'dative',
      explanation: 'إضافة شيء إلى المجموعة: [[nebst]] + Dativ.',
    ),
    WordOrderExercise(
      sentence: 'Dem Vertrag gemäß zahlt der Käufer.',
      translation: 'وفقاً للعقد يدفع المشتري.',
      topic: 'dative',
      explanation: '[[gemäß]] بعد الاسم، ثم الفعل مباشرة.',
    ),
  ],
  words: c1RareGenitivePrepositionsWords,
);
