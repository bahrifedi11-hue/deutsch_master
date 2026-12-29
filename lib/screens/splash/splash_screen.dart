import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/brand.dart';

/// شاشة البداية المتحرّكة: تكمّل صورة النظام (نفس الشعار، نفس الحجم
/// والبلاصة على الأسود)، يظهر حولو اللوغو كامل، ومن بعد «Deutsch Master»
/// و«Lerne Deutsch». وقت ثابت: ما تستنّى لا شبكة ولا تحميل.
///
/// كي الطالب منقّص الحركة في هاتفو: نفس الشاشة واقفة، ووقت أقصر.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.child});

  /// التطبيق: يتبنى كي توفى الحركة، ويظهر تحت الشاشة وهي تتلاشى.
  final Widget child;

  /// عرض اللوغو (dp)، كيف في صور النظام (`tool/brand_assets_test.dart`).
  static const logoSize = 220.0;

  static const duration = Duration(milliseconds: 1500);
  static const reducedDuration = Duration(milliseconds: 700);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final _intro = AnimationController(
    vsync: this,
    duration: SplashScreen.duration,
  );
  late final _exit = AnimationController(vsync: this);
  bool _started = false;
  bool _done = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    unawaited(_run(reduced: MediaQuery.disableAnimationsOf(context)));
  }

  Future<void> _run({required bool reduced}) async {
    // صورة النظام تقعد حتى يتحمّل اللوغو: بلا ومضة سوداء.
    final binding = WidgetsBinding.instance..deferFirstFrame();
    try {
      await Future.wait([
        precacheImage(const AssetImage(BrandAssets.logo), context),
        precacheImage(const AssetImage(BrandAssets.mark), context),
      ]);
    } finally {
      binding.allowFirstFrame();
    }
    if (!mounted) return;
    if (reduced) {
      _intro.value = 1;
      await Future<void>.delayed(SplashScreen.reducedDuration);
    } else {
      await _intro.forward().orCancel.catchError((_) {});
    }
    if (!mounted) return;
    _exit.duration = reduced ? Duration.zero : AppMotion.normal;
    // التطبيق يتبنى تحت قبل ما تبدا تتلاشى.
    setState(() => _building = true);
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _exit.forward().orCancel.catchError((_) {});
    if (mounted) setState(() => _done = true);
  }

  bool _building = false;

  @override
  void dispose() {
    _intro.dispose();
    _exit.dispose();
    super.dispose();
  }

  Animation<double> _part(double from, double to) => CurvedAnimation(
    parent: _intro,
    curve: Interval(from, to, curve: AppMotion.curve),
  );

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (_building)
          KeyedSubtree(key: const ValueKey('app'), child: widget.child),
        if (!_done)
          FadeTransition(
            opacity: ReverseAnimation(_exit),
            child: _SplashView(
              frame: _part(0.05, 0.45),
              name: _part(0.35, 0.65),
              slogan: _part(0.5, 0.8),
            ),
          ),
      ],
    );
  }
}

class _SplashView extends StatelessWidget {
  const _SplashView({
    required this.frame,
    required this.name,
    required this.slogan,
  });

  final Animation<double> frame;
  final Animation<double> name;
  final Animation<double> slogan;

  static const _logo = SplashScreen.logoSize;

  /// الشعار في بلاصتو داخل اللوغو، كيف في صورة النظام.
  static Widget _mark() {
    const rect = BrandAssets.markInLogo;
    return Stack(
      children: [
        Positioned(
          left: rect.left * _logo,
          top: rect.top * _logo,
          child: BrandMark(width: rect.width * _logo),
        ),
      ],
    );
  }

  Widget _rise(Animation<double> animation, Widget child) => FadeTransition(
    opacity: animation,
    child: SlideTransition(
      position: Tween(
        begin: const Offset(0, 0.5),
        end: Offset.zero,
      ).animate(animation),
      child: child,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: AppColors.transparent,
        systemNavigationBarColor: AppColors.black,
      ),
      child: Material(
        key: const ValueKey('splash'),
        color: AppColors.black,
        child: Stack(
          alignment: Alignment.center,
          children: [
            ScaleTransition(
              scale: Tween(begin: 1.0, end: 1.04).animate(frame),
              child: SizedBox.square(
                dimension: _logo,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _mark(),
                    FadeTransition(
                      opacity: frame,
                      child: Image.asset(
                        BrandAssets.logo,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // النص تحت اللوغو، واللوغو يقعد في وسط الشاشة كيف صورة النظام.
            Padding(
              padding: const EdgeInsets.only(top: _logo + 170),
              child: MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.3,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _rise(name, const BrandLogo.name(size: 34)),
                    const SizedBox(height: 6),
                    _rise(slogan, const BrandSlogan()),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
