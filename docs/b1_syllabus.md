# برنامج مستوى B1 — متوسّط

> الدراسة والعمل والمجتمع: السرد، وشرح الأسباب، وإبداء الرأي.

يبني هذا المستوى على A2: Dativ وحروف الجر، وPerfekt، وPräteritum للأفعال المساعدة، والمقارنة، ونهايات الصفة، و`weil/dass/wenn/ob`، والأفعال المنعكسة، و`sollte/würde/könnte`، و`zu` + المصدر، والجملة الموصولة، و`lassen`، و`als/wenn`، وFutur I، و805 كلمات.

> **مسوّدة للمراجعة.** القوائم هنا خطّة، وليست محتوى نهائياً: يراجعها الشريك قبل كتابة الدروس. النقاط المفتوحة في آخر الوثيقة.

## الأرقام

- **45 درساً** و**810 كلمات جديدة** (18 كلمة في كل درس، والهدف `LevelDefinition.wordTarget` = 800). لا تتكرّر كلمة بين درسين، ولا كلمة من كلمات A0 الـ300 وA1 الـ805 وA2 الـ805 (تحقّقنا من القائمة آلياً).
- **هدف المدة:** 12 أسبوعاً (`LevelDefinition.targetWeeks`)، بدرسين جديدين في اليوم على الأكثر.
- **المعرّفات:** `b1-01-past-regular` … `b1-45-sentence-structure`، وتُجمع في `B1Lesson` (`lib/data/exams/b1_lesson_ids.dart`) كما في A1 وA2.
- **في آخر المستوى 10 امتحانات شاملة** (`b1-level-exam`، ثم `b1-level-exam-2` … `b1-level-exam-10`). المقترح: سؤالان من كل درس (90 سؤالاً): Grammatik & Wortschatz (40 سؤالاً، 26 دقيقة و40 ثانية)، وLesen (25 سؤالاً، 16 دقيقة و40 ثانية)، وHören (25 سؤالاً، والوقت من طول التسجيلات). الوقت بنفس القاعدة: 8 دقائق لكل 12 سؤالاً. وتغطّي العشرة معاً الكلمات الـ810.

## بنية كل درس (كما في A0 وA1 وA2)

1. **القواعد:** شرح وأمثلة، ثم 5 تمارين متنوّعة مع تفسير بعد كل إجابة، ثم اختبار من 5 أسئلة بلا تفسير. النجاح بـ80%.
2. **المفردات:** كلمات الدرس الـ18 بالأداة والجمع والمعنى والمثال والصوت، ثم تمارين مع التفسير، ثم اختبار مفردات. النجاح بـ70%.
3. **المحاولات:** 3 محاولات لكل اختبار، مع تمارين دعم بين المحاولات.
4. **تمارين الدعم:** 15 تمريناً في كل درس، مربوطة بنقاط القاعدة.

**ما الجديد في B1:**
- **Präteritum لكل الأفعال** مسموح من الدرس 1 (كان مؤجَّلاً في A2). في الأمثلة: Präteritum في السرد المكتوب، وPerfekt في الكلام.
- **الجمل أطول:** المثال جملة رئيسية وجملة فرعية غالباً، ونصوص القراءة رسائل ومقالات قصيرة.
- **كلمات مركّبة من كلمتين** (`eine Rolle spielen`، `sowohl … als auch`) تُكتب كوحدة واحدة، لأنّ معناها لا يُفهم من أجزائها.

**صيغة الكلمات:** الاسم مع أداته وجمعه (`der Turm / die Türme`). إذا لم يكن له جمع شائع نكتبه وحده (`die Jugend`). وإذا جاء بصيغة الجمع فقط نكتب بعده `(Pl.)`. الفعل المنعكس يُكتب مع `sich`. الصفة المستعملة اسماً تُكتب بالمذكّر (`der Angestellte / die Angestellten`)، ويُذكر المؤنّث في الشرح.

| الوحدة | الدروس | المحور |
|---|---|---|
| 1. الماضي | 1–5 | Präteritum لكل الأفعال، Plusquamperfekt، `nachdem/bevor/seitdem/bis` |
| 2. حالة Genitiv | 6–10 | الأدوات، حروف الجر، n-Deklination، نهايات الصفة في كل الحالات، `von` + Dativ |
| 3. المبني للمجهول | 11–15 | Passiv في المضارع والماضي ومع الأفعال المساعدة، Zustandspassiv، وصف العمليات |
| 4. الروابط | 16–21 | `obwohl`، `damit` و`um … zu`، `ohne/statt … zu`، `sodass` و`indem`، الروابط الثنائية، `je … desto` |
| 5. الأفعال والصفات مع حروف الجر | 22–26 | حروف الجر الثابتة، `darauf/worauf`، الأسماء مع الأفعال |
| 6. الجملة الموصولة والصفة | 27–31 | الموصول في Dativ ومع حروف الجر وGenitiv، `wo/was`، Partizip كصفة |
| 7. Konjunktiv II | 32–36 | الأمنيات، الشرط غير الواقعي، الماضي، النصيحة، الافتراض |
| 8. بناء الكلمات | 37–41 | المصدر مع `zu` وبدونها، بناء الأسماء والصفات، المركّبات، الصفة كاسم |
| 9. النقاش والكتابة | 42–45 | الحجّة، الكلام المنقول، روابط النص، ترتيب الجملة الطويلة |

---

## الوحدة 1: الماضي

### 1. Präteritum: الأفعال المنتظمة — Präteritum: regelmäßige Verben
`b1-01-past-regular`

**القاعدة**
- الجذر + `-te` + النهاية: `ich machte, du machtest, er machte, wir machten, ihr machtet, sie machten`.
- بعد `-d/-t` وبعض الحروف نزيد `e`: `arbeitete`، `redete`، `öffnete`.
- Präteritum للسرد المكتوب (القصص، السيرة، الأخبار)، وPerfekt في الكلام اليومي: `Als Kind spielte ich jeden Tag draußen.`
- الموضوع: الطفولة والتربية.

**الكلمات (18):** `die Kindheitserinnerung / die Kindheitserinnerungen` · `die Pubertät` · `das Elternhaus / die Elternhäuser` · `behüten` · `ungezogen` · `bestrafen` · `loben` · `das Lob` · `der Streich / die Streiche` · `heimlich` · `die Schaukel / die Schaukeln` · `prägen` · `ehemalig` · `der Spielkamerad / die Spielkameraden` · `toben` · `gehorchen` · `verwöhnen` · `die Puppenstube / die Puppenstuben`

### 2. Präteritum: الأفعال غير المنتظمة — Präteritum: unregelmäßige Verben
`b1-02-past-irregular`

**القاعدة**
- يتغيّر الجذر، ولا نهاية مع `ich` و`er/sie/es`: `gehen → ging`، `kommen → kam`، `sehen → sah`، `finden → fand`، `sprechen → sprach`.
- مع `du/wir/ihr/sie`: `du gingst, wir gingen, ihr gingt, sie gingen`.
- نتعلّم الأفعال بأشكالها الثلاثة: `fliegen – flog – ist geflogen`.
- الموضوع: الحكايات الشعبية (`Es war einmal …`).

**الكلمات (18):** `das Märchen / die Märchen` · `der König / die Könige` · `die Königin / die Königinnen` · `der Prinz / die Prinzen` · `die Prinzessin / die Prinzessinnen` · `die Hexe / die Hexen` · `der Zauberer / die Zauberer` · `zaubern` · `der Riese / die Riesen` · `der Zwerg / die Zwerge` · `die Fee / die Feen` · `der Drache / die Drachen` · `sich verwandeln` · `der Fluch / die Flüche` · `die Belohnung / die Belohnungen` · `befreien` · `fliehen` · `der Held / die Helden`

