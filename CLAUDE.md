# DeutschMaster

تطبيق Flutter لتعلّم اللغة الألمانية، موجّه للناطقين بالعربية. المسار يمشي على مستويات الإطار الأوروبي: A0 ← A1 ← A2 ← B1 ← B2 ← C1، وكل مستوى يتفتح بعد إكمال اللي قبلو.

## الحالة الحالية

- ما فماش Firebase ولا backend توّا. محتوى الكورس في `lib/data/course.dart` و`lib/data/lessons/`، وتقدّم الطالب يتحفظ على الهاتف بـ`shared_preferences`.
- A0 فيه 10 دروس كاملين (الحروف، التحية، التعارف، الأرقام 0–20، الألوان، الأيام والشهور، العائلة، الضمائر، sein/haben، W-Fragen) و300 كلمة. B1–C1 ما فيهمش دروس بعد.
- **برنامج A1** في `docs/a1_syllabus.md`: 35 درس (23 كلمة لكل درس، 805 كلمة جديدة ما تتعاودش مع A0). المعرّفات `a1-01-numbers` … `a1-35-past-sein-haben`. الدروس الـ35 الكل مكتوبة (`lib/data/lessons/a1_*.dart`)، والامتحانات الشاملة العشرة كذلك. الاسم اللي يتستعمل في الجمع برك يتكتب `Word.pluralOnly` (ما يتسألش على أداتو).
- **برنامج A2** في `docs/a2_syllabus.md`: 35 درس (23 كلمة لكل درس، 805 كلمة جديدة ما تتعاودش مع A0 وA1). الدروس الـ35 الكل مكتوبة (`lib/data/lessons/a2_*.dart`، المعرّفات في `A2Lesson`)، والامتحانات الشاملة العشرة كذلك. الأفعال العادية ما تتستعملش في الـPräteritum في A2 (تتأجّل لـB1): مسموح war/hatte/es gab/wurde والـModalverben.
- التبويبات: الرئيسية وتعلّم وامتحانات (مكتملين)، حسابي (صفحة فارغة فيها العنوان برك).

### قواعد الدرس

- الدرس جزئين: **القواعد** ومن بعد **المفردات** (المفردات تتفتح بعد النجاح في اختبار القواعد). الدرس ما يكملش كان كي ينجح في الاختبارين الزوز.
- القواعد: شرح ← أمثلة ← **5 تمارين متنوّعة** (اختيار، فراغ، ترتيب، كتابة…). بعد كل جواب يظهر **تفسير**: كان صحيح علاش، وكان غالط وين الغلطة والقاعدة (`Exercise.explanation`). من بعد **اختبار 5 أسئلة بلا تفسير**، النجاح بـ **80%**.
- المفردات: كلمات الدرس (30 في A0) بالصوت والمثال، ومن بعد تمارين متنوّعة (المعنى، الأداة، الجمع، الكتابة، السماع) بالتفسير، ومن بعد اختبار مفردات **10 أسئلة**، النجاح بـ **70%**. التمارين تتولّد من الكلمات في `lib/data/vocabulary_exercises.dart` (ثابتة لنفس الدرس والمحاولة).
- **3 محاولات** لكل اختبار (`QuizTrack` في `lib/models/quiz_track.dart`):
  - بين محاولة وأخرى، **تمارين دعم** على النقاط اللي غلط فيها (`topic` متاع السؤال؛ في المفردات `topic` = الكلمة).
  - بعد 3 رسوبات: يعاود الشرح والتمارين (ولا كلمات الدرس برك في المفردات)، ومن بعد 3 محاولات جداد.
  - الدروس اللي كملت ما تتمسحش أبداً؛ نتيجة أضعف بعد النجاح ما تبدّل شي.
- كل درس فيه **15 تمرين دعم** (`Lesson.support`) مربوطين بنقاط الدرس (`topic`)، بالتفسير. كل نقطة في الاختبار عندها تمرينين دعم على الأقل (التستات تتثبّت).
- **الإيقاع**: درسين جداد في النهار على الأكثر (`ProgressController.dailyNewLessons`، بتاريخ الإكمال `progress.completed_on`). الثالث يتعرض «يُفتح غداً». الدرس اللي بدا فيه يقعد مفتوح.
- **هدف المدة** في «تعلّم»: «الأسبوع 2 من 3» (`LevelDefinition.targetWeeks`، من أول يوم تفتح فيه المستوى): A0 3، A1 8، A2 10، B1 12، B2 14، C1 16 أسبوع.
- **وضع المطوّر** (debug برك، `ProgressController.developerMode`): يفوّت الحدّ اليومي ويفتح المستويات والامتحانات الكل. الفتح ما يتحفظش (حتى أول يوم في المستوى)، وكي يتطفى ترجع القواعد العادية (دروس مستوى مقفول تقعد مقفولة). في «تعلّم» فما زادة زرّ يكمّل دروس المستوى الحالي الكل.

