# تقرير تطبيق الهوية البصرية الجديدة

المراجع: `brief.md` والصور `logo.jpeg` و`home.jpeg` و`learn.jpeg` و`exams.jpeg` و`account.jpeg`.

## المرحلة 1: فحص المشروع

- **الإطار**: Flutter، وMaterial من `package:material_ui`. الواجهة عربية (RTL) والخط Tajawal.
- **الألوان والثيم**: كل الألوان في `lib/theme/app_colors.dart` (لوحة خضراء ورملية قديمة)، والثيم في `lib/theme/app_theme.dart`. الشاشات تستعمل أسماء دلالية (`primary`، `success`، `error`، `locked`…)، فتبديل اللوحة يمرّ من بلاصة وحدة تقريباً. فمّا زادة استعمالات مباشرة لـ`Colors.white` و`Colors.white70` في بعض الـ widgets.
- **مشكلة في الأسماء**: `success` يتستعمل لحاجتين مختلفتين: الجواب الصحيح في التمارين، والدرس أو الامتحان المكتمل. القاعدة الجديدة تفرّق بيناتهم (الصحيح ذهبي، المكتمل أحمر)، فلازم يتقسم.
- **التنقّل**: `MainShell` (`NavigationBar` بأربع تبويبات + `IndexedStack`). كل تبويب `Scaffold` بـ`AppBar` عادي.
- **الشاشات الموجودة**:
  - التبويبات: الرئيسية (`home_screen`، `continue_card`، `level_map`، `motivation_cards`)، تعلّم (`learn_screen`)، امتحانات (`exams_screen`)، حسابي (`profile_screen`، `motivation_cards`، `study_plan_tile`، `placement_cards`).
  - الدرس: `lesson_screen`، `study_screen`، `quiz_screen`، `exercise_view`.
  - المفردات: `vocabulary_screen`، `review_screen`، `pronunciation_sheet`.
  - القراءة: `reading_list_screen`، `reading_screen`.
  - الامتحانات: `exam_screen` (فيه الاستماع والكتابة)، `exam_widgets`، `exam_result_view`.
  - البقية: `onboarding_screen`، `placement_screen`، `mistakes_screen`.
- **غير موجود**: شاشة Speaking (قسم Sprechen «قريباً»)، وAI Tutor، والإعدادات المنفصلة، والـ Leaderboard. ما تتبناش في المهمّة هذي؛ قواعدها تتسجّل في `CLAUDE.md`.
- **التستات**: 13 ملف في `test/`. يعتمدو على النصوص والمفاتيح (`ValueKey`) وبعض الأيقونات (`Icons.lock_outline`، `Icons.check_circle`، `Icons.cancel`)، موش على الألوان.

## المرحلة 2: نظام التصميم والألوان

- `lib/theme/app_colors.dart`: اللوحة الرسمية (أحمر، أسود، ذهبي، أبيض، رماديات) والأسماء الدلالية: `done` (المكتمل، أحمر)، `correct` (الجواب الصحيح، ذهبي)، `wrong` (الغالط، أحمر)، `selected` (الاختيار قبل التصحيح، أسود)، `reward` (الإنجازات، ذهبي غامق)، `locked`، `darkCard`/`onDark`. تنحّاو `success` و`secondary` و`error` القدام باش كل استعمال يتقرّر حسب معناه.
- `lib/theme/app_tokens.dart`: الزوايا (`AppRadius`)، المسافات، الظلال، وزخارف البطاقات.
- `lib/theme/app_theme.dart`: `ColorScheme` كامل باليد (الافتراضي فيه بنفسجي وفيروزي)، والأزرار، والـ Switch، والـ SegmentedButton، والـ Chips، والحقول، والـ SnackBar، والحوارات، والتقدّم.
- كل `Colors.white` و`Colors.white70`… في الشاشات تبدّلو بأسماء من `AppColors`.
- الذهبي على الأبيض: `goldDeep` `#8A6A00` (تباين 5:1 تقريباً). `#FFC928` على الأسود وفي التعبئة برك.
- الاختيار قبل التصحيح ولّى أسود (في التمارين، الامتحانات، اختبار المستوى، القراءة) عوض الأحمر.
- التستات: `flutter analyze` نظيف؛ `widget_test` (6) و`lesson_flow_test` (7) ناجحين.

## المرحلة 3: المكوّنات المشتركة والتنقّل والهوية

