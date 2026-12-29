import '../../models/exam.dart';
import 'goethe_a1_01.dart';
import 'goethe_a1_02.dart';
import 'goethe_a2_01.dart';
import 'goethe_a2_02.dart';
import 'goethe_b1_01.dart';
import 'goethe_b1_02.dart';
import 'goethe_b2_01.dart';
import 'goethe_b2_02.dart';
import 'goethe_c1_01.dart';
import 'goethe_c1_02.dart';
import 'telc_a1_01.dart';
import 'telc_a2_01.dart';
import 'telc_b1_01.dart';
import 'telc_b2_01.dart';
import 'telc_c1_01.dart';
import 'osd_a1_01.dart';
import 'osd_a2_01.dart';
import 'osd_b1_01.dart';
import 'osd_b2_01.dart';
import 'osd_c1_01.dart';

/// الامتحانات التدريبية. اللي ما تكتبش ما يتعرضش.
abstract final class ExamCatalog {
  static const all = <PracticeExam>[
    goetheA1Exam01,
    goetheA1Exam02,
    goetheA2Exam01,
    goetheA2Exam02,
    goetheB1Exam01,
    goetheB1Exam02,
    goetheB2Exam01,
    goetheB2Exam02,
    goetheC1Exam01,
    goetheC1Exam02,
    telcA1Exam01,
    telcA2Exam01,
    telcB1Exam01,
    telcB2Exam01,
    telcC1Exam01,
    osdA1Exam01,
    osdA2Exam01,
    osdB1Exam01,
    osdB2Exam01,
    osdC1Exam01,
  ];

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
