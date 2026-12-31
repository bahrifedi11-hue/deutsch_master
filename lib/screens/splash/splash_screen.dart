import 'dart:async';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../services/intro_video.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/brand.dart';
import 'journey_intro.dart';

enum SplashMode {
  /// أوّل فتحة، وبعد كل تحديث كبير، و«شاهد المقدّمة». كي الفيديو ما يخدمش:
  /// الرحلة كاملة ([JourneyIntro]) ومن بعد اللوغو.
  full(SplashScreen.fullDuration),

  /// الفتحات الجاية. كي الفيديو ما يخدمش: اللوغو يتحرّك شوية.
  short(SplashScreen.shortDuration),

  /// مطفية من «حسابي»: التطبيق في الحين.
  off(Duration.zero);

  const SplashMode(this.duration);

  /// الوقت الكل بلا فيديو، بالتلاشي في الآخر.
  final Duration duration;
}

/// شاشة البداية المتحرّكة: تكمّل صورة النظام (نفس الشعار، نفس الحجم
/// والبلاصة على الأسود)، ومن بعد الفيديو ([IntroVideo]) في **كل فتحة**، ومن
/// بعد التطبيق في الحين. كي الفيديو ما يخدمش: اللوغو كامل و«Deutsch Master»
/// و«Lerne Deutsch» بوقت ثابت. ما تستنّى شبكة، و«تخطَّ» ديما، حتى والفيديو
/// يتحمّل.
///
/// كي الطالب منقّص الحركة في هاتفو: اللوغو واقف، ووقت أقصر.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required Widget this.child,
    this.mode = SplashMode.short,
    this.onFinished,
  });

  /// «شاهد المقدّمة»: كاملة وبصوت الفيديو، حتى كي الحركة منقّصة (الطالب
  /// طلبها)، ومن بعد [onFinished] يسكّر الصفحة.
  const SplashScreen.replay({super.key, required this.onFinished})
    : child = null,
      mode = SplashMode.full;

  static Future<void> openReplay(BuildContext context) =>
      Navigator.of(context).push(
        PageRouteBuilder<void>(
          transitionDuration: AppMotion.normal,
          reverseTransitionDuration: AppMotion.normal,
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
          pageBuilder: (context, _, _) => SplashScreen.replay(
            onFinished: () {
              // زرّ الرجوع سكّرها قبل: ما نسكّروش الصفحة اللي تحتها.
              if (ModalRoute.of(context)?.isCurrent ?? false) {
                Navigator.of(context).pop();
              }
            },
          ),
        ),
      );

  /// يتعوّض في التستات.
  static Future<IntroVideo?> Function() loadVideo = IntroVideo.load;

  /// يتقرا مرّة وحدة، كي تتحلّ الشاشة.
  final SplashMode mode;

  /// كي توفى (ولا يتخطّاها الطالب).
  final VoidCallback? onFinished;

  /// التطبيق: يتبنى كي توفى الحركة، ويظهر تحت الشاشة وهي تتلاشى.
  /// null في [SplashScreen.replay].
  final Widget? child;

  /// عرض اللوغو (dp)، كيف في صور النظام (`tool/brand_assets_test.dart`).
  static const logoSize = 220.0;

  static const fullDuration = Duration(milliseconds: 5000);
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
    // «شاهد المقدّمة» في هاتف منقّص الحركة: بلا هذا Flutter يعدّيها في لمحة.
    animationBehavior: AnimationBehavior.preserve,
  );
  final _skipped = Completer<void>();
  IntroVideo? _video;
  bool _loading = false;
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
    _reduced = widget.child != null && MediaQuery.disableAnimationsOf(context);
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
    if (!reduced) {
      // الشعار في بلاصتو كيف في صورة النظام، و«تخطَّ» يخدم من توّا.
      setState(() => _loading = true);
      await Future.any([_loadVideo(), _skipped.future]);
      if (!mounted) return;
      setState(() => _loading = false);
    }
    if (_video case final video? when !_skipped.isCompleted) {
      try {
        await Future.any([
          video.play(sound: widget.child == null),
          _skipped.future,
        ]);
      } on Object catch (error) {
        // الفيديو تعطّل: الرحلة بلاصتو، موش شاشة فارغة.
        debugPrint('Intro video: $error');
        if (!mounted) return;
        setState(() => _video = null);
        unawaited(video.dispose());
      }
    }
    if (!mounted) return;
    if (_video != null || _skipped.isCompleted) {
      // توفى ولا تخطّاه.
    } else if (reduced) {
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
    if (widget.child == null) return;
    _exit.duration = reduced ? Duration.zero : AppMotion.normal;
    // التطبيق يتبنى تحت قبل ما تبدا تتلاشى.
    setState(() => _building = true);
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _exit.forward().orCancel.catchError((_) {});
    if (mounted) setState(() => _done = true);
  }

  Future<void> _loadVideo() async {
    final video = await SplashScreen.loadVideo();
    // تخطّاه وهو يتحمّل: ما عادش يلزم.
    if (mounted && !_skipped.isCompleted) {
      _video = video;
    } else {
      await video?.dispose();
    }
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
    unawaited(_video?.dispose());
    super.dispose();
  }

  Animation<double> _part(double from, double to) => CurvedAnimation(
    parent: _intro,
    curve: Interval(from, to, curve: AppMotion.curve),
  );

  late final _view = _mode == SplashMode.full && !_reduced
      ? _SplashView(
          journey: _intro,
          mark: ReverseAnimation(JourneyIntro.part(_intro, 0, 0.07)),
          frame: JourneyIntro.part(_intro, JourneyIntro.logoFrom, 0.83),
          name: JourneyIntro.part(_intro, 0.76, 0.88),
          slogan: JourneyIntro.part(_intro, 0.8, 0.91),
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
          KeyedSubtree(key: const ValueKey('app'), child: widget.child!),
        if (!_done)
          FadeTransition(
            opacity: ReverseAnimation(_exit),
            child: switch (_video) {
              final video? when !_loading => _SplashFrame(
                onSkip: _skip,
                children: [Positioned.fill(child: _VideoView(video))],
              ),
              _ when _loading => _SplashFrame(
                onSkip: _skip,
                children: [
                  SizedBox.square(
                    dimension: SplashScreen.logoSize,
                    child: _SplashView._mark(),
                  ),
                ],
              ),
              _ => _view,
            },
          ),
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

  Widget get _logoImage => Image.asset(
    BrandAssets.logo,
    excludeFromSemantics: true,
    filterQuality: FilterQuality.medium,
  );

  @override
  Widget build(BuildContext context) => _SplashFrame(
    onSkip: onSkip,
    children: switch (journey) {
      final journey? => _full(journey),
      null => _short,
    },
  );

  /// الرحلة، ومن بعد اللوغو والاسم و«Lerne Deutsch» على عرض الشاشة.
  List<Widget> _full(Animation<double> journey) => [
    Positioned.fill(child: JourneyIntro(animation: journey)),
    FadeTransition(
      opacity: mark,
      child: SizedBox.square(dimension: _logo, child: _mark()),
    ),
    Positioned.fill(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final logo = min(
                constraints.maxWidth,
                constraints.maxHeight * 0.55,
              );
              // الحجم من الشاشة، موش من خط الهاتف.
              return MediaQuery.withNoTextScaling(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FadeTransition(
                      opacity: frame,
                      child: ScaleTransition(
                        scale: Tween(begin: 0.8, end: 1.0).animate(frame),
                        child: SizedBox.square(
                          dimension: logo,
                          child: _logoImage,
                        ),
                      ),
                    ),
                    SizedBox(height: logo * 0.05),
                    _rise(name, BrandLogo.name(size: logo * 0.145)),
                    SizedBox(height: logo * 0.03),
                    _rise(slogan, BrandSlogan(size: logo * 0.075)),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    ),
  ];

  List<Widget> get _short => [
    ScaleTransition(
      scale: Tween(begin: 1.0, end: 1.04).animate(frame),
      child: SizedBox.square(
        dimension: _logo,
        child: Stack(
          fit: StackFit.expand,
          children: [
            FadeTransition(opacity: mark, child: _mark()),
            FadeTransition(opacity: frame, child: _logoImage),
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
  ];
}

/// الفيديو كامل، بلا قصّ في حتى شاشة، والباقي أسود. سطر «تخطَّ» محجوز
/// فوقو، باش الزرّ ما يغطّي حتى حاجة منو مهما كان حجمو.
class _VideoView extends StatelessWidget {
  const _VideoView(this.video);

  final IntroVideo video;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Column(
      children: [
        // نفس ارتفاع الزرّ (يكبر مع الخط)، بلا ما يبان.
        ExcludeSemantics(
          child: Visibility.maintain(
            visible: false,
            child: _SkipButton(onPressed: () {}),
          ),
        ),
        Expanded(
          child: Center(
            child: FittedBox(
              child: SizedBox.fromSize(size: video.size, child: video.build()),
            ),
          ),
        ),
      ],
    ),
  );
}

class _SkipButton extends StatelessWidget {
  const _SkipButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(8),
    child: TextButton(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.onDark,
        minimumSize: const Size(64, 48),
      ),
      onPressed: onPressed,
      child: Text(context.l10n.introSkip),
    ),
  );
}

/// الخلفية السوداء وزرّ «تخطَّ»، مشتركين بين الرحلة والفيديو.
class _SplashFrame extends StatelessWidget {
  const _SplashFrame({required this.children, required this.onSkip});

  final List<Widget> children;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: AppColors.transparent,
        systemNavigationBarColor: AppColors.black,
        // بلا شريط رمادي تحت أزرار النظام: المشهد يوصل لآخر الشاشة.
        systemNavigationBarContrastEnforced: false,
      ),
      child: Material(
        key: const ValueKey('splash'),
        color: AppColors.black,
        child: Stack(
          alignment: Alignment.center,
          children: [
            ...children,
            PositionedDirectional(
              top: 0,
              end: 0,
              child: SafeArea(
                child: _SkipButton(
                  key: const ValueKey('intro-skip'),
                  onPressed: onSkip,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
