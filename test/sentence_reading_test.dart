import 'package:deutsch_master/data/course.dart';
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
                .replaceAll(RegExp('^[„“"«»–(]+'), '');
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
      expect(r.current, 1, reason: 'آخر كلمة صحيحة: الجملة كملت');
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

    test('كلمة غالطة في آخر الجملة: تتحسب غالطة، وتتثبّت مع الجلسة', () {
      final r = SentenceReading(text)
        ..hear('das haus ist in der katze es ist');
      expect(r.current, 1);
      expect(r.result.words[5].status, ReadWordStatus.wrong);
      expect(r.result.words[5].heard, 'katze');
      r.endSession();
      expect(r.result.words[5].status, ReadWordStatus.wrong);
      expect(r.resumeWord, 'groß');
    });

    test('الجلسة توفات في آخر الجملة: الجملة الجاية من أوّلها', () {
      final r = SentenceReading(text)
        ..hear('das haus ist in der stadt')
        ..endSession();
      expect(r.current, 1);
      expect(r.atSentenceStart, isTrue);
    });

    test('كلمة متخطّية وسط الجملة: ما تسمعتش، والنتيجة النهائية بيها', () {
      final r = SentenceReading(text)
        ..hear('das haus ist der stadt es ist groß und schön die tür ist neu');
      expect(r.done, isTrue);
      expect(r.result.words[3].status, ReadWordStatus.missed);
      expect(r.result.percent, 14 * 100 ~/ 15);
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
      for (final passage in Course.levels.first.readings) {
        final r = SentenceReading(passage.text)..hear(passage.text);
        expect(r.done, isTrue, reason: passage.id);
        expect(r.result.percent, 100, reason: passage.id);
      }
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

  group('المحاذاة مع النص الكل اللي باقي', () {
    const text =
        'Wir sind zu Hause. Die Küche ist klein. Das Wetter ist gut. '
        'Auf dem Tisch liegt ein Buch. Morgen fahren wir in die Stadt. '
        'Dort kaufen wir eine Lampe.';
    int at(SentenceReading r, String word) => r.tokens.indexOf(word);

    test('قرا قدّام: الكلام يتحسب لجملو، موش لكلمات الجملة الحالية', () {
      final r = SentenceReading(text)
        ..hear('wir sind zu hause die küche ist klein das wetter ist gut')
        ..endSession();
      expect(r.current, 3);
      // الجملة 4 ما تسمعتش كاملة، والطالب كمّل يقرا الجمل اللي بعدها.
      r.hear(
        'liegt ein buch morgen fahren wir in die stadt dort kaufen wir eine',
      );
      final words = r.result.words;
      expect(words[at(r, 'Buch.')].status, ReadWordStatus.correct);
      expect(words[at(r, 'fahren')].status, ReadWordStatus.correct);
      expect(words[at(r, 'eine')].status, ReadWordStatus.correct);
      // موش «Tisch ← eine» ولا «Buch ← fahren».
      for (final w in words) {
        expect(w.status, isNot(ReadWordStatus.wrong), reason: w.text);
      }
      expect(r.current, 5, reason: 'الجمل تتعدّى وحدها');
    });

    test('جملة متخطّية كاملة: كلماتها ما تسمعتش، والجملة الجاية صحيحة', () {
      final r = SentenceReading(text)
        ..hear('wir sind zu hause die küche ist klein das wetter ist gut')
        ..endSession()
        ..hear('morgen fahren wir in die stadt')
        ..endSession();
      final words = r.result.words;
      for (final w in ['Auf', 'dem', 'Tisch', 'liegt', 'ein', 'Buch.']) {
        expect(words[at(r, w)].status, ReadWordStatus.missed, reason: w);
      }
      expect(words[at(r, 'Morgen')].status, ReadWordStatus.correct);
      expect(r.retrying, isFalse, reason: 'أكثر من 5 كلمات: موش تأخير');
    });
  });

  group('الكلمات في أوّل الجلسة اللي ما تسمعتش (الميكروفون يتعاود يبدا)', () {
    const text =
        'Das Wetter ist gut. Auf dem Tisch liegt ein Buch. Wir lesen gern.';
    int at(SentenceReading r, String word) => r.tokens.indexOf(word);

    test('ما تتحسبش ناقصة: يعاودها قبل النتيجة، والنتيجة 100%', () {
      final r = SentenceReading(text)
        ..hear('das wetter ist gut')
        ..endSession()
        // «Auf dem» ضاعو والمحرّك يتعاود يبدا.
        ..hear('tisch liegt ein buch wir lesen gern');
      final words = r.result.words;
      expect(words[at(r, 'Auf')].status, ReadWordStatus.pending);
      expect(words[at(r, 'dem')].status, ReadWordStatus.pending);
      expect(r.done, isFalse);
      expect(r.retrying, isTrue);
      expect([for (final i in r.retryWords) r.tokens[i]], ['Auf', 'dem']);
      expect(r.current, 1, reason: 'الجملة متاع الكلمات تتظلّل');

      r
        ..endSession()
        ..hear('auf dem tisch');
      expect(r.done, isTrue);
      expect(r.result.percent, 100);
    });

    test('جلسة بلا كلام ما تستعملش الفرصة؛ ومن بعد اللي ما قالهاش ناقصة', () {
      final r = SentenceReading(text)
        ..hear('das wetter ist gut')
        ..endSession()
        ..hear('tisch liegt ein buch wir lesen gern')
        ..endSession()
        ..endSession(); // جلسة فارغة
      expect(r.retrying, isTrue);
      r
        ..hear('hallo')
        ..endSession();
      expect(r.done, isTrue);
      final words = r.result.words;
      expect(words[at(r, 'Auf')].status, ReadWordStatus.wrong);
      expect(words[at(r, 'Auf')].heard, 'hallo');
      expect(words[at(r, 'dem')].status, ReadWordStatus.missed);
      expect(r.result.percent, 11 * 100 ~/ 13);
    });

    test('يعاود الجملة من أوّلها والمحرّك يضيّع «Auf dem» مرّة أخرى', () {
      final r = SentenceReading(text)
        ..hear('das wetter ist gut')
        ..endSession()
        ..hear('tisch liegt ein buch wir lesen gern')
        ..endSession()
        ..hear('tisch liegt ein buch');
      expect(r.done, isTrue);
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
    });
  });
}
