import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:material_ui/material_ui.dart';

import '../../data/course.dart';
import '../../data/exams/exam_catalog.dart';
import '../../models/exam.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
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

    return Scaffold(
      appBar: AppBar(title: const Text('امتحانات')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          SegmentedButton<ExamFormat>(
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
          Text(
            'تدريبات أصلية على شكل امتحانات اللغة المعروفة. ليست امتحانات '
            'رسمية، ولا ترتبط بأي جهة تنظّم الامتحانات.',
            style: textTheme.bodySmall,
          ),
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
      ),
    );
  }
}

/// أدوات المطوّر: تظهر في وضع debug فقط.
class _DeveloperCard extends StatelessWidget {
  const _DeveloperCard({required this.progress});

  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.secondarySoft,
      child: SwitchListTile(
        key: const ValueKey('debug-unlock-exams'),
        secondary: const Icon(Icons.bug_report_outlined),
        title: const Text('وضع المطوّر'),
        subtitle: const Text(
          'يفتح كل الامتحانات ويتجاوز حدّ الدرسين في اليوم. يظهر في نسخة '
          'debug فقط، ولا يُحفظ.',
        ),
        value: progress.developerMode,
        onChanged: (v) => progress.developerMode = v,
      ),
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
    final title = Course.levels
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

    return Card(
      key: ValueKey('exam-level-$levelCode'),
      color: unlocked ? AppColors.surface : AppColors.lockedSurface,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  levelCode,
                  textDirection: TextDirection.ltr,
                  style: textTheme.titleLarge?.copyWith(
                    color: unlocked ? AppColors.primary : AppColors.locked,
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
                    'نجحت في $passedCount من $examsPerLevel',
                    style: textTheme.bodySmall,
                  )
                else
                  const Icon(
                    Icons.lock_outline,
                    color: AppColors.locked,
                    semanticLabel: 'مقفل',
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (!unlocked)
              Text(
                'تُفتح بعد النجاح في الامتحان الشامل لمستوى '
                '${GermanText.isolate(progress.previousLevelCode(levelCode) ?? levelCode)} '
                'في «تعلّم».',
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

    final (Color bg, Color fg, String caption) = switch ((exam, result)) {
      (null, _) => (AppColors.lockedSurface, AppColors.locked, 'قريباً'),
      (_, null) => (AppColors.primarySoft, AppColors.primary, 'جاهز'),
      (_, final r?) when r.passed => (
        AppColors.successSoft,
        AppColors.success,
        '${r.percent}%',
      ),
      (_, final r?) => (AppColors.errorSoft, AppColors.error, '${r.percent}%'),
    };

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          if (exam == null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                const SnackBar(
                  content: Text('هذا التدريب قيد الإعداد، وسيُضاف قريباً.'),
                ),
              );
          } else {
            ExamScreen.open(context, exam);
          }
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$number', style: textTheme.titleLarge?.copyWith(color: fg)),
            FittedBox(
              child: Text(
                caption,
                textDirection: caption.endsWith('%') ? TextDirection.ltr : null,
                style: textTheme.bodySmall?.copyWith(color: fg, fontSize: 11),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
