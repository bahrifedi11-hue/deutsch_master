# برنامج مستوى B2 — فوق المتوسّط

> نقاشات أعمق ونصوص أطول: الصحافة، والعلم، والعمل، والإدارة.

يبني هذا المستوى على B1: Präteritum وPlusquamperfekt، وGenitiv، وPassiv، والروابط الثنائية، والأفعال والصفات مع حروف الجر، والجملة الموصولة بكل حالاتها، وPartizip كصفة، وKonjunktiv II، وبناء الكلمات، و810 كلمات. ويكمّل ما أُجِّل في آخر `docs/b1_syllabus.md`.

> **مسوّدة للمراجعة.** القوائم هنا خطّة، وليست محتوى نهائياً: يراجعها الشريك قبل كتابة الدروس. النقاط المفتوحة في آخر الوثيقة.

## الأرقام

- **55 درساً** و**825 كلمة جديدة** (15 كلمة في كل درس، والهدف `LevelDefinition.wordTarget` = 800). لا تتكرّر كلمة بين درسين، ولا كلمة من كلمات A0 وA1 وA2 وB1 (تحقّقنا من القائمة آلياً).
- **هدف المدة:** 14 أسبوعاً (`LevelDefinition.targetWeeks`)، بدرسين جديدين في اليوم على الأكثر.
- **المعرّفات:** `b2-01-temporal-clauses` … `b2-55-register-summary`، وتُجمع في `B2Lesson` (`lib/data/exams/b2_lesson_ids.dart`) كما في المستويات السابقة.
- **في آخر المستوى 10 امتحانات شاملة** (`b2-level-exam`، ثم `b2-level-exam-2` … `b2-level-exam-10`). المقترح: سؤالان من كل درس (110 أسئلة): Grammatik & Wortschatz (50 سؤالاً، 33 دقيقة و20 ثانية)، وLesen (30 سؤالاً، 20 دقيقة)، وHören (30 سؤالاً، والوقت من طول التسجيلات). الوقت بنفس القاعدة: 8 دقائق لكل 12 سؤالاً. وتغطّي العشرة معاً الكلمات الـ825.

## بنية كل درس (كما في المستويات السابقة)

1. **القواعد:** شرح وأمثلة، ثم 5 تمارين متنوّعة مع تفسير بعد كل إجابة، ثم اختبار من 5 أسئلة بلا تفسير. النجاح بـ80%.
2. **المفردات:** كلمات الدرس الـ15 بالأداة والجمع والمعنى والمثال والصوت، ثم تمارين مع التفسير، ثم اختبار مفردات. النجاح بـ70%.
3. **المحاولات:** 3 محاولات لكل اختبار، مع تمارين دعم بين المحاولات.
4. **تمارين الدعم:** 15 تمريناً في كل درس، مربوطة بنقاط القاعدة.

**ما الجديد في B2:**
- **الأسلوب الرسمي** (Nominalstil، Konjunktiv I، الصفة الموسّعة) إلى جانب الأسلوب المحكي: في كل درس نقول أين تُستعمل الصيغة.
- **التحويل بين الصيغ:** تمارين كثيرة تحوّل جملة إلى صيغة أخرى بنفس المعنى (`weil → wegen`، `Passiv → sein + zu`).
- **النصوص:** مقالات وتقارير وتعليقات. كلمات الدروس أقلّ عدداً (15) لأنّها أصعب، والعائلات مجموعة معاً (`verdrängen / die Verdrängung`).

**صيغة الكلمات:** كما في B1: الاسم مع أداته وجمعه (`der Befund / die Befunde`)، وبلا جمع إذا لم يكن شائعاً. الفعل المنعكس يُكتب مع `sich`. الصفة المستعملة اسماً تُكتب بالمذكّر (`der Angeklagte / die Angeklagten`)، ويُذكر المؤنّث في الشرح. والتعابير الثابتة (`in Kraft treten`) وحدة واحدة.

| الوحدة | الدروس | المحور |
|---|---|---|
| 1. الروابط: الزمن والسبب والشرط | 1–5 | `sobald/solange/sooft`، `da/zumal/nämlich`، `dennoch/allerdings`، `während` للمقابلة، `falls/sofern/es sei denn` |
| 2. المبني للمجهول وبدائله | 6–10 | كل الأزمنة، `sein + zu`، `lassen sich` و`-bar`، Passiv بلا فاعل، `bekommen`-Passiv |
| 3. كلام الآخرين | 11–15 | Konjunktiv I في الحاضر والماضي، نقل السؤال والأمر، البدائل، ذكر المصدر |
| 4. الأفعال المساعدة والتخيّل | 16–20 | `sollen/wollen` للادّعاء، الافتراض عن الماضي، Futur II، `als ob`، `zu … als dass` |
| 5. الاسم بدل الجملة | 21–25 | Nominalisierung للسبب والزمن والشرط، حروف Genitiv الرسمية، الأسماء مع الأفعال |
| 6. الصفة الموسّعة والجملة الموصولة | 26–30 | Partizip I وII الموسّعان، `wer/was` العامّ، البدل، حالات الصفات |
| 7. بادئات الأفعال | 31–35 | `be-/ent-/er-`، `ver-/zer-/miss-`، المتغيّرة، حروف الجر الثابتة، المنعكسة مع Dativ |
| 8. بناء الجملة | 36–40 | `es`، وسط الجملة، ما بعد النهاية، النفي، Modalpartikeln |
| 9. المصدر والمقارنة | 41–45 | المصدر في الماضي وPassiv، `haben + zu`، `je nachdem`، `selbst wenn`، `dadurch, dass` |
| 10. بناء الكلمات | 46–50 | أسماء بلا نهاية، النهايات الدولية، `-reich/-arm/-wert`، الاختصارات، التعابير |
| 11. الكتابة والعرض | 51–55 | الرسم البياني، الرأي المفصّل، الشكوى الرسمية، العرض، التلخيص والأسلوب |

---

## الوحدة 1: الروابط: الزمن والسبب والشرط

### 1. جمل الزمن: sobald و solange و sooft و ehe — Temporalsätze II
`b2-01-temporal-clauses`

**القاعدة**
- `sobald` (حالما)، `solange` (طالما)، `sooft` (كلّما)، `ehe` (قبل أن، رسمي): الفعل في الآخر.
- التزامن مع `solange` بنفس الزمن في الجزأين: `Solange du lernst, unterstütze ich dich.`
- التتابع مع `sobald`: `Sobald ich angekommen bin, rufe ich an.`
- الموضوع: إيقاع الحياة وتنظيم الوقت.

**الكلمات (15):** `sobald` · `solange` · `sooft` · `aufschieben` · `zeitgleich` · `vorübergehend` · `dauerhaft` · `der Zeitraum / die Zeiträume` · `die Zeitverschwendung` · `der Rhythmus / die Rhythmen` · `sich verspäten` · `hektisch` · `die Gelassenheit` · `die Hektik` · `trödeln`

### 2. السبب: da و zumal و nämlich — Kausale Konnektoren
`b2-02-causal-clauses`

**القاعدة**
- `da` (بما أنّ) غالباً في أوّل الجملة، والسبب معروف: `Da es spät war, gingen wir.`
- `zumal` (خاصّة أنّ) تضيف سبباً أقوى: `Ich bleibe, zumal es regnet.`
- `nämlich` لا تأتي أوّلاً، بل بعد الفعل: `Ich komme später, ich habe nämlich einen Termin.`
- الموضوع: الهجرة الداخلية واختيار مكان العيش.

**الكلمات (15):** `zumal` · `nämlich` · `die Abwanderung` · `die Landflucht` · `der Ballungsraum / die Ballungsräume` · `die Infrastruktur / die Infrastrukturen` · `die Lebensqualität` · `der Wohnungsmangel` · `die Verstädterung` · `besiedelt` · `der Zuzug` · `veröden` · `die Grundversorgung` · `der Leerstand / die Leerstände` · `sich niederlassen`

