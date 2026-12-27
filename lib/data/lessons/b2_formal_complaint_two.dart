import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_formal_complaint_two.dart';

const b2FormalComplaintTwo = Lesson(
  id: 'b2-53-formal-complaint-two',
  levelCode: 'B2',
  title: 'شكوى رسمية بحزم ولباقة',
  titleGerman: 'Die formelle Beschwerde',
  sections: [
    ExplanationSection(
      title: 'البناء',
      body: 'سبب الرسالة ← ماذا حدث ← العواقب ← الطلب ← المهلة:',
      phrases: [
        Phrase(
          'Hiermit beschwere ich mich über den Zustand meiner Wohnung.',
          'أتقدّم بهذه الرسالة بشكوى عن حالة شقّتي.',
        ),
        Phrase(
          'Bitte beheben Sie den Schaden bis zum 15. März.',
          'نرجو إصلاح الضرر حتى 15 مارس.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التدرّج في الحزم',
      body: 'نبدأ بلطف ونزيد الحزم عند الحاجة:',
      phrases: [
        Phrase(
          'Ich bitte Sie, das Problem zu lösen.',
          'أرجو منكم حلّ المشكلة.',
        ),
        Phrase(
          'Ich erwarte eine Antwort bis Freitag.',
          'أنتظر جواباً حتى يوم الجمعة.',
        ),
        Phrase(
          'Andernfalls sehe ich mich gezwungen, rechtliche Schritte '
              'einzuleiten.',
          'وإلا سأكون مضطرّاً إلى اتّخاذ إجراءات قانونية.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الأسلوب الموضوعي',
      body:
          'Nominalstil وPassiv بدل الاتّهام المباشر. [[erfolgen]] فعل رسمي '
          'بمعنى «يتمّ»:',
      phrases: [
        Phrase(
          'Die Lieferung erfolgte erst nach drei Wochen.',
          'لم يتمّ التسليم إلا بعد ثلاثة أسابيع.',
        ),
        Phrase(
          'Meine Anrufe wurden nicht beantwortet.',
          'لم يُجَب عن اتّصالاتي.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ما نتجنّبه',
      body:
          'لا شتائم ولا علامات تعجّب كثيرة ولا مشاعر مبالغ فيها. ونكتب '
          '[[Sie, Ihnen, Ihr]] بحرف كبير:',
      phrases: [
        Phrase(
          'Der Service war leider nicht zufriedenstellend.',
          'لم تكن الخدمة مُرضية للأسف.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Sehr geehrte Damen und Herren,', 'السيّدات والسادة المحترمون،'),
    Phrase(
      'Ich beziehe mich auf meine Buchung vom 2. Juni.',
      'أشير إلى حجزي بتاريخ 2 يونيو.',
    ),
    Phrase(
      'Das Zimmer entsprach nicht der Beschreibung im Prospekt.',
      'لم تكن الغرفة مطابقة للوصف في الكتيّب.',
    ),
    Phrase(
      'Ich fordere daher eine Entschädigung in Höhe von 200 Euro.',
      'لذلك أطالب بتعويض قدره 200 يورو.',
    ),
    Phrase('Mit freundlichen Grüßen', 'مع أطيب التحيات'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Hiermit ___ ich mich über die Verspätung.',
      translation: 'أتقدّم بشكوى عن التأخير.',
      answer: 'beschwere',
      distractors: ['bemängele', 'bitte'],
      explanation: 'بداية معتادة: [[Hiermit beschwere ich mich über …]]',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ mich gezwungen, einen Anwalt einzuschalten.',
      translation: 'أجد نفسي مضطرّاً إلى توكيل محامٍ.',
      answer: 'sehe',
      distractors: ['finde', 'mache'],
      explanation:
          '[[sich gezwungen sehen]] تعني «يجد نفسه مضطرّاً». الفعل هو '
          '[[sehen]] مع ضمير منعكس، وبعده [[zu]] + المصدر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة موضوعية؟',
      answer: 'Die Reparatur wurde nicht durchgeführt.',
      distractors: [
        'Sie sind einfach zu faul!',
        'Nie machen Sie etwas richtig!!!',
      ],
      optionsAreGerman: true,
      explanation: 'في الشكوى الرسمية نستعمل Passiv بلا شتائم.',
    ),
    WordOrderExercise(
      sentence: 'Die Reparatur erfolgte erst im Mai.',
      translation: 'لم يتمّ التصليح إلا في مايو.',
      explanation: 'الفعل الرسمي [[erfolgte]] ثانياً، ثم الزمن.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Bitte überweisen Sie das Geld ___ zum 30. '
          'April.]] (المهلة)',
      answer: 'bis',
      explanation: 'المهلة مع [[bis zum]] + التاريخ.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ماذا نكتب أولاً في الشكوى؟',
      answer: 'سبب الرسالة',
      distractors: ['التهديد بالمحكمة', 'المهلة'],
      topic: 'structure',
    ),
    FillBlankExercise(
      sentence:
          'Andernfalls sehe ich mich ___, rechtliche Schritte einzuleiten.',
      translation: 'وإلا سأكون مضطرّاً إلى اتّخاذ إجراءات قانونية.',
      answer: 'gezwungen',
      distractors: ['gezwingt', 'zwingend'],
      topic: 'degree',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة هي الأكثر حزماً؟',
      answer: 'Ich sehe mich gezwungen, einen Anwalt einzuschalten.',
      distractors: [
        'Ich bitte Sie um Ihre Hilfe.',
        'Ich würde mich über eine Antwort freuen.',
      ],
      optionsAreGerman: true,
      topic: 'degree',
    ),
    FillBlankExercise(
      sentence: 'Die Lieferung ___ zwei Wochen zu spät.',
      translation: 'تمّ التسليم متأخّراً أسبوعين.',
      answer: 'erfolgte',
      distractors: ['befolgte', 'verfolgte'],
      topic: 'style',
    ),
    WordOrderExercise(
      sentence: 'Meine Briefe wurden bisher nicht beantwortet.',
      translation: 'لم يُجَب عن رسائلي حتى الآن.',
      topic: 'style',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما الترتيب الصحيح؟',
      answer: 'السبب – ما حدث – الطلب – المهلة',
      distractors: [
        'المهلة – التحية – السبب – الطلب',
        'الطلب – المهلة – ما حدث – السبب',
      ],
      topic: 'structure',
      explanation: 'نشرح السبب وما حدث قبل أن نطلب.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة هي طلب مع مهلة؟',
      answer: 'Bitte antworten Sie bis zum 10. Mai.',
      distractors: [
        'Am 10. Mai war die Heizung kaputt.',
        'Seit dem 10. Mai ist es kalt.',
      ],
      optionsAreGerman: true,
      topic: 'structure',
      explanation: 'المهلة مع [[bis zum]].',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ mich auf Ihr Schreiben vom 4. März.',
      translation: 'أشير إلى رسالتكم بتاريخ 4 مارس.',
      answer: 'beziehe',
      distractors: ['ziehe', 'erziehe'],
      topic: 'structure',
      explanation: 'التعبير الرسمي: [[sich beziehen auf]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Mit freundlichen ___]]',
      answer: 'Grüßen',
      topic: 'structure',
      explanation: 'خاتمة الرسالة الرسمية: [[Mit freundlichen Grüßen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة هي الأكثر لطفاً؟',
      answer: 'Ich bitte Sie, den Fehler zu korrigieren.',
      distractors: [
        'Ich fordere sofort mein Geld zurück.',
        'Ich werde rechtliche Schritte einleiten.',
      ],
      optionsAreGerman: true,
      topic: 'degree',
      explanation: '[[Ich bitte Sie]] هي الخطوة الأولى اللطيفة.',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ von Ihnen eine schnelle Lösung.',
      translation: 'أنتظر منكم حلّاً سريعاً.',
      answer: 'erwarte',
      distractors: ['warte', 'bitte'],
      topic: 'degree',
      explanation: '[[erwarten]] مع Akkusativ: طلب أكثر حزماً.',
    ),
    MultipleChoiceExercise(
      prompt: 'رتّب من الأكثر لطفاً إلى الأكثر حزماً:',
      answer: 'bitten – erwarten – gezwungen sein',
      distractors: [
        'erwarten – gezwungen sein – bitten',
        'gezwungen sein – bitten – erwarten',
      ],
      optionsAreGerman: true,
      topic: 'degree',
      explanation: 'نبدأ بلطف ونزيد الحزم.',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل: [[Ich ___ mich gezwungen, den Vertrag zu kündigen.]]',
      answer: 'sehe',
      topic: 'degree',
      explanation:
          '[[sich gezwungen sehen]] تعني «يجد نفسه مضطرّاً». الفعل هو '
          '[[sehen]] مع ضمير منعكس، وبعده [[zu]] + المصدر.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب موضوعي:',
      german: 'Sie haben das Zimmer nicht geputzt!',
      answer: 'Das Zimmer wurde nicht geputzt.',
      distractors: [
        'Das Zimmer haben Sie nie geputzt!',
        'Putzen Sie das Zimmer!',
      ],
      optionsAreGerman: true,
      topic: 'style',
      explanation: 'Passiv يصف ما حدث بلا اتّهام مباشر.',
    ),
    FillBlankExercise(
      sentence: 'Eine Antwort ist bis heute nicht ___.',
      translation: 'لم يصل جواب حتى اليوم.',
      answer: 'erfolgt',
      distractors: ['gefolgt', 'erfolgreich'],
      topic: 'style',
      explanation: '[[erfolgen]] مع [[sein]] في Perfekt: [[ist erfolgt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة لا مكان لها في شكوى رسمية؟',
      answer: 'blöd',
      distractors: ['leider', 'hiermit'],
      optionsAreGerman: true,
      topic: 'style',
      explanation: 'لا شتائم في الرسالة الرسمية.',
    ),
    WordOrderExercise(
      sentence: 'Der Schaden wurde nicht behoben.',
      translation: 'لم يُصلَح الضرر.',
      topic: 'style',
      explanation: 'Passiv: [[wurde]] ثانياً، و[[behoben]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich danke Ihnen für Ihre Antwort.',
      distractors: [
        'Ich danke ihnen für ihre Antwort.',
        'Ich danke ihr für Ihnen Antwort.',
      ],
      optionsAreGerman: true,
      topic: 'style',
      explanation: 'المخاطب الرسمي بحرف كبير: [[Ihnen, Ihre]].',
    ),
    FillBlankExercise(
      sentence: 'Können ___ mir das Geld zurückzahlen?',
      translation: 'هل يمكنكم إعادة المال إليّ؟',
      answer: 'Sie',
      distractors: ['sie', 'Ihnen'],
      topic: 'style',
      explanation: 'المخاطب الرسمي بحرف كبير: [[Sie]].',
    ),
    FillBlankExercise(
      sentence: 'Ich möchte mit ___ Chef sprechen, Herr Kunz.',
      translation: 'أريد أن أتكلّم مع مديرك، سيّد كونتس.',
      answer: 'Ihrem',
      distractors: ['ihrem', 'Ihren'],
      topic: 'style',
      explanation: 'المخاطب الرسمي بحرف كبير، و[[mit]] مع Dativ: [[Ihrem]].',
    ),
  ],
  words: b2FormalComplaintTwoWords,
);
