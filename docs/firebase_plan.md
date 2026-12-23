# خطة Firebase: الحسابات، والحفظ في الخادم، والترتيب

> **الحالة:** كود المرحلة 1 (الحسابات) مكتوب في branch ‏`firebase` مع تستاته، ويعمل بعد ربط المشروع (`FirebaseConfig.current`). App Check أُجّل إلى المرحلة 2، لأنه يحمي Firestore وFunctions. اقتراح الحساب بعد أول درس كذلك، لأنّ الحساب لا يحفظ التقدّم قبل المزامنة. كل الأرقام تقديرات، والأسعار تُراجع في صفحة أسعار Firebase قبل التفعيل.

## الوضع الحالي

- لا يوجد خادم: التقدّم كله على الهاتف في `shared_preferences` (`ProgressStore` في `lib/data/progress_store.dart`).
- إذا حذف الطالب التطبيق أو غيّر هاتفه، يخسر تقدّمه. ولا يوجد ترتيب بين الطلبة.
- المفاتيح المحفوظة اليوم (هي التي ستُرفع):

| المجموعة | المفاتيح | الحجم التقريبي لطالب أنهى A2 |
|---|---|---|
| الدروس | `progress.completed_lessons`، `progress.completed_on`، `progress.best_score.*`، `lesson.track.*`، `progress.level_started` | 15 KB |
| الامتحانات | `exams.last_result.*`، `exams.best_result.*`، `exams.level_attempts.*`، `progress.passed_level_exams` | 10 KB |
| الكتابة | `exams.writing.*` | حتى 20 KB |
| المفردات | `vocab.reviews` (صندوق Leitner لكل كلمة) | 80 KB |
| القراءة وتحديد المستوى | `reading.results`، `placement.*` | 3 KB |
| التحفيز | `motivation` (XP، السلسلة، الشارات، سجلّ الأيام) | 10 KB |
| دفتر الأخطاء | `mistakes` (التمرين كاملاً مع كل خطأ) | حتى 150 KB |
| الإعدادات | `onboarding.plan`، `settings.explanationLanguage` | أقل من 1 KB |

المجموع نحو 300 KB لكل طالب في أقصى حالة.

## المبادئ

1. **الحساب اختياري.** التطبيق يبقى يعمل من غير إنترنت ومن غير حساب، كما اليوم. الحساب يضيف الحفظ في الخادم والترتيب فقط.
2. **الهاتف هو المصدر أولاً (local-first).** كل شيء يُكتب في `ProgressStore` كما الآن، ثم يُرفع إلى الخادم في الخلفية. لا تنتظر أيّ شاشة الشبكة.
3. **الدمج لا يخسر تقدّماً.** نفس قواعد التطبيق: الدرس المكتمل لا يُمسح، والنتيجة الأضعف لا تغيّر شيئاً، والشارة لا تُنزع.
4. **أقلّ بيانات ممكنة.** البريد واسم مستعار للترتيب، ولا شيء آخر عن الشخص.
5. **المعرّفات لا تتغيّر.** `id` الدروس والامتحانات و`exerciseKey` هي مفاتيح البيانات في الخادم أيضاً.

## 1. الحسابات (Firebase Authentication)

**الطرق:**
- **البريد وكلمة السر:** تأكيد البريد قبل تفعيل الترتيب، واستعادة كلمة السر، وحماية من كشف وجود البريد (email enumeration protection).
- **Google:** عبر `google_sign_in`. يجب تسجيل بصمات SHA-1 وSHA-256 الثلاث في Firebase: مفتاح debug، ومفتاح الرفع (`upload`)، و**مفتاح Google Play App Signing** (من Play Console). بدون الأخير لا يعمل الدخول بـ Google في النسخة المنزّلة من المتجر.
- **لاحقاً على iOS:** إذا عرضنا Google يجب عرض Sign in with Apple أيضاً (شرط App Store).

