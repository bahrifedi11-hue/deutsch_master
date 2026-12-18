// يحوّل فيش الترجمة اللي عمّرها المترجم لملفات الترجمة في التطبيق:
//
//   1. flutter test tool/extract_content_test.dart
//        → build/content/<lang>/<file>.json: {"key": {"source", "text"}}
//   2. المترجم يعمّر "text" (ويخلّي "source" كيف ما هو).
//   3. flutter test tool/import_content_test.dart
//        → assets/content/<lang>/<file>.json: {"key": {"text", "source": بصمة}}
//
// البصمة من النص العربي اللي شافو المترجم في الفيشة: كان النص تبدّل في
// الكود من بعد، الترجمة تولّي قديمة وحدها. الملفات في assets/content/<lang>/
// تتعاود تتكتب الكل من الفيش (الفيش فيها الترجمات الموجودة).
import 'dart:convert';
import 'dart:io';

import 'package:deutsch_master/content/content_translations.dart';
import 'package:flutter_test/flutter_test.dart';

const _encoder = JsonEncoder.withIndent('  ');

void main() {
  test('import translation worksheets', () {
    final build = Directory('build/content');
    if (!build.existsSync()) return;
    for (final sheets in build.listSync().whereType<Directory>()) {
      final lang = sheets.uri.pathSegments.where((s) => s.isNotEmpty).last;
      if (lang == 'ar') continue;
      final out = Directory(ContentTranslations.folder(lang));
      final files = <String, Map<String, TranslatedText>>{};
      for (final f in sheets.listSync().whereType<File>()) {
        if (!f.path.endsWith('.json')) continue;
        final name = f.uri.pathSegments.last;
        final sheet = jsonDecode(f.readAsStringSync()) as Map<String, Object?>;
        sheet.forEach((key, value) {
          final v = (value! as Map).cast<String, Object?>();
          final text = (v['text'] as String? ?? '').trim();
          if (text.isEmpty) return;
          (files[name] ??= {})[key] = TranslatedText(
            text,
            sourceHash(v['source']! as String),
          );
        });
      }
      if (out.existsSync()) {
        for (final f in out.listSync().whereType<File>()) {
          if (f.path.endsWith('.json')) f.deleteSync();
        }
      } else {
        out.createSync(recursive: true);
      }
      var count = 0;
      for (final MapEntry(key: name, value: entries) in files.entries) {
        count += entries.length;
        File('${out.path}$name').writeAsStringSync(
          '${_encoder.convert({for (final MapEntry(:key, :value) in entries.entries) key: value.toJson()})}\n',
        );
      }
      // ignore: avoid_print
      print('$lang: $count strings in ${files.length} files → ${out.path}');
    }
  });
}
