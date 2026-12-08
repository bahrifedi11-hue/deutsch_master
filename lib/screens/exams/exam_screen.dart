import '../../l10n/arabic_count.dart';

import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../models/exam.dart';
import '../../services/screen_guard.dart';
import '../../services/speaker.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import '../../widgets/step_layout.dart';
import 'exam_result_view.dart';
import 'exam_widgets.dart';

enum _Phase { overview, sectionIntro, running, result }

/// امتحان (تدريبي ولا شامل): نظرة عامة ← لكل قسم (مقدّمة ← القسم بالـ Timer) ← النتيجة.
class ExamScreen extends StatefulWidget {
  const ExamScreen({super.key, required this.exam});

  final Exam exam;

  /// يصنع القارئ الصوتي. التستات تعوّضو بقارئ وهمي.
  static Speaker Function() createSpeaker = TtsSpeaker.new;

  /// يرتّب الأسئلة والخيارات في كل محاولة. التستات تنجم تثبّتو.
  static Random Function() createRandom = Random.new;

  /// الجملة اللي تتعرض قبل كل امتحان على الأدوات الخارجية.
  static const honestyNote =
      'لا تستعن بمترجم أو بأيّ أداة خارجية: في الامتحان الرسمي ستكون وحدك، '
      'والاستعانة بها هنا تخفي عنك نقاط ضعفك وتضرّك يوم الامتحان.';