### 3. التعارض: dennoch و allerdings و jedoch — Konzessive Konnektoren
`b2-03-concessive-connectors`

**القاعدة**
- `dennoch` = `trotzdem` (أكثر رسمية)، والفعل بعدها مباشرة.
- `allerdings` و`jedoch` تحدّان من المعنى: `Das Angebot ist gut, allerdings ist es teuer.`
- `jedoch` تأتي أوّل الجملة أو في وسطها.
- الموضوع: قرارات الشراء والإعلان.

**الكلمات (15):** `dennoch` · `allerdings` · `jedoch` · `die Werbekampagne / die Werbekampagnen` · `der Werbespot / die Werbespots` · `die Zielgruppe / die Zielgruppen` · `beeinflussen` · `verlocken` · `der Markenname / die Markennamen` · `werben` · `irreführend` · `anpreisen` · `der Slogan / die Slogans` · `die Kaufentscheidung / die Kaufentscheidungen` · `übertreiben`

### 4. المقابلة: während و hingegen و wohingegen — Adversativsätze
`b2-04-adversative-clauses`

**القاعدة**
- `während` هنا للمقابلة لا للزمن: `Während er gern reist, bleibt sie lieber zu Hause.`
- `hingegen` و`dagegen` ظرفان: `Er reist gern. Sie hingegen bleibt zu Hause.`
- `wohingegen` (رسمي) في الجملة الثانية فقط.
- الموضوع: الأجيال والفروق بينها.

**الكلمات (15):** `hingegen` · `wohingegen` · `im Gegensatz zu` · `der Generationenkonflikt / die Generationenkonflikte` · `der Nachwuchs` · `die Lebenserwartung` · `der Ruhestand` · `altersgerecht` · `die Altersarmut` · `rüstig` · `die Wertvorstellung / die Wertvorstellungen` · `überliefern` · `zeitgemäß` · `die Kluft / die Klüfte` · `die Großfamilie / die Großfamilien`

### 5. الشرط: falls و sofern و es sei denn — Konditionalsätze II
`b2-05-conditional-clauses`

**القاعدة**
- `falls` (في حال)، `sofern` (بشرط أن): الفعل في الآخر.
- `es sei denn, …` (إلّا إذا) تتبعها جملة رئيسية: `Ich komme, es sei denn, ich bin krank.`
- `vorausgesetzt, dass …` و`angenommen, …`
- الموضوع: التأمينات والعقود.

**الكلمات (15):** `sofern` · `es sei denn` · `vorausgesetzt` · `angenommen` · `die Haftpflichtversicherung / die Haftpflichtversicherungen` · `der Versicherungsfall / die Versicherungsfälle` · `versichern` · `der Beitragssatz / die Beitragssätze` · `haften` · `die Haftung` · `der Schadenersatz` · `abdecken` · `die Klausel / die Klauseln` · `die Vertragslaufzeit / die Vertragslaufzeiten` · `das Kleingedruckte`

## الوحدة 2: المبني للمجهول وبدائله

### 6. Passiv في كل الأزمنة ومع الأفعال المساعدة في الماضي — Passiv: alle Zeiten
`b2-06-passive-all-tenses`

**القاعدة**
- Plusquamperfekt: `war operiert worden`. مع فعل مساعد في الماضي: `musste operiert werden`.
- Perfekt مع فعل مساعد: `hat operiert werden müssen`.
- في الجملة الفرعية: `…, weil er operiert werden musste.`
- الموضوع: الطبّ والعلاج.

**الكلمات (15):** `der Eingriff / die Eingriffe` · `die Narkose / die Narkosen` · `die Diagnose / die Diagnosen` · `diagnostizieren` · `die Genesung` · `genesen` · `der Befund / die Befunde` · `chronisch` · `der Krankheitsverlauf / die Krankheitsverläufe` · `lindern` · `die Nebenwirkung / die Nebenwirkungen` · `ambulant` · `stationär` · `die Vorsorgeuntersuchung / die Vorsorgeuntersuchungen` · `der Facharzt / die Fachärzte`

### 7. بديل Passiv: sein + zu — sein + zu + Infinitiv
`b2-07-sein-zu`

**القاعدة**
- `sein + zu` + مصدر = يمكن أو يجب: `Das ist leicht zu lösen.` = يمكن حلّه. `Die Regeln sind zu beachten.` = يجب.
- السياق يحدّد المعنى: إمكان أم وجوب.
- في الماضي: `Das war nicht zu ändern.`
- الموضوع: التعليمات والأنظمة في العمل.

**الكلمات (15):** `der Arbeitsschutz` · `die Schutzkleidung` · `die Unfallverhütung` · `der Feuerlöscher / die Feuerlöscher` · `der Notausgang / die Notausgänge` · `fahrlässig` · `die Sorgfalt` · `sorgfältig` · `die Anweisung / die Anweisungen` · `anweisen` · `die Zuwiderhandlung / die Zuwiderhandlungen` · `das Betriebsgelände / die Betriebsgelände` · `unverzüglich` · `die Aufsicht` · `beaufsichtigen`

### 8. بديل Passiv: lassen sich و -bar — lassen sich und -bar
`b2-08-lassen-sich`

**القاعدة**
- `sich lassen` + مصدر = يمكن أن يُفعل: `Das Fenster lässt sich öffnen.`
- `-bar`: `Das ist nicht vermeidbar.` = `Das lässt sich nicht vermeiden.`
- أربع صيغ لمعنى واحد: `kann … werden` · `ist zu` · `lässt sich` · `-bar`.
- الموضوع: التقنية والأجهزة الذكية.

**الكلمات (15):** `vermeidbar` · `austauschbar` · `steuerbar` · `der Sensor / die Sensoren` · `steuern` · `die Steuerung / die Steuerungen` · `vernetzt` · `die Vernetzung` · `der Datenschutz` · `verschlüsseln` · `die Fernbedienung / die Fernbedienungen` · `beheben` · `ausgereift` · `die Benutzeroberfläche / die Benutzeroberflächen` · `automatisieren`

### 9. Passiv بلا فاعل — Unpersönliches Passiv
`b2-09-impersonal-passive`

**القاعدة**
- أفعال بلا Akkusativ لها Passiv أيضاً: `Hier wird getanzt.` · `Mir wurde geholfen.`
- الفعل دائماً مع `es` أو بلا فاعل: `Es wurde viel gelacht.`
- Vorgang أم حالة: `Die Tür wird geschlossen / ist geschlossen.`
- الموضوع: الحفلات والمهرجانات.

**الكلمات (15):** `das Festival / die Festivals` · `der Veranstalter / die Veranstalter` · `veranstalten` · `der Andrang` · `ausgelassen` · `der Umzugswagen / die Umzugswagen` · `sich verkleiden` · `traditionell` · `das Brauchtum` · `musizieren` · `feierlich` · `der Auftritt / die Auftritte` · `auftreten` · `der Festwagen / die Festwagen` · `der Trubel`

### 10. bekommen-Passiv: ماذا حصل له؟ — bekommen-Passiv
`b2-10-receive-passive`

**القاعدة**
- `bekommen / kriegen` + Partizip II: التركيز على من يستلم: `Er bekommt das Paket geschickt.`
- Dativ في الجملة العادية يصير فاعلاً: `Man schenkt ihm ein Buch. → Er bekommt ein Buch geschenkt.`
- مستعمل في الكلام اليومي أكثر من النصّ الرسمي.
- الموضوع: الخدمات والتوصيل.

**الكلمات (15):** `aushändigen` · `zustellen` · `die Zustellung / die Zustellungen` · `der Kurier / die Kuriere` · `die Sendungsnummer / die Sendungsnummern` · `die Dienstleistung / die Dienstleistungen` · `der Dienstleister / die Dienstleister` · `der Kundendienst / die Kundendienste` · `beauftragen` · `die Zuverlässigkeit` · `der Aufpreis / die Aufpreise` · `das Entgelt / die Entgelte` · `frankieren` · `das Porto` · `die Abholstation / die Abholstationen`

