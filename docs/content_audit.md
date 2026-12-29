# مراجعة محتوى B1 وB2 وC1

> هذا الملفّ يكتبه `tool/content_audit_test.dart` (`flutter test tool/content_audit_test.dart`). لا تكتب فيه باليد: التصحيح في `lib/data/`، ثم يُعاد توليد الملفّ.

## ما فُحص

| المستوى | الدروس | الكلمات | الامتحانات الشاملة | النصوص | أخطاء مؤكّدة |
|---|---|---|---|---|---|
| B1 | 45 | 810 | 10 | 84 | 0 |
| B2 | 55 | 825 | 10 | 98 | 0 |
| C1 | 55 | 825 | 10 | 112 | 0 |

بالعربية والفرنسية والإنجليزية، في كل درس:

- **الهيكل**: الشرح، 3 أمثلة على الأقل، 5 تمارين و5 أسئلة اختبار و15 تمرين دعم، وتفسير لكل تمرين.
- **الترجمة**: لا نصّ ناقص ولا فارغ ولا «Traduction en cours»، ولا عربية باقية، والألمانية بين `[[ ]]` كما في الأصل.
- **الجواب**: موجود، ولا يتكرّر بين الخيارات، ولا يعطي خيار خاطئ جملة معروفة صحيحة (مع تمارين المفردات المولّدة وأسئلة الامتحانات الشاملة والنصوص).
- **التكرار**: لا تمرين ولا مثال يتكرّر.
- **الألمانية**: الحرف الكبير في الأسماء والجمع، والأداة حسب نهاية الاسم (`-ung`، `-heit`، `-chen`…)، والأداة أمام كل اسم معروف داخل الجمل.
- **الإملاء**: مرّ النصّ كلّه مرّة واحدة على قاموس Hunspell (ألماني وفرنسي وإنجليزي) في 27 ديسمبر 2026؛ الكلمات التي لا يعرفها القاموس راجعتُها واحدة واحدة، ولم يظهر خطأ إملائي حقيقي. هذه الخطوة ليست في الاختبارات.

## ما لا يضمنه الفحص الآلي

- لا يستطيع البرنامج أن يثبت أنّ الجواب **وحده** صحيح: يكشف المشبوه فقط. قُرئت بالعين أسئلة الاختيار والفراغ في اختبارات القواعد وجمل الترتيب الطويلة في الدروس الـ155. أمّا التمارين وتمارين الدعم وأسئلة الامتحانات الشاملة فمرّت على الفحص الآلي فقط.
- جودة الترجمة وطبيعيّة الجملة الألمانية تحتاج إلى قارئ.
- 233 ملاحظة آلية أخرى رُوجعت، وأغلبها مقصود (سؤال عن الحرف الكبير أو الفاصلة، `nous nous`…). القائمة الكاملة في `build/audit/raw.txt` بعد تشغيل الأداة.

## ما صُحّح في هذه المراجعة

- `c1-24-collocations`، الاختبار 0: الخيار الخاطئ `starkem Fieber` كان مقبولاً أيضاً في الكلام؛ صار `tiefem`.
- `c1-24-collocations`، الاختبار 2: الخيار الخاطئ `schwerer Raucher` مستعمل أيضاً؛ صار `tiefer Raucher`.
- جمل ترتيب تقبل أكثر من ترتيب صحيح: التطبيق كان يقبل ترتيباً واحداً، وصار يقبل ما في الجدول أدناه (**للمراجعة**: هل كلّها طبيعية؟ وهل ينقص ترتيب؟).
- عناوين الدروس الطويلة كانت تُقصّ في أعلى الشاشة الصغيرة؛ صار الأعلى «الدرس 12» والعنوان الكامل تحته.

## للمراجعة، حسب المستوى والدرس

### B1

**`b1-07-genitive-prepositions`** اضطرابات في المواصلات: حروف جرّ مع Genitiv

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، ar `wegen` (بسبب) / `aufgrund` (بسبب (رسمي))

**`b1-12-passive-past`** أخبار الشرطة: المبني للمجهول في الماضي

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `verhaften` (arrêter (sur mandat)) / `festnehmen` (arrêter, interpeller)
- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، en `verhaften` (to arrest (officially)) / `festnehmen` (to arrest, to detain)