### الامتحانات الشاملة للمستوى

- **10 امتحانات** في آخر كل مستوى (`LevelDefinition.levelExams`، `LevelExam.number` 1…10). A0 فيه العشرة: الأول `a0-level-exam` (`lib/data/exams/a0_level_exam.dart`)، والبقية `a0-level-exam-2` … `a0-level-exam-10` (`a0_level_exam_N.dart`). A1 وA2 فيهم العشرة كذلك: `a1-level-exam` و`a1-level-exam-2` … `a1-level-exam-10` (`a1_level_exam*.dart`)، ونفس الشي لـA2 (`a2-level-exam` …). مستوى ما عندوش امتحان جاهز برقم معيّن يتعرض «قريباً».
- **محتوى الامتحانات الشاملة** (التستات تتثبّت): نفس الهيكل في كل امتحانات المستوى: A0 (Grammatik & Wortschatz 12 سؤال، Lesen 8، Hören 8)، A1 وA2 (30، 20، 20؛ سؤالين لكل درس من الـ35). **الوقت**: Grammatik & Wortschatz وLesen 8 دقائق لكل 12 سؤال: A0 8 دقائق (`levelExamSectionTime`)، A1 وA2 20 دقيقة و13 دقيقة و20 ثانية؛ Hören بلا وقت ثابت: يتحسب من طول التسجيلات مرتين + 20 ثانية لكل سؤال (`ListeningSection.recordingsTimeLimit`، الكلمة 500ms والسكتة بين الجمل 500ms). كل سؤال عندو `lessonId` (`A0Lesson` في `a0_lesson_ids.dart`، `A1Lesson` في `a1_lesson_ids.dart`، `A2Lesson` في `a2_lesson_ids.dart`)، وكل درس فيه سؤالين على الأقل في كل امتحان. ما فماش سؤال ولا نص يتعاود بين الامتحانات، حتى بين المستويات. الامتحانات العشرة مع بعضهم يغطّيو كلمات المستوى الكل (`test/support/exam_words.dart`). الجواب الصحيح موش ديما في نفس البلاصة.
- تتفتح كي تكمل دروس المستوى الكل. فيها Grammatik & Wortschatz وLesen وHören.
- **النجاح في امتحان**: **70% في المجموع و60% في كل قسم** (الاثنين لازم؛ 85% مع قسم تحت 60% = راسب). **النجاح في المستوى**: ينجح في **الامتحانات العشرة الكل** والمعدّل (أحسن نتيجة في كل امتحان) ≥ **80%** (`LevelExamStanding.levelPassed`، يتحسب من النتائج). مستوى امتحاناتو العشرة مازالت ما تكتبتش ما يتعدّاش، واللي بعدو يقعد مقفول حتى كان كمّل الدروس الكل. امتحان نجح فيه في نسخة قديمة وتمسحت نتيجتو بمحاولة أضعف يقعد ناجح (`progress.passed_level_exams`)، أما المستوى يستنّى العشرة.
- النجاح في المستوى يفتح اللي بعدو في «تعلّم» والخريطة و«امتحانات» (`isLevelUnlocked`).
- **خريطة المستويات**: المستوى المقفول ما يورّيش نسبة. كي الدروس كملت وما نجحش في المستوى، تورّي «الدروس 35/35 · الامتحانات 3/10» (`Level.countsLabel`) بدل 100%. ما يتنحّاش بمحاولة أضعف، لأنو يتحسب من أحسن النتائج.
- **3 محاولات** لكل امتحان (`LevelExamAttempts`). بعد 3 رسوبات، التطبيق يحدّد الدروس الضعيفة من الأجوبة (`ExamQuestion.lessonId`، الدرس تحت 70% في مجموع المحاولات الراسبة) ويرجّعو ليهم برك (شرح، تمارين، اختبارين؛ يقعدو مكتملين). كي يكمّلهم ترجعلو 3 محاولات جداد. الامتحان الناجح يتعاود بلا حدّ لتحسين المعدّل.
- التقييم (`LevelExamGuidance`): 90%+ متفوّق، 80–89% ناجح، 70–79% مقبول، وغير ناجح كي المجموع تحت 70% ولا قسم تحت 60%. النسب تتقرّب للأسفل (69.5% = 69%).
- بطاقة الامتحانات في «تعلّم» تعرض: قدّاش نجح، المعدّل، المحاولات المتبقية، وقائمة الـ10.

