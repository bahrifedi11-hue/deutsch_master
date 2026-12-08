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
