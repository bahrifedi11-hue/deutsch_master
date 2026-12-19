# برنامج مستوى C1 — متقدّم

> لغة دقيقة وطليقة في كل المواقف: الجامعة، والعمل، والثقافة.

يبني هذا المستوى على B2: الروابط الرسمية، وبدائل Passiv، وKonjunktiv I، والأفعال المساعدة للادّعاء والافتراض، وFutur II، و`als ob`، والأسلوب الاسمي، والصفة الموسّعة، وبادئات الأفعال، وبناء الكلمات، و825 كلمة. القواعد الجديدة هنا قليلة: العمل على الدقّة، والأسلوب، والفروق الصغيرة.

> **مسوّدة للمراجعة.** القوائم هنا خطّة، وليست محتوى نهائياً: يراجعها الشريك قبل كتابة الدروس. النقاط المفتوحة في آخر الوثيقة.

## الأرقام

- **55 درساً** و**825 كلمة جديدة** (15 كلمة في كل درس، والهدف `LevelDefinition.wordTarget` = 800). لا تتكرّر كلمة بين درسين، ولا كلمة من كلمات A0 وA1 وA2 وB1 وB2 (تحقّقنا من القائمة آلياً).
- **هدف المدة:** 16 أسبوعاً (`LevelDefinition.targetWeeks`)، بدرسين جديدين في اليوم على الأكثر.
- **المعرّفات:** `c1-01-insofar-clauses` … `c1-55-mediation-translation`، وتُجمع في `C1Lesson` (`lib/data/exams/c1_lesson_ids.dart`) كما في المستويات السابقة.
- **في آخر المستوى 10 امتحانات شاملة** (`c1-level-exam`، ثم `c1-level-exam-2` … `c1-level-exam-10`)، بنفس هيكل B2 المقترح: سؤالان من كل درس (110 أسئلة): Grammatik & Wortschatz (50 سؤالاً، 33 دقيقة و20 ثانية)، وLesen (30 سؤالاً، 20 دقيقة)، وHören (30 سؤالاً، والوقت من طول التسجيلات). وتغطّي العشرة معاً الكلمات الـ825.

## بنية كل درس (كما في المستويات السابقة)

1. **القواعد:** شرح وأمثلة، ثم 5 تمارين متنوّعة مع تفسير بعد كل إجابة، ثم اختبار من 5 أسئلة بلا تفسير. النجاح بـ80%.
2. **المفردات:** كلمات الدرس الـ15 بالأداة والجمع والمعنى والمثال والصوت، ثم تمارين مع التفسير، ثم اختبار مفردات. النجاح بـ70%.
3. **المحاولات:** 3 محاولات لكل اختبار، مع تمارين دعم بين المحاولات.
4. **تمارين الدعم:** 15 تمريناً في كل درس، مربوطة بنقاط القاعدة.

**ما الجديد في C1:**
- **الأسلوب قبل القاعدة:** التمرين يسأل كثيراً «أيّ صيغة تناسب هذا الموقف؟». لذلك نذكر الموقف في السؤال (رسالة رسمية، كلام مع صديق، نصّ علمي) حتى يبقى جواب صحيح واحد.
- **النصوص:** مقالات رأي، ونصوص علمية مبسّطة، وقصص قصيرة، وخطب. كلّها أصلية.
- **تنوّع الألمانية:** ألمانيا والنمسا وسويسرا. الكلمات المحلّية للفهم، ونذكر مكان استعمالها في المعنى.

**صيغة الكلمات:** كما في B1 وB2: الاسم مع أداته وجمعه، و`(Pl.)` لما يأتي بصيغة الجمع فقط (`die Memoiren (Pl.)`)، والفعل المنعكس مع `sich`، والصفة المستعملة اسماً بالمذكّر (`der Abgeordnete / die Abgeordneten`)، والتعابير الثابتة وحدة واحدة.

| الوحدة | الدروس | المحور |
|---|---|---|
| 1. روابط الأسلوب الرفيع | 1–5 | `insofern`، `geschweige denn`، `wobei/nur dass`، الشرط بلا `wenn`، `gleichwohl/mithin` |
| 2. Konjunktiv والمسافة | 6–10 | Konjunktiv I للتمنّي، التخفيف الدبلوماسي، النقل المختلط، درجات اليقين، التحفّظ |
| 3. الأسلوب الاسمي | 11–15 | الجملة الاسمية المركّبة، سلاسل Genitiv، حروف نادرة، العودة إلى الفعل، الأسماء مع الأفعال |
| 4. الجمل الموصولة والصفات في النصّ الراقي | 16–20 | الصفة المتعدّدة الأجزاء، `was/weshalb`، `derjenige`، جمل Partizip، الاعتراض |
| 5. الكلمات: دقّة ومعنى | 21–25 | المترادفات، الأزواج الملتبسة، البادئات، الكلمات المتلازمة، التعابير |
| 6. بناء النصّ والجملة | 26–30 | التأكيد، الحذف، الجملة المتشعّبة، الإحالة، الترقيم |
| 7. النبرة والأسلوب | 31–35 | السخرية، التلطيف، لغة الشباب والمهن، Modalpartikeln مجتمعة، النقد بلباقة |
| 8. اللغة العلمية | 36–40 | الأسلوب العلمي، الاقتباس، التعريف، السبب والنتيجة، الأرقام |
| 9. الأدب والثقافة | 41–45 | تحليل النصّ، الشعر، أزمنة السرد، النقد الفنّي، مقارنة الثقافات |
| 10. الألمانية في بلدانها | 46–50 | النمسا وسويسرا، المحكية في المناطق، السياسة، الجامعة، العمل |
| 11. الكتابة والكلام | 51–55 | المقال الحجاجي، دمج المصادر، إدارة النقاش، الكتابة الإبداعية، نقل المعنى |

---

## الوحدة 1: روابط الأسلوب الرفيع

### 1. insofern و inwiefern و insoweit — Insofern, insoweit, inwiefern
`c1-01-insofar-clauses`

**القاعدة**
- `insofern …, als …`: بمعنى محدود: `Das ist insofern wichtig, als es alle betrifft.`
- `inwiefern / inwieweit` في السؤال غير المباشر: `Es ist unklar, inwieweit das stimmt.`
- `soweit` للحدّ من الكلام: `Soweit ich weiß, …`
- الموضوع: النقاش الأكاديمي.

**الكلمات (15):** `insofern` · `inwiefern` · `inwieweit` · `insoweit` · `soweit` · `der Diskurs / die Diskurse` · `die Prämisse / die Prämissen` · `die Kontroverse / die Kontroversen` · `kontrovers` · `plausibel` · `die Plausibilität` · `untermauern` · `entkräften` · `der Trugschluss / die Trugschlüsse` · `differenziert`

### 2. geschweige denn و ganz zu schweigen von — Steigernde Verneinung
`c1-02-let-alone`

**القاعدة**
- بعد نفي أو معنى سلبي: `Er kann kaum gehen, geschweige denn laufen.`
- `ganz zu schweigen von` + Dativ، و`erst recht nicht`.
- الترتيب من الأسهل إلى الأصعب.
- الموضوع: الفقر والعدالة الاجتماعية.

**الكلمات (15):** `geschweige denn` · `ganz zu schweigen von` · `erst recht` · `die Existenzangst / die Existenzängste` · `das Existenzminimum` · `die Teilhabe` · `die Umverteilung` · `der Sozialstaat / die Sozialstaaten` · `die Grundsicherung` · `prekär` · `benachteiligen` · `die Benachteiligung / die Benachteiligungen` · `die Chancengleichheit` · `der Niedriglohn / die Niedriglöhne` · `verelenden`

### 3. es sei denn و außer و nur dass و wobei — Einschränkende Konnektoren
`c1-03-restrictive-connectors`

