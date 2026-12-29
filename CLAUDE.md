# DeutschMaster

تطبيق Flutter لتعلّم اللغة الألمانية، موجّه للناطقين بالعربية. المسار يمشي على مستويات الإطار الأوروبي: A0 ← A1 ← A2 ← B1 ← B2 ← C1، وكل مستوى يتفتح بعد إكمال اللي قبلو.

## الحالة الحالية

- Firebase مرحلة بمرحلة على branch ‏`firebase` (`docs/firebase_plan.md`). المراحل 1 (الحسابات) و2 (المزامنة) و3 (الترتيب) مكتوبين. محتوى الكورس في `lib/data/course.dart` و`lib/data/lessons/`، وتقدّم الطالب يتحفظ على الهاتف بـ`shared_preferences`.
- A0 فيه 10 دروس كاملين (الحروف، التحية، التعارف، الأرقام 0–20، الألوان، الأيام والشهور، العائلة، الضمائر، sein/haben، W-Fragen) و300 كلمة. B2 وC1 فيهم الدروس الـ55 الكل.
- **برنامج A1** في `docs/a1_syllabus.md`: 35 درس (23 كلمة لكل درس، 805 كلمة جديدة ما تتعاودش مع A0). المعرّفات `a1-01-numbers` … `a1-35-past-sein-haben`. الدروس الـ35 الكل مكتوبة (`lib/data/lessons/a1_*.dart`)، والامتحانات الشاملة العشرة كذلك. الاسم اللي يتستعمل في الجمع برك يتكتب `Word.pluralOnly` (ما يتسألش على أداتو).
- **برنامج A2** في `docs/a2_syllabus.md`: 35 درس (23 كلمة لكل درس، 805 كلمة جديدة ما تتعاودش مع A0 وA1). الدروس الـ35 الكل مكتوبة (`lib/data/lessons/a2_*.dart`، المعرّفات في `A2Lesson`)، والامتحانات الشاملة العشرة كذلك. الأفعال العادية ما تتستعملش في الـPräteritum في A2 (تتأجّل لـB1): مسموح war/hatte/es gab/wurde والـModalverben.
- **برنامج B1** في `docs/b1_syllabus.md` (مسوّدة يراجعها الشريك): 45 درس، 18 كلمة لكل درس (810 كلمة ما تتعاودش مع A0–A2)، المعرّفات `b1-01-past-regular` … `b1-45-sentence-structure` (`B1Lesson` في `lib/data/exams/b1_lesson_ids.dart`). الدروس الـ45 الكل مكتوبة بالعربي (`lib/data/lessons/b1_*.dart`)، والامتحانات الشاملة العشرة والنصوص العشرين كذلك، والكل مترجم للفرنسية والإنجليزية؛ تستنّى مراجعة الشريك. `test/b1_syllabus_test.dart` يتثبّت العدد والتكرار، واللي كلمات الدروس المكتوبة هي كلمات البرنامج. الـPlusquamperfekt من الدرس 4، وnachdem/bevor/seitdem/bis من الدرس 5، والـGenitiv من الوحدة 2. الصفة المستعملة اسم (`der Fremde`) تتكتب بـ`feminineToo: true` باش ما يتسألش على أداتها (`die Fremde` صحيحة كذلك).
- **برنامج B2 وC1** في `docs/b2_syllabus.md` و`docs/c1_syllabus.md` (مسوّدات يراجعها الشريك): 55 درس و825 كلمة لكل واحد (15 لكل درس)، ما تتعاودش مع المستويات اللي قبل. **B2**: الدروس الـ55 الكل مكتوبة بالعربي (`lib/data/lessons/b2_*.dart`)، والمعرّفات الـ55 في `B2Lesson` (`lib/data/exams/b2_lesson_ids.dart`)؛ `test/b2_syllabus_test.dart` يتثبّت العدد والتكرار، واللي كلمات الدروس المكتوبة هي كلمات البرنامج. الامتحانات الشاملة العشرة (`b2_level_exam*.dart`) والنصوص العشرين (`b2_readings.dart`) كذلك؛ الكل يستنّى مراجعة الشريك، ومترجم للفرنسية والإنجليزية. **C1**: الدروس الـ55 الكل مكتوبة بالعربي (`lib/data/lessons/c1_*.dart`)، والمعرّفات الـ55 في `C1Lesson` (`lib/data/exams/c1_lesson_ids.dart`)؛ `test/c1_syllabus_test.dart` كيف متاع B2. الامتحانات الشاملة العشرة (`c1_level_exam*.dart`) والنصوص العشرين (`c1_readings.dart`) كذلك؛ الكل يستنّى مراجعة الشريك، ومترجم للفرنسية والإنجليزية.
- التبويبات الخمسة: الرئيسية، تعلّم، امتحانات، تقدّمي (`ProgressScreen`: تقرير الأسبوع، دفتر الأخطاء، الشارات)، حسابي (الاسم، الحساب، أهدافي ووقتي، واختبار تحديد المستوى). قبل التبويبات، البداية (Onboarding) للطالب الجديد.

### قواعد الدرس

- الدرس جزئين: **القواعد** ومن بعد **المفردات** (المفردات تتفتح بعد النجاح في اختبار القواعد). الدرس ما يكملش كان كي ينجح في الاختبارين الزوز.
- القواعد: شرح ← أمثلة ← **5 تمارين متنوّعة** (اختيار، فراغ، ترتيب، كتابة…). بعد كل جواب يظهر **تفسير**: كان صحيح علاش، وكان غالط وين الغلطة والقاعدة (`Exercise.explanation`). التفسير يقول القاعدة ديما («[[in + dem = im]]»)، موش «عبارة جاهزة» ولا «تعبير ثابت» (`test/explanation_rules_test.dart`، بالثلاث لغات). من بعد **اختبار 5 أسئلة بلا تفسير**، النجاح بـ **80%**.
- المفردات: كلمات الدرس (30 في A0) بالصوت والمثال، ومن بعد تمارين متنوّعة (المعنى، الأداة، الجمع، الكتابة، السماع) بالتفسير، ومن بعد اختبار مفردات **10 أسئلة**، النجاح بـ **70%**. التمارين تتولّد من الكلمات في `lib/data/vocabulary_exercises.dart` (ثابتة لنفس الدرس والمحاولة).
- **3 محاولات** لكل اختبار (`QuizTrack` في `lib/models/quiz_track.dart`):
  - بين محاولة وأخرى، **تمارين دعم** على النقاط اللي غلط فيها (`topic` متاع السؤال؛ في المفردات `topic` = الكلمة).
  - بعد 3 رسوبات: يعاود الشرح والتمارين (ولا كلمات الدرس برك في المفردات)، ومن بعد 3 محاولات جداد.
  - الدروس اللي كملت ما تتمسحش أبداً؛ نتيجة أضعف بعد النجاح ما تبدّل شي.
- **ترتيب بأكثر من حلّ صحيح**: `WordOrderExercise.alsoCorrect` (نفس الكلمات بالضبط) يتقبل كذلك؛ [sentence] هي اللي تتعرض.
- **فحص المحتوى** (B1–C1، الثلاث لغات): `test/support/content_audit.dart`؛ `test/content_audit_test.dart` يرسب على الغلطة الأكيدة، و`flutter test tool/content_audit_test.dart` يكتب `docs/content_audit.md` للشريك. `test/small_screen_lessons_test.dart` يمرّ على عيّنة دروس من كل مستوى (320، خط ×1.3). شريط الدرس الفوقاني فيه «الدرس 12» برك (العنوان الطويل يتقصّ).
- كل درس فيه **15 تمرين دعم** (`Lesson.support`) مربوطين بنقاط الدرس (`topic`)، بالتفسير. كل نقطة في الاختبار عندها تمرينين دعم على الأقل (التستات تتثبّت).
- **الإيقاع**: درسين جداد في النهار على الأكثر (`ProgressController.dailyNewLessons`، بتاريخ الإكمال `progress.completed_on`). الثالث يتعرض «يُفتح غداً». الدرس اللي بدا فيه يقعد مفتوح.
- **هدف المدة** في «تعلّم»: «الأسبوع 2 من 3» (`LevelDefinition.targetWeeks`، من أول يوم تفتح فيه المستوى): A0 3، A1 8، A2 10، B1 12، B2 14، C1 16 أسبوع.
- **وضع المطوّر** (debug برك، `ProgressController.developerMode`): يفوّت الحدّ اليومي ويفتح المستويات والامتحانات الكل، حتى الامتحانات الشاملة متاع مستوى دروسو ما كملتش (الرئيسية ما تقترحهاش). الفتح ما يتحفظش (حتى أول يوم في المستوى)، وكي يتطفى ترجع القواعد العادية (دروس مستوى مقفول تقعد مقفولة). في «تعلّم» فما زادة زرّ يكمّل دروس المستوى الحالي الكل.

### الامتحانات الشاملة للمستوى

- **10 امتحانات** في آخر كل مستوى (`LevelDefinition.levelExams`، `LevelExam.number` 1…10). A0 فيه العشرة: الأول `a0-level-exam` (`lib/data/exams/a0_level_exam.dart`)، والبقية `a0-level-exam-2` … `a0-level-exam-10` (`a0_level_exam_N.dart`). A1 وA2 فيهم العشرة كذلك: `a1-level-exam` و`a1-level-exam-2` … `a1-level-exam-10` (`a1_level_exam*.dart`)، ونفس الشي لـA2 (`a2-level-exam` …). وB1 وB2 وC1 كذلك (`b1-level-exam` …، `b2-level-exam` …، `c1-level-exam` …). مستوى ما عندوش امتحان جاهز برقم معيّن يتعرض «قريباً».
- **محتوى الامتحانات الشاملة** (التستات تتثبّت): نفس الهيكل في كل امتحانات المستوى: A0 (Grammatik & Wortschatz 12 سؤال، Lesen 8، Hören 8)، A1 وA2 (30، 20، 20؛ سؤالين لكل درس من الـ35)، B1 وB2 وC1 (24، 18، 18 = 60؛ سؤال على الأقل لكل درس من الـ45 ولا الـ55). **الوقت**: Grammatik & Wortschatz وLesen 8 دقائق لكل 12 سؤال: A0 8 دقائق (`levelExamSectionTime`)، A1 وA2 20 دقيقة و13 دقيقة و20 ثانية، B1 وB2 وC1 16 دقيقة و12 دقيقة؛ Hören بلا وقت ثابت: يتحسب من طول التسجيلات مرتين + 20 ثانية لكل سؤال (`ListeningSection.recordingsTimeLimit`، الكلمة 500ms والسكتة بين الجمل 500ms). كل سؤال عندو `lessonId` (`A0Lesson` في `a0_lesson_ids.dart`، `A1Lesson` في `a1_lesson_ids.dart`، `A2Lesson` في `a2_lesson_ids.dart`، `B1Lesson` في `b1_lesson_ids.dart`، `B2Lesson` في `b2_lesson_ids.dart`، `C1Lesson` في `c1_lesson_ids.dart`)، وكل درس فيه سؤالين على الأقل في كل امتحان (B1 وB2 وC1: سؤال واحد على الأقل). ما فماش سؤال ولا نص يتعاود بين الامتحانات، حتى بين المستويات. الامتحانات العشرة مع بعضهم يغطّيو كلمات المستوى الكل (`test/support/exam_words.dart`). الجواب الصحيح موش ديما في نفس البلاصة.
- تتفتح كي تكمل دروس المستوى الكل. فيها Grammatik & Wortschatz وLesen وHören.
- **النجاح في امتحان**: **70% في المجموع و60% في كل قسم** (الاثنين لازم؛ 85% مع قسم تحت 60% = راسب). **النجاح في المستوى**: ينجح في **الامتحانات العشرة الكل** والمعدّل (أحسن نتيجة في كل امتحان) ≥ **80%** (`LevelExamStanding.levelPassed`، يتحسب من النتائج). مستوى امتحاناتو العشرة مازالت ما تكتبتش ما يتعدّاش، واللي بعدو يقعد مقفول حتى كان كمّل الدروس الكل. امتحان نجح فيه في نسخة قديمة وتمسحت نتيجتو بمحاولة أضعف يقعد ناجح (`progress.passed_level_exams`)، أما المستوى يستنّى العشرة.
- النجاح في المستوى يفتح اللي بعدو في «تعلّم» والخريطة و«امتحانات» (`isLevelUnlocked`).
- **خريطة الرحلة** (`JourneyMap`، في الرئيسية): المستوى المقفول ما يورّيش نسبة. كي الدروس كملت وما نجحش في المستوى، تورّي «الدروس 35/35 · الامتحانات 3/10» (`levelCounts` في ARB) بدل 100%. ما يتنحّاش بمحاولة أضعف، لأنو يتحسب من أحسن النتائج.
- **3 محاولات** لكل امتحان (`LevelExamAttempts`). بعد 3 رسوبات، التطبيق يحدّد الدروس الضعيفة من الأجوبة (`ExamQuestion.lessonId`، الدرس تحت 70% في مجموع المحاولات الراسبة) ويرجّعو ليهم برك (شرح، تمارين، اختبارين؛ يقعدو مكتملين). كي يكمّلهم ترجعلو 3 محاولات جداد. الامتحان الناجح يتعاود بلا حدّ لتحسين المعدّل.
- التقييم (`LevelExamGuidance`): 90%+ متفوّق، 80–89% ناجح، 70–79% مقبول، وغير ناجح كي المجموع تحت 70% ولا قسم تحت 60%. النسب تتقرّب للأسفل (69.5% = 69%).
- بطاقة الامتحانات في «تعلّم» تعرض: قدّاش نجح، المعدّل، المحاولات المتبقية، وقائمة الـ10.

