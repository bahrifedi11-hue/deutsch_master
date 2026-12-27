# دوال الذكاء الاصطناعي

> **ما تنشرتش.** التطبيق مطفي (`AppFeatures.ai = false` في `lib/app_features.dart`)، و`config/ai` ناقصة = الخادم مطفي زادة. الخطة في `docs/phase3_ai_plan.md`، والقرارات في `docs/decisions_pending.md`.

| الدالة | المدخل | الجواب |
|---|---|---|
| `correctSentence` | `sentence` (300 حرف)، `task` (اختياري)، `language` | `correct`، `corrected`، `errors[]` (`type`، `wrong`، `right`، `explanation`، `start`)، `remaining` |
| `correctWriting` | `unit` (معرّف مهمّة، `schreiben-b1-1-01`)، `text` (4000 حرف، وعلى الأقل نصف الكلمات المطلوبة)، `language` | `criteria` (`task`، `coherence`، `vocabulary`، `grammar`: `grade` A–E و`comment`)، `points`، `maxPoints`، `errors[]` (12)، `corrected`، `remaining` |
| `checkPronunciation` | `audio`: WAV بـ base64 (PCM 16 بت، قناة وحدة، 16 kHz، 15 ثانية) | `heard`، `remaining` |
| `conversationTurn` | `scenario`، `level`، `message`، `history` (10)، `language`، `adult: true` | `reply`، `correction`، `remaining` |
| `reportReply` | `feature`، `text` | يكتب في `aiReports` بلا معرّف الطالب |

الترتيب في كل دالة: حساب ببريد مؤكَّد وApp Check ← التثبّت من الشكل ← حجز الحصّة (transaction) ← المزوّد (20 ثانية؛ 75 للكتابة) ← الجواب. النصوص والتسجيلات ما تتحفظش وما تتكتبش في الـ logs؛ البلاغ برك يتحفظ، بنصّ الجواب.

مهام الكتابة في `src/writing_tasks.ts` **تتولّد** من `lib/data/writing/`: بعد أي تبديل، `flutter test tool/writing_tasks_test.dart` (`test/ai_test.dart` يرسب كان نسيناها). النموذج يعطي التقديرات برك؛ النقاط يحسبها `src/writing.ts` من جدول الامتحان (`docs/schreiben_plan.md`).

## الاختبارات

```sh
cd functions && npm install
npm test                 # مزوّد مزيّف، بلا شبكة
npm run test:emulator    # الحصص في محاكي Firestore (Java من Android Studio في الـ PATH)
npm run test:e2e         # الدوال كاملة في المحاكي، بذكاء اصطناعي مزيّف
```

في المحاكي الذكاء الاصطناعي مزيّف ديما: ما يلزم حتى مفتاح.

## `config/ai` (يتكتب باليد في Firebase Console)

```json
{
  "sentence":      { "enabled": true, "perDay": 20, "globalPerDay": 500 },
  "writing":       { "enabled": true, "perDay": 5, "globalPerDay": 80 },
  "conversation":  { "enabled": false, "perDay": 30, "globalPerDay": 1000 },
  "pronunciation": { "enabled": false, "perDay": 30, "globalPerDay": 1000 },
  "perMinute": 6,
  "audioSecondsPerDay": 300
}
```

القرار (27 ديسمبر 2026): نبداو بالتصحيح وحدو. 500 جملة في اليوم للكل ≈ 5 دولارات في الشهر على الأكثر عند Anthropic (0.00034 للجملة)، تحت تنبيه الـ10 دولارات. ميزة تتشعل هنا ما تظهرش قبل ما تتزاد في `AppFeatures.aiFeatures` زادة.

الكتابة: تقدير حوالي 0.002 دولار للنص (ما تقاستش بعد)، يعني 80 في اليوم ≈ 5 دولارات في الشهر على الأكثر. مع الجمل، المجموع قريب من التنبيه.

`enabled` ما هوش `true` بالضبط = مطفي. التبديل يخدم في الحين، بلا نشر.

## قبل النشر (كي يقرّر صاحب المشروع)

1. Blaze، حدود المصاريف، والحسابات (الخطة، القسمين 4 و5). وقبل `writing`: مقارنة 30 نص بتقييم أستاذ (قرار صاحب المشروع).
2. **App Check**: الدوال ترفض كل طلب بلاه. الكود موجود في التطبيق (`lib/services/app_check.dart`) ويتشغّل وحدو مع `AppFeatures.ai`، أما **ما تجرّبش**. يلزم في Firebase Console ← App Check: تسجيل التطبيق (Play Integrity)، وللتجربة مفتاح debug: يتكتب في logcat أوّل مرّة (`adb logcat | grep -i DebugAppCheck`) ويتزاد في «Manage debug tokens». ما تشغّلش «Enforce» على Firestore قبل ما النسخ الكل فيها App Check.
3. المفاتيح في Secret Manager برك (`firebase functions:secrets:set …`): ما تتكتب في حتى ملف.
4. `firebase deploy --only functions --config firebase.functions.json --project deutsch-master-dev`، وقواعد Firestore الجديدة. الدوال موش في `firebase.json` بالعاني: `firebase deploy` العادي ما ينشرهاش.
5. سياسة TTL على `expireAt` في `days` و`aiTotals` (تحتاج Blaze)، باش العدّادات القديمة تتحذف.
6. حذف الحساب ما يمسّش `usage/{uid}` (فيه أرقام برك، وتتحذف بالـ TTL)؛ يتذكر في سياسة الخصوصية.
7. `privacy_policy.md` و`data_safety.md`، ومن بعد `AppFeatures.ai = true`.
8. **قبل تشغيل الاشتراك:** الخادم يلزمو يتثبّت من الاشتراك. توّا ما يسألش عليه: أيّ حساب مؤكَّد يستعمل حصّتو.
