import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/listening.dart';
import '../../state/progress_controller.dart';
import '../../widgets/daily_section.dart';
import '../../widgets/german_text.dart';
import '../../widgets/skill_page.dart';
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
    final progress = ProgressScope.of(context);
    final units = progress.listeningFor(levelCode);
    final tasks = progress.dailyListening(levelCode);
    final done = progress.listeningDone(levelCode);

    return SkillListPage(
      title: l10n.listeningTitle(GermanText.isolate(levelCode)),
      levelCode: levelCode,
      icon: Icons.headphones,
      summary: l10n.conversationDoneOf(
        done,
        l10n.countExercisesOblique(units.length),
      ),
      summaryKey: const ValueKey('listening-done'),
      value: units.isEmpty ? 0 : done / units.length,
      tasks: tasks,
      note: l10n.listeningListIntro,
      children: dailySections(
        context,
        tasks: tasks,
        tile: (unit, locked) =>
            _UnitTile(unit: unit, progress: progress, locked: locked),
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
    return SkillTile(
      key: ValueKey('listening-${unit.id}'),
      icon: listeningIcon(unit.kind),
      titleGerman: unit.titleGerman,
      title: translated ? unit.title : null,
      details: l10n.listeningKind(unit.kind),
      status: status,
      open: open,
      locked: locked != null,
      done: done,
      onTap: locked != null ? null : () => ListeningScreen.open(context, unit),
    );
  }
}