### المفردات

- كل كلمة (`Word` في `lib/models/word.dart`): الكلمة، الأداة der/die/das كان اسم، الجمع، المعنى بالعربي، جملة مثال وترجمتها، والصوت بـ`flutter_tts` (`SpeakButton`). الكلمات في `lib/data/words/` (ملف لكل درس).
- A0: **300 كلمة** (30 لكل درس). A1–C1: **800 كلمة على الأقل** لكل مستوى (`LevelDefinition.wordTarget`). في الدرس الواحد، المعنى العربي ما يتكرّرش.
- قائمة كلمات لكل مستوى، و**مراجعة يومية بالبطاقات** بالتكرار المتباعد (`WordReview`، صناديق Leitner: 1، 2، 4، 8، 16، 32 يوم؛ النسيان يرجّع لغدوة). الكلمة «محفوظة» من الصندوق 3. 20 بطاقة في اليوم على الأكثر، من كلمات الدروس اللي نجح في مفرداتها. الطالب يشوف قدّاش كلمة حفظ.

### البداية (Onboarding)

- الطالب الجديد (ما عندوش `onboarding.plan` وما كمّل حتى درس) يشوف `OnboardingScreen` بدل التبويبات (`ProgressController.onboardingDone`): لغة الشرح ← ترحيب ← الهدف (الدراسة في ألمانيا/النمسا/سويسرا، العمل، امتحان ÖSD/Goethe/telc، السفر، التعلّم فقط) ← الوقت اليومي (10/20/30/60 دقيقة) ← أيام الدراسة ووقتها ← اختبار تحديد المستوى، **إجباري** قبل التبويبات (`placementRequired`، `_Home` في `app.dart`)، ولا «أنا مبتدئ تماماً» (A0). اللي بدا يتعلّم قبل ما يولّي إجباري يشوف بطاقة الرئيسية برك.
- **الاسم** اختياري، في خطوة الترحيب (`StudentNameField`، `ProgressController.studentName`/`setStudentName`، 30 حرف)، ويتبدّل من «حسابي» (`NameTile`). للتحيّة برك، وعلى الهاتف هذا برك (`profile.name`): ما يتزامنش، وما يظهرش في الترتيب ولا المعارك.
- الاختيارات في `StudyPlan` (`lib/models/study_plan.dart`)، تتبدّل من «حسابي» (`StudyPlanTile`، نفس الشاشة بـ`editing: true`، من غير لغة الشرح والترحيب والبداية). الأيام بـ`DateTime.weekday`.
- **لغة الشرح** (`AppLanguage` في `lib/models/app_language.dart`؛ `ProgressController.language`/`setLanguage`، تتحفظ تحت `settings.explanationLanguage` بالرمز `ar`/`fr`/`en` اللي ما يتبدّلش): أوّل خطوة في البداية (`LanguageOptions` في `lib/widgets/language_options.dart`)، وتتبدّل من «حسابي» (`LanguageTile`). كل لغة باسمها بلغتها؛ اللي موش في `openLanguages` (سطر واحد في نفس الملف؛ توّا العربية برك) مقفولة بـ«قريباً» بلغتها، وتتختار في وضع المطوّر برك (باش نشوفو الترجمة). الاختيار يتطبّق في الحين (`MaterialApp.locale`، والاتجاه معاه) ويعاود يجدول التذكيرات. الطالب اللي ما اختارش (والقديم) بالعربية؛ الاختيار الأوّل من لغات الهاتف كان فيهم لغة متاحة.
- في التستات `makeController`/`pumpApp` يحطّو خطة جاهزة (`testStudyPlanJson`)؛ `onboarded: false` باش تبان البداية.

### اختبار تحديد المستوى (Einstufungstest)

- إجباري في آخر البداية (فوق)؛ `PlacementOfferCard` في الرئيسية لطالب قديم ما قرّرش بعد وما كمّلش حتى درس. في «حسابي» آخر نتيجة وإعادة الاختبار.
- 40 سؤال (`placementQuestionCount`) يتكيّفو (`PlacementSession` في `lib/models/placement.dart`): يبدا من A1، الصحيح يطلّع مستوى والغالط يهبّط، والمهارات تتداول: Grammatik وWortschatz وLesen وHören. الأسئلة من المحتوى الموجود (`placementBank` في `lib/data/placement_bank.dart`): القواعد والقراءة والاستماع من الامتحانات الشاملة، والمفردات (معنى الكلمة) من كلمات المستوى ومن جزء Wortschatz في الامتحانات. قسم Grammatik & Wortschatz يتقسم بعنوان الجزء («Teil 1 · Grammatik» / «Teil 2 · Wortschatz»، `grammarPartSkill`)؛ كل جزء جديد لازم عنوانو فيه وحدة من الزوز (التستات تتثبّت). المستويات اللي ما عندهاش امتحانات شاملة ما تدخلش (توّا المستويات الستّة فيهم امتحانات، فأعلى نتيجة C1).
- النتيجة (`placementResult`): المستوى اللي بعد آخر مستوى «متقَن» (70% من 3 أسئلة على الأقل)، مع النسبة في المجموع وفي كل مهارة: «مستواك A2». الجملة تحتها (`placementResultNote(l10n, …)`) ما تذكرش «المستويات التي قبله» كي النتيجة A0.
- الطالب يبدا من المستوى هذا (`placement.level`، أعلى نتيجة: نتيجة أضعف من بعد ما تقفلش). المستويات اللي قبلو تتفتح للمراجعة (دروسها الكل مفتوحة من غير ترتيب) وما تتحسبش مكتملة؛ `currentLevel` و`nextLesson` يبداو من المستوى المقترح.
- يتعاود مرّة كل 30 يوم (`placementRetakeDays`، `nextPlacementDay`).

### الرجوع بعد غياب

- 7 أيام ولا أكثر من آخر نشاط (`comebackDays`، من `Motivation.activeDays` برك، بلا عدّاد محفوظ) وعندو درس مكتمل: `ComebackScreen` **إجباري** بلاصة التبويبات. 12 سؤال (`comebackQuestions`) من آخر 6 دروس مكتملين في مستواه، قواعد ومفردات. الحدود في `lib/models/comeback.dart`.
- أقلّ من 50%: يعاود آخر 3 دروس ضعاف (`needsReview`، `NextLesson.afterBreak`)؛ الدروس الجديدة ما تتقفلش. 30 يوم ولا أكثر وأقلّ من 40%: **مستوى لتحت**: `placementLevel` يهبط (يرجع بامتحانات المستوى ولا باختبار تحديد المستوى)، وكان المستوى اللي تحت نجح فيه قبل: يراجع آخر 5 دروسو (`ComebackState.levelCap`) واللي فوقو يرجع يتفتح. الدروس المكتملة وXP والشارات وعدد الكلمات ما ينقصو أبداً.
- يتزامن (`comeback` في `core`)، و`placementLevel` ياخو اللي تبدّل من آخر مزامنة. تجربة بلا انتظار وبلا تسجيل: آخر «حسابي» في debug (`ComebackDevCard`). `test/comeback_test.dart`.
- `currentLevel` = مستوى الدرس الجاي ولا الامتحان اللي يستنّى، نفس بطاقة «تابع».

### مهمّة اليوم (حاجة جديدة وحدة في النهار)

- نص قراءة وموضوع محادثة وتمرين استماع ومهمّة كتابة جديدة في النهار، لكل مهارة وحدها ومشتركة بين المستويات (`DailyTasks`/`dailyAvailable` في `lib/models/daily_tasks.dart`؛ `ProgressController.dailyReadings/dailyConversations/dailyListening/dailyWriting`). أوّل نهار وحدة، وكل نهار يزيد وحدة، وزوز على الأكثر يستنّاو (`dailyMaxWaiting`). الحساب من تواريخ الإكمال، بلا عدّاد محفوظ. اللي كمل يتعاود بلا حدّ، ووضع المطوّر يفوّت الحدّ.
- **القراءة**: أوّل نتيجة (حتى راسبة) هي اللي تستعمل نهارها (`reading.done_on`)، والنص يقعد مفتوح؛ النص الجديد يلزمو درسو كامل **ونهارو** (`isReadingOpen`). **الكتابة**: في A1 الاستمارة والرسالة مع بعضهم، ومن A2 مهمّة وحدة والأجزاء تتداول (`dailyWritingSets`).
- القفل في القوائم وزرّ «التالي» (`dailySections` في `lib/widgets/daily_section.dart`: «مهمّة اليوم»، «الجديدة غدوة»، والعدّاد)، موش في `ConversationScreen.open` ولا `WritingScreen.open`.
- **الساعة** (`lib/services/device_clock.dart`، القناة `deutsch_master/clock`): على Android التاريخ من وقت الشبكة ولا من مدّة التشغيل (`ClockAnchor`)، فتقديم ساعة الهاتف ما يحلّش مهمّة. بعد إعادة التشغيل بلا شبكة وعلى iOS: ساعة الهاتف.
- قدّاش يلزم من موضوع لكل مستوى والحالة: `docs/daily_content_plan.md`. ترجمة المواضيع الجديدة مجمّعة في ملف لكل مستوى ومهارة (`conversations_a1.json`، `schreiben-a1-1_daily.json`، `a1_readings.json`؛ `_groupFile` في `tool/extract_content_test.dart`). الاستماع: من A1 لـC1 (تحت).

### التحفيز والتذكيرات