**`b1-13-passive-modal`** القوانين واللوائح: Passiv مع الأفعال المساعدة

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `einhalten` (respecter, s’en tenir à) / `beachten` (respecter, tenir compte de)

**`b1-29-relative-genitive`** كتب وأدب: dessen و deren

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `dessen` (dont (masculin et neutre)) / `deren` (dont (féminin et pluriel))
- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، en `dessen` (whose (masculine and neuter)) / `deren` (whose (feminine and plural))

**`b1-35-advice`** نصائح ضدّ الضغط: لو كنت مكانك …

- [ ] ترتيب: `Du solltest dir mehr Zeit für dich nehmen.` · يُقبل أيضاً: `Du solltest dir für dich mehr Zeit nehmen.`

**`b1-37-infinitive`** رعاية الصغار: المصدر مع zu وبدونها

- [ ] ترتيب: `Wir gehen heute mit den Kindern schwimmen.` · يُقبل أيضاً: `Wir gehen mit den Kindern heute schwimmen.`
- [ ] ترتيب: `Sie hört das Kind im Zimmer weinen.` · يُقبل أيضاً: `Sie hört im Zimmer das Kind weinen.`

**`b1-39-adjective-formation`** عمل وعقود: كيف تُبنى الصفات؟

- [ ] ترتيب: `Er ist im Moment beruflich in Hamburg.` · يُقبل أيضاً: `Er ist beruflich im Moment in Hamburg.`

### B2

**`b2-03-concessive-connectors`** التعارض: dennoch و allerdings و jedoch

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، en `allerdings` (though, however (limiting)) / `jedoch` (but, however (formal))

**`b2-16-subjective-sollen-wollen`** الادّعاء والإشاعة: sollen و wollen

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `betrügen` (tromper, escroquer) / `täuschen` (tromper, induire en erreur)

**`b2-30-adjectives-cases`** صفات مع Dativ أو مع حرف جر

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `ähneln` (ressembler à (soutenu)) / `ähnlich sehen` (ressembler à (physiquement))

**`b2-40-modal-particles`** كلمات صغيرة: ja و doch و halt و eben

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، en `halt` (just, simply (that’s how it is)) / `eben` (then, just (there’s no other solution))

**`b2-42-haben-zu-brauchen`** يجب ولا يجب: haben + zu و brauchen + zu

- [ ] ترتيب: `Sie brauchen nur hier zu unterschreiben.` · يُقبل أيضاً: `Sie brauchen hier nur zu unterschreiben.`

**`b2-44-concessive-conditional`** حتى لو ومهما: selbst wenn و wie … auch

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، en `hartnäckig` (persistent, stubborn) / `beharrlich` (persistent, persistently)

**`b2-48-adjective-suffixes-two`** صفات مركّبة: -reich و -arm و -wert

- [ ] ترتيب: `Der alte Roman ist immer noch lesenswert.` · يُقبل أيضاً: `Der alte Roman ist noch immer lesenswert.`

**`b2-53-formal-complaint-two`** شكوى رسمية بحزم ولباقة

- [ ] الدعم 13: `Können ___ mir das Geld zurückzahlen?` الجواب `Sie`، والخيار `sie` (هم) يعطي أيضاً جملة صحيحة نحوياً؛ الترجمة وحدها تستبعده. السؤال مقصود (الحرف الكبير)، فهل يبقى؟
- [ ] الدعم 14: `Ich möchte mit ___ Chef sprechen, Herr Kunz.` الجواب `Ihrem`، والخيار `ihrem` (مديرها) ممكن نظرياً.

### C1

**`c1-05-text-connectors`** روابط راقية: mithin و indes و gleichwohl

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `mithin` (par conséquent, donc (soutenu)) / `somit` (ainsi, donc (logique))
- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `gleichwohl` (pourtant, néanmoins (soutenu)) / `nichtsdestotrotz` (malgré tout, néanmoins)
- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `überdies` (de plus, qui plus est) / `des Weiteren` (par ailleurs, de plus)

**`c1-07-konjunktiv-two-polite`** الكلام الدبلوماسي بـKonjunktiv II

