// حتى نص عربي في التطبيق ما فيهوش دارجة: المحتوى، الواجهة، الإشعارات،
// شاشات المطوّر، ملفات النظام، وبطاقة المتجر. التقرير:
// `flutter test tool/arabic_review_test.dart`.
import 'package:flutter_test/flutter_test.dart';

import 'support/arabic_review.dart';

void main() {
  test('السكريبت يلقى الدارجة، وما يغلطش في الفصحى', () {
    for (final text in [
      'اكتب الجملة باش تنجح',
      'عندك برشا كلمات',
      'توّا تبدأ الرحلة',
      'شنوّة معنى الكلمة؟',
      'فمّا كلمة جديدة',
      'هذا ماهوش صحيح',
      'يزّي من الخطأ',
      'سؤال واحد برك',
      'كيفاش تقول هذا؟',
      'علاش الجواب خاطئ؟',
      'باهي! أحسنت',
      'ياسر من الأخطاء هنا وبرشا',
      'ما فماش كلمات',
      'ما يعرفش الجواب',
      'والدرس متاع اليوم',
      'عايز أتعلّم',
      'شو معنى الكلمة؟',
    ]) {
      expect(dialectIn(text), isNotEmpty, reason: text);
    }
    for (final text in [
      'قفز الأطفال في برك الماء.',
      'منذ ذلك الحين أتعلّم كل يوم.',
      'كثيراً ما نتناقش حتى الليل.',
      'النجم مريض.',
      'خاطر بكل ماله.',
      'هل يعطيك المدير وقتاً؟',
      'لم يكن ياسر في البيت.',
      'ما اسمك؟ وماذا تعمل؟',
    ]) {
      expect(dialectIn(text), isEmpty, reason: text);
    }
  });

  final texts = arabicTexts();

  test('كل المصادر تتقرا', () {
    expect(texts.values.fold(0, (n, m) => n + m.length), greaterThan(47000));
    expect(texts.length, greaterThanOrEqualTo(16));
  });

  test('ما فماش دارجة', () {
    expect({for (final m in findDialect(texts).values) ...m}, isEmpty);
  });
}
