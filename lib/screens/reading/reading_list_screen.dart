import 'package:material_ui/material_ui.dart';

import '../../data/course.dart';
import '../../l10n/l10n.dart';
import '../../models/reading.dart';
import '../../state/progress_controller.dart';
import '../../widgets/daily_section.dart';
import '../../widgets/german_text.dart';
import '../../widgets/skill_page.dart';
import '../subscription/plus_gate.dart';
import 'reading_screen.dart';

/// شنوّة يفتح [passage] كان الدرس متاعو ما كملش بعد، ولا null.
String? readingLockedBy(BuildContext context, ReadingPassage passage) {
  final progress = ProgressScope.of(context);
  if (progress.isReadingUnlocked(passage)) return null;
  final lesson = progress.readingLesson(passage);
  return lesson == null
      ? context.l10n.locked
      : context.l10n.readingAfterLesson(progress.lessonNumber(lesson));
}

/// نصوص القراءة في مستوى، من الأسهل للأصعب: نص جديد كل نهار، بعد الدرس
/// متاعو.
class ReadingListScreen extends StatelessWidget {
  const ReadingListScreen({super.key, required this.level});

  final LevelDefinition level;

  static Future<void> open(BuildContext context, LevelDefinition level) async {
    if (!ensurePlus(context, level.code)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => ReadingListScreen(level: level)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = ProgressScope.of(context);
    final readings = level.readings;
    final tasks = progress.dailyReadings(level);

    final passed = progress.passedReadings(level);
    return SkillListPage(
      title: context.l10n.readingTitle(GermanText.isolate(level.code)),
      levelCode: level.code,
      icon: Icons.menu_book_outlined,
      summary: context.l10n.readingsPassed(
        passed,
        context.l10n.countTextsOblique(readings.length),
      ),
      summaryKey: const ValueKey('readings-passed'),
      value: readings.isEmpty ? 0 : passed / readings.length,
      tasks: tasks,
      note: context.l10n.readingIntro(
        readingQuizPassPercent,
        readAloudPassPercent,
      ),
      children: dailySections(
        context,
        tasks: tasks,
        lockedBy: (r) => readingLockedBy(context, r),
        tile: (passage, locked) => _ReadingTile(
          passage: passage,
          number: readings.indexOf(passage) + 1,
          progress: progress,
          locked: locked,
        ),
      ),
    );
  }
}

class _ReadingTile extends StatelessWidget {
  const _ReadingTile({
    required this.passage,
    required this.number,
    required this.progress,
    this.locked,
  });

  final ReadingPassage passage;
  final int number;
  final ProgressController progress;

  /// علاش النص مقفول، ولا null كان مفتوح.
  final String? locked;

  @override
  Widget build(BuildContext context) {
    final unlocked = locked == null;
    final result = progress.readingResult(passage);
    final passed = result?.passed ?? false;

    final String status;
    if (locked case final reason?) {
      status = reason;
    } else if (result == null) {
      status = context.l10n.countWords(passage.wordCount);
    } else {
      final aloud = result.readAloudSkipped
          ? context.l10n.readAloudSkipped
          : context.l10n.readAloudPercent(result.readAloudPercent ?? 0);
      status = context.l10n.readingStatus(result.quizPercent, aloud);
    }

    return SkillTile(
      key: ValueKey('reading-${passage.id}'),
      icon: Icons.menu_book_outlined,
      number: number,
      titleGerman: passage.title,
      title: passage.titleTranslation,
      details: passed ? null : status,
      status: passed ? status : null,
      open: unlocked,
      locked: !unlocked,
      done: passed,
      onTap: unlocked ? () => ReadingScreen.open(context, passage) : null,
    );
  }
}
