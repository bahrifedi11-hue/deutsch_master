import 'package:material_ui/material_ui.dart';

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/lesson_status.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import 'exercise_view.dart';
import '../../widgets/step_layout.dart';

/// شاشة الدرس: شرح ← أمثلة ← تمارين ← اختبار قصير ← النتيجة.
class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key, required this.lesson});

  final Lesson lesson;

  static Future<void> open(BuildContext context, Lesson lesson) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => LessonScreen(lesson: lesson)));

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

sealed class _Step {
  const _Step();
}

class _SectionStep extends _Step {
  const _SectionStep(this.section, this.number, this.total);
  final ExplanationSection section;
  final int number;
  final int total;
}

class _ExamplesStep extends _Step {
  const _ExamplesStep();
}

class _PracticeStep extends _Step {
  const _PracticeStep(this.exercise, this.number, this.total);
  final Exercise exercise;
  final int number;
  final int total;
}

class _QuizIntroStep extends _Step {
  const _QuizIntroStep();
}

class _QuizStep extends _Step {
  const _QuizStep(this.exercise, this.index, this.total);
  final Exercise exercise;
  final int index;
  final int total;
}

class _LessonScreenState extends State<LessonScreen> {
  late final List<_Step> _steps = _buildSteps(widget.lesson);
  late final int _quizIntroIndex = _steps.indexWhere(
    (s) => s is _QuizIntroStep,
  );

  int _index = 0;
  final Map<int, bool> _quizAnswers = {};
  QuizResult? _result;

  static List<_Step> _buildSteps(Lesson lesson) {
    final s = lesson.sections;
    final e = lesson.exercises;
    final q = lesson.quiz;
    return [
      for (var i = 0; i < s.length; i++) _SectionStep(s[i], i + 1, s.length),
      if (lesson.examples.isNotEmpty) const _ExamplesStep(),
      for (var i = 0; i < e.length; i++) _PracticeStep(e[i], i + 1, e.length),
      const _QuizIntroStep(),
      for (var i = 0; i < q.length; i++) _QuizStep(q[i], i, q.length),
    ];
  }

  void _next() => setState(() => _index++);

  void _onQuizAnswered(int questionIndex, bool correct) {
    _quizAnswers[questionIndex] = correct;
    if (_index < _steps.length - 1) {
      _next();
      return;
    }
    final result = QuizResult(
      correct: _quizAnswers.values.where((c) => c).length,
      total: widget.lesson.quiz.length,
    );
    setState(() => _result = result);
    ProgressScope.of(context).recordQuizResult(widget.lesson, result);
  }

  void _restartQuiz() => setState(() {
    _quizAnswers.clear();
    _result = null;
    _index = _quizIntroIndex;
  });

  void _restartLesson() => setState(() {
    _quizAnswers.clear();
    _result = null;
    _index = 0;
  });

  @override
  Widget build(BuildContext context) {
    final progress = _result != null ? 1.0 : _index / _steps.length;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: 'إغلاق الدرس',
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(widget.lesson.titleArabic),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(value: progress, minHeight: 6),
            ),
          ),
        ),
      ),
      body: _result != null
          ? _ResultView(
              lesson: widget.lesson,
              result: _result!,
              onRetryQuiz: _restartQuiz,
              onRestartLesson: _restartLesson,
            )
          : _buildStep(_steps[_index]),
    );
  }

  Widget _buildStep(_Step step) {
    return switch (step) {
      _SectionStep(:final section, :final number, :final total) => StepLayout(
        key: ValueKey('step-$_index'),
        header: 'الشرح · $number من $total',
        bottom: StepButton(label: 'التالي', onPressed: _next),
        child: _SectionView(section: section),
      ),
      _ExamplesStep() => StepLayout(
        key: ValueKey('step-$_index'),
        header: 'أمثلة',
        bottom: StepButton(label: 'ابدأ التمارين', onPressed: _next),
        child: _ExamplesView(examples: widget.lesson.examples),
      ),
      _PracticeStep(:final exercise, :final number, :final total) =>
        ExerciseView(
          key: ValueKey('step-$_index'),
          exercise: exercise,
          header: 'تمرين · $number من $total',
          onDone: (_) => _next(),
        ),
      _QuizIntroStep() => StepLayout(
        key: ValueKey('step-$_index'),
        header: 'الاختبار',
        bottom: StepButton(label: 'ابدأ الاختبار', onPressed: _next),
        child: _QuizIntroView(total: widget.lesson.quiz.length),
      ),
      _QuizStep(:final exercise, :final index, :final total) => ExerciseView(
        // الـ key فيه عدد المحاولات باش التمرين يتصفّر كي يعاود الاختبار.
        key: ValueKey('step-$_index-${_quizAnswers.length}'),
        exercise: exercise,
        header: 'الاختبار · سؤال ${index + 1} من $total',
        onDone: (correct) => _onQuizAnswered(index, correct),
      ),
    };
  }
}

