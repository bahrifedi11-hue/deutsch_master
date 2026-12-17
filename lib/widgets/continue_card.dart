import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/exam.dart';
import '../state/progress_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'app_card.dart';
import 'german_text.dart';

/// بطاقة «كمّل من وين وقفت» في أعلى الصفحة الرئيسية: سوداء مميّزة، رمز
/// المستوى بالذهبي، والزرّ أحمر.
///
/// إذا كان [next] فارغاً، فالطالب أكمل جميع الدروس المتاحة: البطاقة تقترح
/// [pendingExam] كان موجود، وإلا تهنّيه.
class ContinueCard extends StatelessWidget {
  const ContinueCard({
    super.key,
    required this.next,
    this.pendingExam,
    this.onContinue,
  });

  final NextLesson? next;
  final LevelExam? pendingExam;

  /// يحلّ الدرس [next]، ولا الامتحان [pendingExam] كان ما فماش درس.
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final next = this.next;
    const onDark = AppColors.onDark;
    const muted = AppColors.onDarkMuted;

    return AppCard(
      tone: CardTone.dark,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.play_circle_outline,
                color: AppColors.rewardOnDark,
                size: 28,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.continueTitle,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(color: onDark),
                ),
              ),
              if (next != null)
                LevelCodeBadge(code: next.lesson.levelCode, onDark: true)
              else if (pendingExam != null)
                LevelCodeBadge(code: pendingExam!.levelCode, onDark: true),
            ],
          ),
          const SizedBox(height: 16),
          if (next == null && pendingExam != null) ...[
            Text(
              l10n.continueExamReady,
              style: textTheme.bodyMedium?.copyWith(color: muted),
            ),
            const SizedBox(height: 4),
            MixedText(
              l10n.examTitle(pendingExam!),
              style: textTheme.titleLarge?.copyWith(color: onDark),
              // رمز المستوى في العنوان بالذهبي.
              germanStyle: const TextStyle(color: AppColors.rewardOnDark),
            ),
            const SizedBox(height: 16),
            _ActionButton(label: l10n.continueStartExam, onPressed: onContinue),
          ] else if (next == null)
            Text(
              l10n.continueAllDone,
              style: textTheme.titleMedium?.copyWith(color: onDark),
            )
          else ...[
            if (next.isReview)
              Text(
                l10n.continueReview,
                key: const ValueKey('continue-review'),
                style: textTheme.titleSmall?.copyWith(
                  color: AppColors.rewardOnDark,
                ),
              ),
            Text(
              l10n.continueLesson(next.number, next.lesson.titleArabic),
              style: textTheme.bodyMedium?.copyWith(color: muted),
            ),
            const SizedBox(height: 4),
            GermanText(
              next.lesson.titleGerman,
              style: textTheme.headlineSmall?.copyWith(color: onDark),
            ),
            const SizedBox(height: 16),
            AppProgressBar(value: next.levelProgress, onDark: true),
            const SizedBox(height: 8),
            Text(
              l10n.continueProgress(
                next.completedInLevel,
                l10n.countLessonsOblique(next.totalInLevel),
              ),
              style: textTheme.bodySmall?.copyWith(color: muted),
            ),
            const SizedBox(height: 16),
            if (next.availableToday)
              _ActionButton(label: l10n.continueAction, onPressed: onContinue)
            else
              Text(
                l10n.continueTomorrow,
                key: const ValueKey('continue-tomorrow'),
                style: textTheme.bodyMedium?.copyWith(color: onDark),
              ),
          ],
        ],
      ),
    );
  }
}

/// الزرّ الأحمر البارز في أسفل البطاقة.
class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: onPressed,
        // السهم يتقلب وحدو في RTL، فيشير لقدّام.
        icon: const Icon(Icons.arrow_forward, size: 22),
        iconAlignment: IconAlignment.end,
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.red,
          foregroundColor: AppColors.onPrimary,
          minimumSize: const Size.fromHeight(54),
          elevation: 3,
          shadowColor: AppColors.shadowStrong,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonAll),
          textStyle: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
