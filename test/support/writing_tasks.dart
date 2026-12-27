// مهام الكتابة في الخادم (`functions/src/writing_tasks.ts`): تتولّد من
// `WritingCatalog`، فالتطبيق يبعث المعرّف برك وما ينجمش يكتب المطلوب.
import 'dart:convert';

import 'package:deutsch_master/data/writing_catalog.dart';
import 'package:deutsch_master/models/writing.dart';

String writingTasksSource() {
  final out = StringBuffer()
    ..writeln(
      '// يتولّد: flutter test tool/writing_tasks_test.dart. ما تبدّلوش باليد.',
    )
    ..writeln()
    ..writeln('export interface WritingTask {')
    ..writeln('  level: "A1" | "A2" | "B1" | "B2" | "C1";')
    ..writeln('  part: number;')
    ..writeln('  minWords: number;')
    ..writeln('  maxWords: number;')
    ..writeln('  requiredWords: number;')
    ..writeln('  task: string;')
    ..writeln('}')
    ..writeln()
    ..writeln('export const writingTasks: Record<string, WritingTask> = {');
  for (final part in WritingCatalog.all) {
    // الاستمارة يصحّحها التطبيق.
    if (part.kind == WritingKind.form) continue;
    for (final unit in part.units) {
      final task = [
        unit.situation.german,
        ?unit.quote,
        for (final p in unit.points) '- ${p.german}',
      ].join('\n');
      out
        ..writeln('  ${jsonEncode(unit.id)}: {')
        ..writeln(
          '    level: ${jsonEncode(part.levelCode)}, part: ${part.number}, '
          'minWords: ${part.minWords}, maxWords: ${part.maxWords}, '
          'requiredWords: ${part.requiredWords},',
        )
        ..writeln('    task: ${jsonEncode(task)},')
        ..writeln('  },');
    }
  }
  out.writeln('};');
  return out.toString();
}
