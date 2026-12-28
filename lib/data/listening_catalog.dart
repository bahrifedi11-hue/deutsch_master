import '../models/listening.dart';
import 'listening/a1_listening.dart';
import 'listening/a2_listening.dart';
import 'listening/b1_listening.dart';
import 'listening/b2_listening.dart';
import 'listening/c1_listening.dart';

/// تمارين الاستماع بالترتيب، مستوى بمستوى.
abstract final class ListeningCatalog {
  static const List<ListeningUnit> all = [
    ...a1Listening,
    ...a2Listening,
    ...b1Listening,
    ...b2Listening,
    ...c1Listening,
  ];
}
