import 'dart:convert';

import 'package:flutter/services.dart';

/// بصمة ثابتة للنص المصدر (FNV-1a على 32 بت، 8 حروف hex). الترجمة تحفظ
/// بصمة النص العربي اللي تترجم منو: كان النص تبدّل من بعد، الترجمة
/// تولّي قديمة وما تتستعملش حتى تتراجع.
String sourceHash(String text) {
  var hash = 0x811c9dc5;
  for (final unit in utf8.encode(text)) {
    hash ^= unit;
    hash = (hash * 0x01000193) & 0xffffffff;
  }
  return hash.toRadixString(16).padLeft(8, '0');
}

/// نص مترجم وبصمة المصدر متاعو.
class TranslatedText {
  const TranslatedText(this.text, this.sourceHash);

  final String text;
  final String sourceHash;

  Map<String, String> toJson() => {'text': text, 'source': sourceHash};
}

/// ترجمة المحتوى للغة وحدة: المفتاح (شوف `ContentWalker`) ← النص.
///
/// الملفات في `assets/content/<lang>/<file>.json`، بنفس أسماء ملفات
/// `build/content/ar/` (ملف لكل درس، لكل امتحان، والنصوص والمستويات):
///
/// ```json
/// {"a0-01-alphabet/title": {"text": "L’alphabet", "source": "1f3a9c07"}}
/// ```
///
/// `source` = [sourceHash] متاع النص العربي وقت الترجمة.
class ContentTranslations {
  const ContentTranslations(this.entries);

  static const empty = ContentTranslations({});

  final Map<String, TranslatedText> entries;

  bool get isEmpty => entries.isEmpty;

  /// ترجمة [source] تحت [key]، ولا null كان ناقصة ولا قديمة.
  String? lookup(String key, String source) {
    final e = entries[key];
    if (e == null || e.text.isEmpty) return null;
    return e.sourceHash == sourceHash(source) ? e.text : null;
  }

  /// يقرا ملفات JSON (محتوى كل ملف). مفتاح في زوز ملفات: غلطة.
  factory ContentTranslations.parse(Iterable<String> files) {
    final entries = <String, TranslatedText>{};
    for (final file in files) {
      final map = jsonDecode(file) as Map<String, Object?>;
      map.forEach((key, value) {
        final v = (value! as Map).cast<String, Object?>();
        if (entries.containsKey(key)) {
          throw FormatException('مفتاح مكرّر في الترجمة: $key');
        }
        entries[key] = TranslatedText(
          v['text']! as String,
          v['source']! as String,
        );
      });
    }
    return ContentTranslations(entries);
  }

  /// مجلّد ترجمة اللغة [code] في الـ assets.
  static String folder(String code) => 'assets/content/$code/';

  /// يحمّل ملفات اللغة [code] من [bundle] (فارغة كان ما فماش).
  static Future<ContentTranslations> load(
    AssetBundle bundle,
    String code,
  ) async {
    final manifest = await AssetManifest.loadFromAssetBundle(bundle);
    final paths = manifest.listAssets().where(
      (p) => p.startsWith(folder(code)) && p.endsWith('.json'),
    );
    final files = await Future.wait([
      for (final p in paths) bundle.loadString(p, cache: false),
    ]);
    return ContentTranslations.parse(files);
  }
}
