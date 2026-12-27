import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/word.dart';
import '../screens/ai/ai_pronunciation.dart';
import '../services/read_aloud.dart';
import '../services/speech_recognizer.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';
import 'german_text.dart';
import 'speak_button.dart';
import 'speech_problem.dart';

/// النطق الممتاز: النسبة اللي من فوقها نقولو «ممتاز».
const pronunciationGoodPercent = 90;

/// التدرّب على نطق كلمة: يسمعها، ينطقها، ومن بعد ينطق جملة المثال؛ ولا جملة
/// وحدها ([showSentence]). التعرّف على الكلام على الهاتف يعطي نسبة ويلوّن
/// الكلمات الغالطة.
class PronunciationSheet extends StatefulWidget {
  const PronunciationSheet({super.key, required this.targets});

  /// الكلمة وجملة المثال، ولا جملة وحدة.
  final List<String> targets;

  static Future<void> show(BuildContext context, Word word) =>
      _show(context, [word.display, word.example]);

  static Future<void> showSentence(BuildContext context, String sentence) =>
      _show(context, [sentence]);

  static Future<void> _show(BuildContext context, List<String> targets) =>
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => PronunciationSheet(targets: targets),
      );

  @override
  State<PronunciationSheet> createState() => _PronunciationSheetState();
}

class _PronunciationSheetState extends State<PronunciationSheet> {
  late final SpeechRecognizer _recognizer = createSpeechRecognizer();

  /// null: يتجهّز.
  SpeechStatus? _status;

  /// آخر استماع توقّف لأنو ما جا حتى كلام.
  bool _noResponse = false;

  /// 0: الكلمة، 1: جملة المثال، 2: الخلاصة.
  int _stage = 0;
  bool _listening = false;
  String _heard = '';
  final List<ReadAloudResult?> _results = [null, null];

