import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../data/lesson_exercises.dart';
import '../../l10n/l10n.dart';
import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/lesson_status.dart';
import '../../services/screen_guard.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/journey_art.dart';
import '../../widgets/step_layout.dart';
import '../subscription/plus_gate.dart';
import 'exercise_view.dart';
import 'lesson_screen.dart';
import 'study_screen.dart';
import '../../models/journey.dart';
import '../../widgets/cheer.dart';

/// اختبار جزء من درس (القواعد ولا المفردات): أسئلة من غير تفسير، ومن بعد
/// النتيجة والخطوة الجاية حسب قاعدة الـ 3 محاولات.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.lesson, required this.part});

  final Lesson lesson;
  final LessonPart part;

  static Future<void> open(
    BuildContext context,
    Lesson lesson,
    LessonPart part,
  ) async {
    if (!ensurePlus(context, lesson.levelCode)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizScreen(lesson: lesson, part: part),
      ),
    );
  }

  /// يرتّب الأسئلة في كل محاولة. التستات تنجم تثبّتو.
  static Random Function() createRandom = Random.new;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Exercise>? _questions;

  /// -1 = صفحة البداية.
  int _index = -1;
  final List<bool> _answers = [];
  QuizResult? _result;

  Lesson get _lesson => widget.lesson;
  LessonPart get _part => widget.part;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // الأسئلة تتحدّد مرة وحدة، حسب رقم المحاولة، وترتيبها يتبدّل في كل
    // محاولة (ضدّ الغش).
    _questions ??= [
      ...LessonExercises.quiz(
        _lesson,
        _part,
        ProgressScope.of(context).track(_lesson, _part).attempts,
        context.l10n,
      ),
    ]..shuffle(QuizScreen.createRandom());
  }

  void _onAnswered(bool correct) {
    final questions = _questions!;
    ProgressScope.of(context).recordAnswer(
      _lesson,
      _part,
      questions[_answers.length],
      correct: correct,
      practice: false,
    );
    _answers.add(correct);
    if (_answers.length < questions.length) {
      setState(() => _index++);
      return;
    }
    final result = QuizResult(
      correct: _answers.where((c) => c).length,
      total: questions.length,
      passPercent: _part.passPercent,
    );
    final wrong = <String>{
      for (var i = 0; i < questions.length; i++)
        if (!_answers[i] && questions[i].topic != null) questions[i].topic!,
    };
    setState(() => _result = result);
    ProgressScope.of(context)
        .recordQuizAttempt(_lesson, _part, result, wrongTopics: wrong.toList());
  }

  @override
  Widget build(BuildContext context) {
    final questions = _questions!;
    final result = _result;
    final l10n = context.l10n;
    final title = _part == LessonPart.grammar
        ? l10n.grammarQuiz
        : l10n.vocabularyQuiz;
    return SecureScreen(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: l10n.close,
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(title),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(6),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: result != null
                      ? 1
                      : (_index + 1) / (questions.length + 1),
                  minHeight: 6,
                ),
              ),
            ),
          ),
        ),
        body: JourneyBackdrop(
          levelCode: _lesson.levelCode,
          child: result != null
              ? _QuizResultView(lesson: _lesson, part: _part, result: result)
              : _index < 0
              ? _intro(title, questions.length)
              : ExerciseView(
                  key: ValueKey('quiz-$_index'),
                  exercise: questions[_index],
                  header: l10n.quizHeader(title, _index + 1, questions.length),
                  onDone: _onAnswered,
                ),
        ),
      ),
    );
  }

  Widget _intro(String title, int total) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final track = ProgressScope.of(context).track(_lesson, _part);
    final needed = (total * _part.passPercent / 100).ceil();
    return StepLayout(
      header: title,
      bottom: StepButton(
        label: l10n.quizStart,
        onPressed: () => setState(() => _index = 0),
      ),
      child: Column(
        children: [
          const SizedBox(height: 32),
          const CircleAvatar(
            radius: 44,
            backgroundColor: AppColors.goldSoft,
            child: Icon(Icons.quiz_outlined, size: 44, color: AppColors.reward),
          ),
          const SizedBox(height: 20),
          Text(title, style: textTheme.headlineSmall),
          const SizedBox(height: 10),
          Text(
            l10n.quizIntro(
              l10n.countQuestions(total),
              _part.passPercent,
              needed,
              total,
            ),
            textAlign: TextAlign.center,
            style: textTheme.bodyLarge?.copyWith(height: 1.6),
          ),
          if (!track.passed) ...[
            const SizedBox(height: 12),
            Text(
              l10n.attemptsLeft(track.attemptsLeft, maxAttempts),
              key: const ValueKey('quiz-attempts-left'),
              style: textTheme.titleMedium?.copyWith(color: AppColors.primary),
            ),
          ],
        ],
      ),
    );
  }
}

