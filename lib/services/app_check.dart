import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart';

/// يثبّت للخادم اللي الطلب جاي من التطبيق: الدوال في `functions/` ترفض كل
/// طلب بلاه (`enforceAppCheck`). يتشغّل كان مع `AppFeatures.ai`، بعد
/// `Firebase.initializeApp`.
///
/// Play Integrity في release. في debug، Firebase يكتب مفتاح التجربة في
/// logcat ويلزمو يتسجّل في Console (`functions/README.md`): ما يتكتبش في
/// الكود. ما يستعملش الشبكة، وكان ما خدمش الباقي يكمّل عادي.
Future<void> startAppCheck() async {
  try {
    await FirebaseAppCheck.instance.activate(
      providerAndroid: kReleaseMode
          ? const AndroidPlayIntegrityProvider()
          : const AndroidDebugProvider(),
      providerApple: kReleaseMode
          ? const AppleDeviceCheckProvider()
          : const AppleDebugProvider(),
    );
  } on Object catch (e) {
    debugPrint('App Check: $e');
  }
}
