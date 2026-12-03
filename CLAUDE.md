# DeutschMaster

تطبيق Flutter لتعلّم اللغة الألمانية، موجّه للناطقين بالعربية. المسار يمشي على مستويات الإطار الأوروبي: A0 ← A1 ← A2 ← B1 ← B2 ← C1، وكل مستوى يتفتح بعد إكمال اللي قبلو.

## الحالة الحالية

- ما فماش Firebase ولا backend توّا. محتوى الكورس في `lib/data/course.dart` و`lib/data/lessons/`، وتقدّم الطالب يتحفظ على الهاتف بـ`shared_preferences`.
- A0 فيه 3 دروس كاملين: الحروف والنطق، التحية، والتعارف. بقية المستويات ما فيهمش دروس بعد.
- التبويبات: الرئيسية وتعلّم (مكتملين)، امتحانات / حسابي (صفحات فارغة فيها العنوان برك).
- الدرس: شرح ← أمثلة ← تمارين (اختيار من متعدد، إكمال الفراغ، ترتيب الكلمات) ← اختبار 5 أسئلة. 80% ولا أكثر يكمّل الدرس ويفتح اللي بعدو.

## قواعد أساسية

- **كل نص يشوفو الطالب (الواجهة ومحتوى الدروس) بالعربية الفصحى البسيطة**، موش باللهجة.
- **لغة الواجهة عربية والاتجاه RTL.** `MaterialApp` مضبوط على `locale: Locale('ar')`، فالاتجاه يجي وحدو. استعمل `EdgeInsetsDirectional` و`AlignmentDirectional` و`start/end` بدل `left/right` كي يكون الاتجاه مهم.
- **كل نص ألماني يتعرض بـ`GermanText`** (`lib/widgets/german_text.dart`)، اللي يفرض LTR باش الترقيم يقعد في بلاصتو («Wie heißt du?»). للنص العربي اللي فيه كلمات ألمانية استعمل `MixedText`، وحطّ الألماني بين `[[` و`]]` في المحتوى.
- رموز المستويات (A0، B1…) تُعرض بـ`textDirection: TextDirection.ltr`.
- **Material يجي من `package:material_ui/material_ui.dart`** وليس من `package:flutter/material.dart` (نسخة Flutter هذي تفصل Material في package). هو اللي يصدّر `GlobalMaterialLocalizations` كذلك، فما تزيدش `flutter_localizations` (يعمل تعارض في الأسماء).
- الخط: **Tajawal** (يدعم العربي واللاتيني)، مضمَّن في `assets/fonts/` (أوزان 400/500/700، رخصة OFL). ما يحتاجش إنترنت.
- الألوان كلها في `lib/theme/app_colors.dart`، والثيم في `lib/theme/app_theme.dart`. ما تكتبش ألوان مباشرة في الـ widgets.

## هيكل `lib/`

```
lib/
  main.dart                 نقطة الدخول: يحمّل التقدّم المحفوظ ومن بعد runApp
  app.dart                  MaterialApp: الثيم، اللغة، RTL
  theme/                    app_colors.dart، app_theme.dart
  models/                   Level، Lesson، Exercise (sealed)، LessonStatus
  data/course.dart          المستويات ودروسها بالترتيب
  data/lessons/             محتوى كل درس (ملف لكل درس)
  data/progress_store.dart  الحفظ بـ shared_preferences
  state/progress_controller.dart  ChangeNotifier يحسب الحالات والنسب + ProgressScope
  screens/
    main_shell.dart         NavigationBar بـ4 تبويبات + IndexedStack
    home/ learn/ lesson/ exams/ profile/
  widgets/                  ContinueCard، LevelMap، GermanText/MixedText، PlaceholderPage
```

- كل شاشة في مجلّدها تحت `screens/`، والـ widgets المشتركة في `widgets/`.
- الشاشات تقرا التقدّم بـ`ProgressScope.of(context)`.
- `id` متاع الدرس هو المفتاح في الحفظ: ما تبدّلوش بعد ما يتنشر الدرس، وإلا الطلبة يخسروا تقدّمهم.
- كي يتزاد مصدر بيانات حقيقي (Firebase مثلاً)، يتعوّضوا `Course` و`ProgressStore` بطبقة repository، والـ widgets تبقى تاخذ الـ models كمعاملات.

## الأوامر

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```
