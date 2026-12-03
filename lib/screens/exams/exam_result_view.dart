import 'package:material_ui/material_ui.dart';

import '../../models/exam.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import '../../widgets/step_layout.dart';

/// شاشة النتيجة: نقاط كل قسم والمجموع. النجاح = 60% في كل قسم يتصحّح.
class ExamResultView extends StatelessWidget {
  const ExamResultView({
    super.key,
    required this.exam,
    required this.result,
    required this.onRetry,
  });

  final PracticeExam exam;
  final ExamResult result;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final passed = result.passed;
    final color = passed ? AppColors.success : AppColors.error;

    return StepLayout(
      header: 'النتيجة',
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StepButton(label: 'أعد التدريب', onPressed: onRetry),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            child: const Text('رجوع إلى الامتحانات'),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(
            passed ? Icons.emoji_events_outlined : Icons.refresh,
            size: 64,
            color: passed ? AppColors.secondary : AppColors.error,
          ),
          const SizedBox(height: 8),
          Text(
            passed ? 'ناجح' : 'غير ناجح بعد',
            key: const ValueKey('exam-verdict'),
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            passed
                ? 'حصلت على $examPassPercent% أو أكثر في كل قسم.'
                : 'تحتاج إلى $examPassPercent% على الأقل في كل قسم للنجاح.',
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Column(
                children: [
                  for (final s in exam.sections) ...[
                    _row(context, s),
                    const Divider(height: 1, color: AppColors.divider),
                  ],
                  _TotalRow(result: result),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'الكتابة محفوظة على هاتفك ولا تُصحَّح حالياً، والمحادثة قريباً؛ '
            'لذلك لا تدخلان في المجموع.',
            style: textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, ExamSection section) {
    final score = result.scores
        .where((s) => s.kind == section.kind)
        .firstOrNull;
    final textTheme = Theme.of(context).textTheme;

    final Widget trailing;
    if (score != null) {
      final color = score.passed ? AppColors.success : AppColors.error;
      trailing = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${score.score} / ${score.max}',
            key: ValueKey('score-${section.kind.name}'),
            textDirection: TextDirection.ltr,
            style: textTheme.titleMedium,
          ),
          const SizedBox(width: 10),
          Text(
            '${score.percent}%',
            textDirection: TextDirection.ltr,
            style: textTheme.titleMedium?.copyWith(color: color),
          ),
          const SizedBox(width: 6),
          Icon(
            score.passed ? Icons.check_circle : Icons.cancel,
            color: color,
            size: 20,
          ),
        ],
      );
    } else {
      trailing = Text(
        section is SpeakingSection ? 'قريباً' : 'محفوظة\nبدون تصحيح',
        textAlign: TextAlign.end,
        style: textTheme.bodySmall,
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GermanText(
                  section.kind.germanName,
                  style: textTheme.titleMedium,
                ),
                Text(section.kind.arabicName, style: textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: 8),
          trailing,
        ],
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({required this.result});

  final ExamResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Expanded(child: Text('المجموع', style: textTheme.titleMedium)),
          Text(
            '${result.total} / ${result.max}',
            key: const ValueKey('score-total'),
            textDirection: TextDirection.ltr,
            style: textTheme.titleLarge,
          ),
          const SizedBox(width: 10),
          Text(
            '${result.percent}%',
            textDirection: TextDirection.ltr,
            style: textTheme.titleLarge?.copyWith(color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