- `lib/widgets/brand.dart`: `BrandLogo` مرسوم بالكود (قبعة سوداء بجسم أحمر وذهبي وشرّابة ذهبية، «Deutsch» بالأسود و«Master» بالأحمر، خط ذهبي منحني تحتهم؛ يصغر وحدو كان البلاصة ما تكفّيش)، و`FlagRibbon` (شريط العلم في زاوية البداية).
- `lib/widgets/tab_page.dart`: `TabPage` و`BrandHeader` لأعلى التبويبات الأربعة: الرئيسية باللوغو في الوسط، والبقية باللوغو وعنوان بأيقونة حمراء وخط أحمر وذهبي. شريط العلم هنا برك.
- `lib/widgets/app_nav_bar.dart`: الشريط السفلي الجديد (أبيض، المختار في خانة حمراء مدوّرة بأيقونة ونص أبيض)، في `main_shell.dart` بنفس منطق التنقّل.
- `lib/widgets/app_card.dart`: `AppCard` (`CardTone`: أبيض، أسود، أحمر فاتح، ذهبي فاتح، مقفول)، `IconBubble`، `LevelCodeBadge`، `AppProgressBar`.
- أيقونة التطبيق: القبعة والكتاب مقصوصين من `logo.jpeg` (من غير الكتيبة وخطوط العلم) في `assets/icon/`، ومولّدة بـ`flutter_launcher_icons` (Android بأيقونة متكيّفة خلفيتها `#171717`، وiOS). اسم التطبيق «DeutschMaster» في `AndroidManifest.xml` و`Info.plist`.
- `CLAUDE.md`: قواعد المكوّنات، وقواعد شاشات Writing وSpeaking وAI Tutor وListening كي يتبناو.
- التستات: `flutter analyze` نظيف؛ `widget_test` (6) و`onboarding_test` (6) و`motivation_test` (16) ناجحين. تصلّحت مشكلة عرض اللوغو في الشاشات الضيّقة اللي بانت في التستات.

## المرحلة 4: الرئيسية وتعلّم

- **الرئيسية** (`home_screen`، `motivation_cards`، `continue_card`، `level_map`، `placement_cards`):
  - السلسلة: بطاقة بيضاء بلهب أحمر (رمادي كي ما تعلّمش اليوم). XP: بطاقة سوداء بأرقام ذهبية.
  - «تابع من حيث توقّفت»: بطاقة سوداء، رمز المستوى في شارة ذهبية، شريط تقدّم أحمر، والزرّ أحمر.
  - عنوان «خريطة المستويات» بخط أحمر عمودي وأيقونة (`SectionHeading`).
  - الخريطة: دائرة المستوى حمراء بحلقة ذهبية والتقدّم فوقها بالأحمر، والبطاقات بيضاء بشريط أحمر. المقفول رمادي.
  - عرض اختبار تحديد المستوى: بطاقة بيضاء بأيقونة حمراء.
- **تعلّم** (`learn_screen`، `dev_tools_card` الجديد):
  - أدوات المطوّر في بطاقة سوداء (`DevToolsCard`): أيقونات ذهبية، Switch أحمر، وزرّ «إكمال» ذهبي.
  - رأس المستوى: الرمز بالأحمر والعنوان بالأسود، والعدد بشريط أحمر صغير؛ «الأسبوع … من …» بعلم أحمر.
  - المفردات: بطاقة حمراء فاتحة بأيقونة حمراء. القراءة: بطاقة ذهبية فاتحة بأيقونة ذهبية.
  - الدروس: بطاقات بيضاء؛ المكتمل ✓ أحمر (موش أخضر كيف الصورة)، المتاح زرّ تشغيل أحمر، المقفول و«يُفتح غداً» رمادي، المراجعة المطلوبة ذهبي بنص أحمر.
  - الامتحانات الشاملة: بطاقة بيضاء بأيقونة حمراء (ذهبية كي ينجح المستوى)، والأرقام في خانات رمادية فاتحة.
- التستات: `flutter analyze` نظيف؛ `widget_test` (6)، `lesson_flow_test` (7)، `motivation_test` (16)، `placement_test` (15)، `level_exam_test` (166)، `reading_test` (12) ناجحين.

## المرحلة 5: الامتحانات وحسابي

