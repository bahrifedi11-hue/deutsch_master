// الواجهة بالفرنسية على الشاشات الصغار: حتى نص ما يتقصّ، وحتى عنوان مستوى
// ولا درس ما يقعد بالعربية. الخط Tajawal الحقيقي (خط التستات أعرض برشا).
import 'dart:io';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/screens/lesson/lesson_screen.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_card.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:deutsch_master/widgets/continue_card.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

final en = lookupAppLocalizations(const Locale('en'));
final fr = lookupAppLocalizations(const Locale('fr'));
final _arabic = RegExp(r'[\u0600-\u06FF]');

/// التطبيق بالفرنسية، والطالب بدا من A2 (بلا ترجمة محتوى: [useUntranslatedA2]).
Future<ProgressController> pumpFrench(
  WidgetTester tester, {
  double width = 360,
  double textScale = 1,
  AppLanguage language = AppLanguage.french,
}) async {
  if (language == AppLanguage.french) useUntranslatedA2();
  final c = await pumpApp(tester, {'placement.level': 'A2'});
  tester.view.physicalSize = Size(width * 3, 2400);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  c.developerMode = true;
  await tester.runAsync(() => c.setLanguage(language));
  await tester.pumpAndSettle();
  addTearDown(() => c.developerMode = false);
  return c;
}

Future<void> openTab(WidgetTester tester, String label) async {
  await tester.tap(
    find.descendant(of: find.byType(AppNavBar), matching: find.text(label)),
  );
  await tester.pumpAndSettle();
}

/// النصوص الظاهرة على الشاشة المقصوصة (بـ«…» ولا بعدد السطور).
Iterable<String> truncated(WidgetTester tester) => tester
    .renderObjectList<RenderParagraph>(find.byType(RichText))
    .where((p) => p.hasSize && p.didExceedMaxLines)
    .map((p) => p.text.toPlainText());

/// يمرّ على صفحة التبويب الكل من فوق لتحت وينادي [check] في كل بلاصة.
Future<void> forEachScreenful(WidgetTester tester, VoidCallback check) async {
  final list = find
      .byWidgetPredicate((w) => w is Scrollable && w.axis == Axis.vertical)
      .hitTestable()
      .first;
  for (var i = 0; i < 180; i++) {
    check();
    final position = tester.state<ScrollableState>(list).position;
    if (position.pixels >= position.maxScrollExtent) {
      return;
    }
    await tester.drag(list, const Offset(0, -500));
    await tester.pumpAndSettle();
  }
  fail('ما وصلناش لآخر الصفحة');
}

