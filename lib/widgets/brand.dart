import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'page_width.dart';

/// صور اللوغو، تتولّد من الملف الرسمي في `assets/Branding/`
/// (`tool/brand_assets_test.dart`).
abstract final class BrandAssets {
  /// اللوغو كامل بالإطار الأصفر.
  static const logo = 'assets/brand/logo.png';

  /// الشعار وحدو (القبعة والكتاب والفقاعة) على شفّاف: على الأسود برك.
  static const mark = 'assets/brand/mark.png';

  /// بلاصة الشعار داخل اللوغو، نسبة من عرضو (الأداة تتثبّت منها).
  static const markInLogo = Rect.fromLTRB(
    0.1650390625,
    0.13671875,
    0.8623046875,
    0.73046875,
  );
}

/// الشعار: القبعة والكتاب والبوّابة وفقاعة العلم. على خلفية سوداء برك.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, required this.width});

  final double width;

  static double get aspectRatio =>
      BrandAssets.markInLogo.width / BrandAssets.markInLogo.height;

  @override
  Widget build(BuildContext context) => Image.asset(
    BrandAssets.mark,
    width: width,
    height: width / aspectRatio,
    fit: BoxFit.fill,
    excludeFromSemantics: true,
    filterQuality: FilterQuality.medium,
  );
}

/// كتيبة «Deutsch Master» (بمسافة، كيف اسم التطبيق على الهاتف) وقدّامها
/// الشعار. على الأسود «Master» بالذهبي، وعلى الأبيض بالأحمر.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.size = 22, this.onDark = false})
    : withMark = true;

  /// الاسم وحدو على الأسود، تحت اللوغو الكبير.
  const BrandLogo.name({super.key, this.size = 22})
    : withMark = false,
      onDark = true;

  /// حجم خط الكتيبة؛ الشعار يتبعو.
  final double size;
  final bool onDark;
  final bool withMark;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontFamily: 'Tajawal',
      fontSize: size,
      fontWeight: FontWeight.w700,
      height: 1.1,
      letterSpacing: -0.3,
    );
    // يصغر وحدو كان البلاصة ما تكفّيش (شاشات صغيرة ولا خط كبير).
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Semantics(
        // وحدو: ما يندمجش مع التحيّة اللي بجنبو في قارئ الشاشة.
        container: true,
        label: 'Deutsch Master',
        excludeSemantics: true,
        child: Directionality(
          // الاسم لاتيني: من اليسار لليمين حتى في الواجهة العربية.
          textDirection: TextDirection.ltr,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (withMark) ...[
                if (onDark)
                  BrandMark(width: size * 2.1)
                else
                  // الشعار مرسوم للأسود: على الأبيض اللوغو بإطارو.
                  Image.asset(
                    BrandAssets.logo,
                    width: size * 2.1,
                    height: size * 2.1,
                    excludeFromSemantics: true,
                    filterQuality: FilterQuality.medium,
                  ),
                SizedBox(width: size * 0.45),
              ],
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Deutsch ',
                      style: style.copyWith(
                        color: onDark ? AppColors.white : AppColors.black,
                      ),
                    ),
                    TextSpan(
                      text: 'Master',
                      style: style.copyWith(
                        color: onDark ? AppColors.gold : AppColors.red,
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

/// «Lerne Deutsch» على الأسود، بين زوز خطوط صغار أحمر وذهبي.
class BrandSlogan extends StatelessWidget {
  const BrandSlogan({super.key, this.size = 18});

  static const text = 'Lerne Deutsch';

  final double size;

  @override
  Widget build(BuildContext context) {
    Widget dash(Color color) => Container(
      width: 22,
      height: 3,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
    );
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        textDirection: TextDirection.ltr,
        children: [
          dash(AppColors.red),
          const SizedBox(width: 10),
          Text(
            text,
            textDirection: TextDirection.ltr,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: size,
              fontWeight: FontWeight.w500,
              color: AppColors.onDark,
            ),
          ),
          const SizedBox(width: 10),
          dash(AppColors.gold),
        ],
      ),
    );
  }
}

/// موجة العلم (أحمر وذهبي على الأسود)، كيف في أسفل اللوغو. زخرفة برك: تطلع
/// في جهة النهاية، بعيد على بداية النص.
class FlagWave extends StatelessWidget {
  const FlagWave({super.key});

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return ExcludeSemantics(
      child: Transform.flip(
        flipX: rtl,
        child: const CustomPaint(size: Size.infinite, painter: _WavePainter()),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  const _WavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()..isAntiAlias = true;
    // من الأسفل لفوق: رمادي غامق، ومن بعد أحمر، ومن بعد ذهبي.
    for (final (start, top, color) in [
      (0.30, 0.0, AppColors.blackRaised),
      (0.42, 0.34, AppColors.red),
      (0.56, 0.68, AppColors.gold),
    ]) {
      canvas.drawPath(
        Path()
          ..moveTo(w * start, h)
          ..cubicTo(
            w * (start + 0.22),
            h,
            w * 0.80,
            h * (top + 0.42),
            w,
            h * top,
          )
          ..lineTo(w, h)
          ..close(),
        paint..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_WavePainter oldDelegate) => false;
}

/// لوحة سوداء بموجة العلم وزوايا مدوّرة من تحت: رأس التبويبات والترحيب.
class BrandPanel extends StatelessWidget {
  const BrandPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 16, 20, 34),
    this.waveHeight = 46,
    this.borderRadius = const BorderRadius.vertical(
      bottom: Radius.circular(AppRadius.hero),
    ),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double waveHeight;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: ColoredBox(
        color: AppColors.darkCard,
        child: Stack(
          children: [
            PositionedDirectional(
              start: 0,
              end: 0,
              bottom: 0,
              height: waveHeight,
              child: const FlagWave(),
            ),
            Padding(
              padding: padding.add(
                EdgeInsets.symmetric(horizontal: PageWidth.side(context)),
              ),
              child: DefaultTextStyle.merge(
                style: const TextStyle(color: AppColors.onDark),
                child: SizedBox(width: double.infinity, child: child),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
