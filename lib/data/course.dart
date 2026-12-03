import '../models/lesson.dart';
import 'lessons/a0_alphabet.dart';
import 'lessons/a0_greetings.dart';
import 'lessons/a0_introductions.dart';

/// تعريف مستوى بلا تقدّم (التقدّم يتحسب في ProgressController).
class LevelDefinition {
  const LevelDefinition({
    required this.code,
    required this.title,
    required this.description,
    this.lessons = const [],
  });

  final String code;
  final String title;
  final String description;

  /// دروس المستوى بالترتيب. كل درس يتفتح بعد إكمال اللي قبلو.
  final List<Lesson> lessons;
}

/// محتوى الكورس كامل. كي يتزاد backend، هذا يتعوّض بـ repository.
abstract final class Course {
  static const levels = <LevelDefinition>[
    LevelDefinition(
      code: 'A0',
      title: 'البداية',
      description: 'الحروف، النطق، والتحيات الأساسية',
      lessons: [a0Alphabet, a0Greetings, a0Introductions],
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