- كل شي في `lib/models/motivation.dart` (`Motivation`، يتحفظ تحت `motivation`) والحسابات في `ProgressController` (`_activity`).
- **XP** (`Xp`): درس 20، تمرين صحيح 5 (تمارين التعلّم والدعم والدفتر، موش أسئلة الاختبار)، اختبار ناجح 30، امتحان شامل ناجح 100، مراجعة البطاقات 15 (مرّة في النهار)، نص ناجح 40، موضوع محادثة 20، تمرين استماع 20، مهمّة كتابة 30. كل عنصر مرّة وحدة (`xpKeys`)، و**300 في النهار** على الأكثر.
- **السلسلة** (`streak`): الأيام المتتالية بنشاط حقيقي (جواب، دراسة، اختبار، مراجعة، قراءة)، موش فتح التطبيق. اليوم ما يقطعهاش قبل ما يفوت. أيام الراحة (موش في خطة الدراسة) ما تقطعهاش وما تزيدهاش؛ يوم دراسة فايت يرجّعها لـ0، والـXP ما يتنقصش أبداً. تبديل الأيام ما يبدّلش الماضي (`Motivation.studyDays`). **حماية السلسلة** (`streakState`): بعد 7 أيام متتالية (`streakShieldAfter`)، وحدة برك في المرّة، تغطّي نهار غياب واحد، ومن بعد يلزم 7 أخرى.
- **الشارات** (`badgeCatalog`): أول درس، سلسلة 7 و30، 100 و500 كلمة (`learnedWordCount`)، كل مستوى ناجح، أول نص. تتسجّل بتاريخها وما تتنحّاش.
- **دفتر الأخطاء** (`Mistake`، `mistakes`): كل جواب غالط في التمارين والاختبارات، وأسئلة القواعد في الامتحانات الشاملة (القراءة والاستماع لا، لأنهم يحتاجو النص)، مع الدرس. التمرين يتحفظ كامل (`exerciseToJson`)، والمفتاح ثابت من بلاصتو في الكورس، موش من النص العربي (`exerciseKey` في `lib/models/exercise_key.dart`، `ExerciseKeys` في `lib/data/exercise_keys.dart`): `<lessonId>/exercises|quiz|support/<i>` (تمرين جديد يتزاد في آخر القائمة)، `<lessonId>/word/<Word.key>/<نوع>`، `<examId>/<questionId>`. المفاتيح القديمة (من المحتوى) تتحوّل وحدها في الدفتر وXP التمارين؛ اللي ما يتلقاش تمرينو ياخو `legacy:`. يخرج بعد جوابين صحيحين في يومين مختلفين؛ غلطة جديدة ترجّع العدّ. `MistakesScreen` فيه تمارين.
- **تقرير الأسبوع** (`weeklyReport`): الأسبوع الحالي من الاثنين لليوم (`weekStart`، نفس أسبوع الترتيب): الدروس، الكلمات الجديدة، XP، أيام التعلّم، وأضعف مهارة (من 5 أجوبة على الأقل، وأقلّ من 80%) مع تمرين مقترح.
- **التذكيرات** (`planReminders` في `lib/models/reminder_plan.dart`، `ReminderScheduler`؛ `LocalReminders` بـ`flutter_local_notifications` في `main`، `NoReminders` في التستات): في أيام الدراسة، والعدد يكثر مع الغياب من بعد آخر نشاط: النهار الأوّل واحد، الثاني زوز، ومن الثالث 3 (`reminderMaxPerDay`)؛ بعد 7 أيام واحد في الأسبوع (`reminderDailyFor`). السلسلة (يومين على الأقل): آخر تذكير في النهار عليها. **ما يتبعث شي بين 22:00 و08:00**: وقت دراسة خارجها يتحوّل لأقرب وقت (`reminderTime`: من 21:00 لفوق ← 21:00، قبل 08:00 ← 08:00)؛ آخر جدولة 21:00 (`reminderLatestHour`) لأنّ Android ينجم يأخّر حتى ساعة. ساعة على الأقل بين كل اثنين. الجملة تتبدّل كل نهار (`studyReminder` 7، `laterReminder` و`comebackReminder` و`eveningReminder` و`streakReminder` 5، `weeklyReminder` 4، في `labels.dart`، بالثلاث لغات)، بلطف وبلا تخويف (`test/reminders_test.dart` يتثبّت). كل واحد يقول شنوّة يستنّى (درس، بطاقات، الدفتر). تتجدول 35 يوم قدّام (`reminderDaysAhead`)، وتتعاود مع أول نشاط في النهار ومع تبديل الخطة ومع فتح التطبيق ولا الرجوع ليه (`refreshReminders`). **إذن الإشعارات** ما يتطلبش في البداية: بعد أوّل درس الرئيسية تعرض `NotificationsOfferCard` (مرّة وحدة، قبل اقتراح الحساب)، ونافذة النظام تجي كان بعد «نعم، ذكّرني»، ولا كي يشغّلها من «حسابي». `NotificationsTile` في «حسابي»: الكل، تذكير الدراسة، تنبيه السلسلة (`ReminderSettings`)، والوقت (`OnboardingScreen.edit(scheduleOnly: true)`)؛ إذن مرفوض ← زرّ لإعدادات الهاتف. الإعدادات على الهاتف هذا برك (`reminders.*`): ما تتزامنش.
- Android: `flutter_local_notifications` يحتاج `compileSdk = 37` (مكتوب في `android/app/build.gradle.kts`) وcore library desugaring، والأذونات والـ receivers في `AndroidManifest.xml`.
- **الرئيسية** (`home_cards.dart`): التحيّة والمستوى (`HomeHeader`)، السلسلة وXP (`MotivationBar`)، `DailyGoalCard`، المتابعة، `DailyVocabularyCard` (كلمات المراجعة الحقيقية، `nextReview`)، و`RecommendedExercises` (مهامّ اليوم اللي تستنّى، والدفتر). **هدف اليوم** (`ProgressController.dailyGoal`): درس، مراجعة، ومهمّة، من تواريخ الإكمال برك، واللي موش متاح ما يتحسبش؛ الدقايق نصّ من الخطة، ما نقيسوش الوقت. `test/home_test.dart`.
- «تقدّمي»: التقرير، الدفتر، الشارات. الترتيب (Leaderboard) في «الحسابات» تحت.

### الرحلة إلى ألمانيا

- كل مستوى مرحلة (`JourneyStage` في `lib/models/journey.dart`): A0 الحلم، A1 السفر، A2 الأيام الأولى، B1 العمل أو التكوين المهني، B2 الجامعة والأصدقاء، C1 الوصول. المشاهد SVG أصلية في `assets/journey/`، بألوان الهوية برك وبلا نص ولا صور (`test/journey_test.dart`).
- `lib/widgets/journey_art.dart`: `JourneyStageBanner` فوق كل مستوى في «تعلّم»، و`JourneyBackdrop` خلفية فاتحة لشاشات المستوى ودروسو (شاشة مستوى جديدة تتلفّ بيه). الألوان الفاتحة في `AppJourneyColors.faded`، والتباين متثبّت.
- **الخريطة** (`JourneyMap` في `lib/widgets/journey_map.dart`): طريق فيه محطّة لكل مستوى ومحطّة لامتحاناتو، والطالب يتحرّك مع الدروس المكتملة ومن بعد الامتحانات الناجحة. مسكّرة تورّي المرحلة الحالية وامتحاناتها والجاية.
- **التشجيع** (`CheerBanner`، `l10n.cheer(stage, CheerKind, seed)`): 21 جملة لكل مرحلة (درس 7، تمرين 7، سلسلة 3، امتحان 4) في ARB (`cheerDreamLesson` …). لافتة صغيرة في الصفحة، موش نافذة؛ وفي التمارين سطر تحت «صحيح» (`ExerciseView.cheer`)، موش في الاختبارات.
- **الاحتفال** (`JourneyArrivalScreen`): مرّة وحدة، كي آخر امتحان شامل ينجّح المستوى (`ExamScreen._finishExam`)، والنتيجة تحتو. بعد C1: برلين.

### النطق

- في كل بطاقة كلمة في الدروس (`WordCard`) وفي المراجعة بالبطاقات بعد القلب: زرّ «تدرّب على النطق» (`PronunciationSheet` في `lib/widgets/pronunciation_sheet.dart`). يسمع الكلمة وينطقها، ومن بعد جملة المثال؛ التعرّف على الكلام على الهاتف يعطي نسبة ويلوّن الكلمات الغالطة (`compareReading`). ما يقفل حتى حاجة. كان التعرّف ما يخدمش، يسمع برك.
- **صورة الكلمة** (`WordImage`، في بطاقة الكلمة وفي المراجعة بعد القلب برك): إيموجي من Microsoft Fluent Emoji (Flat، SVG، MIT) مضمّنة في `assets/word_images/` بـ`flutter_svg`. الخريطة `wordImages` في `lib/data/word_images.dart` (مفتاح الكلمة ← الملف): 301 كلمة، أسماء وأفعال وصفات، برك كي الصورة تورّي المعنى من غير شرح وما تتلخبطش مع كلمة أخرى (التصنيف في `docs/vocab_images.md` و`docs/vocab_images.tsv`). الكلمات المحسوسة اللي ما عندهاش إيموجي في `docs/vocab_ai_images.tsv` (تتولّد من بعد بالذكاء الاصطناعي، وصف كل صورة في `docs/vocab_images_list.md`)؛ البقية تقعد بجملة المثال. `test/word_images_test.dart` يتثبّت اللي الخريطة والملفات والـTSV متّفقين.
- **حول التطبيق** (`AboutScreen` في `lib/screens/profile/about_screen.dart`، من «حسابي»): سطر ترخيص Fluent Emoji (`aboutFluentEmojiCredit` في ARB) وصفحة التراخيص؛ نصّ MIT في `assets/licenses/` يتسجّل في `LicenseRegistry` (`registerLicenses` في `main`).
- التعرّف على الكلام يتصنع بـ`createSpeechRecognizer` (القراءة والنطق)؛ في التستات `useFakeRecognizer` في `test/helpers.dart`.
- **حدود الوقت** (`GuardedRecognizer` حول `SttRecognizer`): التجهيز 10 ثواني على الأكثر، والاستماع يوقف كان ما جا حتى كلام في 10 ثواني (صار في Redmi بـ Android 15: الشاشة تقعد تدور). `initialize` يرجّع السبب (`SpeechStatus`: الإذن، ما فماش خدمة، الألماني ناقص، ما تجاوبش)، و`SpeechProblemCard` (`lib/widgets/speech_problem.dart`) يورّي شنوّة يعمل الطالب مع «حاول مرّة أخرى» والتجاوز. في التستات `useSilentRecognizer` (خدمة ما تجاوبش). الـ`queries` متاع `RecognitionService` في `AndroidManifest.xml` (Android 11+).
- **Android** (`FallbackRecognizer` في `lib/services/android_speech.dart`، والكود الأصلي `SpeechBridge.kt` على القناة `deutsch_master/speech`): speech_to_text بـ`de-DE` ومن غير `onDevice`، وما نسألوش `locales()` (في Android 13+ بلا تعرّف على الجهاز ما يرجّع حتى جواب: هذا سبب Redmi). كان الخدمة الافتراضية موش متاع Google وتطبيق Google (`com.google.android.googlequicksearchbox`) موجود، نستعملو محرّكو مباشرة. النافذة تتسكّر مع أوّل سكتة، فهي حلّ بديل برك: كان التجهيز ما جاوبش، ولا جلستين متتاليتين ما جاوب فيهم المحرّك بحتى كلمة في 10 ثواني (`SpeechEnd.noResponse`؛ جلسة توفات بسرعة بغلطة ما تتحسبش) والمحرّك عمرو ما سمع شي (`FallbackRecognizer.emptySessionsBeforeDialog`): نافذة Google العادية (`ACTION_RECOGNIZE_SPEECH`)، والنص اللي ترجّعو يتصحّح (`SpeechEnd.complete`). قبل النافذة المحرّك يوقف بالكامل (`GuardedRecognizer` يستنّى `stop`، والمحرّك المباشر يتسكّر في `startDialog`) ونستنّاو الميكروفون يتسيّب (`FallbackRecognizer.micReleaseDelay`)؛ وإلا النافذة تقول «Didn't catch that». النافذة مفتوحة: ما فماش زرّ «توقّف» تحتها. المحرّك اللي خدم مرّة يقعد هو (سكتة الطالب موش عطل). السكتة اللي تسكّر الجلسة: 8 ثواني في speech_to_text (`SttRecognizer.pauseFor`) و5 في محرّك Google والنافذة (`SpeechBridge.SILENCE_MILLIS`). في التستات `useFallbackRecognizer` و`FakeNativeSpeech`.
- **«اقرأ الآن»**: المحرّك في Android موش متواصل (يسكّر الجلسة بعد كل سكتة ويتعاود يبدا، والكلام في الوقت هاذاك يضيع). `SpeechRecognizer.start(onReady:)` يجي كي الميكروفون يسمع بالحق (`onSoundLevelChange` الأوّل في speech_to_text، `onReadyForSpeech` → `ready` في `SpeechBridge`)؛ القراءة تورّي «انتظر…» رمادي، ومن بعد «اقرأ الآن» أحمر مع اهتزاز خفيف (`_MicSignal`).