class _QuizResultView extends StatelessWidget {
  const _QuizResultView({
    required this.lesson,
    required this.part,
    required this.result,
  });

  final Lesson lesson;
  final LessonPart part;
  final QuizResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final progress = ProgressScope.of(context);
    final track = progress.track(lesson, part);
    final passed = result.passed;
    final color = passed ? AppColors.correct : AppColors.wrong;
    final lessonDone =
        progress.isCompleted(lesson) && !progress.needsReview(lesson);
    final next = progress.lessonAfter(lesson);
    final nextStatus = next == null ? null : progress.statusOf(next);

    final String message;
    final List<Widget> buttons;
    final back = OutlinedButton(
      onPressed: () => Navigator.of(context).pop(),
      style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
      child: Text(l10n.backToLesson),
    );

    if (passed) {
      if (lessonDone) {
        message = l10n.quizLessonDone;
      } else if (part == LessonPart.grammar) {
        message = l10n.quizGrammarPassed;
      } else {
        message = l10n.quizVocabularyPassed;
      }
      buttons = [
        if (lessonDone && nextStatus == LessonStatus.unlocked)
          StepButton(
            label: l10n.lessonNext,
            onPressed: () => LessonScreen.replaceWith(context, next!),
          ),
        back,
      ];
    } else if (track.supportPending) {
      message = l10n.quizFailedSupport(
        part.passPercent,
        track.attemptsLeft,
        l10n.countAttemptsOblique(maxAttempts),
      );
      buttons = [
        StepButton(
          label: l10n.stageSupport,
          onPressed: () =>
              StudyScreen.openSupport(context, lesson, part, replace: true),
        ),
        back,
      ];
    } else {
      message = part == LessonPart.grammar
          ? l10n.quizRestudyGrammar(l10n.countAttemptsOblique(maxAttempts))
          : l10n.quizRestudyVocabulary(l10n.countAttemptsOblique(maxAttempts));
      buttons = [
        StepButton(
          label: part == LessonPart.grammar
              ? l10n.quizRedoLesson
              : l10n.quizRedoWords,
          onPressed: () =>
              StudyScreen.openStudy(context, lesson, part, replace: true),
        ),
        back,
      ];
    }

    return StepLayout(
      header: l10n.result,
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final b in buttons) ...[b, const SizedBox(height: 8)],
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 24),
          Icon(
            passed ? Icons.emoji_events_outlined : Icons.refresh,
            size: 72,
            color: passed ? AppColors.reward : AppColors.wrong,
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
            l10n.correctOf(
              l10n.countCorrectAnswers(result.correct),
              result.total,
            ),
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: 20),
          Text(
            message,
            key: const ValueKey('quiz-message'),
            textAlign: TextAlign.center,
            style: textTheme.titleMedium?.copyWith(color: color, height: 1.6),
          ),
          if (passed && lessonDone) ...[
            const SizedBox(height: 20),
            CheerBanner(
              levelCode: lesson.levelCode,
              kind: CheerKind.lesson,
              seed: CheerBanner.seedOf(lesson.id),
            ),
          ],
          if (passed && lessonDone && nextStatus == LessonStatus.tomorrow) ...[
            const SizedBox(height: 12),
            Text(
              l10n.quizDailyLimit,
              key: const ValueKey('daily-limit-message'),
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium,
            ),
          ],
        ],
      ),
    );
  }
}
