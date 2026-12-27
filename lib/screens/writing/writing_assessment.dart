import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../services/ai_backend.dart';
import '../../state/account_controller.dart';
import '../../state/ai_controller.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../ai/ai_errors.dart';
import '../ai/ai_gate.dart';

/// تصحيح نص الطالب بمعايير الامتحان. ما يظهرش والميزة مطفية؛ النتيجة ما
/// تتحفظش وما تأثّر على XP ولا على الإكمال.
class WritingAssessment extends StatefulWidget {
  const WritingAssessment({
    super.key,
    required this.unitId,
    required this.text,
  });

  final String unitId;
  final String text;

  @override
  State<WritingAssessment> createState() => _WritingAssessmentState();
}

class _WritingAssessmentState extends State<WritingAssessment> {
  bool _busy = false;
  AiProblem? _problem;
  AiAssessment? _result;

  Future<void> _send(AiController ai) async {
    final language = ProgressScope.of(context).language.code;
    setState(() {
      _busy = true;
      _problem = null;
    });
    AiProblem? problem;
    AiAssessment? result;
    try {
      result = await ai.assess(widget.unitId, widget.text, language);
    } on AiFailure catch (e) {
      problem = e.problem;
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _problem = problem;
      _result = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final offered =
        AccountScope.maybeOf(context)?.ai?.offers(AiFeature.writing) ?? false;
    if (!offered) return const SizedBox.shrink();
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: AiGate(
        feature: AiFeature.writing,
        builder: (context, ai) => _result != null
            ? _Result(ai: ai, text: widget.text, result: _result!)
            : AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      _busy
                          ? l10n.writingAssessWaiting
                          : l10n.writingAssessHint,
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 10),
                    FilledButton(
                      key: const ValueKey('writing-assess'),
                      onPressed: _busy ? null : () => _send(ai),
                      child: Text(_busy ? l10n.aiWaiting : l10n.writingAssess),
                    ),
                    const SizedBox(height: 8),
                    AiNote(remaining: ai.remaining(AiFeature.writing)),
                    if (_problem case final problem?) ...[
                      const SizedBox(height: 10),
                      AiProblemCard(problem: problem),
                    ],
                  ],
                ),
              ),
      ),
    );
  }
}

/// «32»، ولا «21.5».
String _points(double n) =>
    n == n.roundToDouble() ? '${n.round()}' : n.toStringAsFixed(1);

class _Result extends StatelessWidget {
  const _Result({required this.ai, required this.text, required this.result});

  final AiController ai;
  final String text;
  final AiAssessment result;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      key: const ValueKey('writing-assessment'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          tone: CardTone.dark,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.writingEstimate(
                  _points(result.points),
                  _points(result.maxPoints),
                ),
                key: const ValueKey('writing-points'),
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.rewardOnDark,
                ),
              ),
              const SizedBox(height: 10),
              AppProgressBar(
                value: result.points / result.maxPoints,
                onDark: true,
              ),
              const SizedBox(height: 10),
              Text(
                l10n.writingEstimateNote,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.onDarkMuted,
                ),
              ),
            ],
          ),
        ),
        for (final MapEntry(key: criterion, value: (grade, comment))
            in result.criteria.entries) ...[
          const SizedBox(height: 10),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.writingCriterion(criterion),
                        style: textTheme.titleMedium,
                      ),
                    ),
                    _Grade(grade),
                  ],
                ),
                const SizedBox(height: 6),
                Text(comment, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
        if (result.errors.isEmpty)
          ResultBanner(good: true, text: l10n.writingNoErrors)
        else ...[
          Text(l10n.writingErrors, style: textTheme.titleLarge),
          const SizedBox(height: 8),
          AppCard(
            child: AiMarkedText(
              sentence: text,
              errors: result.errors,
              style: textTheme.bodyLarge,
            ),
          ),
          for (final e in result.errors) ...[
            const SizedBox(height: 10),
            AiErrorCard(error: e),
          ],
          const SizedBox(height: 16),
          Text(l10n.writingCorrectedText, style: textTheme.titleLarge),
          const SizedBox(height: 8),
          AppCard(
            child: GermanText(
              result.corrected,
              key: const ValueKey('writing-corrected'),
              style: textTheme.bodyLarge,
            ),
          ),
        ],
        const SizedBox(height: 8),
        AiNote(remaining: ai.remaining(AiFeature.writing)),
        AiReportButton(ai: ai, feature: AiFeature.writing, text: _report()),
      ],
    );
  }

  /// الأجوبة برك (بلا نص الطالب ولا تصحيحو)، في حدّ الخادم (1000 حرف).
  String _report() {
    final all = [
      for (final (grade, comment) in result.criteria.values) '$grade: $comment',
      for (final e in result.errors) e.explanation,
    ].join(' | ');
    return all.length > 1000 ? all.substring(0, 1000) : all;
  }
}

/// التقدير (A–E) بالذهبي كيف كل النتائج.
class _Grade extends StatelessWidget {
  const _Grade(this.grade);

  final String grade;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minWidth: 40),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: AppColors.gold,
      borderRadius: AppRadius.tileAll,
    ),
    child: Text(
      grade,
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
      style: Theme.of(context).textTheme.titleMedium
          ?.copyWith(color: AppColors.black),
    ),
  );
}
