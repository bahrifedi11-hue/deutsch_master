import '../models/writing.dart';
import 'writing/schreiben_a1_1.dart';
import 'writing/schreiben_a1_2.dart';
import 'writing/schreiben_a2_1.dart';
import 'writing/schreiben_a2_2.dart';
import 'writing/schreiben_b1_1.dart';
import 'writing/schreiben_b1_2.dart';
import 'writing/schreiben_b1_3.dart';
import 'writing/schreiben_b2_1.dart';
import 'writing/schreiben_b2_2.dart';
import 'writing/schreiben_c1_1.dart';
import 'writing/schreiben_c1_2.dart';

/// مهام الكتابة (Schreiben)، حسب المستوى والجزء.
abstract final class WritingCatalog {
  static const all = <WritingPart>[
    schreibenA1Part1,
    schreibenA1Part2,
    schreibenA2Part1,
    schreibenA2Part2,
    schreibenB1Part1,
    schreibenB1Part2,
    schreibenB1Part3,
    schreibenB2Part1,
    schreibenB2Part2,
    schreibenC1Part1,
    schreibenC1Part2,
  ];
}
