import 'package:flutter/services.dart';

const _channel = MethodChannel('deutsch_master/share');

/// يفتح نافذة الإرسال متاع الهاتف بـ[text] (`MainActivity.kt`). false كان
/// المنصّة ما عندهاش كود أصلي (iOS توّا): الشاشة تنسخ النص بلاصتها.
Future<bool> shareText(String text) async {
  try {
    await _channel.invokeMethod<void>('text', text);
    return true;
  } on MissingPluginException {
    return false;
  } on PlatformException {
    return false;
  }
}
