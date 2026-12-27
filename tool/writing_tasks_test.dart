// يكتب مهام الكتابة للخادم بعد أي تبديل في lib/data/writing/:
//
//   flutter test tool/writing_tasks_test.dart
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../test/support/writing_tasks.dart';

void main() {
  test('writing tasks', () {
    File('functions/src/writing_tasks.ts')
        .writeAsStringSync(writingTasksSource());
  });
}