### المحادثة

- 12 موضوع في كل مستوى من A1 لـB2، ومعاهم مواضيع متاع كل نهار في مستوى واحد: 44 في A1 (`a1_daily.dart`، `conv-a1-…`؛ 56 في الجملة) و58 في A2 (`a2_daily.dart`، `conv-a2-…`؛ 70 في الجملة) و72 في B1 (`b1_daily.dart`، `conv-b1-…`؛ 84 في الجملة) و86 في B2 (`b2_daily.dart`، `conv-b2-…`؛ 98 في الجملة) و113 في C1 (`c1_daily.dart`، `conv-c1-…`؛ الـ12 الأوائل ما فيهمش C1) (`ConversationCatalog` في `lib/data/conversation_catalog.dart`، ملف لكل موضوع في `lib/data/conversations/`، الـmodel في `lib/models/conversation.dart`) × A1 وA2 وB1 وB2. كل وحدة: حوار نموذجي بين زوز (6 جمل في A1/A2، 8 من B1 لـC1)، 10 جمل مفيدة، و5 أسئلة يجاوب عليها الطالب (بلا جواب نموذجي). المعرّفات `conv-introductions` … `conv-job-interview` ما تتبدّلش.
- الترجمة كيف الدروس (`assets/content/<lang>/conv-<topic>.json`، `ContentWalker.conversation`)، كاملة بالفرنسية والإنجليزية. `ContentLocalizer` يترجمها في `ProgressController.conversations`؛ الموضوع الناقص «قيد الترجمة». `test/conversation_content_test.dart` يتثبّت اللي كل موضوع كامل في كل مستوى ولغة وحتى جملة ما تتعاود.
- الشاشات في `lib/screens/conversation/`: بطاقة سوداء في «تعلّم» لكل مستوى مفتوح من A1 لـC1 ← `ConversationListScreen` (موضوع جديد في النهار، والكاملين مفتوحين) ← `ConversationScreen`: الحوار (`DialogueView`: فقاعات بيضاء وسوداء، يتسمع كامل بصوتين ولا جملة بجملة، والترجمة تتخبّى)، الجمل (صوت و`PronunciationSheet.showSentence`)، الأسئلة (`QuestionView`: يجاوب بصوتو والتطبيق يكتب اللي سمعو **بلا تصحيح**؛ الجواب ما يتحفظش، والميكروفون موش لازم باش يكمّل) ← النهاية «أحسنت!» (`_Finished`): الـXP اللي خذاهم بالحق (ما يظهرش كي يعاود الموضوع ولا وصل للحدّ اليومي)، و«الموضوع التالي» (أوّل واحد ناقص بعد هذا، يفتح في بلاصتو)، والعودة للقائمة.
- الإكمال (`completeConversation`، `conversations.done_on`، المفتاح `ConversationTopic.unitKey` = `conv-family/a1`) يتزامن ويتحسب نشاط في السلسلة، ويعطي 20 XP مرّة وحدة لكل موضوع في كل مستوى (`Xp.conversation`). `test/conversation_screen_test.dart`.
- المعارك بين الطلبة مكتوبة (تحت)؛ المجموعات خطة على الورق برك في `docs/conversation_section_plan.md`، وقرارات صاحب المشروع في آخرها (الشاشات الفردية أوّلاً، بلا دردشة، أسئلة التحدّي من تمارين الدروس الموجودة بـ4 خيارات من نفس النوع، على أرباع المستوى، و30 XP في النهار على الأكثر). عيّنة الأسئلة `docs/battle_questions_sample.md` يكتبها `tool/battle_sample_test.dart`.

### الاستماع (Hören)

- 56 تمرين في A1 و70 في A2 و84 في B1 و98 في B2 و112 في C1 (`ListeningCatalog` في `lib/data/listening_catalog.dart`، الـmodel في `lib/models/listening.dart`، `listeningLevels`)، المعرّفات `hoeren-a1-01` ما تتبدّلش. **بصوت الهاتف** (التسجيلات الحقيقية بعد النشر). في C1: بودكاست (`radio`، أيّ وحدة من الثلاثة)، مقابلة (Stimmt / Stimmt nicht / Dazu wird nichts gesagt)، نقاش بأسئلة a/b/c، ومحاضرة. في B1 زادة `lecture` (مرّة) و`discussion` (زوز ضيوف يقولو أساميهم، «شكون قال هذا؟»، الخيارات: الضيفين وBeide). الأنواع وعدد مرّات السماع من الصيغة الرسمية (`docs/listening_plan.md`).
- الشاشات في `lib/screens/listening/`: بطاقة في «تعلّم» ← `ListeningListScreen` (تمرين جديد في النهار) ← `ListeningScreen`: الأسئلة والسماع ← التصحيح بالتفسير ← النص (`DialogueView`؛ **ما يظهرش قبل الأجوبة**) ← النهاية كان 60%، وإلا يعاود. الأجوبة تتحسب في تقرير المهارات (`Skill.listening`)، وما تدخلش للدفتر (تحتاج النص).
- الإكمال (`completeListening`، `listening.done_on`) يتزامن، و20 XP مرّة وحدة. الاقتباس في التفسير لازم يكون حرفياً من النص (`test/listening_content_test.dart`).
- مشتركين: `AnswerOption` (`lib/widgets/answer_option.dart`، مع القراءة) و`TaskFinished` (`task_finished.dart`، مع المحادثة).

### الكتابة (Schreiben)

- الشكل الرسمي (الكلمات، الوقت، المعايير، النقاط) والمصادر في `docs/schreiben_plan.md`. 476 مهمّة من A1 لـC1 (`WritingCatalog` في `lib/data/writing_catalog.dart`، ملف لكل جزء في `lib/data/writing/`، الـmodel في `lib/models/writing.dart`): 56 استمارة و56 رسالة في A1 (من 04: `schreiben_a1_1_daily.dart` و`schreiben_a1_2_daily.dart`)، و35 لكل جزء في A2 (`schreiben_a2_*_daily.dart`)، و28 لكل جزء من الثلاثة في B1 (`schreiben_b1_*_daily.dart`)، و49 لكل جزء في B2 و56 لكل جزء في C1 (`schreiben_b2_*_daily.dart` و`schreiben_c1_*_daily.dart`)، المعرّفات `schreiben-b1-2-03` ما تتبدّلش. الجزء (`WritingPart`) فيه الجمل الجاهزة وقائمة التثبّت، والمهمّة (`WritingUnit`) المطلوب والنموذج والتمارين. نصوص أصلية، والأسماء خيالية.
- الترجمة كيف الدروس (`schreiben-….json`، `ContentWalker.writingPart`)، كاملة بالفرنسية والإنجليزية. `test/writing_content_test.dart` يتثبّت العدد والكلمات والتكرار.
- الشاشات في `lib/screens/writing/`: بطاقة سوداء في «تعلّم» ← `WritingListScreen` (مهمّة جديدة في النهار) ← `WritingScreen` بخطوات أيقونات: المطلوب، الجمل، التمارين (اختيار، فراغات `WritingGapsView`، ترتيب `WritingOrderView`)، النموذج، الكتابة (`WritingEditor`: عدّاد، `WritingTimer` ينبّه وما يسكّرش، قائمة التثبّت، والمسودّة تتحفظ وحدها وتتزامن في `writing`). استمارة A1 (`WritingForm`) يصحّحها التطبيق، وبلا خطوة نموذج.
- «أنهيت» يتفتح من نصف الكلمات المطلوبة (`requiredWords`، الحدّ الرسمي)؛ 30 XP مرّة وحدة (`completeWriting`، `writing.done_on`).
- **التقييم بالذكاء الاصطناعي** (مطفي، `WritingAssessment` في شاشة النهاية): تحت.

### التحدّي ضدّ الوقت

- بلا إنترنت وبلا Firestore، من A1 لـB2: بطاقة سوداء بأيقونة ذهبية في «تعلّم» تحت المحادثة ← `ChallengeScreen` (`lib/screens/challenge/challenge_screen.dart`): القواعد ← 10 أسئلة، 15 ثانية لكل واحد (ضغطة وحدة هي الجواب، بلا تصحيح وسط اللعب) ← النتيجة، والأجوبة الغالطة بالتفسير، و«العب مرّة أخرى». نفس الأسئلة والنقاط في المعارك (تحت).
- **الأسئلة** (`ChallengeCatalog` في `lib/data/challenge_catalog.dart`، الملفات في `lib/data/challenges/`): 80 مجموعة `a1-battle-01` … `b2-battle-20` (ما تتبدّلش)، 20 لكل مستوى، 5 لكل ربع من دروسو، و7 قواعد و3 كلمات في كل وحدة. الملف فيه مفتاح التمرين (`exerciseKey`) والخيارات المزيودة برك: خيار رابع لتمارين القواعد، والثلاثة الغالطين للكلمات (من نفس الدرس ونفس النوع)؛ البقية (النص، الترجمة، التفسير) تجي من الدرس. الخيارات المزيودة بالألماني، فما تحتاجش ترجمة. ما فماش أسئلة من اختبارات الدروس ولا الامتحانات الشاملة (`test/challenge_content_test.dart`). بعد أي تبديل: `flutter test tool/battle_questions_test.dart` يكتب `docs/battle_questions.md` للمراجعة. `ChallengeQuestion.options` بترتيب ثابت في كل هاتف ولغة (المعارك تبعث أرقام)؛ الشاشة تخلّطهم.
- **الترجمة ما تظهرش وقت اللعب** (جملة الفراغ، `_QuestionText.showTranslation`)، وتظهر في النتيجة مع كل سؤال غالط. فالجواب لازم يكون وحدو الصحيح بلا ترجمة: كان خيار الدرس الغالط ينجم يكون صحيح بلاها، القائمة في `lib/data/challenges/` تولّي 3 خيارات تعوّض خيارات الدرس الكل.
- **الفتح**: المجموعة تتلعب كي دروس ربعها الكل كملت (`openChallengeSets`)؛ مستوى قبل نتيجة تحديد المستوى ولا وضع المطوّر: الكل. المجموعات الجديدة قبل اللي تلعبت.
- **النقاط** (`lib/models/challenge.dart`، 120 على الأكثر): 10 لكل صحيح، ومع 6 صحاح على الأقل +20 في 60 ثانية و+10 حتى 100. **XP** (`challengeXp`): 10 مع 6 صحاح، 5 مع 3، و`Xp.challengeDailyCap` = 30 في النهار داخل حدّ 300. المفتاح `challenge:<اليوم>:<الرقم>:<XP>` (الدمج يقرا منو القيمة).
- أحسن نتيجة (`challenges.best`) على الهاتف هذا برك: ما تتزامنش. الأجوبة ما تدخلش في الدفتر ولا في تقرير المهارات (الوقت الضيّق موش قياس)، أما التحدّي يتحسب نشاط في السلسلة.