**القاعدة**
- `außer wenn / außer dass`، و`nur dass`: `Alles war gut, nur dass das Geld fehlte.`
- `wobei` تضيف ملاحظة أو تحفّظاً، والفعل في الآخر في اللغة المكتوبة.
- `allenfalls`، `höchstens`، `zumindest` للتدقيق.
- الموضوع: التشريع وصياغة القوانين.

**الكلمات (15):** `nur dass` · `wobei` · `allenfalls` · `das Gesetzgebungsverfahren / die Gesetzgebungsverfahren` · `der Gesetzentwurf / die Gesetzentwürfe` · `verabschieden` · `die Verordnung / die Verordnungen` · `der Paragraf / die Paragrafen` · `die Rechtslage / die Rechtslagen` · `rechtskräftig` · `der Vorbehalt / die Vorbehalte` · `vorbehaltlich` · `die Ausnahmeregelung / die Ausnahmeregelungen` · `die Gesetzeslücke / die Gesetzeslücken` · `das Grundgesetz`

### 4. الشرط بلا wenn في كل أشكاله — Uneingeleitete Nebensätze
`c1-04-zero-conditional-inversion`

**القاعدة**
- الفعل أوّلاً: `Sollten Sie Fragen haben, rufen Sie an.` · `Hätte ich das gewusst, …`
- `mag … auch` للتنازل: `Mag er auch reich sein, glücklich ist er nicht.`
- `sei es … sei es …`: سواء … أو …
- الموضوع: الأزمات وإدارتها.

**الكلمات (15):** `sei es` · `das Krisenmanagement` · `der Krisenstab / die Krisenstäbe` · `der Ernstfall / die Ernstfälle` · `der Engpass / die Engpässe` · `eskalieren` · `die Eskalation / die Eskalationen` · `deeskalieren` · `eindämmen` · `die Eindämmung` · `sich zuspitzen` · `die Notlage / die Notlagen` · `der Notstand / die Notstände` · `gewappnet` · `die Resilienz`

### 5. روابط نادرة: mithin و indes و gleichwohl — Gehobene Konnektoren
`c1-05-text-connectors`

**القاعدة**
- النتيجة: `mithin, somit, infolgedessen`؛ التعارض: `gleichwohl, indes, nichtsdestotrotz`.
- الإضافة: `überdies, des Weiteren, ferner`.
- مكانها أوّل الجملة أو وسطها، والمستوى رسمي.
- الموضوع: المقال الصحفي والتعليق.

**الكلمات (15):** `mithin` · `indes` · `gleichwohl` · `nichtsdestotrotz` · `infolgedessen` · `überdies` · `des Weiteren` · `ferner` · `somit` · `der Kolumnist / die Kolumnisten` · `die Kolumnistin / die Kolumnistinnen` · `die Glosse / die Glossen` · `das Feuilleton / die Feuilletons` · `der Gastbeitrag / die Gastbeiträge` · `pointiert`

## الوحدة 2: Konjunktiv والمسافة

### 6. Konjunktiv I: التمنّي والتعليمات — Konjunktiv I außerhalb der Redewiedergabe
`c1-06-konjunktiv-one-wish`

**القاعدة**
- تعليمات: `Man nehme drei Eier.`؛ تمنٍّ: `Er lebe hoch!` · `Möge es gelingen!`
- في الرياضيات والعلوم: `Gegeben sei …` · `x sei eine Zahl.`
- تعابير ثابتة: `Gott sei Dank`، `wie dem auch sei`، `es sei erwähnt`.
- الموضوع: الاحتفالات الرسمية والخطب.

**الكلمات (15):** `wie dem auch sei` · `der Trinkspruch / die Trinksprüche` · `die Festrede / die Festreden` · `der Festakt / die Festakte` · `würdigen` · `die Würdigung / die Würdigungen` · `die Laudatio` · `der Laudator / die Laudatoren` · `gebühren` · `das Gedenken` · `die Gedenkfeier / die Gedenkfeiern` · `die Gedenkstätte / die Gedenkstätten` · `pathetisch` · `das Pathos` · `hochleben`

### 7. Konjunktiv II للتخفيف والدبلوماسية — Höfliche Distanz
`c1-07-konjunktiv-two-polite`

**القاعدة**
- التخفيف: `Ich würde meinen, …` · `Das dürfte schwierig werden.` · `Ich hätte da einen Einwand.`
- بعد الانتهاء من شيء: `Das hätten wir geschafft!`
- الأسئلة اللطيفة: `Wäre es denkbar, dass …?`
- الموضوع: الدبلوماسية والعلاقات الدولية.

**الكلمات (15):** `die Diplomatie` · `diplomatisch` · `das Gipfeltreffen / die Gipfeltreffen` · `der Unterhändler / die Unterhändler` · `das Zugeständnis / die Zugeständnisse` · `bilateral` · `die Sanktion / die Sanktionen` · `sanktionieren` · `das Embargo / die Embargos` · `der Waffenstillstand / die Waffenstillstände` · `vermitteln` · `der Vermittler / die Vermittler` · `das Fingerspitzengefühl` · `taktvoll` · `die Souveränität`

### 8. النقل المختلط: اقتباس وتلخيص — Redewiedergabe im Text
`c1-08-reported-speech-mixed`

**القاعدة**
- نمزج بين: اقتباس مباشر، وKonjunktiv I، و`laut`، وفعل النقل المناسب.
- أفعال النقل تحمل موقفاً: `betonen`، `einräumen`، `bestreiten`، `andeuten`.
- لا نخلط رأي الكاتب برأي من ينقل عنه.
- الموضوع: الإعلام والرأي العام.

**الكلمات (15):** `einräumen` · `bestreiten` · `beteuern` · `bekräftigen` · `dementieren` · `das Dementi / die Dementis` · `das Zitat / die Zitate` · `zitieren` · `die Berichterstattung / die Berichterstattungen` · `die Meinungsmache` · `meinungsbildend` · `die Medienlandschaft / die Medienlandschaften` · `der Boulevard / die Boulevards` · `die Schleichwerbung` · `tendenziös`

### 9. فروق دقيقة: will و soll و mag و dürfte — Feinheiten der Modalität
`c1-09-subjective-modality-nuances`

**القاعدة**
- جدول كامل للمعاني الذاتية مع درجات اليقين في الحاضر والماضي.
- بدائل: `angeblich`، `anscheinend` (يبدو صحيحاً)، `scheinbar` (يبدو وليس كذلك).
- `scheinen … zu` و`drohen … zu` و`pflegen … zu`.
- الموضوع: علم الجريمة.

**الكلمات (15):** `anscheinend` · `scheinbar` · `mutmaßlich` · `mutmaßen` · `die Mutmaßung / die Mutmaßungen` · `das Indiz / die Indizien` · `die Kriminalität` · `kriminell` · `die Straftat / die Straftaten` · `der Straftäter / die Straftäter` · `das Delikt / die Delikte` · `die Fahndung / die Fahndungen` · `fahnden` · `der Komplize / die Komplizen` · `die Festnahme / die Festnahmen`

### 10. التحفّظ والتدقيق في الكلام العلمي — Vagheit und Präzision
`c1-10-hedging`

**القاعدة**
- التحفّظ: `tendenziell`، `gewissermaßen`، `unter Umständen`، `es deutet darauf hin, dass …`
- التدقيق: `im engeren Sinne`، `genau genommen`، `sprich`.
- لا نبالغ: جملة واحدة لا تحتاج إلى ثلاثة تحفّظات.
- الموضوع: الطبّ والأخلاق.

**الكلمات (15):** `tendenziell` · `gewissermaßen` · `unter Umständen` · `genau genommen` · `im engeren Sinne` · `die Ethik` · `ethisch` · `die Sterbehilfe` · `die Gentechnik` · `gentechnisch` · `das Erbgut` · `die Stammzelle / die Stammzellen` · `der Tierversuch / die Tierversuche` · `die Patientenverfügung / die Patientenverfügungen` · `die Organspende / die Organspenden`

## الوحدة 3: الأسلوب الاسمي

