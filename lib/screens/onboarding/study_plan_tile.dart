import 'package:material_ui/material_ui.dart';

import '../../state/progress_controller.dart';
import 'onboarding_screen.dart';

/// في «حسابي»: الهدف والوقت اليومي وأيام الدراسة، مع زرّ التعديل.
class StudyPlanTile extends StatelessWidget {
  const StudyPlanTile({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final plan = ProgressScope.of(context).studyPlan;
    return Card(
      key: const ValueKey('plan-tile'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('أهدافي ووقتي', style: textTheme.titleMedium),
            const SizedBox(height: 6),
            if (plan == null)
              Text('لم تحدّد أهدافك بعد.', style: textTheme.bodyMedium)
            else ...[
              Text('الهدف: ${plan.goalLabel}', style: textTheme.bodyMedium),
              Text(
                'كل يوم: ${plan.dailyMinutes} دقيقة',
                style: textTheme.bodyMedium,
              ),
              Text('الأيام: ${plan.daysLabel}', style: textTheme.bodyMedium),
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(text: 'الوقت: '),
                    TextSpan(text: '\u2066${plan.timeLabel}\u2069'),
                  ],
                ),
                style: textTheme.bodyMedium,
              ),
            ],
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                key: const ValueKey('plan-edit'),
                onPressed: () => OnboardingScreen.edit(context),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('تعديل'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