### المعارك بين الطلبة

- بحساب مؤكَّد، من A1 لـB2: بطاقة «المعارك» تحت التحدّي في «تعلّم» ← `BattlesScreen` ← `BattleScreen` (`lib/screens/battle/`). بلا حساب: زرّ «ادخل لتلعب المعارك» برك. نسخة بلا حسابات (release توّا): البطاقة ما تظهرش. اللعب نفسو `ChallengePlay` (`lib/screens/challenge/challenge_play.dart`)، مشترك مع التحدّي.
- غير متزامنة: كل واحد يلعب وقتاش يحبّ في 7 أيام (`battleLifetime`)، والأكثر نقاط يربح (التساوي تعادل). **صاحب**: رمز من 8 حروف (`newBattleCode`؛ `findBattleCode` يقبل الرسالة الكل)، نسخ ولا نافذة الإرسال (`shareText`، القناة `deutsch_master/share`). بلا رابط: يلزمو صفحة ويب. **عشوائية** (`pickRandomBattle`، نفس الربع): طالب لعب ويستنّى خصم ← ولا نتيجة مسجّلة (`BattleGhost`) ← ولا معركة جديدة تستنّى. في الزوز الأخيرين البلاصة تقعد مفتوحة لطالب آخر، فصاحبها ينجم يكون عندو خصمين.
- الأسماء «طالب 4821» برك (`battleStudent`)، بلا دردشة. نتيجة الخصم ما تظهرش في الشاشة قبل ما يكمل الطالب.
- `BattleController` (في `AccountController.battles`) ← `BattleBackend` ← `FirestoreBattles`. الوثائق: `battles/{الرمز}` (المستوى، الربع، المجموعة، ترتيب الأسئلة، الطرفين، البدايتين، النتيجتين، النتيجة المسجّلة)، و`users/{uid}/battle/answers` (أجوبة آخر معركة، يقراها كان صاحبها).
- **ضدّ الغش في `firestore.rules`**: المجموعة والترتيب يتكتبو مع الإنشاء وما يتبدّلوش؛ بداية وحدة ونتيجة وحدة لكل طرف بوقت الخادم؛ القواعد **تصحّح الأجوبة وتحسب النقاط** (`finishesBattle`، نفس `challengePoints`)؛ 3 دقايق على الأكثر، والوقت المبعوث ما ينقصش على وقت الخادم أكثر من 15 ثانية (`battleElapsed`). اللي يخرج وسط اللعب: أجوبتو تتبعث والباقي غالط.
- **مفاتيح التصحيح** في `firestore.rules` تتولّد: بعد أي تبديل في `lib/data/challenges/` ولا في تمرين مستعمل فيها، `flutter test tool/battle_rules_test.dart` ونشر القواعد (`test/battle_rules_test.dart` يرسب كان نسيناها). مجموعة منشورة: ما نبدّلوش جوابها، النسخ القديمة تترفض نتايجها.
- **XP**: 5 من 3 أجوبة صحيحة (`recordBattle`)، و5 أخرى للربح (`claimBattleWin`، تنجم تجي بعد أيام وما تتحسبش نشاط)، الكل في `Xp.challengeDailyCap` = 30. المفاتيح `challenge:<اليوم>:battle-<الرمز>:<XP>` و`win-<الرمز>`.
- المعارك تتقرا كي تتحلّ الشاشة برك (دقيقتين في الذاكرة)، والأقدم من 30 يوم تتحذف. حذف الحساب يبدّل المعرّف بـ«deleted» ونتيجة الخصم تقعد.
- القوائم المرتّبة تحتاج `firestore.indexes.json` (المحاكي ما يتثبّتش منهم). في التستات `FakeBattles`.

### الذكاء الاصطناعي (مكتوب، مطفي، ما تنشرش)

- **نبداو بالتصحيح وحدو**: `AppFeatures.aiFeatures = {sentence, writing}` (`AiController.offers`)؛ الشريك (18+) والنطق (بعد تجربة 50 تسجيل) ما يظهروش حتى كي `ai` مشعول.
- المفتاح `AppFeatures.ai` (`lib/app_features.dart`، `false`): `main` ما يعطيش `AiBackend` ← `AccountController.ai` = null ← حتى بطاقة ولا زرّ ما يظهر. ما يتشعلش قبل قائمة «قبل النشر» في `functions/README.md` (Blaze، تسجيل App Check في Console: الكود في `lib/services/app_check.dart` يتشغّل مع `ai` برك، المفاتيح، السياسة).
- **الخادم** في `functions/` (TypeScript، `europe-west9`): `correctSentence` و`conversationTurn` (Claude Haiku 5.5)، `checkPronunciation` (`gpt-transcribe`)، `reportReply`. حساب ببريد مؤكَّد، حصّة لكل طالب وحدّ عام (`config/ai`، ناقصة = مطفي). المفاتيح من Secret Manager برك. ينشر بـ`firebase.functions.json` وحدو، موش `firebase.json`. التستات: `npm test`، `test:emulator`، `test:e2e` في `functions/`.
- **التطبيق**: `AiBackend` ← `FunctionsAi`، و`AiController`. الموافقة لكل ميزة ولكل حساب (`ai.consent`، الهاتف هذا برك)، والشريك يلزمو 18 سنة. الشاشات في `lib/screens/ai/`: `AiGate` (الحساب والموافقة)، التصحيح، الشريك، `AiPronunciation` في `PronunciationSheet` كي تعرّف الهاتف ما يخدمش برك، و`AiConsentTile` في «حسابي». زرّ بلاغ تحت كل جواب. لا XP، ولا دفتر، ولا حفظ.
- **تقييم الكتابة**: `correctWriting` (90 ثانية): التطبيق يبعث معرّف المهمّة والنص؛ المطلوب في `functions/src/writing_tasks.ts`، **يتولّد** من `lib/data/writing/` (`flutter test tool/writing_tasks_test.dart` بعد أي تبديل). النموذج يعطي التقديرات A–E والشرح والأغلاط والنص المصحّح برك؛ النقاط يحسبها `functions/src/writing.ts` من الجدول الرسمي (المهمّة E = صفر)، وتتعرض «تقديرية». `writingMaxText` = `maxWriting`.
- موضوع محادثة جديد يتزاد في `functions/src/scenarios.ts` زادة (`test/ai_test.dart` يتثبّت). في التستات `FakeAi`.

### الاشتراك (أساس برك، مطفي)

- القرار في `docs/subscription_plan.md`: **A0 برك مجاني**، ومن A1 لـC1 والذكاء الاصطناعي بالاشتراك (تونس 39/239 د.ت، أوروبا 12.99/79.99 €؛ الأسعار في Play Console برك). توّا **الطلبة الكل عندهم كل شي مجاناً**: `AppFeatures.subscription = false` ← `SubscriptionScope` فارغ ← `hasPlus(context)` = true، وبطاقة «حسابي» ما تظهرش.
- `SubscriptionService` (الواجهة؛ `NoSubscriptions` بلا متجر، ما فماش RevenueCat) ← `SubscriptionController` ← `PaywallScreen` (`lib/screens/subscription/`): السعر من المتجر برك، والتجديد والإلغاء مكتوبين قبل الشراء. الخادم لازم يتثبّت من الاشتراك وحدو كي يتربط. في التستات `FakeStore` (آخر معامل في `pumpApp`)، `test/subscription_test.dart`.
- كي يتشعل: `SubscriptionScope.isLevelOpen` (`freeLevels`). **كل شاشة جديدة تفتح محتوى مستوى تبدا بـ`ensurePlus(context, levelCode)`** (`plus_gate.dart`)، والذكاء الاصطناعي في `AiGate`. الانتهاء يسكّر وما يمسحش التقدّم. تحديد المستوى مجاني، ونتيجة A1+ تحلّ شاشة الاشتراك؛ دفتر الأخطاء بـ`openMistakes`. `test/subscription_access_test.dart` يمرّ على كل باب في كل مستوى (باب جديد يتزاد في `_doors`). شاشة الاشتراك تذكر ميزات الذكاء الاصطناعي المشعولة برك.
- القرارات المفتوحة الكل في `docs/decisions_pending.md`.

### القراءة

- نصوص أصلية لكل مستوى (`LevelDefinition.readings`، `ReadingPassage` في `lib/models/reading.dart`، المحتوى في `lib/data/readings/`): A0 عشرة (نص بعد كل درس)، A1 56 (عشرين طويل و36 قصير متاع كل نهار من 21 لفوق، في `a1_short_readings.dart`)، A2 70 (عشرين و50 قصير، `a2_short_readings.dart`)، B1 84 (عشرين و64 قصير، `b1_short_readings.dart`)، B2 98 (عشرين و78 قصير، `b2_short_readings.dart`)، وC1 112 (عشرين و92 قصير، `c1_short_readings.dart`). المعرّفات `a0-reading-01` … ما تتبدّلش.
- النص يتفتح كي يكمّل الدرس `afterLessonId` (`isReadingUnlocked`). النصوص بترتيب الدروس، والعشرين الأوائل من الأقصر للأطول (القصار 50–130 كلمة)، كل نص يستعمل كلمات الدروس اللي قبلو برك (ما فيهش أسماء من دروس جاية)، والنصوص مع بعضهم يغطّيو كلمات المستوى الكل (`test/reading_content_test.dart` يتثبّت).
- المراحل (`ReadingScreen`، كل مرحلة بمفتاحها باش تبدا من فوق): يسمع (TTS) ويقرا ← أسئلة فهم بالألماني (3–6؛ اختيار ولا richtig/falsch، النجاح `readingQuizPassPercent` = 70%؛ تنبيه بالميكروفون يقول اللي القراءة بالصوت تجي بعدها) ← يقرا النص بصوتو (`speech_to_text` بالألماني، `SpeechRecognizer` في `lib/services/speech_recognizer.dart`)، والتطبيق يقارن ويلوّن الكلمات الصحيحة والغالطة واللي ما تقالتش. النجاح `readAloudPassPercent` = **90%** (بلاصة وحدة).
- **القراءة بالصوت جملة بجملة** (`SentenceReading` في `lib/services/sentence_reading.dart`، `splitSentences`: ما يقسمش بعد اختصار ولا تاريخ «3. März» ولا كي اللي بعدها تبدا بحرف صغير): الجملة الحالية مظلّلة بالأحمر الفاتح. الكلام يتقارن مع **الجملة الحالية برك** (`alignReached`، بالنقاط: صحيح +2، غالط/ناقص/زايد −1؛ كي يتساواو، الكلمة تتقابل مع أقرب كلمة مسموعة والباقي للجملة الجاية)؛ ما فماش قفز لجمل قدّام (كان قبل: كلمة غالطة تتحسب لجملة بعيدة وجمل تتشطب). الجملة تكمل كي يوصل لآخرها (آخر كلمة صحيحة، ولا كلمتين بعدها، ولا الجلسة توفات)، وما نتعدّاوش للجاية كان كي **تنجح** (`passPercent` = `readAloudSentencePassPercent`، 80% من كلماتها؛ النص الكل يلزمو 90%) ولا كي يضغط «تخطَّ الجملة» (`skipSentence`: كلماتها ناقصة). الجملة اللي ما نجحتش (`SentenceReading.failure`): التسجيل يوقف، كلماتها تقعد ظاهرة كيف تسمعت، ورسالة حمراء ثابتة «لم تقرأ الجملة قراءة صحيحة» مع زرّ كبير «أعد القراءة» يعاودها من أوّلها في جلسة جديدة (الكلام اللي بعد في نفس الجلسة ما يتحسبش، `needsNewSession`). كي يسكت والجملة ما عادش تنجم توصل للنسبة (ولا حتى كلمة ما طابقت)، ما تنجحش في الحين، موش «تابع» من وسطها. الجمل اللي ما وصلهاش ما تتلوّنش ولا تتشطب. المقارنة متسامحة (`sameWord`): كبير/صغير، ß/ss، الـ umlauts، وحرف ناقص ولا زايد من 4 حروف («käs» = «Käse»)، حرف مبدّل من 6، وزوز من 9 (Hund ≠ Hand، der ≠ den). الكلمات في أوّل جلسة اللي ما تسمعتش (5 على الأكثر، تأخير الميكروفون) ما تتحسبش ناقصة: يعاودها مرّة في جلسة جديدة قبل ما الجملة تتحسب (`SentenceReading.retrying`)، وجلسة بلا كلام ما تستعملش الفرصة. كي يوقف التسجيل وسط جملة: «تابع من حيث توقّفت» يبدا من أوّل كلمة ما تسمعتش. الكلمات اللي ما وصلهاش (`ReadWordStatus.pending`) ما تتحسبش، والنتيجة النهائية كي يكمّل النص الكل. نافذة Google رجّعت جملة كاملة: تتحلّ وحدها للجملة الجاية.
- كان التعرّف على الكلام ما يخدمش على الهاتف (ولا الإذن مرفوض)، يتجاوز القراءة بالصوت والنص يتحسب بالفهم برك.
- بلاصة لشرح الأغلاط بالذكاء الاصطناعي: `MistakeExplainer` (`NoMistakeExplainer` توّا، الواجهة تورّي «قريباً»). ما فماش API مربوط.
- أحسن نتيجة تتحفظ (`reading.results`)، ونتيجة أضعف ما تبدّل شي.

