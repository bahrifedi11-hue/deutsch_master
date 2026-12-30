import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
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
      onTap: () => OnboardingScreen.edit(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(
            icon: Icons.schedule,
            title: l10n.planTitle,
            trailing: Icon(
              Icons.edit_outlined,
              key: const ValueKey('plan-edit'),
              semanticLabel: l10n.planEdit,
            ),
          ),
          const SizedBox(height: 8),
          if (plan == null)
            Text(l10n.planEmpty, style: textTheme.bodyMedium)
          else
            for (final (icon, line) in [
              (Icons.flag_outlined, l10n.planGoalLine(l10n.planGoal(plan))),
              (
                Icons.timer_outlined,
                l10n.planMinutesLine(l10n.countMinutes(plan.dailyMinutes)),
              ),
              (
                Icons.calendar_month_outlined,
                l10n.planDaysLine(l10n.planDays(plan)),
              ),
              (
                Icons.notifications_none,
                l10n.planTimeLine('\u2066${plan.timeLabel}\u2069'),
              ),
            ])
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, size: 20, color: AppColors.textSecondary),
                    const SizedBox(width: 10),
                    Expanded(child: Text(line, style: textTheme.bodyMedium)),
                  ],
                ),
              ),
        ],
      ),
    );
  }
}