**أين في التطبيق:**
- بطاقة في «حسابي»: «احفظ تقدّمك» ← شاشة دخول/تسجيل (بريد أو Google). لا شيء في البداية (Onboarding): الطالب الجديد يبدأ فوراً كما اليوم، ونقترح الحساب بعد أول درس.
- داخل الحساب: الاسم المستعار، والخروج، و**حذف الحساب** (شرط Google Play: الحذف من داخل التطبيق، ورابط ويب لطلب الحذف).
- الشاشات بـ widgets المشروع (`AppCard`، `StepLayout` …)، **وليس** `firebase_ui_auth`: هذه المكتبة مبنية على `flutter/material.dart`، وتتعارض مع `material_ui` (نفس سبب `appLocalizationsDelegates` في `l10n.dart`).
- النصوص في `app_ar.arb` (وترجمتها في `app_fr.arb`)، ورسائل أخطاء Firebase (`wrong-password`، `email-already-in-use` …) تُترجم إلى رسائل واضحة.

## 2. الحفظ في الخادم (Cloud Firestore)

**المنطقة:** `europe-west9` (باريس)، اختارها صاحب المشروع في `deutsch-master-dev`: قريبة من تونس وأوروبا، وتناسب GDPR. لا تتغيّر بعد الإنشاء؛ مشروع الإنتاج في نفس المنطقة.

**البنية:**

```
users/{uid}                      الملف: الاسم المستعار، لغة الشرح، الخطة، createdAt، schemaVersion
users/{uid}/progress/core        الدروس، الامتحانات، القراءة، تحديد المستوى، التحفيز
users/{uid}/progress/vocab       صناديق المراجعة (vocab.reviews)
users/{uid}/progress/mistakes    دفتر الأخطاء
users/{uid}/progress/writing     نصوص الكتابة في الامتحانات التدريبية
leaderboards/{level}_{week}/entries/{uid}   الترتيب (القسم 3)
```

الوثيقة في Firestore حدّها 1 MiB، لذلك نقسم التقدّم إلى أربع وثائق، وكل وثيقة تُكتب وحدها عندما يتغيّر جزؤها فقط.

**المزامنة (`SyncService`):**
- طبقة جديدة بين `ProgressController` والخادم، كما تقول القاعدة في `CLAUDE.md` («`Course` و`ProgressStore` يتعوّضوا بطبقة repository»): واجهة `ProgressBackend` بتنفيذين: `LocalBackend` (shared_preferences، الموجود) و`CloudBackend` (Firestore). الـ widgets لا تعرف شيئاً عن Firebase.
- **الرفع:** بعد كل تغيير بـ 30 ثانية (debounce)، وعند خروج التطبيق إلى الخلفية. Firestore يخزّن الكتابات وقت انقطاع الشبكة ويرسلها لاحقاً.
- **عند الدخول** (هاتف جديد، أو حساب على هاتف فيه تقدّم): قراءة الوثائق الأربع ودمجها مع المحلّي، ثم رفع النتيجة.

**قواعد الدمج** (دالة واحدة `mergeProgress(local, remote)`، تُختبر بلا Firebase):

| البيانات | القاعدة |
|---|---|
| الدروس المكتملة، الامتحانات الناجحة، الشارات، النصوص الناجحة | اتحاد (union) |
| أحسن نتيجة (درس، امتحان، نص، تحديد المستوى) | الأعلى |
| `completed_on`، أول يوم في المستوى، تاريخ الشارة | الأقدم |
| محاولات الاختبار (`QuizTrack`، `LevelExamAttempts`) | الأحدث (بطابع زمني) |
| صندوق الكلمة في المراجعة | الأحدث مراجعةً |
| XP وسجلّ الأيام | اتحاد مفاتيح `xpKeys` (كل عنصر مرّة واحدة)، فلا يتضاعف XP |
| دفتر الأخطاء | اتحاد، وللخطأ نفسه الأحدث |
| الخطة واللغة | الأحدث |

## 3. الترتيب حسب المستوى