### الحسابات (اختيارية)

- `AuthService` (`lib/services/auth_service.dart`) هي الواجهة؛ `FirebaseAuthService` التنفيذ الوحيد اللي يعرف Firebase، والأخطاء تتحوّل لـ`AuthProblem` (النص بـ`l10n.authProblem`). `AccountController` + `AccountScope.maybeOf(context)`: null = الحسابات موش متاحة وما تظهر حتى حاجة. مشروع Firebase في `FirebaseConfig.current` (`lib/services/firebase_config.dart`).
- «حسابي»: `AccountTile` ← `AccountScreen` (بريد وكلمة سر من 8 حروف، Google، تأكيد البريد، نسيان كلمة السر، الخروج، الحذف). ما فماش طلب حساب في البداية، وحتى شاشة ما تستنّى الشبكة. زرّ «عندي حساب» (`HaveAccountButton`، في أوّل خطوتين من البداية وفي اختبار تحديد المستوى الإجباري) ← `AccountScreen(restoring: true)`: كي يوصل تقدّم الحساب تتسكّر وحدها ويدخل للتبويبات بلا أسئلة وبلا اختبار؛ حساب فارغ: رسالة، ويكمّل البداية.
- الخروج وحذف الحساب **ما يمسّوش التقدّم على الهاتف**؛ الحذف ينحّي الخانة في الترتيب والتقدّم من الخادم قبل الحساب (`eraseThen`).
- **المزامنة** (`SyncController` في `lib/state/sync_controller.dart`، موجودة في `AccountController.sync`): `ProgressStore` هو المصدر، و`ProgressBackend` (`FirestoreBackend`) الخادم: `users/{uid}/progress/{core|vocab|mistakes|writing}` = `{schema, data (نص JSON), updatedAt}`. كل كتابة transaction (قراءة، دمج، كتابة). يرفع بعد 30 ثانية من آخر تغيير وفي الخلفية وقبل الخروج؛ ويقرا عند الدخول وفتح التطبيق.
- **الدمج** (`mergeProgress` في `lib/models/progress_merge.dart`، بلا Firebase) بثلاثة أطراف: `base` (آخر نسخة تزامنت، `sync.base.*`)، الهاتف، والخادم. **مفتاح جديد في `ProgressStore` لازم يتزاد في `exportPart`/`importPart` وفي `mergeProgress`**، ويتكتب بـ`_saved`، وإلا ما يتزامنش. شكل ما تفهموش النسخ القديمة: كبّر `progressSchema`.
- حساب آخر على نفس الهاتف (`sync.owner`): ما يتزامن شي حتى يختار الطالب (`SyncCard`). اقتراح الحساب في الرئيسية بعد أوّل درس (`AccountOfferCard`).
- **الترتيب الأسبوعي** (`LeaderboardController` في `lib/state/leaderboard_controller.dart`، موجود في `AccountController.leaderboard`؛ `LeaderboardBackend` ← `FirestoreLeaderboard`؛ الحسابات في `lib/models/leaderboard.dart`): ترتيب واحد للكل، بـXP من الاثنين. بلا Cloud Functions (خطة Spark).
  - `leaderboards/{تاريخ الاثنين}/entries/{uid}` = `{name, xp, days, updatedAt}`، و`days` = XP كل يوم (7، من الاثنين). أسبوع جديد = لوحة جديدة. `users/{uid}` = `{nickname, hidden, week, updatedAt}`، و`week` باش الخانة القديمة تتحذف.
  - تتكتب الخانة بعد مزامنة ناجحة برك (`SyncStatus.synced`)، وكان البريد مؤكَّد. **ضدّ الغش** في `firestore.rules`: 0–300 لكل يوم (`Xp.dailyCap`: كان يتبدّل، بدّلو في القواعد)، نهار ما بداش = 0، الأسبوع الحالي وخانتو برك.
  - الكل «طالب 4821» (`studentNumber`، من الـuid: ما تبدّلش الحساب). الاسم المستعار (`nicknameProblem`، نفس الشكل في القواعد: بلا `@` ولا نقطة) مكتوب ومسكّر: `LeaderboardController.nicknames` في التطبيق و`nicknamesOpen()` في `firestore.rules`؛ ما يتفتحوش قبل زرّ إبلاغ وحظر (`docs/play_store/data_safety.md`). البريد ما يتكتبش في الترتيب أبداً. الطالب ينجم يخفي روحو.
  - القراءة: 50 وثيقة في كل تحميل، فالشاشة برك تقرا (موش الرئيسية)، بـ10 دقايق في الذاكرة. البلاصة خارج الـ50 بـ`count()` بحدّ 1000.
  - «طالب 4821 فاتك، ارجع!» (`overtakenBy`): يقارن مع آخر زيارة للترتيب، في الرئيسية وفي الترتيب، بقراءة 5 وثائق مرّة كل 6 سوايع على الأكثر. داخل التطبيق برك: إشعار والتطبيق مسكّر يحتاج Cloud Functions.
  - `LeaderboardTile` في الرئيسية ← `LeaderboardScreen`. بلا حساب يتشاف برك. أقل من 5 طلبة (`leaderboardFewStudents`): جملة «ادعُ صديقاً» تحت القائمة.
- المشروع: `deutsch-master-dev` (Firestore في `europe-west9`). `lib/firebase_options.dart` من `flutterfire configure`؛ الإعدادات في Dart برك، بلا `google-services.json` وبلا plugin متاع Gradle (كان `flutterfire` زادهم، نحّيهم). نسخة **release بلا حسابات** حتى يتعمل مشروع الإنتاج ويتزاد في `FirebaseConfig.current`.
- قواعد Firestore في `firestore.rules`، وتستاتها في `test_rules/` (المحاكي، يحتاج Java): `cd test_rules && npm install && npm test` (Java من Android Studio: `jbr/bin` في الـPATH)، ومن بعد `firebase deploy --only firestore --project deutsch-master-dev`. كل مرحلة تفتح كان الوثائق اللي تستعملها.
- في التستات: `FakeAuth` في `test/helpers.dart` و`FakeBackend` و`FakeLeaderboard` (`pumpApp(tester, saved, onboarded, auth, backend, leaderboard)`)؛ بلا `auth` التطبيق بلا حسابات، وبلا `backend` بلا مزامنة، وبلا `leaderboard` بلا ترتيب.

### ضدّ الغش

- **حماية الشاشة** في الدروس والاختبارات والامتحانات (`SecureScreen` / `ScreenGuard` في `lib/services/screen_guard.dart`، القناة `deutsch_master/screen_guard`): Android `FLAG_SECURE` في `MainActivity.kt`؛ iOS يغطّي الشاشة كي تتسجّل (`isCaptured`) في `AppDelegate.swift`. الشاشات المتراكبة تتحسب، والحماية تتنحّى مع آخر وحدة. تخدم في نسخة **release** برك (`ScreenGuard.enabled = kReleaseMode`): في debug الـ screenshots مسموحة باش نجرّبو.
- النص ما يتنسخش (حتى `SelectableText` ولا `SelectionArea` في الاختبارات والامتحانات)، وخانات الكتابة بلا نسخ ولصق (`enableInteractiveSelection: false`).
- الخروج من التطبيق وسط قسم امتحان: أول مرّة تنبيه، والثانية القسم يتسلّم وحدو.
- ترتيب الأسئلة (داخل كل جزء) والخيارات يتبدّل في كل محاولة (`ExamScreen.createRandom`، `QuizScreen.createRandom`)؛ الجواب يتسجّل برقم الخيار الأصلي، والمفاتيح في الواجهة كذلك (`'${q.id}-$original'`).
- قبل كل امتحان جملة على الأدوات الخارجية (`examHonestyNote` في ARB).

### الامتحانات التدريبية

- الامتحانات: 3 صيغ (ÖSD، Goethe، telc) × المستويات A1–C1 × 10 امتحانات تدريبية. المحتوى الجاهز توّا امتحان واحد: `goethe-a1-01` (Hören، Lesen، Schreiben، وSprechen «قريباً»). البقية تتعرض «قريباً».
  - امتحانات مستوى تتفتح مع المستوى نفسو، يعني بعد النجاح في الامتحان الشامل للمستوى اللي قبلو (`ProgressController.isExamLevelUnlocked`). في نسخة debug فما مفتاح «وضع المطوّر» يفتح الكل.
  - كل قسم عندو Timer ويتسلّم وحدو كي يوفى الوقت. التدريبات تقعد بالوقت الرسمي متاع الصيغة. الاستماع بـ`flutter_tts` (de-DE)، مرتين برك لكل تسجيل. الكتابة تتحفظ من غير تصحيح.
  - النجاح: 60% في كل قسم يتصحّح (الاستماع والقراءة).

## قواعد أساسية

