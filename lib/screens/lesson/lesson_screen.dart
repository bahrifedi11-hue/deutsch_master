import 'package:material_ui/material_ui.dart';

import '../../l10n/arabic_count.dart';
import '../../data/lesson_exercises.dart';
import '../../models/lesson.dart';
import '../../models/lesson_status.dart';
import '../../services/screen_guard.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';
import 'quiz_screen.dart';
import 'study_screen.dart';

/// صفحة الدرس: مراحلو بالترتيب وحالة كل وحدة.
///
/// 1. القواعد: الشرح والتمارين ← (تمارين الدعم) ← اختبار القواعد.
/// 2. المفردات: الكلمات وتمارينها ← (تمارين الدعم) ← اختبار المفردات.
///
/// الدرس يكمل كي ينجح في الاختبارين.
class LessonScreen extends StatelessWidget {
  const LessonScreen({super.key, required this.lesson});

  final Lesson lesson;

  static Future<void> open(BuildContext context, Lesson lesson) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => LessonScreen(lesson: lesson)));

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final review = progress.needsReview(lesson);
    final done = progress.isCompleted(lesson) && !review;
    final next = progress.lessonAfter(lesson);
    final nextStatus = next == null ? null : progress.statusOf(next);

    return SecureScreen(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: 'إغلاق الدرس',
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(lesson.titleArabic),
        ),
        body: ListView(
          // تحت: مسافة أزرار الهاتف، باش آخر عنصر ما يتغطّاش.
          padding: EdgeInsets.fromLTRB(
            20,
            8,
            20,
            24 + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            Text(
              'الدرس ${progress.lessonNumber(lesson)}',
              style: textTheme.bodySmall,
            ),
            Text(lesson.titleArabic, style: textTheme.headlineSmall),
            GermanText(
              lesson.titleGerman,
              style: textTheme.titleMedium?.copyWith(color: AppColors.primary),
            ),
            const SizedBox(height: 16),
            if (review)
              const _Banner(
                key: ValueKey('lesson-review-banner'),
                icon: Icons.replay,
                color: AppColors.reward,
                background: AppColors.goldSoft,
                text:
                    'مراجعة قبل الامتحان الشامل: أعد الشرح والتمارين واختبار '
                    'القواعد، ثم كلمات الدرس واختبارها.',
              ),
            if (done) ...[
              const _Banner(
                key: ValueKey('lesson-done-banner'),
                icon: Icons.check_circle,
                color: AppColors.done,
                background: AppColors.doneSoft,
                text: 'اكتمل الدرس. يمكنك إعادة أي مرحلة للمراجعة.',
              ),
              if (nextStatus == LessonStatus.unlocked) ...[
                FilledButton(
                  key: const ValueKey('lesson-next'),
                  onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) => LessonScreen(lesson: next!),
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text('الدرس التالي'),
                ),
                const SizedBox(height: 12),
              ] else if (nextStatus == LessonStatus.tomorrow)
                const _Banner(
                  icon: Icons.bedtime_outlined,
                  color: AppColors.locked,
                  background: AppColors.lockedSurface,
                  text:
                      'أكملت درسين جديدين اليوم. الدرس التالي يُفتح غداً، '
                      'وحتى ذلك الحين راجع كلماتك.',
                ),
            ],
            for (final part in LessonPart.values)
              _PartCard(lesson: lesson, part: part, progress: progress),
          ],
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({
    super.key,
    required this.icon,
    required this.color,
    required this.background,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final Color background;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: background,
      margin: const EdgeInsetsDirectional.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
            ),
          ],
        ),
      ),
    );
  }
}

/// جزء من الدرس (القواعد ولا المفردات) بمراحلو.
class _PartCard extends StatelessWidget {
  const _PartCard({
    required this.lesson,
    required this.part,
    required this.progress,
  });

  final Lesson lesson;
  final LessonPart part;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final track = progress.track(lesson, part);
    final grammar = part == LessonPart.grammar;
    // المفردات تتفتح بعد النجاح في القواعد.
    final open = grammar || progress.track(lesson, LessonPart.grammar).passed;
    final quizCount = LessonExercises.quiz(lesson, part, 0).length;
    final name = part.name;