## الوحدة 3: كلام الآخرين

### 11. Konjunktiv I: المضارع — Indirekte Rede: Gegenwart
`b2-11-konjunktiv-one-present`

**القاعدة**
- الجذر + `-e`: `er habe, er komme, er könne`؛ و`er sei / sie seien`.
- في الأخبار ننقل الكلام بلا حكم: `Der Minister sagt, er habe davon nichts gewusst.`
- مع `dass` أو بلا `dass`، والضمائر تتغيّر.
- الموضوع: الصحافة.

**الكلمات (15):** `der Journalismus` · `die Redaktion / die Redaktionen` · `der Redakteur / die Redakteure` · `die Redakteurin / die Redakteurinnen` · `die Pressefreiheit` · `die Glaubwürdigkeit` · `glaubwürdig` · `verkünden` · `äußern` · `die Äußerung / die Äußerungen` · `der Korrespondent / die Korrespondenten` · `der Leitartikel / die Leitartikel` · `die Auflage / die Auflagen` · `das Boulevardblatt / die Boulevardblätter` · `enthüllen`

### 12. Konjunktiv I: الماضي — Indirekte Rede: Vergangenheit
`b2-12-konjunktiv-one-past`

**القاعدة**
- زمن واحد للماضي: `er habe gesagt` / `er sei gegangen`.
- يقابل Präteritum وPerfekt وPlusquamperfekt في الكلام المباشر.
- Passiv: `Er sei gesehen worden.`
- الموضوع: المحكمة والشهادة.

**الكلمات (15):** `der Angeklagte / die Angeklagten` · `die Anklage / die Anklagen` · `anklagen` · `der Verteidiger / die Verteidiger` · `der Staatsanwalt / die Staatsanwälte` · `die Staatsanwältin / die Staatsanwältinnen` · `das Urteil / die Urteile` · `die Aussage / die Aussagen` · `aussagen` · `gestehen` · `das Geständnis / die Geständnisse` · `leugnen` · `der Freispruch / die Freisprüche` · `freisprechen` · `die Verhandlung / die Verhandlungen`

### 13. نقل الأسئلة والأوامر — Indirekte Fragen und Aufforderungen
`b2-13-reported-questions`

**القاعدة**
- السؤال: `ob` أو كلمة السؤال + Konjunktiv I: `Sie fragte, ob er Zeit habe.`
- الأمر ينقل مع `sollen`، والطلب اللطيف مع `mögen`: `Er sagte, sie solle warten / sie möge warten.`
- تغيير الزمان والمكان: `heute → an diesem Tag`، `hier → dort`.
- الموضوع: المقابلة الوظيفية.

**الكلمات (15):** `der Werdegang / die Werdegänge` · `teamfähig` · `die Teamfähigkeit` · `belastbar` · `die Belastbarkeit` · `die Gehaltsvorstellung / die Gehaltsvorstellungen` · `eigenständig` · `die Flexibilität` · `der Personaler / die Personaler` · `die Zusage / die Zusagen` · `die Absage / die Absagen` · `aufgeschlossen` · `die Einarbeitung` · `der Quereinsteiger / die Quereinsteiger` · `die Probearbeit / die Probearbeiten`

### 14. متى نستعمل Konjunktiv II في النقل؟ — Ersatzformen in der indirekten Rede
`b2-14-reported-substitutes`

**القاعدة**
- إذا تشابه Konjunktiv I مع المضارع نستعمل Konjunktiv II: `sie haben → sie hätten`.
- ومع بقيّة الأفعال `würden` + مصدر: `Sie sagen, sie würden morgen kommen.`
- في الكلام اليومي يكفي المضارع مع `dass`.
- الموضوع: الشائعات والحوار في المجتمع.

**الكلمات (15):** `das Gerücht / die Gerüchte` · `munkeln` · `tratschen` · `der Klatsch` · `weitererzählen` · `missverstehen` · `klarstellen` · `die Richtigstellung / die Richtigstellungen` · `andeuten` · `die Andeutung / die Andeutungen` · `verschweigen` · `bloßstellen` · `der Ruf` · `die Gesprächsrunde / die Gesprächsrunden` · `das Schweigen`

### 15. ذكر المصدر: zufolge و nach و wie — Quellen nennen
`b2-15-citing-sources`

**القاعدة**
- `zufolge` بعد الاسم مع Dativ: `Dem Bericht zufolge …`؛ و`nach` قبله أو بعده: `nach Angaben der Polizei`.
- `wie … berichtet` جملة معترضة، والمعلومة تبقى في Indikativ.
- بعد `laut / zufolge / nach` لا نستعمل Konjunktiv I.
- الموضوع: العلم والدراسات.

**الكلمات (15):** `zufolge` · `die Angabe / die Angaben` · `die Studie / die Studien` · `der Wissenschaftler / die Wissenschaftler` · `die Wissenschaftlerin / die Wissenschaftlerinnen` · `die Stichprobe / die Stichproben` · `der Befragte / die Befragten` · `befragen` · `die Hypothese / die Hypothesen` · `die Erkenntnis / die Erkenntnisse` · `nachweisen` · `die Auswertung / die Auswertungen` · `auswerten` · `das Forschungsergebnis / die Forschungsergebnisse` · `umstritten`

## الوحدة 4: الأفعال المساعدة والتخيّل

### 16. sollen و wollen: ادّعاء وإشاعة — Subjektive Modalverben
`b2-16-subjective-sollen-wollen`

**القاعدة**
- `sollen`: يُقال عنه: `Sie soll reich sein.` و`wollen`: يدّعي عن نفسه: `Er will nichts gesehen haben.`
- في الماضي: الفعل المساعد في المضارع + Infinitiv Perfekt.
- الفرق بين المعنى العادي («يريد») ومعنى الادّعاء من السياق.
- الموضوع: الخداع والاحتيال.

**الكلمات (15):** `der Betrug` · `der Betrüger / die Betrüger` · `betrügen` · `die Täuschung / die Täuschungen` · `täuschen` · `vortäuschen` · `die Masche / die Maschen` · `hereinfallen` · `gutgläubig` · `die Fälschung / die Fälschungen` · `fälschen` · `erschleichen` · `vertrauenswürdig` · `der Hochstapler / die Hochstapler` · `die Ausrede / die Ausreden`

### 17. الافتراض عن الماضي: muss/dürfte/mag gewesen sein — Vermutungen II
`b2-17-subjective-past`

**القاعدة**
- درجات التأكّد: `muss > dürfte > könnte > mag`.
- `mag` = قد يكون صحيحاً، لكن …: `Das mag stimmen, aber …`
- بدائل: `bestimmt, wahrscheinlich, möglicherweise, es ist denkbar, dass`.
- الموضوع: التاريخ والآثار.

**الكلمات (15):** `der Archäologe / die Archäologen` · `die Archäologin / die Archäologinnen` · `die Ausgrabung / die Ausgrabungen` · `ausgraben` · `der Fund / die Funde` · `die Antike` · `der Herrscher / die Herrscher` · `das Reich / die Reiche` · `erobern` · `die Eroberung / die Eroberungen` · `der Untergang / die Untergänge` · `das Altertum` · `das Grab / die Gräber` · `die Schriftrolle / die Schriftrollen` · `überdauern`

### 18. Futur II: سيكون قد انتهى — Futur II
`b2-18-future-two`

**القاعدة**
- `werden` + Partizip II + `haben/sein`: `Bis Montag werde ich alles erledigt haben.`
- غالباً للافتراض عن الماضي: `Er wird den Zug verpasst haben.`
- مع `bis` + وقت في المستقبل.
- الموضوع: الخطط والمشاريع.

**الكلمات (15):** `die Zielsetzung / die Zielsetzungen` · `umsetzen` · `die Umsetzung / die Umsetzungen` · `der Meilenstein / die Meilensteine` · `die Vorbereitung / die Vorbereitungen` · `der Zeitplan / die Zeitpläne` · `das Budget / die Budgets` · `der Aufwand` · `aufwendig` · `koordinieren` · `die Arbeitsteilung` · `zielstrebig` · `der Rückschlag / die Rückschläge` · `voranbringen` · `abschätzen`