  List<String> get _targets => widget.targets;
  bool get _single => _targets.length == 1;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    if (_status != null) setState(() => _status = null);
    final status = await _recognizer.initialize();
    if (mounted) setState(() => _status = status);
  }

  void _close() => Navigator.of(context).pop();

  @override
  void dispose() {
    if (_listening) _recognizer.stop();
    super.dispose();
  }

  Future<void> _start() async {
    setState(() {
      _listening = true;
      _noResponse = false;
      _heard = '';
      _results[_stage] = null;
    });
    await _recognizer.start(
      onText: (text) {
        if (mounted) setState(() => _heard = text);
      },
      onDone: _done,
    );
  }

  void _done([SpeechEnd end = SpeechEnd.finished]) {
    if (!mounted || !_listening) return;
    setState(() {
      _listening = false;
      if (end == SpeechEnd.noResponse && _heard.trim().isEmpty) {
        _noResponse = true;
      } else {
        _results[_stage] = compareReading(_targets[_stage], _heard);
      }
    });
  }

  Future<void> _stop() async {
    await _recognizer.stop();
    _done();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
        child: SingleChildScrollView(
          child: Column(
            key: const ValueKey('pronunciation-sheet'),
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                context.l10n.pronunciationPractice,
                style: textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              ...switch (_status) {
                null => [const Center(child: CircularProgressIndicator())],
                SpeechStatus.ready =>
                  _stage < 2 ? _practice(context) : _summary(context),
                final problem => [
                  SpeechProblemCard(
                    key: const ValueKey('pronunciation-unavailable'),
                    text: speechProblemText(context.l10n, problem),
                    onRetry: _init,
                    onSkip: _close,
                    skipLabel: context.l10n.close,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _single
                        ? context.l10n.pronunciationListenOnlySentence
                        : context.l10n.pronunciationListenOnly,
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  Center(child: SpeakButton(text: _targets.first)),
                  AiPronunciation(target: _targets.first),
                ],
              },
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _practice(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final target = _targets[_stage];
    final result = _results[_stage];
    final good = result != null && result.percent >= pronunciationGoodPercent;
    return [
      Text(
        _single
            ? context.l10n.pronunciationSentenceOnly
            : _stage == 0
            ? context.l10n.pronunciationStepWord
            : context.l10n.pronunciationStepSentence,
        style: textTheme.bodyMedium,
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          SpeakButton(text: target),
          const SizedBox(width: 8),
          Expanded(
            child: result == null
                ? GermanText(
                    target,
                    key: const ValueKey('pronunciation-target'),
                    style: textTheme.titleLarge,
                  )
                : ColoredReading(
                    text: target,
                    result: result,
                    style: textTheme.titleLarge,
                  ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      if (_listening) ...[
        const Icon(Icons.mic, size: 40, color: AppColors.red),
        if (_heard.isNotEmpty)
          GermanText(
            _heard,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium,
          ),
        const SizedBox(height: 8),
        FilledButton.icon(
          key: const ValueKey('pronunciation-stop'),
          onPressed: _stop,
          icon: const Icon(Icons.stop),
          label: Text(context.l10n.finished),
        ),
      ] else if (_noResponse) ...[
        SpeechProblemCard(
          key: const ValueKey('pronunciation-no-response'),
          text: speechNoResponseText(context.l10n),
          onRetry: _start,
          onSkip: _close,
          skipLabel: context.l10n.close,
        ),
        AiPronunciation(target: target),
      ] else ...[
        if (result != null) ...[
          ResultBanner(
            good: good,
            textKey: ValueKey('pronunciation-result-$_stage'),
            text: result.transcript.isEmpty
                ? context.l10n.pronunciationNothingHeard
                : good
                ? context.l10n.pronunciationExcellent(result.percent)
                : context.l10n.pronunciationScore(result.percent),
          ),
          if (result.transcript.isNotEmpty)
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: context.l10n.pronunciationHeard(
                      GermanText.isolate(result.transcript),
                    ),
                  ),
                ],
              ),
              style: textTheme.bodySmall,
            ),
          const SizedBox(height: 8),
        ],
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                key: const ValueKey('pronunciation-record'),
                onPressed: _start,
                icon: const Icon(Icons.mic_none),
                label: Text(
                  result == null
                      ? context.l10n.pronunciationSpeak
                      : context.l10n.pronunciationAgain,
                ),
              ),
            ),
            if (result != null) ...[
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  key: const ValueKey('pronunciation-next'),
                  onPressed: _single ? _close : () => setState(() => _stage++),
                  child: Text(
                    _single
                        ? context.l10n.close
                        : _stage == 0
                        ? context.l10n.pronunciationToSentence
                        : context.l10n.result,
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    ];
  }

  List<Widget> _summary(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final word = _results[0]!.percent;
    final sentence = _results[1]!.percent;
    return [
      Text(
        context.l10n.pronunciationSummary(word, sentence),
        key: const ValueKey('pronunciation-summary'),
        style: textTheme.titleMedium,
      ),
      const SizedBox(height: 6),
      Text(
        word >= pronunciationGoodPercent && sentence >= pronunciationGoodPercent
            ? context.l10n.pronunciationAllGood
            : context.l10n.pronunciationTryAgain,
        style: textTheme.bodyMedium,
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => setState(() {
                _stage = 0;
                _results[0] = _results[1] = null;
              }),
              child: Text(context.l10n.pronunciationRestart),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FilledButton(
              key: const ValueKey('pronunciation-close'),
              onPressed: _close,
              child: Text(context.l10n.close),
            ),
          ),
        ],
      ),
    ];
  }
}

/// نص ألماني بألوان التعرّف على الكلام: الأخضر صحيح، الأحمر غالط،
/// والمشطوب ما تسمعش. الفواصل (والفقرات) تقعد كيف هي.
class ColoredReading extends StatelessWidget {
  const ColoredReading({
    super.key,
    required this.text,
    required this.result,
    this.style,
  });

  final String text;
  final ReadAloudResult result;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final spans = <InlineSpan>[];
    var last = 0;
    var k = 0;
    for (final m in RegExp(r'\S+').allMatches(text)) {
      if (m.start > last) {
        spans.add(TextSpan(text: text.substring(last, m.start)));
      }
      final word = k < result.words.length ? result.words[k] : null;
      k++;
      spans.add(
        TextSpan(
          text: m.group(0),
          style: switch (word?.status) {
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
            ReadWordStatus.pending || null => null,
          },
        ),
      );
      last = m.end;
    }
    if (last < text.length) spans.add(TextSpan(text: text.substring(last)));
    return GermanText.rich(
      TextSpan(children: spans),
      key: const ValueKey('colored-reading'),
      style: style,
    );
  }
}
