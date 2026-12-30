import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/writing.dart';
import '../../state/progress_controller.dart';
import '../../widgets/daily_section.dart';
import '../../widgets/german_text.dart';
import '../../widgets/skill_page.dart';
import '../subscription/plus_gate.dart';
import 'writing_screen.dart';

IconData writingIcon(WritingKind kind) => switch (kind) {
  WritingKind.form => Icons.assignment_outlined,
  WritingKind.message => Icons.mail_outline,
  WritingKind.post => Icons.forum_outlined,
};

/// «حوالي 80 كلمة · 20 دقيقة»، ولا الوقت برك للاستمارة.
String writingTarget(BuildContext context, WritingPart part) {
  final l10n = context.l10n;
  return [
    if (part.minWords == part.maxWords && part.maxWords > 0)
      l10n.writingWordsAbout(l10n.countWordsOblique(part.maxWords))
    else if (part.maxWords > 0)
      // «20–30» معزول: وإلا يتقلب «30–20» في السطر العربي.
      l10n
          .countWords(part.maxWords)
          .replaceFirst(
            '${part.maxWords}',
            GermanText.isolate('${part.minWords}–${part.maxWords}'),
          ),
    l10n.countMinutes(part.minutes),
  ].join(' · ');
}

/// مهام الكتابة في مستوى: مهمّة جديدة كل نهار (في A1 استمارة ورسالة)، واللي
/// كملت تتعاود.
class WritingListScreen extends StatelessWidget {
  const WritingListScreen({super.key, required this.levelCode});

  final String levelCode;

  static Future<void> open(BuildContext context, String levelCode) async {
    if (!ensurePlus(context, levelCode)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => WritingListScreen(levelCode: levelCode),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final progress = ProgressScope.of(context);
    final parts = progress.writingParts(levelCode);
    final total = parts.fold(0, (n, p) => n + p.units.length);
    final done = progress.writingDone(levelCode);
    final tasks = progress.dailyWriting(levelCode);

    return SkillListPage(
      title: l10n.writingTitle(GermanText.isolate(levelCode)),
      levelCode: levelCode,
      icon: Icons.edit_outlined,
      summary: l10n.conversationDoneOf(done, l10n.countTasksOblique(total)),
      summaryKey: const ValueKey('writing-done'),
      value: total == 0 ? 0 : done / total,
      tasks: tasks,
      remaining: total - done,
      note: l10n.writingListIntro,
      children: dailySections(
        context,
        tasks: tasks,
        tile: (set, locked) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, (part, unit)) in set.indexed) ...[
              if (i > 0) const SizedBox(height: 10),
              _UnitTile(
                part: part,
                unit: unit,
                progress: progress,
                locked: locked,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _UnitTile extends StatelessWidget {
  const _UnitTile({
    required this.part,
    required this.unit,
    required this.progress,
    this.locked,
  });

  final WritingPart part;
  final WritingUnit unit;
  final ProgressController progress;

  /// علاش المهمّة مقفولة، ولا null كان مفتوحة.
  final String? locked;

  @override
  Widget build(BuildContext context) {
    final translated = progress.isTranslated(unit.id);
    final done = progress.isWritingDone(unit);
    final open = translated && locked == null;
    final l10n = context.l10n;
    final status =
        locked ??
        (!translated
            ? context.l10n.inTranslation
            : done
            ? context.l10n.conversationDone
            : null);

    return SkillTile(
      key: ValueKey('writing-${unit.id}'),
      icon: writingIcon(part.kind),
      titleGerman: unit.titleGerman,
      title: translated ? unit.title : null,
      details:
          '${l10n.writingPart(part.number)} · '
          '${l10n.writingKind(part.kind)} · '
          '${writingTarget(context, part)}',
      status: status,
      open: open,
      locked: locked != null,
      done: done,
      onTap: locked != null
          ? null
          : () => WritingScreen.open(context, part, unit),
    );
  }
}
