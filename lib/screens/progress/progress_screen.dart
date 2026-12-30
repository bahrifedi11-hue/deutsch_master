import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../widgets/tab_page.dart';
import '../motivation/badges_card.dart';
import '../motivation/motivation_cards.dart';
import '../motivation/progress_cards.dart';

/// «تقدّمي»: مرحلة الرحلة، تقرير الأسبوع، المهارات، الإحصائيات، دفتر
/// الأخطاء، والشارات.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TabPage(
      title: context.l10n.navProgress,
      icon: Icons.insights,
      children: const [
        JourneyProgressCard(),
        SizedBox(height: 12),
        WeeklyReportCard(),
        SizedBox(height: 12),
        SkillsCard(),
        SizedBox(height: 12),
        StatsCard(),
        SizedBox(height: 12),
        MistakesTile(),
        SizedBox(height: 12),
        BadgesCard(),
      ],
    );
  }
}