### المفردات

- كل كلمة (`Word` في `lib/models/word.dart`): الكلمة، الأداة der/die/das كان اسم، الجمع، المعنى بالعربي، جملة مثال وترجمتها، والصوت بـ`flutter_tts` (`SpeakButton`). الكلمات في `lib/data/words/` (ملف لكل درس).
- A0: **300 كلمة** (30 لكل درس). A1–C1: **800 كلمة على الأقل** لكل مستوى (`LevelDefinition.wordTarget`). في الدرس الواحد، المعنى العربي ما يتكرّرش.
- قائمة كلمات لكل مستوى، و**مراجعة يومية بالبطاقات** بالتكرار المتباعد (`WordReview`، صناديق Leitner: 1، 2، 4، 8، 16، 32 يوم؛ النسيان يرجّع لغدوة). الكلمة «محفوظة» من الصندوق 3. 20 بطاقة في اليوم على الأكثر، من كلمات الدروس اللي نجح في مفرداتها. الطالب يشوف قدّاش كلمة حفظ.

### القراءة

- نصوص أصلية لكل مستوى (`LevelDefinition.readings`، `ReadingPassage` في `lib/models/reading.dart`، المحتوى في `lib/data/readings/`): A0 عشرة (نص بعد كل درس)، A1 وA2 عشرين لكل واحد. المعرّفات `a0-reading-01` … ما تتبدّلش.
- النص يتفتح كي يكمّل الدرس `afterLessonId` (`isReadingUnlocked`). النصوص من الأقصر للأطول، كل نص يستعمل كلمات الدروس اللي قبلو برك (ما فيهش أسماء من دروس جاية)، والنصوص مع بعضهم يغطّيو كلمات المستوى الكل (`test/reading_content_test.dart` يتثبّت).
- المراحل (`ReadingScreen`): يسمع (TTS) ويقرا ← أسئلة فهم بالألماني (3–6؛ اختيار ولا richtig/falsch، النجاح `readingQuizPassPercent` = 70%) ← يقرا النص بصوتو (`speech_to_text` بالألماني، `SpeechRecognizer` في `lib/services/speech_recognizer.dart`)، والتطبيق يقارن (`compareReading` في `read_aloud.dart`) ويلوّن الكلمات الصحيحة والغالطة واللي ما تقالتش. النجاح `readAloudPassPercent` = **90%** (بلاصة وحدة).
- كان التعرّف على الكلام ما يخدمش على الهاتف (ولا الإذن مرفوض)، يتجاوز القراءة بالصوت والنص يتحسب بالفهم برك.
- بلاصة لشرح الأغلاط بالذكاء الاصطناعي: `MistakeExplainer` (`NoMistakeExplainer` توّا، الواجهة تورّي «قريباً»). ما فماش API مربوط.
- أحسن نتيجة تتحفظ (`reading.results`)، ونتيجة أضعف ما تبدّل شي. في التستات `ReadingScreen.createRecognizer` يتعوّض.

### ضدّ الغش

