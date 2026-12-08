import 'package:material_ui/material_ui.dart';

import '../../l10n/arabic_count.dart';
import '../../models/motivation.dart';
import '../../services/screen_guard.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/step_layout.dart';
import '../lesson/exercise_view.dart';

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
    final mistakes = progress.mistakes;
    final byLesson = <String, List<Mistake>>{};
    for (final m in mistakes) {
      byLesson.putIfAbsent(m.lessonId, () => []).add(m);
    }
    return Scaffold(
      appBar: AppBar(title: const Text('دفتر الأخطاء')),
      body: mistakes.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  'لا توجد أخطاء الآن. كل سؤال تخطئ فيه يُسجَّل هنا حتى تجيب '
                  'عنه إجابة صحيحة في يومين مختلفين.',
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
                Text(
                  'كل سؤال يخرج من الدفتر بعد إجابتين صحيحتين في يومين '
                  'مختلفين.',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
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
                  label: Text('تدرّب على الأخطاء (${mistakes.length})'),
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
                        progress.mistakeLesson(e.value.first)?.titleArabic ??
                            'درس',
                      ),
                      subtitle: Text(
                        '${countOf(e.value.length, Nouns.question)} · '
                        '${e.value.where((m) => m.correctDays.isNotEmpty).length}'
                        ' في الطريق للخروج',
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
        title: const Text('تمارين الأخطاء'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: LinearProgressIndicator(value: _index / total, minHeight: 6),
        ),
      ),
      body: done
          ? StepLayout(
              header: 'انتهيت',
              bottom: StepButton(
                key: const ValueKey('mistakes-done'),
                label: 'رجوع إلى الدفتر',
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
                    'أجبت إجابة صحيحة عن $_correct من $total.',
                    key: const ValueKey('mistakes-summary'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'الأسئلة التي أجبت عنها صحيحاً في يومين مختلفين خرجت من '
                    'الدفتر.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : ExerciseView(
              key: ValueKey('mistake-$_index'),
              exercise: widget.mistakes[_index].exercise,
              header: 'سؤال ${_index + 1} من $total',
              showExplanation: true,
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