### 3. Präteritum: الأفعال المختلطة والمنفصلة — Präteritum: Mischverben und trennbare Verben
`b1-03-past-mixed`

**القاعدة**
- الأفعال المختلطة: يتغيّر الجذر مع `-te`: `denken → dachte`، `bringen → brachte`، `kennen → kannte`، `wissen → wusste`.
- الأفعال المنفصلة: البادئة في آخر الجملة: `Er stand früh auf.` · `Sie kam 1990 in Berlin an.`
- في الجملة الفرعية تلتصق: `…, als sie in Berlin ankam.`
- الموضوع: سيرة شخصيات (خيالية) من العلم والفن.

**الكلمات (18):** `die Biografie / die Biografien` · `der Tod` · `die Erfindung / die Erfindungen` · `erfinden` · `der Erfinder / die Erfinder` · `das Jahrhundert / die Jahrhunderte` · `das Jahrzehnt / die Jahrzehnte` · `die Epoche / die Epochen` · `veröffentlichen` · `die Auszeichnung / die Auszeichnungen` · `der Forscher / die Forscher` · `die Forscherin / die Forscherinnen` · `entdecken` · `die Entdeckung / die Entdeckungen` · `der Durchbruch / die Durchbrüche` · `das Talent / die Talente` · `genial` · `die Leistung / die Leistungen`

### 4. Plusquamperfekt — Plusquamperfekt
`b1-04-past-perfect`

**القاعدة**
- `hatte/war` في Präteritum + Partizip II: `Ich hatte schon gegessen.` · `Der Zug war schon abgefahren.`
- لحدث وقع **قبل** حدث آخر في الماضي: `Als ich ankam, war der Film schon zu Ende gegangen.`
- `sein` أو `haben` بنفس قاعدة Perfekt.
- الموضوع: الحوادث الصغيرة وسوء الحظ.

**الكلمات (18):** `das Missgeschick / die Missgeschicke` · `stolpern` · `ausrutschen` · `der Augenzeuge / die Augenzeugen` · `die Zeugin / die Zeuginnen` · `der Sachschaden / die Sachschäden` · `die Ursache / die Ursachen` · `die Schuld` · `bremsen` · `zusammenstoßen` · `der Zusammenstoß / die Zusammenstöße` · `rechtzeitig` · `der Sturz / die Stürze` · `abschleppen` · `der Kratzer / die Kratzer` · `die Beule / die Beulen` · `verschütten` · `zerbrechen`

### 5. جمل الزمن: nachdem و bevor و seitdem و bis — Temporalsätze
`b1-05-time-clauses`

**القاعدة**
- `nachdem` (بعد أن) + Plusquamperfekt إذا كانت الجملة الرئيسية في الماضي: `Nachdem ich angekommen war, rief ich meine Eltern an.`
- `bevor` (قبل أن): `Bevor ich nach Deutschland kam, lernte ich zwei Jahre Deutsch.`
- `seitdem` (منذ أن)، و`bis` (حتى): `Seitdem ich hier wohne, fahre ich Rad.` · `Warte, bis ich zurück bin.`
- الفعل في آخر الجملة الفرعية.
- الموضوع: الوصول إلى بلد جديد والاستقرار فيه.

**الكلمات (18):** `nachdem` · `seitdem` · `sich einleben` · `bevor` · `befremdlich` · `sich anpassen` · `sich zurechtfinden` · `die Umstellung / die Umstellungen` · `vertraut` · `ungewohnt` · `allmählich` · `zunächst` · `die Einreise / die Einreisen` · `die Anpassung / die Anpassungen` · `mittlerweile` · `die Sehnsucht / die Sehnsüchte` · `anfangs` · `sich gewöhnen`

---

## الوحدة 2: حالة Genitiv

### 6. Genitiv: الأدوات والأسماء — Genitiv: Artikel und Nomen
`b1-06-genitive`

**القاعدة**
- Genitiv للملكية والانتماء (`Wessen?`): `das Auto des Vaters` · `die Tasche der Lehrerin`.
- الأدوات: `der/das → des` + `-(e)s` في آخر الاسم، `die → der`، الجمع `der`: `des Kindes`، `der Kinder`.
- غير المعرّفة والملكية: `eines/einer`، `meines/meiner`.
- الأسماء العلم: `Annas Bruder`.
- الموضوع: تاريخ العائلة والإرث.

**الكلمات (18):** `wessen` · `der Vorfahre / die Vorfahren` · `der Nachkomme / die Nachkommen` · `das Erbe` · `erben` · `der Urgroßvater / die Urgroßväter` · `die Urgroßmutter / die Urgroßmütter` · `der Stammbaum / die Stammbäume` · `das Testament / die Testamente` · `der Besitz` · `besitzen` · `der Besitzer / die Besitzer` · `die Witwe / die Witwen` · `der Witwer / die Witwer` · `verwandt` · `das Familienfoto / die Familienfotos` · `das Erbstück / die Erbstücke` · `die Abstammung`

### 7. حروف الجر مع Genitiv — Präpositionen mit Genitiv
`b1-07-genitive-prepositions`

**القاعدة**
- `wegen` (بسبب)، `trotz` (رغم)، `während` (أثناء)، `statt` (بدل)، `innerhalb/außerhalb` (داخل/خارج)، `aufgrund`.
- `Wegen des Streiks fällt der Zug aus.` · `Trotz des Regens fahren wir.`
- في الكلام يُسمع أحياناً Dativ (`wegen dem Regen`)، لكن الكتابة بـ Genitiv.
- الموضوع: الإعلانات عن الاضطرابات في المواصلات.

**الكلمات (18):** `wegen` · `trotz` · `während` · `statt` · `innerhalb` · `außerhalb` · `aufgrund` · `der Ausfall / die Ausfälle` · `die Verzögerung / die Verzögerungen` · `das Unwetter / die Unwetter` · `der Schneefall / die Schneefälle` · `der Lokführer / die Lokführer` · `die Weiterfahrt` · `das Glatteis` · `die Signalstörung / die Signalstörungen` · `der Ersatzbus / die Ersatzbusse` · `die Sperrung / die Sperrungen` · `voraussichtlich`

### 8. n-Deklination — n-Deklination
`b1-08-n-declension`

**القاعدة**
- أسماء مذكّرة تأخذ `-(e)n` في كل الحالات ما عدا Nominativ: `der Kollege → den/dem/des Kollegen`.
- غالباً: أسماء الأشخاص والحيوانات المنتهية بـ`-e`، و`-ist`، و`-ent`، و`-ant`، و`-at`: `der Journalist → den Journalisten`.
- استثناءات: `der Name → des Namens`، `der Gedanke → des Gedankens`، `der Herr → den Herrn`.
- الموضوع: مقابلة صحفية مع شخصيات معروفة.

**الكلمات (18):** `der Diplomat / die Diplomaten` · `die Diplomatin / die Diplomatinnen` · `der Präsident / die Präsidenten` · `die Präsidentin / die Präsidentinnen` · `der Kandidat / die Kandidaten` · `die Kandidatin / die Kandidatinnen` · `der Experte / die Experten` · `die Expertin / die Expertinnen` · `der Psychologe / die Psychologen` · `die Psychologin / die Psychologinnen` · `der Architekt / die Architekten` · `die Architektin / die Architektinnen` · `der Soldat / die Soldaten` · `der Komponist / die Komponisten` · `der Gedanke / die Gedanken` · `der Glaube` · `der Bauer / die Bauern` · `der Löwe / die Löwen`

### 9. نهايات الصفة في كل الحالات — Adjektivdeklination: alle Kasus
`b1-09-adjective-endings`

