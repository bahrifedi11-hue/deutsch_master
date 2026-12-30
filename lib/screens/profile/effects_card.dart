import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../services/sfx.dart';
import '../../state/progress_controller.dart';
import '../../widgets/app_card.dart';

/// في إعدادات «حسابي»: الأصوات (مطفية من الأصل)، الحركات، والمقدّمة. على
/// الهاتف هذا برك.
class EffectsCard extends StatelessWidget {
  const EffectsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final progress = ProgressScope.of(context);
    return AppCard(
      key: const ValueKey('effects-card'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SwitchRow(
            switchKey: const ValueKey('sound-switch'),
            icon: Icons.volume_up_outlined,
            title: l10n.soundTitle,
            subtitle: l10n.soundSubtitle,
            value: progress.soundsEnabled,
            onChanged: (on) {
              progress.setSoundsEnabled(on);
              // يسمع الصوت كيفاش يكون.
              if (on) playSfx(context, Sfx.reward);
            },
          ),
          const Divider(height: 28),
          _SwitchRow(
            switchKey: const ValueKey('motion-switch'),
            icon: Icons.animation,
            title: l10n.motionTitle,
            subtitle: l10n.motionSubtitle,
            value: progress.motionEnabled,
            onChanged: progress.setMotionEnabled,
          ),
          const Divider(height: 28),
          _SwitchRow(
            switchKey: const ValueKey('intro-switch'),
            icon: Icons.flight_takeoff,
            title: l10n.introTitle,
            subtitle: l10n.introSubtitle,
            value: progress.introEnabled,
            onChanged: progress.setIntroEnabled,
          ),
        ],
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.switchKey,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final Key switchKey;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: CardTitle(
      icon: icon,
      title: title,
      subtitle: subtitle,
      trailing: Switch(key: switchKey, value: value, onChanged: onChanged),
    ),
  );
}
