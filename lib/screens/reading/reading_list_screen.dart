import 'package:material_ui/material_ui.dart';

import '../../data/course.dart';
import '../../l10n/l10n.dart';
import '../../models/reading.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/daily_section.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';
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
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final readings = level.readings;
    final tasks = progress.dailyReadings(level);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.readingTitle(GermanText.isolate(level.code))),
      ),
      body: JourneyBackdrop(
        levelCode: level.code,
        child: ListView(
          // تحت: مسافة أزرار الهاتف، باش آخر عنصر ما يتغطّاش.
          padding: EdgeInsets.fromLTRB(
            20,
            8,
            20,
            24 + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            // القراءة لونها ذهبي.
            AppCard(
              tone: CardTone.gold,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.l10n.readingsPassed(
                      progress.passedReadings(level),
                      context.l10n.countTextsOblique(readings.length),
                    ),
                    key: const ValueKey('readings-passed'),
                    style: textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  DailyRemaining(tasks),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.readingIntro(
                      readingQuizPassPercent,
                      readAloudPassPercent,
                    ),
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            ...dailySections(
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
          ],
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
    final textTheme = Theme.of(context).textTheme;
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

    return AppCard(
      key: ValueKey('reading-${passage.id}'),
      tone: unlocked ? CardTone.white : CardTone.locked,
      onTap: unlocked ? () => ReadingScreen.open(context, passage) : null,
      child: Row(
        children: [
          // الناجح ✓ أحمر، المفتوح رقمو في دائرة حمراء، المقفول رمادي.
          CircleAvatar(
            radius: 22,
            backgroundColor: passed
                ? AppColors.doneSoft
                : unlocked
                ? AppColors.red
                : AppColors.neutralGray,
            child: passed
                ? const Icon(Icons.check, color: AppColors.done)
                : unlocked
                ? Text(
                    '$number',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                : const Icon(Icons.lock_outline, color: AppColors.locked),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GermanText(passage.title, style: textTheme.titleMedium),
                Text(passage.titleTranslation, style: textTheme.bodyMedium),
                Text(
                  status,
                  style: textTheme.bodySmall?.copyWith(
                    color: passed ? AppColors.done : null,
                    fontWeight: passed ? FontWeight.w700 : null,
                  ),
                ),
              ],
            ),
          ),
          if (unlocked) const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
