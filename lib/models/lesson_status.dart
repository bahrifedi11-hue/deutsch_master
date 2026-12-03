enum LessonStatus {
  completed,
  unlocked,
  locked,

  /// الدرس اللي قبلو مكتمل، لكن الطالب وصل للحدّ اليومي (درسين جداد):
  /// يتفتح غدوة.
  tomorrow,
}
