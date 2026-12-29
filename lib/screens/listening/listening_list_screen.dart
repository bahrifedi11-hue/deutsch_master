import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/listening.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/daily_section.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';
import '../subscription/plus_gate.dart';
import 'listening_screen.dart';

IconData listeningIcon(ListeningKind kind) => switch (kind) {
  ListeningKind.dialogue => Icons.forum_outlined,
  ListeningKind.announcement => Icons.campaign_outlined,
  ListeningKind.message => Icons.voicemail,
  ListeningKind.radio => Icons.radio,
  ListeningKind.week => Icons.date_range,
  ListeningKind.interview => Icons.mic_none,
  ListeningKind.lecture => Icons.record_voice_over_outlined,
  ListeningKind.discussion => Icons.groups_outlined,
};

/// تمارين الاستماع في مستوى: تمرين جديد كل نهار، واللي كمل يتعاود.
class ListeningListScreen extends StatelessWidget {
  const ListeningListScreen({super.key, required this.levelCode});

  final String levelCode;

  static Future<void> open(BuildContext context, String levelCode) async {
    if (!ensurePlus(context, levelCode)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ListeningListScreen(levelCode: levelCode),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final units = progress.listeningFor(levelCode);
    final tasks = progress.dailyListening(levelCode);
    final done = progress.listeningDone(levelCode);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.listeningTitle(GermanText.isolate(levelCode))),
      ),
      body: JourneyBackdrop(
        levelCode: levelCode,
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            20,
            8,
            20,
            24 + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            AppCard(
              tone: CardTone.dark,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.conversationDoneOf(
                      done,
                      l10n.countExercisesOblique(units.length),
                    ),
                    key: const ValueKey('listening-done'),
                    style: textTheme.titleLarge?.copyWith(
                      color: AppColors.rewardOnDark,
                    ),
                  ),
                  const SizedBox(height: 10),
                  AppProgressBar(
                    value: units.isEmpty ? 0 : done / units.length,
                    onDark: true,
                  ),
                  const SizedBox(height: 10),
                  DailyRemaining(tasks, color: AppColors.onDark),
                  const SizedBox(height: 4),
                  Text(
                    l10n.listeningListIntro,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.onDarkMuted,
                    ),
                  ),
                ],
              ),
            ),
            ...dailySections(
              context,
              tasks: tasks,
              tile: (unit, locked) =>
                  _UnitTile(unit: unit, progress: progress, locked: locked),
            ),
          ],
        ),
      ),
    );
  }
}

class _UnitTile extends StatelessWidget {
  const _UnitTile({required this.unit, required this.progress, this.locked});

  final ListeningUnit unit;
  final ProgressController progress;

  /// علاش التمرين مقفول، ولا null كان مفتوح.
  final String? locked;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final translated = progress.isTranslated(unit.id);
    final done = progress.isListeningDone(unit);
    final open = translated && locked == null;
    final status =
        locked ??
        (!translated
            ? l10n.inTranslation
            : done
            ? l10n.conversationDone
            : null);
    return AppCard(
      key: ValueKey('listening-${unit.id}'),
      tone: open ? CardTone.white : CardTone.locked,
      onTap: locked != null ? null : () => ListeningScreen.open(context, unit),
      child: Row(
        children: [
          IconBubble(
            icon: locked != null
                ? Icons.lock_outline
                : done
                ? Icons.check
                : listeningIcon(unit.kind),
            background: !open
                ? AppColors.neutralGray
                : done
                ? AppColors.doneSoft
                : AppColors.red,
            foreground: !open
                ? AppColors.locked
                : done
                ? AppColors.done
                : AppColors.white,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GermanText(unit.titleGerman, style: textTheme.titleMedium),
                if (translated) Text(unit.title, style: textTheme.bodyMedium),
                Text(l10n.listeningKind(unit.kind), style: textTheme.bodySmall),
                if (status != null)
                  Text(
                    status,
                    style: textTheme.bodySmall?.copyWith(
                      color: open ? AppColors.done : null,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),
          if (locked == null) const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