**القاعدة**
- مراجعة الجداول الثلاثة (بعد `der`، وبعد `ein`، وبلا أداة) مع Genitiv: `des netten Kollegen`، `eines netten Kollegen`.
- قاعدة الحفظ: بعد `der/die/das` غالباً `-e` أو `-en`؛ وبعد `ein` بلا نهاية تأخذ الصفة إشارة الجنس: `ein ehrlicher Mann`، `ein kleines Kind`.
- صفتان متتاليتان بنفس النهاية: `ein großer, geduldiger Lehrer`.
- الموضوع: الشخصية والطباع.

**الكلمات (18):** `ehrgeizig` · `zurückhaltend` · `tapfer` · `feige` · `eitel` · `misstrauisch` · `gesellig` · `warmherzig` · `chaotisch` · `humorvoll` · `aufmerksam` · `empfindlich` · `gelassen` · `der Wesenszug / die Wesenszüge` · `nachtragend` · `bescheiden` · `stur` · `launisch`

### 10. Genitiv أو von + Dativ — Genitiv oder von + Dativ
`b1-10-genitive-or-von`

**القاعدة**
- في الكلام: `von` + Dativ بدل Genitiv: `das Zentrum von der Stadt` ← `das Zentrum der Stadt` (مكتوب).
- `von` إلزامية بلا أداة: `die Geschichte von Berlin`، `der Preis von zwei Karten`.
- سلسلة Genitiv: `der Turm der Kirche des Dorfes` (مكتوب، والأفضل تقصيرها).
- الموضوع: معالم المدينة وتاريخها.

**الكلمات (18):** `das Denkmal / die Denkmäler` · `die Mauer / die Mauern` · `der Turm / die Türme` · `der Dom / die Dome` · `die Burg / die Burgen` · `die Kuppel / die Kuppeln` · `die Ruine / die Ruinen` · `das Gebäude / die Gebäude` · `der Stadtrundgang / die Stadtrundgänge` · `historisch` · `das Mittelalter` · `das Wahrzeichen / die Wahrzeichen` · `die Einwohnerzahl / die Einwohnerzahlen` · `zerstören` · `der Wiederaufbau` · `der Brunnen / die Brunnen` · `die Gedenktafel / die Gedenktafeln` · `restaurieren`

---

## الوحدة 3: المبني للمجهول

### 11. Passiv في المضارع — Passiv Präsens
`b1-11-passive-present`

**القاعدة**
- `werden` + Partizip II في الآخر: `Das Brot wird jeden Morgen gebacken.`
- التركيز على الفعل لا على الفاعل. والفاعل (إن ذُكر) بـ`von` + Dativ: `Die Autos werden von Robotern lackiert.`
- مفعول Akkusativ في الجملة النشطة يصير Nominativ: `Man baut das Haus.` ← `Das Haus wird gebaut.`
- الموضوع: الإنتاج في المصنع.

**الكلمات (18):** `herstellen` · `die Herstellung` · `produzieren` · `das Produkt / die Produkte` · `die Ware / die Waren` · `verpacken` · `transportieren` · `der Rohstoff / die Rohstoffe` · `die Massenproduktion` · `das Lager / die Lager` · `der Hersteller / die Hersteller` · `verarbeiten` · `die Produktion / die Produktionen` · `das Fließband / die Fließbänder` · `lackieren` · `der Roboter / die Roboter` · `die Fertigung` · `exportieren`

### 12. Passiv في الماضي — Passiv Präteritum und Perfekt
`b1-12-passive-past`

**القاعدة**
- Präteritum: `wurde` + Partizip II: `Der Dieb wurde gestern festgenommen.`
- Perfekt: `ist` + Partizip II + `worden`: `Das Fenster ist eingeschlagen worden.`
- في الأخبار المكتوبة Präteritum، وفي الكلام Perfekt.
- الموضوع: أخبار الحوادث والشرطة.

**الكلمات (18):** `die Meldung / die Meldungen` · `die Reportage / die Reportagen` · `berichten` · `verhaften` · `der Täter / die Täter` · `das Opfer / die Opfer` · `der Einbruch / die Einbrüche` · `einbrechen` · `der Einbrecher / die Einbrecher` · `die Ermittlung / die Ermittlungen` · `ermitteln` · `festnehmen` · `das Gericht / die Gerichte` · `verurteilen` · `die Haftstrafe / die Haftstrafen` · `der Überfall / die Überfälle` · `der Diebstahl / die Diebstähle` · `das Gefängnis / die Gefängnisse`

### 13. Passiv مع الأفعال المساعدة — Passiv mit Modalverben
`b1-13-passive-modal`

**القاعدة**
- الفعل المساعد + Partizip II + `werden` في الآخر: `Der Müll muss getrennt werden.` · `Hier darf nicht geraucht werden.`
- في الماضي: `Das Formular musste bis Montag abgegeben werden.`
- في الجملة الفرعية: `…, dass der Antrag unterschrieben werden muss.`
- الموضوع: القوانين واللوائح.

**الكلمات (18):** `die Vorschrift / die Vorschriften` · `das Rauchverbot / die Rauchverbote` · `die Erlaubnis / die Erlaubnisse` · `die Genehmigung / die Genehmigungen` · `einhalten` · `beachten` · `zulässig` · `unzulässig` · `das Gesetz / die Gesetze` · `die Verpflichtung / die Verpflichtungen` · `vorgeschrieben` · `der Verstoß / die Verstöße` · `das Bußgeld / die Bußgelder` · `die Kontrolle / die Kontrollen` · `kontrollieren` · `befolgen` · `gesetzlich` · `das Recht / die Rechte`

### 14. Zustandspassiv — Zustandspassiv
`b1-14-state-passive`

**القاعدة**
- `sein` + Partizip II للحالة بعد انتهاء الفعل: `Die Wand wird gestrichen.` (يحدث الآن) ← `Die Wand ist gestrichen.` (انتهى).
- في الماضي: `Die Tür war schon abgeschlossen.`
- مفيد للقوائم: `Die Lampe ist montiert, der Boden ist geputzt.`
- الموضوع: تجديد الشقة.

**الكلمات (18):** `renovieren` · `spachteln` · `tapezieren` · `die Tapete / die Tapeten` · `die Farbrolle / die Farbrollen` · `bohren` · `der Dübel / die Dübel` · `der Schraubenzieher / die Schraubenzieher` · `die Zange / die Zangen` · `die Säge / die Sägen` · `der Heimwerker / die Heimwerker` · `der Baumarkt / die Baumärkte` · `montieren` · `die Fliese / die Fliesen` · `der Kleber / die Kleber` · `ausbessern` · `erledigt` · `abschließen`

### 15. Passiv لوصف العمليات — Prozesse beschreiben
`b1-15-passive-processes`

**القاعدة**
- خطوات عملية بـ Passiv مع روابط الترتيب: `Zuerst wird der Müll gesammelt, dann wird er sortiert, danach …`
- `man` بديل في الكلام: `Man sammelt den Müll.`
- Passiv بلا فاعل: `Hier wird viel recycelt.`
- الموضوع: النفايات وإعادة التدوير.

**الكلمات (18):** `das Altglas` · `das Altpapier` · `das Recycling` · `die Deponie / die Deponien` · `die Mehrwegflasche / die Mehrwegflaschen` · `das Pfand` · `die Einwegflasche / die Einwegflaschen` · `der Sperrmüll` · `der Restmüll` · `der Container / die Container` · `entsorgen` · `die Entsorgung` · `wiederverwenden` · `abbaubar` · `der Kompost` · `die Ressource / die Ressourcen` · `sortieren` · `der Wertstoff / die Wertstoffe`

---