### 11. الجملة الاسمية المركّبة — Komplexer Nominalstil
`c1-11-nominal-style-complex`

**القاعدة**
- سلاسل من الأسماء: `die Durchführung der Überprüfung der Ergebnisse` → نفكّكها إلى أفعال.
- موضوع الفعل: Genitiv أو `von` أو `durch`: `die Entdeckung Amerikas durch Kolumbus`.
- متى يكون الأسلوب الاسمي ثقيلاً؟ التوازن في النصّ.
- الموضوع: الإدارة العامّة والتنظيم.

**الكلمات (15):** `die Durchführung / die Durchführungen` · `durchführen` · `die Überprüfung / die Überprüfungen` · `die Maßgabe / die Maßgaben` · `maßgeblich` · `die Inanspruchnahme` · `die Bereitstellung / die Bereitstellungen` · `bereitstellen` · `die Beschaffung / die Beschaffungen` · `beschaffen` · `die Abwicklung / die Abwicklungen` · `abwickeln` · `die Rahmenbedingung / die Rahmenbedingungen` · `der Verwaltungsakt / die Verwaltungsakte` · `die Instanz / die Instanzen`

### 12. سلاسل Genitiv والصفات — Attributketten
`c1-12-genitive-attribute-chains`

**القاعدة**
- القراءة من الاسم الرئيسي إلى الخارج: ما على اليسار صفات، وما على اليمين Genitiv أو حرف جر أو جملة موصولة.
- `der von der Regierung im Mai vorgelegte Entwurf eines neuen Gesetzes`
- تقسيم الجملة الطويلة إلى اثنتين أو ثلاث.
- الموضوع: الاقتصاد العالمي.

**الكلمات (15):** `die Globalisierung` · `globalisiert` · `der Welthandel` · `das Schwellenland / die Schwellenländer` · `die Lieferkette / die Lieferketten` · `das Freihandelsabkommen / die Freihandelsabkommen` · `der Absatzmarkt / die Absatzmärkte` · `die Rohstoffknappheit` · `die Auslagerung / die Auslagerungen` · `auslagern` · `der Standortvorteil / die Standortvorteile` · `das Bruttoinlandsprodukt / die Bruttoinlandsprodukte` · `die Konjunktur / die Konjunkturen` · `die Rezession / die Rezessionen` · `die Wettbewerbsfähigkeit`

### 13. حروف نادرة: kraft و seitens و zeit و unbeschadet — Seltene Präpositionen
`c1-13-rare-genitive-prepositions`

**القاعدة**
- مع Genitiv: `kraft (Gesetzes)`، `seitens`، `zeit (seines Lebens)`، `binnen`، `unbeschadet`، `betreffs`.
- مع Dativ: `gemäß` (قبل أو بعد)، `entsprechend`، `samt`، `nebst`.
- لغة القانون والعقود؛ وفي الكلام نستعمل البدائل البسيطة.
- الموضوع: العقود والحقوق.

**الكلمات (15):** `seitens` · `binnen` · `unbeschadet` · `betreffs` · `gemäß` · `samt` · `nebst` · `der Vertragspartner / die Vertragspartner` · `vertraglich` · `die Vereinbarung / die Vereinbarungen` · `verjähren` · `die Verjährung / die Verjährungen` · `der Gläubiger / die Gläubiger` · `der Schuldner / die Schuldner` · `die Vollmacht / die Vollmachten`

### 14. من الاسمي إلى الفعلي — Vom Nominal- zum Verbalstil
`c1-14-verb-or-noun-balance`

**القاعدة**
- تحويل كامل: أداة الربط، والفاعل، والزمن: `Trotz intensiver Suche blieb … → Obwohl man intensiv gesucht hatte, …`
- نختار بحسب القارئ: خبر، شرح لطفل، تقرير.
- `der Umstand / die Tatsache, dass …`
- الموضوع: اللغة الواضحة والبسيطة.

**الكلمات (15):** `die Tatsache / die Tatsachen` · `der Umstand / die Umstände` · `die Verständlichkeit` · `verständlich` · `das Amtsdeutsch` · `verklausuliert` · `die Leichte Sprache` · `barrierefrei` · `die Barrierefreiheit` · `inklusiv` · `die Inklusion` · `die Satzlänge / die Satzlängen` · `veranlassen` · `die Formulierung / die Formulierungen` · `formulieren`

### 15. أسماء مع أفعال (3): معنى الحدث والحالة — Funktionsverbgefüge III
`c1-15-functional-verb-advanced`

**القاعدة**
- نفس الاسم بأفعال مختلفة: `in Gang setzen` (سبب) · `in Gang kommen` (بداية) · `in Gang sein` (حالة).
- `zum Erliegen kommen`، `außer Acht lassen`، `in Abrede stellen`.
- بلا أداة غالباً، ولا نغيّر التعبير.
- الموضوع: الإصلاح والسياسة.

**الكلمات (15):** `in Gang setzen` · `außer Acht lassen` · `in Abrede stellen` · `zum Erliegen kommen` · `unter Beweis stellen` · `auf Ablehnung stoßen` · `in Kauf nehmen` · `Abhilfe schaffen` · `in Erwägung ziehen` · `ins Leben rufen` · `zur Debatte stehen` · `die Reform / die Reformen` · `reformieren` · `der Reformstau / die Reformstaus` · `die Legislaturperiode / die Legislaturperioden`

## الوحدة 4: الجمل الموصولة والصفات في النصّ الراقي

### 16. الصفة الموسّعة المتعدّدة الأجزاء — Mehrfach erweiterte Attribute
`c1-16-multi-part-attributes`

**القاعدة**
- أكثر من صفة موسّعة قبل اسم واحد: `das seit Jahren leer stehende, inzwischen verfallene Haus`.
- الفاصلة بين صفتين متساويتين، وبلا فاصلة إذا كانت الثانية جزءاً من المعنى.
- التحويل إلى جمل موصولة وبالعكس.
- الموضوع: العمارة والتراث.

**الكلمات (15):** `die Architektur / die Architekturen` · `architektonisch` · `das Weltkulturerbe` · `der Denkmalschutz` · `denkmalgeschützt` · `die Fassade / die Fassaden` · `der Baustil / die Baustile` · `das Gewölbe / die Gewölbe` · `die Säule / die Säulen` · `verfallen` · `der Verfall` · `die Restaurierung / die Restaurierungen` · `prunkvoll` · `schlicht` · `das Bauwerk / die Bauwerke`

### 17. الموصول الذي يكمل الجملة: was و weshalb و wodurch — Weiterführende Relativsätze
`c1-17-relative-continuing`

**القاعدة**
- يعود إلى الجملة كلّها: `Er kam nicht, was uns wunderte.` · `…, weshalb wir gingen.`
- `wodurch`، `womit`، `wogegen`، `woraufhin`: المعنى في الكلمة الأولى.
- لا تأتي في أوّل الجملة.
- الموضوع: الاختراعات التي غيّرت العالم.

**الكلمات (15):** `weshalb` · `wodurch` · `woraufhin` · `die Dampfmaschine / die Dampfmaschinen` · `die Industrialisierung` · `der Buchdruck` · `das Patent / die Patente` · `patentieren` · `bahnbrechend` · `der Pionier / die Pioniere` · `die Pionierin / die Pionierinnen` · `der Meinungsumschwung / die Meinungsumschwünge` · `revolutionieren` · `die Revolution / die Revolutionen` · `die Errungenschaft / die Errungenschaften`

### 18. derjenige و derselbe و dergleichen — Demonstrativa der Schriftsprache
`c1-18-rare-relatives`

**القاعدة**
- `derjenige, der …`: الأداة تتصرّف، و`-jenig-` مثل الصفة: `mit demjenigen, der …`
- `derselbe` (نفس الشيء) و`der gleiche` (مثله).
- Genitiv: `dessen`، `deren`، `derer, die …`
- الموضوع: الهوية والانتماء.

