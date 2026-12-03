import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../state/progress_controller.dart';
import '../theme/app_colors.dart';
import 'german_text.dart';

/// بطاقة «كمّل من وين وقفت» في أعلى الصفحة الرئيسية.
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
    final next = this.next;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.play_circle_outline, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'تابع من حيث توقّفت',
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
              ),
              if (next != null)
                _LevelBadge(code: next.lesson.levelCode)
              else if (pendingExam != null)
                _LevelBadge(code: pendingExam!.levelCode),
            ],
          ),
          const SizedBox(height: 16),
          if (next == null && pendingExam != null) ...[
            Text(
              'أكملت كل دروس المستوى. الامتحان الشامل التالي جاهز:',
              style: textTheme.bodyMedium?.copyWith(color: Colors.white70),
            ),
            const SizedBox(height: 4),
            MixedText(
              pendingExam!.title,
              style: textTheme.titleLarge?.copyWith(color: Colors.white),
              germanStyle: const TextStyle(),
            ),
            const SizedBox(height: 16),
            _ActionButton(label: 'ابدأ الامتحان', onPressed: onContinue),
          ] else if (next == null)
            Text(
              'أحسنت! أكملت جميع الدروس المتاحة، وستُضاف دروس جديدة قريباً.',
              style: textTheme.titleMedium?.copyWith(color: Colors.white),
            )
          else ...[
            if (next.isReview)
              Text(
                'مراجعة قبل الامتحان الشامل',
                key: const ValueKey('continue-review'),
                style: textTheme.titleSmall?.copyWith(color: Colors.white),
              ),
            Text(
              'الدرس ${next.number}: ${next.lesson.titleArabic}',
              style: textTheme.bodyMedium?.copyWith(color: Colors.white70),
            ),
            const SizedBox(height: 4),
            GermanText(
              next.lesson.titleGerman,
              style: textTheme.headlineSmall?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: next.levelProgress,
                minHeight: 8,
                color: AppColors.secondary,
                backgroundColor: Colors.white24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'أكملت ${next.completedInLevel} من ${next.totalInLevel} دروس',
              style: textTheme.bodySmall?.copyWith(color: Colors.white70),
            ),
            const SizedBox(height: 16),
            if (next.availableToday)
              _ActionButton(label: 'تابع', onPressed: onContinue)
            else
              Text(
                'أكملت درسين جديدين اليوم، وهو الحدّ اليومي. هذا الدرس يُفتح '
                'غداً؛ راجع كلماتك في «تعلّم» حتى ذلك الحين.',
                key: const ValueKey('continue-tomorrow'),
                style: textTheme.bodyMedium?.copyWith(color: Colors.white),
              ),
          ],
        ],
      ),
    );
  }
}

/// الزرّ الأبيض البارز في أسفل البطاقة.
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
          backgroundColor: Colors.white,
          foregroundColor: AppColors.primary,
          minimumSize: const Size.fromHeight(54),
          elevation: 3,
          shadowColor: Colors.black38,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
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

class _LevelBadge extends StatelessWidget {
  const _LevelBadge({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        code,
        // رمز المستوى لاتيني، فيُعرض من اليسار لليمين.
        textDirection: TextDirection.ltr,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