- **دوري أسبوعي لكل مستوى:** الطالب في ترتيب مستواه الحالي (`currentLevel`) فقط، بنقاط XP هذا الأسبوع (من الإثنين). كل أسبوع يبدأ الجميع من الصفر، فيبقى للمبتدئ أمل في الصدارة.
- **الاسم المستعار فقط**، لا البريد ولا الاسم الحقيقي. الاسم يُختار عند تفعيل الترتيب (3–20 حرفاً، قائمة كلمات ممنوعة بسيطة)، ويمكن الخروج من الترتيب في أيّ وقت (تُحذف وثيقته).
- **الوثيقة:** `leaderboards/A1_2027-W05/entries/{uid}` = `{nickname, weekXp, day, dayXp, updatedAt}`.
- **العرض:** أوّل 50 وترتيب الطالب نفسه. الترتيب بـ `count()` (`weekXp > myXp`)، وهي قراءة واحدة لكل 1000 طالب. ولتقليل القراءات: Cloud Function مجدولة تكتب كل 10 دقائق وثيقة `top` فيها أوّل 50، فيقرأ التطبيق وثيقة واحدة بدل 50.
- **ضد الغش:** قواعد الأمان (القسم 5) لا تسمح بأكثر من 300 XP في اليوم (نفس الحدّ اليومي في التطبيق `Xp`)، ولا بالنقصان، ولا بالكتابة في وثيقة طالب آخر. وApp Check يمنع الكتابة من خارج التطبيق. أسوأ حالة: غشّاش يصل إلى نفس نقاط طالب مجتهد جداً، لا أكثر.
- **الشارة:** مكان في `badgeCatalog` لاحقاً («الأوّل في الأسبوع»، «ضمن العشرة الأوائل»).

## 4. التكلفة

**الخطة:** Blaze (الدفع حسب الاستعمال)، لأنّ Cloud Functions تحتاجها، وفيها نفس الحصّة المجانية اليومية لخطة Spark. مع **تنبيه ميزانية** عند 10 دولارات في الشهر.

**الحصّة المجانية** (للتأكّد في صفحة الأسعار): Firestore نحو 50,000 قراءة و20,000 كتابة في اليوم و1 GiB تخزين؛ والدخول بالبريد وGoogle مجاني (الرسائل القصيرة SMS فقط بثمن، ولن نستعملها).

**التقدير لكل طالب نشط في اليوم:** نحو 15 قراءة (المزامنة عند الفتح، والترتيب بوثيقة `top`، و`count()`) ونحو 15 كتابة (debounce 30 ثانية).

| الطلبة النشطون يومياً | القراءات/اليوم | الكتابات/اليوم | التخزين | التكلفة التقريبية/الشهر |
|---|---|---|---|---|
| 1,000 | 15 ألف | 15 ألف | 0.3 GiB | 0 (داخل الحصّة المجانية) |
| 5,000 | 75 ألف | 75 ألف | 1.5 GiB | أقل من 5 دولارات |
| 20,000 | 300 ألف | 300 ألف | 6 GiB | نحو 15–25 دولاراً |

الكتابات هي أغلى بند، لذلك الـ debounce وتقسيم الوثائق مهمّان. Cloud Functions (الترتيب وحذف الحساب) داخل حصّتها المجانية في هذه الأعداد.

## 5. الأمان

**قواعد Firestore (مسوّدة):**

```
rules_version = '2';
service cloud.firestore {
  match /databases/{db}/documents {
    function signedIn() { return request.auth != null; }
    function isOwner(uid) { return signedIn() && request.auth.uid == uid; }

    // day = رقم اليوم (UTC) منذ 1970. يوم جديد: weekXp يزيد بقدر dayXp فقط؛
    // نفس اليوم: dayXp لا ينقص، وweekXp يزيد بقدر زيادة dayXp.
    function validXp() {
      let d = request.resource.data;
      let old = resource == null ? null : resource.data;
      return d.day == math.floor(request.time.toMillis() / 86400000)
        && (old == null ? d.weekXp == d.dayXp
          : old.day == d.day
            ? d.dayXp >= old.dayXp && d.weekXp - old.weekXp == d.dayXp - old.dayXp
            : d.weekXp - old.weekXp == d.dayXp);
    }

    match /users/{uid} {
      allow read, write: if isOwner(uid);
      match /progress/{part} {
        allow read: if isOwner(uid);
        allow write: if isOwner(uid)
          && part in ['core', 'vocab', 'mistakes', 'writing'];
      }
    }

    match /leaderboards/{board}/entries/{uid} {
      allow read: if signedIn();
      allow delete: if isOwner(uid);
      allow create, update: if isOwner(uid)
        && request.auth.token.email_verified == true
        && request.resource.data.keys().hasOnly(['nickname', 'weekXp', 'day', 'dayXp', 'updatedAt'])
        && request.resource.data.nickname is string
        && request.resource.data.nickname.size() >= 3
        && request.resource.data.nickname.size() <= 20
        && request.resource.data.dayXp >= 0
        && request.resource.data.dayXp <= 300
        && validXp();
    }
    // الأسبوع في اسم اللوحة ({level}_{week}): وثيقة جديدة كل أسبوع.
    // (تُختبر في المحاكي قبل التفعيل.)

    match /{document=**} { allow read, write: if false; }
  }
}
```