**الكلمات (15):** `derjenige` · `dergleichen` · `die Identität / die Identitäten` · `sich identifizieren` · `die Identifikation / die Identifikationen` · `die Zugehörigkeit / die Zugehörigkeiten` · `zugehörig` · `das Selbstbild / die Selbstbilder` · `das Fremdbild / die Fremdbilder` · `verwurzelt` · `entwurzelt` · `das Klischee / die Klischees` · `klischeehaft` · `das Stereotyp / die Stereotype` · `ausgrenzen`

### 19. جمل Partizip: kaum angekommen, … — Partizipialsätze
`c1-19-participial-clauses`

**القاعدة**
- `Kaum angekommen, rief sie an.` · `Von allen geliebt, starb er 1890.`
- الفاعل هو فاعل الجملة الرئيسية نفسه.
- تعابير ثابتة: `genau betrachtet`، `offen gesagt`، `abgesehen von`.
- الموضوع: أدب الرحلات والسيرة.

**الكلمات (15):** `offen gesagt` · `abgesehen von` · `streng genommen` · `das Reisetagebuch / die Reisetagebücher` · `das Fernweh` · `rastlos` · `die Rastlosigkeit` · `umherziehen` · `die Wanderschaft` · `der Weltenbummler / die Weltenbummler` · `die Memoiren (Pl.)` · `das Lebenswerk / die Lebenswerke` · `der Weggefährte / die Weggefährten` · `die Weggefährtin / die Weggefährtinnen` · `schildern`

### 20. البدل والاعتراض: الشرطة والقوسان — Parenthesen und Appositionen
`c1-20-apposition-complex`

**القاعدة**
- الجملة المعترضة: `Er hat – so behauptet er – nichts gewusst.`
- البدل الطويل بنفس الحالة، والأرقام والألقاب.
- الفاصلة، والشرطة، والقوسان: متى نستعمل كلّاً منها؟
- الموضوع: الموسيقى الكلاسيكية.

**الكلمات (15):** `die Komponistin / die Komponistinnen` · `komponieren` · `die Komposition / die Kompositionen` · `die Sinfonie / die Sinfonien` · `der Dirigent / die Dirigenten` · `die Dirigentin / die Dirigentinnen` · `dirigieren` · `die Partitur / die Partituren` · `das Streichquartett / die Streichquartette` · `der Taktstock / die Taktstöcke` · `virtuos` · `der Virtuose / die Virtuosen` · `die Uraufführung / die Uraufführungen` · `der Klangkörper / die Klangkörper` · `das Kammerkonzert / die Kammerkonzerte`

## الوحدة 5: الكلمات: دقّة ومعنى

### 21. مترادفات وفروق دقيقة — Synonyme und Nuancen
`c1-21-synonyms-nuance`

**القاعدة**
- لا مترادف كامل: الفرق في الشدّة أو الأسلوب أو المجال: `sagen / erwidern / entgegnen / murmeln`.
- نختار الكلمة بحسب ما يأتي معها (Kollokation): `einen Fehler begehen`، لا `machen` في النصّ الرسمي.
- القاموس أحاديّ اللغة أداة العمل في C1.
- الموضوع: أفعال الكلام والنظر والمشي.

**الكلمات (15):** `erwidern` · `entgegnen` · `murmeln` · `flüstern` · `das Geflüster` · `stammeln` · `brüllen` · `jammern` · `starren` · `mustern` · `erspähen` · `schlendern` · `schleichen` · `taumeln` · `eilen`

### 22. كلمات متشابهة: das gleiche Wort? — Verwechslungspaare
`c1-22-homonyms-false-friends`

**القاعدة**
- أزواج تلتبس: `effektiv / effizient`، `sensibel / sensitiv`، `scheinbar / anscheinend`، `dasselbe / das Gleiche`.
- كلمة واحدة بأداتين: `der Band / das Band / die Band`، `der Erbe / das Erbe`.
- جمعان بمعنيين: `die Banken / die Bänke`، `die Worte / die Wörter`.
- الموضوع: الإرث والعائلة.

**الكلمات (15):** `die Effizienz` · `effektiv` · `sensibel` · `die Sensibilität` · `vererben` · `die Erbschaft / die Erbschaften` · `der Nachlass / die Nachlässe` · `enterben` · `hinterlassen` · `der Hinterbliebene / die Hinterbliebenen` · `der Vormund / die Vormunde` · `die Vormundschaft / die Vormundschaften` · `die Ahnenforschung` · `die Enterbung / die Enterbungen` · `der Ahne / die Ahnen`

### 23. بادئة واحدة ومعانٍ كثيرة — Präfixe und Bedeutungsnuancen
`c1-23-verb-prefix-nuance`

**القاعدة**
- `auf-`: فتح، إكمال، بداية: `aufessen`، `aufblühen`؛ `ab-`: ابتعاد، نقصان؛ `an-`: بداية قصيرة.
- `hin-` و`her-` بالمعنى المجازي: `herausfinden`، `hinnehmen`.
- `entlang-`, `zurecht-`, `bloß-`: أجزاء أقلّ شيوعاً.
- الموضوع: النموّ الشخصي والتغيّر.

**الكلمات (15):** `aufblühen` · `abstumpfen` · `hinnehmen` · `herausragen` · `herausragend` · `hervorheben` · `hervorrufen` · `heranreifen` · `der Reifeprozess / die Reifeprozesse` · `sich entfalten` · `die Entfaltung / die Entfaltungen` · `die Selbstverwirklichung` · `die Selbstfindung` · `in sich gehen` · `abklingen`

### 24. كلمات تمشي معاً — Feste Wortverbindungen
`c1-24-collocations`

**القاعدة**
- صفة + اسم: `scharfe Kritik`، `blinder Gehorsam`، `eingefleischter Fan`.
- اسم + فعل: `ein Versprechen einlösen`، `Verdacht schöpfen`، `Zweifel hegen`.
- نسجّل الكلمة مع رفيقاتها، لا وحدها.
- الموضوع: الثقة والعلاقات.

**الكلمات (15):** `Verdacht schöpfen` · `Zweifel hegen` · `ein Versprechen einlösen` · `scharfe Kritik` · `blindes Vertrauen` · `eingefleischt` · `das Misstrauen` · `der Vertrauensbruch / die Vertrauensbrüche` · `hintergehen` · `der Verrat` · `verraten` · `der Verräter / die Verräter` · `die Loyalität / die Loyalitäten` · `loyal` · `die Verlässlichkeit`

### 25. أمثال وتعابير متقدّمة — Redewendungen II
`c1-25-idioms-advanced`

**القاعدة**
- صور من المسرح والبحر والحرف: `auf der Strecke bleiben`، `das Ruder herumreißen`.
- التعابير تتغيّر في الصحافة للمزاح: نعرف الأصل أوّلاً.
- لا نكثر منها: تعبير واحد في الفقرة يكفي.
- الموضوع: النجاح والفشل في العمل.

**الكلمات (15):** `auf der Strecke bleiben` · `das Ruder herumreißen` · `den Nagel auf den Kopf treffen` · `Öl ins Feuer gießen` · `mit offenen Karten spielen` · `das Handtuch werfen` · `aus dem Stegreif` · `zwischen den Zeilen lesen` · `den Ton angeben` · `auf Messers Schneide stehen` · `in den sauren Apfel beißen` · `die Kirche im Dorf lassen` · `jemandem reinen Wein einschenken` · `ein Brett vor dem Kopf haben` · `das Zünglein an der Waage sein`

## الوحدة 6: بناء النصّ والجملة

### 26. التقديم والتأكيد — Thema, Rhema und Hervorhebung
`c1-26-word-order-emphasis`

**القاعدة**
- أوّل الجملة للمعلوم أو للتأكيد: `Diesen Fehler mache ich nie wieder.`
- `was … betrifft, …` و`es ist …, der …` لإبراز جزء واحد.
- المهمّ والجديد في آخر وسط الجملة.
- الموضوع: الخطابة والإقناع.

