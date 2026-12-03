/// مستوى من مستويات الإطار الأوروبي (A0 … C1).
class Level {
  const Level({
    required this.code,
    required this.title,
    required this.description,
    required this.progress,
    required this.isUnlocked,
  });

  /// رمز المستوى، مثلاً "A1".
  final String code;

  /// اسم المستوى بالعربية.
  final String title;

  /// وصف قصير لما يتعلّمه المستخدم في هذا المستوى.
  final String description;

  /// نسبة التقدّم بين 0.0 و 1.0.
  final double progress;

  final bool isUnlocked;

  int get progressPercent => (progress * 100).round();
}
