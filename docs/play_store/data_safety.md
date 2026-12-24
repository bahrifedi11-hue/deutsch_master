# أجوبة استمارة Data safety في Play Console

> **للإصدار الذي فيه الحسابات** (branch ‏`firebase`). النسخة المنشورة بلا حسابات جوابها «No» في السؤال الأول.
>
> حساب اختياري، والتقدّم على الهاتف مع نسخة في الحساب لمن دخل (Firestore، باريس)، لا إعلانات، لا أدوات تحليل. الحزم: `firebase_auth` و`google_sign_in` (الحساب)، `cloud_firestore` (حفظ التقدّم في الحساب)، `shared_preferences` (حفظ محلي)، `flutter_tts` (محرّك النطق في الهاتف)، `speech_to_text` (خدمة التعرّف على الكلام في الهاتف)، `flutter_local_notifications` (تذكيرات محلية).
> إذا أُضيف ترتيب أو تحليلات أو إعلانات، يجب تحديث هذه الأجوبة وسياسة الخصوصية قبل النشر.

## جمع البيانات ومشاركتها

| السؤال | الجواب |
|---|---|
| Does your app collect or share any of the required user data types? | **Yes** (الحساب الاختياري فقط) |
| Is all of the user data collected by your app encrypted in transit? | **Yes** |
| Which account creation methods does your app support? | Username and password (البريد)، وOAuth (Google) |
| Delete account URL | **ناقص**: صفحة ويب عامة تشرح الحذف من التطبيق وبالبريد (شرط Google Play) |
| Do you provide a way for users to request that their data is deleted? | **Yes** (من داخل التطبيق، أو بالبريد) |

### البيانات المصرّح بها

كلها **Collected**، **Not shared** (Firebase معالج بيانات لحسابنا)، **Optional**.

| النوع | الغرض |
|---|---|
| Personal info → Email address | Account management, App functionality |
| Personal info → User IDs | Account management, App functionality |
| Personal info → Name | Account management (يصل إلى Firebase مع الدخول بـ Google فقط) |
| App activity → App interactions | App functionality (التقدّم والنتائج وخطة الدراسة، لمن دخل إلى حسابه) |
| App activity → Other user-generated content | App functionality (نصوص تمارين الكتابة، لمن دخل إلى حسابه) |

راجع صفحة Google عن بيانات Firebase في Data safety قبل الإرسال.

### ما لا يُصرَّح به

- **الصوت (الميكروفون)**: التطبيق لا يحفظ الصوت ولا يرسله. يمرّره إلى واجهة التعرّف على الكلام في نظام Android (`SpeechRecognizer`)، والخدمة المثبّتة في الهاتف (Google على أغلب الهواتف) هي التي تعالجه، وتخضع لسياستها. هذا مذكور في سياسة الخصوصية.
  إذا أردت الحذر أكثر، يمكن التصريح بـ: Audio → Voice or sound recordings → **Collected**، **Not shared**، **Processed ephemerally**: Yes، **Required**: No (اختياري)، الغرض: **App functionality**.
- **الإشعارات**: تُجدول على الهاتف، ولا يوجد معرّف أو رمز إشعارات يُرسل إلى خادم.
- **لا معرّفات إعلانية، لا موقع، لا جهات اتصال، لا صور، لا معلومات مالية.**

## ممارسات الأمان

| السؤال | الجواب |
|---|---|
| Data is encrypted in transit | نعم |
| You can request that data be deleted | نعم، من «الحساب» ← «حذف الحساب» |
| Committed to follow the Families Policy | لا (التطبيق ليس موجّهاً للأطفال تحديداً) |
| Independent security review | لا |

## أسئلة أخرى في Play Console (App content)

| القسم | الجواب |
|---|---|
| Ads | No, my app does not contain ads |
| App access | All functionality is available without special access (الحساب اختياري) |
| Target audience | 13+ (أو 18+)؛ ليس موجّهاً للأطفال |
| Content rating | استمارة IARC: تطبيق تعليمي، لا عنف، لا محتوى للبالغين، لا تواصل بين المستخدمين، لا مشاركة موقع، لا مشتريات |
| News app | No |
| Government app | No |
| Financial features | None |
| Health | None |
| Permissions: microphone (`RECORD_AUDIO`) | التدريب على النطق والقراءة بالصوت، عند ضغط المستخدم فقط |
| Permissions: notifications (`POST_NOTIFICATIONS`) | تذكيرات الدراسة التي يختارها المستخدم |
| Permissions: `RECEIVE_BOOT_COMPLETED` | إعادة جدولة التذكيرات بعد إعادة تشغيل الهاتف |
| Permissions: `INTERNET` | تطلبه حزمة `speech_to_text` (التعرّف على الكلام قد يحتاج الإنترنت)، والحساب الاختياري (Firebase) |