**الكلمات (15):** `die Rhetorik` · `rhetorisch` · `der Redner / die Redner` · `die Rednerin / die Rednerinnen` · `die Redewendung / die Redewendungen` · `die Überzeugungskraft` · `wortgewandt` · `die Wortwahl` · `die Eloquenz` · `mitreißend` · `das Plädoyer / die Plädoyers` · `plädieren` · `der Appell / die Appelle` · `appellieren` · `das Charisma`

### 27. الحذف والاختصار في الجملة — Ellipsen
`c1-27-ellipsis`

**القاعدة**
- نحذف ما تكرّر: `Er trinkt Tee und sie Kaffee.` · `auf- und abladen`.
- العناوين: بلا أداة ولا فعل مساعد: `Minister zurückgetreten`.
- ما لا يمكن حذفه: إذا اختلفت الحالة نكرّر الكلمة.
- الموضوع: الإعلان والعناوين الصحفية.

**الكلمات (15):** `die Überschrift / die Überschriften` · `reißerisch` · `das Schlagwort / die Schlagwörter` · `plakativ` · `der Blickfang / die Blickfänge` · `der Werbetexter / die Werbetexter` · `einprägsam` · `das Wortspiel / die Wortspiele` · `die Anspielung / die Anspielungen` · `anspielen` · `der Aufhänger / die Aufhänger` · `der Untertitel / die Untertitel` · `die Bildunterschrift / die Bildunterschriften` · `aufsehenerregend` · `das Aufsehen`

### 28. الجملة المتشعّبة: كيف نقرؤها ونكتبها — Komplexe Satzgefüge
`c1-28-long-sentences`

**القاعدة**
- نجد الفعل الرئيسي أوّلاً، ثمّ أدوات الربط، ثمّ الجمل الداخلية.
- جملة فرعية داخل أخرى: `…, dass das Buch, das er schrieb, als er krank war, …`
- نكتب مستويين على الأكثر، ونوزّع الباقي.
- الموضوع: الفلسفة.

**الكلمات (15):** `die Philosophie / die Philosophien` · `der Philosoph / die Philosophen` · `die Philosophin / die Philosophinnen` · `philosophisch` · `die Vernunft` · `der Verstand` · `das Bewusstsein` · `das Unterbewusstsein` · `unbewusst` · `die Moral` · `moralisch` · `die Willensfreiheit` · `das Dasein` · `die Wahrheitssuche` · `die Erkenntnistheorie / die Erkenntnistheorien`

### 29. الإحالة داخل النصّ — Verweisformen und Textkohärenz
`c1-29-text-reference`

**القاعدة**
- إحالة إلى الوراء: `dieser, jener, Letzteres, Ersteres, besagter`؛ وإلى الأمام: `Folgendes`.
- `darüber hinaus`، `hierzu`، `demgegenüber`، `dabei`.
- نعوّض الاسم بمرادف أو اسم عامّ: `dieser Vorgang`، `diese Entwicklung`.
- الموضوع: علم الاجتماع.

**الكلمات (15):** `Ersteres` · `Letzteres` · `demgegenüber` · `hierzu` · `darüber hinaus` · `die Soziologie` · `der Soziologe / die Soziologen` · `die Soziologin / die Soziologinnen` · `die soziale Schicht` · `die Mittelschicht / die Mittelschichten` · `die Oberschicht / die Oberschichten` · `der Wertewandel` · `der Individualismus` · `die Individualisierung` · `das Gemeinwohl`

### 30. علامات الترقيم والإملاء — Zeichensetzung und Rechtschreibung
`c1-30-punctuation`

**القاعدة**
- الفاصلة مع المصدر الموسّع: واجبة مع `um/ohne/statt` ومع كلمة تمهيدية.
- `das` أم `dass`، وكلمة أم كلمتان: `kennenlernen`، `zu Hause`، `sodass`.
- الفاصلة المنقوطة، والنقطتان، وعلامات الاقتباس: `„…“`.
- الموضوع: النشر والتحرير.

**الكلمات (15):** `die Rechtschreibung` · `die Zeichensetzung` · `das Komma / die Kommas` · `das Semikolon / die Semikolons` · `der Doppelpunkt / die Doppelpunkte` · `der Gedankenstrich / die Gedankenstriche` · `der Bindestrich / die Bindestriche` · `das Anführungszeichen / die Anführungszeichen` · `die Klammer / die Klammern` · `das Lektorat / die Lektorate` · `lektorieren` · `das Manuskript / die Manuskripte` · `der Tippfehler / die Tippfehler` · `Korrektur lesen` · `der Absatz / die Absätze`

## الوحدة 7: النبرة والأسلوب

### 31. السخرية والتلميح — Ironie und Zwischentöne
`c1-31-irony`

**القاعدة**
- علامات السخرية: المبالغة، والنبرة، و`ja`، و`mal wieder`: `Das hast du ja toll gemacht!`
- التلميح: نقول أقلّ ممّا نعني (Untertreibung): `nicht ganz billig`.
- في النصّ المكتوب نستنتجها من التناقض مع الواقع.
- الموضوع: الكاباريه والفكاهة.

**الكلمات (15):** `die Ironie` · `ironisch` · `der Sarkasmus` · `sarkastisch` · `die Satire / die Satiren` · `satirisch` · `das Kabarett / die Kabaretts` · `der Kabarettist / die Kabarettisten` · `die Kabarettistin / die Kabarettistinnen` · `die Untertreibung / die Untertreibungen` · `die Übertreibung / die Übertreibungen` · `spöttisch` · `der Spott` · `verspotten` · `der Galgenhumor`

### 32. تلطيف الكلام واللغة السياسية — Euphemismen und politische Sprache
`c1-32-euphemisms`

**القاعدة**
- `freisetzen` بدل `entlassen`: الكلمة اللطيفة قد تخفي الحقيقة.
- الكلمات المشحونة (Kampfbegriffe) والكلمات المحايدة.
- نسأل: من يقول؟ ولماذا هذه الكلمة؟
- الموضوع: الدعاية واللغة.

**الكلمات (15):** `der Euphemismus / die Euphemismen` · `beschönigen` · `verharmlosen` · `die Verharmlosung / die Verharmlosungen` · `das Unwort / die Unwörter` · `die Propaganda` · `propagieren` · `der Populismus` · `der Populist / die Populisten` · `populistisch` · `manipulieren` · `die Manipulation / die Manipulationen` · `das Feindbild / die Feindbilder` · `diffamieren` · `die Hetze`

### 33. لغة الشباب ولغة المهن — Jugendsprache und Fachsprache
`c1-33-register-youth-slang`

**القاعدة**
- لغة الشباب تتغيّر بسرعة: نفهمها ولا نستعملها في موقف رسمي.
- لغة المهنة: مصطلح واحد بمعنى واحد؛ والشرح للقارئ العادي.
- الكلمات الإنجليزية في الألمانية: الأداة والجمع والتصريف: `gedownloadet`.
- الموضوع: تغيّر اللغة.

**الكلمات (15):** `der Sprachwandel` · `die Jugendsprache / die Jugendsprachen` · `die Fachsprache / die Fachsprachen` · `der Fachbegriff / die Fachbegriffe` · `der Jargon / die Jargons` · `der Anglizismus / die Anglizismen` · `das Lehnwort / die Lehnwörter` · `das Modewort / die Modewörter` · `die Abkürzung / die Abkürzungen` · `eindeutschen` · `der Sprachpurist / die Sprachpuristen` · `die Sprachpflege` · `der Sprachgebrauch` · `aussterben` · `die Minderheitensprache / die Minderheitensprachen`

### 34. كلمات صغيرة مجتمعة: ja wohl و doch mal — Kombinierte Modalpartikeln
`c1-34-particles-advanced`