- **امتحانات** (`exams_screen`):
  - اختيار الصيغة (Goethe، telc، ÖSD) في شريط مدوّر: المختار أحمر، البقية بيضاء بحدّ أسود.
  - أدوات المطوّر في نفس البطاقة السوداء متاع «تعلّم» (`DevToolsCard`).
  - بطاقات المستويات بيضاء ورمز المستوى أحمر؛ المقفولة رمادية بقفل.
  - خانات التدريبات: «جاهز» أبيض بحدّ أحمر، الناجح ذهبي مع ✓، الراسب أحمر مع ✗، و«قريباً» رمادي.
- **حسابي** (`motivation_cards`، `study_plan_tile`، `placement_cards`):
  - كل البطاقات بيضاء بعنوان فيه أيقونة حمراء (`CardTitle`): تقرير الجمعة، الشارات، دفتر الأخطاء، أهدافي ووقتي، اختبار تحديد المستوى.
  - الشارات في عمودين (عمود واحد في الشاشات الضيّقة جداً): المحصّلة بلسان ملوّن أحمر ولا ذهبي بالتداول، وشارات المستويات فيها رمز المستوى؛ المقفولة رمادية بقفل.
  - نقاط XP في التقرير بالذهبي.
- التستات: `flutter analyze` نظيف؛ `exam_test` (7)، `anti_cheat_test` (13)، `motivation_test` (16)، `placement_test` (15)، `onboarding_test` (6)، `widget_test` (6) ناجحين.

## المرحلة 6: المفردات، القراءة، الاستماع، الكتابة

- **المفردات** (`vocabulary_screen`، `study_screen` `WordCard`): بطاقة الملخّص سوداء وعدد الكلمات المحفوظة بالذهبي، والزرّ أحمر. عناوين الدروس بخط أحمر. بطاقات الكلمات بيضاء والنص الألماني بالأسود.
- **المراجعة بالبطاقات** (`review_screen`): البطاقة بيضاء والكلمة بالأسود. «تذكّرت» ذهبي مع ✓، «لم أتذكّر» أحمر مع ✗، و«تدرّب على النطق» بحدّ أحمر.
- **أزرار الصوت** (`SpeakButton`): سوداء، وتولّي حمراء وقت التشغيل. زرّ النطق (التسجيل) أحمر.
- **القراءة** (`reading_list_screen`، `reading_screen`): بطاقة الملخّص ذهبية فاتحة؛ النص الناجح ✓ أحمر، المفتوح رقمو في دائرة حمراء، المقفول رمادي. النص في بطاقة بيضاء بخط أكبر. نتيجة الفهم والقراءة بالصوت في `ResultBanner` الجديد (ذهبي مع ✓ ولا أحمر مع ✗)، ونفسو في `pronunciation_sheet`. الكلمات الصحيحة في القراءة بالصوت ذهبية والغالطة حمراء مسطّرة.
- **الاستماع** (`ListeningPlayer` في الامتحانات): مشغّل أبيض، الزرّ أسود ويولّي أحمر وقت التشغيل، والمرّات الباقية نقاط ذهبية (حسب `maxPlays`).
- **الكتابة** (`WritingTaskView`): الموضوع في بطاقة بيضاء، الخانة بحدود الثيم (أسود وقت الكتابة)، وعدد الكلمات يولّي ذهبي كي يوصل للمطلوب.
- **Speaking وAI Tutor**: ما فماش شاشات؛ ما تبناوش، وقواعدهم في `CLAUDE.md`.
- التستات: `flutter analyze` نظيف؛ `reading_test` (12)، `pronunciation_test` (4)، `lesson_flow_test` (7)، `exam_test` (7)، `anti_cheat_test` (13)، `level_exam_test` (166) ناجحين (`level_exam_test` تعاود وحدو بعد ما توقّف مرّة على خاطر الذاكرة).

## المرحلة 7: بقية الشاشات (الدرس، النتائج، البداية، تحديد المستوى، الدفتر)

- أغلب هالشاشات تبدّلت من المرحلة 2 (الأسماء الدلالية والثيم). في المرحلة هذي تصلّحو البلايص اللي اللون فيها ما عادش يفرّق:
  - **عدّاد الامتحان** (`exam_screen` `_TimerChip`): كان أحمر في الحالتين؛ ولّى أسود على رمادي فاتح، وأحمر في آخر دقيقة برك.
  - **نتيجة الامتحان** (`exam_result_view`): المجموع ذهبي كي ينجح وأحمر كي يرسب (كان أحمر ديما)، والقسم اللي ما عندوش شرط نجاح بالأسود.
  - **صفحة الدرس** (`lesson_screen`): لافتة «الدرس التالي يُفتح غداً» رمادية (غير متاح) عوض الأحمر.
  - **البداية** (`onboarding_screen`): اللوغو (`BrandLogo`) في صفحة الترحيب.
