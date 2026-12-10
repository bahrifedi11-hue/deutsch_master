# صور المفردات: التصنيف والحجم

## التطبيق (بعد الموافقة)

- القاعدة: الإيموجي تتقبل كي المعنى واضح للطالب من غير شرح، وتترفض كي تنجم تغلّط
  (كيف ☀️ der Sommer). الرموز بنفس القاعدة.
- تزادت 45 كلمة من «محسوسة بلا إيموجي» (مثلاً 🛋️ das Sofa، 🎩 der Hut، 💧 das Wasser،
  🐑 das Lamm)، وتنحّات 🛃 der Zoll.
- 👖 لـ die Hose ولـ die Jeans (الجينز نوع من السراويل). 🧥 لـ der Mantel برك، وdie Jacke
  بلا صورة باش الطالب ما يخلطش بيناتهم.
- **النتيجة**: 301 كلمة بصورة (A0 78، A1 142، A2 81)، 293 ملف SVG (809 KB خام)، و485
  كلمة محسوسة في `docs/vocab_ai_images.tsv` تستنّى صور بالذكاء الاصطناعي.
- الخريطة في `lib/data/word_images.dart`، والملفات في `assets/word_images/`.

الأرقام والأمثلة اللي تحت هوما التقرير الأوّل (قبل الموافقة).

## التقرير الأوّل

ما تبدّل حتى شي في التطبيق. التصنيف الكامل للكلمات (1910 كلمات) في
`docs/vocab_images.tsv`: المستوى، الدرس، الكلمة، المعنى، الصنف (`image` / `concrete` / `none`)،
اسم الإيموجي في Fluent، والإيموجي نفسها.

