import 'package:material_ui/material_ui.dart';

import '../../state/progress_controller.dart';
import '../../widgets/continue_card.dart';
import '../../widgets/level_map.dart';
import '../exams/exam_screen.dart';
import '../lesson/lesson_screen.dart';
import '../motivation/motivation_cards.dart';
import '../placement/placement_cards.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final next = progress.nextLesson;
    final exam = progress.pendingLevelExam;

    return Scaffold(
      appBar: AppBar(title: const Text('DeutschMaster')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const MotivationBar(),
          const SizedBox(height: 16),
          if (PlacementOfferCard.shouldShow(progress)) ...[
            const PlacementOfferCard(),
            const SizedBox(height: 16),
          ],
          ContinueCard(
            next: next,
            pendingExam: exam,
            onContinue: next != null
                ? (next.availableToday
                      ? () => LessonScreen.open(context, next.lesson)
                      : null)
                : exam != null
                ? () => ExamScreen.open(context, exam)
                : null,
          ),
          const SizedBox(height: 28),
          Text('خريطة المستويات', style: textTheme.titleLarge),
          const SizedBox(height: 4),
          Text('من الصفر حتى C1، خطوة بخطوة', style: textTheme.bodySmall),
          const SizedBox(height: 12),
          LevelMap(levels: progress.levels),
        ],
      ),
    );
  }
}
