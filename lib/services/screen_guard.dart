import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// يمنع تصوير الشاشة وتسجيلها في الدروس والاختبارات والامتحانات.
///
/// على Android: `FLAG_SECURE` (الصورة والتسجيل يطلعو أسود). على iOS ما نجموش
/// نمنعو الصورة، أما كي يتسجّل الشاشة (`isCaptured`) نغطّيوها. الكود الأصلي في
/// `MainActivity.kt` و`AppDelegate.swift`.
///
/// الشاشات تتراكب (درس ← اختبار)، فنحسبو قدّاش شاشة طالبة الحماية:
/// تتنحّى كي تتسكّر آخر وحدة.
///
/// الحماية تخدم في نسخة release برك ([enabled])؛ في debug وprofile نخلّيو
/// الـ screenshots باش نجرّبو. العدّ يتحسب في الحالتين.
abstract final class ScreenGuard {
  static const channel = MethodChannel('deutsch_master/screen_guard');

  /// كان `false` ما نبعثو حتى نداء للكود الأصلي. التستات تبدّلو.
  static bool enabled = kReleaseMode;

  static int _holders = 0;

  /// قدّاش شاشة مفتوحة طالبة الحماية توّا.
  static int get holders => _holders;

  static bool get isActive => _holders > 0;

  static Future<void> acquire() async {
    _holders++;
    if (_holders == 1) await _call('enable');
  }

  static Future<void> release() async {
    if (_holders == 0) return;
    _holders--;
    if (_holders == 0) await _call('disable');
  }

  static Future<void> _call(String method) async {
    if (!enabled) return;
    try {
      await channel.invokeMethod<void>(method);
    } on MissingPluginException {
      // التستات والمنصّات من غير كود أصلي.
    } on PlatformException {
      // ما نوقفوش الدرس على خاطر الحماية فشلت.
    }
  }
}

/// يحمي الشاشة ما دام [child] معروض.
class SecureScreen extends StatefulWidget {
  const SecureScreen({super.key, required this.child});

  final Widget child;

  @override
  State<SecureScreen> createState() => _SecureScreenState();
}

class _SecureScreenState extends State<SecureScreen> {
  @override
  void initState() {
    super.initState();
    ScreenGuard.acquire();
  }

  @override
  void dispose() {
    ScreenGuard.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