- **كل نص يشوفو الطالب بلغة الشرح اللي اختارها؛ المصدر بالعربية الفصحى البسيطة**، موش باللهجة. نصوص الواجهة في `app_ar.arb` (ما تكتبش نص واجهة مباشرة في الـwidgets). محتوى الدروس والكلمات والنصوص والامتحانات مازال بالعربي في الكود ويتترجم بملفات المحتوى (تحت). قوالب تمارين المفردات (`vocab…` في ARB، `VocabularyExercises.practice/quiz/support(…, l10n)` من `LessonExercises` بـ`context.l10n`)، وجنس الاسم (`l10n.articleGender`)، وتعليمة المفردات في تحديد المستوى (`placementBank(l10n, …)`) في ARB؛ `allVariants` (تحويل المفاتيح القديمة) يقعد بالعربية، فالنص العربي المولّد ما يتبدّلش حرف. حقول المحتوى بأسماء محايدة (`Lesson.title`، `Word.meaning`/`exampleTranslation`، `Phrase.translation`، `ReadingPassage.titleTranslation`) وقيمتها بلغة المصدر. كل نص فيه مفتاح ثابت من بلاصتو (نفس شكل مفاتيح الدفتر): `ContentWalker` (`lib/content/content_walker.dart`) يمرّ على المحتوى مرّة وحدة، ومنو `courseStrings` (يجمع النصوص) والترجمة، فالمفاتيح ديما نفسها. `test/content_strings_test.dart` يتثبّت اللي حتى نص عربي في `lib/data/` ما طاح.
  - **الترجمة** في `assets/content/<lang>/<file>.json` (ملف لكل درس ولكل امتحان، و`<level>_readings` و`levels`؛ المجلّد مسجّل في `pubspec.yaml`): `{"key": {"text", "source"}}`، و`source` بصمة النص العربي (`sourceHash`، `ContentTranslations` في `lib/content/content_translations.dart`). كي يتبدّل النص العربي، الترجمة تولّي قديمة وما تتستعملش.
  - **الطريقة**: `flutter test tool/extract_content_test.dart` يكتب المرجع في `build/content/ar/` وفيشة لكل لغة في `build/content/<lang>/` (`source` و`text`، والتقرير في `<lang>_report.txt`)؛ المترجم يعمّر `text`؛ `flutter test tool/import_content_test.dart` يكتب `assets/content/<lang>/`. `test/content_translations_test.dart` يتثبّت: المفاتيح موجودة، ما فماش ترجمة قديمة، الألماني بين `[[ ]]` من النص الأصلي، والمعنى ما يتكرّرش في الدرس. الفرنسية والإنجليزية: المستويات الستّة (A0–C1) مترجمين كاملين (الدروس الكل، الامتحانات الشاملة العشرة لكل مستوى، عناوين النصوص، اسم المستوى ووصفو، والامتحان التدريبي `goethe-a1-01`؛ التستات تتثبّت اللي ما يرجعوش ناقصين، الخريطة `complete`: مستوى جديد كامل يتزاد فيها). درس جديد يتزاد عنوانو بالفرنسية والإنجليزية معاه، وإلا `french_layout_test` يرسب؛ التستات اللي تحتاج درس «ما تترجمش» تستعمل `useAlphabetOnlyFrench` ولا `useUntranslatedA2` (`test/helpers.dart`).
  - **بلا دارجة**: `test/arabic_review_test.dart` يرسب على كلمة دارجة في أي نص عربي في التطبيق (القائمة في `test/support/arabic_review.dart`)، و`flutter test tool/arabic_review_test.dart` يكتب `docs/arabic_review.md`. قدّاش من محتوى في كل مستوى وشنوّة ناقص: `flutter test tool/content_coverage_test.dart` يكتب `docs/content_coverage.md`.
  - **تقرير التغطية**: `flutter test tool/translation_coverage_test.dart` يكتب `docs/translation_coverage.md` (لكل مستوى وقسم، والواجهة، ونصوص iOS؛ وشنوّة يلزم لفتح اللغتين)، و`test/translation_coverage_test.dart` يرسب على أي نص ناقص (الحساب في `test/support/translation_coverage.dart`). نص إذن جديد في `Info.plist` يتزاد في `ios/Runner/<lang>.lproj/InfoPlist.strings`.
  - **الفرنسية تخاطب الطالب بـ«tu» ديما** (قرار صاحب المشروع)، حتى كي الألماني «Sie» (مهامّ الكتابة، أسئلة المحادثة). «vous» برك للجمع، ولترجمة «Sie» في الحوارات والأمثلة والرسائل الرسمية. `test/content_translations_test.dart` يتثبّت.
  - **السهم**: «←» بين مقطعين في جملة عربية برك (نص مصدر، يتترجم «→»). بين كلمتين لاتينيتين بلا `[[ ]]`، ولا داخل `[[ ]]`: «→» حتى في العربي، لأنو يتعرض من اليسار.
  - **`ContentLocalizer`** (`lib/content/content_localizer.dart`): `ProgressController.refreshContent` يحمّل ترجمة لغة الشرح (`ProgressController.loadContent`، من الـ assets) ويبني المحتوى بيها في `levelDefinitions`؛ يتعاود مع `setLanguage` ووضع المطوّر، وآخر اختيار يربح. الشاشات تاخذ المحتوى من `levelDefinitions` (موش `Course.levels`)، والامتحانات التدريبية بـ`localizedExam` (`ExamScreen.open` يعملها). الدرس ولا الامتحان اللي فيه نص واحد ناقص يقعد بالعربية ويتسجّل (`isTranslated`)، أما عنوان الدرس فيتترجم وحدو (`Lesson.withTitle`) لأنو يتعرض وهو مقفول؛ أسماء المستويات وعناوين النصوص: الناقص بالعربية. مفاتيح التمارين (`exerciseKey`) نفسها في كل لغة، فالدفتر وXP ما يتأثّروش.
  - **المحتوى اللي ما تترجمش ما يتعرضش بنص لغة** (`ensureTranslated` في `lib/widgets/translation_gate.dart`): `LessonScreen.open`/`replaceWith` و`ExamScreen.open` يورّيو تنبيه (`contentNotTranslated`) بلاصة ما يفتحو. في «تعلّم» الدرس والامتحان الشامل «قيد الترجمة» (`inTranslation`)، رمادي؛ وبطاقة المتابعة في الرئيسية (`ContinueCard.translated`) تقولها بلاصة الزرّ. كلمات الدرس ما تتعرضش في قائمة الكلمات وما تدخلش للمراجعة بالبطاقات (`dueWords`)، أما `learnedWords` (العدد والشارات) ما يتنقصش. اختبار تحديد المستوى يستنّى المستويات اللي يسأل منها تتترجم الكل (الستّة مترجمين، فيخدم بالفرنسية والإنجليزية). التقدّم والنجاح في المستوى ما يتأثّروش (`test/translation_gate_test.dart`).
- **العدد مع الاسم** ديما برسالة ICU plural في ARB: `l10n.countQuestions(n)`، `countQuestionsOblique` بعد حرف جرّ («سؤالين»)، `countConsecutiveDaysWord` للمعدود بلا رقم. بالعربي (فئات CLDR): 1 «سؤال واحد»، 2 «سؤالان»، 3–10 بالجمع «3 أسئلة»، 11–99 بالمفرد المنصوب «15 سؤالاً»، وبعد 100 حسب آخر رقمين (805 كلمات). ما تكتبش `$n دقيقة` باليد؛ اسم جديد = رسالة `countX` جديدة (`test/arabic_count_test.dart`).
- **الاتجاه يتبع لغة الشرح** (العربية RTL، الفرنسية LTR): `MaterialApp.locale` = `progress.language.locale`، فالاتجاه يجي وحدو؛ ما تكتبش `TextDirection.rtl` باليد (الألماني ورموز المستويات LTR). `TextDirection.ltr` للقيم بلا كلمات عربية برك («3 / 10»، «80%»): «1 من 7» في LTR تولّي «17 من». وسط جملة عربية اكتب «{a}/{b}» بلا فراغات، وإلا الرقمين يتقلبو (`test/text_direction_test.dart`). استعمل `EdgeInsetsDirectional` و`AlignmentDirectional` و`start/end` بدل `left/right` كي يكون الاتجاه مهم.
- **كل نص ألماني يتعرض بـ`GermanText`** (`lib/widgets/german_text.dart`)، اللي يفرض LTR باش الترقيم يقعد في بلاصتو («Wie heißt du?»). للنص العربي اللي فيه كلمات ألمانية استعمل `MixedText`، وحطّ الألماني بين `[[` و`]]` في المحتوى.
- رموز المستويات (A0، B1…) تُعرض بـ`textDirection: TextDirection.ltr`.
- **الامتحانات تدريبات أصلية**: ما تنقلش حتى نص ولا شعار من امتحان رسمي. الأسماء ديما «تدريب بصيغة …»، موش «امتحان رسمي»، والأسماء والأماكن في المحتوى خيالية.
- **Material يجي من `package:material_ui/material_ui.dart`** وليس من `package:flutter/material.dart` (نسخة Flutter هذي تفصل Material في package).
- **الترجمة بـ gen-l10n**: `flutter_localizations` و`intl` في `pubspec.yaml` (`generate: true`)، والإعداد في `l10n.yaml`. نصوص الواجهة في `lib/l10n/arb/app_<lang>.arb` (العربي `app_ar.arb` هو المصدر)، والكود يتولّد في `lib/l10n/generated/` مع `flutter pub get` (ولا `flutter gen-l10n`) ويدخل لـ git. في الـwidgets `context.l10n.…` (`lib/l10n/l10n.dart`)، ومن غير context `lookupAppLocalizations(locale)`؛ الـmodels ما فيهاش نصوص: أسماء الـenums (الهدف، الأيام، المهارات، الشارات، أقسام الامتحان، التقييم، عنوان الامتحان) في `lib/l10n/labels.dart` (`l10n.planGoal(plan)`، `l10n.examTitle(exam)`…). كلمة بالخط العريض وسط جملة: `spanWithBold`. التذكيرات تاخذ `l10n` واسم القناة (`ReminderChannel`) من لغة الشرح. لغة ما تتفتحش (`openLanguages`) قبل ما يكون ملفها فيه نصوص `app_ar.arb` الكل (`test/l10n_test.dart`)؛ الناقص يرجع للعربي. `app_fr.arb` و`app_en.arb` مترجمين كاملين (الواجهة)، والزوز مازالو مقفولين (`openLanguages`) حتى يقول صاحب المشروع. التستات ما تتأثّرش بالقرار: `useOpenLanguages` في `test/helpers.dart` يحدّد الحالة، و`pumpApp` بهاتف عربي. حالة ترجمة المحتوى فوق، في «الطريقة».
  - `MaterialApp.localizationsDelegates` = `appLocalizationsDelegates` (في `l10n.dart`). **ما تستعملش `AppLocalizations.localizationsDelegates` المولّدة ولا `import 'package:flutter_localizations/…'`**: فيهم `GlobalMaterialLocalizations` متاع الـSDK (مبني على `flutter/material.dart`)، وwidgets متاع `material_ui` يلزمهم النسخة متاع `material_ui`، والزوز في نفس الملف يعملو تعارض في الأسماء. `test/l10n_test.dart` يتثبّت.
- **الفرنسية أطول من العربية**: ما تقصّش نص بـ`ellipsis`؛ خلّيه يولّي سطرين، ولا نص قصير (`comingSoonShort` في مربّعات الامتحانات)، ولا `FittedBox` بـ`scaleDown`. `test/french_layout_test.dart` يمرّ على التبويبات الخمسة بالخط الحقيقي (عرض 320 و360 و412، وخط ×1.3، بالثلاث لغات).
- الخط: **Tajawal** (يدعم العربي واللاتيني)، مضمَّن في `assets/fonts/` (أوزان 400/500/700، رخصة OFL). ما يحتاجش إنترنت.
- الألوان كلها في `lib/theme/app_colors.dart`، والثيم في `lib/theme/app_theme.dart`، والزوايا والظلال والمسافات في `lib/theme/app_tokens.dart`. ما تكتبش ألوان مباشرة في الـ widgets (حتى `Colors.white`).

