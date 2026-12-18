import '../../models/exam.dart';
import 'goethe_a1_01.dart';

/// كل الامتحانات التدريبية اللي محتواها جاهز. البقية تتعرض «قريباً».
abstract final class ExamCatalog {
  static const _exams = <PracticeExam>[goetheA1Exam01];

  /// الامتحانات الجاهزة الكل.
  static List<PracticeExam> get all => _exams;

  /// الامتحان رقم [number] (من 1 لـ [examsPerLevel])، ولا null كان مازال
  /// ما تكتبش.
  static PracticeExam? find(ExamFormat format, String levelCode, int number) {
    for (final e in _exams) {
      if (e.format == format &&
          e.levelCode == levelCode &&
          e.number == number) {
        return e;
      }
    }
    return null;
  }
}
