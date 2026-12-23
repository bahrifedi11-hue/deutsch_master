import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show kReleaseMode;

import '../firebase_options.dart';

/// مشروع Firebase متاع النسخة هذي، ولا null كان ما فماش: وقتها ما تظهر حتى
/// حاجة على الحسابات والتطبيق يخدم كيف العادة.
///
/// القيم موش أسرار (تتشاف في كل APK)؛ الحماية بقواعد الأمان وبصمات SHA.
/// الإعدادات في Dart برك: بلا `google-services.json` وبلا plugin متاع Gradle،
/// باش النسخة تختار مشروعها هنا.
class FirebaseConfig {
  const FirebaseConfig({required this.options, required this.googleClientId});

  final FirebaseOptions options;

  /// الـ OAuth client متاع النوع «Web» في المشروع: يلزم للدخول بـ Google في
  /// Android (`serverClientId`).
  final String googleClientId;

  /// نسخة release بلا حسابات حتى يتعمل مشروع الإنتاج: الطلبة ما يدخلوش
  /// لمشروع التجربة.
  static FirebaseConfig? get current => kReleaseMode ? null : _dev;

  /// `deutsch-master-dev`: التجربة.
  static final _dev = FirebaseConfig(
    options: DefaultFirebaseOptions.currentPlatform,
    googleClientId: '713550954707-7q7dcti26m43qp76p7g6thlvon34j5uo.apps.googleusercontent.com',
  );
}
