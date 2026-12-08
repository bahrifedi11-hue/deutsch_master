# أجوبة استمارة Data safety في Play Console

> مبنية على النسخة 1.0.0: لا حسابات، لا خادم، لا إعلانات، لا أدوات تحليل. الحزم: `shared_preferences` (حفظ محلي)، `flutter_tts` (محرّك النطق في الهاتف)، `speech_to_text` (خدمة التعرّف على الكلام في الهاتف)، `flutter_local_notifications` (تذكيرات محلية).
> إذا أُضيفت حسابات أو مزامنة أو تحليلات أو إعلانات، يجب تحديث هذه الأجوبة وسياسة الخصوصية قبل النشر.

## جمع البيانات ومشاركتها

| السؤال | الجواب |
|---|---|
| Does your app collect or share any of the required user data types? | **No** |
| Is all of the user data collected by your app encrypted in transit? | لا يظهر (لا يجمع بيانات) |
| Do you provide a way for users to request that their data is deleted? | لا يظهر (لا يجمع بيانات). البيانات المحلية تُحذف بحذف التطبيق أو مسح بياناته. |

### لماذا «No»

- **التقدّم وخطة الدراسة ونتائج الاختبارات**: تُحفظ على الهاتف فقط ولا تُرسل إلى أي جهة. حسب تعريف Google، البيانات التي تبقى على الجهاز لا تُعدّ «مجموعة» (collected).
- **الصوت (الميكروفون)**: التطبيق لا يحفظ الصوت ولا يرسله. يمرّره إلى واجهة التعرّف على الكلام في نظام Android (`SpeechRecognizer`)، والخدمة المثبّتة في الهاتف (Google على أغلب الهواتف) هي التي تعالجه، وتخضع لسياستها. هذا مذكور في سياسة الخصوصية.
  إذا أردت الحذر أكثر، يمكن التصريح بـ: Audio → Voice or sound recordings → **Collected**، **Not shared**، **Processed ephemerally**: Yes، **Required**: No (اختياري)، الغرض: **App functionality**.
- **الإشعارات**: تُجدول على الهاتف، ولا يوجد معرّف أو رمز إشعارات يُرسل إلى خادم.
- **لا معرّفات جهاز، لا موقع، لا جهات اتصال، لا صور، لا معلومات مالية.**

## ممارسات الأمان

| السؤال | الجواب |
|---|---|
| Data is encrypted in transit | لا ينطبق (لا نقل بيانات) |
| You can request that data be deleted | لا ينطبق؛ احذف التطبيق أو امسح بياناته من الإعدادات |
| Committed to follow the Families Policy | لا (التطبيق ليس موجّهاً للأطفال تحديداً) |
| Independent security review | لا |

## أسئلة أخرى في Play Console (App content)

| القسم | الجواب |
|---|---|
| Ads | No, my app does not contain ads |
| App access | All functionality is available without special access (لا تسجيل دخول) |
| Target audience | 13+ (أو 18+)؛ ليس موجّهاً للأطفال |
| Content rating | استمارة IARC: تطبيق تعليمي، لا عنف، لا محتوى للبالغين، لا تواصل بين المستخدمين، لا مشاركة موقع، لا مشتريات |
| News app | No |
| Government app | No |
| Financial features | None |
| Health | None |
| Permissions: microphone (`RECORD_AUDIO`) | التدريب على النطق والقراءة بالصوت، عند ضغط المستخدم فقط |
| Permissions: notifications (`POST_NOTIFICATIONS`) | تذكيرات الدراسة التي يختارها المستخدم |
| Permissions: `RECEIVE_BOOT_COMPLETED` | إعادة جدولة التذكيرات بعد إعادة تشغيل الهاتف |
| Permissions: `INTERNET` | تطلبه حزمة `speech_to_text` (التعرّف على الكلام قد يحتاج الإنترنت)؛ التطبيق نفسه لا يتصل بأي خادم |
