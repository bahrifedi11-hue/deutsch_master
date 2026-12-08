import 'package:deutsch_master/l10n/arabic_count.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('العدد والمعدود', () {
    const q = Nouns.question;
    expect(countOf(0, q), '0 أسئلة');
    expect(countOf(1, q), 'سؤال واحد');
    expect(countOf(1, Nouns.minute), 'دقيقة واحدة');
    expect(countOf(2, q), 'سؤالان');
    expect(countOf(2, q, oblique: true), 'سؤالين');
    expect(countOf(3, q), '3 أسئلة');
    expect(countOf(10, q), '10 أسئلة');
    expect(countOf(11, q), '11 سؤالاً');
    expect(countOf(15, q), '15 سؤالاً');
    expect(countOf(12, Nouns.point), '12 نقطة');
    expect(countOf(99, Nouns.word), '99 كلمة');
    expect(countOf(100, Nouns.word), '100 كلمة');
    expect(countOf(102, q), '102 سؤال');
    expect(countOf(805, Nouns.word), '805 كلمات');
    expect(countOf(820, q), '820 سؤالاً');
    expect(countOf(3, Nouns.minute), '3 دقائق');
    const d = Nouns.consecutiveDay;
    expect(countedForm(1, d), 'يوم متتالٍ');
    expect(countedForm(2, d), 'يومان متتاليان');
    expect(countedForm(7, d), 'أيام متتالية');
    expect(countedForm(30, d), 'يوماً متتالياً');
  });
}
