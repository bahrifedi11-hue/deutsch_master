import '../../models/exam.dart';
import 'goethe_a1_01.dart';

/// الامتحانات التدريبية. اللي ما تكتبش ما يتعرضش.
abstract final class ExamCatalog {
  static const all = <PracticeExam>[goetheA1Exam01];

  /// الصيغ اللي عندها امتحان على الأقل.
  static final List<ExamFormat> formats = [
    for (final f in ExamFormat.values)
      if (all.any((e) => e.format == f)) f,
  ];

  /// امتحانات [format] في المستوى، بالترتيب.
  static List<PracticeExam> of(ExamFormat format, String levelCode) => [
    for (final e in all)
      if (e.format == format && e.levelCode == levelCode) e,
  ];
}
