import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../services/sfx.dart';
import '../../state/progress_controller.dart';
import '../../widgets/app_card.dart';

/// في «حسابي»: أصوات المكافآت (مطفية من الأصل).
class SoundTile extends StatelessWidget {
  const SoundTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final progress = ProgressScope.of(context);
    return AppCard(
      key: const ValueKey('sound-tile'),
      child: MergeSemantics(
        child: CardTitle(
          icon: Icons.volume_up_outlined,
          title: l10n.soundTitle,
          subtitle: l10n.soundSubtitle,
          trailing: Switch(
            key: const ValueKey('sound-switch'),
            value: progress.soundsEnabled,
            onChanged: (on) {
              progress.setSoundsEnabled(on);
              // يسمع الصوت كيفاش يكون.
              if (on) playSfx(context, Sfx.reward);
            },
          ),
        ),
      ),
    );
  }
}