### الهوية البصرية (branch ‏`redesign`، `docs/design/redesign_audit.md`؛ `docs/design/brief.md` هي الهوية القديمة)

- اللوحة: أحمر `#DD0000` (الأزرار والحالة النشطة)، أسود `#0B0B0B` (رأس الشاشات، البطاقات المميّزة، العناوين)، أصفر `#FFC400` (XP والمكافآت، والتقدّم على الأسود)، أبيض للبطاقات، رمادي فاتح `#F7F7F7` خلفية الصفحة (`background`). **ما فماش أخضر ولا أزرق ولا فيروزي ولا بنفسجي**، حتى في `ColorScheme` (مكتوب كامل باليد في `AppTheme.colorScheme`). `test/design_tokens_test.dart` يتثبّت من التباين (4.5:1). ألوان الوضع الليلي في `AppDarkColors`: محضّرة برك، ما تتستعمل في حتى شاشة.
- الأصفر `#FFC400` على الأسود وفي التعبئة برك. النص والأيقونات الذهبية على الأبيض بـ`AppColors.goldDeep` (`reward`).
- **الجواب الصحيح** (التمارين، الاختبارات، المراجعة، القراءة بالصوت، النتيجة الناجحة): ذهبي مع ✓ (`correct`، `correctSoft`، `correctBorder`). **الغالط**: أحمر مع ✗ (`wrong`، `wrongSoft`). الأيقونة ديما مع اللون (`Icons.check_circle` / `Icons.cancel`) باش يتفرّقو من أول نظرة.
- **المكتمل والتقدّم** (درس كمل، نص نجح، كلمة محفوظة، أشرطة التقدّم): أحمر مع ✓ (`done`، `doneSoft` = `#FCE8E9`). الإنجازات (مستوى ناجح، شارات، XP): ذهبي.
- **الاختيار قبل التصحيح**: أسود (`selected`، `selectedSoft`)، موش أحمر، باش ما يتلخبطش مع الغالط.
- **المقفول وغير المتاح**: رمادي (`locked`، `lockedSurface`).
- **المكوّنات المشتركة** (`lib/widgets/`): `TabPage` (صفحة تبويب برأس أسود `BrandHeader`، ولا `header` خاص)، `BrandPanel` (لوحة سوداء بموجة العلم `FlagWave`: رؤوس الشاشات والترحيب والحساب)، `AppNavBar` (أبيض، وأيقونة المختار بيضاء في خانة حمراء)، `AppCard` بـ`CardTone`، `IconBubble`، `LevelCodeBadge`، `AppProgressBar`، `ProgressRing`، و`BrandLogo`/`BrandMark`/`BrandSlogan`. الأحجام والزوايا والحركة في `app_tokens.dart`؛ كل حركة بـ`AppMotion.of(context, …)` (تتنحّى كي الطالب ينقّص الحركة).
- **موجة العلم** (`FlagWave`) داخل `BrandPanel` برك، موش على البطاقات. لمراجعة الشكل بلا هاتف: `flutter test tool/design_preview_test.dart` يكتب صور الشاشات في `build/preview/`.
- **اللوغو الرسمي**: `assets/Branding/Deutsch_Master_Logo_No_Text_1024x1024.png`، ومنو تتولّد الصور الكل بـ`tool/brand_assets_test.dart`: `assets/brand/logo.png` (كامل بإطارو) و`mark.png` (القبعة والكتاب والبوّابة والفقاعة على شفّاف: **على الأسود برك**). **أيقونة التطبيق**: الشعار على الأسود، بلا بنايات ولا موجة ولا إطار، كامل داخل المنطقة الآمنة متاع Android (66dp من 108). بعد أي تبديل: `flutter test tool/brand_assets_test.dart` ومن بعد `dart run flutter_launcher_icons`. اسم التطبيق على الهاتف واللوغو والنصوص «Deutsch Master» (بمسافة)؛ اسم الحزمة ما يتبدّلش.
- **شاشة البداية**: صورة النظام (`flutter_native_splash`، الشعار برك على الأسود)، ومن بعد `SplashScreen` (`lib/screens/splash/`، من `main` برك بـ`showSplash`)، بوقت ثابت وبلا شبكة. ثلاث حالات (`SplashMode`): أوّل فتحة 3 ثواني (`JourneyIntro`: طيّارة من تونس لألمانيا، بوّابة براندنبورغ، ومن بعد اللوغو و«Deutsch Master» و«Lerne Deutsch»؛ مرسومة بالكود، بلا ملفات)، الفتحات الجاية ثانية وحدة، ومطفية من «حسابي» (`IntroTile`، `introEnabled`). «تخطَّ» ديما. `intro.seen` و`settings.intro` على الهاتف هذا برك. الحالة تتقرا مرّة وحدة كي تتحلّ الشاشة. حجم الشعار وبلاصتو نفسهم في الزوز (`SplashScreen.logoSize`). بعد تبديل الصور: `dart run flutter_native_splash:create`.
- **الشاشات اللي مازالت ما تبناتش** (تتبنى بنفس الهوية):
  - **Speaking**: زرّ التسجيل أحمر، أزرار الصوت (تشغيل/إيقاف) سوداء، نتيجة التقييم بالذهبي، بطاقات الملاحظات بيضاء.
  - **AI Tutor**: محادثة بالأسود والأبيض (فقاعات الطالب سوداء بنص أبيض، فقاعات المعلّم بيضاء بحدّ رمادي)، الأزرار الرئيسية حمراء، الأداء والـ XP بالذهبي، النص الألماني بـ`GermanText` داخل الفقاعات والعربي RTL.

## هيكل `lib/`

```
lib/
  main.dart                 نقطة الدخول: يحمّل التقدّم المحفوظ ومن بعد runApp
  app.dart                  MaterialApp: الثيم، اللغة، RTL
  l10n/                     l10n.dart (context.l10n، الـdelegates)، labels.dart (أسماء الـenums)، arb/ (النصوص)، generated/
  theme/                    app_colors.dart (اللوحة والأسماء الدلالية)، app_theme.dart، app_tokens.dart (الزوايا، الظلال، المسافات)
  models/                   Level، Lesson، Exercise (sealed)، LessonStatus، exam.dart (PracticeExam وأقسامو)،
                            quiz_track.dart (3 محاولات)، word.dart، word_review.dart (SRS)، day.dart
  data/course.dart          المستويات ودروسها بالترتيب
  data/lessons/             محتوى كل درس (ملف لكل درس): تمارين، اختبار، دعم، كلمات
  data/words/               كلمات كل درس
  data/conversations/       مواضيع المحادثة (القائمة في conversation_catalog.dart)
  data/writing/             مهام الكتابة (القائمة في writing_catalog.dart)
  data/listening/           تمارين الاستماع (القائمة في listening_catalog.dart)
  data/challenges/          أسئلة التحدّي ضدّ الوقت (challenge_catalog.dart)
  data/lesson_exercises.dart، vocabulary_exercises.dart  تمارين كل جزء (التعلّم، الاختبار، الدعم)
  data/exams/               ExamCatalog + محتوى كل امتحان تدريبي، والامتحانات الشاملة (ملف لكل امتحان)
  services/speaker.dart     Speaker (واجهة) + TtsSpeaker فوق flutter_tts
  services/                 speech_recognizer (speech_to_text)، read_aloud (المقارنة)، mistake_explainer (بلاصة الذكاء الاصطناعي)
  data/progress_store.dart  الحفظ بـ shared_preferences
  state/progress_controller.dart  ChangeNotifier يحسب الحالات والنسب + ProgressScope
  screens/
    main_shell.dart         AppNavBar بـ5 تبويبات + IndexedStack
    home/ learn/ exams/ journey/ progress/ profile/ comeback/ placement/ onboarding/ motivation/ conversation/ listening/ challenge/ battle/ writing/
    lesson/                 lesson_screen (صفحة الدرس بمراحلو)، study_screen (شرح/كلمات/دعم)، quiz_screen
    vocabulary/             قائمة كلمات المستوى والمراجعة بالبطاقات
    reading/                قائمة نصوص المستوى وشاشة النص (سماع، فهم، قراءة بالصوت)
  widgets/                  TabPage/BrandHeader/SectionHeading، AppNavBar، AppCard/CardTitle/IconBubble/ResultBanner، BrandLogo/FlagRibbon،
                            DevToolsCard، ContinueCard، JourneyMap، JourneyArt، CheerBanner، GermanText/MixedText، StepLayout/StepButton، SpeakButton
```

- كل شاشة في مجلّدها تحت `screens/`، والـ widgets المشتركة في `widgets/`.
- الشاشات تقرا التقدّم بـ`ProgressScope.of(context)`.
- `id` متاع الدرس والامتحان هو المفتاح في الحفظ: ما تبدّلوش بعد النشر، وإلا الطلبة يخسروا تقدّمهم.
- في التستات، القارئ الصوتي يتعوّض بـ`ExamScreen.createSpeaker` و`SpeakButton.createSpeaker` (شوف `test/helpers.dart`)، والوقت بـ`clock` متاع `ProgressController` (`testNow`).
- كي يتزاد مصدر بيانات حقيقي (Firebase مثلاً)، يتعوّضوا `Course` و`ProgressStore` بطبقة repository، والـ widgets تبقى تاخذ الـ models كمعاملات.

## النشر على Google Play

- `flutter build appbundle --release` يعطي `build/app/outputs/bundle/release/app-release.aab`.
- التوقيع: `android/key.properties` (كلمة السر، الاسم المستعار `upload`، مسار الـ keystore) و`android/upload-keystore.jks`. الزوز **ما يدخلوش لـ git** (`.gitignore`)، وكلمة السر ما تتكتبش في حتى ملف آخر. بلا `key.properties` نسخة release تتوقّع بمفتاح debug (ما تنفعش للمتجر).
- `targetSdk = 36` (شرط Google Play من 31 أوت 2026)، `compileSdk = 37`. رقم النسخة من `version:` في `pubspec.yaml` (`1.0.0+1`): الرقم بعد `+` لازم يكبر في كل رفع.
- وضع المطوّر وزرّ «إكمال» يظهرو في debug برك (`kDebugMode`)، و`ProgressController` يتجاهلهم في release (`kReleaseMode`).
- بطاقة المتجر في `docs/play_store/`: الاسم والوصف (`listing.md`، وبالفرنسية `listing_fr.md` والإنجليزية `listing_en.md`: ما يتنشروش قبل ما تتفتح اللغة للطلبة)، سياسة الخصوصية، أجوبة Data safety، `delete_account.html` (صفحة حذف الحساب، مسودّة)، `icon_512.png` و`feature_graphic.png` (من `tool/brand_assets_test.dart`)، و`screenshots/ar/` (8 لقطات 1080×1920 من شاشات التطبيق، بلا هاتف: `flutter test tool/store_screenshots_test.dart`، يتعاود بعد تبديل الشاشات). ما تتذكرش أسماء Goethe ولا ÖSD ولا telc في البطاقة.
- كي تتزاد ميزة تجمع بيانات (حسابات، مزامنة، تحليلات، إعلانات): حدّث `privacy_policy.md` و`data_safety.md` قبل النشر.

## الأوامر

```sh
flutter pub get
flutter analyze
flutter test test/<file>_test.dart   # ملف بملف، واحد بعد واحد (الكل مرّة وحدة يستهلك ذاكرة برشا)
flutter run
```
