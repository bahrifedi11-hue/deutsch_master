import 'package:material_ui/material_ui.dart';

import '../../services/ai_backend.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';

/// غلطة وحدة: الغالط مشطوب، الصحيح، والقاعدة.
class AiErrorCard extends StatelessWidget {
  const AiErrorCard({super.key, required this.error});

  final AiError error;

  @override
  Widget build(BuildContext context) {
    final e = error;
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GermanText.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: e.wrong,
                  style: const TextStyle(
                    color: AppColors.wrong,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const TextSpan(text: ' → '),
                TextSpan(
                  text: e.right,
                  style: const TextStyle(color: AppColors.correct),
                ),
              ],
            ),
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(e.explanation, style: textTheme.bodyMedium),
        ],
      ),
    );
  }
}

/// جملة الطالب، والأغلاط بالأحمر في بلاصتها.
class AiMarkedText extends StatelessWidget {
  const AiMarkedText({
    super.key,
    required this.sentence,
    required this.errors,
    this.style,
  });

  final String sentence;
  final List<AiError> errors;

  /// بلاها: خط الجملة الوحدة (`titleMedium`).
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];
    var at = 0;
    final placed = [
      for (final e in errors)
        if (e.start >= 0 && e.start + e.wrong.length <= sentence.length) e,
    ]..sort((a, b) => a.start.compareTo(b.start));
    for (final e in placed) {
      if (e.start < at) continue;
      spans
        ..add(TextSpan(text: sentence.substring(at, e.start)))
        ..add(
          TextSpan(
            text: e.wrong,
            style: const TextStyle(
              color: AppColors.wrong,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.wrong,
            ),
          ),
        );
      at = e.start + e.wrong.length;
    }
    spans.add(TextSpan(text: sentence.substring(at)));
    return GermanText.rich(
      TextSpan(children: spans),
      style: style ?? Theme.of(context).textTheme.titleMedium,
    );
  }
}
