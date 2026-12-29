import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/exam.dart';
import '../../services/screen_guard.dart';
import '../../services/speaker.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import '../../widgets/step_layout.dart';
import '../../widgets/translation_gate.dart';
import '../subscription/plus_gate.dart';
import 'exam_result_view.dart';
import 'exam_speaking.dart';
import 'exam_widgets.dart';
import '../journey/journey_arrival_screen.dart';

enum _Phase { overview, sectionIntro, running, result }

/// امتحان (تدريبي ولا شامل): نظرة عامة ← لكل قسم (مقدّمة ← القسم بالـ Timer) ← النتيجة.
class ExamScreen extends StatefulWidget {
  const ExamScreen({super.key, required this.exam});

  final Exam exam;

  /// يصنع القارئ الصوتي. التستات تعوّضو بقارئ وهمي.
  static Speaker Function() createSpeaker = TtsSpeaker.new;

  /// يرتّب الأسئلة والخيارات في كل محاولة. التستات تنجم تثبّتو.
  static Random Function() createRandom = Random.new;

  /// يفتح [exam] بلغة الشرح (`ProgressController.localizedExam`)، كان
  /// مترجم (وإلا تنبيه، شوف [ensureTranslated]).
  static Future<void> open(BuildContext context, Exam exam) async {
    final level = switch (exam) {
      PracticeExam(:final levelCode) => levelCode,
      LevelExam(:final levelCode) => levelCode,
    };
    if (!ensurePlus(context, level)) return;
    if (!ensureTranslated(context, exam.id)) return;
    final localized = ProgressScope.of(context).localizedExam(exam);
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => ExamScreen(exam: localized)),
    );
  }

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> with WidgetsBindingObserver {
  late final Speaker _speaker = ExamScreen.createSpeaker();

  /// ترتيب هذه المحاولة: الأسئلة داخل كل جزء، والخيارات داخل كل سؤال
  /// (أرقام الخيارات الأصلية، باش التصحيح يقعد على [ChoiceQuestion.answer]).
  final Map<Object, List<Object>> _partOrder = {};
  final Map<String, List<int>> _optionOrder = {};

  /// قدّاش مرّة خرج من التطبيق وسط قسم، وهل هو برّا توّا.
  int _leaves = 0;
  bool _away = false;

  /// محفوظ هنا باش نجمو نستعملوه في dispose.
  late ProgressController _progress;

  _Phase _phase = _Phase.overview;
  int _sectionIndex = 0;

  final Map<String, Object> _answers = {};
  final Map<String, int> _plays = {};
  final Map<String, TextEditingController> _writing = {};
  String? _playingId;
  bool? _germanVoiceAvailable;

  Timer? _timer;
  Duration _remaining = Duration.zero;
  ExamResult? _result;

  Exam get _exam => widget.exam;
  ExamSection get _section => _exam.sections[_sectionIndex];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _shuffle(ExamScreen.createRandom());
    for (final s in _exam.sections) {
      if (s is WritingSection) {
        for (final t in s.tasks) {
          _writing[t.id] = TextEditingController();
        }
      }
    }
    if (_exam.sections.any(
      (s) => s is ListeningSection || s is SpeakingSection,
    )) {
      _speaker.isGermanAvailable().then((ok) {
        if (mounted) setState(() => _germanVoiceAvailable = ok);
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _progress = ProgressScope.of(context);
  }

  void _shuffle(Random random) {
    void options(ExamQuestion q) {
      if (q is ChoiceQuestion && !q.fixedOrder) {
        _optionOrder[q.id] = [for (var i = 0; i < q.options.length; i++) i]
          ..shuffle(random);
      }
    }

    for (final s in _exam.sections) {
      switch (s) {
        case GrammarSection(:final parts):
          for (final p in parts) {
            if (p.keepOrder) continue;
            _partOrder[p] = [...p.questions]..shuffle(random);
          }
        case ReadingSection(:final parts):
          for (final p in parts) {
            if (p.keepOrder) continue;
            _partOrder[p] = [...p.questions]..shuffle(random);
          }
        case ListeningSection(:final parts):
          for (final p in parts) {
            _partOrder[p] = [...p.items]..shuffle(random);
          }
        case WritingSection() || SpeakingSection():
          break;
      }
      s.questions.forEach(options);
    }
  }

  List<T> _ordered<T>(Object part, List<T> original) =>
      _partOrder[part]?.cast<T>() ?? original;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.hidden || AppLifecycleState.paused:
        // في المحادثة ما فماش ما يتغشّ، ونافذة إذن الميكروفون موش خروج.
        if (_away || _phase != _Phase.running || _section is SpeakingSection) {
          return;
        }
        _away = true;
        _leaves++;
        // المرّة الثانية: القسم يتسلّم وحدو، من غير ما يستنّى الرجوع.
        if (_leaves >= 2) _finishSection(timedOut: false, leftApp: true);
      case AppLifecycleState.resumed:
        if (!_away) return;
        _away = false;
        if (_leaves == 1) {
          _showLeaveNotice(
            context.l10n.examLeftTitle,
            context.l10n.examLeftMessage,
          );
        } else {
          _showLeaveNotice(
            context.l10n.examSubmittedTitle,
            context.l10n.examSubmittedMessage,
          );
        }
      case AppLifecycleState.inactive || AppLifecycleState.detached:
        break;
    }
  }

  void _showLeaveNotice(String title, String message) {
    if (!mounted) return;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        key: const ValueKey('exam-leave-notice'),
        title: Text(title),
        content: Text(message),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.l10n.ok),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _speaker.stop();
    if (_phase == _Phase.running && _section is WritingSection) {
      _saveWriting();
    }
    for (final c in _writing.values) {
      c.dispose();
    }
    super.dispose();
  }

  // ── التنقّل بين المراحل ─────────────────────────────────────────────

  void _startExam() => setState(() {
    _sectionIndex = 0;
    _phase = _Phase.sectionIntro;
  });

  void _startSection() {
    _timer?.cancel();
    setState(() {
      _remaining = _section.timeLimit;
      _phase = _Phase.running;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    if (!mounted) return;
    final next = _remaining - const Duration(seconds: 1);
    if (next <= Duration.zero) {
      setState(() => _remaining = Duration.zero);
      _finishSection(timedOut: true);
    } else {
      setState(() => _remaining = next);
    }
  }

  Future<void> _confirmFinishSection() async {
    final unanswered = _section.questions
        .where((q) => !_answers.containsKey(q.id))
        .length;
    if (unanswered > 0) {
      final ok = await _confirm(
        title: context.l10n.examFinishSectionQuestion,
        message: context.l10n.examUnanswered(unanswered),
        confirmLabel: context.l10n.examFinishSection,
      );
      if (!ok || !mounted) return;
    }
    _finishSection(timedOut: false);
  }

  void _finishSection({required bool timedOut, bool leftApp = false}) {
    _timer?.cancel();
    _timer = null;
    _speaker.stop();
    if (_section is WritingSection) _saveWriting();
    if (timedOut && !leftApp) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.examTimeUp)));
    }
    setState(() {
      _playingId = null;
      _sectionIndex++;
      _phase = _Phase.sectionIntro;
    });
    if (_sectionIndex >= _exam.sections.length) _finishExam();
  }

  void _finishExam() {
    final weak = <String>{};
    final lessonScores = <String, LessonScore>{};
    for (final s in _exam.sections) {
      for (final q in s.questions) {
        final id = q.lessonId;
        if (id == null) continue;
        final right = q.isCorrect(_answers[q.id]);
        if (!right) weak.add(id);
        lessonScores[id] =
            (lessonScores[id] ?? const LessonScore(0, 0)) +
            LessonScore(right ? 1 : 0, 1);
      }
    }
    final result = ExamResult(
      minTotalPercent: _exam.minTotalPercent,
      minSectionPercent: _exam.minSectionPercent,
      weakLessonIds: weak.toList(),
      lessonScores: lessonScores,
      scores: [
        for (final s in _exam.sections)
          if (s.isScored)
            SectionScore(
              kind: s.kind,
              score: s.questions
                  .where((q) => q.isCorrect(_answers[q.id]))
                  .length,
              max: s.questions.length,
            ),
      ],
      finishedAt: DateTime.now(),
    );
    setState(() {
      _result = result;
      _phase = _Phase.result;
    });
    final exam = _exam;
    final level = exam is LevelExam ? exam.levelCode : null;
    final wasPassed = level != null && _progress.isLevelPassed(level);
    _progress.recordExamResult(_exam, result, answers: _answers);
    // آخر امتحان ناجح في المستوى: احتفال، والنتيجة تحتو.
    if (level != null && !wasPassed && _progress.isLevelPassed(level)) {
      JourneyArrivalScreen.open(context, level);
    }
  }

  void _saveWriting() {
    _writing.forEach((taskId, c) {
      _progress.saveWriting(_exam.id, taskId, c.text);
    });
  }

  Future<void> _play(ListeningItem item, int maxPlays) async {
    final used = _plays[item.id] ?? 0;
    if (_playingId != null || used >= maxPlays) return;
    setState(() {
      _plays[item.id] = used + 1;
      _playingId = item.id;
    });
    try {
      await _speaker.speakLines(
        [for (final l in item.lines) l.text],
        voices: [for (final l in item.lines) l.voice],
      );
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.speakFailed)));
      }
    } finally {
      if (mounted && _playingId == item.id) {
        setState(() => _playingId = null);
      }
    }
  }

  Future<bool> _confirm({
    required String title,
    required String message,
    required String confirmLabel,
  }) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
    return ok ?? false;
  }

  Future<void> _confirmExit() async {
    final ok = await _confirm(
      title: context.l10n.examExitQuestion,
      message: context.l10n.examExitMessage,
      confirmLabel: context.l10n.exit,
    );
    if (ok && mounted) Navigator.of(context).pop();
  }

  // ── البناء ──────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final inProgress =
        _phase == _Phase.sectionIntro || _phase == _Phase.running;

    return SecureScreen(
      child: PopScope(
        canPop: !inProgress,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _confirmExit();
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.close),
              tooltip: context.l10n.close,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            // يصغر باش يدخل كامل جنب العدّاد، عوض ما يتقصّ.
            title: FittedBox(
              fit: BoxFit.scaleDown,
              child: MixedText(
                context.l10n.examTitle(_exam),
                germanStyle: const TextStyle(),
                style: Theme.of(context).appBarTheme.titleTextStyle
                    ?.copyWith(fontSize: 16),
              ),
            ),
            actions: [
              if (_phase == _Phase.running &&
                  _section.timeLimit > Duration.zero)
                _TimerChip(remaining: _remaining),
              const SizedBox(width: 12),
            ],
          ),
          body: switch (_phase) {
            _Phase.overview => _buildOverview(),
            _Phase.sectionIntro => _buildSectionIntro(),
            _Phase.running => _buildRunningSection(),
            _Phase.result => ExamResultView(
              exam: _exam,
              result: _result!,
              answers: _answers,
              writings: {for (final e in _writing.entries) e.key: e.value.text},
              onRetry: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => ExamScreen(exam: _exam),
                ),
              ),
            ),
          },
        ),
      ),
    );
  }

  Widget _buildOverview() {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final last = ProgressScope.of(context).examResult(_exam.id);
    final progress = ProgressScope.of(context);
    final exam = _exam;
    final isLevelExam = exam is LevelExam;
    final canStart = exam is! LevelExam || progress.canTakeLevelExam(exam);
    final sections = _exam.sections;
    final rules = [
      l10n.examRuleTime,
      l10n.examRuleLeave,
      l10n.examRuleShuffle,
      if (sections.any((s) => s is ListeningSection))
        isLevelExam ? l10n.examRuleListening : l10n.examRuleListeningPerPart,
      if (isLevelExam) ...[
        l10n.examRulePassExam(levelExamPassPercent, examPassPercent),
        l10n.examRulePassLevel(levelAveragePercent),
        l10n.examRuleAttempts(
          l10n.countAttempts(maxExamAttempts),
          l10n.countAttemptsOblique(maxExamAttempts),
        ),
      ] else
        l10n.examRulePassPractice(examPassPercent),
      if (sections.any((s) => s is WritingSection)) l10n.examRuleWriting,
      if (sections.any((s) => s is SpeakingSection)) l10n.examRuleSpeaking,
    ];
    return StepLayout(
      header: isLevelExam ? l10n.levelExamHeader : l10n.practiceHeader,
      bottom: StepButton(
        label: isLevelExam ? l10n.continueStartExam : l10n.practiceStart,
        onPressed: canStart ? _startExam : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MixedText(
            l10n.examTitle(_exam),
            style: textTheme.headlineSmall,
            germanStyle: const TextStyle(color: AppColors.primary),
          ),
          const SizedBox(height: 8),
          Text(
            isLevelExam ? l10n.levelExamDescription : l10n.practiceDescription,
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Container(
            key: const ValueKey('exam-honesty-note'),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.shield_outlined, color: AppColors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.examHonestyNote,
                    style: textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final s in _exam.sections) _SectionSummaryRow(section: s),
          const SizedBox(height: 16),
          Card(
            color: AppColors.goldSoft,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                rules.map((r) => '• $r').join('\n'),
                style: textTheme.bodyMedium?.copyWith(height: 1.7),
              ),
            ),
          ),
          if (exam is LevelExam && !progress.isExamPassed(exam)) ...[
            const SizedBox(height: 12),
            Text(
              l10n.attemptsLeft(progress.attemptsLeft(exam), maxExamAttempts),
              key: const ValueKey('exam-attempts-left'),
              style: textTheme.titleSmall?.copyWith(color: AppColors.primary),
            ),
          ],
          if (exam is LevelExam && progress.isExamPassed(exam)) ...[
            // نجح قبل: أحسن نتيجة، كيف البطاقة في «تعلّم»، موش آخر محاولة.
            const SizedBox(height: 12),
            Text(
              switch (progress.bestExamPercent(exam)) {
                null => l10n.examPassedEarlierVersion,
                final percent => l10n.quizPassedBest(percent),
              },
              key: const ValueKey('exam-previous-result'),
              style: textTheme.titleSmall?.copyWith(color: AppColors.correct),
            ),
          ] else if (last != null) ...[
            const SizedBox(height: 12),
            Text(
              l10n.examLastResult(
                last.percent,
                last.passed ? l10n.guidancePassed : l10n.guidanceFailed,
              ),
              key: const ValueKey('exam-previous-result'),
              style: textTheme.titleSmall?.copyWith(
                color: last.passed ? AppColors.correct : AppColors.wrong,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionIntro() {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final s = _section;
    final header = l10n.sectionOf(_sectionIndex + 1, _exam.sections.length);

    final count = switch (s) {
      WritingSection(:final tasks) => l10n.countWritingTasks(tasks.length),
      SpeakingSection(:final tasks) => l10n.countTasks(tasks.length),
      _ => l10n.countQuestions(s.questions.length),
    };
    return StepLayout(
      key: ValueKey('intro-$_sectionIndex'),
      header: header,
      bottom: StepButton(label: l10n.startSection, onPressed: _startSection),
      child: Column(
        children: [
          const SizedBox(height: 24),
          Icon(_iconFor(s.kind), size: 64, color: AppColors.primary),
          const SizedBox(height: 12),
          OneLineGermanText(
            s.kind.germanName,
            style: textTheme.headlineMedium,
            alignment: Alignment.center,
          ),
          Text(l10n.sectionKind(s.kind), style: textTheme.titleMedium),
          const SizedBox(height: 16),
          Text(
            l10n.sectionInfo(examDurationLabel(l10n, s.timeLimit), count),
            style: textTheme.titleMedium?.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: 12),
          if (s is ListeningSection) ...[
            Text(
              s.parts.any((p) => p.maxPlays != null)
                  ? l10n.listeningIntroPerPart(l10n.speakListen)
                  : l10n.listeningIntro(
                      l10n.speakListen,
                      l10n.countTimesOblique(s.maxPlays),
                    ),
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium,
            ),
            if (_germanVoiceAvailable == false) ...[
              const SizedBox(height: 12),
              _Warning(l10n.noGermanVoice),
            ],
          ],
          if (s is WritingSection)
            Text(
              l10n.writingIntro,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium,
            ),
          if (s is SpeakingSection)
            Text(
              l10n.speakingIntro,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium,
            ),
        ],
      ),
    );
  }

  Widget _buildRunningSection() {
    final s = _section;
    var n = 0;
    // في التدريب، الترقيم يعاود من 1 في كل جزء، كيف أرقام الفراغات في النص.
    void newPart() {
      if (_exam is PracticeExam) n = 0;
    }

    List<Widget> texts(List<ReadingText> texts) => [
      for (final text in texts) ...[
        ReadingTextCard(text: text),
        const SizedBox(height: 10),
      ],
      if (texts.isNotEmpty) const SizedBox(height: 8),
    ];
    final List<Widget> children = switch (s) {
      ListeningSection(:final parts) => [
        for (final part in parts) ...[
          _partHeader(part.title, part.instruction, newPart),
          ...texts(part.texts),
          for (final item in _ordered(part, part.items)) ...[
            _player(item, part.maxPlays ?? s.maxPlays),
            const SizedBox(height: 10),
            for (final q in item.questions) ...[
              _question(++n, q),
              SizedBox(height: q == item.questions.last ? 24 : 18),
            ],
          ],
        ],
      ],
      GrammarSection(:final parts) => [
        for (final part in parts) ...[
          _partHeader(part.title, part.instruction, newPart),
          ...texts(part.texts),
          for (final q in _ordered(part, part.questions)) ...[
            _question(++n, q),
            const SizedBox(height: 18),
          ],
        ],
      ],
      ReadingSection(:final parts) => [
        for (final part in parts) ...[
          _partHeader(part.title, part.instruction, newPart),
          ...texts(part.texts),
          for (final q in _ordered(part, part.questions)) ...[
            _question(++n, q),
            const SizedBox(height: 18),
          ],
        ],
      ],
      WritingSection(:final tasks) => [
        for (final task in tasks) ...[
          WritingTaskView(
            task: task,
            controller: _writing[task.id]!,
            answers: _answers,
            onField: (id, value) => _answers[id] = value,
          ),
          const SizedBox(height: 28),
        ],
      ],
      SpeakingSection(:final tasks) => [
        for (final task in tasks) ...[
          SpeakingTaskView(
            key: ValueKey('speaking-${task.id}'),
            task: task,
            speaker: _speaker,
          ),
          const SizedBox(height: 28),
        ],
      ],
    };

    return StepLayout(
      key: ValueKey('section-$_sectionIndex'),
      header: context.l10n.sectionHeader(
        context.l10n.sectionKind(s.kind),
        _sectionIndex + 1,
        _exam.sections.length,
      ),
      bottom: StepButton(
        label: context.l10n.examFinishSection,
        onPressed: _confirmFinishSection,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _partHeader(String title, String instruction, VoidCallback start) {
    start();
    return ExamPartHeader(title: title, instruction: instruction);
  }

  Widget _player(ListeningItem item, int maxPlays) {
    final used = _plays[item.id] ?? 0;
    return ListeningPlayer(
      key: ValueKey('play-${item.id}'),
      playsLeft: maxPlays - used,
      maxPlays: maxPlays,
      isPlaying: _playingId == item.id,
      onPlay: _playingId != null || used >= maxPlays
          ? null
          : () => _play(item, maxPlays),
    );
  }

  Widget _question(int number, ExamQuestion q) => ExamQuestionView(
    number: number,
    question: q,
    optionOrder: _optionOrder[q.id],
    selected: _answers[q.id],
    onChanged: (value) {
      // خانة فارغة = بلا جواب.
      if (value is String && value.trim().isEmpty) {
        _answers.remove(q.id);
      } else {
        _answers[q.id] = value;
      }
      if (q is! TextQuestion) setState(() {});
    },
  );
}

IconData _iconFor(ExamSectionKind kind) => switch (kind) {
  ExamSectionKind.grammar => Icons.spellcheck,
  ExamSectionKind.listening => Icons.headphones_outlined,
  ExamSectionKind.reading => Icons.menu_book_outlined,
  ExamSectionKind.writing => Icons.edit_note,
  ExamSectionKind.speaking => Icons.record_voice_over_outlined,
};

class _SectionSummaryRow extends StatelessWidget {
  const _SectionSummaryRow({required this.section});

  final ExamSection section;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final s = section;
    final l10n = context.l10n;
    final detail = switch (s) {
      SpeakingSection(:final tasks) => l10n.writingSectionInfo(
        examDurationLabel(l10n, s.timeLimit),
        l10n.countTasks(tasks.length),
      ),
      WritingSection(:final tasks) => l10n.writingSectionInfo(
        examDurationLabel(l10n, s.timeLimit),
        l10n.countTasks(tasks.length),
      ),
      _ => l10n.sectionInfo(
        examDurationLabel(l10n, s.timeLimit),
        l10n.countPoints(s.questions.length),
      ),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(_iconFor(s.kind), color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    OneLineGermanText(
                      s.kind.germanName,
                      style: textTheme.titleMedium,
                    ),
                    Text(
                      context.l10n.sectionKind(s.kind),
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
                Text(detail, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TimerChip extends StatelessWidget {
  const _TimerChip({required this.remaining});

  final Duration remaining;

  @override
  Widget build(BuildContext context) {
    final urgent = remaining < const Duration(minutes: 1);
    // عادي: أسود. آخر دقيقة: أحمر.
    final color = urgent ? AppColors.red : AppColors.black;
    final m = remaining.inMinutes.toString().padLeft(2, '0');
    final s = (remaining.inSeconds % 60).toString().padLeft(2, '0');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: urgent ? AppColors.redSoft : AppColors.lightGray,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timer_outlined, size: 18, color: color),
          const SizedBox(width: 4),
          Text(
            '$m:$s',
            key: const ValueKey('exam-timer'),
            textDirection: TextDirection.ltr,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _Warning extends StatelessWidget {
  const _Warning(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.wrongSoft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: AppColors.wrong),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
