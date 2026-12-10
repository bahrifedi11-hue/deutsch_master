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

    test('كلمة غالطة في آخر الجملة: تتحسب كي يكمّل يقرا', () {
      final r = SentenceReading(text)..hear('das haus ist in der stat');
      expect(r.current, 0, reason: 'التعرّف ينجم يصلّحها');
      r.hear('das haus ist in der stat es ist');
      expect(r.current, 1);
      expect(r.result.words[5].status, ReadWordStatus.wrong);
      expect(r.result.words[5].heard, 'stat');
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
}
