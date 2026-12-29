// ملفات ترجمة المحتوى (assets/content/<lang>/): كل مفتاح موجود في
// المحتوى، كل ترجمة على آخر نص عربي (البصمة)، والألماني بين [[ ]] ما
// يتبدّلش.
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
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

final _german = RegExp(r'\[\[(.+?)\]\]');

Set<String> _marked(String text) => {
  for (final m in _german.allMatches(text)) m.group(1)!,
};

ContentTranslations _readFolder(Directory dir) => ContentTranslations.parse([
  for (final f in dir.listSync().whereType<File>())
    if (f.path.endsWith('.json')) f.readAsStringSync(),
]);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('sourceHash و ContentTranslations', () {
    test('البصمة ثابتة (FNV-1a على UTF-8)', () {
      expect(sourceHash(''), '811c9dc5');
      expect(sourceHash('a'), 'e40c292c');
      expect(sourceHash('الماء'), sourceHash('الماء'));
      expect(sourceHash('الماء'), isNot(sourceHash('الماءُ')));
    });

    test('الترجمة الناقصة ولا القديمة ولا الفارغة ما تتستعملش', () {
      final t = ContentTranslations({
        'a': TranslatedText('l’eau', sourceHash('الماء')),
        'b': TranslatedText('le pain', sourceHash('الخبز القديم')),
        'c': TranslatedText('', sourceHash('الحليب')),
      });
      expect(t.lookup('a', 'الماء'), 'l’eau');
      expect(t.lookup('b', 'الخبز'), isNull, reason: 'النص العربي تبدّل');
      expect(t.lookup('c', 'الحليب'), isNull);
      expect(t.lookup('d', 'الجبن'), isNull);
    });

    test('مفتاح في زوز ملفات: غلطة', () {
      const file = '{"k": {"text": "x", "source": "00000000"}}';
      expect(
        () => ContentTranslations.parse([file, file]),
        throwsFormatException,
      );
    });
  });

  test('الفرنسية تخاطب الطالب بـ«tu» في أسئلة المحادثة ومهامّ الكتابة', () {
    // «vous» هنا جمع: الطالب مع صاحبو («Wo treffen Sie sich?»)، ولا
    // سؤال بـihr في النص الألماني.
    const plural = {
      'conv-family/a1/questions/4/translation',
      'conv-family/a2/questions/1/translation',
      'schreiben-a1-2-05/points/2/translation',
      'schreiben-a1-2-24/points/2/translation',
      'schreiben-a1-2-38/points/1/translation',
      'schreiben-a1-2-39/points/2/translation',
      'schreiben-a2-2-19/points/1/translation',
      'schreiben-b1-1-09/points/0/translation',
    };
    final toStudent = RegExp(
      r'^conv-.*/questions/\d+/translation$|'
      r'^schreiben-.*/(situation|orderRule|points/\d+/translation|choices/\d+/prompt)$',
    );
    final formal = RegExp(
      r'(?<![\p{L}-])(vous|votre|vos)(?!\p{L})|'
      r'(?<!\p{L})(?!chez|assez|nez)\p{L}{2,}ez(?!\p{L}|-vous)',
      caseSensitive: false,
      unicode: true,
    );
    final wrong = <String>[];
    for (final f in Directory('assets/content/fr').listSync()) {
      if (f is! File || !f.path.endsWith('.json')) continue;
      final json = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
      json.forEach((key, value) {
        final text = (value as Map)['text'] as String;
        if (!toStudent.hasMatch(key) || plural.contains(key)) return;
        // «chez vous» كي السؤال على البلاد (bei euch).
        if (formal.hasMatch(text.replaceAll('chez vous', ''))) {
          wrong.add('$key: $text');
        }
      });
    }
    expect(wrong, isEmpty);
  });

  group('ملفات assets/content', () {
    final all = courseStrings(
      Course.levels,
      practiceExams: ExamCatalog.all,
      conversations: ConversationCatalog.all,
      writing: WritingCatalog.all,
      listening: ListeningCatalog.all,
    );
    final languages = [
      for (final l in AppLanguage.values)
        if (l != AppLanguage.arabic) l,
    ];

    test('كل لغة شرح غير العربية عندها مجلّد مسجّل في pubspec', () {
      final pubspec = File('pubspec.yaml').readAsStringSync();
      for (final l in languages) {
        final folder = ContentTranslations.folder(l.code);
        expect(Directory(folder).existsSync(), isTrue, reason: folder);
        expect(pubspec, contains('- $folder'), reason: folder);
      }
    });

    for (final lang in languages) {
      final dir = Directory(ContentTranslations.folder(lang.code));
      if (!dir.existsSync()) continue;
      final translations = _readFolder(dir);

      test('${lang.code}: كل مفتاح موجود وكل ترجمة على آخر نص عربي', () {
        for (final MapEntry(:key, :value) in translations.entries.entries) {
          expect(all, contains(key), reason: 'مفتاح موش في المحتوى: $key');
          expect(
            value.sourceHash,
            sourceHash(all[key]!),
            reason:
                'ترجمة قديمة: $key (النص العربي تبدّل؛ flutter test '
                'tool/extract_content_test.dart ثم tool/import_content_test.dart)',
          );
          expect(value.text.trim(), isNotEmpty, reason: key);
        }
      });

      test('${lang.code}: الألماني بين [[ ]] من النص الأصلي وما يتبدّلش', () {
        for (final MapEntry(:key, :value) in translations.entries.entries) {
          final text = value.text;
          expect(
            '['.allMatches(text).length,
            ']'.allMatches(text).length,
            reason: key,
          );
          expect(
            _marked(all[key]!).containsAll(_marked(text)),
            isTrue,
            reason: '$key: ${_marked(text).difference(_marked(all[key]!))}',
          );
        }
      });

      test('${lang.code}: المعنى ما يتكرّرش في الدرس', () {
        for (final level in Course.levels) {
          for (final lesson in level.lessons) {
            final meanings = <String>{};
            for (final w in lesson.words) {
              final t = translations.lookup('word/${w.key}/meaning', w.meaning);
              if (t == null) continue;
              expect(meanings.add(t), isTrue, reason: '${lesson.id}: $t');
            }
          }
        }
      });

      test('${lang.code}: الملفات تتحمّل من الـ assets', () async {
        final loaded = await ContentTranslations.load(rootBundle, lang.code);
        // بالفرق في الاتجاهين: مقارنة زوز Set بـexpect تاخذ دقايق.
        final inAssets = loaded.entries.keys.toSet();
        final onDisk = translations.entries.keys.toSet();
        expect(onDisk, isNotEmpty);
        expect(inAssets.difference(onDisk), isEmpty);
        expect(onDisk.difference(inAssets), isEmpty);
      });
    }

    // المستويات اللي ترجمتها كملت: ما ترجعش ناقصة (نص عربي تبدّل = ترجمة
    // قديمة). كي يكمل مستوى جديد يتزاد هنا.
    const complete = {
      AppLanguage.french: ['A0', 'A1', 'A2', 'B1', 'B2', 'C1'],
      AppLanguage.english: ['A0', 'A1', 'A2', 'B1', 'B2', 'C1'],
    };
    for (final MapEntry(key: lang, value: codes) in complete.entries) {
      final done = _readFolder(
        Directory(ContentTranslations.folder(lang.code)),
      );

      void expectComplete(Iterable<String> keys) {
        expect(keys, isNotEmpty);
        for (final k in keys) {
          expect(done.lookup(k, all[k]!), isNotNull, reason: k);
        }
      }

      test('${lang.code}: أسماء المستويات ووصفها مترجمة', () {
        expectComplete([
          for (final l in Course.levels) ...[
            'level/${l.code}/title',
            'level/${l.code}/description',
          ],
        ]);
      });

      for (final level in Course.levels.where((l) => codes.contains(l.code))) {
        for (final exam in level.levelExams) {
          test('${lang.code}: ${exam.id} مترجم كامل', () {
            expectComplete(all.keys.where((k) => k.startsWith('${exam.id}/')));
          });
        }

        test('${lang.code}: عناوين نصوص القراءة في ${level.code} مترجمة', () {
          expectComplete([
            for (final r in level.readings) '${r.id}/titleTranslation',
          ]);
        });

        for (final lesson in level.lessons) {
          test('${lang.code}: ${lesson.id} مترجم كامل', () {
            expectComplete(
              courseStrings([
                LevelDefinition(
                  code: 'X',
                  title: '',
                  description: '',
                  targetWeeks: 1,
                  lessons: [lesson],
                ),
              ]).keys,
            );
          });
        }
      }

      // الامتحانات التدريبية الجاهزة.
      for (final exam in ExamCatalog.all) {
        test('${lang.code}: ${exam.id} مترجم كامل', () {
          expectComplete(all.keys.where((k) => k.startsWith('${exam.id}/')));
        });
      }
    }
  });
}
