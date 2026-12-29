import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/motivation.dart';
import '../../services/screen_guard.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/step_layout.dart';
import '../lesson/exercise_view.dart';
import '../subscription/plus_gate.dart';
import '../../models/journey.dart';

/// دفتر الأخطاء: الأسئلة اللي غلط فيها، حسب الدرس. السؤال يخرج بعد جوابين
/// صحيحين في يومين مختلفين.
class MistakesScreen extends StatelessWidget {
  const MistakesScreen({super.key});

  static Future<void> open(BuildContext context) => Navigator.of(context)
      .push(MaterialPageRoute<void>(builder: (_) => const MistakesScreen()));

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final mistakes = openMistakes(context);
    final closed = progress.mistakes.where((m) => !mistakes.contains(m));
    final byLesson = <String, List<Mistake>>{};
    for (final m in mistakes) {
      byLesson.putIfAbsent(m.lessonId, () => []).add(m);
    }
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.mistakesTitle)),
      body: mistakes.isEmpty && closed.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  context.l10n.mistakesEmpty,
                  key: const ValueKey('mistakes-empty'),
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge,
                ),
              ),
            )
          : ListView(
              // تحت: مسافة أزرار الهاتف، باش آخر عنصر ما يتغطّاش.
              padding: EdgeInsets.fromLTRB(
                20,
                8,
                20,
                24 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                Text(context.l10n.mistakesRule, style: textTheme.bodyMedium),
                const SizedBox(height: 12),
                if (closed.isNotEmpty) ...[
                  PlusNeededCard.level(
                    mistakeLevel(closed.first),
                    key: const ValueKey('mistakes-closed'),
                  ),
                  const SizedBox(height: 12),
                ],
                if (mistakes.isNotEmpty)
                  FilledButton.icon(
                    key: const ValueKey('mistakes-practice'),
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SecureScreen(
                          child: _MistakesPractice(mistakes: mistakes),
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.replay),
                    label: Text(context.l10n.mistakesPractice(mistakes.length)),
                  ),
                const SizedBox(height: 16),
                for (final e in byLesson.entries)
                  Card(
                    child: ListTile(
                      key: ValueKey('mistakes-lesson-${e.key}'),
                      leading: const Icon(
                        Icons.menu_book_outlined,
                        color: AppColors.primary,
                      ),
                      title: Text(
                        progress.mistakeLesson(e.value.first)?.title ??
                            context.l10n.lessonFallback,
                      ),
                      subtitle: Text(
                        context.l10n.mistakesLessonLine(
                          context.l10n.countQuestions(e.value.length),
                          e.value.where((m) => m.correctDays.isNotEmpty).length,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

class _MistakesPractice extends StatefulWidget {
  const _MistakesPractice({required this.mistakes});

  final List<Mistake> mistakes;

  @override
  State<_MistakesPractice> createState() => _MistakesPracticeState();
}

class _MistakesPracticeState extends State<_MistakesPractice> {
  int _index = 0;
  int _correct = 0;

  @override
  Widget build(BuildContext context) {
    final total = widget.mistakes.length;
    final done = _index >= total;
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.mistakesPracticeTitle),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: LinearProgressIndicator(value: _index / total, minHeight: 6),
        ),
      ),
      body: done
          ? StepLayout(
              header: context.l10n.finished,
              bottom: StepButton(
                key: const ValueKey('mistakes-done'),
                label: context.l10n.mistakesBack,
                onPressed: () => Navigator.of(context).pop(),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  const Icon(
                    Icons.check_circle_outline,
                    size: 64,
                    color: AppColors.correct,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    context.l10n.mistakesSummary(_correct, total),
                    key: const ValueKey('mistakes-summary'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.l10n.mistakesCleared,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : ExerciseView(
              key: ValueKey('mistake-$_index'),
              exercise: widget.mistakes[_index].exercise,
              header: context.l10n.questionOf(_index + 1, total),
              showExplanation: true,
              cheer: context.l10n.cheer(
                JourneyStage.of(
                  ProgressScope.of(context)
                          .mistakeLesson(widget.mistakes[_index])
                          ?.levelCode ??
                      'A0',
                ),
                CheerKind.exercise,
                _index,
              ),
              onDone: (correct) {
                ProgressScope.of(context).recordMistakePractice(
                  widget.mistakes[_index],
                  correct: correct,
                );
                setState(() {
                  if (correct) _correct++;
                  _index++;
                });
              },
            ),
    );
  }
}
