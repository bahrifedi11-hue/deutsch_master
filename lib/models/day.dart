/// يوم بلا ساعة، للحدّ اليومي والمراجعة والأسابيع.
class Day implements Comparable<Day> {
  Day(int year, int month, int day) : _utc = DateTime.utc(year, month, day);

  factory Day.of(DateTime time) => Day(time.year, time.month, time.day);

  /// `2026-12-03`.
  factory Day.parse(String text) {
    final [y, m, d] = text.split('-').map(int.parse).toList();
    return Day(y, m, d);
  }

  final DateTime _utc;

  Day addDays(int days) => Day(_utc.year, _utc.month, _utc.day + days);

  /// يوم الأسبوع بـ [DateTime.weekday] (1 = الاثنين).
  int get weekday => _utc.weekday;

  /// «03/12».
  String get shortLabel =>
      '${_utc.day.toString().padLeft(2, '0')}/'
      '${_utc.month.toString().padLeft(2, '0')}';

  int daysSince(Day other) => _utc.difference(other._utc).inDays;

  @override
  String toString() =>
      '${_utc.year.toString().padLeft(4, '0')}-'
      '${_utc.month.toString().padLeft(2, '0')}-'
      '${_utc.day.toString().padLeft(2, '0')}';

  @override
  int compareTo(Day other) => _utc.compareTo(other._utc);

  bool operator <=(Day other) => compareTo(other) <= 0;

  @override
  bool operator ==(Object other) => other is Day && other._utc == _utc;

  @override
  int get hashCode => _utc.hashCode;
}