- نتائج الاختبارات (`quiz_screen`)، ونتيجة الامتحان، ودفتر الأخطاء، واختبار تحديد المستوى: الناجح والصحيح ذهبي مع ✓/🏆، والراسب والغالط أحمر مع ✗، والاختيار قبل التصحيح أسود.
- **الإعدادات**: ما فماش شاشة إعدادات منفصلة؛ «أهدافي ووقتي» في «حسابي» تبدّلت في المرحلة 5.
- **AI Tutor**: ما فماش شاشة؛ بطاقة «شرح الأخطاء» (قريباً) في القراءة تقعد بالذهبي الفاتح. القواعد في `CLAUDE.md`.
- التستات: `flutter analyze` نظيف؛ `onboarding_test` (6)، `placement_test` (15)، `motivation_test` (16)، `exam_test` (7)، `lesson_flow_test` (7)، `level_exam_test` (166) ناجحين.

## المرحلة 8: التثبّت والتستات الكاملة

- **الألوان**: ما فماش حتى `Colors.*` ولا `Color(0x…)` برّا `lib/theme/`. الألوان المستعملة الكل من اللوحة: أحمر `#D71920`، أسود `#171717`، ذهبي `#FFC928` وذهبي غامق `#8A6A00` للنص، أبيض، رماديات `#F5F5F5` `#E5E5E5` `#737373`، أحمر فاتح `#FCE8E9`، ذهبي فاتح `#FFF6D9`، والظلال والشفافيات. ما فماش أخضر ولا أزرق ولا فيروزي ولا بنفسجي، حتى في `ColorScheme`.
- **RTL/LTR**: ما فماش `left/right` في المسافات (`EdgeInsetsDirectional` و`start/end`). اللوغو ورموز المستويات والنص الألماني LTR (`GermanText`، `TextDirection.ltr`). شريط العلم يجي في زاوية البداية ويتقلب وحدو في LTR. الأسهم (`chevron_right`، `arrow_forward`) تتقلب مع الاتجاه.
- **الشاشات الضيّقة**: اللوغو يصغر وحدو (`FittedBox`)، والشارات تولّي عمود واحد تحت 300 بكسل، والنصوص الطويلة في البطاقات `Expanded`/`Flexible`.
- `CLAUDE.md`: هيكل `lib/` محدّث (`theme/app_tokens.dart`، المكوّنات الجديدة، `AppNavBar`).
- **التستات الكاملة ملف بملف**: الـ 13 الكل ناجحين، **790 تست**:

| الملف | التستات |
|---|---|
| `anti_cheat_test` | 13 |
| `content_test` | 495 |
| `exam_test` | 7 |
| `lesson_flow_test` | 7 |
| `level_exam_test` | 166 |
| `motivation_test` | 16 |
| `onboarding_test` | 6 |
| `placement_test` | 15 |
| `progress_controller_test` | 21 |
| `pronunciation_test` | 4 |
| `reading_content_test` | 22 |
| `reading_test` | 12 |
| `widget_test` | 6 |

- `flutter analyze`: نظيف.
- **التشغيل على الهاتف 25028RN03A**: الهاتف متّصل (Android 15)، أما البناء (`assembleDebug` متاع Gradle) توقّف على خاطر الذاكرة ناقصة في الحاسوب (4 GB)، فالتطبيق ما تنصّبش. لازم يتعاود (شوف «مشاكل معروفة»).

---

# التقرير النهائي

## 1. ملخّص نظام التصميم

- **اللوحة والأسماء الدلالية** (`lib/theme/app_colors.dart`): الشاشات تستعمل المعنى موش اللون:
  - `done` أحمر مع ✓: الدرس المكتمل، النص الناجح، الكلمة المحفوظة، أشرطة التقدّم.
  - `correct` ذهبي مع ✓: الجواب الصحيح، الاختبار والامتحان الناجح، «تذكّرت».
  - `wrong` أحمر مع ✗: الجواب الغالط، الراسب، «لم أتذكّر».
  - `selected` أسود: الاختيار قبل التصحيح (باش ما يتلخبطش مع الغالط).
  - `reward` ذهبي غامق على الأبيض و`rewardOnDark` ذهبي على الأسود: XP، الشارات، المستوى الناجح.
  - `locked` رمادي: المقفول وغير المتاح.
