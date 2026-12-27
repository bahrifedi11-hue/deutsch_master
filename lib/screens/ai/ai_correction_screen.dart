import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../services/ai_backend.dart';
import '../../state/ai_controller.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/speak_button.dart';
import 'ai_gate.dart';

/// الطالب يكتب جملة، والخادم يصحّحها ويفسّر الأغلاط بلغة الشرح. ما
/// تتحفظش وما تعطيش XP.
class AiCorrectionScreen extends StatefulWidget {
  const AiCorrectionScreen({super.key});

  static Future<void> open(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => const AiCorrectionScreen()));

  @override
  State<AiCorrectionScreen> createState() => _AiCorrectionScreenState();
}

class _AiCorrectionScreenState extends State<AiCorrectionScreen> {
  final _text = TextEditingController();
  bool _busy = false;
  AiProblem? _problem;

  /// الجملة اللي تبعثت (الخانة تنجم تتبدّل بعدها) ونتيجتها.
  (String, AiCorrection)? _result;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send(AiController ai) async {
    final sentence = _text.text.trim();
    final language = ProgressScope.of(context).language.code;
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _problem = null;
      _result = null;
    });
    AiProblem? problem;
    AiCorrection? result;
    try {
      result = await ai.correct(sentence, language);
    } on AiFailure catch (e) {
      problem = e.problem;
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _problem = problem;
      if (result != null) _result = (sentence, result);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(l10n.aiCorrectionTitle),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: AppSpacing.page,
          children: [
            AiGate(
              feature: AiFeature.sentence,
              builder: (context, ai) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.aiCorrectionHint, style: textTheme.bodyLarge),
                  const SizedBox(height: 12),
                  TextField(
                    key: const ValueKey('ai-sentence'),
                    controller: _text,
                    enabled: !_busy,
                    maxLength: AiBackend.maxText,
                    minLines: 2,
                    maxLines: 5,
                    textDirection: TextDirection.ltr,
                    autocorrect: false,
                    enableSuggestions: false,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.surface,
                      border: OutlineInputBorder(
                        borderRadius: AppRadius.buttonAll,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    key: const ValueKey('ai-correct'),
                    onPressed: _busy || _text.text.trim().isEmpty
                        ? null
                        : () => _send(ai),
                    child: Text(_busy ? l10n.aiWaiting : l10n.aiCorrect),
                  ),
                  const SizedBox(height: 8),
                  AiNote(remaining: ai.remaining(AiFeature.sentence)),
                  const SizedBox(height: 16),
                  if (_problem case final problem?)
                    AiProblemCard(problem: problem),
                  if (_result case (final sentence, final result)?)
                    _Result(ai: ai, sentence: sentence, result: result),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Result extends StatelessWidget {
  const _Result({
    required this.ai,
    required this.sentence,
    required this.result,
  });

  final AiController ai;
  final String sentence;
  final AiCorrection result;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      key: const ValueKey('ai-result'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ResultBanner(
          good: result.correct,
          text: result.correct ? l10n.aiSentenceRight : l10n.aiSentenceWrong,
        ),
        const SizedBox(height: 12),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!result.correct) ...[
                Text(l10n.aiYourSentence, style: textTheme.bodySmall),
                _Marked(sentence: sentence, errors: result.errors),
                const SizedBox(height: 10),
              ],
              Text(l10n.aiCorrected, style: textTheme.bodySmall),
              Row(
                children: [
                  Expanded(
                    child: GermanText(
                      result.corrected,
                      key: const ValueKey('ai-corrected'),
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.correct,
                      ),
                    ),
                  ),
                  SpeakButton(text: result.corrected),
                ],
              ),
            ],
          ),
        ),
        for (final e in result.errors) ...[
          const SizedBox(height: 10),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GermanText.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: e.wrong,
                        style: const TextStyle(
                          color: AppColors.wrong,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const TextSpan(text: ' → '),
                      TextSpan(
                        text: e.right,
                        style: const TextStyle(color: AppColors.correct),
                      ),
                    ],
                  ),
                  style: textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(e.explanation, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ],
        AiReportButton(
          ai: ai,
          feature: AiFeature.sentence,
          text: [
            result.corrected,
            for (final e in result.errors) e.explanation,
          ].join(' | '),
        ),
      ],
    );
  }
}

/// جملة الطالب، والأغلاط بالأحمر في بلاصتها.
class _Marked extends StatelessWidget {
  const _Marked({required this.sentence, required this.errors});

  final String sentence;
  final List<AiError> errors;

  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];
    var at = 0;
    final placed = [
      for (final e in errors)
        if (e.start >= 0 && e.start + e.wrong.length <= sentence.length) e,
    ]..sort((a, b) => a.start.compareTo(b.start));
    for (final e in placed) {
      if (e.start < at) continue;
      spans
        ..add(TextSpan(text: sentence.substring(at, e.start)))
        ..add(
          TextSpan(
            text: e.wrong,
            style: const TextStyle(
              color: AppColors.wrong,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.wrong,
            ),
          ),
        );
      at = e.start + e.wrong.length;
    }
    spans.add(TextSpan(text: sentence.substring(at)));
    return GermanText.rich(
      TextSpan(children: spans),
      style: Theme.of(context).textTheme.titleMedium,
    );
  }
}
