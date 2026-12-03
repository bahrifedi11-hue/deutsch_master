import '../../models/exercise.dart';
import '../../models/lesson.dart';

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
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ يوم يأتي بعد [[Montag]]؟',
      answer: 'Dienstag',
      distractors: ['Mittwoch', 'Sonntag'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: 'Mein Geburtstag ist ___ Mai.',
      translation: 'عيد ميلادي في شهر مايو.',
      answer: 'im',
      distractors: ['am', 'um'],
    ),
    WordOrderExercise(
      sentence: 'Heute ist Freitag.',
      translation: 'اليوم هو الجمعة.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'كيف تقول «الأربعاء» بالألمانية؟',
      answer: 'Mittwoch',
      distractors: ['Montag', 'Freitag'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: '___ Sonntag habe ich frei.',
      translation: 'يوم الأحد أنا في إجازة.',
      answer: 'Am',
      distractors: ['Im', 'In'],
    ),
    MultipleChoiceExercise(
      prompt: 'ما الشهر الذي يأتي بعد [[Juni]]؟',
      answer: 'Juli',
      distractors: ['Mai', 'August'],
      optionsAreGerman: true,
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الكلمة؟',
      german: 'das Wochenende',
      answer: 'عطلة نهاية الأسبوع',
      distractors: ['الأسبوع القادم', 'يوم العمل'],
    ),
    WordOrderExercise(
      sentence: 'Im Dezember ist es kalt.',
      translation: 'في ديسمبر يكون الجوّ بارداً.',
    ),
  ],
);
