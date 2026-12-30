import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/motivation.dart';
import '../../services/screen_guard.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/brand.dart';
import '../../widgets/skill_page.dart';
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
      appBar: SkillAppBar(title: Text(context.l10n.mistakesTitle)),
      body: mistakes.isEmpty && closed.isEmpty
          ? Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    const IconBubble(
                      icon: Icons.done_all,
                      background: AppColors.correctSoft,
                      foreground: AppColors.correct,
                      size: 80,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      context.l10n.mistakesEmpty,
                      key: const ValueKey('mistakes-empty'),
                      textAlign: TextAlign.center,
                      style: textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              // تحت: مسافة أزرار الهاتف، باش آخر عنصر ما يتغطّاش.
              padding: EdgeInsets.only(
                bottom: 24 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                BrandPanel(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const IconBubble(icon: Icons.edit_note, size: 52),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              context.l10n.mistakesToReview(
                                context.l10n.countQuestions(mistakes.length),
                              ),
                              style: textTheme.titleLarge?.copyWith(
                                color: AppColors.rewardOnDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        context.l10n.mistakesRule,
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.onDarkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                for (final child in [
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
                      label: Text(
                        context.l10n.mistakesPractice(mistakes.length),
                      ),
                    ),
                  const SizedBox(height: 4),
                  for (final e in byLesson.entries) ...[
                    const SizedBox(height: 12),
                    AppCard(
                      key: ValueKey('mistakes-lesson-${e.key}'),
                      child: CardTitle(
                        icon: Icons.menu_book_outlined,
                        title:
                            progress.mistakeLesson(e.value.first)?.title ??
                            context.l10n.lessonFallback,
                        subtitle: context.l10n.mistakesLessonLine(
                          context.l10n.countQuestions(e.value.length),
                          e.value.where((m) => m.correctDays.isNotEmpty).length,
                        ),
                        trailing: LevelCodeBadge(
                          code: mistakeLevel(e.value.first),
                        ),
                      ),
                    ),
                  ],
                ])
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.pageHorizontal,
                    ),
                    child: child,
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
      appBar: SkillAppBar(
        title: Text(context.l10n.mistakesPracticeTitle),
        progress: _index / total,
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
                  const IconBubble(
                    icon: Icons.done_all,
                    background: AppColors.correctSoft,
                    foreground: AppColors.correct,
                    size: 80,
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