- [ ] ترتيب: `Ich würde gern etwas dazu sagen.` · يُقبل أيضاً: `Ich würde gern dazu etwas sagen.`، `Ich würde dazu gern etwas sagen.`

**`c1-08-reported-speech-mixed`** نقل الكلام في النصّ: اقتباس وتلخيص

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، en `bestreiten` (to deny, to dispute) / `dementieren` (to deny (officially))

**`c1-11-nominal-style-complex`** الجملة الاسمية المركّبة وتفكيكها

- [ ] ترتيب: `Das Amt führt die Kontrolle morgen durch.` · يُقبل أيضاً: `Das Amt führt morgen die Kontrolle durch.`
- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `die Durchführung` (la réalisation, l’exécution) / `die Abwicklung` (le traitement, l’exécution (d’une affaire))

**`c1-13-rare-genitive-prepositions`** حروف جر نادرة في العقود والقوانين

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `samt` (avec (et tout ce qui va avec)) / `nebst` (ainsi que, avec (vieilli))

**`c1-17-relative-continuing`** الموصول الذي يكمل الجملة كلّها: was و weshalb

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، ar `bahnbrechend` (رائد (يفتح طريقاً جديداً)) / `der Pionier` (رائد (أول من يفعل))

**`c1-23-verb-prefix-nuance`** معاني البادئات: auf- و ab- و hin- و her-

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `aufblühen` (s’épanouir, fleurir) / `sich entfalten` (s’épanouir, développer ses capacités)

**`c1-26-word-order-emphasis`** التقديم والتأكيد في الجملة

- [ ] الاختبار 3: «لمن أعطى الكتاب؟» الجواب `Er hat das Buch der Lehrerin gegeben.` (الجديد في الآخر)، لكنّ `Er hat der Lehrerin das Buch gegeben.` جواب مقبول أيضاً في الكلام. اقتراح: «أيّ جملة تضع التركيز على الشخص؟»

**`c1-27-ellipsis`** الحذف والاختصار

- [ ] الاختبار 2: `Die Brücke ist eingestürzt.` جملة كاملة وليست عنوان جريدة، لكنّ بعض الجرائد تكتب هكذا. هل يبقى خياراً خاطئاً؟

**`c1-31-irony`** السخرية والتلميح

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، ar `ironisch` (ساخر (يقول العكس)) / `satirisch` (ساخر (نقد بالفكاهة))

**`c1-32-euphemisms`** تلطيف الكلام ولغة السياسة

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، ar `der Populist` (شعبوي (شخص)) / `populistisch` (شعبوي (صفة))

**`c1-33-register-youth-slang`** لغة الشباب ولغة المهن

- [ ] ترتيب: `Er hat das Programm gestern heruntergeladen.` · يُقبل أيضاً: `Er hat gestern das Programm heruntergeladen.`

**`c1-37-quoting-sources`** الاقتباس والمراجع

- [ ] ترتيب: `Er hat ganze Seiten ohne Quelle abgeschrieben.` · يُقبل أيضاً: `Er hat ohne Quelle ganze Seiten abgeschrieben.`

**`c1-44-film-theatre-review`** نقد فيلم أو مسرحية

- [ ] معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، fr `die Rezension` (le compte rendu, la critique (écrite)) / `die Kritikerin` (la critique (femme))

**`c1-46-austrian-swiss-german`** ألمانية النمسا وسويسرا

- [ ] ترتيب: `Wir sind im Jänner in Wien gewesen.` · يُقبل أيضاً: `Wir sind in Wien im Jänner gewesen.`
- [ ] ترتيب: `Er ist ein Jahr im Spital gelegen.` · يُقبل أيضاً: `Er ist im Spital ein Jahr gelegen.`

**`c1-53-free-speech-discussion`** النقاش الحرّ والمقاطعة اللطيفة

- [ ] ترتيب: `Darf ich dazu kurz etwas sagen?` · يُقبل أيضاً: `Darf ich kurz etwas dazu sagen?`، `Darf ich kurz dazu etwas sagen?`
- [ ] ترتيب: `Darf ich an dieser Stelle etwas ergänzen?` · يُقبل أيضاً: `Darf ich etwas an dieser Stelle ergänzen?`

الدروس التي لم تُذكر: لم يجد الفحص فيها ما يحتاج إلى قرار.
