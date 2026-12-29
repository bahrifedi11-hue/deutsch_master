import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/data/lessons/a0_greetings.dart';
import 'package:deutsch_master/widgets/brand.dart';
import 'package:deutsch_master/widgets/german_text.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  testWidgets('الواجهة RTL وفيها الشريط السفلي والصفحة الرئيسية', (
    tester,
  ) async {
    await pumpApp(tester, undecidedPlacement);

    final direction = Directionality.of(
      tester.element(find.byType(Scaffold).first),
    );
    expect(direction, TextDirection.rtl);

    for (final label in ['الرئيسية', 'تعلّم', 'امتحانات', 'تقدّمي', 'حسابي']) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('تابع من حيث توقّفت'), findsOneWidget);
    // ما قرّرش بعد: يتعرض عليه اختبار تحديد المستوى، وA0 على 0% والبقية
    // مقفولين.
    expect(find.byKey(const ValueKey('placement-offer')), findsOneWidget);
    await scrollTo(tester, find.text('0%'));
    expect(find.text('0%'), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsWidgets);
  });

  testWidgets('النص الألماني يتعرض LTR', (tester) async {
    await pumpApp(tester);
    final title = tester.widget<Text>(
      find.descendant(
        of: find.byType(GermanText),
        matching: find.text(a0Alphabet.titleGerman),
      ),
    );
    expect(title.textDirection, TextDirection.ltr);
  });

  testWidgets('النسب في خريطة المستويات من التقدّم المحفوظ', (tester) async {
    await pumpApp(tester, {
      'progress.completed_lessons': [a0Alphabet.id],
    });
    // بطاقة «كمّل» تورّي الدرس الثاني.
    expect(find.text(a0Greetings.titleGerman), findsOneWidget);
    // درس من 10.
    await scrollTo(tester, find.text('10%'));
    expect(find.text('10%'), findsOneWidget);
  });

  testWidgets('الخريطة: دروس كاملة من غير امتحانات ما تورّيش 100%', (
    tester,
  ) async {
    final a1 = Course.levels[1].lessons;
    await pumpApp(tester, {
      'progress.completed_lessons': [
        for (final l in Course.levels.first.lessons) l.id,
        // دروس A1 مكتملة (مثلاً بوضع المطوّر) والمستوى مازال مقفول.
        for (final l in a1) l.id,
      ],
    });
    await scrollTo(tester, find.text('الدروس 10/10 · الامتحانات 0/10'));
    expect(find.text('100%'), findsNothing);
    expect(find.text('الدروس 10/10 · الامتحانات 0/10'), findsOneWidget);
    await scrollTo(
      tester,
      find.text('الدروس ${a1.length}/${a1.length} · الامتحانات 0/10'),
    );
    expect(find.text('100%'), findsNothing);
    expect(
      find.text('الدروس ${a1.length}/${a1.length} · الامتحانات 0/10'),
      findsOneWidget,
    );
    expect(
      find.text('يُفتح بعد النجاح في امتحانات المستوى السابق'),
      findsWidgets,
    );
  });

  testWidgets('زرّ «كمّل» يحلّ الدرس اللي وقف فيه الطالب', (tester) async {
    await pumpApp(tester, {
      'progress.completed_lessons': [a0Alphabet.id],
    });
    await tapVisible(tester, find.text('تابع'));
    expect(find.text(a0Greetings.title), findsWidgets);
    expect(find.text('الدرس 2'), findsOneWidget);
    expect(find.byKey(const ValueKey('stage-grammar-study')), findsOneWidget);
  });

  testWidgets('التنقّل لتبويب الامتحانات يعرض عنوانها', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('امتحانات'));
    await tester.pumpAndSettle();

    // العنوان يظهر في الـ AppBar وفي الشريط السفلي.
    expect(find.text('امتحانات'), findsNWidgets(2));
  });

  testWidgets('اللوغو مكتوب «Deutsch Master» كيف اسم التطبيق', (tester) async {
    await pumpApp(tester);
    final logo = find.byType(BrandLogo);
    expect(logo, findsWidgets);
    final texts = tester
        .widgetList<RichText>(
          find.descendant(of: logo.first, matching: find.byType(RichText)),
        )
        .map((t) => t.text.toPlainText());
    expect(texts, contains('Deutsch Master'));
    expect(find.bySemanticsLabel('Deutsch Master'), findsWidgets);
  });
}