**القاعدة**
- تجتمع بترتيب ثابت: `Komm doch mal vorbei!` · `Das ist ja wohl ein Witz!`
- `schon`، `ruhig`، `bloß`، `etwa`: المعنى يتغيّر بحسب نوع الجملة.
- نترجم النبرة، لا الكلمة.
- الموضوع: الصداقة والخلاف في الحياة اليومية.

**الكلمات (15):** `ruhig mal` · `bloß nicht` · `der Zoff` · `sich zanken` · `der Zank` · `nörgeln` · `der Nörgler / die Nörgler` · `schlichten` · `der Schlichter / die Schlichter` · `sticheln` · `der Dickkopf / die Dickköpfe` · `dickköpfig` · `die Sturheit` · `aus der Haut fahren` · `der Sündenbock / die Sündenböcke`

### 35. النقد بلباقة وإدارة الخلاف — Kritik und Konfliktgespräch
`c1-35-politeness-conflict`

**القاعدة**
- رسائل «أنا»: `Ich habe den Eindruck, dass …` بدل `Sie machen immer …`.
- النقد ← الأثر ← الاقتراح؛ والتراجع بلا فقدان ماء الوجه.
- قبول النقد: `Da ist etwas dran.` · `Das nehme ich gern auf.`
- الموضوع: القيادة والعمل الجماعي.

**الكلمات (15):** `die Führungskraft / die Führungskräfte` · `der Führungsstil / die Führungsstile` · `die Mitarbeiterführung` · `delegieren` · `die Hierarchie / die Hierarchien` · `hierarchisch` · `das Mitspracherecht / die Mitspracherechte` · `die Meinungsverschiedenheit / die Meinungsverschiedenheiten` · `die Schlichtung / die Schlichtungen` · `konstruktiv` · `destruktiv` · `die Eigeninitiative` · `das Betriebsklima` · `das Arbeitszeugnis / die Arbeitszeugnisse` · `die Fluktuation / die Fluktuationen`

## الوحدة 8: اللغة العلمية

### 36. أسلوب النصّ العلمي — Wissenschaftlicher Stil
`c1-36-academic-style`

**القاعدة**
- بلا `ich` غالباً: Passiv، و`man`، و`lassen sich`، و`die vorliegende Arbeit zeigt`.
- الأفعال المناسبة: `analysieren`، `darlegen`، `beruhen auf`.
- الأزمنة: المضارع للنتائج العامّة، والماضي لما فعلناه.
- الموضوع: البحث العلمي.

**الكلمات (15):** `die Analyse / die Analysen` · `analysieren` · `darlegen` · `die Darlegung / die Darlegungen` · `beruhen` · `empirisch` · `die Empirie` · `die Methode / die Methoden` · `die Methodik / die Methodiken` · `methodisch` · `die Fragestellung / die Fragestellungen` · `der Forschungsstand` · `die Forschungslücke / die Forschungslücken` · `die Variable / die Variablen` · `die Versuchsperson / die Versuchspersonen`

### 37. الاقتباس والمراجع — Zitieren und Belegen
`c1-37-quoting-sources`

**القاعدة**
- اقتباس حرفي بين `„…“`، وإعادة صياغة مع Konjunktiv I أو `nach Meier (2020)`.
- الاختصارات: `vgl.`، `ebd.`، `et al.`، `zit. n.`
- الفرق بين الاقتباس والسرقة العلمية.
- الموضوع: الأمانة العلمية.

**الكلمات (15):** `das Plagiat / die Plagiate` · `plagiieren` · `das Literaturverzeichnis / die Literaturverzeichnisse` · `das Inhaltsverzeichnis / die Inhaltsverzeichnisse` · `die Quellenangabe / die Quellenangaben` · `das Urheberrecht / die Urheberrechte` · `der Urheber / die Urheber` · `belegen` · `der Beleg / die Belege` · `paraphrasieren` · `die Paraphrase / die Paraphrasen` · `die Primärliteratur` · `die Sekundärliteratur` · `die Fachzeitschrift / die Fachzeitschriften` · `das Gutachten / die Gutachten`

### 38. التعريف والتصنيف — Definieren und Klassifizieren
`c1-38-defining-classifying`

**القاعدة**
- `Unter … versteht man …` · `… wird als … bezeichnet` · `… gilt als …`
- التصنيف: `sich einteilen in`، `umfassen`، `zählen zu`، `gehören zu`.
- التعريف الجيّد: النوع العامّ ثمّ الفرق.
- الموضوع: علم الأحياء.

**الكلمات (15):** `die Definition / die Definitionen` · `definieren` · `klassifizieren` · `die Klassifikation / die Klassifikationen` · `einteilen` · `die Einteilung / die Einteilungen` · `umfassen` · `das Merkmal / die Merkmale` · `der Oberbegriff / die Oberbegriffe` · `die Gattung / die Gattungen` · `die Artenvielfalt` · `das Säugetier / die Säugetiere` · `das Reptil / die Reptilien` · `das Ökosystem / die Ökosysteme` · `die Evolution`

### 39. السبب والنتيجة في النصّ العلمي — Ursache und Wirkung
`c1-39-cause-effect-science`

**القاعدة**
- `… ist auf … zurückzuführen` · `… hat … zur Folge` · `… bedingt …`
- `verursachen`، `auslösen`، `hervorrufen`، `bewirken`: الفاعل هو السبب.
- الارتباط ليس سبباً: `korrelieren` ≠ `verursachen`.
- الموضوع: المناخ والطاقة.

**الكلمات (15):** `verursachen` · `der Verursacher / die Verursacher` · `auslösen` · `der Auslöser / die Auslöser` · `ursächlich` · `die Korrelation / die Korrelationen` · `korrelieren` · `die Wechselwirkung / die Wechselwirkungen` · `der Kipppunkt / die Kipppunkte` · `die Kernkraft` · `das Atomkraftwerk / die Atomkraftwerke` · `der Brennstoff / die Brennstoffe` · `der Energieträger / die Energieträger` · `die Emission / die Emissionen` · `klimaneutral`

### 40. لغة الأرقام الدقيقة — Daten präzise versprachlichen
`c1-40-numbers-data-language`

**القاعدة**
- `rund`، `knapp`، `gut` (أكثر بقليل)، `annähernd`، `schätzungsweise`.
- `ein Drittel der Befragten` + فعل مفرد أو جمع.
- `um das Dreifache`، `dreimal so hoch`، `Prozent` و`Prozentpunkte`.
- الموضوع: الذكاء الاصطناعي والبيانات.

**الكلمات (15):** `annähernd` · `schätzungsweise` · `der Prozentpunkt / die Prozentpunkte` · `das Dreifache` · `die künstliche Intelligenz` · `der Algorithmus / die Algorithmen` · `die Datenmenge / die Datenmengen` · `die Datenbank / die Datenbanken` · `die Datenerhebung / die Datenerhebungen` · `erheben` · `der Mittelwert / die Mittelwerte` · `die Abweichung / die Abweichungen` · `abweichen` · `die Fehlerquote / die Fehlerquoten` · `die Wahrscheinlichkeit / die Wahrscheinlichkeiten`

## الوحدة 9: الأدب والثقافة

### 41. تحليل نصّ أدبي — Literarische Texte deuten
`c1-41-literary-analysis`

**القاعدة**
- من يحكي؟ `Ich-Erzähler`، `auktorialer Erzähler`، `personaler Erzähler`.
- `Der Autor bedient sich einer Metapher, um … zu verdeutlichen.`
- نفرّق بين الكاتب والراوي، وبين الوصف والتأويل.
- الموضوع: الرواية والقصّة القصيرة.

**الكلمات (15):** `der Erzähler / die Erzähler` · `die Erzählperspektive / die Erzählperspektiven` · `die Kurzgeschichte / die Kurzgeschichten` · `der Protagonist / die Protagonisten` · `die Protagonistin / die Protagonistinnen` · `der Gegenspieler / die Gegenspieler` · `die Metapher / die Metaphern` · `metaphorisch` · `das Leitmotiv / die Leitmotive` · `die Symbolik` · `symbolisieren` · `das Symbol / die Symbole` · `verdeutlichen` · `interpretieren` · `die Interpretation / die Interpretationen`

