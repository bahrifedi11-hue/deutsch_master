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
