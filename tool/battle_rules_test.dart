// يكتب مفاتيح تصحيح المعارك في firestore.rules بعد أي تبديل في أسئلة التحدّي:
//
//   flutter test tool/battle_rules_test.dart
//
// ومن بعد القواعد تتنشر من جديد، وإلا نتائج المجموعات المتبدّلة تترفض.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../test/support/battle_rules.dart';

void main() {
  test('battle keys', () {
    final file = File('firestore.rules');
    final rules = file.readAsStringSync().replaceAll('\r\n', '\n');
    file.writeAsStringSync(withBattleKeys(rules));
  });
}
