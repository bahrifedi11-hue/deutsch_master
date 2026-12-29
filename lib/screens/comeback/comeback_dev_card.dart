import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/comeback.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/dev_tools_card.dart';
import 'comeback_screen.dart';

/// أدوات المطوّر (debug برك): يجرّب امتحان الرجوع بلا ما يستنّى أسبوع، وبلا
/// ما يتسجّل شي.
class ComebackDevCard extends StatelessWidget {
  const ComebackDevCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final empty = ProgressScope.of(context).comebackLessons.isEmpty;
    return DevToolsCard(
      rows: [
        DevToolRow(
          icon: Icons.event_repeat_outlined,
          title: l10n.devComebackTitle,
          subtitle: l10n.devComebackSubtitle,
          trailing: Column(
            children: [
              for (final days in [comebackAfterDays, comebackLongDays])
                TextButton(
                  key: ValueKey('debug-comeback-$days'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.rewardOnDark,
                  ),
                  onPressed: empty
                      ? null
                      : () => ComebackScreen.openPreview(context, days),
                  child: Text('$days'),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