## الوحدة 4: الروابط

### 16. التعارض: obwohl و trotzdem — Konzessivsätze mit obwohl
`b1-16-obwohl`

**القاعدة**
- `obwohl` (رغم أنّ) جملة فرعية، والفعل في الآخر: `Obwohl ich müde war, bin ich ins Training gegangen.`
- `trotzdem` (ومع ذلك) في الجملة الرئيسية، والفعل بعده: `Ich war müde. Trotzdem bin ich gegangen.`
- `trotz` + Genitiv (الدرس 7) للاسم: `trotz der Müdigkeit`.
- الموضوع: الرياضة والمنافسة.

**الكلمات (18):** `obwohl` · `der Muskel / die Muskeln` · `die Ausdauer` · `die Kraft / die Kräfte` · `sich dehnen` · `der Muskelkater` · `der Wettkampf / die Wettkämpfe` · `der Pokal / die Pokale` · `siegen` · `das Unentschieden / die Unentschieden` · `der Schiedsrichter / die Schiedsrichter` · `antreten` · `die Meisterschaft / die Meisterschaften` · `die Bestzeit / die Bestzeiten` · `die Medaille / die Medaillen` · `der Gegner / die Gegner` · `die Müdigkeit` · `durchhalten`

### 17. الهدف: damit و um … zu — Finalsätze
`b1-17-purpose`

**القاعدة**
- `um … zu` + المصدر إذا كان الفاعل نفسه: `Ich lerne Deutsch, um in Wien zu studieren.`
- `damit` إذا اختلف الفاعل: `Ich erkläre es langsam, damit du es verstehst.`
- السؤال: `Wozu?` · `Wofür?`
- الموضوع: الدراسة في الجامعة.

**الكلمات (18):** `damit` · `wozu` · `die Hochschule / die Hochschulen` · `die Vorlesung / die Vorlesungen` · `das Seminar / die Seminare` · `der Studiengang / die Studiengänge` · `der Kommilitone / die Kommilitonen` · `sich einschreiben` · `der Hörsaal / die Hörsäle` · `das Stipendium / die Stipendien` · `der Dozent / die Dozenten` · `der Bachelor` · `der Master` · `die Hausarbeit / die Hausarbeiten` · `das Referat / die Referate` · `der Professor / die Professoren` · `die Professorin / die Professorinnen` · `die Zulassung / die Zulassungen`

### 18. ohne … zu و statt … zu — Infinitivsätze mit ohne und statt
`b1-18-ohne-statt`

**القاعدة**
- `ohne … zu` (من دون أن): `Er kaufte das Handy, ohne die Bewertungen zu lesen.`
- `statt … zu` (بدل أن): `Statt das Gerät zu reparieren, kaufte sie ein neues.`
- مع فاعل مختلف: `ohne dass` و`statt dass`: `Er ging, ohne dass wir es merkten.`
- الموضوع: الاستهلاك والشراء عبر الإنترنت.

**الكلمات (18):** `der Verbraucher / die Verbraucher` · `der Konsum` · `die Reklamation / die Reklamationen` · `reklamieren` · `der Widerruf / die Widerrufe` · `der Kassenbon / die Kassenbons` · `das Rückgaberecht` · `die Erstattung / die Erstattungen` · `versandkostenfrei` · `der Kaufvertrag / die Kaufverträge` · `die Bewertung / die Bewertungen` · `bewerten` · `die Lieferadresse / die Lieferadressen` · `der Fehlkauf / die Fehlkäufe` · `der Gutscheincode / die Gutscheincodes` · `die Rücksendung / die Rücksendungen` · `mangelhaft` · `der Mangel / die Mängel`

### 19. النتيجة والطريقة: sodass و indem — Konsekutiv- und Modalsätze
`b1-19-consequence`

**القاعدة**
- `sodass` / `so …, dass` للنتيجة: `Es war so kalt, dass wir die Heizung anmachten.`
- `indem` للطريقة (عن طريق): `Man spart Energie, indem man das Licht ausschaltet.`
- السؤال: `Wie?` ← `indem`، و`Mit welcher Folge?` ← `sodass`.
- الموضوع: الطاقة والتوفير.

**الكلمات (18):** `sodass` · `indem` · `die Energiewende` · `der Verbrauch` · `verbrauchen` · `die Heizkosten (Pl.)` · `die Solaranlage / die Solaranlagen` · `die Windkraft` · `erneuerbar` · `isolieren` · `die Wärmepumpe / die Wärmepumpen` · `effizient` · `der Klimaschutz` · `das Kraftwerk / die Kraftwerke` · `die Stromrechnung / die Stromrechnungen` · `der Stecker / die Stecker` · `der Heizkörper / die Heizkörper` · `der Energieverbrauch`

### 20. الروابط الثنائية — Zweiteilige Konnektoren
`b1-20-two-part-connectors`

**القاعدة**
- `sowohl … als auch` (كلاهما)، `weder … noch` (لا هذا ولا ذاك)، `entweder … oder` (إمّا … أو)، `nicht nur … sondern auch` (ليس فقط … بل أيضاً)، `zwar … aber` (صحيح … لكن).
- `Wir gehen entweder ins Theater oder ins Konzert.` · `Das Stück war zwar lang, aber spannend.`
- مع جملتين: `Entweder kommst du mit, oder du bleibst zu Hause.`
- الموضوع: المسرح والفنون.

**الكلمات (18):** `sowohl … als auch` · `weder … noch` · `entweder … oder` · `nicht nur … sondern auch` · `zwar … aber` · `die Aufführung / die Aufführungen` · `die Bühne / die Bühnen` · `der Schauspieler / die Schauspieler` · `die Schauspielerin / die Schauspielerinnen` · `das Publikum` · `der Applaus` · `das Gemälde / die Gemälde` · `der Künstler / die Künstler` · `die Künstlerin / die Künstlerinnen` · `die Oper / die Opern` · `das Orchester / die Orchester` · `die Premiere / die Premieren` · `das Theaterstück / die Theaterstücke`

### 21. je … desto — Vergleichssätze mit je … desto
`b1-21-je-desto`

**القاعدة**
- `je` + مقارنة + جملة فرعية (الفعل في الآخر)، ثمّ `desto/umso` + مقارنة + الفعل: `Je mehr Gemüse du isst, desto gesünder bist du.`
- مع اسم: `Je mehr Zucker, desto mehr Kalorien.`
- مراجعة Komparativ (A2).
- الموضوع: التغذية الصحية.

**الكلمات (18):** `je … desto` · `das Kohlenhydrat / die Kohlenhydrate` · `der Ballaststoff / die Ballaststoffe` · `die Rohkost` · `das Fett / die Fette` · `kalorienarm` · `kalorienreich` · `das Eiweiß` · `vegan` · `der Heißhunger` · `das Fertiggericht / die Fertiggerichte` · `die Hülsenfrucht / die Hülsenfrüchte` · `die Essgewohnheit / die Essgewohnheiten` · `ausgewogen` · `sättigend` · `naschen` · `der Nährstoff / die Nährstoffe` · `die Portion / die Portionen`

---

## الوحدة 5: الأفعال والصفات مع حروف الجر

### 22. أفعال مع حروف جر (Akkusativ) — Verben mit Präposition + Akkusativ
`b1-22-verbs-prep-acc`

**القاعدة**
- الحرف ثابت مع الفعل ويُحفظ معه: `denken an`، `sich freuen auf/über`، `sich verlieben in`، `sich verlassen auf`، `sich kümmern um`، `sich ärgern über`.
- الحالة بعد الحرف Akkusativ: `Ich denke oft an meinen Freund.`
- الموضوع: العلاقات والحب.

