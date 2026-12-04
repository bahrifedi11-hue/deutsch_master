/// مستوى من مستويات الإطار الأوروبي (A0 … C1).
class Level {
  const Level({
    required this.code,
    required this.title,
    required this.description,
    required this.completedLessons,
    required this.totalLessons,
    required this.passedExams,
    required this.totalExams,
    required this.isUnlocked,
    required this.isPassed,
  });

  /// رمز المستوى، مثلاً "A1".
  final String code;

  /// اسم المستوى بالعربية.
  final String title;

  /// وصف قصير لما يتعلّمه المستخدم في هذا المستوى.
  final String description;

  final int completedLessons;
  final int totalLessons;

  /// الامتحانات الشاملة اللي نجح فيها، من [totalExams].
  final int passedExams;
  final int totalExams;

  final bool isUnlocked;

  /// نجح في الامتحانات الشاملة متاع المستوى.
  final bool isPassed;

  /// نسبة الدروس المكتملة بين 0.0 و 1.0.
  double get progress =>
      totalLessons == 0 ? 0 : completedLessons / totalLessons;

  int get progressPercent => (progress * 100).round();

  /// كمّل الدروس الكل وما نجحش في الامتحانات بعد: النسبة وحدها (100%)
  /// تغلّط، فنورّيو الدروس والامتحانات.
  bool get awaitingExams =>
      totalLessons > 0 && completedLessons == totalLessons && !isPassed;

  /// «الدروس 35/35 · الامتحانات 3/10».
  String get countsLabel =>
      'الدروس $completedLessons/$totalLessons · '
      'الامتحانات $passedExams/$totalExams';
}
