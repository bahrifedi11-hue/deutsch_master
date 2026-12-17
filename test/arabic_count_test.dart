import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

/// العدد مع الاسم: رسائل ICU في `app_ar.arb` (`countX`، `countXOblique`،
/// `countXWord`)، بقواعد الجمع العربية في CLDR.
void main() {
  test('العدد والمعدود', () {
    final l = arL10n;
    expect(l.countQuestions(0), '0 أسئلة');
    expect(l.countQuestions(1), 'سؤال واحد');
    expect(l.countMinutes(1), 'دقيقة واحدة');
    expect(l.countQuestions(2), 'سؤالان');
    expect(l.countQuestionsOblique(2), 'سؤالين');
    expect(l.countQuestions(3), '3 أسئلة');
    expect(l.countQuestions(10), '10 أسئلة');
    expect(l.countQuestions(11), '11 سؤالاً');
    expect(l.countQuestions(15), '15 سؤالاً');
    expect(l.countPoints(12), '12 نقطة');
    expect(l.countWords(99), '99 كلمة');
    expect(l.countWords(100), '100 كلمة');
    expect(l.countQuestions(102), '102 سؤال');
    expect(l.countWords(805), '805 كلمات');
    expect(l.countQuestions(820), '820 سؤالاً');
    expect(l.countMinutes(3), '3 دقائق');
    expect(l.countSecondsOblique(7), '7 ثوانٍ');
    expect(l.countConsecutiveDaysWord(1), 'يوم متتالٍ');
    expect(l.countConsecutiveDaysWord(2), 'يومان متتاليان');
    expect(l.countConsecutiveDaysWord(7), 'أيام متتالية');
    expect(l.countConsecutiveDaysWord(30), 'يوماً متتالياً');
  });
}
