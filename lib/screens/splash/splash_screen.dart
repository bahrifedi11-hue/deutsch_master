import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/brand.dart';
import 'journey_intro.dart';

enum SplashMode {
  /// أوّل فتحة: الرحلة ([JourneyIntro]) ومن بعد اللوغو.
  full(SplashScreen.fullDuration),

  /// الفتحات الجاية: اللوغو يتحرّك شوية.
  short(SplashScreen.shortDuration),

  /// مطفية من «حسابي»: التطبيق في الحين.
  off(Duration.zero);

  const SplashMode(this.duration);

  /// الوقت الكل، بالتلاشي في الآخر.
  final Duration duration;
}

/// شاشة البداية المتحرّكة: تكمّل صورة النظام (نفس الشعار، نفس الحجم
/// والبلاصة على الأسود)، ومن بعد اللوغو كامل و«Deutsch Master» و«Lerne
/// Deutsch». وقت ثابت: ما تستنّى لا شبكة ولا تحميل، و«تخطَّ» ديما.
///
/// كي الطالب منقّص الحركة في هاتفو: اللوغو واقف، ووقت أقصر.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.child,
    this.mode = SplashMode.short,
    this.onFinished,
  });

  /// يتقرا مرّة وحدة، كي تتحلّ الشاشة.
  final SplashMode mode;

  /// كي توفى (ولا يتخطّاها الطالب).
  final VoidCallback? onFinished;

  /// التطبيق: يتبنى كي توفى الحركة، ويظهر تحت الشاشة وهي تتلاشى.
  final Widget child;

  /// عرض اللوغو (dp)، كيف في صور النظام (`tool/brand_assets_test.dart`).
  static const logoSize = 220.0;

  static const fullDuration = Duration(milliseconds: 3000);
  static const shortDuration = Duration(milliseconds: 1000);
  static const reducedDuration = Duration(milliseconds: 700);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final _mode = widget.mode;
  late final _intro = AnimationController(
    vsync: this,
    duration: _mode.duration - AppMotion.normal,
  );
  final _skipped = Completer<void>();
  bool _reduced = false;
  late final _exit = AnimationController(vsync: this);
  bool _started = false;
  late bool _done = _mode == SplashMode.off;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (_done) return;
    _reduced = MediaQuery.disableAnimationsOf(context);
    unawaited(_run(reduced: _reduced));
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
      await Future.any([
        Future<void>.delayed(SplashScreen.reducedDuration),
        _skipped.future,
      ]);
    } else {
      // «تخطَّ» توقّف الحركة، فهذا يكمل في الحين.
      await _intro.forward().orCancel.catchError((_) {});
    }
    if (!mounted) return;
    widget.onFinished?.call();
    _exit.duration = reduced ? Duration.zero : AppMotion.normal;
    // التطبيق يتبنى تحت قبل ما تبدا تتلاشى.
    setState(() => _building = true);
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _exit.forward().orCancel.catchError((_) {});
    if (mounted) setState(() => _done = true);
  }

  late bool _building = _mode == SplashMode.off;

  void _skip() {
    if (_skipped.isCompleted) return;
    _skipped.complete();
    _intro.stop();
  }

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

  late final _view = _mode == SplashMode.full && !_reduced
      ? _SplashView(
          journey: _intro,
          mark: ReverseAnimation(_part(0, 0.07)),
          frame: _part(JourneyIntro.logoFrom, 0.78),
          name: _part(0.70, 0.82),
          slogan: _part(0.74, 0.86),
          onSkip: _skip,
        )
      : _SplashView(
          mark: kAlwaysCompleteAnimation,
          frame: _part(0, 0.5),
          name: _part(0.15, 0.55),
          slogan: _part(0.3, 0.7),
          onSkip: _skip,
        );

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (_building)
          KeyedSubtree(key: const ValueKey('app'), child: widget.child),
        if (!_done)
          FadeTransition(opacity: ReverseAnimation(_exit), child: _view),
      ],
    );
  }
}

class _SplashView extends StatelessWidget {
  const _SplashView({
    this.journey,
    required this.mark,
    required this.frame,
    required this.name,
    required this.slogan,
    required this.onSkip,
  });

  /// رحلة أوّل فتحة، ولا null.
  final Animation<double>? journey;

  /// شعار صورة النظام: يتلاشى قبل الرحلة، ويقعد تحت اللوغو من غيرها.
  final Animation<double> mark;

  final Animation<double> frame;
  final Animation<double> name;
  final Animation<double> slogan;
  final VoidCallback onSkip;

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
            if (journey case final journey?)
              Positioned.fill(
                child: SafeArea(child: JourneyIntro(animation: journey)),
              ),
            ScaleTransition(
              scale: Tween(
                begin: journey == null ? 1.0 : 0.85,
                end: 1.04,
              ).animate(frame),
              child: SizedBox.square(
                dimension: _logo,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    FadeTransition(opacity: mark, child: _mark()),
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
            PositionedDirectional(
              top: 0,
              end: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: TextButton(
                    key: const ValueKey('intro-skip'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.onDark,
                      minimumSize: const Size(64, 48),
                    ),
                    onPressed: onSkip,
                    child: Text(context.l10n.introSkip),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
