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
import '../../widgets/whole_words.dart';

/// تبويب «امتحانات»: الطالب يختار الامتحان اللي يستعدّ ليه (الاختيار
/// يتحفظ)، ومن بعد المستويات اللي عندها امتحانات تدريبية جاهزة برك.
class ExamsScreen extends StatelessWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final format = progress.examFormat;

    return TabPage(
      title: context.l10n.navExams,
      icon: Icons.assignment_outlined,
      children: [
        Text(context.l10n.examChooseTitle, style: textTheme.titleMedium),
        const SizedBox(height: 10),
        SegmentedButton<ExamFormat>(
          style: SegmentedButton.styleFrom(
            shape: const StadiumBorder(),
            minimumSize: const Size.fromHeight(48),
          ),
          segments: [
            for (final f in ExamCatalog.formats)
              ButtonSegment(
                value: f,
                label: Text(
                  f.label,
                  key: ValueKey('format-${f.name}'),
                  textDirection: TextDirection.ltr,
                ),
              ),
          ],
          selected: {format},
          showSelectedIcon: false,
          onSelectionChanged: (s) => progress.setExamFormat(s.first),
        ),
        const SizedBox(height: 12),
        Text(context.l10n.examsDisclaimer, style: textTheme.bodySmall),
        if (kDebugMode) ...[
          const SizedBox(height: 12),
          _DeveloperCard(progress: progress),
        ],
        const SizedBox(height: 16),
        for (final code in examLevelCodes)
          if (ExamCatalog.of(format, code) case final exams
              when exams.isNotEmpty) ...[
            _ExamLevelCard(
              exams: exams,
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
    required this.exams,
    required this.levelCode,
    required this.unlocked,
    required this.progress,
  });

  final List<PracticeExam> exams;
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
    final passedCount = exams
        .where((e) => progress.examResult(e.id)?.passed == true)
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
                child: WholeWords(
                  child: Text(
                    title ?? '',
                    style: textTheme.titleMedium?.copyWith(
                      color: unlocked ? null : AppColors.locked,
                    ),
                  ),
                ),
              ),
              if (unlocked)
                Text(
                  context.l10n.examsPassedOf(passedCount, exams.length),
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
            for (final exam in exams) ...[
              _ExamTile(
                key: ValueKey(
                  'exam-${exam.format.name}-$levelCode-${exam.number}',
                ),
                exam: exam,
                progress: progress,
              ),
              if (exam != exams.last) const SizedBox(height: 8),
            ],
        ],
      ),
    );
  }
}

/// امتحان واحد: جاهز أبيض بحدّ أحمر، ناجح ذهبي مع ✓، راسب أحمر مع ✗.
class _ExamTile extends StatelessWidget {
  const _ExamTile({super.key, required this.exam, required this.progress});

  final PracticeExam exam;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final result = progress.examResult(exam.id);
    final (
      Color bg,
      Color fg,
      IconData mark,
      String caption,
    ) = switch (result) {
      null => (
        AppColors.surface,
        AppColors.red,
        Icons.play_circle_outline,
        l10n.examNotTaken,
      ),
      final r when r.passed => (
        AppColors.correctSoft,
        AppColors.correct,
        Icons.check_circle,
        l10n.examLastPassed(r.percent),
      ),
      final r => (
        AppColors.wrongSoft,
        AppColors.wrong,
        Icons.cancel,
        l10n.examLastFailed(r.percent),
      ),
    };

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.tileAll,
        side: BorderSide(color: fg, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => ExamScreen.open(context, exam),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.practiceExamNumber(exam.number),
                      style: textTheme.titleMedium,
                    ),
                    Text(
                      caption,
                      style: textTheme.bodySmall?.copyWith(color: fg),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Icon(mark, color: fg),
            ],
          ),
        ),
      ),
    );
  }
}
