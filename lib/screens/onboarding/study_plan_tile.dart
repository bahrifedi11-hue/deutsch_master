import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../state/progress_controller.dart';
import '../../widgets/app_card.dart';
import 'onboarding_screen.dart';

/// في «حسابي»: الهدف والوقت اليومي وأيام الدراسة، مع زرّ التعديل.
class StudyPlanTile extends StatelessWidget {
  const StudyPlanTile({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final plan = ProgressScope.of(context).studyPlan;
    return AppCard(
      key: const ValueKey('plan-tile'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(icon: Icons.schedule, title: l10n.planTitle),
          const SizedBox(height: 10),
          if (plan == null)
            Text(l10n.planEmpty, style: textTheme.bodyMedium)
          else ...[
            Text(
              l10n.planGoalLine(l10n.planGoal(plan)),
              style: textTheme.bodyMedium,
            ),
            Text(
              l10n.planMinutesLine(l10n.countMinutes(plan.dailyMinutes)),
              style: textTheme.bodyMedium,
            ),
            Text(
              l10n.planDaysLine(l10n.planDays(plan)),
              style: textTheme.bodyMedium,
            ),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: l10n.planTimeLine('\u2066${plan.timeLabel}\u2069'),
                  ),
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
              label: Text(l10n.planEdit),
            ),
          ),
        ],
      ),
    );
  }
}
