// مفاتيح تصحيح المعارك في firestore.rules نفسها متاع أسئلة التحدّي. رسب؟
// `flutter test tool/battle_rules_test.dart`، والقواعد تتنشر من جديد.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'support/battle_rules.dart';

void main() {
  test('المفاتيح في القواعد متّفقة مع الأسئلة', () {
    final rules = File('firestore.rules')
        .readAsStringSync()
        .replaceAll('\r\n', '\n');
    expect(withBattleKeys(rules), rules);
  });
}