**الكلمات (18):** `die Fernbeziehung / die Fernbeziehungen` · `der Heiratsantrag / die Heiratsanträge` · `die Scheidung / die Scheidungen` · `der Lebenspartner / die Lebenspartner` · `die Lebenspartnerin / die Lebenspartnerinnen` · `flirten` · `die Trennung / die Trennungen` · `sich versöhnen` · `die Eifersucht` · `die Ehe / die Ehen` · `vergeben` · `sich sehnen` · `die Zuneigung` · `treu` · `die Treue` · `die Partnerschaft / die Partnerschaften` · `die Romanze / die Romanzen` · `der Liebeskummer`

### 23. أفعال مع حروف جر (Dativ) — Verben mit Präposition + Dativ
`b1-23-verbs-prep-dat`

**القاعدة**
- `teilnehmen an`، `abhängen von`، `bestehen aus`، `leiden unter`، `sich fürchten vor`، `warnen vor`، `zweifeln an`، `gehören zu`.
- الحالة بعد الحرف Dativ: `Das hängt vom Wetter ab.` · `Ich leide unter dem Lärm.`
- بعض الحروف تأتي مع الحالتين حسب الفعل: `denken an` + Akk، `teilnehmen an` + Dat.
- الموضوع: المخاوف والمشكلات اليومية.

**الكلمات (18):** `besorgt` · `die Teilnahme` · `die Höhenangst` · `abhängen` · `der Albtraum / die Albträume` · `leiden` · `sich fürchten` · `die Furcht` · `warnen` · `die Warnung / die Warnungen` · `der Zweifel / die Zweifel` · `zweifeln` · `bewältigen` · `die Panik` · `die Phobie / die Phobien` · `bedrohen` · `die Bedrohung / die Bedrohungen` · `ängstlich`

### 24. darauf و worauf — Präpositionaladverbien
`b1-24-da-wo-compounds`

**القاعدة**
- للأشياء: `da(r)` + الحرف: `Ich warte auf die Antwort.` ← `Ich warte darauf.`
- السؤال عن شيء: `wo(r)` + الحرف: `Worauf wartest du?`
- للأشخاص: الحرف + الضمير: `Auf wen wartest du? – Auf ihn.`
- `darauf, dass …`: `Ich freue mich darauf, dass du kommst.`
- الموضوع: الإعلام والإنترنت.

**الكلمات (18):** `darüber` · `worüber` · `die Mediathek / die Mediatheken` · `die Schlagzeile / die Schlagzeilen` · `das Interview / die Interviews` · `der Blog / die Blogs` · `streamen` · `der Podcast / die Podcasts` · `der Beitrag / die Beiträge` · `posten` · `der Kommentar / die Kommentare` · `recherchieren` · `die Quelle / die Quellen` · `die Falschmeldung / die Falschmeldungen` · `das Netzwerk / die Netzwerke` · `die Recherche / die Recherchen` · `die Reichweite` · `das Abonnement / die Abonnements`

### 25. صفات مع حروف جر — Adjektive mit Präposition
`b1-25-adjectives-prep`

**القاعدة**
- `stolz auf`، `zufrieden mit`، `interessiert an`، `abhängig von`، `verantwortlich für`، `bereit zu`، `begeistert von`، `überzeugt von`.
- `Sie ist für das Projekt verantwortlich.` · `Wir sind davon überzeugt, dass …`
- الموضوع: العمل التطوّعي.

**الكلمات (18):** `interessiert` · `abhängig` · `unabhängig` · `die Zuständigkeit / die Zuständigkeiten` · `die Begeisterung` · `bereit` · `begeistert` · `überzeugend` · `engagiert` · `sich engagieren` · `das Engagement` · `gemeinnützig` · `die Spendenaktion / die Spendenaktionen` · `der Spender / die Spender` · `die Hilfsorganisation / die Hilfsorganisationen` · `unterstützen` · `die Unterstützung` · `bedürftig`

### 26. أسماء مع أفعال — Nomen-Verb-Verbindungen
`b1-26-noun-verb`

**القاعدة**
- اسم وفعل معاً بمعنى واحد، أكثر رسمية: `eine Rolle spielen`، `zur Verfügung stehen`، `in Frage kommen`، `Rücksicht nehmen auf`.
- كثيراً ما يقابلها فعل بسيط: `einen Vorschlag machen = vorschlagen`.
- النفي غالباً بـ`kein`: `Das spielt keine Rolle.`
- الموضوع: الاجتماعات في العمل.

**الكلمات (18):** `eine Rolle spielen` · `zur Verfügung stehen` · `in Frage kommen` · `Rücksicht nehmen` · `Abschied nehmen` · `Fortschritte machen` · `zum Ausdruck bringen` · `Verständnis haben` · `einen Antrag stellen` · `Stellung nehmen` · `Einfluss nehmen` · `in Anspruch nehmen` · `der Beschluss / die Beschlüsse` · `einberufen` · `die Tagesordnung / die Tagesordnungen` · `der Tagesordnungspunkt / die Tagesordnungspunkte` · `die Sitzung / die Sitzungen` · `vertagen`

---

## الوحدة 6: الجملة الموصولة والصفة

### 27. الجملة الموصولة في Dativ — Relativsätze im Dativ
`b1-27-relative-dative`

**القاعدة**
- ضمائر Dativ: `dem` (مذكّر ومحايد)، `der` (مؤنّث)، `denen` (جمع).
- `Das ist der Kollege, dem ich geholfen habe.` · `Die Leute, denen ich vertraue, …`
- الضمير حسب الفعل في الجملة الموصولة، والجنس حسب الاسم.
- الموضوع: الأشخاص المهمّون في حياتنا.

**الكلمات (18):** `denen` · `das Vorbild / die Vorbilder` · `bewundern` · `die Wertschätzung` · `die Anerkennung` · `der Mitmensch / die Mitmenschen` · `der Gesprächspartner / die Gesprächspartner` · `die Bekanntschaft / die Bekanntschaften` · `dankbar` · `die Dankbarkeit` · `der Mentor / die Mentoren` · `die Mentorin / die Mentorinnen` · `prägend` · `die Begegnung / die Begegnungen` · `beeindrucken` · `beeindruckend` · `der Einfluss / die Einflüsse` · `der Wegbegleiter / die Wegbegleiter`

### 28. الجملة الموصولة مع حروف الجر — Relativsätze mit Präposition
`b1-28-relative-prepositions`

**القاعدة**
- الحرف أوّل الجملة الموصولة، والضمير بالحالة التي يطلبها الحرف: `das Gerät, mit dem ich arbeite` · `der Akku, auf den ich warte`.
- مع الأفعال ذات الحروف (الوحدة 5): `das Problem, über das wir gesprochen haben`.
- الموضوع: الأجهزة والتكنولوجيا.

**الكلمات (18):** `das Gerät / die Geräte` · `der Router / die Router` · `aufladen` · `das Ladekabel / die Ladekabel` · `der Lautsprecher / die Lautsprecher` · `die Festplatte / die Festplatten` · `hochladen` · `sichern` · `die Datei / die Dateien` · `verbinden` · `installieren` · `das Update / die Updates` · `der Benutzername / die Benutzernamen` · `der Speicher / die Speicher` · `die Einstellung / die Einstellungen` · `abstürzen` · `die Fehlermeldung / die Fehlermeldungen` · `die Software`

### 29. الجملة الموصولة في Genitiv: dessen و deren — Relativsätze im Genitiv
`b1-29-relative-genitive`

**القاعدة**
- `dessen` بعد اسم مذكّر أو محايد، و`deren` بعد اسم مؤنّث أو جمع: `der Autor, dessen Roman ich lese` · `die Autorin, deren Buch …`.
- الاسم بعد `dessen/deren` بلا أداة.
- غالباً في الكتابة.
- الموضوع: الكتب والأدب.

