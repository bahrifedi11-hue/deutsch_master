import '../models/exam.dart';
import '../models/lesson.dart';
import 'exams/a0_level_exam.dart';
import 'lessons/a0_alphabet.dart';
import 'lessons/a0_colors.dart';
import 'lessons/a0_days_months.dart';
import 'lessons/a0_family.dart';
import 'lessons/a0_greetings.dart';
import 'lessons/a0_introductions.dart';
import 'lessons/a0_numbers.dart';
import 'lessons/a0_pronouns.dart';
import 'lessons/a0_sein_haben.dart';
import 'lessons/a0_w_questions.dart';

/// تعريف مستوى بلا تقدّم (التقدّم يتحسب في ProgressController).
class LevelDefinition {
  const LevelDefinition({
    required this.code,
    required this.title,
    required this.description,
    this.lessons = const [],
    this.levelExam,
  });

  final String code;
  final String title;
  final String description;

  /// دروس المستوى بالترتيب. كل درس يتفتح بعد إكمال اللي قبلو.
  final List<Lesson> lessons;

  /// الامتحان الشامل: يتفتح بعد [lessons] الكل، والنجاح فيه يفتح المستوى
  /// اللي بعدو. كان null، المستوى اللي بعدو يتفتح بإكمال الدروس.
  final LevelExam? levelExam;
}

/// محتوى الكورس كامل. كي يتزاد backend، هذا يتعوّض بـ repository.
abstract final class Course {
  static const levels = <LevelDefinition>[
    LevelDefinition(
      code: 'A0',
      title: 'البداية',
      description: 'الحروف والأرقام والتحية وأول جملة عن نفسك',
      lessons: [
        a0Alphabet,
        a0Greetings,
        a0Introductions,
        a0Numbers,
        a0Colors,
        a0DaysMonths,
        a0Family,
        a0Pronouns,
        a0SeinHaben,
        a0WQuestions,
      ],
      levelExam: a0LevelExam,
    ),
    LevelDefinition(
      code: 'A1',
      title: 'مبتدئ',
      description: 'جمل بسيطة عن نفسك وحياتك اليومية',
    ),
    LevelDefinition(
      code: 'A2',
      title: 'أساسي',
      description: 'التسوّق، المواعيد، والحديث عن الماضي',
    ),
    LevelDefinition(
      code: 'B1',
      title: 'متوسط',
      description: 'العمل، السفر، والتعبير عن رأيك',
    ),
    LevelDefinition(
      code: 'B2',
      title: 'فوق المتوسط',
      description: 'نقاشات أعمق ونصوص أطول',
    ),
    LevelDefinition(
      code: 'C1',
      title: 'متقدّم',
      description: 'لغة دقيقة وطليقة في كل المواقف',
    ),
  ];
}
