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
