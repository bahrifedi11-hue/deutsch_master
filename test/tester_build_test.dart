// أوّل نسخة للمجرّبين (و«DM Preview»، tool/build_preview.ps1): بلا حسابات،
// وبلا ذكاء اصطناعي ولا اشتراك، وبالعربية برك. `main` في release ما يعطيش
// لا حساب ولا اشتراك، كيف `pumpApp` هنا بلا معاملات.
import 'dart:io';

import 'package:deutsch_master/app_features.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  test('المفاتيح مطفية، والفرنسية والإنجليزية مقفولين', () {
    expect(AppFeatures.ai, isFalse);
    expect(AppFeatures.subscription, isFalse);
    expect(openLanguages, {AppLanguage.arabic});
  });

  test('release بلا حسابات', () {
    expect(
      File('lib/services/firebase_config.dart').readAsStringSync(),
      contains('kReleaseMode ? null : _dev'),
    );
  });

  test('«DM Preview» تتبدّل بالاسم والمعرّف برك، ومطفية من الأصل', () {
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    expect(
      gradle,
      contains('applicationId = "com.deutschmaster.deutsch_master"'),
    );
    expect(
      gradle,
      contains('manifestPlaceholders["appLabel"] = "Deutsch Master"'),
    );
    expect(gradle, contains('gradleProperty("dmPreview").orNull == "true"'));
    expect(
      File('android/gradle.properties').readAsStringSync(),
      isNot(contains('dmPreview')),
    );
  });

  testWidgets('حتى تبويب ما يذكر حساب ولا ترتيب ولا معارك ولا اشتراك', (
    tester,
  ) async {
    // طالب في A1: التحدّي مفتوح، والمعارك كانت تظهر تحتو كان فما حسابات.
    final a0 = Course.levels.first;
    await pumpApp(tester, {
      'progress.completed_lessons': [for (final l in a0.lessons) l.id],
      'placement.level': 'A1',
    });
    // طويلة: كل بطاقات التبويب مبنية، بلا سكرول.
    tester.view.physicalSize = const Size(400 * 3, 12000 * 3);
    await tester.pumpAndSettle();
    final hidden = RegExp(
      'ترتيب الشرف|المعارك|الدخول|عندي حساب|اشتراك|الذكاء الاصطناعي',
    );
    for (final tab in ['الرئيسية', 'تعلّم', 'امتحانات', 'تقدّمي', 'حسابي']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      final found = [
        for (final t in tester.widgetList<RichText>(find.byType(RichText)))
          if (hidden.hasMatch(t.text.toPlainText())) t.text.toPlainText(),
      ];
      expect(found, isEmpty, reason: tab);
      if (tab == 'تعلّم') {
        expect(find.text('التحدّي ضدّ الوقت'), findsWidgets);
      }
      for (final key in ['account-tile', 'leaderboard-tile']) {
        expect(find.byKey(ValueKey(key)), findsNothing, reason: tab);
      }
    }
  });
}