**الكلمات (18):** `dessen` · `deren` · `der Roman / die Romane` · `der Autor / die Autoren` · `die Autorin / die Autorinnen` · `der Schriftsteller / die Schriftsteller` · `das Gedicht / die Gedichte` · `der Dichter / die Dichter` · `die Handlung / die Handlungen` · `die Hauptfigur / die Hauptfiguren` · `der Leser / die Leser` · `die Leserin / die Leserinnen` · `das Kapitel / die Kapitel` · `der Verlag / die Verlage` · `die Literatur` · `der Krimi / die Krimis` · `der Bestseller / die Bestseller` · `die Lesung / die Lesungen`

### 30. wo و was في الجملة الموصولة — Relativsätze mit wo und was
`b1-30-relative-wo-was`

**القاعدة**
- `wo` بعد مكان: `die Stadt, wo ich geboren bin` (= `in der`).
- `was` بعد `alles، nichts، etwas، das` وبعد صيغة التفضيل: `Das ist alles, was ich weiß.` · `Das Schönste, was ich gesehen habe, …`
- `was` بعد جملة كاملة: `Er kam zu spät, was mich ärgerte.`
- الموضوع: المدينة والريف.

**الكلمات (18):** `die Heimatstadt / die Heimatstädte` · `der Lieblingsort / die Lieblingsorte` · `die Wohngegend / die Wohngegenden` · `der Stadtrand / die Stadtränder` · `die Atmosphäre` · `belebt` · `die Kneipe / die Kneipen` · `vielfältig` · `multikulturell` · `das Stadtleben` · `das Landleben` · `abgelegen` · `städtisch` · `die Anonymität` · `der Vorort / die Vororte` · `pendeln` · `der Pendler / die Pendler` · `die Idylle`

### 31. Partizip I و II كصفة — Partizipien als Adjektive
`b1-31-participles`

**القاعدة**
- Partizip II للمنتهي أو المجهول: `das gekochte Ei`، `die gebratenen Kartoffeln`.
- Partizip I (المصدر + `d`) لما يحدث الآن: `kochendes Wasser`، `das weinende Kind`.
- يأخذان نهايات الصفة: `mit geschnittenen Zwiebeln`.
- الموضوع: الطبخ والوصفات.

**الكلمات (18):** `dünsten` · `würzen` · `das Gewürz / die Gewürze` · `schälen` · `hacken` · `umrühren` · `der Backofen / die Backöfen` · `die Prise / die Prisen` · `vorheizen` · `abgießen` · `köcheln` · `die Zubereitung` · `zubereiten` · `das Sieb / die Siebe` · `der Schneebesen / die Schneebesen` · `knusprig` · `das Nudelholz / die Nudelhölzer` · `bestreuen`

---

## الوحدة 7: Konjunktiv II

### 32. الأمنيات غير الواقعية — Irreale Wünsche
`b1-32-wishes`

**القاعدة**
- `wäre`، `hätte`، `würde` + المصدر، والأفعال المساعدة `könnte/müsste/dürfte`.
- `Wenn ich doch mehr Zeit hätte!` · `Ich wünschte, ich könnte fliegen.`
- `wenn … nur/doch` والفعل في الآخر، أو الفعل أوّلاً: `Hätte ich nur mehr Geld!`
- الأفعال الشائعة بصيغتها الخاصة: `käme، ginge، wüsste، gäbe`.
- الموضوع: الأحلام وأسلوب الحياة.

**الكلمات (18):** `das Vermögen / die Vermögen` · `die Weltreise / die Weltreisen` · `der Lottogewinn / die Lottogewinne` · `der Luxus` · `luxuriös` · `die Villa / die Villen` · `der Reichtum / die Reichtümer` · `die Armut` · `sorgenfrei` · `die Freiheit / die Freiheiten` · `wünschte` · `die Fantasie / die Fantasien` · `der Traumberuf / die Traumberufe` · `das Traumhaus / die Traumhäuser` · `berühmt werden` · `das Paradies / die Paradiese` · `faulenzen` · `sich leisten`

### 33. الشرط غير الواقعي — Irreale Bedingungen
`b1-33-unreal-conditions`

**القاعدة**
- `Wenn` + Konjunktiv II، ثمّ Konjunktiv II: `Wenn alle weniger Auto fahren würden, wäre die Luft sauberer.`
- بلا `wenn`: الفعل أوّلاً: `Würden alle Rad fahren, gäbe es weniger Staus.`
- مقابل الشرط الواقعي (A2): `Wenn es regnet, …` (ممكن) ← `Wenn es regnen würde, …` (غير واقعي الآن).
- الموضوع: البيئة والمناخ.

**الكلمات (18):** `die Klimakrise / die Klimakrisen` · `der Waldbrand / die Waldbrände` · `die Erderwärmung` · `das Treibhausgas / die Treibhausgase` · `der Ausstoß` · `das Kohlendioxid` · `die Dürre / die Dürren` · `die Überschwemmung / die Überschwemmungen` · `der Meeresspiegel` · `schmelzen` · `der Gletscher / die Gletscher` · `die Hitzewelle / die Hitzewellen` · `die Katastrophe / die Katastrophen` · `die Folge / die Folgen` · `die Maßnahme / die Maßnahmen` · `nachhaltig` · `die Nachhaltigkeit` · `das Artensterben`

### 34. Konjunktiv II في الماضي — Konjunktiv II der Vergangenheit
`b1-34-past-subjunctive`

**القاعدة**
- `hätte/wäre` + Partizip II: `Wenn ich früher aufgestanden wäre, hätte ich den Bus nicht verpasst.`
- للندم: `Ich hätte mehr lernen sollen.` (مع الأفعال المساعدة: المصدر مرّتين).
- `sein/haben` بنفس قاعدة Perfekt.
- الموضوع: القرارات والندم.

**الكلمات (18):** `bereuen` · `die Reue` · `versäumen` · `die Gelegenheit / die Gelegenheiten` · `der Irrtum / die Irrtümer` · `der Zufall / die Zufälle` · `das Schicksal / die Schicksale` · `rückblickend` · `der Vorwurf / die Vorwürfe` · `vorwerfen` · `die Konsequenz / die Konsequenzen` · `ahnen` · `im Nachhinein` · `vernünftig` · `leichtsinnig` · `das Risiko / die Risiken` · `riskieren` · `der Wendepunkt / die Wendepunkte`

### 35. النصيحة والاقتراح — Ratschläge und Vorschläge
`b1-35-advice`

**القاعدة**
- `An deiner Stelle würde ich …` · `Du solltest …` · `Du könntest …` · `Es wäre besser, wenn …`
- `Wie wäre es mit …?` · `Hast du schon mal daran gedacht, …zu …?`
- الردّ: `Das ist eine gute Idee, aber …`
- الموضوع: الضغط النفسي والاستشارة.

**الكلمات (18):** `die Erschöpfung` · `erschöpft` · `der Berater / die Berater` · `die Beraterin / die Beraterinnen` · `die Auszeit / die Auszeiten` · `die Empfehlung / die Empfehlungen` · `überfordert` · `die Überforderung` · `der Druck` · `die Beratungsstelle / die Beratungsstellen` · `der Vorschlag / die Vorschläge` · `vorschlagen` · `abwägen` · `die Alternative / die Alternativen` · `sich entspannen` · `die Entspannung` · `das Burnout` · `sich erholen`

### 36. الافتراض — Vermutungen
`b1-36-assumptions`

