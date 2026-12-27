// مفاتيح تصحيح المعارك في `firestore.rules`: تتولّد من `ChallengeCatalog`،
// والقواعد تصحّح بيها الأجوبة. التطبيق ما ينجمش يقراها.
import 'package:deutsch_master/data/challenge_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/challenge.dart';

const battleKeysBegin = '    // <battle-keys> (tool/battle_rules_test.dart)\n';
const battleKeysEnd = '    // </battle-keys>\n';

/// أرقام الأجوبة الصحيحة في كل مجموعة، بترتيب أسئلتها.
String battleKeys() {
  final l10n = lookupAppLocalizations(AppLanguage.arabic.locale);
  final out = StringBuffer();
  for (final level in challengeLevels) {
    out
      ..writeln('    function battleKeys$level() {')
      ..writeln('      return {');
    for (final set in ChallengeCatalog.forLevel(level)) {
      final answers = ChallengeCatalog.questions(
        set,
        Course.levels,
        l10n,
      ).map((q) => q.answerIndex).join(',');
      out.writeln("        '${set.id}': '$answers',");
    }
    out
      ..writeln('      };')
      ..writeln('    }');
  }
  // بلا فاصلة بعد آخر عنصر.
  return '$out'.replaceAll("',\n      };", "'\n      };");
}

/// [rules] بالمفاتيح الجديدة.
String withBattleKeys(String rules) {
  final from = rules.indexOf(battleKeysBegin) + battleKeysBegin.length;
  final to = rules.indexOf(battleKeysEnd);
  if (from < battleKeysBegin.length || to < from) {
    throw StateError('battle-keys');
  }
  return rules.replaceRange(from, to, battleKeys());
}