### 19. als ob: كأنّ — Irreale Vergleiche
`b2-19-as-if`

**القاعدة**
- `als ob / als wenn` + Konjunktiv II، والفعل في الآخر: `Er tut so, als ob er schliefe.`
- `als` وحدها يأتي بعدها الفعل مباشرة: `…, als wäre nichts passiert.`
- بعد أفعال مثل `es scheint, so tun, sich anhören, aussehen`.
- الموضوع: التمثيل ولغة الجسد.

**الكلمات (15):** `als ob` · `der Gesichtsausdruck / die Gesichtsausdrücke` · `die Mimik` · `die Gestik` · `die Geste / die Gesten` · `die Körpersprache` · `der Blickkontakt / die Blickkontakte` · `nicken` · `sich verstellen` · `nachahmen` · `überspielen` · `die Haltung / die Haltungen` · `erröten` · `zögern` · `das Selbstbewusstsein`

### 20. zu … als dass و beinahe — Irreale Folgen
`b2-20-unreal-consequence`

**القاعدة**
- `zu` + صفة + `als dass` + Konjunktiv II: `Es ist zu kalt, als dass man baden könnte.`
- وإذا كان الفاعل واحداً: `zu kalt, um zu baden`.
- `beinahe / fast` + Konjunktiv II في الماضي: `Ich wäre beinahe gefallen.`
- الموضوع: المغامرة والأخطار في الطبيعة.

**الكلمات (15):** `beinahe` · `abenteuerlustig` · `die Expedition / die Expeditionen` · `die Lawine / die Lawinen` · `die Schlucht / die Schluchten` · `bezwingen` · `der Bergsteiger / die Bergsteiger` · `die Bergung` · `bergen` · `erfrieren` · `ertrinken` · `die Strömung / die Strömungen` · `der Proviant` · `die Ausrüstung / die Ausrüstungen` · `wagen`

## الوحدة 5: الاسم بدل الجملة

### 21. السبب بالاسم: aus و vor و durch — Nominalisierung: Grund
`b2-21-nominal-causal`

**القاعدة**
- `weil … → wegen / aufgrund / infolge` + Genitiv؛ `aus Angst` (سبب إرادي)، `vor Freude` (ردّة فعل).
- الفعل يصير اسماً: `weil die Preise steigen → wegen der steigenden Preise / des Anstiegs der Preise`.
- الأسلوب الاسمي في النصوص الرسمية والأخبار.
- الموضوع: الاقتصاد والأسعار.

**الكلمات (15):** `infolge` · `der Anstieg / die Anstiege` · `ansteigen` · `der Rückgang / die Rückgänge` · `die Inflation` · `die Wirtschaft` · `wirtschaftlich` · `der Wohlstand` · `die Nachfrage / die Nachfragen` · `der Umsatz / die Umsätze` · `der Gewinn / die Gewinne` · `der Verlust / die Verluste` · `die Kaufkraft` · `die Konkurrenz` · `konkurrenzfähig`

### 22. الزمن بالاسم: vor و nach و bei و seit — Nominalisierung: Zeit
`b2-22-nominal-temporal`

**القاعدة**
- `bevor → vor`، `nachdem → nach`، `als/wenn → bei`، `seitdem → seit`، `bis → bis zu`.
- `Nachdem er angekommen war, … → Nach seiner Ankunft …`
- الفاعل يصير Genitiv أو ضمير ملكية.
- الموضوع: السيرة المهنية والدولة.

**الكلمات (15):** `die Gründung / die Gründungen` · `der Gründer / die Gründer` · `die Gründerin / die Gründerinnen` · `die Übernahme / die Übernahmen` · `übernehmen` · `der Amtsantritt / die Amtsantritte` · `die Amtszeit / die Amtszeiten` · `die Ernennung / die Ernennungen` · `ernennen` · `der Rücktritt / die Rücktritte` · `die Beförderung / die Beförderungen` · `befördern` · `die Laufbahn / die Laufbahnen` · `der Nachfolger / die Nachfolger` · `der Vorgänger / die Vorgänger`

### 23. الشرط والتعارض بالاسم: bei و ohne و trotz — Nominalisierung: Bedingung
`b2-23-nominal-conditional`

**القاعدة**
- `wenn → bei`: `Wenn es regnet → Bei Regen`؛ `wenn … nicht → ohne`.
- `obwohl → trotz / ungeachtet` + Genitiv؛ `damit → zu / zwecks`.
- جدول التحويل بين الجملة والاسم.
- الموضوع: الحياة الجامعية والبحث.

**الكلمات (15):** `ungeachtet` · `zwecks` · `die Immatrikulation / die Immatrikulationen` · `die Exmatrikulation / die Exmatrikulationen` · `der Studienabschluss / die Studienabschlüsse` · `die Prüfungsordnung / die Prüfungsordnungen` · `die Regelstudienzeit / die Regelstudienzeiten` · `die Abschlussarbeit / die Abschlussarbeiten` · `der Doktorand / die Doktoranden` · `promovieren` · `die Promotion / die Promotionen` · `die Fakultät / die Fakultäten` · `das Institut / die Institute` · `die Studiengebühr / die Studiengebühren` · `das Nebenfach / die Nebenfächer`

### 24. حروف Genitiv الرسمية: angesichts و anhand و mithilfe — Genitivpräpositionen II
`b2-24-genitive-prepositions-two`

**القاعدة**
- `angesichts` (أمام / نظراً إلى)، `anhand` (بالاستناد إلى)، `mithilfe` (بمساعدة)، `anlässlich` (بمناسبة)، `hinsichtlich` (بخصوص).
- `zugunsten` (لصالح)، `anstelle` (بدلاً من)، `mangels` (لعدم وجود).
- بلا أداة في الجمع نستعمل `von` + Dativ: `anhand von Beispielen`.
- الموضوع: الإدارة والسلطات.

**الكلمات (15):** `angesichts` · `anhand` · `mithilfe` · `anlässlich` · `hinsichtlich` · `zugunsten` · `anstelle` · `mangels` · `die Verwaltung / die Verwaltungen` · `der Antragsteller / die Antragsteller` · `bürokratisch` · `die Bürokratie` · `die Amtssprache / die Amtssprachen` · `der Vordruck / die Vordrucke` · `die Sachbearbeitung / die Sachbearbeitungen`

### 25. أسماء مع أفعال (2) — Nomen-Verb-Verbindungen II
`b2-25-noun-verb-two`

**القاعدة**
- المعنى في الاسم، والفعل للقواعد فقط: `eine Entscheidung treffen = entscheiden`.
- مع حرف جر: `in Betracht ziehen`، `zur Sprache bringen`، `in Kraft treten`.
- بعضها له معنى مبني للمجهول: `Anerkennung finden = anerkannt werden`.
- الموضوع: التفاوض واتّخاذ القرار.

**الكلمات (15):** `eine Entscheidung treffen` · `in Betracht ziehen` · `zur Sprache bringen` · `in Kraft treten` · `Kritik üben` · `Maßnahmen ergreifen` · `zur Folge haben` · `Anerkennung finden` · `Bezug nehmen` · `Vertrauen schenken` · `unter Druck stehen` · `zu Ende bringen` · `verhandeln` · `das Verhandlungsgeschick` · `die Einigung / die Einigungen`

## الوحدة 6: الصفة الموسّعة والجملة الموصولة

### 26. الصفة الموسّعة بـ Partizip I — Erweitertes Partizip I
`b2-26-extended-participle-one`

**القاعدة**
- `Partizip I` + معلومات قبله: `die ständig steigenden Preise` = `die Preise, die ständig steigen`.
- المعنى: فعل يحدث الآن وفاعله هو الاسم نفسه.
- القراءة من الأداة إلى الاسم، ثمّ ما بينهما.
- الموضوع: التغيّرات في المدن والسكن.

