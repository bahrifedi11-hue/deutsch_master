import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../data/comeback_questions.dart';
import '../../l10n/l10n.dart';
import '../../models/comeback.dart';
import '../../models/lesson.dart';
import '../../services/screen_guard.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/brand.dart';
import '../../widgets/german_text.dart';
import '../../widgets/step_layout.dart';
import '../lesson/exercise_view.dart';

/// امتحان الرجوع بعد غياب ([ProgressController.comebackDays]): مقدّمة، 12
/// سؤال بلا تصحيح، ومن بعد النتيجة وشنوّة يعمل. إجباري: يتعرض في بلاصة
/// التبويبات (`_Home`)، بلا زرّ خروج.
class ComebackScreen extends StatefulWidget {
  const ComebackScreen({
    super.key,
    required this.days,
    required this.onDone,
    this.onStarted,
    this.preview = false,
  });

  /// قدّاش من يوم فات على آخر نشاط.
  final int days;
  final VoidCallback onDone;
  final VoidCallback? onStarted;

  /// تجربة من أدوات المطوّر: النتيجة تتعرض وما تتسجّلش.
  final bool preview;

  static Random Function() createRandom = Random.new;

  static Future<void> openPreview(BuildContext context, int days) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (context) => ComebackScreen(
            days: days,
            preview: true,
            onDone: () => Navigator.of(context).pop(),
          ),
        ),
      );

  @override
  State<ComebackScreen> createState() => _ComebackScreenState();
}

class _ComebackScreenState extends State<ComebackScreen> {
  List<ComebackQuestion>? _questions;
  final List<bool> _answers = [];
  ComebackOutcome? _outcome;

  void _start() {
    final progress = ProgressScope.of(context);
    setState(() {
      _questions = comebackQuestions(
        progress.comebackLessons,
        context.l10n,
        ComebackScreen.createRandom(),
      );
    });
    widget.onStarted?.call();
  }

  void _onAnswered(bool correct) {
    final questions = _questions!;
    setState(() => _answers.add(correct));
    if (_answers.length < questions.length) return;
    final progress = ProgressScope.of(context);
    final answers = [for (final (i, q) in questions.indexed) (q, _answers[i])];
    setState(() => _outcome = progress.comebackOutcome(widget.days, answers));
    if (!widget.preview) progress.recordComeback(widget.days, answers);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final questions = _questions;
    final outcome = _outcome;
    return SecureScreen(
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.comebackName),
          automaticallyImplyLeading: widget.preview,
          bottom: questions == null || outcome != null
              ? null
              : PreferredSize(
                  preferredSize: const Size.fromHeight(6),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: LinearProgressIndicator(
                      value: _answers.length / questions.length,
                      minHeight: 6,
                    ),
                  ),
                ),
        ),
        body: outcome != null
            ? _result(context, outcome)
            : questions == null
            ? _intro(context)
            : ExerciseView(
                key: ValueKey('comeback-q${_answers.length}'),
                exercise: questions[_answers.length].exercise,
                header: l10n.quizHeader(
                  l10n.comebackName,
                  _answers.length + 1,
                  questions.length,
                ),
                onDone: _onAnswered,
              ),
      ),
    );
  }

  Widget _intro(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final lower = progress.comebackLowerLevel(widget.days);
    return StepLayout(
      header: l10n.comebackName,
      bottom: StepButton(
        key: const ValueKey('comeback-start'),
        label: l10n.quizStart,
        onPressed: _start,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BrandPanel(
            borderRadius: BorderRadius.circular(AppRadius.hero),
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 44),
            child: Column(
              children: [
                const BrandMark(width: 104),
                const SizedBox(height: 12),
                Text(
                  l10n.comebackTitle,
                  key: const ValueKey('comeback-title'),
                  textAlign: TextAlign.center,
                  style: textTheme.headlineSmall?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.comebackIntro(
              l10n.countDaysOblique(widget.days),
              l10n.countQuestionsOblique(comebackQuestionCount),
              GermanText.isolate(progress.comebackLessons.first.levelCode),
            ),
            style: textTheme.bodyLarge,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.comebackRule(comebackPassPercent),
            style: textTheme.bodyMedium,
          ),
          if (lower != null) ...[
            const SizedBox(height: 6),
            Text(
              l10n.comebackRuleLower(
                comebackLowerPercent,
                GermanText.isolate(lower),
              ),
              key: const ValueKey('comeback-rule-lower'),
              style: textTheme.bodyMedium,
            ),
          ],
          const SizedBox(height: 12),
          Text(l10n.comebackSafe, style: textTheme.bodySmall),
          if (widget.preview) ...[
            const SizedBox(height: 12),
            Text(
              l10n.comebackPreview,
              style: textTheme.titleSmall?.copyWith(color: AppColors.primary),
            ),
          ],
        ],
      ),
    );
  }

  Widget _result(BuildContext context, ComebackOutcome outcome) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final to = outcome.loweredTo;
    return StepLayout(
      key: const ValueKey('comeback-result'),
      header: l10n.result,
      bottom: StepButton(
        key: const ValueKey('comeback-done'),
        label: l10n.continueAction,
        onPressed: widget.onDone,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ResultBanner(
            good: outcome.passed,
            textKey: const ValueKey('comeback-message'),
            text: outcome.passed
                ? l10n.comebackPassed(outcome.percent)
                : to != null
                ? l10n.comebackLowered(outcome.percent, GermanText.isolate(to))
                : l10n.comebackReview(outcome.percent),
          ),
          if (to != null) ...[
            const SizedBox(height: 16),
            Text(
              outcome.review.isEmpty
                  ? l10n.comebackReopenExams(
                      GermanText.isolate(outcome.loweredFrom!),
                      GermanText.isolate(to),
                    )
                  : l10n.comebackReopenReview(
                      GermanText.isolate(outcome.loweredFrom!),
                    ),
              style: textTheme.bodyLarge,
            ),
          ],
          const SizedBox(height: 12),
          for (final lesson in outcome.review) ...[
            _LessonRow(lesson: lesson),
            const SizedBox(height: 8),
          ],
          if (!outcome.passed) ...[
            const SizedBox(height: 8),
            Text(l10n.comebackSafe, style: textTheme.bodySmall),
          ],
        ],
      ),
    );
  }
}

class _LessonRow extends StatelessWidget {
  const _LessonRow({required this.lesson});

  final Lesson lesson;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.all(14),
    child: Row(
      children: [
        const IconBubble(icon: Icons.replay),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            context.l10n.continueLesson(
              ProgressScope.of(context).lessonNumber(lesson),
              lesson.title,
            ),
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ],
    ),
  );
}
