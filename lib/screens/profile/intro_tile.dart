import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../state/progress_controller.dart';
import '../../widgets/app_card.dart';

/// في «حسابي»: تشغيل المقدّمة المتحرّكة عند فتح التطبيق وإطفاؤها.
class IntroTile extends StatelessWidget {
  const IntroTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final progress = ProgressScope.of(context);
    return AppCard(
      key: const ValueKey('intro-tile'),
      child: MergeSemantics(
        child: CardTitle(
          icon: Icons.flight_takeoff,
          title: l10n.introTitle,
          subtitle: l10n.introSubtitle,
          trailing: Switch(
            key: const ValueKey('intro-switch'),
            value: progress.introEnabled,
            onChanged: progress.setIntroEnabled,
          ),
        ),
      ),
    );
  }
}