**غير ذلك:**
- **App Check** بـ Play Integrity (وDeviceCheck على iOS)، مفعّل على Firestore وFunctions.
- `google-services.json` ليس سرّاً (مفتاح الـ API فيه مقيّد بالحزمة وبصمات SHA في Google Cloud)، ويمكن أن يدخل git. لا مفاتيح خدمة (service account) في التطبيق ولا في المستودع أبداً، مثل `key.properties`.
- **مشروعان:** `deutsch-master-dev` للتجربة والمحاكي، و`deutsch-master` للإنتاج.
- **حذف الحساب:** Cloud Function على حذف المستخدم تمسح `users/{uid}` ووثائقه في الترتيب.
- **اختبار القواعد** بمحاكي Firebase (`@firebase/rules-unit-testing`) قبل كل نشر للقواعد.

## 6. الخصوصية وGoogle Play

قبل نشر أيّ نسخة فيها الحسابات (قاعدة في `CLAUDE.md`):
- تحديث `docs/play_store/privacy_policy.md`: البريد، والمعرّف، والاسم المستعار، والتقدّم في التعلّم؛ الغرض (الحفظ والترتيب)؛ مكان التخزين (الاتحاد الأوروبي)؛ الحذف.
- تحديث `docs/play_store/data_safety.md`: «Email address» و«User IDs» و«App interactions»، مشفّرة أثناء النقل، ويمكن طلب حذفها.
- رابط ويب لحذف الحساب في Play Console.
- **العمر:** الترتيب للحسابات المؤكَّدة فقط، والتطبيق موجّه لمن عمره 13 سنة فما فوق.

## 7. المراحل

| المرحلة | العمل | packages |
|---|---|---|
| 0. التحضير | مشروعان في Firebase، المنطقة، Blaze مع تنبيه الميزانية، بصمات SHA الثلاث، App Check | — |
| 1. الحسابات | شاشة الدخول في «حسابي»، البريد وGoogle، الخروج، حذف الحساب، تحديث الخصوصية | `firebase_core`، `firebase_auth`، `google_sign_in`، `firebase_app_check` |
| 2. المزامنة | `ProgressBackend`، `mergeProgress` مع تستات كثيرة، الرفع والدمج عند الدخول | `cloud_firestore` |
| 3. الترتيب | الاسم المستعار، الدوري الأسبوعي، وثيقة `top`، القواعد ضد الغش | Cloud Functions (TypeScript، خارج التطبيق) |
| 4. التثبيت | تستات القواعد في المحاكي، المراقبة، تنبيهات الأخطاء | — |

**التستات في التطبيق:** Firebase يبقى خلف الواجهات (`ProgressBackend`، `AuthService`)، والتستات تستعمل نسخاً مزيّفة كما `NoReminders` و`useFakeRecognizer` اليوم، فلا تحتاج شبكة ولا محاكياً.

## قرارات للمراجعة

1. **الحساب اختياري** (المقترح) أم إجباري بعد عدد من الدروس؟
2. **الترتيب:** دوري أسبوعي لكل مستوى (المقترح) أم ترتيب عامّ دائم؟
3. **الاسم:** اسم مستعار فقط (المقترح) أم الاسم الحقيقي من Google؟
4. **دفتر الأخطاء والكتابة:** نرفعهما (أكبر البيانات) أم نكتفي بالتقدّم والمراجعة؟
5. ~~المنطقة~~: تقرّرت، باريس (`europe-west9`).
