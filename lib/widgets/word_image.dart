import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../data/word_images.dart';
import '../models/word.dart';

/// صورة الكلمة: إيموجي من Microsoft Fluent Emoji (الستيل Flat، ترخيص MIT)،
/// مضمّنة في التطبيق (تخدم من غير إنترنت). برك للكلمات اللي صورتها تورّي
/// المعنى من غير شرح ([wordImages])؛ البقية تقعد بجملة المثال.
class WordImage extends StatelessWidget {
  const WordImage({super.key, required this.word, this.height = 96});

  final Word word;
  final double height;

  /// مسار الصورة، ولا null كان الكلمة ما عندهاش.
  static String? assetFor(Word word) {
    final name = wordImages[word.key];
    return name == null ? null : 'assets/word_images/$name.svg';
  }

  /// الكلمة عندها صورة.
  static bool isPicturable(Word word) => assetFor(word) != null;

  @override
  Widget build(BuildContext context) {
    final asset = assetFor(word);
    if (asset == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Center(
        child: SvgPicture.asset(
          asset,
          key: ValueKey('word-image-${word.key}'),
          height: height,
          width: height,
          semanticsLabel: word.meaning,
        ),
      ),
    );
  }
}
