// ملفات ترجمة المحتوى (assets/content/<lang>/): كل مفتاح موجود في
// المحتوى، كل ترجمة على آخر نص عربي (البصمة)، والألماني بين [[ ]] ما
// يتبدّلش.
import 'dart:io';

import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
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

  group('ملفات assets/content', () {
    final all = courseStrings(Course.levels, practiceExams: ExamCatalog.all);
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
        expect(loaded.entries.keys.toSet(), translations.entries.keys.toSet());
      });
    }

    // الدروس اللي ترجمتها كملت: ما ترجعش ناقصة (نص عربي تبدّل = ترجمة قديمة).
    const frenchLessons = [
      'a0-01-alphabet',
      'a0-02-greetings',
      'a0-03-introductions',
      'a0-04-numbers',
      'a0-05-colors',
      'a0-06-days-months',
      'a0-07-family',
      'a0-08-pronouns',
      'a0-09-sein-haben',
      'a0-10-w-questions',
      'a1-01-numbers',
      'a1-02-present-regular',
      'a1-03-present-irregular',
      'a1-04-word-order',
      'a1-05-questions',
      'a1-06-articles',
      'a1-07-plural',
      'a1-08-nominative',
      'a1-09-accusative',
      'a1-10-accusative-pronouns',
      'a1-11-negation',
      'a1-12-possessives',
      'a1-13-time',
      'a1-14-separable-verbs',
      'a1-15-appointments',
      'a1-16-modal-verbs-1',
      'a1-17-modal-verbs-2',
      'a1-18-weather',
      'a1-19-food',
      'a1-20-restaurant',
      'a1-21-shopping',
      'a1-22-housing',
      'a1-23-imperative',
      'a1-24-transport',
      'a1-25-work',
      'a1-26-body',
      'a1-27-doctor',
      'a1-28-hobbies',
      'a1-29-communication',
      'a1-30-celebrations',
      'a1-31-travel',
      'a1-32-perfect-regular',
      'a1-33-perfect-irregular',
      'a1-34-perfect-sein',
      'a1-35-past-sein-haben',
      'a2-01-dative-articles',
      'a2-02-dative-pronouns',
      'a2-03-dative-verbs',
      'a2-04-dative-prepositions',
      'a2-05-accusative-prepositions',
      'a2-06-two-way-location',
      'a2-07-two-way-direction',
      'a2-08-time-prepositions',
      'a2-09-perfect-separable',
      'a2-10-perfect-mixed',
      'a2-11-past-modal-verbs',
      'a2-12-past-narration',
      'a2-13-comparative',
      'a2-14-superlative',
      'a2-15-adjective-definite',
      'a2-16-adjective-indefinite',
      'a2-17-adjective-no-article',
      'a2-18-weil',
      'a2-19-dass',
      'a2-20-wenn',
      'a2-21-indirect-questions',
      'a2-22-reflexive-verbs',
      'a2-23-reflexive-prepositions',
      'a2-24-health',
      'a2-25-hospital',
      'a2-26-job-search',
      'a2-27-workplace',
      'a2-28-travel-planning',
      'a2-29-travel-problems',
      'a2-30-flat-hunting',
      'a2-31-house-rules',
      'a2-32-authorities',
      'a2-33-family-celebrations',
      'a2-34-customs',
      'a2-35-future',
    ];
    final fr = _readFolder(Directory(ContentTranslations.folder('fr')));
    // الامتحانات الشاملة اللي ترجمتها كملت (مفاتيحها تبدا بمعرّف الامتحان).
    final frenchLevels = Course.levels.take(3).toList(); // A0 وA1 وA2
    final frenchExams = [
      for (final l in frenchLevels)
        for (final e in l.levelExams) e.id,
    ];
    for (final id in frenchExams) {
      test('الفرنسية: $id مترجم كامل', () {
        final keys = [
          for (final k in all.keys)
            if (k.startsWith('$id/')) k,
        ];
        expect(keys, isNotEmpty);
        for (final k in keys) {
          expect(fr.lookup(k, all[k]!), isNotNull, reason: k);
        }
      });
    }

    test('الفرنسية: اسم المستوى A0 ووصفو مترجمين', () {
      for (final k in ['level/A0/title', 'level/A0/description']) {
        expect(fr.lookup(k, all[k]!), isNotNull, reason: k);
      }
    });

    test('الفرنسية: عناوين نصوص القراءة في A0 وA1 وA2 مترجمة', () {
      final keys = [
        for (final l in frenchLevels)
          for (final r in l.readings) '${r.id}/titleTranslation',
      ];
      expect(keys, hasLength(50));
      for (final k in keys) {
        expect(fr.lookup(k, all[k]!), isNotNull, reason: k);
      }
    });

    for (final id in frenchLessons) {
      test('الفرنسية: $id مترجم كامل (الشرح والتمارين والكلمات)', () {
        final lesson = Course.levels
            .expand((l) => l.lessons)
            .firstWhere((l) => l.id == id);
        final keys = courseStrings([
          LevelDefinition(
            code: 'X',
            title: '',
            description: '',
            targetWeeks: 1,
            lessons: [lesson],
          ),
        ]).keys;
        expect(keys, isNotEmpty);
        for (final k in keys) {
          expect(fr.lookup(k, all[k]!), isNotNull, reason: k);
        }
      });
    }
  });
}
