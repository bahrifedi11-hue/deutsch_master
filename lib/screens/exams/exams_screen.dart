import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:material_ui/material_ui.dart';

import '../../data/exams/exam_catalog.dart';
import '../../l10n/l10n.dart';
import '../../models/exam.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/dev_tools_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/tab_page.dart';
import 'exam_screen.dart';

/// تبويب «امتحانات»: اختيار الصيغة، ثم المستويات A1–C1، وفي كل مستوى
/// [examsPerLevel] امتحانات تدريبية.
class ExamsScreen extends StatefulWidget {
  const ExamsScreen({super.key});

  @override
  State<ExamsScreen> createState() => _ExamsScreenState();
}

class _ExamsScreenState extends State<ExamsScreen> {
  ExamFormat _format = ExamFormat.goethe;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);

    return TabPage(
      title: context.l10n.navExams,
      icon: Icons.assignment_outlined,
      children: [
        SegmentedButton<ExamFormat>(
          style: SegmentedButton.styleFrom(
            shape: const StadiumBorder(),
            minimumSize: const Size.fromHeight(48),
          ),
          segments: [
            for (final f in ExamFormat.values)
              ButtonSegment(
                value: f,
                label: Text(
                  f.label,
                  key: ValueKey('format-${f.name}'),
                  textDirection: TextDirection.ltr,
                ),
              ),
          ],
          selected: {_format},
          showSelectedIcon: false,
          onSelectionChanged: (s) => setState(() => _format = s.first),
        ),
        const SizedBox(height: 12),
        Text(context.l10n.examsDisclaimer, style: textTheme.bodySmall),
        if (kDebugMode) ...[
          const SizedBox(height: 12),
          _DeveloperCard(progress: progress),
        ],
        const SizedBox(height: 16),
        for (final code in examLevelCodes) ...[
          _ExamLevelCard(
            format: _format,
            levelCode: code,
            unlocked: progress.isExamLevelUnlocked(code),
            progress: progress,
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

/// أدوات المطوّر: تظهر في وضع debug فقط.
class _DeveloperCard extends StatelessWidget {
  const _DeveloperCard({required this.progress});

  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    return DevToolsCard(
      rows: [
        DevToolRow(
          icon: Icons.settings_outlined,
          title: context.l10n.devModeTitle,
          subtitle: context.l10n.devModeExamsSubtitle,
          trailing: Switch(
            key: const ValueKey('debug-unlock-exams'),
            value: progress.developerMode,
            onChanged: (v) => progress.developerMode = v,
          ),
        ),
      ],
    );
  }
}

class _ExamLevelCard extends StatelessWidget {
  const _ExamLevelCard({
    required this.format,
    required this.levelCode,
    required this.unlocked,
    required this.progress,
  });

  final ExamFormat format;
  final String levelCode;
  final bool unlocked;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final title = progress.levelDefinitions
        .where((l) => l.code == levelCode)
        .map((l) => l.title)
        .firstOrNull;
    final passedCount =
        [
              for (var n = 1; n <= examsPerLevel; n++)
                ExamCatalog.find(format, levelCode, n),
            ]
            .where(
              (e) => e != null && progress.examResult(e.id)?.passed == true,
            )
            .length;

    return AppCard(
      key: ValueKey('exam-level-$levelCode'),
      tone: unlocked ? CardTone.white : CardTone.locked,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                levelCode,
                textDirection: TextDirection.ltr,
                // رمز المستوى بالأحمر حتى في المقفول؛ البطاقة رمادية بقفل.
                style: textTheme.headlineSmall?.copyWith(
                  color: AppColors.red,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title ?? '',
                  style: textTheme.titleMedium?.copyWith(
                    color: unlocked ? null : AppColors.locked,
                  ),
                ),
              ),
              if (unlocked)
                Text(
                  context.l10n.examsPassedOf(passedCount, examsPerLevel),
                  style: textTheme.bodySmall,
                )
              else
                Icon(
                  Icons.lock_outline,
                  color: AppColors.locked,
                  semanticLabel: context.l10n.locked,
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (!unlocked)
            Text(
              context.l10n.practiceExamsLocked(
                GermanText.isolate(
                  progress.previousLevelCode(levelCode) ?? levelCode,
                ),
              ),
              style: textTheme.bodySmall?.copyWith(color: AppColors.locked),
            )
          else
            GridView.count(
              crossAxisCount: 5,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 0.85,
              children: [
                for (var n = 1; n <= examsPerLevel; n++)
                  _ExamTile(
                    key: ValueKey('exam-${format.name}-$levelCode-$n'),
                    number: n,
                    exam: ExamCatalog.find(format, levelCode, n),
                    progress: progress,
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _ExamTile extends StatelessWidget {
  const _ExamTile({
    super.key,
    required this.number,
    required this.exam,
    required this.progress,
  });

  final int number;
  final PracticeExam? exam;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final exam = this.exam;
    final result = exam == null ? null : progress.examResult(exam.id);

    // جاهز: أبيض بحدّ أحمر. ناجح: ذهبي مع ✓. راسب: أحمر مع ✗.
    final (
      Color bg,
      Color fg,
      Color border,
      IconData? mark,
      String caption,
    ) = switch ((exam, result)) {
      (null, _) => (
        AppColors.lockedSurface,
        AppColors.locked,
        AppColors.divider,
        null,
        context.l10n.comingSoonShort,
      ),
      (_, null) => (
        AppColors.surface,
        AppColors.red,
        AppColors.red,
        null,
        context.l10n.ready,
      ),
      (_, final r?) when r.passed => (
        AppColors.correctSoft,
        AppColors.correct,
        AppColors.correctBorder,
        Icons.check,
        '${r.percent}%',
      ),
      (_, final r?) => (
        AppColors.wrongSoft,
        AppColors.wrong,
        AppColors.wrong,
        Icons.close,
        '${r.percent}%',
      ),
    };

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.tileAll,
        side: BorderSide(color: border, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          if (exam == null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text(context.l10n.practiceExamComingSoon)),
              );
          } else {
            ExamScreen.open(context, exam);
          }
        },
        // المربّع ضيّق: كي الخط مكبّر في الهاتف، المحتوى يصغر وما يتقصّش.
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$number',
                  style: textTheme.titleLarge?.copyWith(color: fg),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (mark != null) Icon(mark, size: 12, color: fg),
                    Text(
                      caption,
                      textDirection: caption.endsWith('%')
                          ? TextDirection.ltr
                          : null,
                      style: textTheme.bodySmall?.copyWith(
                        color: fg,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
