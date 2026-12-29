# أجوبة استمارة Data safety في Play Console

> **للإصدار الذي فيه الحسابات** (branch ‏`firebase`). النسخة المنشورة بلا حسابات جوابها «No» في السؤال الأول.
>
> حساب اختياري، والتقدّم على الهاتف مع نسخة في الحساب لمن دخل (Firestore، باريس)، لا إعلانات، لا أدوات تحليل. الحزم: `firebase_auth` و`google_sign_in` (الحساب)، `cloud_firestore` (حفظ التقدّم في الحساب)، `shared_preferences` (حفظ محلي)، `flutter_tts` (محرّك النطق في الهاتف)، `speech_to_text` (خدمة التعرّف على الكلام في الهاتف)، `flutter_local_notifications` (تذكيرات محلية).
> المعارك بين الطلبة داخلة أيضاً في هذه الأجوبة: الخصم يرى رقماً مثل «طالب 4821» ونقاط المعركة، بلا اسم ولا رسائل.
> الترتيب الأسبوعي داخل في هذه الأجوبة (النقاط يراها كل مستعملي التطبيق، برقم مثل «طالب 4821»). إذا أُضيف الذكاء الاصطناعي أو تحليلات أو إعلانات، يجب تحديث هذه الأجوبة وسياسة الخصوصية قبل النشر (`docs/phase3_ai_plan.md`، القسم 6).
>
> حزمتا `cloud_functions` و`record` موجودتان في البناء للذكاء الاصطناعي **المطفي**: لا يُسجَّل صوت ولا يُرسل نصّ ما دام `AppFeatures.ai = false`. وكذلك `firebase_app_check` (Play Integrity): موجودة ولا تعمل قبل تشغيله.
>
> **مسودّة: لم يُرسل شيء إلى Play Console.**

## جمع البيانات ومشاركتها

| السؤال | الجواب |
|---|---|
| Does your app collect or share any of the required user data types? | **Yes** (الحساب الاختياري فقط) |
| Is all of the user data collected by your app encrypted in transit? | **Yes** |
| Which account creation methods does your app support? | Username and password (البريد)، وOAuth (Google) |
| Delete account URL | الصفحة مكتوبة (`delete_account.html`)، **ناقص**: بريد التواصل ونشرها على رابط عام (شرط Google Play) |
| Do you provide a way for users to request that their data is deleted? | **Yes** (من داخل التطبيق، أو بالبريد) |

### البيانات المصرّح بها

كلها **Collected**، **Not shared** (Firebase معالج بيانات لحسابنا)، **Optional**.

| النوع | الغرض |
|---|---|
| Personal info → Email address | Account management, App functionality |
| Personal info → User IDs | Account management, App functionality |
| Personal info → Name | Account management (الاسم الذي يصل إلى Firebase مع الدخول بـ Google) |
| App activity → App interactions | App functionality (التقدّم والنتائج وخطة الدراسة لمن دخل إلى حسابه، ونقاط الأسبوع في الترتيب، ونتائج المعارك) |
| App activity → Other user-generated content | App functionality (نصوص تمارين الكتابة، لمن دخل إلى حسابه) |

راجع صفحة Google عن بيانات Firebase في Data safety قبل الإرسال.

**لماذا «Not shared» مع الترتيب؟** «Shared» في الاستمارة تعني نقل البيانات إلى طرف ثالث (شركة أخرى)، والترتيب يعرضها لمستعملي التطبيق داخل التطبيق، مع شرح ذلك للطالب وزرّ لإيقافه. راجع التعريف في الاستمارة قبل الإرسال.

### الأسماء المختارة مغلقة

في هذه النسخة يظهر الجميع في الترتيب برقم («طالب 4821») يحسبه التطبيق، فلا يوجد اسم يكتبه مستخدم ويراه غيره، ولا يلزم زرّ إبلاغ. الأسماء مغلقة في التطبيق (`LeaderboardController.nicknames`) وفي القواعد (`nicknamesOpen`).

**قبل فتحها من بعد:** الاسم المستعار **محتوى يكتبه المستخدم ويراه غيره** (User-generated content). سياسة Google Play تطلب لذلك:

- [ ] قبول شروط الاستعمال قبل كتابة الاسم.
- [ ] **زرّ إبلاغ عن اسم، وحظر/إخفاء صاحبه، داخل التطبيق.** (غير موجود الآن.)
- [ ] مراجعة البلاغات وحذف الأسماء المسيئة. (الآن باليد من Firebase Console.)

الموجود الآن: منع الروابط والبريد في الاسم، وقائمة كلمات ممنوعة بسيطة. ومع فتحها يُضاف الاسم المستعار إلى «Personal info → Name» (Google تعدّ الـ nickname اسماً) وإلى سياسة الخصوصية. السياسة: https://support.google.com/googleplay/android-developer/answer/9876937

### ما لا يُصرَّح به

- **الصوت (الميكروفون)**: التطبيق لا يحفظ الصوت ولا يرسله. يمرّره إلى واجهة التعرّف على الكلام في نظام Android (`SpeechRecognizer`)، والخدمة المثبّتة في الهاتف (Google على أغلب الهواتف) هي التي تعالجه، وتخضع لسياستها. هذا مذكور في سياسة الخصوصية. تسجيل الجواب في قسم التحدّث من الامتحانات التدريبية يبقى في الذاكرة المؤقّتة فقط ليسمعه الطالب، ولا يُكتب في ملف ولا يُرسل.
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
| Content rating | استمارة IARC: تطبيق تعليمي، لا عنف، لا محتوى للبالغين، لا مشاركة موقع. **تتغيّر مع الترتيب والمعارك:** المستخدمون يرون نقاط بعضهم برقم ويلعبون معارك غير مباشرة (لا أسماء مكتوبة ولا رسائل بينهم)، فأجب بصدق عن سؤال تفاعل المستخدمين، لا مشتريات |
| News app | No |
| Government app | No |
| Financial features | None |
| Health | None |
| Permissions: microphone (`RECORD_AUDIO`) | التدريب على النطق والقراءة بالصوت والإجابة في المحادثة وفي قسم التحدّث من الامتحانات التدريبية، عند ضغط المستخدم فقط |
| Permissions: notifications (`POST_NOTIFICATIONS`) | تذكيرات الدراسة التي يختارها المستخدم |
| Permissions: `RECEIVE_BOOT_COMPLETED` | إعادة جدولة التذكيرات بعد إعادة تشغيل الهاتف |
| Permissions: `INTERNET` | تطلبه حزمة `speech_to_text` (التعرّف على الكلام قد يحتاج الإنترنت)، والحساب الاختياري (Firebase) |