- **القواعد** (`app_tokens.dart`): زوايا 20 للبطاقات، 16 للأزرار، 12 للخانات؛ ظلّ خفيف؛ مسافة الصفحة 20.
- **الثيم** (`app_theme.dart`): `ColorScheme` كامل باليد، وأزرار حمراء، وSwitch أحمر، وحقول بحدّ أسود، وSnackBar أسود.
- **المكوّنات**: `TabPage`/`BrandHeader` (اللوغو، شريط العلم في الأعلى برك، والعنوان)، `AppNavBar`، `AppCard` بخمس درجات، `CardTitle`، `SectionHeading`، `IconBubble`، `LevelCodeBadge`، `AppProgressBar`، `ResultBanner`، `DevToolsCard`، `BrandLogo` و`FlagRibbon` مرسومين بالكود.
- **الأيقونة والاسم**: القبعة والكتاب من اللوغو (من غير الكتيبة)، بـ`flutter_launcher_icons`؛ الاسم «DeutschMaster».

## 2. الملفات المبدّلة

**الكود (`lib/`)**:
- `lib/screens/exams/exam_result_view.dart`
- `lib/screens/exams/exam_screen.dart`
- `lib/screens/exams/exam_widgets.dart`
- `lib/screens/exams/exams_screen.dart`
- `lib/screens/home/home_screen.dart`
- `lib/screens/learn/learn_screen.dart`
- `lib/screens/lesson/exercise_view.dart`
- `lib/screens/lesson/lesson_screen.dart`
- `lib/screens/lesson/quiz_screen.dart`
- `lib/screens/lesson/study_screen.dart`
- `lib/screens/main_shell.dart`
- `lib/screens/motivation/mistakes_screen.dart`
- `lib/screens/motivation/motivation_cards.dart`
- `lib/screens/onboarding/onboarding_screen.dart`
- `lib/screens/onboarding/study_plan_tile.dart`
- `lib/screens/placement/placement_cards.dart`
- `lib/screens/placement/placement_screen.dart`
- `lib/screens/profile/profile_screen.dart`
- `lib/screens/reading/reading_list_screen.dart`
- `lib/screens/reading/reading_screen.dart`
- `lib/screens/vocabulary/review_screen.dart`
- `lib/screens/vocabulary/vocabulary_screen.dart`
- `lib/theme/app_colors.dart`
- `lib/theme/app_theme.dart`
- `lib/theme/app_tokens.dart`
- `lib/widgets/app_card.dart`
- `lib/widgets/app_nav_bar.dart`
- `lib/widgets/brand.dart`
- `lib/widgets/continue_card.dart`
- `lib/widgets/dev_tools_card.dart`
- `lib/widgets/level_map.dart`
- `lib/widgets/pronunciation_sheet.dart`
- `lib/widgets/speak_button.dart`
- `lib/widgets/tab_page.dart`

**البقية**: `pubspec.yaml` و`pubspec.lock` (`flutter_launcher_icons` في dev_dependencies)، `assets/icon/` (صور الأيقونة)، أيقونات Android (`android/app/src/main/res/mipmap-*`، `drawable-*`، `mipmap-anydpi-v26`، `values/colors.xml`) وiOS (`AppIcon.appiconset`، `project.pbxproj`)، `AndroidManifest.xml` و`Info.plist` (الاسم)، `CLAUDE.md`، و`docs/design/` (الوثيقة والصور والتقرير).

## 3. الشاشات اللي تبدّلت

التبويبات الأربعة (الرئيسية، تعلّم، امتحانات، حسابي) والشريط السفلي؛ صفحة الدرس، الشرح والتمارين، الاختبارات ونتائجها؛ المفردات والمراجعة بالبطاقات والنطق؛ قائمة النصوص وشاشة القراءة؛ الامتحانات (الاستماع، القراءة، الكتابة، العدّاد) ونتائجها؛ البداية (Onboarding)؛ اختبار تحديد المستوى؛ دفتر الأخطاء.