    final String quizLabel;
    if (!open) {
      quizLabel = 'يُفتح بعد النجاح في اختبار القواعد';
    } else if (track.passed) {
      quizLabel = track.bestPercent == null
          ? 'ناجح'
          : 'ناجح · أحسن نتيجة ${track.bestPercent}%';
    } else if (track.mustRestudy) {
      quizLabel = 'المحاولات المتبقية: 0 من $maxAttempts';
    } else if (track.supportPending) {
      quizLabel =
          'المحاولات المتبقية: ${track.attemptsLeft} من $maxAttempts · أكمل '
          'تمارين الدعم أولاً';
    } else if (!track.studied) {
      quizLabel = grammar
          ? 'يُفتح بعد الشرح والتمارين'
          : 'يُفتح بعد كلمات الدرس وتمارينها';
    } else {
      quizLabel =
          '${countOf(quizCount, Nouns.question)} · النجاح بـ ${part.passPercent}% · المحاولات '
          'المتبقية: ${track.attemptsLeft} من $maxAttempts';
    }

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            grammar
                ? '1. القواعد'
                : '2. المفردات (${countOf(lesson.words.length, Nouns.word)})',
            style: textTheme.titleLarge?.copyWith(
              color: open ? null : AppColors.locked,
            ),
          ),
          const SizedBox(height: 8),
          if (track.mustRestudy)
            _Banner(
              key: ValueKey('restudy-$name'),
              icon: Icons.replay,
              color: AppColors.wrong,
              background: AppColors.wrongSoft,
              text: grammar
                  ? 'استنفدت المحاولات الثلاث. أعد الشرح والتمارين لتحصل على '
                        '${countOf(maxAttempts, Nouns.attempt, oblique: true)} جديدة.'
                  : 'استنفدت المحاولات الثلاث. أعد كلمات الدرس لتحصل على '
                        '${countOf(maxAttempts, Nouns.attempt, oblique: true)} جديدة.',
            ),
          _StageTile(
            key: ValueKey('stage-$name-study'),
            icon: grammar ? Icons.menu_book_outlined : Icons.translate,
            title: grammar ? 'الشرح والتمارين' : 'كلمات الدرس وتمارينها',
            subtitle: grammar
                ? 'شرح وأمثلة، ثم ${countOf(lesson.exercises.length, Nouns.exercise)} مع '
                      'التفسير بعد كل إجابة'
                : 'الكلمات بالصوت والمثال، ثم تمارين مع التفسير',
            done: track.studied || track.passed,
            onTap: open
                ? () => StudyScreen.openStudy(context, lesson, part)
                : null,
          ),
          if (track.supportPending)
            _StageTile(
              key: ValueKey('stage-$name-support'),
              icon: Icons.fitness_center,
              title: 'تمارين الدعم',
              subtitle: 'على ما أخطأت فيه، قبل المحاولة التالية',
              highlight: true,
              onTap: () => StudyScreen.openSupport(context, lesson, part),
            ),
          _StageTile(
            key: ValueKey('stage-$name-quiz'),
            icon: Icons.quiz_outlined,
            title: grammar ? 'اختبار القواعد' : 'اختبار المفردات',
            subtitle: quizLabel,
            done: track.passed,
            highlight: open && track.canTakeQuiz && !track.passed,
            onTap: open && track.canTakeQuiz
                ? () => QuizScreen.open(context, lesson, part)
                : null,
          ),
        ],
      ),
    );
  }
}

class _StageTile extends StatelessWidget {
  const _StageTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.done = false,
    this.highlight = false,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool done;
  final bool highlight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final enabled = onTap != null;
    final (Color bg, Color fg, IconData shown) = done
        ? (AppColors.doneSoft, AppColors.done, Icons.check)
        : !enabled
        ? (AppColors.lockedSurface, AppColors.locked, Icons.lock_outline)
        : highlight
        ? (AppColors.primary, AppColors.white, icon)
        : (AppColors.primarySoft, AppColors.primary, icon);
    return Card(
      color: enabled ? AppColors.surface : AppColors.lockedSurface,
      margin: const EdgeInsetsDirectional.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: bg,
                child: Icon(shown, color: fg),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        color: enabled ? null : AppColors.locked,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: textTheme.bodySmall?.copyWith(
                        color: enabled ? AppColors.primary : AppColors.locked,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
