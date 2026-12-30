import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:video_player/video_player.dart';

/// فيديو المقدّمة، كان موجود: يعوّض الرحلة المرسومة بالكود.
abstract interface class IntroVideo {
  /// يتحطّ الملف هنا برك (المجلّد مسجّل في `pubspec.yaml`): بلا تبديل كود.
  static const asset = 'assets/Branding/intro.mp4';

  /// التجهيز ما يعطّلش فتح التطبيق: بعد هذا الوقت، الرحلة.
  static const loadLimit = Duration(seconds: 2);

  /// فيديو أطول يتقصّ: الطالب يدخل للتطبيق في كل الحالات.
  static const maxLength = Duration(seconds: 12);

  /// الفيديو جاهز، ولا null كان ما فماش ملف ولا الهاتف ما نجّمش يقراه.
  static Future<IntroVideo?> load() async {
    VideoPlayerController? controller;
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      if (!manifest.listAssets().contains(asset)) return null;
      controller = VideoPlayerController.asset(
        asset,
        // موسيقى الطالب ما توقفش.
        videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
      );
      await controller.initialize().timeout(loadLimit);
      if (controller.value.size.isEmpty) throw StateError('no picture');
      return _AssetVideo(controller);
    } catch (error) {
      debugPrint('Intro video: $error');
      unawaited(controller?.dispose().catchError((_) {}));
      return null;
    }
  }

  /// يعبّي الشاشة الكل.
  Widget build();

  /// يشغّلو من الأوّل، ويكمل كي يوفى. يرمي كان تعطّل: الرحلة تاخذ
  /// بلاصتو. [sound] مطفي عند فتح التطبيق.
  Future<void> play({required bool sound});

  Future<void> dispose();
}

class _AssetVideo implements IntroVideo {
  _AssetVideo(this._controller);

  final VideoPlayerController _controller;
  final _ended = Completer<void>();

  void _watch() {
    final value = _controller.value;
    if (_ended.isCompleted) return;
    if (value.hasError) {
      _ended.completeError(StateError('${value.errorDescription}'));
    } else if (value.isCompleted) {
      _ended.complete();
    }
  }

  @override
  Widget build() => FittedBox(
    fit: BoxFit.cover,
    clipBehavior: Clip.hardEdge,
    child: SizedBox.fromSize(
      size: _controller.value.size,
      child: VideoPlayer(_controller),
    ),
  );

  @override
  Future<void> play({required bool sound}) async {
    _controller.addListener(_watch);
    await _controller.setVolume(sound ? 1 : 0);
    await _controller.play();
    // ثانية زيادة على طولو: فيديو تعطّل ما يحبسش الطالب.
    final length = _controller.value.duration + const Duration(seconds: 1);
    await _ended.future.timeout(
      length < IntroVideo.maxLength ? length : IntroVideo.maxLength,
      onTimeout: () {},
    );
  }

  @override
  Future<void> dispose() {
    _controller.removeListener(_watch);
    return _controller.dispose();
  }
}