**القاعدة**
- درجات الثقة: `muss` (أكيد تقريباً) ← `dürfte` ← `könnte` (ممكن) ← `kann nicht` (مستحيل).
- `Er muss schon zu Hause sein.` · `Das könnte der Dieb gewesen sein.`
- Futur I مع `wohl`: `Sie wird wohl krank sein.`
- `vermutlich`، `wahrscheinlich` (A2)، `angeblich` (يُقال إنّ).
- الموضوع: الألغاز والقصص البوليسية.

**الكلمات (18):** `vermuten` · `die Vermutung / die Vermutungen` · `vermutlich` · `angeblich` · `das Rätsel / die Rätsel` · `rätselhaft` · `das Geheimnis / die Geheimnisse` · `geheim` · `die Spur / die Spuren` · `der Verdacht` · `verdächtig` · `der Detektiv / die Detektive` · `der Fingerabdruck / die Fingerabdrücke` · `beweisen` · `der Beweis / die Beweise` · `aufklären` · `verschwinden` · `das Alibi / die Alibis`

---

## الوحدة 8: بناء الكلمات

### 37. المصدر مع zu وبدونها — Infinitiv mit und ohne zu
`b1-37-infinitive`

**القاعدة**
- بلا `zu`: بعد الأفعال المساعدة و`lassen`، و`sehen/hören`، و`gehen/lernen/helfen`: `Ich gehe einkaufen.` · `Ich höre das Baby schreien.`
- مع `zu`: بعد `versuchen، anfangen، vergessen، Lust haben، es ist wichtig` (A2).
- `brauchen` + `nicht/nur` + `zu`: `Du brauchst nicht zu kommen.`
- الموضوع: رعاية الأطفال الصغار.

**الكلمات (18):** `die Betreuung` · `betreuen` · `der Babysitter / die Babysitter` · `die Tagesmutter / die Tagesmütter` · `die Kita / die Kitas` · `wickeln` · `die Windel / die Windeln` · `der Kinderwagen / die Kinderwagen` · `das Fläschchen / die Fläschchen` · `die Elternzeit` · `das Kindergeld` · `beruhigen` · `trösten` · `kuscheln` · `der Schnuller / die Schnuller` · `krabbeln` · `die Krabbelgruppe / die Krabbelgruppen` · `die Erzieherin / die Erzieherinnen`

### 38. بناء الأسماء — Nomen bilden: -ung, -heit, -keit, -schaft
`b1-38-noun-formation`

**القاعدة**
- من الفعل: `-ung`: `entscheiden → die Entscheidung`. كل الأسماء بـ`-ung/-heit/-keit/-schaft` مؤنّثة.
- من الصفة: `-heit` (`frei → die Freiheit`)، و`-keit` بعد `-ig/-lich/-bar` (`möglich → die Möglichkeit`).
- `-schaft` للمجموعة أو العلاقة: `die Gemeinschaft`.
- الموضوع: المجتمع والقيم.

**الكلمات (18):** `die Gesellschaft / die Gesellschaften` · `die Gerechtigkeit` · `gerecht` · `die Gleichberechtigung` · `die Sicherheit` · `die Meinungsfreiheit` · `die Toleranz` · `tolerant` · `der Respekt` · `respektieren` · `das Vorurteil / die Vorurteile` · `die Menschenrechte (Pl.)` · `die Solidarität` · `die Ehrlichkeit` · `der Zusammenhalt` · `die Minderheit / die Minderheiten` · `die Mehrheit / die Mehrheiten` · `die Vielfalt`

### 39. بناء الصفات — Adjektive bilden: un-, -los, -bar, -lich
`b1-39-adjective-formation`

**القاعدة**
- `un-` للعكس: `befristet → unbefristet`.
- `-los` (بدون): `arbeitslos`، `kostenlos`. و`-bar` (يمكن): `machbar`، `erreichbar`.
- `-lich` و`-ig` من الاسم: `der Beruf → beruflich`، `die Lust → lustig`.
- الموضوع: العمل الحديث والعقود.

**الكلمات (18):** `machbar` · `erreichbar` · `die Arbeitslosigkeit` · `unbezahlt` · `das Homeoffice` · `die Gleitzeit` · `die Festanstellung / die Festanstellungen` · `der Mindestlohn / die Mindestlöhne` · `die Mehrarbeit` · `der Zeitvertrag / die Zeitverträge` · `kündbar` · `unkündbar` · `die Kündigungsfrist / die Kündigungsfristen` · `der Betriebsrat / die Betriebsräte` · `die Gewerkschaft / die Gewerkschaften` · `brutto` · `netto` · `beruflich`

### 40. الأسماء المركّبة والمصدر كاسم — Komposita und nominalisierter Infinitiv
`b1-40-compounds`

**القاعدة**
- الاسم المركّب يأخذ أداة الكلمة الأخيرة: `der Verkehr + das Mittel → das Verkehrsmittel`. وأحياناً `-s-` بين الكلمتين.
- المصدر كاسم محايد بحرف كبير: `das Radfahren`، `beim Fahren` (= أثناء)، `zum Lernen` (= من أجل).
- الموضوع: المواصلات المستدامة.

**الكلمات (18):** `der Nahverkehr` · `der Fernverkehr` · `das Carsharing` · `die Fahrgemeinschaft / die Fahrgemeinschaften` · `das Lastenrad / die Lastenräder` · `das Elektroauto / die Elektroautos` · `die Ladestation / die Ladestationen` · `die Monatskarte / die Monatskarten` · `der Umstieg / die Umstiege` · `das Verkehrsmittel / die Verkehrsmittel` · `der Berufsverkehr` · `das Radfahren` · `der Fahrradweg / die Fahrradwege` · `die Mitfahrgelegenheit / die Mitfahrgelegenheiten` · `der Abgaswert / die Abgaswerte` · `das Tempolimit / die Tempolimits` · `die Fahrbahn / die Fahrbahnen` · `überholen`

### 41. الصفة كاسم — Nominalisierte Adjektive
`b1-41-adjectival-nouns`

**القاعدة**
- الصفة تصير اسماً بحرف كبير وتأخذ نهايات الصفة: `der Angestellte`، `ein Angestellter`، `die Angestellten`، `eine Angestellte`.
- كذلك المحايد للأفكار: `das Gute`، `etwas Neues`، `nichts Besonderes`.
- الموضوع: الهجرة والاندماج.

**الكلمات (18):** `der Erwachsene / die Erwachsenen` · `der Jugendliche / die Jugendlichen` · `der Angehörige / die Angehörigen` · `der Arbeitslose / die Arbeitslosen` · `der Fremde / die Fremden` · `der Reisende / die Reisenden` · `der Auszubildende / die Auszubildenden` · `der Vorsitzende / die Vorsitzenden` · `der Obdachlose / die Obdachlosen` · `der Einheimische / die Einheimischen` · `der Geflüchtete / die Geflüchteten` · `die Einwanderung` · `der Beamte / die Beamten` · `das Herkunftsland / die Herkunftsländer` · `die Einbürgerung` · `die Willkommenskultur` · `der Migrationshintergrund` · `die Zuwanderung`

---

## الوحدة 9: النقاش والكتابة

### 42. الحجّة والرأي — Argumentieren
`b1-42-arguments`

**القاعدة**
- الرأي: `Meiner Meinung nach …` · `Ich bin der Ansicht, dass …` · `Ich finde es richtig/falsch, dass …`
- الموازنة: `einerseits … andererseits` · `Ein Vorteil ist …, ein Nachteil ist …` · `dagegen`.
- الموافقة والاعتراض: `Da stimme ich dir zu.` · `Das sehe ich anders, weil …`
- الموضوع: نقاشات حول المدرسة.

