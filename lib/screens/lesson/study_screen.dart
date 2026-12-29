import 'package:material_ui/material_ui.dart';

import '../../data/lesson_exercises.dart';
import '../../l10n/l10n.dart';
import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/word.dart';
import '../../services/screen_guard.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';
import '../../widgets/speak_button.dart';
import '../../widgets/pronunciation_sheet.dart';
import '../../widgets/step_layout.dart';
import '../../widgets/word_image.dart';
import '../subscription/plus_gate.dart';
import 'exercise_view.dart';
import '../../models/journey.dart';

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
  const _ExamplesStep(this.examples);
  final List<Phrase> examples;
}

class _WordsStep extends _Step {
  const _WordsStep(this.words);
  final List<Word> words;
}

class _IntroStep extends _Step {
  const _IntroStep(this.title, this.message);
  final String title;
  final String message;
}

class _ExerciseStep extends _Step {
  const _ExerciseStep(this.exercise, this.header);
  final Exercise exercise;
  final String header;
}

/// مرحلة تعلّم في الدرس: الشرح والتمارين، ولا كلمات الدرس وتمارينها، ولا
/// تمارين الدعم. التمارين الكل بالتفسير بعد كل جواب. في الآخر تتسجّل
/// المرحلة ويرجع الطالب للدرس.
class StudyScreen extends StatefulWidget {
  const StudyScreen._({
    required this.lesson,
    required this._steps,
    required this.finishLabel,
    required this.onFinished,
    required this.onAnswer,
  });

  final Lesson lesson;
  final List<_Step> _steps;
  final String finishLabel;
  final Future<void> Function(ProgressController progress) onFinished;

  /// جواب على تمرين (XP، المهارات، دفتر الأخطاء).
  final void Function(ProgressController progress, Exercise e, bool correct)
  onAnswer;

  /// الشرح والتمارين ([LessonPart.grammar]) ولا الكلمات وتمارينها.
  static Future<void> openStudy(
    BuildContext context,
    Lesson lesson,
    LessonPart part, {
    bool replace = false,
  }) async {
    if (!ensurePlus(context, lesson.levelCode)) return;
    final exercises = LessonExercises.practice(lesson, part, context.l10n);
    final steps = <_Step>[
      if (part == LessonPart.grammar) ...[
        for (var i = 0; i < lesson.sections.length; i++)
          _SectionStep(lesson.sections[i], i + 1, lesson.sections.length),
        if (lesson.examples.isNotEmpty) _ExamplesStep(lesson.examples),
      ] else
        _WordsStep(lesson.words),
      for (var i = 0; i < exercises.length; i++)
        _ExerciseStep(
          exercises[i],
          context.l10n.exerciseOf(i + 1, exercises.length),
        ),
    ];
    await _open(
      context,
      replace: replace,
      screen: StudyScreen._(
        lesson: lesson,
        steps: steps,
        finishLabel: part == LessonPart.grammar
            ? context.l10n.studyFinishGrammar
            : context.l10n.studyFinishVocabulary,
        onFinished: (p) => p.recordStudy(lesson, part),
        onAnswer: (p, e, correct) =>
            p.recordAnswer(lesson, part, e, correct: correct),
      ),
    );
  }

  /// تمارين الدعم على النقاط اللي غلط فيها في آخر محاولة.
  static Future<void> openSupport(
    BuildContext context,
    Lesson lesson,
    LessonPart part, {
    bool replace = false,
  }) async {
    if (!ensurePlus(context, lesson.levelCode)) return;
    final topics = ProgressScope.of(context).track(lesson, part).weakTopics;
    final exercises = LessonExercises.support(
      lesson,
      part,
      topics,
      context.l10n,
    );
    await _open(
      context,
      replace: replace,
      screen: StudyScreen._(
        lesson: lesson,
        steps: [
          _IntroStep(
            context.l10n.stageSupport,
            part == LessonPart.grammar
                ? context.l10n.supportIntroGrammar
                : context.l10n.supportIntroVocabulary,
          ),
          for (var i = 0; i < exercises.length; i++)
            _ExerciseStep(
              exercises[i],
              context.l10n.supportOf(i + 1, exercises.length),
            ),
        ],
        finishLabel: context.l10n.supportFinish,
        onFinished: (p) => p.recordSupport(lesson, part),
        onAnswer: (p, e, correct) =>
            p.recordAnswer(lesson, part, e, correct: correct),
      ),
    );
  }

  static Future<void> _open(
    BuildContext context, {
    required bool replace,
    required Widget screen,
  }) {
    final route = MaterialPageRoute<void>(builder: (_) => screen);
    final navigator = Navigator.of(context);
    return replace ? navigator.pushReplacement(route) : navigator.push(route);
  }

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  int _index = 0;

  bool get _isLast => _index == widget._steps.length - 1;