**الكلمات (15):** `die Mietpreisbremse / die Mietpreisbremsen` · `die Sanierung / die Sanierungen` · `sanieren` · `die Verdrängung` · `verdrängen` · `der Investor / die Investoren` · `investieren` · `die Investition / die Investitionen` · `die Stadtplanung` · `die Grünfläche / die Grünflächen` · `das Bauvorhaben / die Bauvorhaben` · `der Anwohner / die Anwohner` · `die Bürgerinitiative / die Bürgerinitiativen` · `die Wohnungsnot` · `leer stehend`

### 27. الصفة الموسّعة بـ Partizip II — Erweitertes Partizip II
`b2-27-extended-participle-two`

**القاعدة**
- `die von ihm geschriebenen Briefe` = `die Briefe, die von ihm geschrieben wurden`.
- `zu` + Partizip I للوجوب أو الإمكان: `die zu lösende Aufgabe`.
- التحويل بين الصفة الموسّعة والجملة الموصولة في الاتّجاهين.
- الموضوع: الفنّ والمتاحف.

**الكلمات (15):** `die Skulptur / die Skulpturen` · `der Bildhauer / die Bildhauer` · `die Leinwand / die Leinwände` · `der Maler / die Maler` · `die Malerin / die Malerinnen` · `malerisch` · `das Meisterwerk / die Meisterwerke` · `die Vernissage / die Vernissagen` · `die Galerie / die Galerien` · `der Kunstliebhaber / die Kunstliebhaber` · `die Sammlung / die Sammlungen` · `der Sammler / die Sammler` · `ausstellen` · `die Dauerausstellung / die Dauerausstellungen` · `abstrakt`

### 28. wer … و was …: الموصول العامّ — Relativsätze mit wer, wen, wem
`b2-28-generalizing-relative`

**القاعدة**
- `Wer` = كلّ من: `Wer viel liest, (der) lernt schnell.`
- إذا اختلفت الحالة نذكر الضمير: `Wem das nicht gefällt, der kann gehen.`
- في الأمثال والقواعد العامّة: `Wer zuerst kommt, mahlt zuerst.`
- الموضوع: الأمثال والحكمة.

**الكلمات (15):** `das Sprichwort / die Sprichwörter` · `die Redensart / die Redensarten` · `die Weisheit / die Weisheiten` · `weise` · `sinngemäß` · `wortwörtlich` · `die Lebenserfahrung / die Lebenserfahrungen` · `die Einsicht / die Einsichten` · `einsichtig` · `beherzigen` · `die Geduldsprobe / die Geduldsproben` · `der Übermut` · `übermütig` · `die Vorsicht` · `die Nachsicht`

### 29. البدل: Herr Roth, der Direktor — Apposition
`b2-29-apposition`

**القاعدة**
- اسم يشرح اسماً بين فاصلتين وبنفس الحالة: `mit Frau Kern, der neuen Leiterin,`.
- `als` + اسم: `Ich als Arzt rate dir …` · `ihm als erfahrenem Lehrer`.
- التواريخ: `am Montag, dem 3. Mai`.
- الموضوع: الشخصيات والمؤسّسات.

**الكلمات (15):** `die Leiterin / die Leiterinnen` · `der Geschäftsführer / die Geschäftsführer` · `die Geschäftsführerin / die Geschäftsführerinnen` · `der Vorstand / die Vorstände` · `der Aufsichtsrat / die Aufsichtsräte` · `der Gesellschafter / die Gesellschafter` · `der Schirmherr / die Schirmherren` · `der Preisträger / die Preisträger` · `der Ehrengast / die Ehrengäste` · `die Stiftung / die Stiftungen` · `der Förderer / die Förderer` · `fördern` · `die Förderung / die Förderungen` · `angesehen` · `namhaft`

### 30. صفات مع Dativ أو مع حرف جر — Rektion der Adjektive
`b2-30-adjectives-cases`

**القاعدة**
- مع Dativ: `Das ist mir egal / peinlich / klar.` · `Er ist seinem Vater ähnlich.`
- مع حرف جر: `neidisch auf`، `zuständig für`، `angewiesen auf`، `fähig zu`، `verantwortlich für`.
- `darauf angewiesen sein, dass …`
- الموضوع: المشاعر والعلاقات.

**الكلمات (15):** `ähneln` · `ähnlich sehen` · `peinlich` · `neidisch` · `der Neid` · `die Scham` · `sich schämen` · `empört` · `die Empörung` · `angewiesen` · `fähig` · `gleichgültig` · `die Gleichgültigkeit` · `gerührt` · `die Rührung`

## الوحدة 7: بادئات الأفعال

### 31. البادئات be- و ent- و er- — Untrennbare Präfixe I
`b2-31-prefixes-be-ent-er`

**القاعدة**
- `be-` يجعل الفعل مع Akkusativ: `antworten auf → beantworten`.
- `ent-` ابتعاد أو بداية: `entkommen`، `entstehen`؛ `er-` نتيجة: `erreichen`، `erfinden`.
- غير منفصلة وبلا `ge-`: `hat beantwortet`.
- الموضوع: العمل الإداري والمهام.

**الكلمات (15):** `die Bearbeitung / die Bearbeitungen` · `beantworten` · `begründen` · `die Begründung / die Begründungen` · `bewirken` · `entstehen` · `die Entstehung` · `entkommen` · `entlasten` · `die Entlastung / die Entlastungen` · `entziehen` · `erstellen` · `die Ergänzung / die Ergänzungen` · `erwerben` · `erfassen`

### 32. البادئات ver- و zer- و miss- — Untrennbare Präfixe II
`b2-32-prefixes-ver-zer-miss`

**القاعدة**
- `ver-` تغيّر أو خطأ: `verbessern`، `sich verfahren`؛ `zer-` إلى قطع: `zerreißen`؛ `miss-` سلبي: `misslingen`.
- من الصفة فعل: `länger → verlängern`، `größer → vergrößern`.
- `sich ver-` + فعل = أخطأ: `sich verrechnen`.
- الموضوع: الأخطاء والتحسين.

**الكلمات (15):** `sich verfahren` · `sich verrechnen` · `sich versprechen` · `der Versprecher / die Versprecher` · `verkürzen` · `vereinfachen` · `die Vereinfachung / die Vereinfachungen` · `verschlechtern` · `die Verschlechterung / die Verschlechterungen` · `zerreißen` · `zerfallen` · `misslingen` · `missbrauchen` · `der Missbrauch / die Missbräuche` · `missachten`

### 33. über- و um- و durch- و unter-: منفصل أم لا؟ — Trennbar oder untrennbar
`b2-33-prefixes-variable`

**القاعدة**
- النبر على البادئة = منفصل: `Ich stelle das Auto úm.`؛ النبر على الفعل = غير منفصل: `Er übersétzt den Text.`
- المعنى الحرفي منفصل غالباً، والمجازي غير منفصل.
- `umfahren` بمعنيين: يدهس / يلتفّ حول.
- الموضوع: الترجمة واللغات.

**الكلمات (15):** `die Übersetzung / die Übersetzungen` · `der Übersetzer / die Übersetzer` · `die Übersetzerin / die Übersetzerinnen` · `der Dolmetscher / die Dolmetscher` · `die Dolmetscherin / die Dolmetscherinnen` · `dolmetschen` · `umschreiben` · `die Umschreibung / die Umschreibungen` · `die Unterbrechung / die Unterbrechungen` · `durchblättern` · `umfahren` · `überfliegen` · `mehrsprachig` · `die Mehrsprachigkeit` · `der Wortlaut / die Wortlaute`

### 34. أفعال مع حروف جر (2) — Verben mit Präposition II
`b2-34-verbs-prep-two`