### 42. لغة الشعر — Sprache der Lyrik
`c1-42-poetic-language`

**القاعدة**
- ترتيب كلمات حرّ وGenitiv قبل الاسم: `des Lebens Lauf`.
- الصوت والمعنى: القافية، والإيقاع، والتكرار (`Alliteration`).
- كلمات قديمة: `ward` (wurde)، `gen Süden`، `Antlitz`.
- الموضوع: الشعر والطبيعة.

**الكلمات (15):** `die Lyrik` · `der Lyriker / die Lyriker` · `die Lyrikerin / die Lyrikerinnen` · `lyrisch` · `der Reim / die Reime` · `sich reimen` · `der Vers / die Verse` · `die Strophe / die Strophen` · `das Versmaß / die Versmaße` · `das Antlitz / die Antlitze` · `die Wehmut` · `wehmütig` · `sehnsüchtig` · `die Melancholie` · `melancholisch`

### 43. الأزمنة في السرد: المضارع التاريخي — Erzähltempora
`c1-43-past-tenses-narrative`

**القاعدة**
- المضارع التاريخي يقرّب الحدث: `Plötzlich geht die Tür auf.`
- Plusquamperfekt وPräteritum وPerfekt: الخلفية والحدث والنتيجة.
- الكلام الداخلي (`erlebte Rede`): `Was sollte er nur tun?`
- الموضوع: التاريخ الألماني الحديث.

**الكلمات (15):** `die Wende` · `die Wiedervereinigung` · `der Mauerfall` · `die Teilung / die Teilungen` · `geteilt` · `das Regime / die Regimes` · `die Diktatur / die Diktaturen` · `der Diktator / die Diktatoren` · `der Widerstand / die Widerstände` · `der Zeitgeist` · `die Nachkriegszeit` · `der Kalte Krieg` · `die Siegermacht / die Siegermächte` · `die Besatzungszone / die Besatzungszonen` · `die Aufarbeitung`

### 44. نقد فيلم أو مسرحية — Die Rezension
`c1-44-film-theatre-review`

**القاعدة**
- البناء: معلومات، وملخّص بلا كشف النهاية، وتحليل، وحكم معلّل.
- صفات التقييم بدقّة: `langatmig`، `packend`، `vielschichtig`.
- المدح مع التحفّظ: `Zwar …, doch …` · `So … auch …, so …`
- الموضوع: السينما والمسرح.

**الكلمات (15):** `die Rezension / die Rezensionen` · `rezensieren` · `der Kritiker / die Kritiker` · `die Kritikerin / die Kritikerinnen` · `die Inszenierung / die Inszenierungen` · `inszenieren` · `das Bühnenbild / die Bühnenbilder` · `die Besetzung / die Besetzungen` · `der Regisseur / die Regisseure` · `die Regisseurin / die Regisseurinnen` · `das Drehbuch / die Drehbücher` · `die Verfilmung / die Verfilmungen` · `verfilmen` · `langatmig` · `packend`

### 45. مقارنة الثقافات بلا أحكام — Interkulturelle Kommunikation
`c1-45-culture-comparison`

**القاعدة**
- `In … ist es üblich, …` · `Im Unterschied dazu …` · `Das lässt sich nicht verallgemeinern.`
- التعميم خطر: `tendenziell`، `viele`، `meiner Erfahrung nach`.
- المباشرة وغير المباشرة في الكلام: ماذا يعني الصمت؟
- الموضوع: سوء الفهم بين الثقافات.

**الكلمات (15):** `verallgemeinern` · `die Verallgemeinerung / die Verallgemeinerungen` · `interkulturell` · `der Kulturschock / die Kulturschocks` · `üblich` · `unüblich` · `die Gepflogenheit / die Gepflogenheiten` · `befremden` · `gastfreundlich` · `der Perspektivwechsel / die Perspektivwechsel` · `die Direktheit` · `unmissverständlich` · `anpassungsfähig` · `die Offenheit` · `weltoffen`

## الوحدة 10: الألمانية في بلدانها

### 46. ألمانية النمسا وسويسرا — Standardvarietäten: Österreich und Schweiz
`c1-46-austrian-swiss-german`

**القاعدة**
- كلمات: `Jänner`، `Erdäpfel`، `Velo`، `parkieren`؛ وكلّها فصيحة في بلدها.
- `ist gesessen` في الجنوب، ولا `ß` في سويسرا: `Strasse`.
- الأداة قد تختلف: `das E-Mail` في النمسا.
- الموضوع: الحياة في فيينا وزيورخ.

**الكلمات (15):** `der Jänner` · `der Erdapfel / die Erdäpfel` · `der Paradeiser / die Paradeiser` · `die Marille / die Marillen` · `das Schlagobers` · `der Topfen` · `das Velo / die Velos` · `das Trottoir / die Trottoirs` · `parkieren` · `grillieren` · `der Kanton / die Kantone` · `das Morgenessen / die Morgenessen` · `die Matura` · `das Spital / die Spitäler` · `heuer`

### 47. الألمانية المحكية في المناطق — Regionale Umgangssprache
`c1-47-regional-spoken`

**القاعدة**
- اختصارات الكلام: `haste`، `'nen`، `gibt's`، `weil` + جملة رئيسية في الكلام.
- `tun` والملكية بـDativ (`dem Peter sein Auto`): نفهمها ولا نكتبها.
- التحيات: `Moin`، `Grüß Gott`، `Grüezi`.
- الموضوع: المناطق والأطباق المحلّية.

**الكلمات (15):** `Moin` · `der Plausch / die Pläusche` · `schnacken` · `schwätzen` · `der Kiez / die Kieze` · `der Schrebergarten / die Schrebergärten` · `die Eigenart / die Eigenarten` · `eigenartig` · `bodenständig` · `die Bodenständigkeit` · `heimatverbunden` · `der Stammtisch / die Stammtische` · `urig` · `das Wirtshaus / die Wirtshäuser` · `deftig`

### 48. النظام السياسي في البلدان الثلاثة — Politische Systeme
`c1-48-political-system`

**القاعدة**
- أسماء المؤسّسات: الأداة والاختصار: `der Bundestag`، `der Nationalrat`.
- Passiv وNominalstil في النصوص الدستورية: `wird auf vier Jahre gewählt`.
- نقارن بلا حكم.
- الموضوع: الانتخابات والبرلمان.

**الكلمات (15):** `der Bundestag` · `der Bundesrat` · `der Nationalrat` · `der Bundeskanzler / die Bundeskanzler` · `die Bundeskanzlerin / die Bundeskanzlerinnen` · `der Bundespräsident / die Bundespräsidenten` · `die Gewaltenteilung` · `der Föderalismus` · `föderal` · `der Abgeordnete / die Abgeordneten` · `die Fraktion / die Fraktionen` · `der Volksentscheid / die Volksentscheide` · `die Wahlbeteiligung / die Wahlbeteiligungen` · `der Wahlkampf / die Wahlkämpfe` · `der Wähler / die Wähler`

### 49. الجامعة والبحث في البلدان الناطقة بالألمانية — Hochschule und Forschung
`c1-49-education-science-system`

**القاعدة**
- أسماء مركّبة طويلة: `Hochschulzugangsberechtigung`.
- الرسالة إلى أستاذ: المخاطبة، والطلب، والختام.
- عرض المسار الدراسي بأسلوب اسمي.
- الموضوع: الدراسة والمنح.