## 4. اللي ما تبدّلش ولا مازال

- **ما تبناش** (حسب الطلب): Speaking، AI Tutor، Writing وListening كشاشات مستقلة، الإعدادات المنفصلة، الـ Leaderboard. قواعدهم في `CLAUDE.md` (قسم «الهوية البصرية»).
- **باب براندنبورغ**: ما تحطّش (ما فماش صورة منفصلة ليه).
- شريط العلم على البطاقات (كيف صورة الامتحانات) ما تحطّش، حسب الطلب.
- بعض الشاشات الداخلية (الدرس، الامتحان) تستعمل `Card` العادي متاع الثيم (أبيض، حدّ رمادي، ظلّ خفيف) موش `AppCard`؛ الشكل قريب برشا.
- `PlaceholderPage` ما عادش مستعمل في حتى بلاصة؛ تخلّى كيف ما هو.

## 5. نتائج البناء والتستات

- `flutter analyze`: نظيف.
- التستات: 13 ملف، 790 تست، الكل ناجحين (الجدول فوق). في كل مرحلة تعدّاو التستات اللي تمسّ الشاشات المبدّلة، والكل في المرحلة 8.
- البناء على الهاتف: ما كملش (الذاكرة).

## 6. مشاكل معروفة

- **الحاسوب فيه 4 GB برك**: التستات الطويلة والبناء بـ Gradle تتوقّف كي الذاكرة تنقص. التطبيق ما تجرّبش على الهاتف بعد؛ لازم `flutter run -d 9b010059305330363400eccb3df6c0` بعد ما تتسكّر البرامج الثقيلة (Chrome…).
- **ما شفتش التصميم على شاشة حقيقية**: التستات تتثبّت من السلوك موش من الشكل، فالمسافات والأحجام (اللوغو، شريط العلم، الشارات) لازم تتراجع على الهاتف.
- **رمادي النص**: الوثيقة تحدّد `#777777` (تباين 4.48:1 مع الأبيض، تحت 4.5). تغمّق لـ`#737373` (4.74:1) بعد التقرير.
- صورة اللوغو مولّدة بالذكاء الاصطناعي: فيها «A0 - C1» وباب براندنبورغ صغار في الأيقونة؛ في الحجم الصغير يبانو كتفاصيل موش مقروءة، أما القبعة والكتاب يتقراو.

## بعد التقرير: التجربة على الهاتف 25028RN03A

### تصليحات

- **بطاقة XP في الرئيسية**: النص «XP اليوم (من 300) · المجموع 0» كان يبدا بكلمة لاتينية، فالاتجاه RTL قلّب الأقواس وفرّق «XP» على الأرقام في ثلاث سطور. ولّى سطرين يبداو بالعربي من غير أقواس: «نقاط XP اليوم من 300» و«المجموع: 0».
- **شريط العلم فوق اللوغو**: في الرئيسية كان الشريط يغطّي آخر حروف «Master». ولّى أصغر (120×58) واللوغو تحتو (مسافة 40 من فوق). في التبويبات الأخرى ما فماش تغطية (اللوغو في الجهة الأخرى).

### الأيقونة

الأيقونة الحالية (مقصوصة من صورة اللوغو) غامقة برشا وتفاصيلها (الباب، «A0 - C1») تولّي ضباب في الحجم الصغير. ثلاث اقتراحات مرسومة بأشكال بسيطة في `docs/design/icons/` (1024×1024)، و`compare.png` فيها الثلاثة كبار وصغار على خلفية فاتحة وغامقة:

1. `icon_1_white.png`: خلفية بيضاء، قبعة سوداء، كتاب أبيض بحدّ أسود وحواف حمراء وذهبية، وشريط العلم في الزاوية.
2. `icon_2_red.png`: خلفية حمراء `#D71920`، القبعة والكتاب بالأبيض، الشرّابة ذهبية.
3. `icon_3_black_gold.png`: خلفية سوداء بإطار ذهبي، القبعة والكتاب بالأبيض وأكبر.

الأيقونة في التطبيق ما تبدّلتش؛ تستنّى الاختيار. ملاحظة: على Android الأيقونة تتقصّ بشكل الهاتف (دائرة ولا مربّع مدوّر)، فالإطار الذهبي (3) والشريط في الزاوية (1) ينجمو يتقصّو شوية في الهواتف اللي تستعمل الدائرة.