class _SectionView extends StatelessWidget {
  const _SectionView({required this.section});

  final ExplanationSection section;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MixedText(section.title, style: textTheme.headlineSmall),
        const SizedBox(height: 14),
        MixedText(
          section.body,
          style: textTheme.bodyLarge?.copyWith(
            height: 1.7,
            color: AppColors.textPrimary,
          ),
        ),
        if (section.phrases.isNotEmpty) ...[
          const SizedBox(height: 18),
          for (final phrase in section.phrases) ...[
            _PhraseCard(phrase: phrase),
            const SizedBox(height: 10),
          ],
        ],
      ],
    );
  }
}

class _ExamplesView extends StatelessWidget {
  const _ExamplesView({required this.examples});

  final List<Phrase> examples;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'اقرأ كل جملة بالألمانية، ثم انظر إلى ترجمتها.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 14),
        for (final phrase in examples) ...[
          _PhraseCard(phrase: phrase),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _PhraseCard extends StatelessWidget {
  const _PhraseCard({required this.phrase});

  final Phrase phrase;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GermanText(
              phrase.german,
              style: textTheme.titleLarge?.copyWith(color: AppColors.primary),
            ),
            if (phrase.hint != null) ...[
              const SizedBox(height: 2),
              Text(
                'النطق: ${phrase.hint}',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
            const SizedBox(height: 6),
            MixedText(
              phrase.arabic,
              style: textTheme.bodyMedium,
              germanStyle: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizIntroView extends StatelessWidget {
  const _QuizIntroView({required this.total});

  final int total;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final needed = (total * ProgressController.passPercent / 100).ceil();
    return Column(
      children: [
        const SizedBox(height: 32),
        const CircleAvatar(
          radius: 44,
          backgroundColor: AppColors.secondarySoft,
          child: Icon(
            Icons.quiz_outlined,
            size: 44,
            color: AppColors.secondary,
          ),
        ),
        const SizedBox(height: 20),
        Text('الاختبار القصير', style: textTheme.headlineSmall),
        const SizedBox(height: 10),
        Text(
          '$total أسئلة حول ما تعلّمته في هذا الدرس.\n'
          'تحتاج إلى ${ProgressController.passPercent}% على الأقل '
          '($needed من $total) ليكتمل الدرس ويُفتح الدرس التالي.',
          textAlign: TextAlign.center,
          style: textTheme.bodyLarge?.copyWith(height: 1.6),
        ),
      ],
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({
    required this.lesson,
    required this.result,
    required this.onRetryQuiz,
    required this.onRestartLesson,
  });

  final Lesson lesson;
  final QuizResult result;
  final VoidCallback onRetryQuiz;
  final VoidCallback onRestartLesson;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final passed = result.passed;
    final color = passed ? AppColors.success : AppColors.error;
    final next = progress.lessonAfter(lesson);
    final canOpenNext =
        passed &&
        next != null &&
        progress.statusOf(next) != LessonStatus.locked;

    return StepLayout(
      header: 'النتيجة',
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (passed) ...[
            if (canOpenNext)
              StepButton(
                label: 'الدرس التالي',
                onPressed: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (_) => LessonScreen(lesson: next),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text('رجوع'),
            ),
          ] else ...[
            StepButton(label: 'أعد الاختبار', onPressed: onRetryQuiz),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: onRestartLesson,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text('راجع الدرس من الأول'),
            ),
          ],
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 24),
          Icon(
            passed ? Icons.emoji_events_outlined : Icons.refresh,
            size: 72,
            color: passed ? AppColors.secondary : AppColors.error,
          ),
          const SizedBox(height: 12),
          Text(
            '${result.percent}%',
            key: const ValueKey('quiz-percent'),
            textDirection: TextDirection.ltr,
            style: textTheme.displayMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            '${result.correct} إجابات صحيحة من ${result.total}',
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: 20),
          Text(
            passed
                ? 'أحسنت! اكتمل الدرس.'
                : 'تحتاج إلى ${ProgressController.passPercent}% على الأقل '
                      'لإكمال الدرس. راجع قليلاً ثم حاول مرة أخرى!',
            textAlign: TextAlign.center,
            style: textTheme.titleLarge?.copyWith(color: color),
          ),
          if (passed && next == null) ...[
            const SizedBox(height: 8),
            Text(
              'هذا آخر درس متاح حالياً.',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium,
            ),
          ],
        ],
      ),
    );
  }
}
