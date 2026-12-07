import 'package:material_ui/material_ui.dart';

import '../motivation/motivation_cards.dart';
import '../onboarding/study_plan_tile.dart';
import '../placement/placement_cards.dart';

/// «حسابي»: إعدادات الطالب ونتائجه.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حسابي')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: const [
          WeeklyReportCard(),
          SizedBox(height: 12),
          BadgesCard(),
          SizedBox(height: 12),
          MistakesTile(),
          SizedBox(height: 12),
          StudyPlanTile(),
          SizedBox(height: 12),
          PlacementTile(),
        ],
      ),
    );
  }
}