**الكلمات (18):** `einerseits` · `andererseits` · `dagegen` · `das Argument / die Argumente` · `argumentieren` · `der Standpunkt / die Standpunkte` · `die Ansicht / die Ansichten` · `der Einwand / die Einwände` · `die Behauptung / die Behauptungen` · `widerlegen` · `der Kompromiss / die Kompromisse` · `überzeugen` · `die Schuluniform / die Schuluniformen` · `das Schulsystem / die Schulsysteme` · `die Ganztagsschule / die Ganztagsschulen` · `das Gegenargument / die Gegenargumente` · `befürworten` · `ablehnen`

### 43. الكلام المنقول — Wiedergabe von Aussagen
`b1-43-reported-speech`

**القاعدة**
- `sagen/meinen/berichten, dass …` والأسئلة بـ`ob` (A2) والأسئلة بأدوات الاستفهام.
- `laut` + Dativ/Genitiv للمصدر: `Laut der Umfrage …`
- `sollen` للمعلومة المنقولة: `Der Minister soll zurückgetreten sein.` (يُقال إنّ).
- الموضوع: السياسة والانتخابات.

**الكلمات (18):** `die Pressemitteilung / die Pressemitteilungen` · `der Politiker / die Politiker` · `die Politikerin / die Politikerinnen` · `die Regierung / die Regierungen` · `die Partei / die Parteien` · `die Demokratie / die Demokratien` · `das Parlament / die Parlamente` · `der Bürger / die Bürger` · `die Bürgerin / die Bürgerinnen` · `die Abstimmung / die Abstimmungen` · `abstimmen` · `die Opposition` · `das Bundesland / die Bundesländer` · `der Bürgermeister / die Bürgermeister` · `die Umfrage / die Umfragen` · `der Minister / die Minister` · `zurücktreten` · `das Wahlrecht`

### 44. روابط النص في الرسالة الرسمية — Textaufbau im formellen Brief
`b1-44-text-connectors`

**القاعدة**
- الترتيب: `zunächst` (الدرس 5) ← `außerdem` ← `schließlich`/`abschließend`. والنتيجة: `folglich`، `deshalb` (A2).
- أجزاء الرسالة: `Betreff`، والتحية `Sehr geehrte Damen und Herren`، والطلب، والختام `Mit freundlichen Grüßen`.
- الطلب المهذّب (A2) مع Konjunktiv II: `Ich wäre Ihnen dankbar, wenn …`
- الموضوع: رسائل الشكوى والطلبات الرسمية.

**الكلمات (18):** `der Betreff` · `die Anrede / die Anreden` · `sehr geehrte` · `die Grußformel / die Grußformeln` · `der Briefkopf / die Briefköpfe` · `die Rückmeldung / die Rückmeldungen` · `die Anlage / die Anlagen` · `das Anliegen / die Anliegen` · `umgehend` · `fristgerecht` · `sich wenden an` · `beiliegend` · `die Mitteilung / die Mitteilungen` · `bestätigen` · `die Bestätigung / die Bestätigungen` · `folglich` · `abschließend` · `zusammenfassend`

### 45. ترتيب الجملة الطويلة — Satzbau in komplexen Sätzen
`b1-45-sentence-structure`

**القاعدة**
- الترتيب في الوسط: الزمن ← السبب ← الطريقة ← المكان (`TeKaMoLo`): `Ich fahre morgen wegen der Prüfung mit dem Zug nach Graz.`
- الجملة الفرعية في الأوّل تأخذ مكان العنصر الأوّل، والفعل بعدها مباشرة: `Weil ich krank war, konnte ich nicht kommen.`
- جمل متداخلة: `Ich hoffe, dass ich die Ausbildung, die ich angefangen habe, schaffe.`
- مراجعة المستوى؛ الموضوع: التكوين المهني.

**الكلمات (18):** `der Ausbilder / die Ausbilder` · `die Ausbilderin / die Ausbilderinnen` · `die Berufsschule / die Berufsschulen` · `die Lehre / die Lehren` · `der Lehrling / die Lehrlinge` · `der Geselle / die Gesellen` · `sich weiterbilden` · `die Meisterprüfung / die Meisterprüfungen` · `qualifiziert` · `das Handwerk` · `die Fachkraft / die Fachkräfte` · `der Fachkräftemangel` · `die Kompetenz / die Kompetenzen` · `die Ausbildungsvergütung / die Ausbildungsvergütungen` · `der Handwerksbetrieb / die Handwerksbetriebe` · `der Ausbildungsplatz / die Ausbildungsplätze` · `die Umschulung / die Umschulungen` · `der Fachmann / die Fachleute`

---

## الامتحانات الشاملة لـ B1

عشرة امتحانات بصيغة امتحانات A1 وA2 (Grammatik & Wortschatz، وLesen، وHören). النجاح في الامتحان: 70% في المجموع و60% في كل قسم. والنجاح في المستوى: النجاح في الامتحانات العشرة بمعدّل 80% على الأقل.

- **Grammatik & Wortschatz:** Präteritum وPlusquamperfekt، وجمل الزمن، وGenitiv وحروفه، وn-Deklination، ونهايات الصفة، وPassiv (كل الأزمنة ومع الأفعال المساعدة)، و`obwohl/damit/um zu/ohne zu/sodass/indem`، والروابط الثنائية، و`je … desto`، والأفعال والصفات مع حروف الجر، و`darauf/worauf`، والجملة الموصولة (Dativ، الحروف، `dessen/deren`، `wo/was`)، وPartizip كصفة، وKonjunktiv II (الحاضر والماضي)، والافتراض، وبناء الكلمات.
- **Lesen:** مقال صحفي قصير، ورسالة رسمية، وإعلان دورة أو وظيفة، ورأي قارئ في منتدى، وقواعد أو تعليمات، وسيرة قصيرة.
- **Hören:** خبر في الراديو، وإعلان في المحطة عن اضطراب، ومقابلة قصيرة، ومكالمة مع إدارة أو شركة، ونقاش بين شخصين بآراء مختلفة.

كل سؤال مربوط بدرسه (`lessonId`)، حتى يعرف التطبيق الدروس الضعيفة بعد 3 محاولات راسبة.

## مؤجَّل إلى B2

`Konjunktiv I` (الكلام المنقول في الأخبار)، و`Passiv` البديل (`sein + zu`، `-bar`، `lassen sich`)، والصفة الموسّعة بـ Partizip (`die von ihm geschriebenen Briefe`)، و`als ob`، والـ Futur II، والأسماء مكان الجمل (Nominalisierung)، و`je nachdem`، و`während` بمعنى التعارض.

## نقاط مفتوحة للمراجعة

1. **عدد الكلمات في الدرس:** 18 كلمة (810 للمستوى) بدل 23 في A1 وA2، لأنّ الدروس أكثر (45). هل نحافظ على 18، أم نقلّل عدد الدروس إلى 35 بـ23 كلمة؟
2. **هيكل الامتحانات:** 90 سؤالاً (سؤالان لكل درس) أطول من A2 (70). البديل: سؤال واحد لكل درس في كل امتحان، وسؤالان على مجموع امتحانين.
3. **الكلمات المركّبة** (`eine Rolle spielen`، `sowohl … als auch`، `mit freundlichen Grüßen`): تُحسب كلمة واحدة. هل نقبلها في المفردات، أم نتركها للقواعد فقط ونزيد أسماء مكانها؟
4. **صيغ المؤنّث** (`die Forscherin`، `die Partnerin` …): نحو 30 كلمة. يمكن ذكرها في شرح المذكّر بدل كلمة مستقلّة، وزيادة كلمات أخرى.
5. **المواضيع الحسّاسة** (السياسة، الهجرة، الدين): الأمثلة محايدة، والأسماء والأحزاب خيالية.
