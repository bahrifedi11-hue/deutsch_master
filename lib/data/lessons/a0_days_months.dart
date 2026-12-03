import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a0_days_months.dart';

const a0DaysMonths = Lesson(
  id: 'a0-06-days-months',
  levelCode: 'A0',
  titleArabic: 'أيام الأسبوع والشهور',
  titleGerman: 'Wochentage und Monate',
  sections: [
    ExplanationSection(
      title: 'أيام الأسبوع',
      body:
          'يبدأ الأسبوع في ألمانيا يوم الاثنين. وتنتهي أسماء الأيام كلها '
          'تقريباً بـ[[-tag]] (يوم)، إلا [[Mittwoch]] (منتصف الأسبوع).',
      phrases: [
        Phrase('Montag', 'الاثنين', hint: 'مونتاك'),
        Phrase('Dienstag', 'الثلاثاء', hint: 'دينستاك'),
        Phrase('Mittwoch', 'الأربعاء', hint: 'ميتڤوخ'),
        Phrase('Donnerstag', 'الخميس', hint: 'دونرستاك'),
        Phrase('Freitag', 'الجمعة', hint: 'فرايتاك'),
        Phrase('Samstag', 'السبت', hint: 'زامستاك'),
        Phrase('Sonntag', 'الأحد', hint: 'زونتاك'),
      ],
    ),
    ExplanationSection(
      title: 'الشهور',
      body:
          'أسماء الشهور قريبة من أسمائها في الفرنسية والإنجليزية، فهي سهلة '
          'الحفظ.',
      phrases: [
        Phrase('Januar · Februar · März', 'يناير · فبراير · مارس'),
        Phrase('April · Mai · Juni', 'أبريل · مايو · يونيو'),
        Phrase('Juli · August · September', 'يوليو · أغسطس · سبتمبر'),
        Phrase('Oktober · November · Dezember', 'أكتوبر · نوفمبر · ديسمبر'),
      ],
    ),
    ExplanationSection(
      title: '[[am]] و[[im]]',
      body:
          'مع الأيام نستعمل [[am]]: [[am Montag]] (يوم الاثنين).\n'
          'ومع الشهور نستعمل [[im]]: [[im Mai]] (في شهر مايو).\n'
          'و[[das Wochenende]] هو عطلة نهاية الأسبوع (السبت والأحد).',
      phrases: [
        Phrase('Welcher Tag ist heute?', 'ما اليوم؟'),
        Phrase('Heute ist Freitag.', 'اليوم هو الجمعة.'),
        Phrase('Am Montag arbeite ich.', 'يوم الاثنين أعمل.'),
        Phrase('Mein Geburtstag ist im Mai.', 'عيد ميلادي في شهر مايو.'),
      ],
    ),
  ],
  examples: [
    Phrase('Heute ist Mittwoch.', 'اليوم هو الأربعاء.'),
    Phrase('Morgen ist Donnerstag.', 'غداً هو الخميس.'),
    Phrase('Am Samstag spiele ich Fußball.', 'يوم السبت ألعب كرة القدم.'),
    Phrase('Am Sonntag ist die Bank zu.', 'يوم الأحد يكون البنك مغلقاً.'),
    Phrase('Im Juli ist es heiß.', 'في يوليو يكون الجوّ حارّاً.'),
    Phrase('Im Dezember ist es kalt.', 'في ديسمبر يكون الجوّ بارداً.'),
    Phrase('Schönes Wochenende!', 'عطلة نهاية أسبوع سعيدة!'),
    Phrase('Wann hast du Geburtstag? – Im März.', 'متى عيد ميلادك؟ – في مارس.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا اليوم؟',
      german: 'Donnerstag',
      answer: 'الخميس',
      distractors: ['الثلاثاء', 'الأحد'],
      explanation:
          '[[Donnerstag]] = الخميس. ترتيب الأيام: [[Montag]]، [[Dienstag]]، '
          '[[Mittwoch]]، [[Donnerstag]]، [[Freitag]]، [[Samstag]]، '
          '[[Sonntag]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ يوم يأتي بعد [[Montag]]؟',
      answer: 'Dienstag',
      distractors: ['Mittwoch', 'Sonntag'],
      optionsAreGerman: true,
      explanation:
          'بعد [[Montag]] (الاثنين) يأتي [[Dienstag]] (الثلاثاء). '
          'و[[Mittwoch]] (الأربعاء) يعني حرفياً «منتصف الأسبوع».',
    ),
    FillBlankExercise(
      sentence: 'Mein Geburtstag ist ___ Mai.',
      translation: 'عيد ميلادي في شهر مايو.',
      answer: 'im',
      distractors: ['am', 'um'],
      explanation:
          'مع الشهور نستعمل [[im]]: [[im Mai]]. ومع الأيام نستعمل [[am]]: '
          '[[am Montag]]. أما [[um]] فللساعة.',
    ),
    WordOrderExercise(
      sentence: 'Heute ist Freitag.',
      translation: 'اليوم هو الجمعة.',
      explanation:
          '[[Heute]] (اليوم) ثم الفعل [[ist]] ثم اسم اليوم. الفعل يأتي '
          'دائماً في المكان الثاني من الجملة.',
    ),
    TypingExercise(
      prompt: 'اكتب بالألمانية (بدون الأداة): «الأحد»',
      answer: 'Sonntag',
      explanation:
          'الأحد = [[Sonntag]] (من [[Sonne]] = الشمس). كل الأيام تنتهي '
          'بـ[[-tag]] إلا [[Mittwoch]]، وكلها مذكّرة: [[der Sonntag]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'كيف تقول «الأربعاء» بالألمانية؟',
      answer: 'Mittwoch',
      distractors: ['Montag', 'Freitag'],
      optionsAreGerman: true,
      topic: 'days',
    ),
    FillBlankExercise(
      sentence: '___ Sonntag habe ich frei.',
      translation: 'يوم الأحد أنا في إجازة.',
      answer: 'Am',
      distractors: ['Im', 'In'],
      topic: 'am-im',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الشهر الذي يأتي بعد [[Juni]]؟',
      answer: 'Juli',
      distractors: ['Mai', 'August'],
      optionsAreGerman: true,
      topic: 'months',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الكلمة؟',
      german: 'das Wochenende',
      answer: 'عطلة نهاية الأسبوع',
      distractors: ['الأسبوع القادم', 'يوم العمل'],
      topic: 'days',
    ),
    WordOrderExercise(
      sentence: 'Im Dezember ist es kalt.',
      translation: 'في ديسمبر يكون الجوّ بارداً.',
      topic: 'am-im',
    ),
  ],
  support: [
    // ── أيام الأسبوع ──
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا اليوم؟',
      german: 'Samstag',
      answer: 'السبت',
      distractors: ['الأحد', 'الجمعة'],
      topic: 'days',
      explanation:
          '[[Samstag]] = السبت. و[[Sonntag]] = الأحد، و[[Freitag]] = الجمعة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ يوم يأتي قبل [[Freitag]]؟',
      answer: 'Donnerstag',
      distractors: ['Samstag', 'Dienstag'],
      optionsAreGerman: true,
      topic: 'days',
      explanation:
          'الترتيب: [[Donnerstag]] (الخميس) ثم [[Freitag]] (الجمعة) ثم '
          '[[Samstag]] (السبت).',
    ),
    FillBlankExercise(
      sentence: 'Montag, Dienstag, ___, Donnerstag',
      translation: 'الاثنين، الثلاثاء، الأربعاء، الخميس',
      answer: 'Mittwoch',
      distractors: ['Mitwoch', 'Sonntag'],
      topic: 'days',
      explanation:
          'الأربعاء = [[Mittwoch]] بحرفي [[tt]]، وهو اليوم الوحيد الذي لا '
          'ينتهي بـ[[-tag]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[das Wochenende]]؟',
      answer: 'السبت والأحد',
      distractors: ['من الاثنين إلى الجمعة', 'يوم الجمعة فقط'],
      topic: 'days',
      explanation:
          '[[das Wochenende]] = نهاية الأسبوع: [[Samstag]] و[[Sonntag]]. '
          '([[Woche]] = أسبوع، و[[Ende]] = نهاية.)',
    ),
    WordOrderExercise(
      sentence: 'Morgen ist Montag.',
      translation: 'غداً هو الاثنين.',
      topic: 'days',
      explanation:
          '[[Morgen]] (غداً) أولاً، ثم الفعل [[ist]] في المكان الثاني، ثم '
          'اليوم.',
    ),
    // ── الشهور ──
    MultipleChoiceExercise(
      prompt: 'ما الشهر الذي يأتي بعد [[März]]؟',
      answer: 'April',
      distractors: ['Mai', 'Februar'],
      optionsAreGerman: true,
      topic: 'months',
      explanation:
          'الترتيب: [[Januar]]، [[Februar]]، [[März]]، [[April]]، [[Mai]]…',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا الشهر؟',
      german: 'Oktober',
      answer: 'أكتوبر',
      distractors: ['أغسطس', 'ديسمبر'],
      topic: 'months',
      explanation:
          'أسماء الشهور قريبة من أسمائها في العربية: [[Oktober]] = أكتوبر.',
    ),
    FillBlankExercise(
      sentence: 'Januar, ___, März',
      translation: 'يناير، فبراير، مارس',
      answer: 'Februar',
      distractors: ['Juni', 'Mai'],
      topic: 'months',
      explanation: 'فبراير = [[Februar]]، وهو الشهر الثاني.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «أغسطس» بالألمانية؟',
      answer: 'August',
      distractors: ['Juli', 'September'],
      optionsAreGerman: true,
      topic: 'months',
      explanation:
          'أغسطس = [[August]]. و[[Juli]] = يوليو، و[[September]] = سبتمبر.',
    ),
    MultipleChoiceExercise(
      prompt: 'كم شهراً في السنة؟',
      answer: 'zwölf Monate',
      distractors: ['zehn Monate', 'zwanzig Monate'],
      optionsAreGerman: true,
      topic: 'months',
      explanation:
          'السنة [[das Jahr]] فيها [[zwölf Monate]] (اثنا عشر شهراً). وجمع '
          '[[der Monat]] هو [[die Monate]].',
    ),
    // ── am وim ──
    FillBlankExercise(
      sentence: '___ Montag gehe ich zur Schule.',
      translation: 'يوم الاثنين أذهب إلى المدرسة.',
      answer: 'Am',
      distractors: ['Im', 'Um'],
      topic: 'am-im',
      explanation: 'مع أيام الأسبوع نستعمل [[am]]: [[am Montag]].',
    ),
    FillBlankExercise(
      sentence: 'Mein Geburtstag ist ___ April.',
      translation: 'عيد ميلادي في أبريل.',
      answer: 'im',
      distractors: ['am', 'um'],
      topic: 'am-im',
      explanation: 'مع الشهور نستعمل [[im]]: [[im April]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة؟',
      answer: 'am Freitag',
      distractors: ['im Freitag', 'in Freitag'],
      optionsAreGerman: true,
      topic: 'am-im',
      explanation:
          'اليوم مع [[am]]، والشهر مع [[im]]. إذن: [[am Freitag]] و[[im '
          'Juni]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة؟',
      answer: 'im Sommer',
      distractors: ['am Sommer', 'um Sommer'],
      optionsAreGerman: true,
      topic: 'am-im',
      explanation:
          'الفصول مثل الشهور تأتي مع [[im]]: [[im Sommer]]، [[im Winter]].',
    ),
    WordOrderExercise(
      sentence: 'Am Samstag habe ich Zeit.',
      translation: 'يوم السبت عندي وقت.',
      topic: 'am-im',
      explanation:
          'عندما نبدأ بالزمن [[Am Samstag]]، يأتي الفعل [[habe]] في المكان '
          'الثاني، ثم الفاعل [[ich]].',
    ),
  ],
  words: a0DaysMonthsWords,
);
