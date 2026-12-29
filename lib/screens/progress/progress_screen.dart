import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../widgets/tab_page.dart';
import '../motivation/motivation_cards.dart';

/// «تقدّمي»: تقرير الأسبوع، الشارات، ودفتر الأخطاء.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TabPage(
      title: context.l10n.navProgress,
      icon: Icons.insights,
      children: const [
        WeeklyReportCard(),
        SizedBox(height: 12),
        MistakesTile(),
        SizedBox(height: 12),
        BadgesCard(),
      ],
    );
  }
}
