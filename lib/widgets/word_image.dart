import 'package:material_ui/material_ui.dart';

import '../models/word.dart';
import '../theme/app_colors.dart';

/// بلاصة صورة الكلمة. الصور تجي من بعد من السيرفر: [urlFor] يرجّع رابط
/// الصورة ولا null، وتوّا ما فماش حتى صورة. الصورة تتعرض كان موجودة برك،
/// وللأسماء برك (الكلمات اللي تتصوّر)؛ البقية تقعد بجملة المثال.
class WordImage extends StatelessWidget {
  const WordImage({super.key, required this.word, this.height = 120});

  final Word word;
  final double height;

  /// يتبدّل كي تتزاد الصور (من السيرفر) ولا في التستات.
  static String? Function(Word word) urlFor = (_) => null;

  /// الكلمة تنجم يكون عندها صورة.
  static bool isPicturable(Word word) => word.isNoun;

  @override
  Widget build(BuildContext context) {
    final url = isPicturable(word) ? urlFor(word) : null;
    if (url == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: ColoredBox(
          color: AppColors.primarySoft,
          child: Image.network(
            url,
            key: ValueKey('word-image-${word.key}'),
            height: height,
            fit: BoxFit.cover,
            semanticLabel: word.arabic,
            // صورة ما تحمّلتش (ما فماش إنترنت مثلاً): ما نورّيو شي.
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
