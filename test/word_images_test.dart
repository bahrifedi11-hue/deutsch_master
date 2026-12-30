import 'dart:io';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/data/word_images.dart';
import 'package:deutsch_master/models/word.dart';
import 'package:deutsch_master/services/licenses.dart';
import 'package:deutsch_master/widgets/german_text.dart';
import 'package:deutsch_master/widgets/word_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// كلمات الكورس الكل بالمفتاح متاعها.
Map<String, Word> courseWords() => {
  for (final level in Course.levels)
    for (final w in level.words) w.key: w,
};

Word wordOf(String key) => courseWords()[key]!;

void main() {
  group('الخريطة والملفات', () {
    test('كل صورة لكلمة موجودة في الكورس، وملفها موجود', () {
      final words = courseWords();
      for (final MapEntry(:key, :value) in wordImages.entries) {
        expect(words.containsKey(key), isTrue, reason: key);
        expect(
          File('assets/word_images/$value.svg').existsSync(),
          isTrue,
          reason: '$key → $value',
        );
      }
    });

    test('ما فماش ملف ما يستعملوش حتى كلمة', () {
      final used = wordImages.values.toSet();
      final files = Directory('assets/word_images')
          .listSync()
          .whereType<File>()
          .map((f) => f.uri.pathSegments.last.replaceAll('.svg', ''))
          .toSet();
      expect(files, used);
    });

    test('الخريطة هي نفسها التصنيف في docs/vocab_images.tsv', () {
      final rows = File('docs/vocab_images.tsv')
          .readAsLinesSync()
          .skip(1)
          .map((l) => l.split('\t'))
          .where((r) => r[4] == 'image')
          .map((r) => r[2])
          .toSet();
      expect(rows, wordImages.keys.toSet());
      expect(wordImages.length, 301);
    });

    test('القرارات: جينز للسروال والجينز، والمعطف برك، والسترة بلا صورة', () {
      expect(wordImages['die Hose'], 'jeans');
      expect(wordImages['die Jeans'], 'jeans');
      expect(wordImages['der Mantel'], 'coat');
      expect(wordImages.containsKey('die Jacke'), isFalse);
      expect(wordImages.containsKey('der Zoll'), isFalse);
      expect(wordImages['das Sofa'], 'couch_and_lamp');
    });

    test('قائمة الصور بالذكاء الاصطناعي: الكلمات المحسوسة بلا صورة', () {
      final ai = File('docs/vocab_ai_images.tsv')
          .readAsLinesSync()
          .skip(1)
          .map((l) => l.split('\t')[2])
          .toSet();
      expect(ai, contains('die Jacke'));
      expect(ai, contains('der Zoll'));
      expect(ai.intersection(wordImages.keys.toSet()), isEmpty);
      expect(ai.length, 485);
    });
  });

  group('WordImage', () {
    testWidgets('الصورة للكلمات اللي في الخريطة برك، حتى الأفعال', (
      tester,
    ) async {
      final book = wordOf('das Buch');
      final sleep = wordOf('schlafen');
      final und = wordOf('und');
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                WordImage(word: book),
                WordImage(word: sleep),
                WordImage(word: und),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(SvgPicture), findsNWidgets(2));
      expect(find.byKey(ValueKey('word-image-${book.key}')), findsOneWidget);
      expect(find.byKey(ValueKey('word-image-${und.key}')), findsNothing);
      expect(WordImage.assetFor(book), 'assets/word_images/closed_book.svg');
    });

    testWidgets('بطاقة المراجعة: الصورة بعد القلب برك', (tester) async {
      await pumpApp(tester, {
        'progress.completed_lessons': [a0Alphabet.id],
      });
      await tester.tap(find.text('تعلّم'));
      await tester.pumpAndSettle();
      final tile = find.byKey(const ValueKey('vocab-A0'));
      await scrollTo(tester, tile);
      await tapVisible(tester, tile);
      await tapVisible(tester, find.byKey(const ValueKey('start-review')));

      // نقلبو البطاقات حتى نلقاو كلمة بصورة وكلمة بلاش.
      var withImage = false;
      var withoutImage = false;
      for (var i = 0; i < 20 && !(withImage && withoutImage); i++) {
        final shown = tester
            .widget<GermanText>(find.byKey(const ValueKey('review-word')))
            .text!;
        final word = a0Alphabet.words.firstWhere((w) => w.display == shown);
        // بالمفتاح: خلفية الرحلة SVG زادة.
        final image = find.byKey(ValueKey('word-image-${word.key}'));
        expect(image, findsNothing, reason: 'قبل القلب');
        await tapVisible(tester, find.text('اقلب البطاقة'));
        final pictured = WordImage.isPicturable(word);
        expect(image, pictured ? findsOneWidget : findsNothing, reason: shown);
        withImage |= pictured;
        withoutImage |= !pictured;
        await tapVisible(
          tester,
          find.byKey(const ValueKey('review-remembered')),
        );
      }
      expect(withImage && withoutImage, isTrue);
    });
  });

  group('حول التطبيق', () {
    testWidgets('سطر الترخيص متاع Fluent Emoji', (tester) async {
      await pumpApp(tester);
      await tester.tap(find.text('حسابي'));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.byKey(const ValueKey('about-open')));
      await tapVisible(tester, find.byKey(const ValueKey('about-open')));
      expect(find.byKey(const ValueKey('about-fluent-credit')), findsOneWidget);
      expect(find.textContaining('Fluent Emoji'), findsOneWidget);
      expect(find.textContaining('MIT'), findsOneWidget);
      expect(find.byKey(const ValueKey('about-licenses')), findsOneWidget);
    });

    test('نصّ MIT مسجّل في صفحة التراخيص', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      registerLicenses();
      final entries = await LicenseRegistry.licenses.toList();
      final fluent = entries.where(
        (e) => e.packages.contains(fluentEmojiPackage),
      );
      expect(fluent, isNotEmpty);
      final text = fluent.first.paragraphs.map((p) => p.text).join('\n');
      expect(text, contains('MIT License'));
      expect(text, contains('Copyright (c) Microsoft Corporation.'));
    });
  });
}