void main() {
  setUpAll(() async {
    final loader = FontLoader('Tajawal');
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (!f.path.endsWith('.ttf')) continue;
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  // 412: عرض أغلب الهواتف الجديدة، والشارات فيه عمودين.
  for (final (width, scale) in [
    (320.0, 1.0),
    (360.0, 1.0),
    (360.0, 1.3),
    (412.0, 1.0),
    (412.0, 1.3),
  ]) {
    testWidgets('العربية: حتى نص ما يتقصّ: عرض $width، خط ×$scale', (
      tester,
    ) async {
      await pumpFrench(
        tester,
        width: width,
        textScale: scale,
        language: AppLanguage.arabic,
      );
      for (final tab in [
        arL10n.navHome,
        arL10n.navLearn,
        arL10n.navExams,
        arL10n.navProgress,
        arL10n.navProfile,
      ]) {
        await openTab(tester, tab);
        await forEachScreenful(
          tester,
          () => expect(truncated(tester), isEmpty, reason: tab),
        );
      }
    });

    testWidgets('حتى نص ما يتقصّ: عرض $width، خط ×$scale', (tester) async {
      await pumpFrench(tester, width: width, textScale: scale);
      for (final tab in [
        fr.navHome,
        fr.navLearn,
        fr.navExams,
        fr.navProgress,
        fr.navProfile,
      ]) {
        await openTab(tester, tab);
        await forEachScreenful(
          tester,
          () => expect(truncated(tester), isEmpty, reason: tab),
        );
      }
    });

    testWidgets('الإنجليزية: حتى نص ما يتقصّ: عرض $width، خط ×$scale', (
      tester,
    ) async {
      await pumpFrench(
        tester,
        width: width,
        textScale: scale,
        language: AppLanguage.english,
      );
      for (final tab in [
        en.navHome,
        en.navLearn,
        en.navExams,
        en.navProgress,
        en.navProfile,
      ]) {
        await openTab(tester, tab);
        await forEachScreenful(
          tester,
          () => expect(truncated(tester), isEmpty, reason: tab),
        );
      }
    });

    for (final (language, l10n) in [
      (AppLanguage.arabic, arL10n),
      (AppLanguage.french, fr),
      (AppLanguage.english, en),
    ]) {
      testWidgets('تقرير الأسبوع (${language.name}): '
          'عرض $width، خط ×$scale', (tester) async {
        final c = await pumpFrench(
          tester,
          width: width,
          textScale: scale,
          language: language,
        );
        // بنشاط، باش يظهرو السطور موش «لا يوجد نشاط».
        await c.recordAnswer(
          a0Alphabet,
          LessonPart.grammar,
          a0Alphabet.exercises.firstWhere((e) => e is MultipleChoiceExercise),
          correct: true,
        );
        await openTab(tester, l10n.navProgress);
        final card = find.byKey(const ValueKey('weekly-report'));
        await scrollTo(tester, card);
        Finder inCard(String text) =>
            find.descendant(of: card, matching: find.text(text));
        final title = inCard(l10n.weeklyTitle);
        final range = inCard(l10n.weeklyRange('30/11', '03/12'));
        expect(
          tester.getRect(range).top,
          greaterThanOrEqualTo(tester.getRect(title).bottom),
        );
        for (final label in [
          l10n.weeklyLessons,
          l10n.weeklyWords,
          l10n.weeklyXp,
        ]) {
          expect(inCard(label), findsOneWidget);
        }
        expect(truncated(tester), isEmpty);
      });
    }

    testWidgets('مربّعات الامتحانات: عرض $width، خط ×$scale', (tester) async {
      await pumpFrench(tester, width: width, textScale: scale);
      await openTab(tester, fr.navExams);
      final tile = find.byKey(const ValueKey('exam-goethe-A1-10'));
      await scrollTo(tester, tile);
      await tester.ensureVisible(tile);
      await tester.pumpAndSettle();
      final caption = find.descendant(
        of: tile,
        matching: find.text(fr.comingSoonShort),
      );
      expect(caption, findsOneWidget);
      final text = tester.getRect(caption);
      final box = tester.getRect(tile);
      expect(text.left, greaterThan(box.left + 1.5));
      expect(text.right, lessThan(box.right - 1.5));
      expect(text.bottom, lessThan(box.bottom - 1.5));
      // يقعد يتقرا: ما يصغرش تحت 9 نقاط.
      final shrink =
          text.width / tester.renderObject<RenderBox>(caption).size.width;
      expect(11 * scale * shrink, greaterThanOrEqualTo(9));
    });

    testWidgets('بطاقة المتابعة: عرض $width، خط ×$scale', (tester) async {
      await pumpFrench(tester, width: width, textScale: scale);
      final title = find.text(fr.continueTitle);
      final badge = find.descendant(
        of: find.byType(ContinueCard),
        matching: find.byType(LevelCodeBadge),
      );
      final gap = tester.getRect(badge).left - tester.getRect(title).right;
      expect(gap, greaterThanOrEqualTo(8));
    });
  }

  testWidgets('الدرس الجاي ما تترجمش: «Traduction en cours» بلا زرّ', (
    tester,
  ) async {
    final c = await pumpFrench(tester);
    expect(c.nextLesson!.lesson.id, 'a2-01-dative-articles');
    final card = find.byType(ContinueCard);
    Finder inCard(Finder f) => find.descendant(of: card, matching: f);
    expect(inCard(find.text(fr.inTranslation)), findsOneWidget);
    expect(inCard(find.byType(FilledButton)), findsNothing);
    expect(
      inCard(find.textContaining('Le datif : les articles')),
      findsOneWidget,
    );
    await tapVisible(tester, card);
    expect(find.byType(LessonScreen), findsNothing);

    // بالعربية: الزرّ يرجع.
    await tester.runAsync(() => c.setLanguage(AppLanguage.arabic));
    await tester.pumpAndSettle();
    expect(inCard(find.byType(FilledButton)), findsOneWidget);
  });

  testWidgets('المستويات وعناوين الدروس الكل بالفرنسية', (tester) async {
    final c = await pumpFrench(tester);
    for (final level in c.levelDefinitions) {
      expect(_arabic.hasMatch('${level.title}${level.description}'), isFalse);
      for (final l in level.lessons) {
        expect(_arabic.hasMatch(l.title), isFalse, reason: l.id);
        // العنوان برك: محتوى A2 يقعد مقفول.
        if (level.code == 'A2') {
          expect(c.isTranslated(l.id), isFalse, reason: l.id);
        }
      }
    }
    for (final tab in [fr.navHome, fr.navLearn, fr.navExams]) {
      await openTab(tester, tab);
      await forEachScreenful(tester, () {
        final texts = tester
            .renderObjectList<RenderParagraph>(
              find.byType(RichText).hitTestable(),
            )
            .map((p) => p.text.toPlainText());
        expect(texts.where(_arabic.hasMatch), isEmpty, reason: tab);
      });
    }
    expect(Course.levels[1].title, isNot(c.levelDefinitions[1].title));
  });
}
