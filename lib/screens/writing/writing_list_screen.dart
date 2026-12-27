import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/writing.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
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

/// مهام الكتابة في مستوى، مقسومة على أجزاء الامتحان: الكل مفتوحة.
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
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final parts = progress.writingParts(levelCode);
    final total = parts.fold(0, (n, p) => n + p.units.length);
    final done = progress.writingDone(levelCode);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.writingTitle(GermanText.isolate(levelCode))),
      ),
      body: ListView(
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
                  l10n.conversationDoneOf(done, l10n.countTasksOblique(total)),
                  key: const ValueKey('writing-done'),
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.rewardOnDark,
                  ),
                ),
                const SizedBox(height: 10),
                AppProgressBar(
                  value: total == 0 ? 0 : done / total,
                  onDark: true,
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.writingListIntro,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.onDarkMuted,
                  ),
                ),
              ],
            ),
          ),
          for (final part in parts) ...[
            const SizedBox(height: 20),
            Text(
              '${l10n.writingPart(part.number)} · ${l10n.writingKind(part.kind)}',
              style: textTheme.titleLarge,
            ),
            Text(writingTarget(context, part), style: textTheme.bodySmall),
            const SizedBox(height: 10),
            for (final unit in part.units) ...[
              _UnitTile(part: part, unit: unit, progress: progress),
              const SizedBox(height: 10),
            ],
          ],
        ],
      ),
    );
  }
}

class _UnitTile extends StatelessWidget {
  const _UnitTile({
    required this.part,
    required this.unit,
    required this.progress,
  });

  final WritingPart part;
  final WritingUnit unit;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final translated = progress.isTranslated(unit.id);
    final done = progress.isWritingDone(unit);
    final status = !translated
        ? context.l10n.inTranslation
        : done
        ? context.l10n.conversationDone
        : null;

    return AppCard(
      key: ValueKey('writing-${unit.id}'),
      tone: translated ? CardTone.white : CardTone.locked,
      onTap: () => WritingScreen.open(context, part, unit),
      child: Row(
        children: [
          // المكتمل ✓ أحمر، والباقي أيقونة النوع.
          IconBubble(
            icon: done ? Icons.check : writingIcon(part.kind),
            background: !translated
                ? AppColors.neutralGray
                : done
                ? AppColors.doneSoft
                : AppColors.red,
            foreground: !translated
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
                if (status != null)
                  Text(
                    status,
                    style: textTheme.bodySmall?.copyWith(
                      color: translated ? AppColors.done : null,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
