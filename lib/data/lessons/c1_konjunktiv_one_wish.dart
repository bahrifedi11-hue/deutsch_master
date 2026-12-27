import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_konjunktiv_one_wish.dart';

const c1KonjunktivOneWish = Lesson(
  id: 'c1-06-konjunktiv-one-wish',
  levelCode: 'C1',
  title: 'Konjunktiv I للتمنّي والتعليمات',
  titleGerman: 'Konjunktiv I außerhalb der Redewiedergabe',
  sections: [
    ExplanationSection(
      title: 'خارج النقل',
      body:
          'عرفنا Konjunktiv I لنقل الكلام. وله أيضاً استعمالات ثابتة، '
          'أكثرها مع [[er / sie / es / man]]: الجذر + [[-e]]، و[[sein → '
          'sei]].',
      phrases: [
        Phrase('Man nehme drei Eier.', 'تُؤخذ ثلاث بيضات.'),
        Phrase(
          'Es sei erwähnt, dass der Eintritt frei ist.',
          'ويجدر ذكر أنّ الدخول مجّاني.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التمنّي',
      body:
          '[[Möge …]] في أول الجملة والمصدر في آخرها، أو فعل في Konjunktiv '
          'I:',
      phrases: [
        Phrase(
          'Möge das neue Jahr Frieden bringen!',
          'عسى أن يجلب العام الجديد السلام!',
        ),
        Phrase('Es lebe die Freiheit!', 'عاشت الحرّية!'),
        Phrase('Er lebe hoch!', 'يحيا!'),
      ],
    ),
    ExplanationSection(
      title: 'في الرياضيات والعلوم',
      body: 'نضع افتراضاً بـ[[sei]] أو [[seien]]:',
      phrases: [
        Phrase(
          'Gegeben sei ein Kreis mit dem Radius drei.',
          'لتكن لدينا دائرة نصف قطرها ثلاثة.',
        ),
        Phrase('x sei eine positive Zahl.', 'ليكن x عدداً موجباً.'),
      ],
    ),
    ExplanationSection(
      title: 'تعابير ثابتة',
      body:
          '[[Gott sei Dank]] · [[wie dem auch sei]] · [[sei es …, sei es '
          '…]] · [[koste es, was es wolle]]:',
      phrases: [
        Phrase(
          'Wie dem auch sei, wir müssen jetzt gehen.',
          'على أيّ حال، علينا أن نذهب الآن.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Man beachte die kleinen Buchstaben am Rand.',
      'لتُلاحَظ الحروف الصغيرة في الهامش.',
    ),
    Phrase(
      'Möge dieses Haus allen offen stehen!',
      'عسى أن يكون هذا البيت مفتوحاً للجميع!',
    ),
    Phrase('Es lebe das Brautpaar!', 'عاش العروسان!'),
    Phrase('Gott sei Dank ist nichts passiert.', 'الحمد لله، لم يحدث شيء.'),
    Phrase(
      'An dieser Stelle sei allen Helfern gedankt.',
      'نشكر هنا جميع المساعدين.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Man ___ zwei Löffel Zucker und rühre alles gut um.',
      translation: 'تُؤخذ ملعقتا سكّر ويُحرَّك كل شيء جيّداً.',
      answer: 'nehme',
      distractors: ['nehmen', 'nahm'],
      explanation: 'تعليمات بـ[[man]] و Konjunktiv I: [[nehme]] مثل [[rühre]].',
    ),
    FillBlankExercise(
      sentence: '___ dir alles gelingen!',
      translation: 'عسى أن تنجح في كل شيء!',
      answer: 'Möge',
      distractors: ['Mag', 'Möchte'],
      explanation: 'التمنّي في الخطب: [[Möge … gelingen!]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تعبّر هذه الجملة؟',
      german: 'Es lebe die Kunst!',
      answer: 'تمنّياً',
      distractors: ['نقلاً لكلام أحد', 'سؤالاً'],
      explanation:
          'الفعل في أول الجملة وفي Konjunktiv I ([[lebe]] لا [[lebt]]): هكذا '
          'نعبّر عن التمنّي. [[Es lebe …!]]',
    ),
    WordOrderExercise(
      sentence: 'Möge der Friede lange dauern!',
      translation: 'عسى أن يدوم السلام طويلاً!',
      explanation: '[[möge]] أولاً، والمصدر في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل [[sein]]: [[Wie dem auch ___, wir fangen an.]]',
      answer: 'sei',
      explanation:
          'Konjunktiv I من [[sein]] هو [[sei]]، ومعناه هنا التسليم: «مهما يكن '
          'الأمر»: [[wie dem auch sei]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Man ___ die Zwiebeln und schneide sie klein.',
      translation: 'تُقشَّر البصلات وتُقطَّع قطعاً صغيرة.',
      answer: 'schäle',
      distractors: ['schälen', 'schältest'],
      topic: 'order',
    ),
    FillBlankExercise(
      sentence: '___ sie noch viele Jahre bei uns sein!',
      translation: 'عسى أن تبقى معنا سنوات طويلة!',
      answer: 'Möge',
      distractors: ['Mögt', 'Mochte'],
      topic: 'wish',
    ),
    FillBlankExercise(
      sentence: 'Gegeben ___ ein Dreieck mit drei gleichen Seiten.',
      translation: 'ليكن لدينا مثلّث متساوي الأضلاع.',
      answer: 'sei',
      distractors: ['war', 'sein'],
      topic: 'math',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[wie dem auch sei]]؟',
      answer: 'على أيّ حال',
      distractors: ['كما تريد', 'هذا مستحيل'],
      topic: 'fixed',
    ),
    WordOrderExercise(
      sentence: 'Es lebe der König!',
      translation: 'عاش الملك!',
      topic: 'wish',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Man ___ den Teig eine Stunde ruhen.',
      translation: 'يُترك العجين يرتاح ساعة.',
      answer: 'lasse',
      distractors: ['lassen', 'ließen'],
      topic: 'order',
      explanation: 'تعليمات في وصفة: [[man lasse]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل [[beachten]] في Konjunktiv I: [[Man ___ den Hinweis '
          'auf Seite zwei.]]',
      answer: 'beachte',
      topic: 'order',
      explanation: 'الجذر + [[-e]]: [[man beachte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نجد هذه الجملة غالباً؟',
      german: 'Man nehme ein Pfund Mehl.',
      answer: 'في كتاب وصفات قديم',
      distractors: ['في محادثة بالهاتف', 'في إعلان عمل'],
      topic: 'order',
      explanation: '[[man nehme]] أسلوب الوصفات القديمة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Man beachte das Datum.',
      answer: 'Bitte achten Sie auf das Datum.',
      distractors: [
        'Man hat das Datum beachtet.',
        'Niemand achtet auf das Datum.',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation: '[[man]] + Konjunktiv I = طلب أو تعليمات.',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل: [[___ ihr alle gesund bleiben!]] (تمنٍّ مع ihr)',
      answer: 'Möget',
      topic: 'wish',
      explanation: 'مع [[ihr]]: [[möget]].',
    ),
    FillBlankExercise(
      sentence: 'Es ___ die Demokratie!',
      translation: 'عاشت الديمقراطية!',
      answer: 'lebe',
      distractors: ['lebt', 'leben'],
      topic: 'wish',
      explanation: 'التمنّي في Konjunktiv I: [[es lebe]].',
    ),
    WordOrderExercise(
      sentence: 'Möge sein Wunsch in Erfüllung gehen!',
      translation: 'عسى أن تتحقّق أمنيته!',
      topic: 'wish',
      explanation: 'المصدر [[gehen]] في آخر الجملة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة فيها تمنٍّ؟',
      answer: 'Möge der Beste gewinnen!',
      distractors: ['Der Beste gewinnt.', 'Er sagt, der Beste gewinne.'],
      optionsAreGerman: true,
      topic: 'wish',
      explanation: '[[Möge …!]] للتمنّي، أما [[er sagt, … gewinne]] فنقل كلام.',
    ),
    FillBlankExercise(
      sentence: 'n ___ eine gerade Zahl. Dann ist auch n + 2 gerade.',
      translation: 'ليكن n عدداً زوجياً، فيكون n + 2 زوجياً أيضاً.',
      answer: 'sei',
      distractors: ['bin', 'sein'],
      topic: 'math',
      explanation: 'افتراض في الرياضيات: [[n sei …]]',
    ),
    FillBlankExercise(
      sentence: 'Gegeben ___ zwei Punkte A und B.',
      translation: 'لتكن لدينا نقطتان A و B.',
      answer: 'seien',
      distractors: ['sei', 'sein'],
      topic: 'math',
      explanation: 'الفاعل جمع ([[zwei Punkte]]): [[seien]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تعني [[x sei eine Zahl]]؟',
      answer: 'لنفترض أنّ x عدد',
      distractors: ['يقول أحد إنّ x عدد', 'كان x عدداً'],
      topic: 'math',
      explanation: 'في العلوم تضع هذه الصيغة افتراضاً.',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل: [[Gott ___ Dank hat es geregnet.]]',
      answer: 'sei',
      topic: 'fixed',
      explanation: 'التعبير: [[Gott sei Dank]].',
    ),
    FillBlankExercise(
      sentence: 'Wie ___ auch sei, die Rechnung muss bezahlt werden.',
      translation: 'على أيّ حال، يجب دفع الفاتورة.',
      answer: 'dem',
      distractors: ['der', 'es dem'],
      topic: 'fixed',
      explanation:
          'السؤال وراءها [[Wie ist dem?]]، أي «كيف الأمر بالنسبة إلى ذلك؟»، '
          'لذلك [[das]] في Dativ: [[wie dem auch sei]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Es sei erwähnt, dass er gewonnen hat.',
      answer: 'Man sollte auch sagen, dass er gewonnen hat.',
      distractors: [
        'Jemand behauptet, dass er gewonnen hat.',
        'Er hat vielleicht gewonnen.',
      ],
      optionsAreGerman: true,
      topic: 'fixed',
      explanation: '[[es sei erwähnt]] تُدخل ملاحظة من الكاتب.',
    ),
    WordOrderExercise(
      sentence: 'Wie dem auch sei, wir bleiben Freunde.',
      translation: 'على أيّ حال نبقى أصدقاء.',
      topic: 'fixed',
      explanation: 'التعبير أولاً، ثم فاصلة، ثم جملة عادية.',
    ),
  ],
  words: c1KonjunktivOneWishWords,
);