- **حماية الشاشة** في الدروس والاختبارات والامتحانات (`SecureScreen` / `ScreenGuard` في `lib/services/screen_guard.dart`، القناة `deutsch_master/screen_guard`): Android `FLAG_SECURE` في `MainActivity.kt`؛ iOS يغطّي الشاشة كي تتسجّل (`isCaptured`) في `AppDelegate.swift`. الشاشات المتراكبة تتحسب، والحماية تتنحّى مع آخر وحدة. تخدم في نسخة **release** برك (`ScreenGuard.enabled = kReleaseMode`): في debug الـ screenshots مسموحة باش نجرّبو.
- النص ما يتنسخش (حتى `SelectableText` ولا `SelectionArea` في الاختبارات والامتحانات)، وخانات الكتابة بلا نسخ ولصق (`enableInteractiveSelection: false`).
- الخروج من التطبيق وسط قسم امتحان: أول مرّة تنبيه، والثانية القسم يتسلّم وحدو.
- ترتيب الأسئلة (داخل كل جزء) والخيارات يتبدّل في كل محاولة (`ExamScreen.createRandom`، `QuizScreen.createRandom`)؛ الجواب يتسجّل برقم الخيار الأصلي، والمفاتيح في الواجهة كذلك (`'${q.id}-$original'`).
- قبل كل امتحان جملة على الأدوات الخارجية (`ExamScreen.honestyNote`).

### الامتحانات التدريبية

- الامتحانات: 3 صيغ (ÖSD، Goethe، telc) × المستويات A1–C1 × 10 امتحانات تدريبية. المحتوى الجاهز توّا امتحان واحد: `goethe-a1-01` (Hören، Lesen، Schreiben، وSprechen «قريباً»). البقية تتعرض «قريباً».
  - امتحانات مستوى تتفتح مع المستوى نفسو، يعني بعد النجاح في الامتحان الشامل للمستوى اللي قبلو (`ProgressController.isExamLevelUnlocked`). في نسخة debug فما مفتاح «وضع المطوّر» يفتح الكل.
  - كل قسم عندو Timer ويتسلّم وحدو كي يوفى الوقت. التدريبات تقعد بالوقت الرسمي متاع الصيغة. الاستماع بـ`flutter_tts` (de-DE)، مرتين برك لكل تسجيل. الكتابة تتحفظ من غير تصحيح.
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
  models/                   Level، Lesson، Exercise (sealed)، LessonStatus، exam.dart (PracticeExam وأقسامو)،
                            quiz_track.dart (3 محاولات)، word.dart، word_review.dart (SRS)، day.dart
  data/course.dart          المستويات ودروسها بالترتيب
  data/lessons/             محتوى كل درس (ملف لكل درس): تمارين، اختبار، دعم، كلمات
  data/words/               كلمات كل درس
  data/lesson_exercises.dart، vocabulary_exercises.dart  تمارين كل جزء (التعلّم، الاختبار، الدعم)
  data/exams/               ExamCatalog + محتوى كل امتحان تدريبي، والامتحانات الشاملة (ملف لكل امتحان)
  services/speaker.dart     Speaker (واجهة) + TtsSpeaker فوق flutter_tts
  services/                 speech_recognizer (speech_to_text)، read_aloud (المقارنة)، mistake_explainer (بلاصة الذكاء الاصطناعي)
  data/progress_store.dart  الحفظ بـ shared_preferences
  state/progress_controller.dart  ChangeNotifier يحسب الحالات والنسب + ProgressScope
  screens/
    main_shell.dart         NavigationBar بـ4 تبويبات + IndexedStack
    home/ learn/ exams/ profile/
    lesson/                 lesson_screen (صفحة الدرس بمراحلو)، study_screen (شرح/كلمات/دعم)، quiz_screen
    vocabulary/             قائمة كلمات المستوى والمراجعة بالبطاقات
    reading/                قائمة نصوص المستوى وشاشة النص (سماع، فهم، قراءة بالصوت)
  widgets/                  ContinueCard، LevelMap، GermanText/MixedText، StepLayout/StepButton، SpeakButton، PlaceholderPage
```

- كل شاشة في مجلّدها تحت `screens/`، والـ widgets المشتركة في `widgets/`.
- الشاشات تقرا التقدّم بـ`ProgressScope.of(context)`.
- `id` متاع الدرس والامتحان هو المفتاح في الحفظ: ما تبدّلوش بعد النشر، وإلا الطلبة يخسروا تقدّمهم.
- في التستات، القارئ الصوتي يتعوّض بـ`ExamScreen.createSpeaker` و`SpeakButton.createSpeaker` (شوف `test/helpers.dart`)، والوقت بـ`clock` متاع `ProgressController` (`testNow`).
- كي يتزاد مصدر بيانات حقيقي (Firebase مثلاً)، يتعوّضوا `Course` و`ProgressStore` بطبقة repository، والـ widgets تبقى تاخذ الـ models كمعاملات.

## الأوامر

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```
