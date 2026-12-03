import 'day.dart';

/// حالة كلمة في المراجعة بالتكرار المتباعد (نظام صناديق Leitner): كل مرة
/// يتذكّرها الطالب تطلع لصندوق أعلى وتتأخّر مراجعتها أكثر، وكي ينساها ترجع
/// للأول.
class WordReview {
  const WordReview({required this.box, required this.due});

  /// كلمة جديدة: تتراجع اليوم.
  WordReview.fresh(Day today) : box = 0, due = today;

  /// الأيام قبل المراجعة الجاية، حسب الصندوق الجديد (1…6).
  static const intervals = [1, 2, 4, 8, 16, 32];

  /// من الصندوق هذا وفوق، الكلمة «محفوظة» (تذكّرها 3 مرات متتالية على
  /// أيام مختلفة).
  static const masteredBox = 3;

  final int box;
  final Day due;

  bool get isMastered => box >= masteredBox;

  bool isDue(Day today) => due <= today;

  WordReview remembered(Day today) {
    final b = box >= intervals.length ? intervals.length : box + 1;
    return WordReview(box: b, due: today.addDays(intervals[b - 1]));
  }

  /// نسيها: ترجع للصندوق 0 وتتراجع غدوة.
  WordReview forgotten(Day today) => WordReview(box: 0, due: today.addDays(1));

  Map<String, Object> toJson() => {'box': box, 'due': '$due'};

  static WordReview fromJson(Map<String, Object?> json) => WordReview(
    box: json['box']! as int,
    due: Day.parse(json['due']! as String),
  );
}
