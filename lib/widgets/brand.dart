import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';

/// لوغو «Deutsch Master» مرسوم بالكود: القبعة، والكتيبة «Deutsch» بالأسود
/// و«Master» بالأحمر (بمسافة، كيف اسم التطبيق على الهاتف)، وتحتها خط ذهبي.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.size = 22, this.onDark = false});

  /// حجم الخط متاع الكتيبة؛ القبعة والخط الذهبي يتبعوه.
  final double size;

  /// على خلفية سوداء: «Deutsch» بالأبيض و«Master» بالذهبي.
  final bool onDark;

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
        label: 'Deutsch Master',
        excludeSemantics: true,
        child: Directionality(
          // الاسم لاتيني: من اليسار لليمين حتى في الواجهة العربية.
          textDirection: TextDirection.ltr,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomPaint(
                size: Size(size * 1.7, size * 1.4),
                painter: const _CapPainter(),
              ),
              SizedBox(width: size * 0.3),
              IntrinsicWidth(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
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
                    CustomPaint(
                      size: Size(0, size * 0.32),
                      painter: const _UnderlinePainter(),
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

/// قبعة التخرّج: لوح أسود، وتحتو جسم بالأحمر والذهبي، وشرّابة ذهبية.
class _CapPainter extends CustomPainter {
  const _CapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final fill = Paint()..isAntiAlias = true;

    // الجسم تحت اللوح: نصّو الفوقاني أحمر والتحتاني ذهبي.
    final body = Path()
      ..moveTo(w * 0.24, h * 0.42)
      ..lineTo(w * 0.76, h * 0.42)
      ..lineTo(w * 0.74, h * 0.86)
      ..quadraticBezierTo(w * 0.5, h * 1.0, w * 0.26, h * 0.86)
      ..close();
    canvas.save();
    canvas.clipPath(body);
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h * 0.68),
      fill..color = AppColors.red,
    );
    canvas.drawRect(
      Rect.fromLTWH(0, h * 0.68, w, h),
      fill..color = AppColors.gold,
    );
    canvas.restore();

    // اللوح.
    final board = Path()
      ..moveTo(w * 0.5, 0)
      ..lineTo(w, h * 0.27)
      ..lineTo(w * 0.5, h * 0.54)
      ..lineTo(0, h * 0.27)
      ..close();
    canvas.drawPath(board, fill..color = AppColors.black);

    // الشرّابة.
    final cord = Paint()
      ..color = AppColors.gold
      ..strokeWidth = math.max(1.2, w * 0.045)
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(w * 0.5, h * 0.27),
      Offset(w * 0.86, h * 0.36),
      cord,
    );
    canvas.drawLine(
      Offset(w * 0.86, h * 0.36),
      Offset(w * 0.86, h * 0.66),
      cord,
    );
    canvas.drawCircle(
      Offset(w * 0.86, h * 0.72),
      w * 0.06,
      fill..color = AppColors.gold,
    );
  }

  @override
  bool shouldRepaint(_CapPainter oldDelegate) => false;
}

/// الخط الذهبي تحت الكتيبة: منحني شوية ويرقّ في الطرفين.
class _UnderlinePainter extends CustomPainter {
  const _UnderlinePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w * 0.04, h * 0.75)
      ..quadraticBezierTo(w * 0.5, h * 0.05, w * 0.96, h * 0.45)
      ..quadraticBezierTo(w * 0.5, h * 0.45, w * 0.04, h * 0.75)
      ..close();
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.gold
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(_UnderlinePainter oldDelegate) => false;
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
              padding: padding,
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
