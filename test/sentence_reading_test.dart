import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/reading.dart';
import 'package:deutsch_master/services/read_aloud.dart';
import 'package:deutsch_master/services/sentence_reading.dart';
import 'package:flutter_test/flutter_test.dart';

/// نص الجمل من [from] (رقم كلمة) لآخر الجملة رقم [to] (موش داخلة).
String spoken(SentenceReading r, int from, [int? to]) => r.tokens
    .sublist(from, to == null ? r.tokens.length : r.sentences[to - 1].end)
    .join(' ');

void main() {
  group('splitSentences', () {
    List<String> sentencesOf(String text) {
      final tokens = readingTokens(text);
      return [
        for (final s in splitSentences(tokens))
          tokens.sublist(s.start, s.end).join(' '),
      ];
    }

    test('النقطة وعلامات التنصيص', () {
      expect(
        sentencesOf(
          '„Guten Morgen, Frau Weber!“, sagt Herr Kaya. „Wie geht\'s?“ – '
          '„Danke.“',
        ),
        [
          '„Guten Morgen, Frau Weber!“, sagt Herr Kaya.',
          '„Wie geht\'s?“',
          '– „Danke.“',
        ],
      );
    });

    test('الاختصارات والتواريخ ما تقسمش، والرقم في آخر الجملة يقسم', () {
      expect(
        sentencesOf(
          'Frau Dr. Wolf kommt am 3. März. Die Adresse ist Lindenstraße 4. '
          'Das dauert … oder eine Minute.',
        ),
        [
          'Frau Dr. Wolf kommt am 3. März.',
          'Die Adresse ist Lindenstraße 4.',
          'Das dauert … oder eine Minute.',
        ],
      );
    });

    test('النصوص الكل: الجمل تغطّي النص، وكل جملة فيها كلمة تتقرا', () {
      for (final level in Course.levels) {
        for (final passage in level.readings) {
          final tokens = readingTokens(passage.text);
          final sentences = splitSentences(tokens);
          expect(sentences.first.start, 0, reason: passage.id);
          expect(sentences.last.end, tokens.length, reason: passage.id);
          for (var k = 0; k < sentences.length; k++) {
            final s = sentences[k];
            if (k > 0) expect(s.start, sentences[k - 1].end);
            final words = tokens.sublist(s.start, s.end);
            expect(
              words.any((w) => normalizeWord(w).isNotEmpty),
              isTrue,
              reason: '${passage.id}: ${words.join(' ')}',
            );
            // الجملة تبدا بحرف كبير ولا رقم ولا علامة (موش وسط جملة).
            final first = words
                .firstWhere((w) => normalizeWord(w).isNotEmpty)
                .replaceAll(RegExp('^[„“‚"«»–(]+'), '');
            expect(
              RegExp(r'^[A-ZÄÖÜ0-9]').hasMatch(first),
              isTrue,
              reason: '${passage.id}: ${words.join(' ')}',
            );
          }
        }
      }
    });
  });

  group('SentenceReading', () {
    const text =
        'Das Haus ist in der Stadt. Es ist groß und schön. Die Tür ist neu.';

    test('جملة بجملة: كي تتسمع الجملة نتعدّاو وحدنا', () {
      final r = SentenceReading(text);
      expect(r.sentences.length, 3);
      r.hear('das haus ist');
      expect(r.current, 0);
      r.hear('das haus ist in der stadt');
      expect(r.current, 1, reason: 'آخر كلمة صحيحة: الجملة نجحت');
      r.hear('das haus ist in der stadt es ist groß und schön die tür');
      expect(r.current, 2);
      expect(r.done, isFalse);
      r.hear('das haus ist in der stadt es ist groß und schön die tür ist neu');
      expect(r.done, isTrue);
      expect(r.result.percent, 100);
    });

    test('الكلمات اللي ما وصلهاش ما تتحسبش غالطة', () {
      final r = SentenceReading(text)..hear('das haus ist');
      final result = r.result;
      expect(result.words[3].status, ReadWordStatus.pending);
      expect(result.total, 3, reason: 'برك اللي وصلهم');
      expect(result.mistakes, isEmpty);
      expect(result.percent, 100);
    });

    test('التسجيل وقف وسط الجملة: نكمّلو من أوّل كلمة ما تسمعتش', () {
      final r = SentenceReading(text)
        ..hear('das haus ist in der stadt es ist')
        ..endSession();
      expect(r.current, 1);
      expect(r.resumeAt, 8);
      expect(r.resumeWord, 'groß');
      expect(r.atSentenceStart, isFalse);

      // الجلسة الجاية تبدا من «groß»، موش من أوّل الجملة.
      r
        ..hear(spoken(r, r.resumeAt))
        ..endSession();
      expect(r.done, isTrue);
      final result = r.result;
      expect(result.percent, 100);
      expect(result.total, 15);
    });

    test('الجلسة توفات في آخر الجملة: الجملة الجاية من أوّلها', () {
      final r = SentenceReading(text)
        ..hear('das haus ist in der stadt')
        ..endSession();
      expect(r.current, 1);
      expect(r.atSentenceStart, isTrue);
    });

    test('ما سمع شي: ما يتبدّل شي', () {
      final r = SentenceReading(text)
        ..hear('')
        ..endSession();
      expect(r.started, isFalse);
      expect(r.current, 0);
      expect(r.resumeAt, 0);
    });

    test('النص كامل في نصوص الكورس: نتيجة 100%', () {
      for (final level in Course.levels) {
        for (final passage in level.readings) {
          final r = SentenceReading(passage.text)..hear(passage.text);
          expect(r.done, isTrue, reason: passage.id);
          expect(r.result.percent, 100, reason: passage.id);
        }
      }
    });
  });

  group('الجملة ما نجحتش: يعاودها، ما نتعدّاوش', () {
    const text =
        'Das Haus ist in der Stadt. Es ist groß und schön. Die Tür ist neu.';

    test('الجملة تنجح بـ80%، والنص الكل يلزمو 90%', () {
      // كلمة غالطة من 6 (83%) ومن 5 (80%): الجملتين ينجحو.
      final r = SentenceReading(text)
        ..hear('das haus ist in der katze es ist groß und alt die tür ist neu');
      expect(r.failure, isNull);
      expect(r.done, isTrue);
      expect(r.result.words[5].status, ReadWordStatus.wrong);
      expect(r.result.words[10].status, ReadWordStatus.wrong);
      // والنص الكل يلزمو 90%: 13 من 15 = 86%.
      expect(r.result.percent, 13 * 100 ~/ 15);
      expect(r.result.percent, lessThan(readAloudPassPercent));
    });

    test('كلمة غالطة من 4 (75%): ما نجحتش', () {
      final r = SentenceReading(text)
        ..hear(
          'das haus ist in der stadt es ist groß und schön die tür ist alt',
        )
        ..endSession();
      expect(r.current, 2);
      expect(r.failure!.percent, 75);
    });

    test('زوز كلمات غالطين من 6 (66%): الجملة ما نجحتش، والكلام اللي بعدها '
        'ما يتحسبش', () {
      final r = SentenceReading(text)
        ..hear('das haus ist in die katze es ist groß und schön');
      expect(r.current, 0, reason: 'ما نتعدّاوش للجملة الجاية');
      expect(r.failure!.sentence, 0);
      expect(r.failure!.percent, 4 * 100 ~/ 6);
      expect(r.needsNewSession, isTrue);
      // الكلمات تقعد ظاهرة كيف تسمعت باش يشوف الغلطة.
      expect(r.result.words[5].status, ReadWordStatus.wrong);
      expect(r.result.words[5].heard, 'katze');
      // الجمل اللي بعدها ما تتحسبش.
      for (var i = 6; i < r.tokens.length; i++) {
        expect(r.result.words[i].status, ReadWordStatus.pending);
      }

      // الطالب كمّل يقرا: الكلام في نفس الجلسة ما يبدّل شي، والجملة
      // الجاية يعاودها من بعد.
      r.hear('das haus ist in die katze es ist groß und schön die tür ist neu');
      expect(r.current, 0);
      r.endSession();
      expect(r.resumeWord, 'Das', reason: 'يعاود من أوّل الجملة');
      expect(r.atSentenceStart, isTrue);
      expect(r.failure, isNotNull);

      // يعاودها صحيحة: تنجح ونتعدّاو.
      r.hear('das haus');
      expect(r.failure, isNull, reason: 'بدا يعاود');
      expect(r.result.words[5].status, ReadWordStatus.pending);
      r.hear('das haus ist in der stadt');
      expect(r.current, 1);
      expect(r.result.words[5].status, ReadWordStatus.correct);
      expect(
        r.result.words[6].status,
        ReadWordStatus.pending,
        reason: 'الجملة الجاية تتقرا من جديد',
      );
    });

    test('زوز كلمات ناقصين وسط الجملة: ما نجحتش', () {
      final r = SentenceReading(text)
        ..hear('das haus der stadt')
        ..endSession();
      expect(r.current, 0);
      expect(r.failure!.percent, 4 * 100 ~/ 6);
      expect(r.result.words[2].status, ReadWordStatus.missed);
      expect(r.result.words[3].status, ReadWordStatus.missed);
    });

    test('الجملة الجاية مقروءة في بلاصة الحالية: غالطة، والجمل الجاية ما '
        'تتشطبش', () {
      const text =
          'Wir sind zu Hause. Auf dem Tisch liegt ein Buch. '
          'Morgen fahren wir in die Stadt. Dort kaufen wir eine Lampe.';
      final r = SentenceReading(text)
        ..hear('wir sind zu hause')
        ..endSession()
        ..hear('morgen fahren wir in die stadt')
        ..endSession();
      expect(r.current, 1);
      expect(r.failure, isNotNull);
      final words = r.result.words;
      for (var i = r.sentences[2].start; i < r.tokens.length; i++) {
        expect(words[i].status, ReadWordStatus.pending, reason: r.tokens[i]);
      }
      expect(words[0].status, ReadWordStatus.correct);
    });
  });

  group('تخطّي الجملة', () {
    const text =
        'Das Haus ist in der Stadt. Es ist groß und schön. Die Tür ist neu.';

    test('الجملة المتخطّاة تتحسب غالطة، ونكمّلو بالجاية', () {
      final r = SentenceReading(text)
        ..hear('das haus ist in die katze')
        ..endSession();
      expect(r.failure, isNotNull);
      r.skipSentence();
      expect(r.current, 1);
      expect(r.failure, isNull);
      expect(r.skipped, {0});
      expect(r.atSentenceStart, isTrue);
      for (var i = 0; i < 6; i++) {
        expect(r.result.words[i].status, ReadWordStatus.missed);
      }
      r.hear('es ist groß und schön die tür ist neu');
      expect(r.done, isTrue);
      expect(r.result.percent, 9 * 100 ~/ 15);
    });

    test('وسط الجلسة: اللي تسمع قبل ما يتحسبش للجملة الجاية', () {
      final r = SentenceReading(text)..hear('das haus ist');
      r.skipSentence();
      expect(r.current, 1);
      r.hear('das haus ist es ist groß und schön');
      expect(r.current, 2);
      expect(r.result.words[6].status, ReadWordStatus.correct);
    });

    test('آخر جملة: النص يكمل', () {
      final r = SentenceReading('Ich esse Käse.')..skipSentence();
      expect(r.done, isTrue);
      expect(r.result.percent, 0);
    });
  });

  group('الكلمات في أوّل الجلسة اللي ما تسمعتش (الميكروفون يتعاود يبدا)', () {
    const text =
        'Das Wetter ist gut. Auf dem Tisch liegt ein Buch. Wir lesen gern.';
    int at(SentenceReading r, String word) => r.tokens.indexOf(word);

    test('ما تتحسبش ناقصة: يعاودها في جلسة جديدة، والنتيجة 100%', () {
      final r = SentenceReading(text)
        ..hear('das wetter ist gut')
        ..endSession()
        // «Auf dem» ضاعو والمحرّك يتعاود يبدا.
        ..hear('tisch liegt ein buch wir lesen gern');
      final words = r.result.words;
      expect(words[at(r, 'Auf')].status, ReadWordStatus.pending);
      expect(words[at(r, 'dem')].status, ReadWordStatus.pending);
      expect(r.retrying, isTrue);
      expect([for (final i in r.retryWords) r.tokens[i]], ['Auf', 'dem']);
      expect(r.current, 1, reason: 'الجملة ما تتحسبش قبل ما يعاودها');
      expect(r.needsNewSession, isTrue);
      expect(words[at(r, 'Wir')].status, ReadWordStatus.pending);

      r
        ..endSession()
        ..hear('auf dem tisch liegt ein buch');
      expect(r.current, 2);
      r.hear('auf dem tisch liegt ein buch wir lesen gern');
      expect(r.done, isTrue);
      expect(r.result.percent, 100);
    });

    test('جلسة بلا كلام ما تستعملش الفرصة؛ ومن بعد اللي ما قالهاش ناقصة', () {
      final r = SentenceReading(text)
        ..hear('das wetter ist gut')
        ..endSession()
        ..hear('tisch liegt ein buch')
        ..endSession()
        ..endSession(); // جلسة فارغة
      expect(r.retrying, isTrue);
      r
        ..hear('hallo')
        ..endSession();
      expect(r.retrying, isFalse);
      final words = r.result.words;
      expect(words[at(r, 'Auf')].status, ReadWordStatus.wrong);
      expect(words[at(r, 'Auf')].heard, 'hallo');
      expect(words[at(r, 'dem')].status, ReadWordStatus.missed);
      expect(r.current, 1, reason: '4 من 6: الجملة ما نجحتش');
      expect(r.failure, isNotNull);
    });

    test('يعاود الجملة والمحرّك يضيّع «Auf dem» مرّة أخرى: ما نجحتش', () {
      final r = SentenceReading(text)
        ..hear('das wetter ist gut')
        ..endSession()
        ..hear('tisch liegt ein buch')
        ..endSession()
        ..hear('tisch liegt ein buch')
        ..endSession();
      expect(r.current, 1);
      expect(r.failure, isNotNull);
      final words = r.result.words;
      expect(words[at(r, 'Auf')].status, ReadWordStatus.missed);
      expect(words[at(r, 'dem')].status, ReadWordStatus.missed);
      expect(words[at(r, 'Tisch')].status, ReadWordStatus.correct);
    });

    test('في أوّل القراءة كذلك (الميكروفون مازال ما بداش)', () {
      final r = SentenceReading(text)..hear('wetter ist gut');
      expect(r.result.words[0].status, ReadWordStatus.pending);
      r
        ..hear('wetter ist gut auf dem tisch liegt ein buch wir lesen gern')
        ..endSession();
      expect(r.retrying, isTrue);
      expect([for (final i in r.retryWords) r.tokens[i]], ['Das']);
      expect(r.current, 0);
    });
  });

  group('المقارنة المتسامحة', () {
    test('كبير ولا صغير، ß وss، الـ umlauts، وحرف ناقص (käs = Käse)', () {
      bool same(String a, String b) =>
          sameWord(normalizeWord(a), normalizeWord(b));
      expect(same('Käse', 'käs'), isTrue);
      expect(same('Straße', 'strasse'), isTrue);
      expect(same('Tür', 'Tur'), isTrue);
      expect(same('Brötchen', 'brotchen'), isTrue);
      expect(same('SCHÖN', 'schön'), isTrue);
      expect(same('Kartoffel', 'Kartoffeln'), isTrue);
      expect(same('Wohnzimmer', 'Wohnzimmern'), isTrue);
      // كلمات أخرى: ما تتقبلش.
      expect(same('Hund', 'Hand'), isFalse, reason: 'حرف مبدّل في كلمة قصيرة');
      expect(same('der', 'den'), isFalse);
      expect(same('dem', 'den'), isFalse);
      expect(same('Tisch', 'eine'), isFalse);
    });

    test('«käs» في القراءة تتحسب صحيحة', () {
      final r = SentenceReading('Ich esse Käse.')..hear('ich esse käs');
      expect(r.done, isTrue);
      expect(r.result.percent, 100);
    });
  });

  test('جملة غالطة بالكامل: ما تنجحش وتتعاود، موش سكات', () {
    final r = SentenceReading('Das Haus ist groß. Wir wohnen hier.')
      ..hear('Banane Auto Fenster')
      ..endSession();
    expect(r.failure?.sentence, 0);
    expect(r.failure?.percent, 0);
    expect(r.needsNewSession, isFalse);

    // يعاودها صحيحة: تتعدّى.
    r
      ..hear('Das Haus ist groß')
      ..endSession();
    expect(r.failure, isNull);
    expect(r.current, 1);

    // كلمة وحدة ما تفهمتش ينجم يكون ضجيج.
    r
      ..hear('Banane')
      ..endSession();
    expect(r.failure, isNull);
    expect(r.current, 1);
  });
}
