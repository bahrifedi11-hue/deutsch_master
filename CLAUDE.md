# DeutschMaster

تطبيق Flutter لتعلّم اللغة الألمانية، موجّه للناطقين بالعربية. المسار يمشي على مستويات الإطار الأوروبي: A0 ← A1 ← A2 ← B1 ← B2 ← C1، وكل مستوى يتفتح بعد إكمال اللي قبلو.

## الحالة الحالية

- ما فماش Firebase ولا backend توّا. محتوى الكورس في `lib/data/course.dart` و`lib/data/lessons/`، وتقدّم الطالب يتحفظ على الهاتف بـ`shared_preferences`.
- A0 فيه 10 دروس كاملين (الحروف، التحية، التعارف، الأرقام 0–20، الألوان، الأيام والشهور، العائلة، الضمائر، sein/haben، W-Fragen) وامتحان شامل. بقية المستويات ما فيهمش دروس بعد.
- **الامتحان الشامل للمستوى** (`LevelExam`، مثلاً `lib/data/exams/a0_level_exam.dart`): يتفتح كي تكمل دروس المستوى الكل. فيه Grammatik & Wortschatz وLesen وHören. النجاح: 70% في المجموع و60% في كل قسم، والنجاح يفتح المستوى اللي بعدو في «تعلّم» والخريطة و«امتحانات» (`ProgressController.isLevelUnlocked`). النجاح يتحفظ ديما حتى لو جات محاولة أضعف من بعد.
  - التوجيه (`LevelExamGuidance`): 90%+ متفوّق، 70–89% ناجح، 50–69% يحتاج مراجعة (مع الدروس اللي غلط فيها، من `ExamQuestion.lessonId`)، تحت 50% يعيد المستوى. مجموع ≥70% مع قسم تحت 60% = يحتاج مراجعة.
  - النسب تتقرّب للأسفل (69.5% = 69%).
  - في نسخة debug، «تعلّم» فيه زرّ يكمّل دروس المستوى الحالي الكل.
- التبويبات: الرئيسية وتعلّم وامتحانات (مكتملين)، حسابي (صفحة فارغة فيها العنوان برك).
- الدرس: شرح ← أمثلة ← تمارين (اختيار من متعدد، إكمال الفراغ، ترتيب الكلمات) ← اختبار 5 أسئلة. 80% ولا أكثر يكمّل الدرس ويفتح اللي بعدو.
- الامتحانات: 3 صيغ (ÖSD، Goethe، telc) × المستويات A1–C1 × 10 امتحانات تدريبية. المحتوى الجاهز توّا امتحان واحد: `goethe-a1-01` (Hören، Lesen، Schreiben، وSprechen «قريباً»). البقية تتعرض «قريباً».
  - امتحانات مستوى تتفتح مع المستوى نفسو، يعني بعد النجاح في الامتحان الشامل للمستوى اللي قبلو (`ProgressController.isExamLevelUnlocked`). في نسخة debug فما مفتاح «وضع المطوّر» يفتح الكل.
  - كل قسم عندو Timer ويتسلّم وحدو كي يوفى الوقت. الاستماع بـ`flutter_tts` (de-DE)، مرتين برك لكل تسجيل. الكتابة تتحفظ من غير تصحيح.
  - النجاح: 60% في كل قسم يتصحّح (الاستماع والقراءة).

## قواعد أساسية

- **كل نص يشوفو الطالب (الواجهة ومحتوى الدروس) بالعربية الفصحى البسيطة**، موش باللهجة.
- **لغة الواجهة عربية والاتجاه RTL.** `MaterialApp` مضبوط على `locale: Locale('ar')`، فالاتجاه يجي وحدو. استعمل `EdgeInsetsDirectional` و`AlignmentDirectional` و`start/end` بدل `left/right` كي يكون الاتجاه مهم.
- **كل نص ألماني يتعرض بـ`GermanText`** (`lib/widgets/german_text.dart`)، اللي يفرض LTR باش الترقيم يقعد في بلاصتو («Wie heißt du?»). للنص العربي اللي فيه كلمات ألمانية استعمل `MixedText`، وحطّ الألماني بين `[[` و`]]` في المحتوى.
- رموز المستويات (A0، B1…) تُعرض بـ`textDirection: TextDirection.ltr`.
- **الامتحانات تدريبات أصلية**: ما تنقلش حتى نص ولا شعار من امتحان رسمي. الأسماء ديما «تدريب بصيغة …»، موش «امتحان رسمي»، والأسماء والأماكن في المحتوى خيالية.
- **Material يجي من `package:material_ui/material_ui.dart`** وليس من `package:flutter/material.dart` (نسخة Flutter هذي تفصل Material في package). هو اللي يصدّر `GlobalMaterialLocalizations` كذلك، فما تزيدش `flutter_localizations` (يعمل تعارض في الأسماء).
- الخط: **Tajawal** (يدعم العربي واللاتيني)، مضمَّن في `assets/fonts/` (أوزان 400/500/700، رخصة OFL). ما يحتاجش إنترنت.
- الألوان كلها في `lib/theme/app_colors.dart`، والثيم في `lib/theme/app_theme.dart`. ما تكتبش ألوان مباشرة في الـ widgets.

## هيكل `lib/`

```
lib/
  main.dart                 نقطة الدخول: يحمّل التقدّم المحفوظ ومن بعد runApp
  app.dart                  MaterialApp: الثيم، اللغة، RTL
  theme/                    app_colors.dart، app_theme.dart
  models/                   Level، Lesson، Exercise (sealed)، LessonStatus، exam.dart (PracticeExam وأقسامو)
  data/course.dart          المستويات ودروسها بالترتيب
  data/lessons/             محتوى كل درس (ملف لكل درس)
  data/exams/               ExamCatalog + محتوى كل امتحان تدريبي، والامتحانات الشاملة (ملف لكل امتحان)
  services/speaker.dart     Speaker (واجهة) + TtsSpeaker فوق flutter_tts
  data/progress_store.dart  الحفظ بـ shared_preferences
  state/progress_controller.dart  ChangeNotifier يحسب الحالات والنسب + ProgressScope
  screens/
    main_shell.dart         NavigationBar بـ4 تبويبات + IndexedStack
    home/ learn/ lesson/ exams/ profile/
  widgets/                  ContinueCard، LevelMap، GermanText/MixedText، StepLayout/StepButton، PlaceholderPage
```

- كل شاشة في مجلّدها تحت `screens/`، والـ widgets المشتركة في `widgets/`.
- الشاشات تقرا التقدّم بـ`ProgressScope.of(context)`.
- `id` متاع الدرس والامتحان هو المفتاح في الحفظ: ما تبدّلوش بعد النشر، وإلا الطلبة يخسروا تقدّمهم.
- في التستات، القارئ الصوتي يتعوّض بـ`ExamScreen.createSpeaker` (شوف `test/exam_test.dart`).
- كي يتزاد مصدر بيانات حقيقي (Firebase مثلاً)، يتعوّضوا `Course` و`ProgressStore` بطبقة repository، والـ widgets تبقى تاخذ الـ models كمعاملات.

## الأوامر

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```