**القاعدة**
- مع Akkusativ: `sich auswirken auf`، `verzichten auf`، `verfügen über`، `zurückführen auf`، `sich einsetzen für`.
- مع Dativ: `beitragen zu`، `sich befassen mit`، `neigen zu`، `abhängen von`.
- مع جملة: `Ich trage dazu bei, dass …`
- الموضوع: البيئة والمسؤولية.

**الكلمات (15):** `beitragen` · `sich auswirken` · `die Auswirkung / die Auswirkungen` · `verzichten` · `der Verzicht` · `verfügen` · `sich einsetzen` · `sich befassen` · `neigen` · `zurückführen` · `verantwortungsvoll` · `das Umweltbewusstsein` · `umweltbewusst` · `die Verschmutzung` · `der Naturschutz`

### 35. الأفعال المنعكسة مع Dativ وضمائر التبادل — Reflexiv und reziprok
`b2-35-reflexive-dative`

**القاعدة**
- Dativ إذا وُجد Akkusativ آخر: `Ich merke mir den Namen.` · `Stell dir vor!`
- التبادل: `einander`، ومع حرف الجر كلمة واحدة: `miteinander`، `voneinander`.
- أفعال لازمة الانعكاس: `sich etwas vornehmen`، `sich weigern`.
- الموضوع: الذاكرة والتعلّم.

**الكلمات (15):** `sich merken` · `sich vornehmen` · `sich weigern` · `sich aneignen` · `einander` · `miteinander` · `voneinander` · `das Gedächtnis / die Gedächtnisse` · `das Erinnerungsvermögen` · `vergesslich` · `die Vergesslichkeit` · `einprägen` · `die Eselsbrücke / die Eselsbrücken` · `begreifen` · `die Konzentration`

## الوحدة 8: بناء الجملة

### 36. كلمة es: متى تبقى ومتى تُحذف؟ — Das Wort „es“
`b2-36-functions-of-es`

**القاعدة**
- ضمير، أو فاعل شكلي: `Es regnet.` · `Es geht um …` (لا يُحذف).
- تمهيد لجملة: `Es freut mich, dass …`، ويُحذف إذا بدأت الجملة الفرعية: `Dass du kommst, freut mich.`
- حافظ مكان في أوّل الجملة: `Es kamen viele Gäste. → Viele Gäste kamen.`
- الموضوع: الطقس والظواهر الطبيعية.

**الكلمات (15):** `dämmern` · `die Dämmerung` · `hageln` · `der Hagel` · `donnern` · `der Orkan / die Orkane` · `das Erdbeben / die Erdbeben` · `der Vulkan / die Vulkane` · `der Ausbruch / die Ausbrüche` · `die Naturgewalt / die Naturgewalten` · `die Vorhersage / die Vorhersagen` · `vorhersagen` · `der Wetterumschwung / die Wetterumschwünge` · `schwül` · `die Luftfeuchtigkeit`

### 37. ترتيب وسط الجملة — Wortstellung im Mittelfeld
`b2-37-middle-field`

**القاعدة**
- الضمائر قبل الأسماء، وDativ قبل Akkusativ: `Ich gebe dem Mann das Buch.` لكن `Ich gebe es ihm.`
- المعلوم قبل الجديد: `das Buch` مبكّراً، و`ein Buch` متأخّراً.
- الظروف بترتيب `TeKaMoLo`، والتأكيد يغيّر الترتيب.
- الموضوع: الأسرة الحديثة والأدوار.

**الكلمات (15):** `die Patchworkfamilie / die Patchworkfamilien` · `alleinerziehend` · `das Sorgerecht` · `adoptieren` · `die Adoption / die Adoptionen` · `das Adoptivkind / die Adoptivkinder` · `die Rollenverteilung / die Rollenverteilungen` · `das Rollenbild / die Rollenbilder` · `der Haushaltsplan / die Haushaltspläne` · `die Kindererziehung` · `die Vereinbarkeit` · `die Doppelbelastung / die Doppelbelastungen` · `gleichgestellt` · `die Geborgenheit` · `geborgen`

### 38. ما بعد نهاية الجملة — Das Nachfeld
`b2-38-after-field`

**القاعدة**
- المقارنة تأتي بعد الفعل الأخير: `Er hat mehr gegessen als ich.`
- الجمل الفرعية الطويلة والقوائم في الآخر لتسهيل الفهم.
- في الكلام: `Ich bin gestern angekommen mit dem Zug.` (عامّي).
- الموضوع: الرياضة والأرقام القياسية.

**الكلمات (15):** `das Spitzenniveau` · `der Profisportler / die Profisportler` · `der Amateur / die Amateure` · `das Doping` · `gedopt` · `der Wettbewerb / die Wettbewerbe` · `überlegen` · `unterlegen` · `der Ehrgeiz` · `der Teamgeist` · `die Fairness` · `fair` · `die Spielregel / die Spielregeln` · `anfeuern` · `der Anhänger / die Anhänger`

### 39. النفي وأماكن nicht — Negation
`b2-39-negation`

**القاعدة**
- `nicht` تنفي الجملة (قرب الآخر) أو كلمة واحدة (قبلها مباشرة): `Nicht er kommt, sondern sie.`
- كلمات النفي: `weder`، `kaum`، `keinesfalls`، `keineswegs`، `nirgends`، `niemals`.
- البادئات `un-`، `miss-`، `in-`، `a-`؛ والنهايات `-los`، `-frei`.
- الموضوع: المحظورات والمحرّمات الاجتماعية.

**الكلمات (15):** `keinesfalls` · `keineswegs` · `nirgendwo` · `niemals` · `das Tabu / die Tabus` · `tabuisieren` · `das Fehlverhalten` · `verpönt` · `unangebracht` · `angebracht` · `die Umgangsform / die Umgangsformen` · `unsittlich` · `die Hemmung / die Hemmungen` · `hemmungslos` · `der Anstand`

### 40. كلمات صغيرة: ja و doch و halt و eben — Modalpartikeln
`b2-40-modal-particles`

**القاعدة**
- `ja`: معلومة معروفة؛ `doch`: إقناع أو تذكير؛ `halt / eben`: لا يمكن تغييره؛ `wohl`: ظنّ؛ `denn` في السؤال: اهتمام.
- بلا نبر، وفي وسط الجملة، ولا تأتي أوّلاً.
- تغيّر النبرة لا المعنى: `Komm mal her!` ألطف من `Komm her!`
- الموضوع: اللغة المحكية واللهجات.

**الكلمات (15):** `halt` · `eben` · `der Dialekt / die Dialekte` · `die Mundart / die Mundarten` · `die Umgangssprache / die Umgangssprachen` · `umgangssprachlich` · `die Hochsprache / die Hochsprachen` · `der Akzent / die Akzente` · `der Tonfall` · `die Betonung / die Betonungen` · `betonen` · `nuscheln` · `plaudern` · `das Geplauder` · `der Wortschatz / die Wortschätze`

## الوحدة 9: المصدر والمقارنة

### 41. المصدر في الماضي وPassiv — Infinitiv Perfekt und Passiv
`b2-41-infinitive-perfect-passive`

**القاعدة**
- الماضي: `Ich freue mich, dich getroffen zu haben.` · `angekommen zu sein`.
- Passiv: `Er hofft, eingeladen zu werden.`
- الزمن يُفهم بالنسبة إلى الجملة الرئيسية.
- الموضوع: الندم والاعتذار والتصالح.

**الكلمات (15):** `der Entschluss / die Entschlüsse` · `sich entschließen` · `verzeihen` · `die Verzeihung` · `die Versöhnung / die Versöhnungen` · `das Gewissen / die Gewissen` · `gewissenhaft` · `wiedergutmachen` · `die Wiedergutmachung` · `kränken` · `die Kränkung / die Kränkungen` · `einlenken` · `der Groll` · `aufrichtig` · `die Aufrichtigkeit`

### 42. haben + zu و brauchen + zu — haben/sein/brauchen + zu
`b2-42-haben-zu-brauchen`