  static Future<void> open(BuildContext context, Exam exam) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => ExamScreen(exam: exam)));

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
    if (_exam.sections.any((s) => s is ListeningSection)) {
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
      if (q is ChoiceQuestion) {
        _optionOrder[q.id] = [for (var i = 0; i < q.options.length; i++) i]
          ..shuffle(random);
      }
    }

    for (final s in _exam.sections) {
      switch (s) {
        case GrammarSection(:final parts):
          for (final p in parts) {
            _partOrder[p] = [...p.questions]..shuffle(random);
          }
        case ReadingSection(:final parts):
          for (final p in parts) {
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
        if (_away || _phase != _Phase.running) return;
        _away = true;
        _leaves++;
        // المرّة الثانية: القسم يتسلّم وحدو، من غير ما يستنّى الرجوع.
        if (_leaves >= 2) _finishSection(timedOut: false, leftApp: true);
      case AppLifecycleState.resumed:
        if (!_away) return;
        _away = false;
        if (_leaves == 1) {
          _showLeaveNotice(
            'خرجت من التطبيق أثناء القسم',
            'لا تخرج من التطبيق أثناء الامتحان. إذا خرجت مرّة أخرى، يُسلَّم '
                'القسم تلقائياً بالإجابات التي أعطيتها.',
          );
        } else {
          _showLeaveNotice(
            'تم تسليم القسم',
            'خرجت من التطبيق مرّة ثانية، فسُلِّم القسم تلقائياً.',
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
            child: const Text('حسناً'),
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
        title: 'إنهاء القسم؟',
        message:
            'لم تُجب عن $unanswered من الأسئلة. لن تستطيع الرجوع إلى هذا '
            'القسم بعد إنهائه.',
        confirmLabel: 'إنهاء القسم',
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
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('انتهى وقت القسم، وتم تسليمه تلقائياً.')),
      );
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
    _progress.recordExamResult(_exam, result, answers: _answers);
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
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذّر تشغيل الصوت على هذا الهاتف.')),
        );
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
            child: const Text('إلغاء'),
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
      title: 'الخروج من التدريب؟',
      message: 'ستفقد إجاباتك في هذه المحاولة.',
      confirmLabel: 'خروج',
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
              tooltip: 'إغلاق',
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            // يصغر باش يدخل كامل جنب العدّاد، عوض ما يتقصّ.
            title: FittedBox(
              fit: BoxFit.scaleDown,
              child: MixedText(
                _exam.title,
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
    final last = ProgressScope.of(context).examResult(_exam.id);
    final progress = ProgressScope.of(context);
    final exam = _exam;
    final isLevelExam = exam is LevelExam;
    final canStart = exam is! LevelExam || progress.canTakeLevelExam(exam);
    final sections = _exam.sections;
    final rules = [
      'لكل قسم وقت محدّد، وعند انتهائه يُسلَّم القسم تلقائياً.',
      'لا تخرج من التطبيق أثناء القسم: في المرّة الأولى يظهر لك تنبيه، '
          'وفي المرّة الثانية يُسلَّم القسم تلقائياً.',
      'ترتيب الأسئلة والخيارات يتغيّر في كل محاولة.',
      if (sections.any((s) => s is ListeningSection))
        'في الاستماع يمكنك تشغيل كل تسجيل مرتين فقط.',
      if (isLevelExam) ...[
        'تنجح في هذا الامتحان إذا حصلت على $levelExamPassPercent% على الأقل '
            'في المجموع و$examPassPercent% على الأقل في كل قسم.',
        'تنجح في المستوى إذا نجحت في كل الامتحانات الشاملة بمعدّل '
            '$levelAveragePercent% على الأقل. عندها يُفتح '
            'المستوى التالي في «تعلّم» و«امتحانات».',
        'لكل امتحان ${countOf(maxExamAttempts, Nouns.attempt)}. بعد '
            '${countOf(maxExamAttempts, Nouns.attempt)} غير ناجحة تعود إلى الدروس التي أخطأت فيها، ثم تحصل على '
            '${countOf(maxExamAttempts, Nouns.attempt, oblique: true)} جديدة.',
      ] else
        'تنجح إذا حصلت على $examPassPercent% على الأقل في كل قسم يُصحَّح.',
      if (sections.any((s) => s is WritingSection))
        'الكتابة تُحفظ على هاتفك ولا تُصحَّح حالياً.',
    ];
    return StepLayout(
      header: isLevelExam ? 'امتحان المستوى' : 'تدريب غير رسمي',
      bottom: StepButton(
        label: isLevelExam ? 'ابدأ الامتحان' : 'ابدأ التدريب',
        onPressed: canStart ? _startExam : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MixedText(
            _exam.title,
            style: textTheme.headlineSmall,
            germanStyle: const TextStyle(color: AppColors.primary),
          ),
          const SizedBox(height: 8),
          Text(
            isLevelExam
                ? 'يقيس هذا الامتحان ما تعلّمته في دروس المستوى كلها.'
                : 'تدريب أصلي على شكل الامتحان وتوزيع أقسامه. ليس امتحاناً '
                      'رسمياً، ولا يرتبط بأي جهة تنظّم الامتحانات.',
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
                    ExamScreen.honestyNote,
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
              'المحاولات المتبقية: ${progress.attemptsLeft(exam)} من '
              '$maxExamAttempts',
              key: const ValueKey('exam-attempts-left'),
              style: textTheme.titleSmall?.copyWith(color: AppColors.primary),
            ),
          ],
          if (exam is LevelExam && progress.isExamPassed(exam)) ...[
            // نجح قبل: أحسن نتيجة، كيف البطاقة في «تعلّم»، موش آخر محاولة.
            const SizedBox(height: 12),
            Text(
              switch (progress.bestExamPercent(exam)) {
                null => 'ناجح (في نسخة سابقة من التطبيق)',
                final percent => 'ناجح · أحسن نتيجة $percent%',
              },
              key: const ValueKey('exam-previous-result'),
              style: textTheme.titleSmall?.copyWith(color: AppColors.correct),
            ),
          ] else if (last != null) ...[
            const SizedBox(height: 12),
            Text(
              'آخر نتيجة لك: ${last.percent}% · '
              '${last.passed ? 'ناجح' : 'غير ناجح'}',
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
    final s = _section;
    final isLast = _sectionIndex == _exam.sections.length - 1;
    final header = 'القسم ${_sectionIndex + 1} من ${_exam.sections.length}';

    if (s is SpeakingSection) {
      return StepLayout(
        key: ValueKey('intro-$_sectionIndex'),
        header: header,
        bottom: StepButton(
          label: isLast ? 'عرض النتيجة' : 'القسم التالي',
          onPressed: () => _finishSection(timedOut: false),
        ),
        child: Column(
          children: [
            const SizedBox(height: 24),
            const Icon(
              Icons.record_voice_over_outlined,
              size: 64,
              color: AppColors.locked,
            ),
            const SizedBox(height: 12),
            OneLineGermanText(
              s.kind.germanName,
              style: textTheme.headlineSmall,
              alignment: Alignment.center,
            ),
            Text(s.kind.arabicName, style: textTheme.titleMedium),
            const SizedBox(height: 16),
            Text(
              'قريباً',
              style: textTheme.headlineMedium?.copyWith(
                color: AppColors.reward,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'قسم المحادثة قيد الإعداد، ولا يدخل في النتيجة حالياً.',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    final count = switch (s) {
      WritingSection(:final tasks) => countOf(tasks.length, Nouns.writingTask),
      _ => countOf(s.questions.length, Nouns.question),
    };
    return StepLayout(
      key: ValueKey('intro-$_sectionIndex'),
      header: header,
      bottom: StepButton(label: 'ابدأ القسم', onPressed: _startSection),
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
          Text(s.kind.arabicName, style: textTheme.titleMedium),
          const SizedBox(height: 16),
          Text(
            '${examDurationLabel(s.timeLimit)} · $count',
            style: textTheme.titleMedium?.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: 12),
          if (s is ListeningSection) ...[
            Text(
              'اضغط «استمع» لتسمع التسجيل بصوت ألماني. يمكنك سماع كل تسجيل '
              '${countOf(s.maxPlays, Nouns.time, oblique: true)} فقط.',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium,
            ),
            if (_germanVoiceAvailable == false) ...[
              const SizedBox(height: 12),
              _Warning(
                'لم نجد صوتاً ألمانياً على هاتفك. ثبّت اللغة الألمانية من '
                'إعدادات «تحويل النص إلى كلام» في الهاتف ثم ارجع.',
              ),
            ],
          ],
          if (s is WritingSection)
            Text(
              'اكتب بالألمانية. يُحفظ نصّك على هاتفك، ولا يُصحَّح حالياً.',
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
    final List<Widget> children = switch (s) {
      ListeningSection(:final parts, :final maxPlays) => [
        for (final part in parts) ...[
          ExamPartHeader(title: part.title, instruction: part.instruction),
          for (final item in _ordered(part, part.items)) ...[
            ListeningPlayer(
              key: ValueKey('play-${item.id}'),
              playsLeft: maxPlays - (_plays[item.id] ?? 0),
              maxPlays: maxPlays,
              isPlaying: _playingId == item.id,
              onPlay: _playingId != null || (_plays[item.id] ?? 0) >= maxPlays
                  ? null
                  : () => _play(item, maxPlays),
            ),
            const SizedBox(height: 10),
            _question(++n, item.question),
            const SizedBox(height: 24),
          ],
        ],
      ],
      GrammarSection(:final parts) => [
        for (final part in parts) ...[
          ExamPartHeader(title: part.title, instruction: part.instruction),
          for (final q in _ordered(part, part.questions)) ...[
            _question(++n, q),
            const SizedBox(height: 18),
          ],
        ],
      ],
      ReadingSection(:final parts) => [
        for (final part in parts) ...[
          ExamPartHeader(title: part.title, instruction: part.instruction),
          for (final text in part.texts) ...[
            ReadingTextCard(text: text),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 8),
          for (final q in _ordered(part, part.questions)) ...[
            _question(++n, q),
            const SizedBox(height: 18),
          ],
        ],
      ],
      WritingSection(:final tasks) => [
        for (final task in tasks) ...[
          WritingTaskView(task: task, controller: _writing[task.id]!),
          const SizedBox(height: 28),
        ],
      ],
      SpeakingSection() => const [],
    };

    return StepLayout(
      key: ValueKey('section-$_sectionIndex'),
      header:
          '${s.kind.arabicName} · القسم ${_sectionIndex + 1} من '
          '${_exam.sections.length}',
      bottom: StepButton(
        label: 'إنهاء القسم',
        onPressed: _confirmFinishSection,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _question(int number, ExamQuestion q) => ExamQuestionView(
    number: number,
    question: q,
    optionOrder: _optionOrder[q.id],
    selected: _answers[q.id],
    onChanged: (value) => setState(() => _answers[q.id] = value),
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
    final detail = switch (s) {
      SpeakingSection() => 'قريباً',
      WritingSection(:final tasks) =>
        '${examDurationLabel(s.timeLimit)} · ${countOf(tasks.length, Nouns.task)} · بدون تصحيح',
      _ =>
        '${examDurationLabel(s.timeLimit)} · ${countOf(s.questions.length, Nouns.point)}',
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
                    Text(s.kind.arabicName, style: textTheme.bodySmall),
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