المصدر: [Microsoft Fluent Emoji](https://github.com/microsoft/fluentui-emoji)، الستيل **Flat**،
ملفات SVG، ترخيص **MIT**. للأشخاص والأيادي: اللون الافتراضي (Default).

## الملخّص

| المستوى | الكلمات | صورة | محسوسة بلا إيموجي | بلا صورة |
|---|---:|---:|---:|---:|
| A0 | 300 | 72 | 72 | 156 |
| A1 | 805 | 118 | 247 | 440 |
| A2 | 805 | 67 | 210 | 528 |
| **المجموع** | **1910** | **257** (13%) | **529** (28%) | **1124** (59%) |

- من الـ257 كلمة اللي عندها صورة: 208 أسماء و49 فعل ولا صفة ولا رمز.
- عدد الإيموجي المختلفة: **252** (5 إيموجي مستعملة لزوز كلمات، شوف تحت).
- كل الأسماء تثبّتت آلياً في قائمة Fluent (1595 إيموجي فيها Flat): ما فماش اسم غالط.

## القاعدة اللي تمشّات

- **صورة**: كان الإيموجي تورّي الكلمة نفسها، ما تنجمش تتفهم كلمة أخرى.
  مثلاً «Vater» ما خذاتش 👨، لأنّ الطالب يقراها «Mann».
- **محسوسة بلا إيموجي**: حاجة تتشاف أما الإيموجي الموجودة تقريبية برك ولا غالطة.
  هذي هي البلاصة متاع الصور المرسومة كان نحبّو نزيدوهم من بعد.
- **بلا صورة**: حروف الجرّ والربط، الضمائر، الأعداد، الوقت (الأيام، الشهور، الفصول، الساعات)،
  التحيّات، والكلمات المجرّدة.
- إيموجي وحدة ما تتعطاش لزوز كلمات من نفس الدرس.

## أمثلة

**صورة (257)**

- أسماء: 📕 das Buch، 🐟 der Fisch، 🍎 der Apfel، 🚪 die Tür، 🪑 der Stuhl، 🚲 das Fahrrad،
  🔑 der Schlüssel، 🧳 der Koffer، 🧣 der Schal، 🥔 die Kartoffel، 🚦 die Ampel، 🕌 die Moschee،
  🦷 der Zahn، 🪜 die Leiter، 🪥 die Zahnbürste، 💉 die Spritze، ⛺ das Zelt.
- أشخاص بالجنس: 👨‍🏫 der Lehrer / 👩‍🏫 die Lehrerin، 👨‍⚕️ der Arzt / 👩‍⚕️ die Ärztin،
  👨‍🍳 der Koch / 👩‍🍳 die Köchin، 👰‍♀️ die Braut / 🤵‍♂️ der Bräutigam.
- أفعال: 😴 schlafen، ✍️ schreiben، 🏊 schwimmen، 💃 tanzen، 😭 weinen، 🚴 Rad fahren،
  🧍 stehen، 🥂 anstoßen.
- صفات ومشاعر: 😠 wütend، 🤒 krank، 😫 müde، 🥶 frieren، 😲 überrascht، 💪 stark.
- الألوان: 🔴 rot، 🔵 blau، 🟡 gelb، 🟢 grün، ⚫ schwarz، ⚪ weiß، 🟤 braun، 🟣 lila، 🟠 orange.

**محسوسة بلا إيموجي (529)**

- العائلة: der Vater، die Mutter، der Bruder، die Tante… (ما فماش إيموجي للعلاقة، برك رجل ولا امرأة).
- الصفات اللي تتشاف: groß، klein، lang، kurz، dick، dünn، voll، leer، sauber، schmutzig.
- الدار: der Tisch، der Schrank، das Sofa، der Kühlschrank، der Herd، die Lampe.
- اللبسة: die Hose، das Hemd، der Pullover، die Jacke، der Rock، der Hut.
- البلدان: Deutschland، Österreich، Tunesien، die Schweiz… (Fluent ما فيهاش أعلام).
- أفعال: essen، trinken، lesen، kochen، kaufen، waschen (الإيموجي القريبة تورّي اسم، موش الفعل:
  🍳 = die Pfanne، 📖 = das Buch).
- الألوان grau وrosa (ما فماش دائرة رمادية ولا وردية).

**بلا صورة (1124)**

und، aber، weil، mit، ohne، ich، uns، drei، zwanzig، der Montag، der Januar، der Sommer،
Hallo!، danke، die Idee، die Meinung، die Verantwortung، das Konto، brauchen، wissen، vielleicht.

## اختيارات تحتاج نظرتك

1. **الألوان**: 🟢 grün و🔵 blau فيهم أخضر وأزرق. الهوية تمنعهم في الواجهة، أما هنا هوما محتوى
   (اللون نفسو هو المعنى). كان ما توافقش، الألوان الكل يرجعو «بلا إيموجي».
2. **إيموجي تورّي شخص بصفة**: 👱 blond، 🧑‍🦱 lockig، 🧔 der Bart، 🧑‍🦲 die Glatze. الصفة واضحة، أما
   الصورة شخص كامل.
3. **رموز**: ➕ plus، ➖ minus، ✖️ mal، ♂️ männlich، ♀️ weiblich، 🚫 verboten، 🅿️ der Parkplatz،
   ♻️ recyceln، 🏧 der Geldautomat، 🛃 der Zoll. معناهم دقيق أما موش صورة شي.
4. **قريبين من الحدّ**: 🏇 reiten (الإيموجي سباق خيل)، 🍵 der Tee (فنجان ياباني)،
   🧑‍🎤 singen (مغنّي)، 💒 die Hochzeit (كنيسة بقلب)، 🧶 die Wolle (كبّة صوف)، 😨 die Angst
   (اسم بوجه)، 😢 traurig.
5. **إيموجي لزوز كلمات** (في مستويات مختلفة، والمعنى نفسو):
   ⚽ der Ball / der Fußball، 🖊️ der Stift / der Kugelschreiber، 👴 der Großvater / der Opa،
   👵 die Großmutter / die Oma، 🎫 die Fahrkarte / das Ticket.
6. **الأعداد**: Fluent فيها 0️⃣–🔟 برك، والرقم مكتوب في الكلمة. خلّيتهم «بلا صورة».

## الحجم

قِسْتها على الملفات الحقيقية (الـ252 ملف تحمّلو):

| | الحجم |
|---|---:|
| SVG خام | 714 KB (المتوسّط 2.9 KB، أكبر ملف 33 KB: 🧑‍🦱) |
| مضغوطة في الـAPK/AAB (deflate، كيف ما يضغط Android الـassets) | **≈ 283 KB** |

- زيادة على هذا: package `flutter_svg` (موش موجود توّا في `pubspec.yaml`)، كود Dart برك وما قستوش.
  البديل: `vector_graphics` يحوّل الـSVG في وقت البناء لملفات أصغر وأسرع.
- الملفات ما فيهاش `filter` ولا `mask` ولا `text` ولا صور مدمجة: `flutter_svg` يرسمهم من غير مشاكل.
- الصور تتحطّ في التطبيق (موش من الإنترنت)، باش تخدم من غير اتصال.

## كي نطبّقو

- `WordImage` توّا للأسماء برك ومن رابط (`urlFor`). لازم: asset محلّي، و`isPicturable` يتبع
  التصنيف هذا (49 كلمة موش أسماء).
- الإيموجي تتربط بمفتاح الكلمة (`Word.key`) في ملف واحد، والتستات تتثبّت اللي كل ملف موجود.
- **الترخيص**: ما فماش صفحة «حول التطبيق» توّا. نزيدها (من «حسابي») بسطر:
  «الصور التوضيحية: Fluent Emoji © Microsoft Corporation، بترخيص MIT»، ونسجّل نصّ MIT في
  `LicenseRegistry` باش يظهر في صفحة التراخيص.
- `docs/play_store/` ما يتبدّلش: الصور ما تجمعش حتى بيانات.