**القاعدة**
- `haben + zu` = يجب (نشِط): `Sie haben die Regeln zu beachten.` و`sein + zu` = يجب / يمكن (مبني للمجهول).
- `nichts zu … haben`: `Du hast hier nichts zu suchen.`
- `brauchen` مع نفي أو `nur` يليه `zu`.
- الموضوع: الجيش والخدمة المدنية والواجبات.

**الكلمات (15):** `verpflichten` · `der Zivildienst` · `der Freiwilligendienst / die Freiwilligendienste` · `der Freiwillige / die Freiwilligen` · `die Bundeswehr` · `die Wehrpflicht` · `der Einsatz / die Einsätze` · `der Katastrophenschutz` · `der Rettungsdienst / die Rettungsdienste` · `der Sanitäter / die Sanitäter` · `die Sanitäterin / die Sanitäterinnen` · `die Einsatzkraft / die Einsatzkräfte` · `sich melden` · `die Bereitschaft` · `evakuieren`

### 43. مقارنات متقدّمة: je nachdem و so … wie möglich — Vergleiche II
`b2-43-comparisons`

**القاعدة**
- `je nachdem, ob / wie …`: بحسب: `Je nachdem, wie das Wetter wird, gehen wir.`
- `so … wie möglich`، `immer` + Komparativ، `umso … als`: `umso besser, als …`
- المقارنة المطلقة: `eine ältere Dame` (ليست شابّة).
- الموضوع: السلع والجودة والأسعار.

**الكلمات (15):** `je nachdem` · `umso` · `hochwertig` · `minderwertig` · `erschwinglich` · `kostspielig` · `das Preis-Leistungs-Verhältnis / die Preis-Leistungs-Verhältnisse` · `der Testsieger / die Testsieger` · `das Gütesiegel / die Gütesiegel` · `langlebig` · `die Langlebigkeit` · `vergleichbar` · `die Auswahl` · `gleichwertig` · `die Wegwerfgesellschaft / die Wegwerfgesellschaften`

### 44. selbst wenn و auch wenn و wie … auch — Irrelevanzsätze
`b2-44-concessive-conditional`

**القاعدة**
- `selbst wenn / auch wenn` = حتى لو: `Selbst wenn es regnet, gehe ich.`
- `wie … auch (immer)`، `was … auch`، `egal, ob …`: مهما.
- بعدها تبقى الجملة الرئيسية بترتيبها العادي غالباً: `Wie teuer es auch ist, ich kaufe es.`
- الموضوع: الإصرار والنجاح رغم الصعوبات.

**الكلمات (15):** `selbst wenn` · `wie auch immer` · `die Hartnäckigkeit` · `hartnäckig` · `beharrlich` · `das Durchhaltevermögen` · `die Niedergeschlagenheit` · `niedergeschlagen` · `überwinden` · `die Überwindung` · `das Hindernis / die Hindernisse` · `scheitern` · `ermutigen` · `die Ermutigung / die Ermutigungen` · `entmutigen`

### 45. الوسيلة: dadurch, dass و indem و durch — Modalsätze
`b2-45-modal-clauses`

**القاعدة**
- `dadurch, dass …` و`indem …` بنفس المعنى؛ والصيغة الاسمية مع `durch`: `durch regelmäßiges Üben`.
- `ohne dass` و`anstatt dass` عند اختلاف الفاعل: `Er ging, ohne dass ich es merkte.`
- `so …, dass` و`derart …, dass` للدرجة.
- الموضوع: التغذية وصناعة الطعام.

**الكلمات (15):** `ohne dass` · `anstatt dass` · `derart` · `das Lebensmittelgesetz / die Lebensmittelgesetze` · `der Zusatzstoff / die Zusatzstoffe` · `der Farbstoff / die Farbstoffe` · `der Geschmacksverstärker / die Geschmacksverstärker` · `das Konservierungsmittel / die Konservierungsmittel` · `haltbar` · `die Haltbarkeit` · `die Zutatenliste / die Zutatenlisten` · `die Massentierhaltung` · `artgerecht` · `der Schlachthof / die Schlachthöfe` · `die Mangelernährung`

## الوحدة 10: بناء الكلمات

### 46. أسماء بلا نهاية: der Flug و das Gute — Nominalisierung ohne Suffix
`b2-46-nouns-from-adjectives`

**القاعدة**
- من جذر الفعل: `fliegen → der Flug`، `springen → der Sprung` (مذكّر غالباً، مع تغيّر الحرف).
- `Ge-…-e` لتكرار مزعج: `das Gerede`؛ و`-e` من الصفة: `groß → die Größe`.
- `das` + صفة: `das Wesentliche`.
- الموضوع: الحركة والفضاء.

**الكلمات (15):** `der Sprung / die Sprünge` · `der Schwung / die Schwünge` · `der Griff / die Griffe` · `der Wurf / die Würfe` · `das Gerede` · `die Höhe / die Höhen` · `die Tiefe / die Tiefen` · `die Breite / die Breiten` · `das Weltall` · `die Raumfahrt` · `der Astronaut / die Astronauten` · `die Astronautin / die Astronautinnen` · `der Satellit / die Satelliten` · `die Umlaufbahn / die Umlaufbahnen` · `die Schwerkraft`

### 47. نهايات دولية: -tion و -tät و -ismus — Fremdwörter und ihre Suffixe
`b2-47-foreign-suffixes`

**القاعدة**
- `-tion, -tät, -ie, -ik, -ur, -enz` مؤنّثة: `die Reaktion, die Kreativität`.
- `-ismus, -or, -ant, -ent` مذكّرة: `der Optimismus, der Konsument`؛ و`-ment, -um` محايدة.
- الأفعال بـ`-ieren` بلا `ge-`: `hat reagiert`.
- الموضوع: علم النفس والشخصية.

**الكلمات (15):** `die Reaktion / die Reaktionen` · `reagieren` · `die Kreativität` · `der Optimismus` · `optimistisch` · `der Pessimismus` · `pessimistisch` · `der Egoismus` · `egoistisch` · `der Egoist / die Egoisten` · `die Intelligenz` · `intelligent` · `die Motivation` · `motivieren` · `das Temperament / die Temperamente`

### 48. صفات مركّبة: -reich و -arm و -wert و -mäßig — Adjektivbildung II
`b2-48-adjective-suffixes-two`

**القاعدة**
- `-reich / -voll` فيه الكثير، `-arm` فيه القليل، `-frei / -los` بلا: `fettarm`، `sinnvoll`، `alkoholfrei`.
- `-wert` يستحقّ: `sehenswert`؛ `-mäßig` من حيث: `gefühlsmäßig`؛ `-haft`: `fehlerhaft`.
- `-fähig, -bereit, -süchtig`.
- الموضوع: السياحة والسفر المسؤول.

**الكلمات (15):** `sehenswert` · `lesenswert` · `empfehlenswert` · `sinnvoll` · `ereignisreich` · `abwechslungsreich` · `fehlerhaft` · `die Regelmäßigkeit` · `reiselustig` · `der Massentourismus` · `überlaufen` · `der Pauschaltourist / die Pauschaltouristen` · `unberührt` · `erkunden` · `die Entdeckungsreise / die Entdeckungsreisen`

### 49. كلمات طويلة واختصارات — Komplexe Komposita und Kurzwörter
`b2-49-shortening-compounds`

**القاعدة**
- نقرأ الكلمة من الآخر: `Krankenversicherungskarte` = بطاقة + تأمين + مرضى.
- الاختصارات: الأداة من الكلمة الأخيرة: `die EU`، `der Lkw`، `die GmbH`؛ والجمع غالباً `-s`.
- كلمات مقصوصة: `die Uni`، `der Azubi`، `das Abo`.
- الموضوع: أوروبا والمؤسّسات.

