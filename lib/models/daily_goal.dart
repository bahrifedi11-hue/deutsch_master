/// هدف اليوم في الرئيسية: حوايج تتكمّل بالحق، موش دقايق (التطبيق ما يقيسش
/// وقت الدراسة).
library;

enum DailyGoalItem {
  /// درس كمل اليوم.
  lesson,

  /// راجع البطاقات اليوم.
  review,

  /// نص ولا استماع ولا محادثة ولا كتابة اليوم.
  task,
}

/// حوايج اليوم وشنوّة كمل منهم. الحاجة اللي ما فماش كيفاش تتعمل اليوم (ما
/// فماش بطاقات، ولا الدروس كملت) ما تدخلش، باش الهدف ديما ينجم يكمل.
class DailyGoal {
  const DailyGoal(this.items);

  final List<(DailyGoalItem, bool)> items;

  int get doneCount => items.where((e) => e.$2).length;

  bool get isComplete => items.isNotEmpty && doneCount == items.length;
}