**الكلمات (15):** `der Stipendiat / die Stipendiaten` · `die Stipendiatin / die Stipendiatinnen` · `die Anwesenheitspflicht` · `die Dozentin / die Dozentinnen` · `der Numerus clausus` · `die Mensa / die Mensen` · `die Habilitation / die Habilitationen` · `der Auslandsaufenthalt / die Auslandsaufenthalte` · `die Drittmittel (Pl.)` · `das Auswahlverfahren / die Auswahlverfahren` · `die Exzellenz` · `die Sprechzeit / die Sprechzeiten` · `die Hochschulreife` · `das Auslandssemester / die Auslandssemester` · `die Kommilitonin / die Kommilitoninnen`

### 50. ثقافة العمل والنجاح المهني — Arbeitswelt der Zukunft
`c1-50-work-culture`

**القاعدة**
- مراسلات الشركات: `bezugnehmend auf`، `wie besprochen`، `zeitnah`.
- المحضر (Protokoll): مضارع، وPassiv، ونتائج بجمل قصيرة.
- التفاوض: العرض، والشرط، والحلّ الوسط.
- الموضوع: مستقبل العمل.

**الكلمات (15):** `zeitnah` · `bezugnehmend auf` · `protokollieren` · `der Protokollant / die Protokollanten` · `die Vier-Tage-Woche / die Vier-Tage-Wochen` · `die Arbeitsverdichtung` · `die Selbstausbeutung` · `der Freiberufler / die Freiberufler` · `freiberuflich` · `die Selbstständigkeit` · `der Strukturwandel` · `die Zukunftsfähigkeit` · `zukunftsfähig` · `die Digitalisierung` · `digitalisieren`

## الوحدة 11: الكتابة والكلام في مستوى C1

### 51. المقال الحجاجي المتقدّم — Der argumentative Aufsatz
`c1-51-argumentative-text`

**القاعدة**
- الأطروحة، ثمّ الحجج، ثمّ ردّ على حجّة الخصم، ثمّ موقف مفصّل.
- الانتقال: `Dem ist entgegenzuhalten, dass …` · `Nicht zuletzt …` · `Es liegt nahe, …`
- نتجنّب `ich finde` المتكرّرة.
- الموضوع: الحرية والأمن.

**الكلمات (15):** `entgegenhalten` · `naheliegend` · `nicht zuletzt` · `die Überwachung / die Überwachungen` · `überwachen` · `die Überwachungskamera / die Überwachungskameras` · `der Terrorismus` · `der Terrorist / die Terroristen` · `die Bürgerrechte (Pl.)` · `die Abwägung / die Abwägungen` · `das Spannungsfeld / die Spannungsfelder` · `die Verhältnismäßigkeit` · `verhältnismäßig` · `unverhältnismäßig` · `freiheitlich`

### 52. تلخيص أكثر من مصدر — Quellen zusammenführen
`c1-52-summarizing-multiple-sources`

**القاعدة**
- نقارن المصادر: `Während A …, vertritt B die Auffassung, …`
- ما اتّفقا عليه، وما اختلفا فيه، وما لا نعرفه.
- نصّ واحد بأسلوب واحد، لا ملخّصان متجاوران.
- الموضوع: الصحّة العامّة.

**الكلمات (15):** `die Auffassung / die Auffassungen` · `übereinstimmen` · `die Übereinstimmung / die Übereinstimmungen` · `die Diskrepanz / die Diskrepanzen` · `das Gesundheitswesen` · `die Impfpflicht` · `die Pandemie / die Pandemien` · `die Epidemie / die Epidemien` · `der Erreger / die Erreger` · `ansteckend` · `die Ansteckung / die Ansteckungen` · `die Immunität` · `immun` · `die Quarantäne / die Quarantänen` · `die Volkskrankheit / die Volkskrankheiten`

### 53. النقاش الحرّ والمقاطعة اللطيفة — Diskussion moderieren
`c1-53-free-speech-discussion`

**القاعدة**
- إدارة النقاش: إعطاء الكلمة، والتلخيص، والعودة إلى الموضوع: `Um auf … zurückzukommen, …`
- المقاطعة بلباقة: `Wenn ich da kurz einhaken darf, …`
- كسب الوقت: `Das ist eine berechtigte Frage.`
- الموضوع: النقاش التلفزيوني.

**الكلمات (15):** `einhaken` · `zurückkommen auf` · `der Moderator / die Moderatoren` · `die Moderatorin / die Moderatorinnen` · `moderieren` · `die Moderation / die Moderationen` · `die Talkshow / die Talkshows` · `die Wortmeldung / die Wortmeldungen` · `jemandem ins Wort fallen` · `abschweifen` · `die Abschweifung / die Abschweifungen` · `ausweichen` · `ausweichend` · `schlagfertig` · `die Schlagfertigkeit`

### 54. الكتابة الإبداعية — Kreatives Schreiben
`c1-54-creative-writing`

**القاعدة**
- نُري ولا نقول: `Ihre Hände zitterten` بدل `Sie hatte Angst`.
- الحوار مع أفعال متنوّعة، والوصف بالحواسّ الخمس.
- تنويع بداية الجمل وطولها.
- الموضوع: الحواسّ والأماكن.

**الكلمات (15):** `die Sinneswahrnehmung / die Sinneswahrnehmungen` · `wahrnehmen` · `die Wahrnehmung / die Wahrnehmungen` · `modrig` · `stickig` · `grell` · `schummrig` · `samtig` · `rau` · `das Rascheln` · `knistern` · `knarren` · `der Duft / die Düfte` · `duften` · `der Gestank`

### 55. نقل المعنى بين لغتين — Sprachmittlung
`c1-55-mediation-translation`

**القاعدة**
- ننقل القصد لا الكلمات: ماذا يحتاج السامع أن يعرف؟
- شرح ما لا مقابل له: `Das ist eine Art …`، `vergleichbar mit …`.
- المصيدات بين العربية والألمانية: ترتيب الجملة، والزمن، والمجاز.
- الموضوع: الترجمة والتوسّط في الحياة اليومية.

**الكلمات (15):** `die Sprachmittlung` · `sinnentsprechend` · `das Äquivalent / die Äquivalente` · `unübersetzbar` · `die Übertragung / die Übertragungen` · `übertragen` · `der Ausgangstext / die Ausgangstexte` · `der Zieltext / die Zieltexte` · `der Muttersprachler / die Muttersprachler` · `zweisprachig` · `die Zweisprachigkeit` · `das Sprachgefühl` · `simultan` · `der Simultandolmetscher / die Simultandolmetscher` · `die Verständigung`

## بعد C1

C1 هو آخر مستوى في التطبيق. بعد النجاح فيه تبقى المراجعة اليومية بالبطاقات، ونصوص القراءة، والامتحانات التدريبية.

## نقاط مفتوحة للمراجعة

1. **هيكل الامتحانات:** نفس سؤال B2 (110 أسئلة، أم سؤال واحد لكل درس). الأفضل قرار واحد للمستويين.
2. **كلمات النمسا وسويسرا** (الدرس 46): `der Jänner`، `das Velo` … للفهم. هل تُسأل في الامتحان الشامل مثل غيرها؟ النطق الآلي (`de-DE`) لا يعطي نبرتها المحلّية.
3. **التعابير الثابتة** (الدرسان 24 و25، وأجزاء من 15): تُحسب كل عبارة كلمة واحدة. في تمرين الكتابة تكون طويلة: المقترح أن تُسأل بالمعنى والفراغ فقط.
4. **الدروس بلا قاعدة جديدة** (21–25 و41–55): تمارينها على الأسلوب والاختيار. تحتاج إلى مراجعة متحدّث أصلي، لأنّ «الأنسب» أصعب إثباتاً من «الصحيح».
5. **المواضيع الحسّاسة** (التاريخ، الأخلاق الطبّية، الإرهاب، السياسة): الأمثلة محايدة، والأسماء والأحزاب خيالية، والوقائع التاريخية عامّة ومؤكّدة.
6. **الكتابة والكلام:** دروس الوحدة 11 تحضّر لهما، لكنّ التصحيح يحتاج إلى قسمي Writing وSpeaking (لم يُبنيا بعد).
