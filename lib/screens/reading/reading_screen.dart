import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/reading.dart';
import '../../services/android_speech.dart';
import '../../services/mistake_explainer.dart';
import '../../services/read_aloud.dart';
import '../../services/screen_guard.dart';
import '../../services/sentence_reading.dart';
import '../../services/speech_recognizer.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/speak_button.dart';
import '../../widgets/speech_problem.dart';
import '../../widgets/step_layout.dart';
import '../subscription/plus_gate.dart';

enum _Step { read, quiz, aloud, result }

/// نص قراءة على أربع مراحل: يسمع ويقرا، يجاوب على أسئلة الفهم، يقرا النص
/// بصوتو، ومن بعد النتيجة.
class ReadingScreen extends StatefulWidget {
  const ReadingScreen({super.key, required this.passage});

  final ReadingPassage passage;

  /// بلاصة شرح الأغلاط بالذكاء الاصطناعي (توّا ما فماش).
  static MistakeExplainer Function() createExplainer = NoMistakeExplainer.new;

  static Future<void> open(BuildContext context, ReadingPassage passage) async {
    if (!ensurePlus(context, passage.levelCode)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SecureScreen(child: ReadingScreen(passage: passage)),
      ),
    );
  }

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  ReadingPassage get passage => widget.passage;

  _Step _step = _Step.read;

  // أسئلة الفهم: الجواب لكل سؤال (رقم الخيار، ولا 0 = richtig و1 = falsch).
  final Map<int, int> _answers = {};
  bool _checked = false;
  int _quizPercent = 0;

  // القراءة بالصوت.
  SpeechRecognizer? _recognizer;
  late final MistakeExplainer _explainer = ReadingScreen.createExplainer();

  /// null: يتجهّز.
  SpeechStatus? _status;
  bool _listening = false;

  /// آخر استماع توقّف لأنو ما جا حتى كلام، والطالب ما بداش.
  bool _noResponse = false;

  /// التسجيل وقف قبل آخر النص: يكمّل من أوّل كلمة ما تسمعتش.
  bool _paused = false;

  /// الميكروفون يسمع بالحق في الجلسة الحالية («اقرأ الآن»). بين جلسة
  /// وجلسة المحرّك يتعاود يبدا، والكلام في الوقت هاذاك يضيع.
  bool _micReady = false;

  /// القراءة جملة بجملة (null قبل ما يبدا).
  SentenceReading? _reading;

  /// جلسات متتالية توفات من غير حتى كلمة (المحرّك يتعاود وحدو).
  int _emptySessions = 0;
  static const _maxEmptySessions = 3;

  /// النتيجة النهائية، كي يكمّل النص الكل.
  ReadAloudResult? _aloud;
  bool _skipped = false;
  String? _explanation;
  bool _explaining = false;

  @override
  void dispose() {
    if (_listening) _recognizer?.stop();
    super.dispose();
  }

  // ---------------------------------------------------------------- الفهم

  static int _correctOf(ReadingQuestion q) => switch (q) {
    ReadingChoice(:final answer) => answer,
    ReadingTrueFalse(:final answer) => answer ? 0 : 1,
  };

  void _checkQuiz() {
    final questions = passage.questions;
    var correct = 0;
    for (var i = 0; i < questions.length; i++) {
      if (_answers[i] == _correctOf(questions[i])) correct++;
    }
    setState(() {
      _checked = true;
      _quizPercent = correct * 100 ~/ questions.length;
    });
  }

  void _retryQuiz() => setState(() {
    _answers.clear();
    _checked = false;
  });

  // ------------------------------------------------------- القراءة بالصوت

  Future<void> _openAloud() async {
    setState(() => _step = _Step.aloud);
    if (_status == SpeechStatus.ready) return;
    await _initSpeech();
  }

  Future<void> _initSpeech() async {
    setState(() => _status = null);
    final recognizer = _recognizer ??= createSpeechRecognizer();
    final status = await recognizer.initialize();
    if (mounted) setState(() => _status = status);
  }

  /// يبدا القراءة من أوّل النص.
  Future<void> _startListening() async {
    setState(() {
      _reading = SentenceReading(passage.text);
      _aloud = null;
      _explanation = null;
      _paused = false;
      _noResponse = false;
      _emptySessions = 0;
      _listening = true;
    });
    await _listenSession();
  }

  /// يكمّل من أوّل كلمة ما تسمعتش.
  Future<void> _resume() async {
    setState(() {
      _paused = false;
      _noResponse = false;
      _emptySessions = 0;
      _listening = true;
    });
    await _listenSession();
  }

  /// الميكروفون جاهز: الإشارة «اقرأ الآن» (لون واهتزاز خفيف).
  void _markReady() {
    if (!mounted || !_listening || _micReady) return;
    setState(() => _micReady = true);
    unawaited(HapticFeedback.mediumImpact());
  }

  /// نافذة Google مفتوحة (الحل البديل): هي اللي تسمع.
  bool get _inDialog => switch (_recognizer) {
    FallbackRecognizer(engine: 'dialog') => true,
    _ => false,
  };

  Future<void> _listenSession() async {
    var heard = false;
    if (mounted) setState(() => _micReady = false);
    await _recognizer!.start(
      onReady: _markReady,
      onText: (text) {
        if (!mounted || !_listening) return;
        if (text.trim().isNotEmpty) {
          heard = true;
          _markReady();
        }
        final reading = _reading!;
        setState(() => reading.hear(text));
        if (reading.done) {
          _complete();
        } else if (reading.needsNewSession) {
          // الجملة ما نجحتش (يعاودها من أوّلها ولا يتخطّاها)، ولا يعاود
          // كلمات ضاعت في أوّلها: الكلام اللي بعد موش ليها.
          setState(reading.endSession);
          _pause();
        }
      },
      onDone: (end) {
        if (!mounted || !_listening) return;
        final reading = _reading!;
        setState(reading.endSession);
        if (reading.done) {
          _complete();
          return;
        }
        if (reading.failure != null) {
          _pause();
          return;
        }
        _emptySessions = heard ? 0 : _emptySessions + 1;
        switch (end) {
          case SpeechEnd.finished when _emptySessions < _maxEmptySessions:
            // سكت شوية: نكمّلو نسمعو من وين وقف.
            _listenSession();
          case SpeechEnd.complete when heard && reading.atSentenceStart:
            // نافذة Google رجّعت جملة كاملة: نفتحوها للجملة الجاية وحدنا.
            _listenSession();
          case SpeechEnd.noResponse when !reading.started:
            // ما جا حتى كلام والطالب ما بداش: رسالة.
            setState(() {
              _listening = false;
              _noResponse = true;
            });
          default:
            // التسجيل وقف وسط النص: «تابع من حيث توقّفت».
            _pause();
        }
      },
    );
  }

  /// الطالب تخطّى الجملة الحالية: تتحسب خاطئة، ونكمّلو بالجملة التالية.
  void _skipSentence() {
    final reading = _reading!;
    setState(reading.skipSentence);
    if (reading.done) _complete();
  }

  void _pause() {
    setState(() {
      _listening = false;
      _paused = true;
    });
    unawaited(_recognizer?.stop());
  }

  /// الطالب ضغط «توقّف»: الكلمات اللي وصلها تتثبّت.
  Future<void> _stopListening() async {
    setState(() => _listening = false);
    await _recognizer?.stop();
    if (!mounted) return;
    final reading = _reading!;
    setState(reading.endSession);
    if (reading.done) {
      _complete();
    } else {
      setState(() => _paused = true);
    }
  }

  /// النص كمل: النتيجة النهائية.
  void _complete() {
    setState(() {
      _listening = false;
      _paused = false;
      _aloud = _reading!.result;
    });
    unawaited(_recognizer?.stop());
  }

  Future<void> _explain() async {
    final aloud = _aloud;
    if (aloud == null) return;
    setState(() => _explaining = true);
    final text = await _explainer.explainReading(passage, aloud);
    if (mounted) {
      setState(() {
        _explaining = false;
        _explanation = text;
      });
    }
  }

  // ---------------------------------------------------------------- النتيجة

  ReadingResult get _result => ReadingResult(
    quizPercent: _quizPercent,
    readAloudPercent: _aloud?.percent,
    readAloudSkipped: _skipped,
  );

  Future<void> _finish({bool skipped = false}) async {
    if (_listening) await _stopListening();
    setState(() {
      _skipped = skipped;
      _step = _Step.result;
    });
    if (!mounted) return;
    await ProgressScope.of(context).recordReading(passage, _result);
  }

  // ------------------------------------------------------------------ البناء

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: GermanText(passage.title)),
      // مفتاح لكل مرحلة (ولنتيجة القراءة بالصوت): كل وحدة تبدا من فوق، موش
      // من بلاصة السكرول متاع اللي قبلها.
      body: KeyedSubtree(
        key: ValueKey((_step, _aloud != null)),
        child: switch (_step) {
          _Step.read => _buildRead(context),
          _Step.quiz => _buildQuiz(context),
          _Step.aloud => _buildAloud(context),
          _Step.result => _buildResult(context),
        },
      ),
    );
  }

  Widget _passageText(BuildContext context) => GermanText(
    passage.text,
    key: const ValueKey('reading-text'),
    style: Theme.of(context).textTheme.bodyLarge
        ?.copyWith(fontSize: 18, height: 1.7),
  );

  Widget _buildRead(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return StepLayout(
      header: context.l10n.readingListenRead,
      bottom: StepButton(
        key: const ValueKey('reading-to-quiz'),
        label: context.l10n.readingToQuiz,
        onPressed: () => setState(() => _step = _Step.quiz),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(passage.titleTranslation, style: textTheme.titleMedium),
          const SizedBox(height: 12),
          Center(child: SpeakButton(text: passage.text, large: true)),
          const SizedBox(height: 16),
          // مساحة القراءة: بيضاء والنص الألماني بالأسود.
          AppCard(
            padding: const EdgeInsets.all(18),
            child: _passageText(context),
          ),
        ],
      ),
    );
  }

  Widget _buildQuiz(BuildContext context) {
    final questions = passage.questions;
    final allAnswered = _answers.length == questions.length;
    final passed = _checked && _quizPercent >= readingQuizPassPercent;

    final Widget bottom;
    if (!_checked) {
      bottom = StepButton(
        key: const ValueKey('reading-check'),
        label: context.l10n.check,
        onPressed: allAnswered ? _checkQuiz : null,
      );
    } else if (passed) {
      bottom = StepButton(
        key: const ValueKey('reading-to-aloud'),
        label: context.l10n.readingToAloud,
        onPressed: _openAloud,
      );
    } else {
      bottom = StepButton(
        key: const ValueKey('reading-retry-quiz'),
        label: context.l10n.tryAgain,
        onPressed: _retryQuiz,
      );
    }

    return StepLayout(
      header: context.l10n.readingQuestions,
      bottom: bottom,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(context.l10n.readingText),
            children: [_passageText(context), const SizedBox(height: 12)],
          ),
          for (var i = 0; i < questions.length; i++) ...[
            _QuestionCard(
              index: i,
              question: questions[i],
              selected: _answers[i],
              correct: _checked ? _correctOf(questions[i]) : null,
              onSelect: _checked
                  ? null
                  : (option) => setState(() => _answers[i] = option),
            ),
            const SizedBox(height: 12),
          ],
          if (!passed) ...[
            // الطالب يعرف من الأوّل اللي القراءة بالصوت تجي بعد الأسئلة.
            Row(
              key: const ValueKey('reading-aloud-hint'),
              children: [
                const Icon(Icons.mic, color: AppColors.red),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    context.l10n.readingAloudHint(readingQuizPassPercent),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          if (_checked)
            ResultBanner(
              good: passed,
              textKey: const ValueKey('reading-quiz-result'),
              text: passed
                  ? context.l10n.readingQuizPassed(_quizPercent)
                  : context.l10n.readingQuizFailed(
                      _quizPercent,
                      readingQuizPassPercent,
                    ),
            ),
        ],
      ),
    );
  }

  Widget _buildAloud(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final aloud = _aloud;

    final status = _status;
    if (status == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final skip = StepButton(
      key: const ValueKey('reading-skip-aloud'),
      label: context.l10n.readingSkipAloud,
      onPressed: () => _finish(skipped: true),
    );
    final skipNote = Text(
      context.l10n.readingSkipNote,
      style: textTheme.bodySmall,
    );

    if (status != SpeechStatus.ready) {
      return StepLayout(
        header: context.l10n.readingAloudTitle,
        bottom: skip,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SpeechProblemCard(
              key: const ValueKey('reading-stt-unavailable'),
              text: speechProblemText(context.l10n, status),
              onRetry: _initSpeech,
            ),
            const SizedBox(height: 12),
            skipNote,
          ],
        ),
      );
    }

    if (_noResponse) {
      return StepLayout(
        header: context.l10n.readingAloudTitle,
        bottom: skip,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SpeechProblemCard(
              key: const ValueKey('reading-no-response'),
              text: speechNoResponseText(context.l10n),
              onRetry: _startListening,
            ),
            const SizedBox(height: 12),
            skipNote,
          ],
        ),
      );
    }

    final passed = aloud != null && aloud.percent >= readAloudPassPercent;
    final reading = _reading;
    final Widget bottom;
    if (_listening && _inDialog) {
      // النافذة فوق الشاشة: زرّ «توقّف» تحتها ما يخدمش.
      bottom = const SizedBox.shrink();
    } else if (_listening) {
      bottom = StepButton(
        key: const ValueKey('reading-stop'),
        label: context.l10n.stop,
        icon: Icons.stop,
        onPressed: _stopListening,
      );
    } else if (_paused) {
      bottom = StepButton(
        key: const ValueKey('reading-resume'),
        label: reading?.failure != null
            ? context.l10n.readingRedoSentence
            : context.l10n.continueTitle,
        icon: Icons.mic,
        onPressed: _resume,
      );
    } else if (aloud == null) {
      bottom = StepButton(
        key: const ValueKey('reading-start'),
        label: context.l10n.readingStart,
        icon: Icons.mic,
        onPressed: _startListening,
      );
    } else if (passed) {
      bottom = StepButton(
        key: const ValueKey('reading-finish'),
        label: context.l10n.finish,
        onPressed: _finish,
      );
    } else {
      bottom = StepButton(
        key: const ValueKey('reading-retry-aloud'),
        label: context.l10n.readingAgain,
        icon: Icons.mic,
        onPressed: _startListening,
      );
    }

    return StepLayout(
      header: context.l10n.readingAloudTitle,
      bottom: bottom,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (aloud == null) ...[
            if (reading != null && reading.retrying)
              Text.rich(
                key: const ValueKey('reading-retry'),
                spanWithBold(
                  context.l10n.readingRetryWords,
                  GermanText.isolate(
                    reading.retryWords.map((i) => reading.tokens[i]).join(' '),
                  ),
                ),
                style: textTheme.bodyMedium,
              )
            else if (reading?.failure case final failure?)
              Text(
                context.l10n.readingSentenceFailed(
                  failure.sentence + 1,
                  failure.percent,
                  readAloudSentencePassPercent,
                ),
                key: const ValueKey('reading-sentence-failed'),
                style: textTheme.bodyMedium,
              )
            else if (_paused)
              Text.rich(
                key: const ValueKey('reading-paused'),
                spanWithBold(
                  context.l10n.readingPaused,
                  GermanText.isolate(reading!.resumeWord ?? ''),
                ),
                style: textTheme.bodyMedium,
              )
            else
              Text(
                _listening
                    ? context.l10n.readingListening
                    : context.l10n.readingInstructions(
                        context.l10n.readingStart,
                        readAloudPassPercent,
                      ),
                style: textTheme.bodyMedium,
              ),
            if (reading != null && !reading.done && !reading.retrying) ...[
              const SizedBox(height: 6),
              Text(
                context.l10n.sentenceOf(
                  reading.current + 1,
                  reading.sentences.length,
                ),
                key: const ValueKey('reading-sentence-progress'),
                style: textTheme.bodySmall,
              ),
              if ((_listening && !_inDialog) || _paused)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    key: const ValueKey('reading-skip-sentence'),
                    onPressed: _skipSentence,
                    icon: const Icon(Icons.skip_next),
                    label: Text(context.l10n.readingSkipSentence),
                  ),
                ),
            ],
            const SizedBox(height: 12),
            if (_listening) _MicSignal(ready: _micReady, dialog: _inDialog),
            if (reading == null)
              _passageText(context)
            else
              _ColoredPassage(
                key: const ValueKey('reading-live'),
                text: passage.text,
                result: reading.result,
                sentence: reading.currentSentence,
                marked: reading.retrying
                    ? reading.retryWords.toSet()
                    : _paused
                    ? {reading.resumeAt}
                    : const {},
              ),
          ] else ...[
            ResultBanner(
              good: passed,
              textKey: const ValueKey('reading-aloud-result'),
              text: passed
                  ? context.l10n.readingAloudPassed(aloud.percent)
                  : context.l10n.readingAloudFailed(
                      aloud.percent,
                      readAloudPassPercent,
                    ),
            ),
            const SizedBox(height: 12),
            _ColoredPassage(
              key: const ValueKey('reading-colored'),
              text: passage.text,
              result: aloud,
            ),
            if (aloud.mistakes.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(context.l10n.mistakes, style: textTheme.titleMedium),
              const SizedBox(height: 6),
              for (final w in aloud.mistakes.take(20))
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      GermanText(w.text, style: textTheme.bodyLarge),
                      const SizedBox(width: 8),
                      Expanded(
                        child: w.status == ReadWordStatus.missed
                            ? Text(
                                context.l10n.notHeard,
                                style: textTheme.bodySmall,
                              )
                            : Text(
                                context.l10n.pronunciationHeard(
                                  GermanText.isolate(w.heard ?? ''),
                                ),
                                style: textTheme.bodySmall,
                              ),
                      ),
                    ],
                  ),
                ),
            ],
            const SizedBox(height: 16),
            _ExplainCard(
              available: _explainer.isAvailable,
              loading: _explaining,
              explanation: _explanation,
              onExplain: aloud.mistakes.isEmpty ? null : _explain,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResult(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final result = _result;
    return StepLayout(
      header: context.l10n.result,
      bottom: StepButton(
        key: const ValueKey('reading-done'),
        label: context.l10n.readingBackToTexts,
        onPressed: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(
            result.passed ? Icons.emoji_events_outlined : Icons.refresh,
            size: 64,
            color: result.passed ? AppColors.correct : AppColors.wrong,
          ),
          const SizedBox(height: 12),
          Text(
            result.passed
                ? context.l10n.readingPassed
                : context.l10n.readingNotPassed,
            key: const ValueKey('reading-final'),
            textAlign: TextAlign.center,
            style: textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Text(
            context.l10n.readingQuizPercent(result.quizPercent),
            style: textTheme.bodyLarge,
          ),
          Text(
            result.readAloudSkipped
                ? context.l10n.readAloudSkipped
                : context.l10n.readAloudPercent(result.readAloudPercent ?? 0),
            style: textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
    required this.index,
    required this.question,
    required this.selected,
    required this.correct,
    required this.onSelect,
  });

  final int index;
  final ReadingQuestion question;
  final int? selected;

  /// رقم الخيار الصحيح بعد التحقّق، ولا null قبل.
  final int? correct;
  final ValueChanged<int>? onSelect;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final (prompt, options) = switch (question) {
      ReadingChoice(:final question, :final options) => (question, options),
      ReadingTrueFalse(:final statement) => (
        statement,
        const ['richtig', 'falsch'],
      ),
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (question is ReadingTrueFalse)
              Text(context.l10n.trueOrFalse, style: textTheme.bodySmall),
            GermanText(prompt, style: textTheme.titleMedium),
            const SizedBox(height: 8),
            for (var o = 0; o < options.length; o++)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: _OptionButton(
                  key: ValueKey('reading-q$index-o$o'),
                  label: options[o],
                  selected: selected == o,
                  state: correct == null
                      ? null
                      : o == correct
                      ? true
                      : selected == o
                      ? false
                      : null,
                  onTap: onSelect == null ? null : () => onSelect!(o),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _OptionButton extends StatelessWidget {
  const _OptionButton({
    super.key,
    required this.label,
    required this.selected,
    required this.state,
    required this.onTap,
  });

  final String label;
  final bool selected;

  /// true: الجواب الصحيح، false: اختيار غالط، null: عادي.
  final bool? state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      true => AppColors.correct,
      false => AppColors.wrong,
      null => selected ? AppColors.selected : AppColors.divider,
    };
    final fill = switch (state) {
      true => AppColors.correctSoft,
      false => AppColors.wrongSoft,
      null => selected ? AppColors.selectedSoft : AppColors.surface,
    };
    return Material(
      color: fill,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: color, width: selected ? 2 : 1),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: GermanText(
            label,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }
}

/// النص بألوان القراءة: الذهبي صحيح، الأحمر غالط، والمشطوب ما تسمعش؛ اللي
/// ما وصلهاش الطالب بلا لون. [sentence] (الجملة الحالية) مظلّلة، و[resumeAt]
/// (الكلمة اللي يكمّل منها) بالخط العريض. الفواصل بين الكلمات (والفقرات)
/// تقعد كيف هي في النص.
/// إشارة الميكروفون: رمادي «انتظر…» وهو يتعاود يبدا، وأحمر «اقرأ الآن»
/// كي يسمع بالحق.
class _MicSignal extends StatelessWidget {
  const _MicSignal({required this.ready, required this.dialog});

  final bool ready;
  final bool dialog;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final (key, label, color, surface) = dialog
        ? (
            'reading-dialog',
            context.l10n.readingSpeakInDialog,
            AppColors.red,
            AppColors.primarySoft,
          )
        : ready
        ? (
            'reading-now',
            context.l10n.readingNow,
            AppColors.red,
            AppColors.primarySoft,
          )
        : (
            'reading-wait',
            context.l10n.readingWait,
            AppColors.locked,
            AppColors.lockedSurface,
          );
    return Center(
      key: ValueKey(key),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 20, 8),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mic, size: 32, color: color),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: textTheme.titleMedium?.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ColoredPassage extends StatelessWidget {
  const _ColoredPassage({
    super.key,
    required this.text,
    required this.result,
    this.sentence,
    this.marked = const {},
  });

  final String text;
  final ReadAloudResult result;
  final ReadingSentence? sentence;

  /// كلمات بالغليظ ومسطّرة: وين يكمّل الطالب، ولا الكلمات اللي يعاودها.
  final Set<int> marked;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6);
    final sentence = this.sentence;
    bool inSentence(int k) =>
        sentence != null && k >= sentence.start && k < sentence.end;
    // الجملة الحالية: الأحمر الفاتح (الحالة النشطة في الهوية).
    const highlight = TextStyle(backgroundColor: AppColors.primarySoft);

    final spans = <InlineSpan>[];
    var last = 0;
    var k = 0;
    for (final m in RegExp(r'\S+').allMatches(text)) {
      if (m.start > last) {
        // الفراغ بين كلمتين من نفس الجملة مظلّل كذلك.
        spans.add(
          TextSpan(
            text: text.substring(last, m.start),
            style: inSentence(k) && inSentence(k - 1) ? highlight : null,
          ),
        );
      }
      final word = k < result.words.length ? result.words[k] : null;
      final status = switch (word?.status) {
        ReadWordStatus.correct => const TextStyle(color: AppColors.correct),
        ReadWordStatus.wrong => const TextStyle(
          color: AppColors.wrong,
          fontWeight: FontWeight.w700,
          decoration: TextDecoration.underline,
        ),
        ReadWordStatus.missed => const TextStyle(
          color: AppColors.textSecondary,
          decoration: TextDecoration.lineThrough,
        ),
        ReadWordStatus.pending || null => const TextStyle(),
      };
      spans.add(
        TextSpan(
          text: m.group(0),
          style: status
              .merge(inSentence(k) ? highlight : null)
              .merge(
                marked.contains(k)
                    ? const TextStyle(
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
                      )
                    : null,
              ),
        ),
      );
      k++;
      last = m.end;
    }
    if (last < text.length) spans.add(TextSpan(text: text.substring(last)));
    return GermanText.rich(TextSpan(children: spans), style: base);
  }
}

/// بلاصة شرح الأغلاط بالذكاء الاصطناعي.
class _ExplainCard extends StatelessWidget {
  const _ExplainCard({
    required this.available,
    required this.loading,
    required this.explanation,
    required this.onExplain,
  });

  final bool available;
  final bool loading;
  final String? explanation;
  final VoidCallback? onExplain;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      key: const ValueKey('reading-explain'),
      color: AppColors.goldSoft,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome_outlined),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    context.l10n.explainMistakesTitle,
                    style: textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            if (!available)
              Text(context.l10n.explainMistakesSoon, style: textTheme.bodySmall)
            else if (loading)
              const Center(child: CircularProgressIndicator())
            else if (explanation != null)
              Text(explanation!, style: textTheme.bodyMedium)
            else
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: onExplain,
                  child: Text(context.l10n.explainMistakes),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