**الكلمات (15):** `die Europäische Union` · `der Mitgliedsstaat / die Mitgliedsstaaten` · `die Währung / die Währungen` · `der Binnenmarkt / die Binnenmärkte` · `das Abkommen / die Abkommen` · `das Bündnis / die Bündnisse` · `die Grenzkontrolle / die Grenzkontrollen` · `der Grenzübergang / die Grenzübergänge` · `die Freizügigkeit` · `die Außenpolitik` · `der Botschafter / die Botschafter` · `die Botschafterin / die Botschafterinnen` · `die Verfassung / die Verfassungen` · `die Vereinigung / die Vereinigungen` · `beitreten`

### 50. تعابير وصور — Redewendungen
`b2-50-idioms`

**القاعدة**
- التعبير وحدة واحدة ومعناه ليس مجموع كلماته: `die Daumen drücken`.
- ننتبه إلى المستوى: محكيّ أم عامّ؟ ولا نستعمله في رسالة رسمية.
- نتعلّمه مع موقف ومثال، لا بالترجمة الحرفية.
- الموضوع: صور من الجسد والحيوان.

**الكلمات (15):** `die Daumen drücken` · `ins Wasser fallen` · `die Nase voll haben` · `auf den Arm nehmen` · `den Faden verlieren` · `ein Auge zudrücken` · `kalte Füße bekommen` · `unter vier Augen` · `Schwein haben` · `Tomaten auf den Augen haben` · `aus allen Wolken fallen` · `den Kopf in den Sand stecken` · `das Eis brechen` · `auf Wolke sieben` · `um den heißen Brei reden`

## الوحدة 11: الكتابة والعرض

### 51. وصف رسم بياني — Grafiken beschreiben
`b2-51-describing-graphs`

**القاعدة**
- المقدّمة: `Die Grafik zeigt …`، `Die Daten stammen aus …`.
- التطوّر: `steigen um / auf`، `sinken von … auf`، `sich verdoppeln`، `gleich bleiben`.
- المقارنة: `doppelt so viele wie`، `im Vergleich zu`، `den größten Anteil haben`.
- الموضوع: الإحصاء والسكّان.

**الكلمات (15):** `die Grafik / die Grafiken` · `das Diagramm / die Diagramme` · `die Statistik / die Statistiken` · `das Kreisdiagramm / die Kreisdiagramme` · `das Säulendiagramm / die Säulendiagramme` · `der Anteil / die Anteile` · `der Durchschnitt / die Durchschnitte` · `durchschnittlich` · `sich verdoppeln` · `die Verdopplung / die Verdopplungen` · `schrumpfen` · `die Zunahme / die Zunahmen` · `die Abnahme / die Abnahmen` · `veranschaulichen` · `der Schwerpunkt / die Schwerpunkte`

### 52. كتابة رأي مفصّل — Die Erörterung
`b2-52-opinion-essay`

**القاعدة**
- البناء: مقدّمة، حجج مع وضدّ بترتيب الأهمّية، أمثلة، خاتمة برأي واضح.
- `Für … spricht, dass …` · `Dagegen lässt sich einwenden, dass …` · `Im Großen und Ganzen …`
- كلّ حجّة: ادّعاء ← تعليل ← مثال.
- الموضوع: وسائل التواصل والشباب.

**الكلمات (15):** `die Erörterung / die Erörterungen` · `erörtern` · `einwenden` · `die Schlussfolgerung / die Schlussfolgerungen` · `schlussfolgern` · `die These / die Thesen` · `stichhaltig` · `der Suchtfaktor / die Suchtfaktoren` · `süchtig` · `die Sucht / die Süchte` · `das Cybermobbing` · `mobben` · `die Privatsphäre` · `der Influencer / die Influencer` · `die Bildschirmzeit / die Bildschirmzeiten`

### 53. شكوى رسمية بحزم ولباقة — Die formelle Beschwerde
`b2-53-formal-complaint-two`

**القاعدة**
- البناء: السبب، ما حدث، العواقب، الطلب، المهلة.
- التدرّج: `Ich bitte Sie …` ← `Ich erwarte …` ← `Ich sehe mich gezwungen, …`
- Nominalstil وPassiv للموضوعية: `Die Lieferung erfolgte erst nach drei Wochen.`
- الموضوع: حقوق المسافر والمستأجر.

**الكلمات (15):** `der Beschwerdebrief / die Beschwerdebriefe` · `bemängeln` · `beanstanden` · `die Beanstandung / die Beanstandungen` · `entschädigen` · `sich gezwungen sehen` · `rechtliche Schritte` · `der Rechtsanwalt / die Rechtsanwälte` · `die Rechtsanwältin / die Rechtsanwältinnen` · `die Zumutung / die Zumutungen` · `unzumutbar` · `zumutbar` · `die Mietminderung / die Mietminderungen` · `die Nachbesserung / die Nachbesserungen` · `erfolgen`

### 54. العرض أمام الجمهور — Präsentieren
`b2-54-presentations`

**القاعدة**
- الافتتاح والخطّة: `Mein Vortrag gliedert sich in drei Teile.`
- الانتقال: `Damit komme ich zum nächsten Punkt.` والردّ على الأسئلة: `Darauf gehe ich später ein.`
- الخاتمة: تلخيص، ثمّ شكر، ثمّ أسئلة.
- الموضوع: الابتكار والشركات الناشئة.

**الكلمات (15):** `der Vortrag / die Vorträge` · `vortragen` · `sich gliedern` · `die Gliederung / die Gliederungen` · `eingehen auf` · `der Überblick / die Überblicke` · `die Folie / die Folien` · `die Stichwortkarte / die Stichwortkarten` · `das Lampenfieber` · `der Zuhörer / die Zuhörer` · `die Zuhörerin / die Zuhörerinnen` · `das Start-up / die Start-ups` · `die Innovation / die Innovationen` · `innovativ` · `die Marktlücke / die Marktlücken`

### 55. الأسلوب: رسمي أم محكيّ؟ — Stilebenen und Zusammenfassung
`b2-55-register-summary`

**القاعدة**
- نفس المعنى بمستويات: `kriegen / bekommen / erhalten`.
- التلخيص: بلا رأي، في المضارع، وبكلماتك: `Der Text handelt von …` · `Der Autor vertritt die Meinung, …`
- مراجعة المستوى: Verbalstil وNominalstil.
- الموضوع: التعلّم مدى الحياة.

**الكلمات (15):** `die Zusammenfassung / die Zusammenfassungen` · `zusammenfassen` · `wiedergeben` · `der Stil / die Stile` · `stilistisch` · `gehoben` · `die Erwachsenenbildung` · `lebenslang` · `sich fortbilden` · `die Fortbildung / die Fortbildungen` · `der Bildungsweg / die Bildungswege` · `bildungsfern` · `die Allgemeinbildung` · `das Fachwissen` · `der Lernerfolg / die Lernerfolge`

## مؤجَّل إلى C1

الروابط الرسمية (`insofern`، `geschweige denn`)، والشرط بلا `wenn` في كل أشكاله، وKonjunktiv I للتمنّي والتعليمات (`Man nehme …`)، وحروف الجر النادرة (`kraft`، `seitens`)، والصفة الموسّعة المتعدّدة الأجزاء، والسخرية والتلميح، والأسلوب العلمي والأدبي.

## نقاط مفتوحة للمراجعة

1. **عدد الكلمات في الدرس:** 15 كلمة (55 × 15 = 825)، أي أقلّ من B1 (18) لأنّ الدروس أكثر.
2. **هيكل الامتحانات:** 110 أسئلة (سؤالان لكل درس) امتحان طويل. البديل: سؤال واحد لكل درس في كل امتحان (55 سؤالاً)، مع تغطية الكلمات على مجموع الامتحانات.
3. **التعابير الثابتة** (الدرسان 25 و50): تُحسب كل عبارة كلمة واحدة، كما في B1.
4. **كلمات من عائلة واحدة** (`reagieren / die Reaktion`): تُحسب كلمتين. إذا رآها الشريك سهلة نعوّض إحداهما.
5. **المواضيع الحسّاسة** (المحكمة، السياسة، الجيش، الإدمان): الأمثلة محايدة، والأسماء والمؤسّسات خيالية.
