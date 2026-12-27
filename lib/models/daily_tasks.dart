/// مهمّة جديدة في النهار لكل مهارة (القراءة، المحادثة، الكتابة).
/// حسابات برك: العدد يتحسب من أيام الإكمال المحفوظة، فما فماش عدّاد جديد
/// يتزامن، والطالب يلقى نفس الشي على كل هاتف.
library;

import 'day.dart';

/// أقصى عدد مهام جديدة تستنّى الطالب في كل مهارة، مهما طال غيابو.
const dailyMaxWaiting = 2;

/// قدّاش مهمّة جديدة مفتوحة اليوم: وحدة من [start]، ووحدة كل نهار جديد
/// ([dailyMaxWaiting] على الأكثر)، ناقص اللي كملت ([done]).
///
/// يوم إكمال بعد [today] يعني الساعة كانت مقدّمة ورجعت: ما يتفتح شي حتى
/// يفوت اليوم هاذاك. فتقديم الساعة ياخذ من أيام جاية وما يربّح شي.
int dailyAvailable({
  required Day today,
  required Day start,
  required Iterable<Day> done,
}) {
  final days = done.toList()..sort();
  var last = days.isNotEmpty && days.first <= start ? days.first : start;
  if (today.compareTo(last) < 0) return 0;
  var open = 1;
  void advance(Day day) {
    open += day.daysSince(last);
    if (open > dailyMaxWaiting) open = dailyMaxWaiting;
    last = day;
  }

  for (final day in days) {
    advance(day);
    // قبل القاعدة هذي كان ينجم يكمّل برشا في نهار: ما نحاسبوهش عليهم.
    if (open > 0) open--;
  }
  if (today.compareTo(last) < 0) return 0;
  advance(today);
  return open;
}

/// مهام مهارة في مستوى، كيف تتعرض اليوم.
class DailyTasks<T> {
  const DailyTasks({
    required this.today,
    required this.done,
    required this.upcoming,
  });

  /// يقسم [all] (بالترتيب): الأوائل اللي ما كملوش و[canOpen] تقبلهم هوما
  /// مهام اليوم، [available] على الأكثر (null = الكل، وضع المطوّر).
  factory DailyTasks.of(
    Iterable<T> all, {
    required int? available,
    required bool Function(T) isDone,
    required bool Function(T) canOpen,
  }) {
    final today = <T>[], done = <T>[], upcoming = <T>[];
    for (final item in all) {
      if (isDone(item)) {
        done.add(item);
      } else if (available == null ||
          (today.length < available && canOpen(item))) {
        today.add(item);
      } else {
        upcoming.add(item);
      }
    }
    return DailyTasks(today: today, done: done, upcoming: upcoming);
  }

  /// «مهمّة اليوم» (زوز كي غاب نهار).
  final List<T> today;

  /// كملت: تتعاود وقتاش يحبّ.
  final List<T> done;

  /// مازالت مقفولة.
  final List<T> upcoming;

  int get total => today.length + done.length + upcoming.length;

  /// اللي مازال ما كملش.
  int get remaining => today.length + upcoming.length;
}