  Future<void> _next() async {
    if (!_isLast) {
      setState(() => _index++);
      return;
    }
    final navigator = Navigator.of(context);
    await widget.onFinished(ProgressScope.of(context));
    if (mounted) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final step = widget._steps[_index];
    final l10n = context.l10n;
    final buttonLabel = _isLast ? widget.finishLabel : l10n.next;
    return SecureScreen(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: l10n.close,
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            l10n.lessonNumber(
              ProgressScope.of(context).lessonNumber(widget.lesson),
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(6),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: _index / widget._steps.length,
                  minHeight: 6,
                ),
              ),
            ),
          ),
        ),
        body: JourneyBackdrop(
          levelCode: widget.lesson.levelCode,
          child: switch (step) {
            _SectionStep(:final section, :final number, :final total) =>
              StepLayout(
                key: ValueKey('study-$_index'),
                header: l10n.explanationOf(number, total),
                bottom: StepButton(label: buttonLabel, onPressed: _next),
                child: SectionView(section: section),
              ),
            _ExamplesStep(:final examples) => StepLayout(
              key: ValueKey('study-$_index'),
              header: l10n.examples,
              bottom: StepButton(
                label: _isLast ? buttonLabel : l10n.startExercises,
                onPressed: _next,
              ),
              child: _ExamplesView(examples: examples),
            ),
            _WordsStep(:final words) => StepLayout(
              key: ValueKey('study-$_index'),
              header: l10n.lessonWords(l10n.countWords(words.length)),
              bottom: StepButton(
                label: _isLast ? buttonLabel : l10n.startExercises,
                onPressed: _next,
              ),
              child: _WordsView(words: words),
            ),
            _IntroStep(:final title, :final message) => StepLayout(
              key: ValueKey('study-$_index'),
              header: title,
              bottom: StepButton(label: l10n.start, onPressed: _next),
              child: Column(
                children: [
                  const SizedBox(height: 32),
                  const CircleAvatar(
                    radius: 44,
                    backgroundColor: AppColors.goldSoft,
                    child: Icon(
                      Icons.fitness_center,
                      size: 40,
                      color: AppColors.reward,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(title, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 10),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(height: 1.6),
                  ),
                ],
              ),
            ),
            _ExerciseStep(:final exercise, :final header) => ExerciseView(
              key: ValueKey('study-$_index'),
              exercise: exercise,
              header: header,
              showExplanation: true,
              cheer: context.l10n.cheer(
                JourneyStage.of(widget.lesson.levelCode),
                CheerKind.exercise,
                _index,
              ),
              onDone: (correct) {
                widget.onAnswer(ProgressScope.of(context), exercise, correct);
                _next();
              },
            ),
          },
        ),
      ),
    );
  }
}

/// فقرة من الشرح بجدولها.
class SectionView extends StatelessWidget {
  const SectionView({super.key, required this.section});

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
          context.l10n.examplesIntro,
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

class _WordsView extends StatelessWidget {
  const _WordsView({required this.words});

  final List<Word> words;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.l10n.wordsIntro,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 14),
        for (final word in words) WordCard(word: word),
      ],
    );
  }
}

/// بطاقة كلمة: الصورة (كان موجودة)، الكلمة بأداتها، الجمع، المعنى، المثال،
/// والصوت، وزرّ التدرّب على النطق.
class WordCard extends StatelessWidget {
  const WordCard({super.key, required this.word, this.trailing});

  final Word word;

  /// مثلاً علامة «محفوظة» في قائمة كلمات المستوى.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      key: ValueKey('word-${word.key}'),
      padding: const EdgeInsetsDirectional.only(bottom: 10),
      child: AppCard(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 6, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WordImage(word: word),
                  GermanText(
                    word.display,
                    style: textTheme.titleLarge?.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  if (word.isNoun)
                    MixedText(
                      word.hasPlural
                          ? context.l10n.wordPlural('[[${word.pluralDisplay}]]')
                          : context.l10n.wordNoPlural,
                      style: textTheme.bodySmall,
                    ),
                  const SizedBox(height: 4),
                  Text(word.meaning, style: textTheme.titleMedium),
                  const SizedBox(height: 6),
                  GermanText(word.example, style: textTheme.bodyMedium),
                  Text(
                    word.exampleTranslation,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                SpeakButton(text: word.display),
                IconButton(
                  key: ValueKey('pronounce-${word.key}'),
                  tooltip: context.l10n.pronunciationPractice,
                  // التسجيل بالأحمر.
                  color: AppColors.red,
                  onPressed: () => PronunciationSheet.show(context, word),
                  icon: const Icon(Icons.mic_none),
                ),
                ?trailing,
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PhraseCard extends StatelessWidget {
  const _PhraseCard({required this.phrase});

  final Phrase phrase;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GermanText(
            phrase.german,
            style: textTheme.titleLarge?.copyWith(color: AppColors.textPrimary),
          ),
          if (phrase.hint != null) ...[
            const SizedBox(height: 2),
            Text(
              context.l10n.pronunciationHint(phrase.hint!),
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.reward,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          const SizedBox(height: 6),
          MixedText(
            phrase.translation,
            style: textTheme.bodyMedium,
            germanStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
