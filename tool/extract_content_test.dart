// يطلّع نصوص المحتوى (العربية، لغة المصدر) بمفاتيحها الثابتة:
//
//   flutter test tool/extract_content_test.dart
//
// - build/content/ar/<file>.json: المرجع (مفتاح ← النص العربي).
// - build/content/<lang>/<file>.json لكل لغة شرح أخرى: فيشة للمترجم،
//   {"key": {"source": النص العربي، "text": الترجمة الموجودة ولا ""}}،
//   و"stale": true كان النص العربي تبدّل بعد الترجمة. من بعد الترجمة:
//   tool/import_content_test.dart.
// - build/content/<lang>_report.txt: الناقص والقديم والزايد في كل لغة.
//
// ملف لكل درس (نصوصو وكلماتو)، ولكل امتحان، ولكل موضوع محادثة، والنصوص (`<level>_readings`)
// والمستويات (`levels`). build/ ما يدخلش لـ git.
import 'dart:convert';
import 'dart:io';

import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/data/listening_catalog.dart';
import 'package:deutsch_master/data/writing_catalog.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:flutter_test/flutter_test.dart';

const _encoder = JsonEncoder.withIndent('  ');

void main() {
  test('extract content strings', () {
    final all = courseStrings(
      Course.levels,
      practiceExams: ExamCatalog.all,
      conversations: ConversationCatalog.all,
      writing: WritingCatalog.all,
      listening: ListeningCatalog.all,
    );
    final files = contentFiles(Course.levels, all);

    void write(String dir, Object Function(String key) entry) {
      final out = Directory('build/content/$dir')..createSync(recursive: true);
      for (final f in out.listSync().whereType<File>()) {
        f.deleteSync();
      }
      for (final MapEntry(key: name, value: keys) in files.entries) {
        File('${out.path}/$name.json').writeAsStringSync(
          '${_encoder.convert({for (final k in keys) k: entry(k)})}\n',
        );
      }
    }

    write('ar', (k) => all[k]!);
    for (final lang in AppLanguage.values.where(
      (l) => l != AppLanguage.arabic,
    )) {
      final folder = Directory(ContentTranslations.folder(lang.code));
      final existing = folder.existsSync()
          ? ContentTranslations.parse([
              for (final f in folder.listSync().whereType<File>())
                if (f.path.endsWith('.json')) f.readAsStringSync(),
            ])
          : ContentTranslations.empty;
      final missing = <String>[], stale = <String>[];
      write(lang.code, (k) {
        final t = existing.entries[k];
        if (t == null) {
          missing.add(k);
          return {'source': all[k]!, 'text': ''};
        }
        final old = t.sourceHash != sourceHash(all[k]!);
        if (old) stale.add(k);
        return {'source': all[k]!, 'text': t.text, if (old) 'stale': true};
      });
      final extra = existing.entries.keys.where((k) => !all.containsKey(k));
      File('build/content/${lang.code}_report.txt').writeAsStringSync(
        'translated ${all.length - missing.length - stale.length}/${all.length}, '
        'missing ${missing.length}, stale ${stale.length}, extra ${extra.length}\n\n'
        '# stale\n${stale.join('\n')}\n\n# extra\n${extra.join('\n')}\n',
      );
    }
    // ignore: avoid_print
    print('${all.length} strings in ${files.length} files → build/content/');
  });
}

/// محتوى كل نهار مجمّع: مواضيع المحادثة متاع مستوى واحد في
/// `conversations_<level>`، والاستماع في `listening_<level>`، ومهام الكتابة من الرابعة في `<part>_daily`.
String _groupFile(String id) {
  final conversation = RegExp(r'^conv-([abc]\d)-').firstMatch(id);
  if (conversation != null) return 'conversations_${conversation[1]}';
  final listening = RegExp(r'^hoeren-([abc]\d)-').firstMatch(id);
  if (listening != null) return 'listening_${listening[1]}';
  final task = RegExp(r'^(schreiben-[abc]\d-\d)-(\d+)$').firstMatch(id);
  if (task != null && int.parse(task[2]!) > 3) return '${task[1]}_daily';
  return id;
}

/// المفاتيح [all] مقسومة على الملفات: ملف لكل درس (نصوصو وكلماتو)، ولكل
/// امتحان، `<level>_readings` و`levels`.
Map<String, List<String>> contentFiles(
  List<LevelDefinition> levels,
  Map<String, String> all,
) {
  final files = <String, List<String>>{};
  final placed = <String>{};
  void put(String file, String key) {
    if (!all.containsKey(key) || !placed.add(key)) return;
    (files[file] ??= []).add(key);
  }

  for (final level in levels) {
    for (final lesson in level.lessons) {
      for (final key in all.keys) {
        if (key.startsWith('${lesson.id}/')) put(lesson.id, key);
      }
      for (final w in lesson.words) {
        put(lesson.id, 'word/${w.key}/meaning');
        put(lesson.id, 'word/${w.key}/exampleTranslation');
      }
    }
    for (final r in level.readings) {
      put('${level.code.toLowerCase()}_readings', '${r.id}/titleTranslation');
    }
  }
  for (final key in all.keys) {
    put(
      key.startsWith('level/') ? 'levels' : _groupFile(key.split('/').first),
      key,
    );
  }
  return files;
}
