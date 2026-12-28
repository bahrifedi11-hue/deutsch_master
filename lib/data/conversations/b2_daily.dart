import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// مواضيع B2 متاع كل نهار (وحدة B2 برك): مع الـ12 الأوائل، موضوع لكل نهار
/// من الـ98 متاع المستوى (`docs/daily_content_plan.md`).
const b2DailyConversations = [
  ConversationTopic(
    id: 'conv-b2-four-day-week',
    titleGerman: 'Die Vier-Tage-Woche',
    title: 'أسبوع العمل من أربعة أيام',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Verena',
            'Hast du gehört, dass die Geschäftsleitung über eine Vier-Tage-Woche nachdenkt?',
            'هل سمعت أن الإدارة تفكّر في أسبوع عمل من أربعة أيام؟',
          ),
          DialogueLine(
            'Tarik',
            'Ja, und ehrlich gesagt bin ich hin- und hergerissen.',
            'نعم، وبصراحة أنا متردّد بين الرأيين.',
          ),
          DialogueLine(
            'Verena',
            'Wieso das denn? Ein freier Tag mehr klingt doch verlockend!',
            'لماذا؟ يوم عطلة إضافي يبدو مغرياً!',
          ),
          DialogueLine(
            'Tarik',
            'Schon, aber wenn die Arbeitsmenge gleich bleibt, steigt der Druck an den übrigen Tagen.',
            'صحيح، لكن إذا بقيت كمية العمل نفسها، يزداد الضغط في الأيام الباقية.',
          ),
          DialogueLine(
            'Verena',
            'Studien zufolge sind ausgeruhte Mitarbeiter allerdings deutlich produktiver.',
            'لكن الدراسات تقول إن الموظفين المرتاحين أكثر إنتاجاً بوضوح.',
          ),
          DialogueLine(
            'Tarik',
            'Das mag für Bürojobs gelten. Im Kundendienst muss trotzdem jemand ans Telefon gehen.',
            'قد يصحّ هذا على العمل المكتبي. أمّا في خدمة الزبائن فلا بدّ أن يردّ أحد على الهاتف.',
          ),
          DialogueLine(
            'Verena',
            'Dafür gäbe es ja versetzte freie Tage, sodass immer jemand erreichbar ist.',
            'لهذا يمكن توزيع أيام العطلة بحيث يكون هناك دائماً من يردّ.',
          ),
          DialogueLine(
            'Tarik',
            'Einverstanden, solange wir es erst ein halbes Jahr lang testen.',
            'موافق، بشرط أن نجرّبه أولاً نصف سنة.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich würde lieber kürzer arbeiten, auch wenn ich dafür weniger verdiene.',
            'أفضّل أن أعمل وقتاً أقل ولو كسبت أقل.',
          ),
          Phrase(
            'Die Arbeitszeit sagt wenig über die Leistung aus.',
            'وقت العمل لا يدلّ كثيراً على الأداء.',
          ),
          Phrase(
            'Bei vollem Lohnausgleich spricht kaum etwas dagegen.',
            'إذا بقي الأجر كاملاً، فلا يكاد يوجد مانع.',
          ),
          Phrase(
            'Nicht jede Branche lässt sich über einen Kamm scheren.',
            'لا يمكن معاملة كل القطاعات بالطريقة نفسها.',
          ),
          Phrase(
            'Unnötige Besprechungen sind der größte Zeitfresser.',
            'الاجتماعات غير الضرورية أكثر ما يضيّع الوقت.',
          ),
          Phrase(
            'Der Betriebsrat muss der Regelung zustimmen.',
            'يجب أن يوافق مجلس الموظفين على هذا النظام.',
          ),
          Phrase(
            'Für Eltern wäre das eine enorme Entlastung.',
            'سيكون هذا تخفيفاً كبيراً على الآباء والأمهات.',
          ),
          Phrase(
            'Zehn Stunden am Stück halte ich nicht durch.',
            'لا أتحمّل عشر ساعات متواصلة.',
          ),
          Phrase(
            'Man müsste die Aufgaben neu verteilen.',
            'ينبغي توزيع المهام من جديد.',
          ),
          Phrase(
            'Am Ende zählt, ob die Ergebnisse stimmen.',
            'المهمّ في النهاية أن تكون النتائج جيدة.',
          ),
        ],
        questions: [
          Phrase(
            'Was würden Sie mit einem zusätzlichen freien Tag anfangen?',
            'ماذا ستفعل بيوم عطلة إضافي؟',
          ),
          Phrase(
            'Welche Berufe eignen sich Ihrer Ansicht nach nicht für dieses Modell?',
            'أي المهن لا يناسبها هذا النظام في رأيك؟',
          ),
          Phrase(
            'Würden Sie für mehr Freizeit auf einen Teil Ihres Gehalts verzichten?',
            'هل تتخلّى عن جزء من راتبك مقابل وقت فراغ أكثر؟',
          ),
          Phrase(
            'Wie sind die Arbeitszeiten in Ihrem Heimatland geregelt?',
            'كيف تُنظَّم أوقات العمل في بلدك؟',
          ),
          Phrase(
            'Woran merken Sie, dass Sie zu viel arbeiten?',
            'كيف تلاحظ أنك تعمل أكثر من اللازم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-burnout',
    titleGerman: 'Kurz vor dem Burn-out',
    title: 'على حافة الإنهاك',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Kerstin',
            'Du siehst erschöpft aus. Wann hattest du zuletzt ein freies Wochenende?',
            'تبدو مرهقاً. متى كانت آخر عطلة أسبوع لك بلا عمل؟',
          ),
          DialogueLine(
            'Malik',
            'Keine Ahnung, im September vielleicht. Das Projekt lässt mir keine Luft.',
            'لا أعرف، ربما في سبتمبر. المشروع لا يترك لي أي راحة.',
          ),
          DialogueLine(
            'Kerstin',
            'Schläfst du wenigstens ordentlich?',
            'هل تنام جيداً على الأقل؟',
          ),
          DialogueLine(
            'Malik',
            'Ich wache um vier auf und gehe im Kopf Listen durch. Danach ist an Schlaf nicht mehr zu denken.',
            'أستيقظ في الرابعة وأراجع قوائم في رأسي. بعدها لا يمكن أن أعود إلى النوم.',
          ),
          DialogueLine(
            'Kerstin',
            'Das sind Warnzeichen, die du nicht herunterspielen solltest.',
            'هذه علامات إنذار لا ينبغي أن تقلّل من شأنها.',
          ),
          DialogueLine(
            'Malik',
            'Wenn ich jetzt ausfalle, bricht alles zusammen.',
            'إذا غبت الآن ينهار كل شيء.',
          ),
          DialogueLine(
            'Kerstin',
            'Niemand ist unersetzlich. Deine Gesundheit dagegen schon.',
            'لا أحد لا يُعوَّض. أمّا صحّتك فلا تُعوَّض.',
          ),
          DialogueLine(
            'Malik',
            'Vielleicht hast du recht. Ich spreche morgen mit der Betriebsärztin.',
            'ربما أنت على حق. سأتحدّث غداً مع طبيبة الشركة.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich fühle mich seit Wochen innerlich leer.',
            'أشعر منذ أسابيع بفراغ في داخلي.',
          ),
          Phrase(
            'Abschalten fällt mir zunehmend schwer.',
            'صار من الصعب عليّ أكثر فأكثر أن أنسى العمل.',
          ),
          Phrase(
            'Es ist kein Zeichen von Schwäche, um Unterstützung zu bitten.',
            'طلب المساعدة ليس علامة ضعف.',
          ),
          Phrase(
            'Ich muss lernen, Aufgaben abzugeben.',
            'عليّ أن أتعلّم أن أترك مهامّ لغيري.',
          ),
          Phrase(
            'Nach Feierabend bleibt das Diensthandy aus.',
            'بعد الدوام يبقى هاتف العمل مغلقاً.',
          ),
          Phrase(
            'Die Ärztin hat mich für drei Wochen krankgeschrieben.',
            'أعطتني الطبيبة إجازة مرضية لثلاثة أسابيع.',
          ),
          Phrase(
            'Ich hatte meine Grenzen längst überschritten.',
            'كنت قد تجاوزت حدودي منذ زمن.',
          ),
          Phrase(
            'Regelmäßige Bewegung hilft mir, den Kopf freizubekommen.',
            'الحركة المنتظمة تساعدني على تصفية ذهني.',
          ),
          Phrase(
            'Die Rückkehr in den Beruf erfolgt schrittweise.',
            'تكون العودة إلى العمل خطوة بخطوة.',
          ),
          Phrase(
            'Mein Umfeld hat es früher bemerkt als ich selbst.',
            'لاحظ من حولي ذلك قبل أن ألاحظه أنا.',
          ),
        ],
        questions: [
          Phrase(
            'Wie schaffen Sie es, nach der Arbeit abzuschalten?',
            'كيف تنجح في نسيان العمل بعد الدوام؟',
          ),
          Phrase(
            'Wer trägt die Verantwortung für Überlastung: der Einzelne oder das Unternehmen?',
            'من المسؤول عن الإرهاق: الفرد أم الشركة؟',
          ),
          Phrase(
            'Was würden Sie einem Freund raten, der ständig überarbeitet ist?',
            'بماذا تنصح صديقاً مرهقاً دائماً من العمل؟',
          ),
          Phrase(
            'Wird in Ihrer Umgebung offen über seelische Belastungen gesprochen?',
            'هل يتكلّم الناس من حولك بصراحة عن الضغوط النفسية؟',
          ),
          Phrase(
            'Welche Warnsignale nehmen Sie bei sich selbst ernst?',
            'أي علامات إنذار تأخذها بجدّية عند نفسك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-criticism',
    titleGerman: 'Kritik, die weiterhilft',
    title: 'نقد يفيد',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Frau Behrend',
            'Setzen Sie sich doch. Ich möchte mit Ihnen über Ihren Bericht sprechen.',
            'تفضّل بالجلوس. أودّ أن أتحدّث معك عن تقريرك.',
          ),
          DialogueLine(
            'Omar',
            'Gern. War etwas nicht in Ordnung?',
            'بكل سرور. هل كان هناك خطأ؟',
          ),
          DialogueLine(
            'Frau Behrend',
            'Inhaltlich ist er überzeugend. Mir fehlt allerdings ein roter Faden.',
            'المضمون مقنع. لكني لا أجد فيه خيطاً يربط الأفكار.',
          ),
          DialogueLine(
            'Omar',
            'Könnten Sie mir eine Stelle nennen, an der das besonders auffällt?',
            'هل يمكنك أن تذكري لي موضعاً يظهر فيه ذلك بوضوح؟',
          ),
          DialogueLine(
            'Frau Behrend',
            'Im dritten Kapitel springen Sie von den Kosten zu den Kunden und wieder zurück.',
            'في الفصل الثالث تنتقل من التكاليف إلى الزبائن ثم تعود.',
          ),
          DialogueLine(
            'Omar',
            'Stimmt, das ist mir beim Schreiben gar nicht aufgefallen.',
            'صحيح، لم أنتبه إلى ذلك أبداً أثناء الكتابة.',
          ),
          DialogueLine(
            'Frau Behrend',
            'Das passiert jedem. Eine Gliederung vorab hätte geholfen.',
            'هذا يحدث للجميع. كان مخطّط مسبق سيساعد.',
          ),
          DialogueLine(
            'Omar',
            'Danke für die offenen Worte. Ich überarbeite ihn bis Donnerstag.',
            'شكراً على صراحتك. سأراجعه حتى يوم الخميس.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich nehme Ihre Anmerkungen gern auf.',
            'أتقبّل ملاحظاتك بسرور.',
          ),
          Phrase(
            'Kritik sollte sich auf die Sache beziehen, nicht auf die Person.',
            'ينبغي أن يتعلّق النقد بالموضوع لا بالشخص.',
          ),
          Phrase(
            'Mit pauschalen Vorwürfen kann ich nichts anfangen.',
            'لا تفيدني الاتهامات العامة في شيء.',
          ),
          Phrase(
            'Darf ich kurz erklären, wie es dazu kam?',
            'هل تسمح لي أن أشرح باختصار كيف حدث ذلك؟',
          ),
          Phrase(
            'Im ersten Moment habe ich mich angegriffen gefühlt.',
            'شعرت في اللحظة الأولى بأني أتعرّض لهجوم.',
          ),
          Phrase('Loben Sie auch, was gelungen ist.', 'امدح أيضاً ما نجح.'),
          Phrase(
            'Ein ehrliches Wort ist mir lieber als falsche Höflichkeit.',
            'أفضّل كلمة صادقة على مجاملة كاذبة.',
          ),
          Phrase(
            'Der Ton macht die Musik.',
            'المهمّ هو الأسلوب الذي يُقال به الكلام.',
          ),
          Phrase(
            'Aus diesem Gespräch nehme ich viel mit.',
            'خرجت من هذا الحديث بفائدة كبيرة.',
          ),
          Phrase(
            'Lassen Sie uns das unter vier Augen klären.',
            'لنحلّ هذا الأمر على انفراد.',
          ),
        ],
        questions: [
          Phrase(
            'Wie reagieren Sie, wenn jemand Ihre Arbeit bemängelt?',
            'كيف تتصرّف عندما ينتقد أحد عملك؟',
          ),
          Phrase(
            'Was unterscheidet hilfreiche Kritik von verletzender?',
            'ما الفرق بين النقد المفيد والنقد الجارح؟',
          ),
          Phrase(
            'Fällt es Ihnen leicht, anderen ehrlich die Meinung zu sagen?',
            'هل يسهل عليك أن تقول رأيك للآخرين بصدق؟',
          ),
          Phrase(
            'Wird in Ihrem Land eher direkt oder indirekt kritisiert?',
            'هل يكون النقد في بلدك مباشراً أم غير مباشر؟',
          ),
          Phrase(
            'Von wem haben Sie einmal eine wertvolle Rückmeldung bekommen?',
            'ممّن حصلت مرّة على ملاحظة قيّمة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-self-employed',
    titleGerman: 'Der Schritt in die Selbstständigkeit',
    title: 'خطوة نحو العمل الحرّ',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Imke',
            'Du willst also wirklich deinen sicheren Job aufgeben?',
            'إذن تريد فعلاً أن تترك عملك المضمون؟',
          ),
          DialogueLine(
            'Samir',
            'Ja, ich möchte eine Werkstatt für Lastenräder eröffnen. Der Bedarf ist riesig.',
            'نعم، أريد أن أفتح ورشة لدراجات نقل الأغراض. الطلب كبير جداً.',
          ),
          DialogueLine(
            'Imke',
            'Mutig! Hast du denn genug Startkapital?',
            'يا لها من شجاعة! وهل لديك رأس مال كافٍ للبداية؟',
          ),
          DialogueLine(
            'Samir',
            'Zwei Drittel habe ich angespart, den Rest soll ein Kredit abdecken.',
            'وفّرت الثلثين، والباقي يغطّيه قرض.',
          ),
          DialogueLine(
            'Imke',
            'Und was sagt die Bank zu deinem Geschäftsplan?',
            'وماذا يقول البنك عن خطّة مشروعك؟',
          ),
          DialogueLine(
            'Samir',
            'Sie verlangt genauere Zahlen, vor allem für das erste Jahr.',
            'يطلب أرقاماً أدقّ، خاصة للسنة الأولى.',
          ),
          DialogueLine(
            'Imke',
            'Rechne lieber damit, dass anfangs weniger hereinkommt als erhofft.',
            'من الأفضل أن تتوقّع في البداية دخلاً أقل مما تتمنّى.',
          ),
          DialogueLine(
            'Samir',
            'Deshalb behalte ich vorerst eine halbe Stelle. So ist das Risiko überschaubar.',
            'لذلك أحتفظ في البداية بنصف وظيفة. هكذا يبقى الخطر محدوداً.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich möchte endlich mein eigener Chef sein.',
            'أريد أخيراً أن أكون مدير نفسي.',
          ),
          Phrase(
            'Die Konkurrenz in dieser Gegend ist überschaubar.',
            'المنافسة في هذه المنطقة محدودة.',
          ),
          Phrase(
            'Ohne finanzielle Rücklagen würde ich es nicht wagen.',
            'لن أغامر بذلك من دون مدّخرات.',
          ),
          Phrase(
            'Ein Gründungszuschuss erleichtert den Einstieg.',
            'دعم تأسيس المشاريع يسهّل البداية.',
          ),
          Phrase(
            'Man haftet unter Umständen mit seinem Privatvermögen.',
            'قد يكون الإنسان مسؤولاً بماله الخاص.',
          ),
          Phrase(
            'Die Buchhaltung überlasse ich einer Fachfrau.',
            'أترك الحسابات لمختصّة.',
          ),
          Phrase(
            'Neue Kunden gewinnt man am besten durch Empfehlungen.',
            'أفضل طريقة لكسب زبائن جدد هي التوصيات.',
          ),
          Phrase(
            'Im ersten Jahr habe ich kaum Gewinn gemacht.',
            'لم أكد أحقّق ربحاً في السنة الأولى.',
          ),
          Phrase(
            'Scheitern gehört manchmal dazu.',
            'الفشل جزء من الطريق أحياناً.',
          ),
          Phrase(
            'Von der Idee bis zur Eröffnung verging ein ganzes Jahr.',
            'مرّت سنة كاملة من الفكرة إلى الافتتاح.',
          ),
        ],
        questions: [
          Phrase(
            'Könnten Sie sich vorstellen, ein eigenes Unternehmen zu gründen?',
            'هل تتصوّر أن تؤسّس شركة خاصة بك؟',
          ),
          Phrase(
            'Welche Eigenschaften braucht man, um sich selbstständig zu machen?',
            'ما الصفات التي يحتاجها من يبدأ عملاً حرّاً؟',
          ),
          Phrase(
            'Was schreckt viele Menschen davon ab?',
            'ما الذي يمنع كثيراً من الناس من ذلك؟',
          ),
          Phrase(
            'Welche Geschäftsidee würde in Ihrer Stadt funktionieren?',
            'أي فكرة مشروع تنجح في مدينتك؟',
          ),
          Phrase(
            'Ist Ihnen Sicherheit im Beruf wichtiger als Freiheit?',
            'هل الأمان في المهنة أهمّ عندك من الحرية؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-pay-transparency',
    titleGerman: 'Über Gehälter reden',
    title: 'الحديث عن الرواتب',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Wiebke',
            'Weißt du eigentlich, was unser neuer Kollege verdient?',
            'هل تعرف كم يكسب زميلنا الجديد؟',
          ),
          DialogueLine(
            'Rayan',
            'Nein, und ich finde, das geht uns auch nichts an.',
            'لا، وأرى أن هذا لا يعنينا.',
          ),
          DialogueLine(
            'Wiebke',
            'Es geht mich sehr wohl etwas an, wenn er für dieselbe Arbeit mehr bekommt.',
            'بل يعنيني إذا كان يحصل على أكثر مقابل العمل نفسه.',
          ),
          DialogueLine(
            'Rayan',
            'Vielleicht hat er einfach besser verhandelt.',
            'ربما فاوض ببساطة أفضل منك.',
          ),
          DialogueLine(
            'Wiebke',
            'Genau das ist das Problem! Verhandlungsgeschick darf nicht über Gerechtigkeit entscheiden.',
            'هذه هي المشكلة بالضبط! لا يجوز أن تحدّد مهارة التفاوض العدالة.',
          ),
          DialogueLine(
            'Rayan',
            'Offene Gehälter würden aber auch Neid schüren.',
            'لكن الرواتب المكشوفة ستثير الحسد أيضاً.',
          ),
          DialogueLine(
            'Wiebke',
            'Neid entsteht doch gerade durch Gerüchte und Geheimniskrämerei.',
            'الحسد ينشأ بالضبط من الإشاعات والتكتّم.',
          ),
          DialogueLine(
            'Rayan',
            'Dann wären Gehaltsspannen für jede Position ein fairer Kompromiss.',
            'إذن يكون نشر حدود الراتب لكل منصب حلاً وسطاً عادلاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Über Geld spricht man hierzulande nicht gern.',
            'لا يحبّ الناس هنا الحديث عن المال.',
          ),
          Phrase(
            'Frauen verdienen im Schnitt immer noch weniger als Männer.',
            'ما زالت النساء يكسبن في المتوسّط أقل من الرجال.',
          ),
          Phrase(
            'Gleiches Geld für gleiche Arbeit sollte selbstverständlich sein.',
            'ينبغي أن يكون الأجر المتساوي للعمل المتساوي أمراً بديهياً.',
          ),
          Phrase(
            'Das Gehalt richtet sich nach Erfahrung und Verantwortung.',
            'يتحدّد الراتب حسب الخبرة والمسؤولية.',
          ),
          Phrase(
            'Ich habe das Recht, Auskunft über die Kriterien zu verlangen.',
            'من حقّي أن أطلب معلومات عن المعايير.',
          ),
          Phrase(
            'In Stellenanzeigen fehlt diese Angabe leider oft.',
            'هذه المعلومة غائبة كثيراً للأسف في إعلانات الوظائف.',
          ),
          Phrase(
            'Wer schweigt, zieht meist den Kürzeren.',
            'من يسكت يخرج غالباً خاسراً.',
          ),
          Phrase(
            'Der Tarifvertrag legt die Löhne verbindlich fest.',
            'يحدّد الاتفاق الجماعي الأجور بصورة ملزمة.',
          ),
          Phrase(
            'Ein höheres Gehalt macht nicht automatisch zufriedener.',
            'الراتب الأعلى لا يجعل الإنسان أكثر رضا بالضرورة.',
          ),
          Phrase(
            'Mir geht es um Fairness, nicht um Neugier.',
            'ما يهمّني هو العدل لا الفضول.',
          ),
        ],
        questions: [
          Phrase(
            'Mit wem sprechen Sie offen über Ihr Einkommen?',
            'مع من تتحدّث بصراحة عن دخلك؟',
          ),
          Phrase(
            'Sollten Firmen die Gehälter aller Mitarbeiter veröffentlichen?',
            'هل ينبغي أن تنشر الشركات رواتب كل الموظفين؟',
          ),
          Phrase(
            'Welche Berufe sind Ihrer Meinung nach unterbezahlt?',
            'أي المهن أجرها قليل في رأيك؟',
          ),
          Phrase(
            'Warum gilt Geld in manchen Kulturen als Tabuthema?',
            'لماذا يُعتبر المال في بعض الثقافات موضوعاً محرّماً؟',
          ),
          Phrase(
            'Wonach sollte sich ein gerechter Lohn richten?',
            'على أي أساس ينبغي أن يُحدَّد الأجر العادل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-open-plan-office',
    titleGerman: 'Großraumbüro oder Einzelzimmer?',
    title: 'مكتب مفتوح أم غرفة منفردة؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Ansgar',
            'Im neuen Gebäude soll es keine einzelnen Büros mehr geben.',
            'يُقال إن المبنى الجديد لن تكون فيه مكاتب منفردة.',
          ),
          DialogueLine(
            'Nadira',
            'Um Gottes willen! Wie soll ich mich denn da konzentrieren?',
            'يا إلهي! كيف سأركّز هناك؟',
          ),
          DialogueLine(
            'Ansgar',
            'Dafür wären die Wege kürzer, und man bekäme mehr voneinander mit.',
            'في المقابل ستكون المسافات أقصر وسنعرف أكثر عمّا يفعله الآخرون.',
          ),
          DialogueLine(
            'Nadira',
            'Ich bekomme lieber weniger mit und mache dafür keine Fehler.',
            'أفضّل أن أعرف أقل ولا أرتكب أخطاء.',
          ),
          DialogueLine(
            'Ansgar',
            'Es sind auch Räume geplant, in die man sich zurückziehen kann.',
            'ومن المخطّط أيضاً أن تكون هناك غرف يمكن الانعزال فيها.',
          ),
          DialogueLine(
            'Nadira',
            'Wie viele denn? Bei sechzig Leuten reichen zwei Kabinen nicht aus.',
            'كم عددها؟ مع ستين شخصاً لا تكفي مقصورتان.',
          ),
          DialogueLine(
            'Ansgar',
            'Berechtigter Einwand. Wir sollten das bei der Planungsgruppe ansprechen.',
            'اعتراض في محلّه. ينبغي أن نطرح ذلك على فريق التخطيط.',
          ),
          DialogueLine(
            'Nadira',
            'Und zwar bevor die Möbel bestellt sind. Ich schreibe eine Liste mit Vorschlägen.',
            'وقبل أن يُطلب الأثاث. سأكتب قائمة بالاقتراحات.',
          ),
        ],
        phrases: [
          Phrase(
            'Der Lärmpegel macht mir am meisten zu schaffen.',
            'أكثر ما يتعبني هو مستوى الضجيج.',
          ),
          Phrase(
            'Mit Kopfhörern lässt es sich einigermaßen aushalten.',
            'مع السماعات يصبح الأمر محتملاً إلى حدّ ما.',
          ),
          Phrase(
            'Vertrauliche Telefonate sind hier unmöglich.',
            'المكالمات السرّية مستحيلة هنا.',
          ),
          Phrase(
            'Der Austausch im Team läuft seitdem wesentlich schneller.',
            'صار تبادل المعلومات في الفريق أسرع بكثير منذ ذلك الوقت.',
          ),
          Phrase(
            'Niemand hat mehr einen festen Schreibtisch.',
            'لم يعد لأحد مكتب ثابت.',
          ),
          Phrase(
            'Der eine friert, dem anderen ist es zu warm.',
            'واحد يشعر بالبرد والآخر يشعر بالحرّ.',
          ),
          Phrase(
            'Pflanzen und Trennwände dämpfen den Schall.',
            'النباتات والحواجز تخفّف الصوت.',
          ),
          Phrase(
            'Ich fühle mich ständig beobachtet.',
            'أشعر دائماً بأن أحداً يراقبني.',
          ),
          Phrase(
            'Für kreative Aufgaben brauche ich Ruhe.',
            'أحتاج إلى الهدوء في المهام الإبداعية.',
          ),
          Phrase(
            'Die Firma spart damit vor allem Miete.',
            'توفّر الشركة بذلك الإيجار قبل كل شيء.',
          ),
        ],
        questions: [
          Phrase(
            'In welcher Umgebung können Sie am besten arbeiten?',
            'في أي محيط تعمل أفضل؟',
          ),
          Phrase(
            'Welche Regeln würden Sie für ein gemeinsames Büro aufstellen?',
            'أي قواعد تضعها لمكتب مشترك؟',
          ),
          Phrase(
            'Was stört Sie bei der Arbeit am schnellsten?',
            'ما الذي يزعجك أسرع من غيره أثناء العمل؟',
          ),
          Phrase(
            'Halten Sie feste Arbeitsplätze noch für zeitgemäß?',
            'هل ترى أن أماكن العمل الثابتة ما زالت تناسب عصرنا؟',
          ),
          Phrase(
            'Wie wichtig ist Ihnen der persönliche Kontakt zu Kollegen?',
            'ما أهمّية التواصل المباشر مع الزملاء عندك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-skilled-workers',
    titleGerman: 'Fachkräfte dringend gesucht',
    title: 'مطلوب عمّال متخصّصون بسرعة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Herr Pohl',
            'Seit acht Monaten ist die Stelle ausgeschrieben, und es meldet sich niemand.',
            'الوظيفة معلنة منذ ثمانية أشهر، ولا يتقدّم أحد.',
          ),
          DialogueLine(
            'Frau Amiri',
            'Uns geht es genauso. In der Pflege ist der Markt wie leer gefegt.',
            'الحال نفسه عندنا. سوق العمل في التمريض خالٍ تماماً.',
          ),
          DialogueLine(
            'Herr Pohl',
            'Haben Sie schon einmal im Ausland gesucht?',
            'هل بحثتم من قبل في الخارج؟',
          ),
          DialogueLine(
            'Frau Amiri',
            'Ja, zwei Kolleginnen aus Tunesien sind inzwischen fest im Team.',
            'نعم، أصبحت زميلتان من تونس ثابتتين في الفريق.',
          ),
          DialogueLine(
            'Herr Pohl',
            'War die Anerkennung der Abschlüsse kompliziert?',
            'هل كان الاعتراف بالشهادات معقّداً؟',
          ),
          DialogueLine(
            'Frau Amiri',
            'Es hat gedauert, aber mit einer guten Begleitung war es zu schaffen.',
            'استغرق وقتاً، لكنه كان ممكناً مع مرافقة جيدة.',
          ),
          DialogueLine(
            'Herr Pohl',
            'Und warum sind die beiden geblieben? Bei uns gehen viele nach einem Jahr.',
            'ولماذا بقيت الاثنتان؟ عندنا يرحل كثيرون بعد سنة.',
          ),
          DialogueLine(
            'Frau Amiri',
            'Wir helfen bei Wohnung und Behörden. Wer sich willkommen fühlt, der bleibt.',
            'نساعد في السكن وعند الدوائر الرسمية. من يشعر بالترحيب يبقى.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Arbeitsbedingungen müssen attraktiver werden.',
            'يجب أن تصبح ظروف العمل أكثر جاذبية.',
          ),
          Phrase(
            'Viele erfahrene Kräfte gehen demnächst in Rente.',
            'كثير من أصحاب الخبرة يتقاعدون قريباً.',
          ),
          Phrase(
            'Wir bilden seit Kurzem selbst aus.',
            'بدأنا منذ مدّة قصيرة ندرّب بأنفسنا.',
          ),
          Phrase(
            'Quereinsteiger bringen oft wertvolle Erfahrungen mit.',
            'من يأتون من مهن أخرى يجلبون غالباً خبرات قيّمة.',
          ),
          Phrase(
            'Die Sprachkenntnisse verbessern sich im Alltag rasch.',
            'تتحسّن اللغة بسرعة في الحياة اليومية.',
          ),
          Phrase(
            'Das Visum wurde innerhalb weniger Wochen erteilt.',
            'صدرت التأشيرة خلال أسابيع قليلة.',
          ),
          Phrase(
            'Teilzeitmodelle holen Eltern zurück in den Beruf.',
            'العمل بدوام جزئي يعيد الآباء والأمهات إلى المهنة.',
          ),
          Phrase(
            'Ohne Zuwanderung lässt sich die Lücke nicht schließen.',
            'لا يمكن سدّ النقص من دون هجرة.',
          ),
          Phrase(
            'Betroffen sind vor allem Handwerk und Gesundheitswesen.',
            'المتضرّر قبل كل شيء هو الحِرَف وقطاع الصحّة.',
          ),
          Phrase(
            'Wir werben gezielt an Berufsschulen.',
            'نبحث عن موظفين مباشرة في المدارس المهنية.',
          ),
        ],
        questions: [
          Phrase(
            'In welchen Bereichen fehlen in Ihrem Land Fachkräfte?',
            'في أي مجالات ينقص العمّال المتخصّصون في بلدك؟',
          ),
          Phrase(
            'Was müsste eine Firma bieten, damit Sie lange bleiben?',
            'ماذا يجب أن تقدّم شركة حتى تبقى فيها طويلاً؟',
          ),
          Phrase(
            'Welche Folgen hat es, wenn gut Ausgebildete auswandern?',
            'ما نتائج هجرة أصحاب التكوين الجيد؟',
          ),
          Phrase(
            'Wie könnte man junge Leute für Pflegeberufe begeistern?',
            'كيف يمكن أن نحبّب مهن التمريض إلى الشباب؟',
          ),
          Phrase(
            'Welche Hilfe braucht man in den ersten Monaten in einem fremden Land?',
            'أي مساعدة نحتاج إليها في الأشهر الأولى في بلد غريب؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-unpaid-internship',
    titleGerman: 'Praktikum ohne Bezahlung',
    title: 'تدريب بلا أجر',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Jorinde',
            'Glückwunsch zum Praktikum im Museum! Was bekommst du dafür?',
            'مبروك التدريب في المتحف! كم ستحصل مقابله؟',
          ),
          DialogueLine(
            'Khalil',
            'Nichts, abgesehen vom Fahrgeld. Aber die Erfahrung ist unbezahlbar.',
            'لا شيء ما عدا أجرة المواصلات. لكن الخبرة لا تُقدَّر بثمن.',
          ),
          DialogueLine(
            'Jorinde',
            'Sechs Monate Vollzeit für nichts? Das grenzt an Ausbeutung.',
            'ستة أشهر بدوام كامل بلا مقابل؟ هذا قريب من الاستغلال.',
          ),
          DialogueLine(
            'Khalil',
            'In der Kulturbranche ist das leider üblich. Anders kommt man nicht hinein.',
            'هذا مألوف للأسف في قطاع الثقافة. لا سبيل آخر إلى الدخول.',
          ),
          DialogueLine(
            'Jorinde',
            'Also können es sich nur diejenigen leisten, deren Eltern zahlen.',
            'إذن لا يقدر عليه إلا من يدفع له والداه.',
          ),
          DialogueLine(
            'Khalil',
            'Da ist was dran. Ich kellnere nebenbei, sonst ginge es nicht.',
            'في هذا شيء من الصحة. أعمل نادلاً إلى جانب ذلك، وإلا ما أمكن.',
          ),
          DialogueLine(
            'Jorinde',
            'Frag doch nach, ob sie die Dauer auf drei Monate verkürzen.',
            'اسألهم هل يقلّلون المدّة إلى ثلاثة أشهر.',
          ),
          DialogueLine(
            'Khalil',
            'Gute Idee. Verhandeln kostet schließlich nichts.',
            'فكرة جيدة. التفاوض لا يكلّف شيئاً على كل حال.',
          ),
        ],
        phrases: [
          Phrase(
            'Der Einblick in den Berufsalltag war Gold wert.',
            'كان الاطّلاع على يوم العمل ثميناً جداً.',
          ),
          Phrase(
            'Ich durfte von Anfang an eigene Aufgaben übernehmen.',
            'سُمح لي منذ البداية بأن أتولّى مهامّ خاصة بي.',
          ),
          Phrase(
            'Kaffee kochen kann ich auch zu Hause.',
            'إعداد القهوة أستطيعه في البيت أيضاً.',
          ),
          Phrase(
            'Pflichtpraktika sind vom Mindestlohn ausgenommen.',
            'التدريبات الإجبارية مستثناة من الحدّ الأدنى للأجر.',
          ),
          Phrase(
            'Am Ende bekommt man ein ausführliches Zeugnis.',
            'في النهاية يحصل المتدرّب على شهادة مفصّلة.',
          ),
          Phrase(
            'Mein Betreuer hat sich viel Zeit für mich genommen.',
            'خصّص لي المشرف وقتاً كثيراً.',
          ),
          Phrase(
            'Aus dem Praktikum wurde später eine feste Stelle.',
            'تحوّل التدريب لاحقاً إلى وظيفة ثابتة.',
          ),
          Phrase(
            'Ich habe gemerkt, dass dieser Bereich nichts für mich ist.',
            'لاحظت أن هذا المجال لا يناسبني.',
          ),
          Phrase(
            'Wer arbeitet, sollte auch davon leben können.',
            'من يعمل ينبغي أن يستطيع العيش من عمله.',
          ),
          Phrase(
            'Bewerben Sie sich mindestens ein halbes Jahr im Voraus.',
            'قدّم طلبك قبل نصف سنة على الأقل.',
          ),
        ],
        questions: [
          Phrase(
            'Haben Sie schon einmal ohne Bezahlung gearbeitet?',
            'هل عملت مرّة بلا أجر؟',
          ),
          Phrase(
            'Sollten alle Praktika bezahlt werden?',
            'هل ينبغي أن تكون كل التدريبات مدفوعة الأجر؟',
          ),
          Phrase(
            'Was haben Sie in einem Praktikum gelernt, das kein Kurs vermittelt?',
            'ماذا تعلّمت في تدريب ولا تعلّمه أي دورة؟',
          ),
          Phrase(
            'Wie findet man in Ihrem Land die erste Stelle?',
            'كيف يجد الناس الوظيفة الأولى في بلدك؟',
          ),
          Phrase(
            'Woran erkennt man ein gutes Praktikum?',
            'كيف نعرف التدريب الجيد؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-mentoring',
    titleGerman: 'Eine Mentorin finden',
    title: 'إيجاد مرشدة مهنية',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Dr. Sommer',
            'Schön, dass wir uns endlich persönlich kennenlernen! Was erhoffen Sie sich von unseren Treffen?',
            'جميل أن نلتقي أخيراً! ماذا تأملين من لقاءاتنا؟',
          ),
          DialogueLine(
            'Lamia',
            'Ich stehe vor der Entscheidung, ob ich in die Forschung oder in die Industrie gehe.',
            'أنا أمام قرار: هل أتّجه إلى البحث العلمي أم إلى الصناعة.',
          ),
          DialogueLine(
            'Dr. Sommer',
            'Beides habe ich ausprobiert. Was reizt Sie an der Forschung?',
            'جرّبت الاثنين. ما الذي يجذبك في البحث؟',
          ),
          DialogueLine(
            'Lamia',
            'Die Freiheit, eigenen Fragen nachzugehen. Abschreckend finde ich die befristeten Verträge.',
            'حرية متابعة أسئلتي الخاصة. وما يخيفني هو العقود المؤقتة.',
          ),
          DialogueLine(
            'Dr. Sommer',
            'Verständlich. In der Industrie ist die Planung leichter, dafür gibt der Markt den Takt vor.',
            'مفهوم. التخطيط في الصناعة أسهل، لكن السوق يحدّد الإيقاع.',
          ),
          DialogueLine(
            'Lamia',
            'Haben Sie Ihren Wechsel jemals bereut?',
            'هل ندمت يوماً على انتقالك؟',
          ),
          DialogueLine(
            'Dr. Sommer',
            'Nie. Ich hätte allerdings früher um Rat fragen sollen.',
            'أبداً. لكن كان عليّ أن أطلب النصيحة قبل ذلك.',
          ),
          DialogueLine(
            'Lamia',
            'Dann mache ich es jetzt besser. Dürfte ich Sie einmal im Betrieb besuchen?',
            'إذن سأفعل ذلك الآن أفضل. هل تسمحين لي بزيارتك مرّة في الشركة؟',
          ),
        ],
        phrases: [
          Phrase(
            'Von Ihren Erfahrungen würde ich gern profitieren.',
            'أودّ أن أستفيد من خبراتك.',
          ),
          Phrase(
            'Wir treffen uns alle sechs Wochen zum Austausch.',
            'نلتقي كل ستة أسابيع لنتبادل الآراء.',
          ),
          Phrase(
            'Alles, was wir besprechen, bleibt vertraulich.',
            'كل ما نتحدّث عنه يبقى سرّياً.',
          ),
          Phrase(
            'Sie hat mir Türen geöffnet, die sonst verschlossen geblieben wären.',
            'فتحت لي أبواباً كانت ستبقى مغلقة.',
          ),
          Phrase(
            'Ein Vorbild muss nicht perfekt sein.',
            'لا يحتاج القدوة أن يكون كاملاً.',
          ),
          Phrase('Trauen Sie sich ruhig mehr zu!', 'ثقي بقدراتك أكثر!'),
          Phrase(
            'Setzen Sie sich ein realistisches Ziel für das kommende Halbjahr.',
            'ضعي لنفسك هدفاً واقعياً لنصف السنة القادم.',
          ),
          Phrase(
            'Kontakte sind in dieser Branche das A und O.',
            'العلاقات في هذا القطاع هي كل شيء.',
          ),
          Phrase(
            'Auch erfahrene Menschen lernen von jüngeren.',
            'حتى أصحاب الخبرة يتعلّمون من الأصغر سناً.',
          ),
          Phrase(
            'Die Entscheidung kann Ihnen niemand abnehmen.',
            'لا يستطيع أحد أن يتّخذ القرار بدلاً منك.',
          ),
        ],
        questions: [
          Phrase(
            'Wer hat Sie in Ihrem Leben besonders gefördert?',
            'من الذي دعمك في حياتك أكثر من غيره؟',
          ),
          Phrase(
            'Von wem würden Sie gern lernen, wenn Sie wählen könnten?',
            'ممّن تودّ أن تتعلّم لو كان لك الاختيار؟',
          ),
          Phrase(
            'Welchen Rat würden Sie Ihrem jüngeren Ich geben?',
            'أي نصيحة تعطيها لنفسك وأنت أصغر سناً؟',
          ),
          Phrase(
            'Sind Beziehungen wichtiger als Noten, um Karriere zu machen?',
            'هل العلاقات أهمّ من الدرجات للنجاح المهني؟',
          ),
          Phrase(
            'Könnten Sie selbst jemanden in Ihrem Fachgebiet begleiten?',
            'هل تستطيع أنت أن ترافق أحداً في مجالك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-business-trip',
    titleGerman: 'Muss diese Reise sein?',
    title: 'هل هذه الرحلة ضرورية؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Tillmann',
            'Ich fliege nächste Woche für zwei Tage nach Singapur.',
            'أسافر الأسبوع القادم إلى سنغافورة ليومين.',
          ),
          DialogueLine(
            'Asma',
            'Für ein einziges Gespräch? Das ließe sich doch online erledigen.',
            'من أجل محادثة واحدة؟ يمكن إنجاز ذلك عبر الإنترنت.',
          ),
          DialogueLine(
            'Tillmann',
            'Theoretisch ja. Bei Verhandlungen will ich mein Gegenüber aber sehen.',
            'نظرياً نعم. لكني في المفاوضات أريد أن أرى من أمامي.',
          ),
          DialogueLine(
            'Asma',
            'Per Video siehst du ihn sogar in Großaufnahme.',
            'بالفيديو تراه حتى عن قرب.',
          ),
          DialogueLine(
            'Tillmann',
            'Vertrauen entsteht beim gemeinsamen Essen, nicht vor der Kamera.',
            'الثقة تنشأ أثناء الأكل معاً، لا أمام الكاميرا.',
          ),
          DialogueLine(
            'Asma',
            'Dann häng wenigstens weitere Termine dran, damit sich der Flug lohnt.',
            'إذن أضف مواعيد أخرى على الأقل، حتى يستحقّ السفر.',
          ),
          DialogueLine(
            'Tillmann',
            'Das wäre klug. Unser Lieferant sitzt ja auch dort.',
            'سيكون هذا ذكياً. مورّدنا موجود هناك أيضاً.',
          ),
          DialogueLine(
            'Asma',
            'Siehst du! So ersparst du dir die nächste Reise.',
            'أرأيت! هكذا توفّر على نفسك الرحلة القادمة.',
          ),
        ],
        phrases: [
          Phrase(
            'Der Jetlag macht mir jedes Mal zu schaffen.',
            'يتعبني فرق التوقيت في كل مرّة.',
          ),
          Phrase(
            'Von der Stadt bekommt man auf Dienstreisen kaum etwas mit.',
            'لا يكاد المرء يرى شيئاً من المدينة في رحلات العمل.',
          ),
          Phrase(
            'Die Reisekosten müssen vorher genehmigt werden.',
            'يجب الموافقة على مصاريف السفر مسبقاً.',
          ),
          Phrase(
            'Belege reichen Sie bitte innerhalb von zwei Wochen ein.',
            'قدّم الإيصالات من فضلك خلال أسبوعين.',
          ),
          Phrase(
            'Bahnfahren dauert länger, dafür kann ich unterwegs arbeiten.',
            'السفر بالقطار أطول، لكني أستطيع أن أعمل في الطريق.',
          ),
          Phrase(
            'Zwischen zwei Terminen sitze ich oft nur in der Hotellobby.',
            'بين موعدين أجلس غالباً في بهو الفندق فقط.',
          ),
          Phrase(
            'Meine Familie sieht mich zurzeit nur am Wochenende.',
            'لا تراني عائلتي الآن إلا في نهاية الأسبوع.',
          ),
          Phrase(
            'Unser Unternehmen gleicht die Emissionen aller Flüge aus.',
            'تعوّض شركتنا انبعاثات كل الرحلات الجوية.',
          ),
          Phrase(
            'Vor Ort lassen sich Missverständnisse rascher ausräumen.',
            'في المكان نفسه يمكن إزالة سوء الفهم بسرعة أكبر.',
          ),
          Phrase(
            'Ich reise nur noch mit Handgepäck.',
            'لم أعد أسافر إلا بحقيبة يد.',
          ),
        ],
        questions: [
          Phrase(
            'Würde Ihnen ein Beruf gefallen, in dem man viel unterwegs ist?',
            'هل تعجبك مهنة فيها سفر كثير؟',
          ),
          Phrase(
            'Welche Gespräche sollte man unbedingt persönlich führen?',
            'أي الأحاديث يجب أن تكون وجهاً لوجه؟',
          ),
          Phrase(
            'Wie könnten Firmen unnötige Reisen vermeiden?',
            'كيف يمكن للشركات أن تتجنّب الرحلات غير الضرورية؟',
          ),
          Phrase(
            'Was packen Sie für eine kurze Reise zuerst ein?',
            'ما أول شيء تضعه في الحقيبة لرحلة قصيرة؟',
          ),
          Phrase(
            'Wie stellen Sie sich Videokonferenzen in zwanzig Jahren vor?',
            'كيف تتخيّل مؤتمرات الفيديو بعد عشرين سنة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-women-quota',
    titleGerman: 'Eine Quote für Führungspositionen',
    title: 'حصّة للنساء في المناصب القيادية',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Henriette',
            'In unserem Vorstand sitzen acht Männer und keine einzige Frau.',
            'في مجلس إدارتنا ثمانية رجال ولا امرأة واحدة.',
          ),
          DialogueLine(
            'Bilal',
            'Das ist mir auch aufgefallen. Trotzdem halte ich nichts von einer Quote.',
            'لاحظت ذلك أيضاً. مع ذلك لا أؤيّد نظام الحصص.',
          ),
          DialogueLine(
            'Henriette',
            'Freiwillig hat sich in zwanzig Jahren kaum etwas bewegt.',
            'لم يكد يتغيّر شيء طوعاً في عشرين سنة.',
          ),
          DialogueLine(
            'Bilal',
            'Aber sollte nicht allein die Qualifikation zählen?',
            'لكن أليس من المفروض أن تكون الكفاءة وحدها هي الحكم؟',
          ),
          DialogueLine(
            'Henriette',
            'Sie zählt eben nicht allein. Man befördert gern Leute, die einem ähnlich sind.',
            'هي ليست وحدها الحكم. الناس يرقّون بسهولة من يشبههم.',
          ),
          DialogueLine(
            'Bilal',
            'Da gebe ich dir recht. Dennoch will niemand als Quotenfrau gelten.',
            'أنت على حق في ذلك. لكن لا امرأة تريد أن يُقال إنها وصلت بالحصّة فقط.',
          ),
          DialogueLine(
            'Henriette',
            'Lieber mit Quote hineinkommen als mit bester Ausbildung draußen bleiben.',
            'الدخول بالحصّة أفضل من البقاء في الخارج مع أفضل تكوين.',
          ),
          DialogueLine(
            'Bilal',
            'So habe ich das noch nicht betrachtet. Als Übergangslösung könnte ich damit leben.',
            'لم أنظر إلى الأمر هكذا من قبل. كحلّ مؤقت أستطيع أن أقبله.',
          ),
        ],
        phrases: [
          Phrase(
            'Gemischte Teams treffen nachweislich bessere Entscheidungen.',
            'الفرق المختلطة تتّخذ قرارات أفضل، وهذا مثبت.',
          ),
          Phrase(
            'Ohne Betreuungsplätze nützt die beste Quote nichts.',
            'من دون أماكن لرعاية الأطفال لا تنفع أفضل حصّة.',
          ),
          Phrase(
            'Es mangelt nicht an geeigneten Bewerberinnen.',
            'لا ينقص المتقدّمات المناسبات.',
          ),
          Phrase(
            'Viele Mädchen interessieren sich inzwischen für Technik.',
            'صارت بنات كثيرات يهتممن بالتقنية.',
          ),
          Phrase(
            'Vorurteile wirken oft unbewusst.',
            'الأحكام المسبقة تؤثّر غالباً بلا وعي.',
          ),
          Phrase(
            'Ein Gesetz allein verändert noch keine Haltung.',
            'القانون وحده لا يغيّر المواقف.',
          ),
          Phrase(
            'Bei anonymen Bewerbungen zählt nur die Leistung.',
            'في الطلبات بلا أسماء لا يُنظر إلا إلى الكفاءة.',
          ),
          Phrase(
            'Auch Männer möchten Familie und Beruf vereinbaren.',
            'الرجال أيضاً يريدون التوفيق بين العائلة والمهنة.',
          ),
          Phrase(
            'Der Anteil ist in den letzten Jahren leicht gestiegen.',
            'ارتفعت النسبة قليلاً في السنوات الأخيرة.',
          ),
          Phrase(
            'Vorbilder ermutigen die nächste Generation.',
            'القدوات تشجّع الجيل القادم.',
          ),
        ],
        questions: [
          Phrase(
            'Was halten Sie von einer gesetzlichen Quote?',
            'ما رأيك في حصّة يفرضها القانون؟',
          ),
          Phrase(
            'Welche Hindernisse erleben Frauen im Beruf bis heute?',
            'أي عقبات تواجهها النساء في العمل حتى اليوم؟',
          ),
          Phrase(
            'Wer übernimmt in Ihrer Familie welche Aufgaben?',
            'من يتولّى أي مهامّ في عائلتك؟',
          ),
          Phrase(
            'Welche erfolgreiche Frau bewundern Sie, und weshalb?',
            'أي امرأة ناجحة تعجبك، ولماذا؟',
          ),
          Phrase(
            'Gibt es Berufe, die immer noch als typisch männlich gelten?',
            'هل هناك مهن ما زالت تُعتبر للرجال؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-digital-school',
    titleGerman: 'Tablets im Klassenzimmer',
    title: 'الأجهزة اللوحية في القسم',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Frau Reuter',
            'Ab Herbst bekommt jedes Kind der fünften Klasse ein eigenes Tablet.',
            'ابتداءً من الخريف يحصل كل طفل في الصف الخامس على جهاز لوحي خاص به.',
          ),
          DialogueLine(
            'Herr Mansouri',
            'Das sehe ich mit gemischten Gefühlen. Mein Sohn sitzt ohnehin genug vor Bildschirmen.',
            'أنظر إلى ذلك بمشاعر مختلطة. ابني يجلس أصلاً بما يكفي أمام الشاشات.',
          ),
          DialogueLine(
            'Frau Reuter',
            'Im Unterricht wird es gezielt eingesetzt, höchstens eine Stunde am Tag.',
            'يُستعمل في الدرس لهدف محدّد، ساعة واحدة في اليوم على الأكثر.',
          ),
          DialogueLine(
            'Herr Mansouri',
            'Und wer sorgt dafür, dass nicht heimlich gespielt wird?',
            'ومن يضمن ألا يلعبوا سرّاً؟',
          ),
          DialogueLine(
            'Frau Reuter',
            'Spiele sind gesperrt. Außerdem lernen die Kinder, Quellen im Netz zu prüfen.',
            'الألعاب محجوبة. كما يتعلّم الأطفال أن يتحقّقوا من المصادر على الإنترنت.',
          ),
          DialogueLine(
            'Herr Mansouri',
            'Das überzeugt mich eher. Schreiben sie denn weiterhin mit der Hand?',
            'هذا يقنعني أكثر. وهل يواصلون الكتابة باليد؟',
          ),
          DialogueLine(
            'Frau Reuter',
            'Selbstverständlich! Das Heft wird ergänzt, nicht ersetzt.',
            'طبعاً! الجهاز يكمّل الدفتر ولا يحلّ محلّه.',
          ),
          DialogueLine(
            'Herr Mansouri',
            'Dann wünsche ich mir einen Elternabend, an dem Sie das allen erläutern.',
            'إذن أتمنّى أمسية للأولياء تشرحين فيها ذلك للجميع.',
          ),
        ],
        phrases: [
          Phrase(
            'Digitale Medien gehören längst zum Alltag der Kinder.',
            'صارت الوسائل الرقمية منذ زمن جزءاً من يوم الأطفال.',
          ),
          Phrase(
            'Ein schlechter Unterricht wird durch Technik nicht besser.',
            'الدرس السيئ لا يصبح أفضل بالتقنية.',
          ),
          Phrase(
            'Nicht jede Familie kann sich solche Geräte leisten.',
            'لا تستطيع كل عائلة أن تشتري أجهزة كهذه.',
          ),
          Phrase(
            'Das Internet an unserer Schule ist hoffnungslos überlastet.',
            'الإنترنت في مدرستنا مضغوط إلى حدّ ميؤوس منه.',
          ),
          Phrase(
            'Lernprogramme passen sich dem Tempo des Schülers an.',
            'برامج التعلّم تتكيّف مع سرعة التلميذ.',
          ),
          Phrase(
            'Die Lehrkräfte müssen entsprechend geschult werden.',
            'يجب تدريب المعلّمين على ذلك.',
          ),
          Phrase(
            'Beim Tippen prägt man sich den Stoff schlechter ein.',
            'عند الكتابة على لوحة المفاتيح يُحفظ الدرس أقل.',
          ),
          Phrase(
            'Kranke Kinder können dem Unterricht von zu Hause aus folgen.',
            'يستطيع الأطفال المرضى متابعة الدرس من البيت.',
          ),
          Phrase(
            'Der schwere Schulranzen gehört damit der Vergangenheit an.',
            'هكذا تصبح الحقيبة المدرسية الثقيلة من الماضي.',
          ),
          Phrase(
            'Kinder brauchen klare Grenzen, auch im Netz.',
            'يحتاج الأطفال إلى حدود واضحة، حتى على الإنترنت.',
          ),
        ],
        questions: [
          Phrase(
            'Ab welchem Alter sollten Kinder ein eigenes Gerät besitzen?',
            'من أي عمر ينبغي أن يملك الأطفال جهازاً خاصاً؟',
          ),
          Phrase(
            'Welche Rolle spielte Technik in Ihrer eigenen Schulzeit?',
            'ما دور التقنية في أيام دراستك أنت؟',
          ),
          Phrase(
            'Was kann eine Lehrerin leisten, was kein Programm schafft?',
            'ماذا تستطيع المعلّمة أن تفعل ولا يستطيعه أي برنامج؟',
          ),
          Phrase(
            'Lernen Sie lieber mit Büchern oder digital?',
            'هل تفضّل التعلّم بالكتب أم رقمياً؟',
          ),
          Phrase(
            'Wie lässt sich verhindern, dass Schüler abgelenkt werden?',
            'كيف يمكن منع تشتّت انتباه التلاميذ؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-school-grades',
    titleGerman: 'Schule ohne Noten',
    title: 'مدرسة بلا علامات',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Ludger',
            'An der Schule meiner Tochter sollen die Noten abgeschafft werden.',
            'في مدرسة ابنتي يُراد إلغاء العلامات.',
          ),
          DialogueLine(
            'Meriem',
            'Na endlich! Eine Zahl sagt doch nichts darüber aus, was ein Kind wirklich kann.',
            'أخيراً! الرقم لا يقول شيئاً عمّا يستطيعه الطفل فعلاً.',
          ),
          DialogueLine(
            'Ludger',
            'Mir hat sie immer gezeigt, wo ich stehe. Das war hilfreich.',
            'كانت دائماً تبيّن لي أين أقف. وكان ذلك مفيداً.',
          ),
          DialogueLine(
            'Meriem',
            'Weil du gute hattest! Mich haben sie in Mathe jahrelang entmutigt.',
            'لأن علاماتك كانت جيدة! أمّا أنا فأحبطتني في الرياضيات سنوات.',
          ),
          DialogueLine(
            'Ludger',
            'Und was bekommen die Eltern stattdessen?',
            'وماذا يحصل عليه الأولياء بدلاً منها؟',
          ),
          DialogueLine(
            'Meriem',
            'Einen Brief, in dem Stärken und nächste Schritte beschrieben werden.',
            'رسالة تصف نقاط القوّة والخطوات القادمة.',
          ),
          DialogueLine(
            'Ludger',
            'Klingt sinnvoll, bedeutet für die Lehrer aber eine Menge Arbeit.',
            'يبدو معقولاً، لكنه يعني عملاً كثيراً للمعلّمين.',
          ),
          DialogueLine(
            'Meriem',
            'Das ist es wert, wenn die Kinder wieder aus Neugier lernen.',
            'يستحقّ ذلك إذا عاد الأطفال يتعلّمون بدافع الفضول.',
          ),
        ],
        phrases: [
          Phrase(
            'Noten setzen schon Sechsjährige unter Druck.',
            'العلامات تضغط حتى على أطفال في السادسة.',
          ),
          Phrase(
            'Ohne Vergleich fehlt manchen der Ansporn.',
            'من دون مقارنة ينقص الحافز عند بعضهم.',
          ),
          Phrase(
            'Spätestens bei der Bewerbung wird nach dem Zeugnis gefragt.',
            'عند تقديم طلب عمل يُسأل عن الشهادة على أبعد حدّ.',
          ),
          Phrase(
            'Zwei Lehrer bewerten denselben Aufsatz oft völlig unterschiedlich.',
            'كثيراً ما يقيّم معلّمان النص نفسه بصورة مختلفة تماماً.',
          ),
          Phrase(
            'Man lernt für die Prüfung und vergisst danach alles.',
            'يتعلّم الإنسان للامتحان ثم ينسى كل شيء.',
          ),
          Phrase(
            'Ein Lob spornt mehr an als eine Drohung.',
            'المدح يحفّز أكثر من التهديد.',
          ),
          Phrase(
            'Sitzenbleiben hat noch niemandem geholfen.',
            'الرسوب وإعادة السنة لم يفيدا أحداً.',
          ),
          Phrase(
            'Kinder entwickeln sich in unterschiedlichem Tempo.',
            'يتطوّر الأطفال بسرعات مختلفة.',
          ),
          Phrase(
            'Aus Fehlern darf man lernen, statt sich zu schämen.',
            'يجوز أن نتعلّم من الأخطاء بدل أن نخجل منها.',
          ),
          Phrase(
            'In Klasse neun sind Abschlussnoten wohl unvermeidbar.',
            'في الصف التاسع لا مفرّ على الأرجح من العلامات النهائية.',
          ),
        ],
        questions: [
          Phrase(
            'Wie haben Noten Ihre Schulzeit geprägt?',
            'كيف أثّرت العلامات في أيام دراستك؟',
          ),
          Phrase(
            'Womit könnte man Leistungen gerechter bewerten?',
            'بماذا يمكن تقييم الأداء بصورة أعدل؟',
          ),
          Phrase(
            'Brauchen Schüler Ihrer Erfahrung nach Druck, um zu lernen?',
            'هل يحتاج التلاميذ إلى الضغط ليتعلّموا، حسب تجربتك؟',
          ),
          Phrase(
            'Welches Schulfach hat Ihnen am meisten für das Leben gebracht?',
            'أي مادة دراسية أفادتك أكثر في الحياة؟',
          ),
          Phrase(
            'Wie streng wird in Ihrem Heimatland benotet?',
            'ما مدى صرامة التقييم في بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-homework-debate',
    titleGerman: 'Hausaufgaben abschaffen?',
    title: 'إلغاء الواجبات المنزلية؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Sina',
            'Gestern haben wir bis neun Uhr abends über Bruchrechnung gestritten.',
            'بقينا أمس نتخاصم حول الكسور حتى التاسعة مساءً.',
          ),
          DialogueLine(
            'Wassim',
            'Kommt mir bekannt vor. Bei uns fließen regelmäßig Tränen.',
            'هذا مألوف عندي. الدموع تنزل عندنا بانتظام.',
          ),
          DialogueLine(
            'Sina',
            'Von mir aus könnte man Hausaufgaben komplett streichen.',
            'من جهتي يمكن حذف الواجبات تماماً.',
          ),
          DialogueLine(
            'Wassim',
            'So weit würde ich nicht gehen. Ohne Übung bleibt doch nichts hängen.',
            'لا أذهب إلى هذا الحدّ. من دون تمرين لا يبقى شيء في الذهن.',
          ),
          DialogueLine(
            'Sina',
            'Üben könnten sie auch in der Schule, wo ihnen jemand hilft.',
            'يمكنهم التمرّن في المدرسة أيضاً، حيث يساعدهم أحد.',
          ),
          DialogueLine(
            'Wassim',
            'Das wäre gerechter, denn nicht alle Eltern können helfen.',
            'سيكون ذلك أعدل، لأن بعض الأولياء لا يستطيعون المساعدة.',
          ),
          DialogueLine(
            'Sina',
            'Eben! Wer sich Nachhilfe leisten kann, ist klar im Vorteil.',
            'بالضبط! من يقدر على دروس خصوصية يكون في موقع أفضل بوضوح.',
          ),
          DialogueLine(
            'Wassim',
            'Lass uns das beim nächsten Elternabend zur Sprache bringen.',
            'لنطرح هذا في أمسية الأولياء القادمة.',
          ),
        ],
        phrases: [
          Phrase(
            'Hausaufgaben fördern die Selbstständigkeit.',
            'الواجبات المنزلية تنمّي الاعتماد على النفس.',
          ),
          Phrase(
            'Nach einem langen Schultag ist die Luft raus.',
            'بعد يوم دراسي طويل لا تبقى طاقة.',
          ),
          Phrase(
            'Nachmittags sollten Kinder lieber draußen toben.',
            'الأفضل أن يلعب الأطفال في الخارج بعد الظهر.',
          ),
          Phrase(
            'Manche Lehrer sprechen sich nicht miteinander ab.',
            'بعض المعلّمين لا ينسّقون فيما بينهم.',
          ),
          Phrase(
            'Eine halbe Stunde täglich halte ich für zumutbar.',
            'أرى أن نصف ساعة في اليوم أمر مقبول.',
          ),
          Phrase(
            'Vokabeln muss man nun einmal zu Hause pauken.',
            'الكلمات لا بدّ من حفظها في البيت.',
          ),
          Phrase(
            'Abschreiben bringt überhaupt nichts.',
            'النقل من الآخرين لا يفيد أبداً.',
          ),
          Phrase(
            'Ich will nicht die Hilfslehrerin meiner Kinder sein.',
            'لا أريد أن أكون معلّمة مساعدة لأطفالي.',
          ),
          Phrase(
            'Am Wochenende bleibt der Schulranzen zu.',
            'في نهاية الأسبوع تبقى الحقيبة المدرسية مغلقة.',
          ),
          Phrase(
            'Ein fester Platz und feste Zeiten wirken Wunder.',
            'المكان الثابت والأوقات الثابتة يصنعان المعجزات.',
          ),
        ],
        questions: [
          Phrase(
            'Wie viel Zeit haben Sie als Kind mit Hausaufgaben verbracht?',
            'كم من الوقت قضيت في الواجبات وأنت طفل؟',
          ),
          Phrase(
            'Sollten Eltern bei den Aufgaben helfen oder sich heraushalten?',
            'هل ينبغي أن يساعد الأولياء في الواجبات أم يبتعدوا عنها؟',
          ),
          Phrase(
            'Welche Art von Übung bringt Ihnen beim Deutschlernen am meisten?',
            'أي نوع من التمارين يفيدك أكثر في تعلّم الألمانية؟',
          ),
          Phrase(
            'Was spricht für eine Schule ohne Aufgaben für zu Hause?',
            'ما الذي يدعم مدرسة بلا واجبات في البيت؟',
          ),
          Phrase(
            'Wie motiviert man ein Kind, das keine Lust zum Lernen hat?',
            'كيف نحفّز طفلاً لا رغبة له في التعلّم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-all-day-school',
    titleGerman: 'Bis vier Uhr in der Schule',
    title: 'في المدرسة حتى الرابعة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Annett',
            'Die Grundschule im Viertel wird ab nächstem Jahr zur Ganztagsschule.',
            'المدرسة الابتدائية في الحيّ ستعمل طوال اليوم ابتداءً من السنة القادمة.',
          ),
          DialogueLine(
            'Youssef',
            'Das heißt, unser Sohn käme erst um vier nach Hause?',
            'يعني ذلك أن ابننا سيعود إلى البيت في الرابعة فقط؟',
          ),
          DialogueLine(
            'Annett',
            'Ja, dafür mit Mittagessen, Sport und betreuter Lernzeit.',
            'نعم، لكن مع غداء ورياضة ووقت للتعلّم بإشراف.',
          ),
          DialogueLine(
            'Youssef',
            'Und wann soll er dann noch Klavier spielen oder sich langweilen?',
            'ومتى يعزف البيانو إذن أو يشعر بالملل؟',
          ),
          DialogueLine(
            'Annett',
            'Sich langweilen? Das nennst du ein Argument?',
            'يشعر بالملل؟ هل تسمّي هذا حجّة؟',
          ),
          DialogueLine(
            'Youssef',
            'Durchaus. Kinder brauchen Zeit, die niemand für sie verplant.',
            'بالتأكيد. يحتاج الأطفال إلى وقت لا يخطّطه أحد لهم.',
          ),
          DialogueLine(
            'Annett',
            'Der Freitagnachmittag bleibt frei. Und ich könnte endlich wieder voll arbeiten.',
            'بعد ظهر الجمعة يبقى حرّاً. وأستطيع أخيراً أن أعود إلى العمل بدوام كامل.',
          ),
          DialogueLine(
            'Youssef',
            'Das ist natürlich ein gewichtiger Punkt. Schauen wir uns die Schule am Tag der offenen Tür an.',
            'هذه نقطة مهمّة طبعاً. لنزر المدرسة في يوم الأبواب المفتوحة.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Betreuung am Nachmittag ist lückenlos gesichert.',
            'الإشراف بعد الظهر مضمون بلا انقطاع.',
          ),
          Phrase(
            'Berufstätige Eltern atmen auf.',
            'يتنفّس الأولياء العاملون الصعداء.',
          ),
          Phrase(
            'Das Essen wird jeden Tag frisch zubereitet.',
            'يُحضَّر الطعام طازجاً كل يوم.',
          ),
          Phrase(
            'Vereine klagen darüber, dass ihnen der Nachwuchs fehlt.',
            'تشتكي النوادي من نقص الصغار.',
          ),
          Phrase(
            'Schwächere Schüler erhalten dort gezielte Förderung.',
            'يحصل التلاميذ الأضعف هناك على دعم خاص.',
          ),
          Phrase(
            'Mein Kind ist abends völlig überdreht.',
            'طفلي يكون في المساء شديد الهيجان من التعب.',
          ),
          Phrase(
            'Freundschaften entstehen beim gemeinsamen Spielen.',
            'تنشأ الصداقات أثناء اللعب معاً.',
          ),
          Phrase(
            'Die Teilnahme ist an drei Tagen verpflichtend.',
            'الحضور إجباري في ثلاثة أيام.',
          ),
          Phrase(
            'Räume zum Ausruhen fehlen leider noch.',
            'ما زالت غرف الراحة ناقصة للأسف.',
          ),
          Phrase(
            'Jede Familie sollte selbst wählen dürfen.',
            'ينبغي أن يُسمح لكل عائلة بأن تختار بنفسها.',
          ),
        ],
        questions: [
          Phrase(
            'Wie lange dauert ein Schultag in Ihrem Heimatland?',
            'كم يدوم اليوم الدراسي في بلدك؟',
          ),
          Phrase(
            'Welche Vorteile hat eine Schule, die den ganzen Tag geöffnet ist?',
            'ما فوائد مدرسة مفتوحة طوال اليوم؟',
          ),
          Phrase(
            'Was haben Sie als Kind an freien Nachmittagen gemacht?',
            'ماذا كنت تفعل وأنت طفل بعد الظهر عندما كنت حرّاً؟',
          ),
          Phrase(
            'Wer sollte Kinder erziehen: vor allem die Eltern oder auch der Staat?',
            'من ينبغي أن يربّي الأطفال: الوالدان أساساً أم الدولة أيضاً؟',
          ),
          Phrase(
            'Welche Angebote am Nachmittag fänden Sie sinnvoll?',
            'أي أنشطة بعد الظهر تراها مفيدة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-ai-at-university',
    titleGerman: 'Die Hausarbeit aus dem Computer',
    title: 'بحث جامعي كتبه الحاسوب',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Professor Kühn',
            'Ihre Hausarbeit klingt ungewöhnlich glatt. Haben Sie Hilfe in Anspruch genommen?',
            'بحثك مكتوب بأسلوب سلس على غير العادة. هل استعنت بأحد؟',
          ),
          DialogueLine(
            'Dalia',
            'Ich habe ein KI-Programm genutzt, um die Gliederung zu überprüfen.',
            'استعملت برنامج ذكاء اصطناعي لمراجعة المخطّط.',
          ),
          DialogueLine(
            'Professor Kühn',
            'Nur die Gliederung? Zwei der angegebenen Bücher existieren nämlich nicht.',
            'المخطّط فقط؟ فكتابان من الكتب المذكورة لا وجود لهما.',
          ),
          DialogueLine(
            'Dalia',
            'Oh nein. Das Programm hat sie mir vorgeschlagen, und ich habe es nicht nachgeprüft.',
            'يا إلهي. اقترحهما عليّ البرنامج ولم أتحقّق منهما.',
          ),
          DialogueLine(
            'Professor Kühn',
            'Genau darin liegt die Gefahr: Es erfindet Quellen, ohne mit der Wimper zu zucken.',
            'هنا الخطر بالضبط: يخترع مصادر بلا أي تردّد.',
          ),
          DialogueLine(
            'Dalia',
            'Es tut mir leid. Muss ich nun das ganze Seminar wiederholen?',
            'أنا آسفة. هل عليّ الآن أن أعيد المادة كلّها؟',
          ),
          DialogueLine(
            'Professor Kühn',
            'Nein. Sie waren ehrlich. Überarbeiten Sie den Text und erklären Sie mir mündlich Ihren Gedankengang.',
            'لا. كنت صادقة. راجعي النص واشرحي لي شفوياً تسلسل أفكارك.',
          ),
          DialogueLine(
            'Dalia',
            'Danke für diese Chance. Beim nächsten Mal lege ich offen, was ich verwendet habe.',
            'شكراً على هذه الفرصة. في المرّة القادمة أذكر بوضوح ما استعملته.',
          ),
        ],
        phrases: [
          Phrase(
            'Man muss kennzeichnen, welche Hilfsmittel man benutzt hat.',
            'يجب ذكر الوسائل المساعدة التي استُعملت.',
          ),
          Phrase(
            'Das Denken nimmt einem keine Maschine ab.',
            'لا توجد آلة تفكّر بدلاً منك.',
          ),
          Phrase(
            'Als Ideengeber ist so ein Programm durchaus brauchbar.',
            'برنامج كهذا نافع فعلاً كمصدر للأفكار.',
          ),
          Phrase(
            'Der Verdacht ließ sich nicht eindeutig beweisen.',
            'لم يكن ممكناً إثبات الشبهة بوضوح.',
          ),
          Phrase(
            'Mündliche Prüfungen gewinnen dadurch an Bedeutung.',
            'تزداد أهمّية الامتحانات الشفوية بذلك.',
          ),
          Phrase(
            'Wer betrügt, schadet in erster Linie sich selbst.',
            'من يغشّ يضرّ نفسه أوّلاً.',
          ),
          Phrase(
            'Die Universität arbeitet derzeit an klaren Richtlinien.',
            'تعمل الجامعة حالياً على قواعد واضحة.',
          ),
          Phrase(
            'Meine Formulierungen sind vielleicht holprig, aber sie sind von mir.',
            'قد تكون عباراتي غير سلسة، لكنها من عندي.',
          ),
          Phrase(
            'Ein Verbot ließe sich ohnehin nicht durchsetzen.',
            'لا يمكن تطبيق المنع على كل حال.',
          ),
          Phrase(
            'Fakten sollte man stets an einer zweiten Stelle überprüfen.',
            'ينبغي التحقّق من الحقائق دائماً في مصدر ثانٍ.',
          ),
        ],
        questions: [
          Phrase(
            'Wofür nutzen Sie künstliche Intelligenz beim Lernen?',
            'في ماذا تستعمل الذكاء الاصطناعي أثناء التعلّم؟',
          ),
          Phrase(
            'Wo verläuft für Sie die Grenze zwischen Hilfe und Betrug?',
            'أين الحدّ عندك بين المساعدة والغشّ؟',
          ),
          Phrase(
            'Welche Fähigkeiten verlernen wir womöglich durch solche Programme?',
            'أي قدرات قد نفقدها بسبب هذه البرامج؟',
          ),
          Phrase(
            'Wie sollten Universitäten auf diese Entwicklung reagieren?',
            'كيف ينبغي أن تتعامل الجامعات مع هذا التطوّر؟',
          ),
          Phrase(
            'Vertrauen Sie den Antworten eines Computers mehr als denen eines Menschen?',
            'هل تثق بأجوبة الحاسوب أكثر من أجوبة إنسان؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-lifelong-learning',
    titleGerman: 'Mit fünfzig noch einmal studieren',
    title: 'الدراسة الجامعية في الخمسين',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Gunda',
            'Ich habe mich an der Uni eingeschrieben. Geschichte, erstes Semester!',
            'سجّلت في الجامعة. تاريخ، الفصل الأول!',
          ),
          DialogueLine(
            'Hakim',
            'Mit fünfzig? Alle Achtung! Wie bist du denn auf diese Idee gekommen?',
            'في الخمسين؟ كل الاحترام! كيف جاءتك هذه الفكرة؟',
          ),
          DialogueLine(
            'Gunda',
            'Damals musste ich Geld verdienen. Jetzt sind die Kinder aus dem Haus.',
            'في ذلك الوقت كان عليّ أن أكسب المال. والآن غادر الأولاد البيت.',
          ),
          DialogueLine(
            'Hakim',
            'Hast du keine Angst, zwischen lauter Zwanzigjährigen aufzufallen?',
            'ألا تخافين أن تلفتي الأنظار بين شباب في العشرين؟',
          ),
          DialogueLine(
            'Gunda',
            'Am ersten Tag hielten mich alle für die Dozentin. Das war eher komisch.',
            'في اليوم الأول ظنّني الجميع الأستاذة. كان ذلك مضحكاً أكثر.',
          ),
          DialogueLine(
            'Hakim',
            'Und das Lernen? Fällt es dir schwerer als früher?',
            'والتعلّم؟ هل هو أصعب عليك من قبل؟',
          ),
          DialogueLine(
            'Gunda',
            'Auswendiglernen schon. Dafür verstehe ich Zusammenhänge viel schneller.',
            'الحفظ نعم. لكني أفهم العلاقات بين الأشياء أسرع بكثير.',
          ),
          DialogueLine(
            'Hakim',
            'Du machst mir richtig Mut. Vielleicht hole ich mein Abitur doch noch nach.',
            'أنت تشجّعينني فعلاً. ربما أحصل على البكالوريا رغم كل شيء.',
          ),
        ],
        phrases: [
          Phrase(
            'Lernen hält den Geist beweglich.',
            'التعلّم يحافظ على نشاط العقل.',
          ),
          Phrase(
            'Was Hänschen nicht lernt, kann Hans durchaus noch lernen.',
            'ما لم يتعلّمه الصغير يستطيع أن يتعلّمه وهو كبير.',
          ),
          Phrase(
            'Ich möchte mir einen alten Traum erfüllen.',
            'أريد أن أحقّق حلماً قديماً.',
          ),
          Phrase(
            'Abendkurse lassen sich gut mit dem Beruf verbinden.',
            'يمكن الجمع بسهولة بين الدورات المسائية والعمل.',
          ),
          Phrase(
            'Berufserfahrung wird teilweise angerechnet.',
            'تُحسب الخبرة المهنية جزئياً.',
          ),
          Phrase(
            'In meinem Alter muss ich niemandem mehr etwas beweisen.',
            'في عمري لم يعد عليّ أن أثبت شيئاً لأحد.',
          ),
          Phrase(
            'Wissen veraltet heute schneller als je zuvor.',
            'تصبح المعارف اليوم قديمة أسرع من أي وقت مضى.',
          ),
          Phrase(
            'Mein Arbeitgeber übernimmt einen Teil der Kosten.',
            'يتحمّل ربّ العمل جزءاً من التكاليف.',
          ),
          Phrase(
            'Von den Jüngeren habe ich gelernt, digital zu arbeiten.',
            'تعلّمت من الأصغر سناً أن أعمل رقمياً.',
          ),
          Phrase(
            'Der Neugier sind keine Altersgrenzen gesetzt.',
            'لا حدود عمرية للفضول.',
          ),
        ],
        questions: [
          Phrase(
            'Was würden Sie studieren, wenn Zeit und Geld keine Rolle spielten?',
            'ماذا تدرس لو لم يكن للوقت والمال أهمّية؟',
          ),
          Phrase(
            'Lernt man als Erwachsener anders als in der Kindheit?',
            'هل يتعلّم الكبير بطريقة مختلفة عن الصغير؟',
          ),
          Phrase(
            'Welche Fertigkeit haben Sie sich selbst beigebracht?',
            'أي مهارة علّمتها لنفسك بنفسك؟',
          ),
          Phrase(
            'Wie reagiert die Gesellschaft in Ihrem Land auf ältere Studierende?',
            'كيف ينظر المجتمع في بلدك إلى الطلاب الكبار في السنّ؟',
          ),
          Phrase(
            'Was hindert viele Erwachsene daran, sich weiterzubilden?',
            'ما الذي يمنع كثيراً من الكبار من مواصلة التعلّم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-study-dropout',
    titleGerman: 'Das Studium abbrechen',
    title: 'ترك الدراسة الجامعية',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Fenja',
            'Du warst letzte Woche in keiner einzigen Vorlesung. Was ist los?',
            'لم تحضر أي محاضرة في الأسبوع الماضي. ما الأمر؟',
          ),
          DialogueLine(
            'Idris',
            'Ich glaube, Jura ist einfach nicht das Richtige für mich.',
            'أظنّ أن الحقوق ببساطة لا تناسبني.',
          ),
          DialogueLine(
            'Fenja',
            'Nach vier Semestern? Das ist eine schwerwiegende Entscheidung.',
            'بعد أربعة فصول؟ هذا قرار خطير.',
          ),
          DialogueLine(
            'Idris',
            'Gerade deshalb. Je länger ich warte, desto schwerer wird der Absprung.',
            'لهذا السبب بالضبط. كلما انتظرت أكثر صعب عليّ الخروج.',
          ),
          DialogueLine(
            'Fenja',
            'Wissen deine Eltern Bescheid?',
            'هل يعرف والداك بالأمر؟',
          ),
          DialogueLine(
            'Idris',
            'Noch nicht. Mein Vater ist Anwalt und wäre maßlos enttäuscht.',
            'ليس بعد. أبي محامٍ وسيخيب أمله كثيراً.',
          ),
          DialogueLine(
            'Fenja',
            'Es ist aber dein Leben. Wozu hättest du denn Lust?',
            'لكنها حياتك أنت. وماذا تحبّ أن تفعل؟',
          ),
          DialogueLine(
            'Idris',
            'Zu etwas Handfestem. Nächsten Monat arbeite ich zur Probe in einer Tischlerei.',
            'شيئاً ملموساً. الشهر القادم أعمل تجربةً في ورشة نجارة.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich habe das Fach nur meinen Eltern zuliebe gewählt.',
            'اخترت هذا التخصّص إرضاءً لوالديّ فقط.',
          ),
          Phrase(
            'Ein Umweg ist keine verlorene Zeit.',
            'الطريق الأطول ليس وقتاً ضائعاً.',
          ),
          Phrase(
            'Lass dich beraten, bevor du etwas unterschreibst.',
            'استشر أحداً قبل أن توقّع أي شيء.',
          ),
          Phrase(
            'Durch die Prüfung bin ich zweimal gefallen.',
            'رسبت في الامتحان مرّتين.',
          ),
          Phrase('Ich komme mir wie ein Versager vor.', 'أشعر بأني فاشل.'),
          Phrase(
            'Vielleicht hilft dir erst einmal ein Urlaubssemester.',
            'ربما يفيدك أولاً فصل بلا دراسة.',
          ),
          Phrase(
            'Betriebe schätzen Bewerber mit Studienerfahrung.',
            'الشركات تقدّر المتقدّمين الذين جرّبوا الدراسة الجامعية.',
          ),
          Phrase(
            'Hauptsache, du triffst die Wahl nicht aus Angst.',
            'المهمّ ألا تختار بدافع الخوف.',
          ),
          Phrase(
            'Mir ist eine Last von den Schultern gefallen.',
            'سقط عن كتفيّ حمل ثقيل.',
          ),
          Phrase(
            'Man darf seine Meinung ändern.',
            'يحقّ للإنسان أن يغيّر رأيه.',
          ),
        ],
        questions: [
          Phrase(
            'Haben Sie schon einmal etwas abgebrochen, was Ihnen wichtig war?',
            'هل تركت مرّة شيئاً كان مهمّاً لك قبل أن تكمله؟',
          ),
          Phrase(
            'Wie groß war der Einfluss Ihrer Familie auf Ihre Berufswahl?',
            'ما مدى تأثير عائلتك في اختيار مهنتك؟',
          ),
          Phrase(
            'Wann sollte man durchhalten und wann aufhören?',
            'متى ينبغي أن نصبر ومتى نتوقّف؟',
          ),
          Phrase(
            'Hat ein Handwerk in Ihrem Land weniger Ansehen als ein Studium?',
            'هل للحِرفة في بلدك قيمة أقل من الدراسة الجامعية؟',
          ),
          Phrase(
            'Wem erzählen Sie zuerst von einer schwierigen Entscheidung?',
            'لمن تحكي أولاً عن قرار صعب؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-scholarship',
    titleGerman: 'Das Auswahlgespräch für ein Stipendium',
    title: 'مقابلة للحصول على منحة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Frau Dr. Harms',
            'Was unterscheidet Sie von den anderen dreihundert Bewerbern?',
            'ما الذي يميّزك عن المتقدّمين الثلاثمئة الآخرين؟',
          ),
          DialogueLine(
            'Zeineb',
            'Vermutlich mein Weg. Ich bin die Erste in meiner Familie, die studiert.',
            'ربما طريقي. أنا أول من يدرس في الجامعة في عائلتي.',
          ),
          DialogueLine(
            'Frau Dr. Harms',
            'Das nötigt mir Respekt ab. Wie finanzieren Sie sich bisher?',
            'هذا يستحقّ احترامي. كيف تموّلين نفسك حتى الآن؟',
          ),
          DialogueLine(
            'Zeineb',
            'Ich arbeite zwanzig Stunden pro Woche in einem Labor, was auf Kosten der Forschung geht.',
            'أعمل عشرين ساعة في الأسبوع في مختبر، وذلك على حساب بحثي.',
          ),
          DialogueLine(
            'Frau Dr. Harms',
            'Unsere Stiftung erwartet auch gesellschaftliches Engagement.',
            'تنتظر مؤسّستنا أيضاً مشاركة في خدمة المجتمع.',
          ),
          DialogueLine(
            'Zeineb',
            'Seit drei Jahren gebe ich geflüchteten Jugendlichen Nachhilfe in Chemie.',
            'أعطي منذ ثلاث سنوات شباباً لاجئين دروساً في الكيمياء.',
          ),
          DialogueLine(
            'Frau Dr. Harms',
            'Und wo sehen Sie sich in zehn Jahren?',
            'وأين ترين نفسك بعد عشر سنوات؟',
          ),
          DialogueLine(
            'Zeineb',
            'An einer Hochschule, an der ich genau solchen jungen Leuten Mut mache.',
            'في جامعة أشجّع فيها شباباً مثلهم تماماً.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich habe mich sorgfältig auf das Gespräch vorbereitet.',
            'استعددت للمقابلة بعناية.',
          ),
          Phrase(
            'Mein Motivationsschreiben umfasst zwei Seiten.',
            'رسالة الدافع التي كتبتها من صفحتين.',
          ),
          Phrase(
            'Die Förderung läuft zunächst über zwölf Monate.',
            'يستمرّ الدعم أوّلاً اثني عشر شهراً.',
          ),
          Phrase(
            'Bewerben kann sich, wer überdurchschnittliche Leistungen vorweist.',
            'يستطيع أن يتقدّم من يثبت نتائج فوق المتوسّط.',
          ),
          Phrase(
            'Auf diese Frage war ich nicht gefasst.',
            'لم أكن أتوقّع هذا السؤال.',
          ),
          Phrase(
            'Darf ich einen Moment darüber nachdenken?',
            'هل تسمحون لي أن أفكّر في ذلك لحظة؟',
          ),
          Phrase(
            'Es kommt nicht nur auf die Noten an.',
            'لا يتعلّق الأمر بالعلامات فقط.',
          ),
          Phrase(
            'Zwei Gutachten von Professoren liegen der Bewerbung bei.',
            'مع الطلب تقريران من أستاذين.',
          ),
          Phrase(
            'Eine Absage wäre kein Weltuntergang.',
            'الرفض لن يكون نهاية العالم.',
          ),
          Phrase(
            'Die Zusage kam an einem Dienstagmorgen.',
            'جاءت الموافقة صباح يوم ثلاثاء.',
          ),
        ],
        questions: [
          Phrase(
            'Wie würden Sie sich in drei Sätzen vorstellen?',
            'كيف تقدّم نفسك في ثلاث جمل؟',
          ),
          Phrase(
            'Auf welche Leistung sind Sie besonders stolz?',
            'بأي إنجاز تفتخر أكثر من غيره؟',
          ),
          Phrase(
            'Wofür würden Sie ein Stipendium verwenden?',
            'في ماذا تستعمل المنحة؟',
          ),
          Phrase(
            'Sollte ein Studium für alle kostenlos sein?',
            'هل ينبغي أن تكون الدراسة الجامعية مجانية للجميع؟',
          ),
          Phrase(
            'Wie gehen Sie mit Nervosität vor wichtigen Gesprächen um?',
            'كيف تتعامل مع التوتّر قبل المقابلات المهمّة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-early-languages',
    titleGerman: 'Englisch schon im Kindergarten',
    title: 'الإنجليزية منذ الروضة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Roswitha',
            'Du willst Lina mit vier Jahren schon Englisch beibringen lassen?',
            'هل تريد أن تتعلّم لينا الإنجليزية وعمرها أربع سنوات؟',
          ),
          DialogueLine(
            'Farid',
            'Warum nicht? In dem Alter saugen Kinder Sprachen auf wie ein Schwamm.',
            'ولمَ لا؟ في هذا العمر يمتصّ الأطفال اللغات كالإسفنج.',
          ),
          DialogueLine(
            'Roswitha',
            'Sie wächst doch ohnehin mit Arabisch und Deutsch auf.',
            'هي تكبر أصلاً مع العربية والألمانية.',
          ),
          DialogueLine(
            'Farid',
            'Eben, sie ist daran gewöhnt, zwischen Sprachen zu wechseln.',
            'بالضبط، هي متعوّدة على الانتقال بين اللغات.',
          ),
          DialogueLine(
            'Roswitha',
            'Und wenn sie am Ende keine richtig beherrscht?',
            'وماذا لو لم تتقن في النهاية أي لغة؟',
          ),
          DialogueLine(
            'Farid',
            'Diese Sorge gilt unter Fachleuten als überholt.',
            'هذا الخوف يعتبره المختصّون قديماً.',
          ),
          DialogueLine(
            'Roswitha',
            'Mir wäre wichtig, dass sie es spielerisch lernt und nicht paukt.',
            'يهمّني أن تتعلّم باللعب لا بالحفظ.',
          ),
          DialogueLine(
            'Farid',
            'Keine Sorge, dort wird gesungen und gebastelt. Vokabeltests gibt es nicht.',
            'لا تقلقي، هناك يغنّون ويصنعون أشياء. ولا توجد اختبارات كلمات.',
          ),
        ],
        phrases: [
          Phrase(
            'Je früher man anfängt, desto natürlicher klingt die Aussprache.',
            'كلما بدأ الإنسان مبكراً كان نطقه طبيعياً أكثر.',
          ),
          Phrase(
            'Kinder haben keine Scheu, Fehler zu machen.',
            'لا يخاف الأطفال من ارتكاب الأخطاء.',
          ),
          Phrase(
            'Ohne regelmäßigen Gebrauch geht alles wieder verloren.',
            'من دون استعمال منتظم يضيع كل شيء.',
          ),
          Phrase(
            'Eine Sprache ist mehr als Wortschatz und Grammatik.',
            'اللغة أكثر من كلمات وقواعد.',
          ),
          Phrase(
            'Die Muttersprache bildet das Fundament.',
            'اللغة الأم هي الأساس.',
          ),
          Phrase(
            'Manche Eltern übertreiben es mit der Förderung.',
            'بعض الأولياء يبالغون في تنمية قدرات أطفالهم.',
          ),
          Phrase(
            'Er mischt die Wörter, wie es ihm gerade passt.',
            'هو يخلط الكلمات كما يناسبه في تلك اللحظة.',
          ),
          Phrase(
            'Unsere Erzieherin spricht ausschließlich Englisch mit den Kleinen.',
            'مربّيتنا لا تتكلّم مع الصغار إلا بالإنجليزية.',
          ),
          Phrase(
            'Ausreichend Schlaf und Spiel sind mindestens ebenso wichtig.',
            'النوم الكافي واللعب مهمّان بالقدر نفسه على الأقل.',
          ),
          Phrase(
            'Mehrsprachigkeit erleichtert das Erlernen weiterer Sprachen.',
            'إتقان عدّة لغات يسهّل تعلّم لغات أخرى.',
          ),
        ],
        questions: [
          Phrase(
            'Wie alt waren Sie, als Sie Ihre erste Fremdsprache lernten?',
            'كم كان عمرك عندما تعلّمت أول لغة أجنبية؟',
          ),
          Phrase(
            'In welcher Sprache träumen oder rechnen Sie?',
            'بأي لغة تحلم أو تحسب؟',
          ),
          Phrase(
            'Welche Sprache sollte jedes Kind Ihrer Ansicht nach lernen?',
            'أي لغة ينبغي أن يتعلّمها كل طفل في رأيك؟',
          ),
          Phrase(
            'Was geht verloren, wenn Kinder die Sprache der Großeltern nicht mehr sprechen?',
            'ماذا يضيع عندما لا يتكلّم الأطفال لغة الأجداد؟',
          ),
          Phrase(
            'Kann man eine Sprache lernen, ohne das Land zu kennen?',
            'هل يمكن تعلّم لغة من دون معرفة البلد؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-volunteering',
    titleGerman: 'Ein Pflichtjahr für alle?',
    title: 'سنة خدمة إجبارية للجميع؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Eckhard',
            'Im Radio wurde über ein soziales Pflichtjahr diskutiert. Ich fände das großartig.',
            'ناقشوا في الراديو فكرة سنة خدمة اجتماعية إجبارية. أراها رائعة.',
          ),
          DialogueLine(
            'Salma',
            'Natürlich, du müsstest es ja auch nicht mehr machen!',
            'طبعاً، فأنت لن تضطرّ إلى القيام بها!',
          ),
          DialogueLine(
            'Eckhard',
            'Ich war damals achtzehn Monate Zivi im Altenheim. Das hat mich geprägt.',
            'خدمت وقتها ثمانية عشر شهراً في دار للمسنّين. وترك ذلك أثراً فيّ.',
          ),
          DialogueLine(
            'Salma',
            'Das glaube ich dir. Aber Zwang und Hilfsbereitschaft passen schlecht zusammen.',
            'أصدّقك. لكن الإجبار وحبّ المساعدة لا يجتمعان جيداً.',
          ),
          DialogueLine(
            'Eckhard',
            'Freiwillig kämen viele gar nicht erst auf die Idee.',
            'لو كان الأمر طوعياً لما خطر ببال كثيرين.',
          ),
          DialogueLine(
            'Salma',
            'Dann muss man es attraktiver machen: ordentlich bezahlen und beim Studium anrechnen.',
            'إذن يجب أن نجعله أكثر جاذبية: أجر جيد واحتساب في الدراسة.',
          ),
          DialogueLine(
            'Eckhard',
            'Dagegen hätte ich nichts. Hauptsache, die Generationen begegnen sich wieder.',
            'لا مانع عندي. المهمّ أن تلتقي الأجيال من جديد.',
          ),
          DialogueLine(
            'Salma',
            'Darauf können wir uns einigen: starke Anreize statt Pflicht.',
            'يمكننا أن نتّفق على ذلك: حوافز قوية بدل الإجبار.',
          ),
        ],
        phrases: [
          Phrase(
            'Ein freiwilliges Jahr verschafft einem Zeit zur Orientierung.',
            'سنة تطوّع تمنح الإنسان وقتاً ليعرف طريقه.',
          ),
          Phrase(
            'Der Staat darf nicht über die Lebenszeit junger Menschen verfügen.',
            'لا يحقّ للدولة أن تتصرّف في وقت الشباب.',
          ),
          Phrase(
            'Ich habe dort gelernt, Verantwortung zu tragen.',
            'تعلّمت هناك أن أتحمّل المسؤولية.',
          ),
          Phrase(
            'Pflegeheime sind auf Helfer dringend angewiesen.',
            'دور الرعاية تحتاج إلى المساعدين حاجة ماسّة.',
          ),
          Phrase(
            'Ungelernte Kräfte ersetzen keine Fachleute.',
            'المساعدون بلا تكوين لا يحلّون محلّ المختصّين.',
          ),
          Phrase(
            'Man bekommt ein Taschengeld und Unterkunft gestellt.',
            'يحصل المتطوّع على مصروف جيب وسكن.',
          ),
          Phrase(
            'Der Blick auf das eigene Leben verändert sich.',
            'تتغيّر نظرة الإنسان إلى حياته.',
          ),
          Phrase(
            'Wer etwas gibt, bekommt oft mehr zurück.',
            'من يعطي شيئاً يحصل غالباً على أكثر منه.',
          ),
          Phrase(
            'Auch Rentner könnten sich stärker einbringen.',
            'يستطيع المتقاعدون أيضاً أن يشاركوا أكثر.',
          ),
          Phrase(
            'Meine Abende im Tierheim möchte ich nicht missen.',
            'لا أريد أن أستغني عن أمسياتي في ملجأ الحيوانات.',
          ),
        ],
        questions: [
          Phrase(
            'Wofür würden Sie sich ohne Bezahlung engagieren?',
            'في سبيل ماذا تتطوّع بلا أجر؟',
          ),
          Phrase(
            'Was spricht gegen ein verpflichtendes Jahr?',
            'ما الحجج ضدّ سنة إجبارية؟',
          ),
          Phrase(
            'Wie hilft man sich in Ihrem Land unter Nachbarn?',
            'كيف يتعاون الجيران في بلدك؟',
          ),
          Phrase(
            'Welche Erfahrung sollte jeder junge Mensch einmal machen?',
            'أي تجربة ينبغي أن يعيشها كل شابّ مرّة؟',
          ),
          Phrase(
            'Wer in Ihrem Umfeld ist besonders hilfsbereit?',
            'من في محيطك يحبّ المساعدة أكثر من غيره؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-loneliness',
    titleGerman: 'Einsam mitten in der Großstadt',
    title: 'وحيد وسط المدينة الكبيرة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Beatrix',
            'Sie wohnen seit einem halben Jahr hier, und ich habe Sie noch nie mit Besuch gesehen.',
            'تسكن هنا منذ نصف سنة، ولم أرَ عندك زائراً قطّ.',
          ),
          DialogueLine(
            'Anis',
            'Ich kenne ja auch niemanden. Unter so vielen Menschen fühlt man sich erst recht allein.',
            'فأنا لا أعرف أحداً. وسط كل هؤلاء الناس يشعر الإنسان بالوحدة أكثر.',
          ),
          DialogueLine(
            'Beatrix',
            'Das kenne ich. Nach dem Tod meines Mannes ging es mir ähnlich.',
            'أعرف ذلك. بعد وفاة زوجي كنت في حال مشابهة.',
          ),
          DialogueLine(
            'Anis',
            'Und was hat Ihnen damals geholfen?',
            'وما الذي ساعدك وقتها؟',
          ),
          DialogueLine(
            'Beatrix',
            'Eine Reparaturwerkstatt im Gemeindehaus. Man kommt mit einem Toaster und geht mit Freunden.',
            'ورشة تصليح في دار الحيّ. تأتي بمحمصة خبز وتخرج بأصدقاء.',
          ),
          DialogueLine(
            'Anis',
            'Das klingt sympathisch. Ich bin handwerklich allerdings völlig unbegabt.',
            'يبدو ذلك لطيفاً. لكني بلا أي موهبة في الأعمال اليدوية.',
          ),
          DialogueLine(
            'Beatrix',
            'Umso besser, dann kochen Sie den Kaffee! Kommen Sie am Samstag einfach mit.',
            'هذا أفضل، إذن تعدّ أنت القهوة! تعال معي ببساطة يوم السبت.',
          ),
          DialogueLine(
            'Anis',
            'Sehr gern. Sie sind der erste Mensch hier, der mich eingeladen hat.',
            'بكل سرور. أنت أول شخص هنا يدعوني.',
          ),
        ],
        phrases: [
          Phrase(
            'Alleinsein und Einsamkeit sind zweierlei.',
            'أن تكون وحدك شيء، والوحدة شيء آخر.',
          ),
          Phrase(
            'Über tausend Kontakte im Handy ersetzen keinen Freund.',
            'أكثر من ألف رقم في الهاتف لا يعوّض صديقاً.',
          ),
          Phrase(
            'Viele schämen sich, darüber zu sprechen.',
            'كثيرون يخجلون من الحديث عن ذلك.',
          ),
          Phrase(
            'Einsamkeit macht auf Dauer krank.',
            'الوحدة تُمرض مع مرور الوقت.',
          ),
          Phrase(
            'Der erste Schritt kostet am meisten Überwindung.',
            'الخطوة الأولى هي الأصعب على النفس.',
          ),
          Phrase(
            'Im Treppenhaus grüßt man sich höchstens flüchtig.',
            'في مدخل العمارة يسلّم الناس بعضهم على بعض بسرعة على الأكثر.',
          ),
          Phrase(
            'Seitdem ich einen Hund habe, lerne ich ständig Leute kennen.',
            'منذ أن صار عندي كلب أتعرّف على ناس باستمرار.',
          ),
          Phrase(
            'Jeden Mittwoch essen wir im Hof gemeinsam zu Abend.',
            'نتعشّى معاً في فناء العمارة كل يوم أربعاء.',
          ),
          Phrase(
            'Betroffen sind keineswegs nur ältere Menschen.',
            'لا يصيب ذلك كبار السنّ وحدهم أبداً.',
          ),
          Phrase(
            'Klingeln Sie jederzeit, wenn Ihnen die Decke auf den Kopf fällt.',
            'اضغط على الجرس في أي وقت إذا ضاق بك البيت.',
          ),
        ],
        questions: [
          Phrase(
            'Wo haben Sie nach einem Umzug neue Leute kennengelernt?',
            'أين تعرّفت على ناس جدد بعد الانتقال؟',
          ),
          Phrase(
            'Warum fühlen sich Ihrer Meinung nach so viele Großstädter einsam?',
            'لماذا يشعر كثير من سكّان المدن الكبيرة بالوحدة في رأيك؟',
          ),
          Phrase('Wann sind Sie gern allein?', 'متى تحبّ أن تكون وحدك؟'),
          Phrase(
            'Was könnte eine Stadt gegen Einsamkeit unternehmen?',
            'ماذا تستطيع المدينة أن تفعل ضدّ الوحدة؟',
          ),
          Phrase(
            'Wie eng ist der Kontakt zwischen Nachbarn dort, wo Sie herkommen?',
            'ما مدى قرب العلاقة بين الجيران حيث نشأت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-generations',
    titleGerman: 'Die Jugend von heute',
    title: 'شباب اليوم',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Herr Wiegand',
            'Die jungen Leute wollen ja heutzutage nur noch Freizeit und kein Durchhaltevermögen mehr zeigen.',
            'شباب اليوم لا يريدون إلا وقت الفراغ ولم يعودوا يصبرون على شيء.',
          ),
          DialogueLine(
            'Nele',
            'Moment, das ist ungerecht. Ich arbeite neben dem Studium an drei Abenden im Krankenhaus.',
            'لحظة، هذا ظلم. أنا أعمل إلى جانب الدراسة ثلاثة مساءات في المستشفى.',
          ),
          DialogueLine(
            'Herr Wiegand',
            'Sie vielleicht. Aber mein Enkel hat schon die zweite Ausbildung hingeworfen.',
            'أنت ربما. لكن حفيدي ترك تكوينه الثاني.',
          ),
          DialogueLine(
            'Nele',
            'Womöglich hat er noch nicht gefunden, was zu ihm passt. Wir haben eben mehr Auswahl als Sie damals.',
            'ربما لم يجد بعد ما يناسبه. لدينا اختيار أكثر مما كان عندكم.',
          ),
          DialogueLine(
            'Herr Wiegand',
            'Das stimmt. Mich hat mit fünfzehn niemand gefragt, was ich werden will.',
            'هذا صحيح. لم يسألني أحد وأنا في الخامسة عشرة ماذا أريد أن أكون.',
          ),
          DialogueLine(
            'Nele',
            'Dafür konnten Sie sich vom Lohn ein Haus bauen. Davon kann ich nur träumen.',
            'لكنكم كنتم تستطيعون أن تبنوا بيتاً من أجركم. لا أستطيع إلا أن أحلم بذلك.',
          ),
          DialogueLine(
            'Herr Wiegand',
            'So gesehen hatten wir es beide auf unsere Weise schwer.',
            'من هذه الناحية كان الأمر صعباً على كل منّا بطريقته.',
          ),
          DialogueLine(
            'Nele',
            'Erzählen Sie mir doch einmal, wie das früher war. Ich bringe Kuchen mit.',
            'احكِ لي مرّة كيف كان الأمر في الماضي. سأحضر معي كعكاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Über die Jugend hat man sich schon im Altertum beschwert.',
            'كان الناس يشتكون من الشباب منذ العصور القديمة.',
          ),
          Phrase(
            'Jede Generation muss ihre eigenen Fehler machen.',
            'على كل جيل أن يرتكب أخطاءه الخاصة.',
          ),
          Phrase(
            'Meine Großmutter hat mir beigebracht, nichts wegzuwerfen.',
            'علّمتني جدّتي ألا أرمي شيئاً.',
          ),
          Phrase(
            'Den Älteren verdanken wir unseren Wohlstand.',
            'نحن مدينون للأكبر سناً برخائنا.',
          ),
          Phrase(
            'Verallgemeinerungen bringen uns nicht weiter.',
            'التعميم لا يفيدنا.',
          ),
          Phrase(
            'Mit achtzig hat sie gelernt, Videos zu verschicken.',
            'تعلّمت في الثمانين أن ترسل الفيديوهات.',
          ),
          Phrase(
            'Wir reden viel zu oft übereinander statt miteinander.',
            'كثيراً ما نتكلّم بعضنا عن بعض بدل أن نتكلّم معاً.',
          ),
          Phrase(
            'Seine Ansichten sind mir manchmal zu altmodisch.',
            'آراؤه تبدو لي قديمة أحياناً.',
          ),
          Phrase(
            'Respekt muss auf Gegenseitigkeit beruhen.',
            'يجب أن يكون الاحترام متبادلاً.',
          ),
          Phrase(
            'Von diesem Austausch haben beide Seiten etwas.',
            'يستفيد الطرفان من هذا التبادل.',
          ),
        ],
        questions: [
          Phrase(
            'Worüber streiten sich in Ihrer Familie Jung und Alt?',
            'على ماذا يختلف الصغار والكبار في عائلتك؟',
          ),
          Phrase(
            'Was hatten Ihre Großeltern, was Ihnen heute fehlt?',
            'ماذا كان عند أجدادك وينقصك اليوم؟',
          ),
          Phrase(
            'Welches Vorurteil über junge Leute ärgert Sie?',
            'أي حكم مسبق عن الشباب يزعجك؟',
          ),
          Phrase(
            'Was können Ältere von Jüngeren lernen?',
            'ماذا يستطيع الكبار أن يتعلّموا من الشباب؟',
          ),
          Phrase(
            'Wie stellen Sie sich Ihr eigenes Alter vor?',
            'كيف تتخيّل شيخوختك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-multigenerational-house',
    titleGerman: 'Alt und Jung unter einem Dach',
    title: 'الكبار والصغار تحت سقف واحد',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Irmgard',
            'Hier wohnen fünf Familien, drei Rentnerinnen und bald vielleicht ein Student.',
            'تسكن هنا خمس عائلات وثلاث متقاعدات، وقريباً ربما طالب.',
          ),
          DialogueLine(
            'Nassim',
            'Ihre Anzeige hat mich neugierig gemacht: Miete gegen Mithilfe?',
            'إعلانكم أثار فضولي: إيجار مقابل مساعدة؟',
          ),
          DialogueLine(
            'Irmgard',
            'Genau. Sie zahlen die Hälfte und schenken dem Haus acht Stunden im Monat.',
            'بالضبط. تدفع النصف وتعطي البيت ثماني ساعات في الشهر.',
          ),
          DialogueLine(
            'Nassim',
            'Was fällt denn so an? Ich bin kein großer Gärtner.',
            'وما العمل المطلوب؟ أنا لست بستانياً ماهراً.',
          ),
          DialogueLine(
            'Irmgard',
            'Frau Ebert braucht jemanden, der ihr vorliest, und die Kinder suchen einen Mathehelfer.',
            'السيدة إيبرت تحتاج إلى من يقرأ لها، والأطفال يبحثون عن مساعد في الرياضيات.',
          ),
          DialogueLine(
            'Nassim',
            'Beides liegt mir. Und wie viel Privatsphäre bleibt einem?',
            'كلاهما يناسبني. وكم يبقى للإنسان من الخصوصية؟',
          ),
          DialogueLine(
            'Irmgard',
            'Ihre Tür ist Ihre Tür. Nur donnerstags wird gemeinsam gekocht.',
            'بابك هو بابك. يوم الخميس فقط نطبخ معاً.',
          ),
          DialogueLine(
            'Nassim',
            'Dann probiere ich es gern. Ab wann könnte ich einziehen?',
            'إذن يسرّني أن أجرّب. متى يمكنني أن أسكن؟',
          ),
        ],
        phrases: [
          Phrase('Jeder bringt ein, was er kann.', 'كل واحد يشارك بما يستطيع.'),
          Phrase(
            'Größere Anschaffungen beschließen wir gemeinsam.',
            'نقرّر المشتريات الكبيرة معاً.',
          ),
          Phrase(
            'Die Kinder gehen hier bei allen ein und aus.',
            'يدخل الأطفال هنا ويخرجون عند الجميع.',
          ),
          Phrase(
            'Bei Meinungsverschiedenheiten hilft uns eine Vermittlerin.',
            'عند اختلاف الآراء تساعدنا وسيطة.',
          ),
          Phrase(
            'Im Alter allein zu wohnen, macht mir Angst.',
            'يخيفني أن أسكن وحدي في الكبر.',
          ),
          Phrase(
            'Alle Wohnungen sind stufenlos erreichbar.',
            'كل الشقق يمكن الوصول إليها بلا درج.',
          ),
          Phrase(
            'Das Zusammenleben erfordert Geduld und Humor.',
            'العيش معاً يتطلّب صبراً وروح مرح.',
          ),
          Phrase(
            'Wer krank ist, wird mit Suppe versorgt.',
            'من يمرض تصله الشوربة.',
          ),
          Phrase(
            'Für mich wäre so viel Nähe nichts.',
            'لا يناسبني كل هذا القرب.',
          ),
          Phrase(
            'Auf der Warteliste stehen vierzig Interessenten.',
            'في قائمة الانتظار أربعون شخصاً مهتمّاً.',
          ),
        ],
        questions: [
          Phrase(
            'Könnten Sie sich vorstellen, mit fremden Familien zusammenzuwohnen?',
            'هل تتصوّر أن تسكن مع عائلات لا تعرفها؟',
          ),
          Phrase(
            'Wie leben ältere Menschen in Ihrem Heimatland?',
            'كيف يعيش كبار السنّ في بلدك؟',
          ),
          Phrase(
            'Was würden Sie in eine solche Hausgemeinschaft einbringen?',
            'بماذا تشارك في بيت كهذا؟',
          ),
          Phrase(
            'Welche Konflikte sind Ihrer Einschätzung nach zu erwarten?',
            'أي خلافات تتوقّع حسب تقديرك؟',
          ),
          Phrase(
            'Wie viel Privatsphäre brauchen Sie zu Hause?',
            'كم تحتاج من الخصوصية في البيت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-voting-age',
    titleGerman: 'Wählen mit sechzehn',
    title: 'التصويت في سنّ السادسة عشرة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Frau Kessel',
            'In unserem Bundesland dürfen jetzt schon Sechzehnjährige wählen. Ich weiß nicht recht.',
            'في ولايتنا يُسمح الآن لمن هم في السادسة عشرة بالتصويت. لست متأكّدة من ذلك.',
          ),
          DialogueLine(
            'Jannik',
            'Ich finde das überfällig. Schließlich betreffen uns die Entscheidungen am längsten.',
            'أرى أن ذلك تأخّر كثيراً. فالقرارات تخصّنا نحن أطول مدّة.',
          ),
          DialogueLine(
            'Frau Kessel',
            'Aber einen Mietvertrag dürft ihr in dem Alter noch nicht allein unterschreiben.',
            'لكنكم في هذا العمر لا تستطيعون أن توقّعوا عقد إيجار وحدكم.',
          ),
          DialogueLine(
            'Jannik',
            'Dafür zahlen Auszubildende bereits Steuern. Da sollte man auch mitreden dürfen.',
            'لكن المتدرّبين يدفعون الضرائب. فينبغي أن يكون لهم رأي أيضاً.',
          ),
          DialogueLine(
            'Frau Kessel',
            'Lassen sich junge Leute denn nicht leichter beeinflussen?',
            'أليس من الأسهل التأثير في الشباب؟',
          ),
          DialogueLine(
            'Jannik',
            'Mein Onkel ist fünfzig und glaubt jedem Video im Netz. Mit dem Alter hat das wenig zu tun.',
            'عمّي في الخمسين ويصدّق كل فيديو على الإنترنت. لا علاقة كبيرة لذلك بالعمر.',
          ),
          DialogueLine(
            'Frau Kessel',
            'Der Punkt geht an dich! Dann müsste Politik aber auch gründlicher unterrichtet werden.',
            'هذه النقطة لك! إذن ينبغي أيضاً أن تُدرَّس السياسة بعمق أكبر.',
          ),
          DialogueLine(
            'Jannik',
            'Dem stimme ich voll zu. Wir haben eine Stunde pro Woche, das ist lächerlich.',
            'أوافق تماماً. لدينا ساعة واحدة في الأسبوع، وهذا مضحك.',
          ),
        ],
        phrases: [
          Phrase(
            'Meine Stimme allein verändert doch nichts.',
            'صوتي وحده لا يغيّر شيئاً.',
          ),
          Phrase(
            'Wer nicht wählt, überlässt anderen die Entscheidung.',
            'من لا يصوّت يترك القرار لغيره.',
          ),
          Phrase(
            'Die Wahlbeteiligung ist erneut gesunken.',
            'انخفضت نسبة المشاركة في الانتخابات من جديد.',
          ),
          Phrase(
            'Per Briefwahl kann man bequem von zu Hause aus abstimmen.',
            'بالتصويت البريدي يمكن التصويت بسهولة من البيت.',
          ),
          Phrase(
            'Viele Parteien haben die Jungen aus dem Blick verloren.',
            'نسيت أحزاب كثيرة الشباب.',
          ),
          Phrase(
            'Politisches Interesse erwacht oft schon in der Schule.',
            'كثيراً ما يستيقظ الاهتمام بالسياسة في المدرسة.',
          ),
          Phrase(
            'Reife lässt sich nicht am Geburtsdatum ablesen.',
            'لا يُعرف النضج من تاريخ الميلاد.',
          ),
          Phrase(
            'Ich habe die Programme miteinander verglichen.',
            'قارنت بين البرامج.',
          ),
          Phrase(
            'Zur Demokratie gehört auch der Streit.',
            'الخلاف جزء من الديمقراطية.',
          ),
          Phrase(
            'Im Jugendrat können wir eigene Vorschläge einreichen.',
            'نستطيع في مجلس الشباب أن نقدّم اقتراحاتنا.',
          ),
        ],
        questions: [
          Phrase(
            'Ab welchem Alter darf man in Ihrem Land wählen?',
            'من أي عمر يُسمح بالتصويت في بلدك؟',
          ),
          Phrase(
            'Interessierten Sie sich mit sechzehn schon für Politik?',
            'هل كنت تهتمّ بالسياسة وأنت في السادسة عشرة؟',
          ),
          Phrase(
            'Wie bilden Sie sich eine Meinung zu politischen Fragen?',
            'كيف تكوّن رأياً في المسائل السياسية؟',
          ),
          Phrase(
            'Sollte wählen Pflicht sein?',
            'هل ينبغي أن يكون التصويت إجبارياً؟',
          ),
          Phrase(
            'Welches Thema wird von der Politik vernachlässigt?',
            'أي موضوع تهمله السياسة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-citizens-initiative',
    titleGerman: 'Unterschriften für den Spielplatz',
    title: 'توقيعات من أجل ملعب الأطفال',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Dorothea',
            'Haben Sie zwei Minuten? Der Spielplatz hier soll einem Parkhaus weichen.',
            'هل لديك دقيقتان؟ يُراد إزالة ملعب الأطفال هذا من أجل موقف سيارات.',
          ),
          DialogueLine(
            'Karim',
            'Tatsächlich? Davon stand nichts in der Zeitung.',
            'حقاً؟ لم يُكتب شيء عن ذلك في الصحيفة.',
          ),
          DialogueLine(
            'Dorothea',
            'Eben. Der Stadtrat stimmt in drei Wochen ab, und kaum jemand weiß davon.',
            'بالضبط. يصوّت مجلس المدينة بعد ثلاثة أسابيع، ولا يكاد أحد يعرف.',
          ),
          DialogueLine(
            'Karim',
            'Fehlen denn nicht wirklich Parkplätze? Abends kreise ich oft zwanzig Minuten.',
            'لكن أليس هناك نقص فعلي في المواقف؟ كثيراً ما أدور في المساء عشرين دقيقة.',
          ),
          DialogueLine(
            'Dorothea',
            'Das bestreiten wir nicht. Der Supermarkt würde seinen Parkplatz nachts öffnen, man müsste ihn nur fragen.',
            'لا ننكر ذلك. السوبرماركت مستعدّ أن يفتح موقفه ليلاً، يكفي أن نسأله.',
          ),
          DialogueLine(
            'Karim',
            'Das leuchtet mir ein. Wie viele Unterschriften brauchen Sie?',
            'هذا منطقي. كم توقيعاً تحتاجون؟',
          ),
          DialogueLine(
            'Dorothea',
            'Achthundert, dann muss sich der Rat mit unserem Vorschlag befassen.',
            'ثمانمئة، وعندها يجب أن يناقش المجلس اقتراحنا.',
          ),
          DialogueLine(
            'Karim',
            'Geben Sie mir gleich eine Liste mit. In meinem Haus wohnen lauter Familien.',
            'أعطيني قائمة آخذها معي. في عمارتي كلّهم عائلات.',
          ),
        ],
        phrases: [
          Phrase(
            'Gemeinsam erreichen wir mehr als allein.',
            'معاً نحقّق أكثر مما نحقّقه وحدنا.',
          ),
          Phrase(
            'Die Verwaltung hat unsere Einwände zur Kenntnis genommen.',
            'أخذت الإدارة علماً باعتراضاتنا.',
          ),
          Phrase(
            'Jede Unterschrift muss lesbar sein.',
            'يجب أن يكون كل توقيع واضحاً للقراءة.',
          ),
          Phrase(
            'Wir haben eine Bürgerinitiative ins Leben gerufen.',
            'أسّسنا مبادرة مواطنين.',
          ),
          Phrase(
            'Am Samstag verteilen wir Flugblätter auf dem Markt.',
            'نوزّع منشورات في السوق يوم السبت.',
          ),
          Phrase(
            'Die Lokalpresse hat ausführlich darüber berichtet.',
            'كتبت الصحافة المحلية عن ذلك بالتفصيل.',
          ),
          Phrase(
            'Unser Protest verlief absolut friedlich.',
            'كان احتجاجنا سلمياً تماماً.',
          ),
          Phrase('Man hat uns lange hingehalten.', 'ماطلونا مدّة طويلة.'),
          Phrase(
            'Der Beschluss wurde schließlich zurückgenommen.',
            'تراجعوا في النهاية عن القرار.',
          ),
          Phrase(
            'Ohne Geduld kommt man in der Kommunalpolitik nicht weit.',
            'من دون صبر لا يصل الإنسان بعيداً في سياسة البلدية.',
          ),
        ],
        questions: [
          Phrase(
            'Wofür haben Sie schon einmal unterschrieben?',
            'من أجل ماذا وقّعت مرّة؟',
          ),
          Phrase(
            'Was würden Sie in Ihrem Stadtteil gern verändern?',
            'ماذا تودّ أن تغيّر في حيّك؟',
          ),
          Phrase(
            'Wie können normale Bürger auf Entscheidungen Einfluss nehmen?',
            'كيف يستطيع المواطن العادي أن يؤثّر في القرارات؟',
          ),
          Phrase(
            'Sind Proteste in Ihrem Heimatland üblich?',
            'هل الاحتجاجات مألوفة في بلدك؟',
          ),
          Phrase(
            'Welche Orte sollten in einer Stadt unbedingt erhalten bleiben?',
            'أي أماكن يجب أن تبقى في المدينة حتماً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-prejudice',
    titleGerman: '„Sie sprechen aber gut Deutsch!“',
    title: '«ألمانيتك جيدة!»',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Marlies',
            'Warum hast du eben so gequält gelächelt, als dich der Mann gelobt hat?',
            'لماذا ابتسمت قبل قليل ابتسامة متعبة عندما مدحك الرجل؟',
          ),
          DialogueLine(
            'Kofi',
            'Weil ich in Kassel geboren bin. Ich höre den Satz ungefähr einmal pro Woche.',
            'لأني مولود في كاسل. أسمع هذه الجملة مرّة في الأسبوع تقريباً.',
          ),
          DialogueLine(
            'Marlies',
            'Er hat es doch bestimmt nur nett gemeint.',
            'لا شكّ أنه قصد اللطف فقط.',
          ),
          DialogueLine(
            'Kofi',
            'Bestimmt. Trotzdem sagt er mir damit, dass ich nicht dazugehöre.',
            'لا شكّ. لكنه يقول لي بذلك إني لست من هنا.',
          ),
          DialogueLine(
            'Marlies',
            'Darüber habe ich noch nie nachgedacht. Darf man denn gar nicht mehr fragen, woher jemand kommt?',
            'لم أفكّر في ذلك أبداً. ألم يعد يجوز أن نسأل أحداً من أين هو؟',
          ),
          DialogueLine(
            'Kofi',
            'Doch, unter Freunden gern. Aber nicht als allererste Frage an einen Fremden.',
            'بلى، بين الأصدقاء بسرور. لكن ليس كأول سؤال لشخص لا تعرفه.',
          ),
          DialogueLine(
            'Marlies',
            'Was würdest du dir stattdessen wünschen?',
            'وماذا تتمنّى بدلاً من ذلك؟',
          ),
          DialogueLine(
            'Kofi',
            'Dass man mich fragt, was ich mache oder wofür ich mich begeistere.',
            'أن يسألوني ماذا أعمل أو ما الذي أحبّه.',
          ),
        ],
        phrases: [
          Phrase(
            'Vorurteile hat jeder, auch ich.',
            'لدى كل إنسان أحكام مسبقة، حتى أنا.',
          ),
          Phrase(
            'Ich wollte Sie keinesfalls beleidigen.',
            'لم أقصد أبداً أن أهينك.',
          ),
          Phrase(
            'Man schließt viel zu schnell vom Aussehen auf den Charakter.',
            'نحكم بسرعة كبيرة على الطبع من المظهر.',
          ),
          Phrase(
            'Bei der Wohnungssuche wurde ich mehrmals abgewiesen.',
            'رُفضت عدّة مرّات أثناء البحث عن شقّة.',
          ),
          Phrase(
            'Zivilcourage beginnt im Kleinen.',
            'الشجاعة في الدفاع عن الناس تبدأ بأشياء صغيرة.',
          ),
          Phrase(
            'Diese Bemerkung war völlig fehl am Platz.',
            'كانت هذه الملاحظة في غير محلّها تماماً.',
          ),
          Phrase(
            'Sprich ihn darauf an, statt es hinunterzuschlucken.',
            'كلّمه في ذلك بدل أن تكتمه.',
          ),
          Phrase(
            'Erst durch die Begegnung verschwinden die Klischees.',
            'لا تختفي الصور النمطية إلا عندما يلتقي الناس.',
          ),
          Phrase(
            'Es verletzt, ständig anders behandelt zu werden.',
            'يؤلم أن تُعامَل دائماً بصورة مختلفة.',
          ),
          Phrase(
            'Ich lasse mich nicht in eine Schublade stecken.',
            'لا أقبل أن يضعني أحد في قالب جاهز.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Klischees gibt es über Menschen aus Ihrem Land?',
            'أي صور نمطية توجد عن الناس من بلدك؟',
          ),
          Phrase(
            'Wann haben Sie sich in einem Menschen gründlich getäuscht?',
            'متى أخطأت تماماً في الحكم على شخص؟',
          ),
          Phrase(
            'Welche Bilder hatten Sie von Deutschland, bevor Sie Deutsch gelernt haben?',
            'أي صور كانت لديك عن ألمانيا قبل أن تتعلّم الألمانية؟',
          ),
          Phrase(
            'Wie reagieren Sie, wenn jemand ungerecht behandelt wird?',
            'كيف تتصرّف عندما يُعامَل أحد بظلم؟',
          ),
          Phrase(
            'Was hilft am besten gegen Vorurteile?',
            'ما أفضل ما يفيد ضدّ الأحكام المسبقة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-accessibility',
    titleGerman: 'Eine Stadt ohne Hindernisse',
    title: 'مدينة بلا حواجز',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Valentin',
            'Der Aufzug am Bahnhof ist schon wieder defekt. Für mich ist die Reise hier zu Ende.',
            'المصعد في المحطة معطّل من جديد. انتهت الرحلة عندي هنا.',
          ),
          DialogueLine(
            'Rahma',
            'Und wenn wir ein paar Leute bitten, den Rollstuhl zu tragen?',
            'وماذا لو طلبنا من بعض الناس أن يحملوا الكرسي المتحرّك؟',
          ),
          DialogueLine(
            'Valentin',
            'Gut gemeint, aber der wiegt hundertzwanzig Kilo. Und ich möchte nicht wie ein Paket behandelt werden.',
            'نيّتك طيبة، لكنه يزن مئة وعشرين كيلوغراماً. ولا أريد أن أُعامَل كطرد.',
          ),
          DialogueLine(
            'Rahma',
            'Entschuldige, daran habe ich nicht gedacht. Passiert dir das oft?',
            'عفواً، لم أفكّر في ذلك. هل يحدث لك هذا كثيراً؟',
          ),
          DialogueLine(
            'Valentin',
            'Jede Woche. Ich plane eine Kinofahrt wie andere eine Expedition.',
            'كل أسبوع. أخطّط للذهاب إلى السينما كما يخطّط غيري لرحلة استكشاف.',
          ),
          DialogueLine(
            'Rahma',
            'Dabei hilft ein Aufzug doch auch Eltern mit Kinderwagen.',
            'مع أن المصعد يساعد أيضاً الأولياء مع عربات الأطفال.',
          ),
          DialogueLine(
            'Valentin',
            'Genau das versteht die Verwaltung nicht: Von weniger Hindernissen haben alle etwas.',
            'هذا بالضبط ما لا تفهمه الإدارة: عندما تقلّ الحواجز يستفيد الجميع.',
          ),
          DialogueLine(
            'Rahma',
            'Lass uns den Bus nehmen, der senkt sich ab. Und heute Abend schreiben wir der Bahn.',
            'لنأخذ الحافلة، فهي تنخفض عند الصعود. وفي المساء نكتب إلى شركة القطارات.',
          ),
        ],
        phrases: [
          Phrase(
            'Fragen Sie mich, bevor Sie mir helfen.',
            'اسألني قبل أن تساعدني.',
          ),
          Phrase(
            'Eine Rampe kostet weniger, als man denkt.',
            'يكلّف الممرّ المائل أقل مما يُظنّ.',
          ),
          Phrase(
            'Reden Sie bitte mit mir und nicht mit meiner Begleitung.',
            'تكلّم معي من فضلك وليس مع مرافقي.',
          ),
          Phrase(
            'Untertitel nützen auch Leuten, die Deutsch lernen.',
            'الترجمة المكتوبة تفيد أيضاً من يتعلّم الألمانية.',
          ),
          Phrase(
            'Nicht jede Behinderung ist sichtbar.',
            'ليست كل إعاقة ظاهرة.',
          ),
          Phrase(
            'Behindert wird man vor allem durch seine Umgebung.',
            'ما يعوق الإنسان قبل كل شيء هو محيطه.',
          ),
          Phrase(
            'Das Behindertenparkfach war wieder zugeparkt.',
            'كان موقف ذوي الإعاقة مشغولاً من جديد بسيارة أخرى.',
          ),
          Phrase(
            'Informationen in Leichter Sprache helfen vielen.',
            'المعلومات بلغة مبسّطة تساعد كثيرين.',
          ),
          Phrase(
            'An unserer Schule lernen Kinder mit und ohne Handicap zusammen.',
            'في مدرستنا يتعلّم الأطفال ذوو الإعاقة وغيرهم معاً.',
          ),
          Phrase(
            'Mitleid brauche ich nicht, sondern Teilhabe.',
            'لا أحتاج إلى الشفقة، بل إلى المشاركة.',
          ),
        ],
        questions: [
          Phrase(
            'Wie gut kommt man in Ihrer Stadt mit einem Rollstuhl zurecht?',
            'ما مدى سهولة التنقّل بكرسي متحرّك في مدينتك؟',
          ),
          Phrase(
            'Welche Hindernisse sind Ihnen früher nie aufgefallen?',
            'أي حواجز لم تلاحظها أبداً من قبل؟',
          ),
          Phrase(
            'Wie bietet man höflich Hilfe an, ohne aufdringlich zu sein?',
            'كيف نعرض المساعدة بأدب من دون إلحاح؟',
          ),
          Phrase(
            'Sollten Betriebe verpflichtet sein, Menschen mit Behinderung einzustellen?',
            'هل ينبغي إلزام الشركات بتوظيف ذوي الإعاقة؟',
          ),
          Phrase(
            'Was müsste sich an Schulen ändern, damit alle mitlernen können?',
            'ماذا يجب أن يتغيّر في المدارس حتى يتعلّم الجميع معاً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-advertising',
    titleGerman: 'Wie Werbung uns verführt',
    title: 'كيف تغرينا الإعلانات',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Constanze',
            'Guck mal, ich habe mir die Uhr aus der Anzeige gekauft.',
            'انظر، اشتريت الساعة التي في الإعلان.',
          ),
          DialogueLine(
            'Amine',
            'Aber du hast doch schon drei! Da hat die Werbung ganze Arbeit geleistet.',
            'لكن لديك ثلاث! لقد نجح الإعلان تماماً.',
          ),
          DialogueLine(
            'Constanze',
            'Ich lasse mich doch nicht manipulieren. Sie hat mir einfach gefallen.',
            'لا أحد يتلاعب بي. أعجبتني ببساطة.',
          ),
          DialogueLine(
            'Amine',
            'Das denken alle. Dabei verkauft man uns keine Uhr, sondern ein Lebensgefühl.',
            'هذا ما يظنّه الجميع. لكنهم لا يبيعوننا ساعة، بل شعوراً بالحياة.',
          ),
          DialogueLine(
            'Constanze',
            'Du meinst den Segler im Sonnenuntergang?',
            'تقصد البحّار عند الغروب؟',
          ),
          DialogueLine(
            'Amine',
            'Genau den. Und die Zahl der angeblich letzten Exemplare soll dich unter Druck setzen.',
            'هو بعينه. وعدد القطع التي يُقال إنها الأخيرة هدفه أن يضغط عليك.',
          ),
          DialogueLine(
            'Constanze',
            'Mist, „nur noch zwei auf Lager“ hat bei mir tatsächlich gewirkt.',
            'يا للأسف، «لم يبقَ إلا قطعتان» أثّرت فيّ فعلاً.',
          ),
          DialogueLine(
            'Amine',
            'Schlaf künftig eine Nacht darüber. Zurückgeben kannst du sie ja noch.',
            'نم في المستقبل ليلة قبل الشراء. ما زلت تستطيعين أن تعيديها.',
          ),
        ],
        phrases: [
          Phrase(
            'Ohne Werbung gäbe es viele kostenlose Angebote nicht.',
            'من دون الإعلانات لما وُجدت خدمات مجانية كثيرة.',
          ),
          Phrase(
            'Kinder können Werbung und Sendung kaum unterscheiden.',
            'لا يكاد الأطفال يفرّقون بين الإعلان والبرنامج.',
          ),
          Phrase(
            'Dieser Werbespruch geht mir nicht mehr aus dem Kopf.',
            'لا يخرج هذا الشعار من رأسي.',
          ),
          Phrase(
            'Die Verpackung verspricht mehr, als der Inhalt hält.',
            'الغلاف يعد بأكثر مما يوجد في الداخل.',
          ),
          Phrase(
            'Auf dem Foto wurde kräftig nachgeholfen.',
            'عُدّلت الصورة كثيراً.',
          ),
          Phrase(
            'Gute Reklame bringt mich sogar zum Lachen.',
            'الإعلان الجيد يجعلني حتى أضحك.',
          ),
          Phrase(
            'Werbung für Tabak ist weitgehend verboten.',
            'الإعلان عن التبغ ممنوع في أغلب الحالات.',
          ),
          Phrase(
            'An der Kasse landen Dinge im Wagen, die ich nie gebraucht habe.',
            'عند الصندوق أجد في العربة أشياء لم أحتج إليها قطّ.',
          ),
          Phrase(
            'Verglichen mit der Konkurrenz ist das Produkt überteuert.',
            'المنتج غالٍ جداً مقارنة بالمنافسين.',
          ),
          Phrase(
            'Ich habe einen Aufkleber gegen Prospekte am Briefkasten.',
            'على صندوق بريدي ملصق ضدّ المنشورات.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Werbung ist Ihnen im Gedächtnis geblieben?',
            'أي إعلان بقي في ذاكرتك؟',
          ),
          Phrase(
            'Haben Sie schon einmal etwas gekauft, nur weil es im Angebot war?',
            'هل اشتريت مرّة شيئاً فقط لأنه كان في عرض؟',
          ),
          Phrase(
            'Sollte Werbung für Süßigkeiten eingeschränkt werden?',
            'هل ينبغي تقييد الإعلان عن الحلويات؟',
          ),
          Phrase(
            'Worauf achten Sie, bevor Sie ein teures Produkt bestellen?',
            'إلى ماذا تنتبه قبل أن تطلب منتجاً غالياً؟',
          ),
          Phrase(
            'Wie unterscheidet sich Werbung in Ihrem Land von der in Deutschland?',
            'كيف تختلف الإعلانات في بلدك عن ألمانيا؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-fast-fashion',
    titleGerman: 'Ein T-Shirt für drei Euro',
    title: 'قميص بثلاثة يورو',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Luisa',
            'Schau, fünf T-Shirts für fünfzehn Euro! Ein Schnäppchen, oder?',
            'انظر، خمسة قمصان بخمسة عشر يورو! صفقة رابحة، أليس كذلك؟',
          ),
          DialogueLine(
            'Yasser',
            'Für dich schon. Überleg mal, was die Näherin daran verdient.',
            'لك نعم. فكّري كم تكسب الخيّاطة منها.',
          ),
          DialogueLine(
            'Luisa',
            'Bei teuren Marken bekommt sie aber auch nicht unbedingt mehr.',
            'لكنها لا تحصل بالضرورة على أكثر عند الماركات الغالية.',
          ),
          DialogueLine(
            'Yasser',
            'Leider wahr. Deshalb achte ich auf unabhängige Siegel statt auf den Preis.',
            'صحيح للأسف. لذلك أنتبه إلى العلامات المستقلّة بدل السعر.',
          ),
          DialogueLine(
            'Luisa',
            'Ehrlich gesagt kann ich mir fair gehandelte Kleidung nicht leisten.',
            'بصراحة لا أقدر على ثمن ملابس التجارة العادلة.',
          ),
          DialogueLine(
            'Yasser',
            'Rechne es einmal durch: ein gutes Hemd für sechs Jahre oder sechs billige für je eines.',
            'احسبيها: قميص جيد لست سنوات أو ستة رخيصة لكل واحد سنة.',
          ),
          DialogueLine(
            'Luisa',
            'So herum habe ich es nie gesehen. Allerdings wechselt mein Geschmack ständig.',
            'لم أنظر إلى الأمر هكذا قطّ. لكن ذوقي يتغيّر باستمرار.',
          ),
          DialogueLine(
            'Yasser',
            'Dann komm am Freitag mit zur Kleidertauschparty. Da kostet Abwechslung gar nichts.',
            'إذن تعالي معي يوم الجمعة إلى حفلة تبادل الملابس. هناك التغيير لا يكلّف شيئاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Hälfte meiner Sachen habe ich nie getragen.',
            'نصف ملابسي لم ألبسها قطّ.',
          ),
          Phrase(
            'Die Naht ist schon nach der ersten Wäsche aufgegangen.',
            'انفكّت الخياطة بعد أول غسلة.',
          ),
          Phrase(
            'Für eine einzige Jeans werden Tausende Liter Wasser verbraucht.',
            'تُستهلك آلاف اللترات من الماء لسروال جينز واحد.',
          ),
          Phrase(
            'Meine Schneiderin macht aus alten Vorhängen Röcke.',
            'تصنع خيّاطتي تنانير من ستائر قديمة.',
          ),
          Phrase(
            'Bei Ausverkäufen verliere ich jede Vernunft.',
            'أفقد عقلي في أوقات التخفيضات.',
          ),
          Phrase(
            'Zeitlose Schnitte kommen nie aus der Mode.',
            'التصاميم الكلاسيكية لا تصبح قديمة أبداً.',
          ),
          Phrase(
            'Zurückgeschickte Ware wird mitunter vernichtet.',
            'البضاعة المُعادة تُتلف أحياناً.',
          ),
          Phrase(
            'Kleidung verrät viel über die Persönlichkeit.',
            'الملابس تكشف الكثير عن الشخصية.',
          ),
          Phrase(
            'Kaufe weniger, wähle gut, trage es lange.',
            'اشترِ أقل، واختر جيداً، والبس طويلاً.',
          ),
          Phrase(
            'Hersteller sollten für ihre Lieferketten haften.',
            'ينبغي أن يكون المنتجون مسؤولين عن سلسلة التوريد عندهم.',
          ),
        ],
        questions: [
          Phrase(
            'Woher stammt die Kleidung, die Sie gerade tragen?',
            'من أين جاءت الملابس التي تلبسها الآن؟',
          ),
          Phrase(
            'Wie viel Einfluss haben Verbraucher tatsächlich?',
            'ما مدى تأثير المستهلكين فعلاً؟',
          ),
          Phrase(
            'Was machen Sie mit Kleidungsstücken, die Ihnen nicht mehr gefallen?',
            'ماذا تفعل بالملابس التي لم تعد تعجبك؟',
          ),
          Phrase(
            'Welche Rolle spielt Mode in Ihrem Leben?',
            'ما دور الموضة في حياتك؟',
          ),
          Phrase(
            'Sollte sehr billige Mode höher besteuert werden?',
            'هل ينبغي فرض ضرائب أعلى على الموضة الرخيصة جداً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-cash',
    titleGerman: 'Nur noch mit Karte?',
    title: 'الدفع بالبطاقة فقط؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Burkhard',
            'Können Sie das fassen? Das Café nimmt kein Bargeld mehr an!',
            'هل تصدّقين ذلك؟ لم يعد المقهى يقبل النقد!',
          ),
          DialogueLine(
            'Sonia',
            'Mich stört das nicht. Ich habe seit Monaten keine Münze in der Hand gehabt.',
            'هذا لا يزعجني. لم أمسك قطعة نقدية منذ أشهر.',
          ),
          DialogueLine(
            'Burkhard',
            'Dann weiß Ihre Bank aber genau, wann Sie wo Kaffee trinken.',
            'إذن يعرف بنكك بالضبط متى وأين تشربين القهوة.',
          ),
          DialogueLine(
            'Sonia',
            'Das Argument lasse ich gelten. Dafür kann mir niemand das Portemonnaie leeren.',
            'أقبل هذه الحجّة. لكن لا أحد يستطيع أن يفرغ محفظتي.',
          ),
          DialogueLine(
            'Burkhard',
            'Und was machen Sie bei einem Stromausfall?',
            'وماذا تفعلين إذا انقطعت الكهرباء؟',
          ),
          DialogueLine(
            'Sonia',
            'Für den Notfall liegt zu Hause ein Umschlag mit zweihundert Euro.',
            'للطوارئ في البيت ظرف فيه مئتا يورو.',
          ),
          DialogueLine(
            'Burkhard',
            'Aha, also ganz ohne Scheine geht es doch nicht!',
            'آها، إذن لا يمكن الاستغناء عن الأوراق النقدية تماماً!',
          ),
          DialogueLine(
            'Sonia',
            'Ertappt. Am besten wäre es wohl, wenn jeder die Wahl hätte.',
            'كشفتني. الأفضل على الأرجح أن يكون لكل واحد الاختيار.',
          ),
        ],
        phrases: [
          Phrase(
            'Mit Bargeld behalte ich meine Ausgaben besser im Blick.',
            'مع النقد أراقب مصاريفي أفضل.',
          ),
          Phrase(
            'Kontaktlos geht es an der Kasse schneller.',
            'الدفع بلا لمس أسرع عند الصندوق.',
          ),
          Phrase(
            'Ältere Menschen werden dadurch ausgegrenzt.',
            'يُستبعد كبار السنّ بذلك.',
          ),
          Phrase(
            'Auf dem Flohmarkt braucht man nach wie vor Kleingeld.',
            'في سوق الأشياء المستعملة ما زلنا نحتاج إلى نقود معدنية.',
          ),
          Phrase(
            'Ich habe meine Geheimzahl dreimal falsch eingegeben.',
            'أدخلت رقمي السرّي خطأً ثلاث مرّات.',
          ),
          Phrase(
            'Der nächste Geldautomat ist fünf Kilometer entfernt.',
            'أقرب صرّاف آلي على بعد خمسة كيلومترات.',
          ),
          Phrase(
            'Bezahlen per Handy ist mir nicht geheuer.',
            'لا أطمئنّ إلى الدفع بالهاتف.',
          ),
          Phrase(
            'Großmutter versteckt ihre Ersparnisse im Küchenschrank.',
            'تخبّئ الجدّة مدّخراتها في خزانة المطبخ.',
          ),
          Phrase(
            'Geschäfte zahlen Gebühren für jede Kartenzahlung.',
            'تدفع المتاجر رسوماً على كل دفع بالبطاقة.',
          ),
          Phrase(
            'Kinder lernen mit Münzen, was etwas wert ist.',
            'يتعلّم الأطفال قيمة الأشياء بالقطع النقدية.',
          ),
        ],
        questions: [
          Phrase(
            'Wie bezahlen Sie im Alltag am häufigsten?',
            'كيف تدفع غالباً في حياتك اليومية؟',
          ),
          Phrase(
            'Wäre eine Welt ohne Bargeld in Ihren Augen besser?',
            'هل عالم بلا نقد أفضل في نظرك؟',
          ),
          Phrase(
            'Wie verbreitet sind Kartenzahlungen in Ihrer Heimat?',
            'ما مدى انتشار الدفع بالبطاقة في بلدك؟',
          ),
          Phrase(
            'Welche Tricks helfen Ihnen beim Sparen?',
            'أي حيل تساعدك على التوفير؟',
          ),
          Phrase(
            'Sollten Läden verpflichtet sein, Bargeld anzunehmen?',
            'هل ينبغي إلزام المتاجر بقبول النقد؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-donating',
    titleGerman: 'Richtig spenden',
    title: 'التبرّع بالطريقة الصحيحة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Friederike',
            'Ich würde gern hundert Euro spenden, habe aber keine Ahnung, wem.',
            'أودّ أن أتبرّع بمئة يورو، لكني لا أعرف لمن.',
          ),
          DialogueLine(
            'Tamer',
            'Was liegt dir denn am Herzen: Tiere, Umwelt, Katastrophenhilfe?',
            'ما الذي يهمّك: الحيوانات أم البيئة أم مساعدة ضحايا الكوارث؟',
          ),
          DialogueLine(
            'Friederike',
            'Am ehesten Kinder. Aber kommt das Geld überhaupt an?',
            'الأطفال أكثر شيء. لكن هل يصل المال أصلاً؟',
          ),
          DialogueLine(
            'Tamer',
            'Seriöse Vereine legen offen, wie viel sie für die Verwaltung ausgeben.',
            'الجمعيات الجادّة تكشف كم تنفق على الإدارة.',
          ),
          DialogueLine(
            'Friederike',
            'Neulich stand jemand mit traurigen Fotos vor meiner Tür.',
            'قبل أيام وقف شخص أمام بابي ومعه صور حزينة.',
          ),
          DialogueLine(
            'Tamer',
            'Vorsicht! Wer auf die Tränendrüse drückt und Bargeld verlangt, ist selten vertrauenswürdig.',
            'انتبهي! من يثير الشفقة ويطلب نقداً نادراً ما يستحقّ الثقة.',
          ),
          DialogueLine(
            'Friederike',
            'Vielleicht unterstütze ich lieber die Bibliothek nebenan. Dort sehe ich, was passiert.',
            'ربما أفضّل أن أدعم المكتبة المجاورة. هناك أرى ما يحدث.',
          ),
          DialogueLine(
            'Tamer',
            'Schöner Gedanke. Und neben Geld freuen sie sich bestimmt auch über Zeit.',
            'فكرة جميلة. وإلى جانب المال يسعدهم الوقت أيضاً بالتأكيد.',
          ),
        ],
        phrases: [
          Phrase(
            'Auch kleine Beträge bewirken etwas.',
            'حتى المبالغ الصغيرة لها أثر.',
          ),
          Phrase(
            'Spenden kann man von der Steuer absetzen.',
            'يمكن خصم التبرّعات من الضرائب.',
          ),
          Phrase(
            'Ich lasse mir ungern ein schlechtes Gewissen einreden.',
            'لا أحبّ أن يجعلني أحد أشعر بالذنب.',
          ),
          Phrase(
            'Seit Jahren unterstützen wir ein Dorf in Nepal.',
            'ندعم منذ سنوات قرية في نيبال.',
          ),
          Phrase(
            'Sachspenden werden gewaschen und sortiert angenommen.',
            'تُقبل التبرّعات العينية مغسولة ومرتّبة.',
          ),
          Phrase(
            'Hilfe zur Selbsthilfe wirkt am nachhaltigsten.',
            'مساعدة الناس على مساعدة أنفسهم هي الأدوم أثراً.',
          ),
          Phrase(
            'Statt Geburtstagsgeschenken wünschte er sich Spenden.',
            'تمنّى تبرّعات بدل هدايا عيد الميلاد.',
          ),
          Phrase(
            'Man sollte nur geben, was man entbehren kann.',
            'ينبغي أن يعطي الإنسان ما يستطيع الاستغناء عنه فقط.',
          ),
          Phrase(
            'Reiche Länder tragen eine besondere Verantwortung.',
            'تتحمّل البلدان الغنية مسؤولية خاصة.',
          ),
          Phrase(
            'Der Jahresbericht ist für jeden einsehbar.',
            'التقرير السنوي متاح للجميع.',
          ),
        ],
        questions: [
          Phrase(
            'Wofür haben Sie zuletzt gespendet, oder wofür würden Sie es tun?',
            'بماذا تبرّعت آخر مرّة، أو لأي غرض تتبرّع؟',
          ),
          Phrase(
            'Wie erkennt man, ob eine Organisation vertrauenswürdig ist?',
            'كيف نعرف هل المنظّمة تستحقّ الثقة؟',
          ),
          Phrase(
            'Was ist wertvoller: Geld zu geben oder Zeit?',
            'ما الأثمن: إعطاء المال أم الوقت؟',
          ),
          Phrase(
            'Welche Rolle spielt das Teilen in Ihrer Kultur?',
            'ما دور المشاركة والعطاء في ثقافتك؟',
          ),
          Phrase(
            'Sollten sehr reiche Menschen mehr abgeben müssen?',
            'هل ينبغي إلزام الأغنياء جداً بأن يعطوا أكثر؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-fake-news',
    titleGerman: 'Stimmt das überhaupt?',
    title: 'هل هذا صحيح أصلاً؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Götz',
            'Hast du das gelesen? Ab Januar wird Haarefärben verboten!',
            'هل قرأت هذا؟ سيُمنع صبغ الشعر ابتداءً من يناير!',
          ),
          DialogueLine(
            'Hanin',
            'Das klingt reichlich absurd. Wo steht denn das?',
            'يبدو ذلك سخيفاً جداً. وأين كُتب هذا؟',
          ),
          DialogueLine(
            'Götz',
            'Meine Cousine hat es weitergeleitet, und schon vierzigtausend Leute haben es geteilt.',
            'أرسلته إليّ ابنة عمّي، وشاركه أربعون ألف شخص.',
          ),
          DialogueLine(
            'Hanin',
            'Oft geteilt heißt noch lange nicht wahr. Wer hat es denn ursprünglich verfasst?',
            'كثرة المشاركة لا تعني أبداً الصحة. من كتبه في الأصل؟',
          ),
          DialogueLine(
            'Götz',
            'Moment ... Da steht nur „Insider berichten“. Und die Seite hat kein Impressum.',
            'لحظة... مكتوب فقط «يقول مطّلعون». والموقع لا يذكر صاحبه.',
          ),
          DialogueLine(
            'Hanin',
            'Da haben wir es. Lass uns schauen, ob seriöse Zeitungen darüber berichten.',
            'ها هو الجواب. لنرَ هل تكتب عنه الصحف الجادّة.',
          ),
          DialogueLine(
            'Götz',
            'Kein Wort. Wie peinlich, ich habe es schon an die ganze Familie geschickt.',
            'ولا كلمة. يا للحرج، أرسلته إلى العائلة كلّها.',
          ),
          DialogueLine(
            'Hanin',
            'Dann schick ihnen die Richtigstellung hinterher. Das ist nur fair.',
            'إذن أرسل إليهم التصحيح بعده. هذا هو العدل.',
          ),
        ],
        phrases: [
          Phrase(
            'Reißerische Überschriften sollen vor allem Klicks bringen.',
            'العناوين المثيرة هدفها جلب النقرات قبل كل شيء.',
          ),
          Phrase(
            'Dieses Foto wurde aus dem Zusammenhang gerissen.',
            'أُخذت هذه الصورة خارج سياقها.',
          ),
          Phrase(
            'Im Zweifel leite ich nichts weiter.',
            'عند الشكّ لا أعيد إرسال شيء.',
          ),
          Phrase(
            'Gerüchte verbreiten sich schneller als Berichtigungen.',
            'تنتشر الإشاعات أسرع من التصحيحات.',
          ),
          Phrase(
            'Er lässt sich durch keine Tatsache umstimmen.',
            'لا تغيّر رأيه أي حقيقة.',
          ),
          Phrase(
            'Man glaubt eben gern, was ins eigene Weltbild passt.',
            'يصدّق الإنسان بسهولة ما يناسب نظرته إلى العالم.',
          ),
          Phrase(
            'Selbst Stimmen lassen sich inzwischen künstlich nachahmen.',
            'حتى الأصوات يمكن الآن تقليدها صناعياً.',
          ),
          Phrase(
            'Journalisten sind zur Sorgfalt verpflichtet.',
            'الصحفيون ملزمون بالدقّة.',
          ),
          Phrase(
            'Schau auf das Datum: Der Artikel ist sieben Jahre alt.',
            'انظر إلى التاريخ: المقال عمره سبع سنوات.',
          ),
          Phrase(
            'Skepsis ist gesund, Misstrauen gegen alles nicht.',
            'الشكّ المعقول صحّي، أمّا الشكّ في كل شيء فلا.',
          ),
        ],
        questions: [
          Phrase(
            'Sind Sie schon einmal auf eine Falschmeldung hereingefallen?',
            'هل خدعك مرّة خبر كاذب؟',
          ),
          Phrase(
            'Welchen Quellen vertrauen Sie am meisten?',
            'بأي مصادر تثق أكثر؟',
          ),
          Phrase(
            'Warum verbreiten Menschen absichtlich Lügen?',
            'لماذا ينشر الناس الأكاذيب عن قصد؟',
          ),
          Phrase(
            'Wie würden Sie einem Verwandten sagen, dass seine Nachricht nicht stimmt?',
            'كيف تقول لقريب إن الخبر الذي أرسله غير صحيح؟',
          ),
          Phrase(
            'Sollte schon in der Grundschule gelehrt werden, wie man Quellen prüft?',
            'هل ينبغي تعليم التحقّق من المصادر منذ المدرسة الابتدائية؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-influencers',
    titleGerman: 'Beruf: Influencerin',
    title: 'المهنة: مؤثّرة على الإنترنت',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Gisela',
            'Meine Tochter will nach dem Abitur Influencerin werden. Ist das überhaupt ein Beruf?',
            'تريد ابنتي أن تصبح مؤثّرة على الإنترنت بعد البكالوريا. هل هذه مهنة أصلاً؟',
          ),
          DialogueLine(
            'Mats',
            'Für einige wenige schon. Dahinter steckt mehr Arbeit, als man meint.',
            'لعدد قليل نعم. وراء ذلك عمل أكثر مما نظنّ.',
          ),
          DialogueLine(
            'Gisela',
            'Was soll daran Arbeit sein, sich beim Frühstück zu filmen?',
            'وأي عمل في أن تصوّر نفسها وهي تفطر؟',
          ),
          DialogueLine(
            'Mats',
            'Planen, schneiden, Verträge aushandeln, Hunderte Kommentare beantworten. Und das ohne Feierabend.',
            'التخطيط والمونتاج والتفاوض على العقود والردّ على مئات التعليقات. وبلا نهاية للدوام.',
          ),
          DialogueLine(
            'Gisela',
            'Und wenn in drei Jahren niemand mehr ihre Videos sehen will?',
            'وإذا لم يعد أحد يريد أن يشاهد فيديوهاتها بعد ثلاث سنوات؟',
          ),
          DialogueLine(
            'Mats',
            'Deshalb braucht sie ein zweites Standbein, etwa eine Ausbildung in Mediengestaltung.',
            'لذلك تحتاج إلى أساس ثانٍ، مثل تكوين في تصميم الوسائط.',
          ),
          DialogueLine(
            'Gisela',
            'Das wäre ein Vorschlag, mit dem ich leben könnte.',
            'هذا اقتراح أستطيع أن أقبله.',
          ),
          DialogueLine(
            'Mats',
            'Reden Sie mit ihr, ohne es schlechtzumachen. Dann hört sie Ihnen auch zu.',
            'تحدّثي معها من دون أن تقلّلي من شأن الأمر. عندها ستسمعك أيضاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Werbung muss als solche gekennzeichnet werden.',
            'يجب أن يُذكر بوضوح أن المحتوى إعلان.',
          ),
          Phrase(
            'Hinter dem perfekten Bild steckt oft ein trauriger Alltag.',
            'خلف الصورة المثالية كثيراً ما توجد حياة حزينة.',
          ),
          Phrase(
            'Sie erreicht mit einem Beitrag eine halbe Million Menschen.',
            'تصل بمنشور واحد إلى نصف مليون شخص.',
          ),
          Phrase(
            'Wer in der Öffentlichkeit steht, macht sich angreifbar.',
            'من يكون في دائرة الضوء يتعرّض للهجوم.',
          ),
          Phrase(
            'Ihre Empfehlungen wirken glaubwürdiger als jede Anzeige.',
            'توصياتها تبدو أصدق من أي إعلان.',
          ),
          Phrase(
            'Kinder haben in solchen Videos nichts zu suchen.',
            'لا مكان للأطفال في مثل هذه الفيديوهات.',
          ),
          Phrase(
            'Manche nutzen ihre Reichweite für einen guten Zweck.',
            'يستعمل بعضهم شهرتهم لهدف نبيل.',
          ),
          Phrase(
            'Der Neid auf dieses scheinbar leichte Leben ist groß.',
            'الحسد كبير على هذه الحياة التي تبدو سهلة.',
          ),
          Phrase(
            'Ohne Glück und Ausdauer schafft es kaum jemand.',
            'لا يكاد أحد ينجح من دون حظّ وصبر.',
          ),
          Phrase(
            'Ich folge nur noch Leuten, von denen ich etwas lerne.',
            'لم أعد أتابع إلا من أتعلّم منهم شيئاً.',
          ),
        ],
        questions: [
          Phrase(
            'Wem folgen Sie im Netz und aus welchem Grund?',
            'من تتابع على الإنترنت ولأي سبب؟',
          ),
          Phrase(
            'Was würden Sie sagen, wenn Ihr Kind diesen Berufswunsch hätte?',
            'ماذا تقول لو أراد طفلك هذه المهنة؟',
          ),
          Phrase(
            'Welche Verantwortung haben Menschen mit vielen Followern?',
            'أي مسؤولية على من يتابعه كثيرون؟',
          ),
          Phrase(
            'Haben Sie schon einmal etwas wegen einer Empfehlung im Netz gekauft?',
            'هل اشتريت مرّة شيئاً بسبب توصية على الإنترنت؟',
          ),
          Phrase(
            'Wofür würden Sie Ihre Bekanntheit nutzen, wenn Sie berühmt wären?',
            'في ماذا تستعمل شهرتك لو كنت مشهوراً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-data-privacy',
    titleGerman: 'Was weiß das Netz über mich?',
    title: 'ماذا يعرف الإنترنت عنّي؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Lorenz',
            'Komisch, gestern haben wir über Zelte geredet, und heute sehe ich überall Werbung dafür.',
            'غريب، تحدّثنا أمس عن الخيام، واليوم أرى إعلانات عنها في كل مكان.',
          ),
          DialogueLine(
            'Chaima',
            'Hast du etwa allen Programmen den Zugriff auf dein Mikrofon erlaubt?',
            'هل سمحت لكل البرامج باستعمال الميكروفون؟',
          ),
          DialogueLine(
            'Lorenz',
            'Ich klicke immer auf „Zustimmen“, sonst komme ich ja nicht weiter.',
            'أضغط دائماً على «موافق»، وإلا لا أستطيع أن أكمل.',
          ),
          DialogueLine(
            'Chaima',
            'Genau darauf bauen die Anbieter. Fast überall kann man auch ablehnen, der Knopf ist nur versteckt.',
            'هذا ما تعتمد عليه الشركات. يمكن الرفض في كل مكان تقريباً، لكن الزرّ مخفيّ.',
          ),
          DialogueLine(
            'Lorenz',
            'Ach was, ich habe doch nichts zu verbergen.',
            'لا بأس، ليس لديّ ما أخفيه.',
          ),
          DialogueLine(
            'Chaima',
            'Würdest du dann auch deine Kontoauszüge ans Schwarze Brett hängen?',
            'وهل تعلّق إذن كشوف حسابك على لوحة الإعلانات؟',
          ),
          DialogueLine(
            'Lorenz',
            'Natürlich nicht! Na gut, was soll ich als Erstes ändern?',
            'طبعاً لا! حسناً، ماذا أغيّر أوّلاً؟',
          ),
          DialogueLine(
            'Chaima',
            'Überall ein anderes Passwort. Danach gehen wir die Berechtigungen durch.',
            'كلمة سرّ مختلفة في كل مكان. ثم نراجع الأذونات.',
          ),
        ],
        phrases: [
          Phrase(
            'Kostenlose Dienste bezahlt man mit seinen Daten.',
            'الخدمات المجانية ندفع ثمنها ببياناتنا.',
          ),
          Phrase(
            'Ich möchte wissen, was über mich gespeichert wurde.',
            'أريد أن أعرف ما الذي حُفظ عنّي.',
          ),
          Phrase(
            'Lösch Konten, die du nicht mehr nutzt.',
            'احذف الحسابات التي لم تعد تستعملها.',
          ),
          Phrase('Das Netz vergisst nichts.', 'الإنترنت لا ينسى شيئاً.'),
          Phrase(
            'Den Standort schalte ich nur bei Bedarf ein.',
            'لا أشغّل تحديد الموقع إلا عند الحاجة.',
          ),
          Phrase(
            'Auch Krankenakten sind schon gestohlen worden.',
            'سُرقت حتى ملفات طبية من قبل.',
          ),
          Phrase(
            'Die Bestimmungen umfassen vierzig Seiten in winziger Schrift.',
            'الشروط من أربعين صفحة بخطّ صغير جداً.',
          ),
          Phrase(
            'Bilder meiner Kinder stelle ich grundsätzlich nicht online.',
            'لا أنشر صور أطفالي على الإنترنت من حيث المبدأ.',
          ),
          Phrase(
            'Verschlüsselte Nachrichten kann kein Dritter mitlesen.',
            'الرسائل المشفّرة لا يستطيع طرف ثالث أن يقرأها.',
          ),
          Phrase(
            'Bequemlichkeit siegt meist über Vorsicht.',
            'الراحة تغلب الحذر غالباً.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Angaben würden Sie niemals im Internet machen?',
            'أي معلومات لا تعطيها أبداً على الإنترنت؟',
          ),
          Phrase(
            'Wie merken Sie sich Ihre vielen Passwörter?',
            'كيف تتذكّر كلمات السرّ الكثيرة عندك؟',
          ),
          Phrase(
            'Stören Sie Anzeigen, die genau zu Ihnen passen?',
            'هل تزعجك إعلانات تناسبك تماماً؟',
          ),
          Phrase(
            'Darf ein Arbeitgeber die privaten Profile von Bewerbern ansehen?',
            'هل يحقّ لربّ العمل أن ينظر في الحسابات الخاصة للمتقدّمين؟',
          ),
          Phrase(
            'Was finden Fremde, wenn sie im Netz nach Ihrem Namen suchen?',
            'ماذا يجد الغرباء إذا بحثوا عن اسمك على الإنترنت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-ai-everyday',
    titleGerman: 'Wenn der Computer berät',
    title: 'عندما ينصحك الحاسوب',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Hedda',
            'Ich habe das Programm gefragt, ob ich mich von Paul trennen soll.',
            'سألت البرنامج هل أنفصل عن باول.',
          ),
          DialogueLine(
            'Zied',
            'Wie bitte? Du lässt eine Maschine über deine Beziehung entscheiden?',
            'ماذا؟ تتركين آلة تقرّر في علاقتك؟',
          ),
          DialogueLine(
            'Hedda',
            'Nicht entscheiden, nur sortieren. Es stellt erstaunlich gute Fragen.',
            'لا تقرّر، بل ترتّب الأفكار فقط. تطرح أسئلة جيدة على نحو مدهش.',
          ),
          DialogueLine(
            'Zied',
            'Aber es kennt Paul nicht. Und es widerspricht dir vermutlich nie.',
            'لكنه لا يعرف باول. وعلى الأرجح لا يخالفك أبداً.',
          ),
          DialogueLine(
            'Hedda',
            'Stimmt, es war auffallend einverstanden mit mir.',
            'صحيح، كان موافقاً لي بصورة لافتة.',
          ),
          DialogueLine(
            'Zied',
            'Siehst du. Eine Freundin hätte dir auch Unbequemes gesagt.',
            'أرأيت. الصديقة كانت ستقول لك أشياء لا تعجبك أيضاً.',
          ),
          DialogueLine(
            'Hedda',
            'Und was sagst du als Freund?',
            'وماذا تقول أنت كصديق؟',
          ),
          DialogueLine(
            'Zied',
            'Dass ihr beide erst einmal miteinander reden solltet und nicht mit dem Computer.',
            'أقول إن عليكما أن تتكلّما أوّلاً معاً، لا مع الحاسوب.',
          ),
        ],
        phrases: [
          Phrase(
            'Beim Übersetzen leistet sie mir gute Dienste.',
            'تفيدني كثيراً في الترجمة.',
          ),
          Phrase(
            'Ob ein Text von einem Menschen stammt, erkennt man kaum noch.',
            'لم نعد نكاد نعرف هل كتب إنسان النص.',
          ),
          Phrase(
            'Einige Berufe werden sich grundlegend wandeln.',
            'ستتغيّر بعض المهن تغيّراً جذرياً.',
          ),
          Phrase(
            'Verantwortung kann man nicht an eine Maschine abgeben.',
            'لا يمكن أن نترك المسؤولية لآلة.',
          ),
          Phrase(
            'Die Antwort klang überzeugend, war aber schlicht falsch.',
            'بدا الجواب مقنعاً، لكنه كان ببساطة خاطئاً.',
          ),
          Phrase(
            'Meine Einkaufsliste schreibt sich inzwischen fast von selbst.',
            'صارت قائمة مشترياتي تُكتب وحدها تقريباً.',
          ),
          Phrase(
            'In der Medizin entdeckt sie Krankheiten früher als mancher Arzt.',
            'في الطب تكتشف الأمراض أبكر من بعض الأطباء.',
          ),
          Phrase(
            'Mir fehlt dabei das Menschliche.',
            'ينقصني فيها الجانب الإنساني.',
          ),
          Phrase(
            'Persönliche Dinge vertraue ich ihr nicht an.',
            'لا أئتمنها على أمور شخصية.',
          ),
          Phrase(
            'Man sollte sie als Werkzeug betrachten und nicht als Orakel.',
            'ينبغي أن نعتبرها أداة لا عرّافة.',
          ),
        ],
        questions: [
          Phrase(
            'Bei welchen Fragen würden Sie nie eine Maschine um Rat bitten?',
            'في أي أسئلة لا تطلب أبداً نصيحة آلة؟',
          ),
          Phrase(
            'Welche Aufgabe würden Sie sofort einem Roboter überlassen?',
            'أي مهمّة تتركها فوراً لروبوت؟',
          ),
          Phrase(
            'Macht Ihnen der technische Fortschritt eher Angst oder Hoffnung?',
            'هل يعطيك التقدّم التقني خوفاً أم أملاً؟',
          ),
          Phrase(
            'Wird Ihr Beruf in zwanzig Jahren noch gebraucht?',
            'هل سيحتاج الناس إلى مهنتك بعد عشرين سنة؟',
          ),
          Phrase(
            'Was kann ein Mensch, was ein Computer nie können wird?',
            'ماذا يستطيع الإنسان ولن يستطيعه الحاسوب أبداً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-smart-home',
    titleGerman: 'Das vernetzte Zuhause',
    title: 'البيت الذكي',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Rüdiger',
            'Komm rein! Die Tür müsste sich eigentlich von allein öffnen.',
            'ادخلي! من المفروض أن يفتح الباب وحده.',
          ),
          DialogueLine(
            'Ines',
            'Tut sie aber nicht. Hast du keinen Schlüssel mehr?',
            'لكنه لا يفعل. ألم يعد لديك مفتاح؟',
          ),
          DialogueLine(
            'Rüdiger',
            'Der liegt drinnen. Warte, ich starte die Anwendung neu.',
            'هو في الداخل. انتظري، أعيد تشغيل التطبيق.',
          ),
          DialogueLine(
            'Ines',
            'Bei mir hängt ein Schlüssel am Haken. Der hatte noch nie einen Softwarefehler.',
            'عندي مفتاح معلّق على المسمار. ولم يقع فيه خطأ برمجي قطّ.',
          ),
          DialogueLine(
            'Rüdiger',
            'Lach nur! Dafür heizt sich die Wohnung auf, sobald ich das Büro verlasse.',
            'اضحكي! لكن الشقّة تدفأ بمجرّد أن أغادر المكتب.',
          ),
          DialogueLine(
            'Ines',
            'Das spart sicher Energie. Und wer kann sonst noch sehen, wann du weg bist?',
            'هذا يوفّر الطاقة بالتأكيد. ومن غيرك يستطيع أن يرى متى تكون خارجاً؟',
          ),
          DialogueLine(
            'Rüdiger',
            'Theoretisch der Hersteller. Darüber denke ich lieber nicht so genau nach.',
            'نظرياً الشركة المنتجة. أفضّل ألا أفكّر في ذلك كثيراً.',
          ),
          DialogueLine(
            'Ines',
            'Schau, das Küchenfenster steht offen. Ganz ohne Internet!',
            'انظر، نافذة المطبخ مفتوحة. بلا أي إنترنت!',
          ),
        ],
        phrases: [
          Phrase(
            'Das Licht lässt sich per Sprachbefehl dimmen.',
            'يمكن تخفيف الضوء بأمر صوتي.',
          ),
          Phrase(
            'Die Geräte verschiedener Hersteller verstehen sich nicht.',
            'أجهزة الشركات المختلفة لا تتفاهم فيما بينها.',
          ),
          Phrase(
            'Der Kühlschrank meldet, wenn die Milch ausgeht.',
            'تنبّهك الثلاجة عندما ينتهي الحليب.',
          ),
          Phrase(
            'Nach zwei Jahren gab es keine Aktualisierungen mehr.',
            'بعد سنتين لم تعد هناك تحديثات.',
          ),
          Phrase(
            'Meinen gebrechlichen Eltern gibt der Notrufknopf Sicherheit.',
            'يعطي زرّ الطوارئ والديّ الضعيفين أماناً.',
          ),
          Phrase(
            'Die Kamera zeichnet alles vor der Haustür auf.',
            'تسجّل الكاميرا كل ما يحدث أمام باب البيت.',
          ),
          Phrase(
            'Mein Saugroboter bleibt ständig unterm Sofa stecken.',
            'تعلق مكنستي الآلية دائماً تحت الأريكة.',
          ),
          Phrase(
            'Man macht sich von der Technik abhängig.',
            'يصبح الإنسان معتمداً على التقنية.',
          ),
          Phrase(
            'Solche Spielereien brauche ich nicht.',
            'لا أحتاج إلى مثل هذه الألعاب التقنية.',
          ),
          Phrase(
            'Einbrecher lassen sich dadurch immerhin abschrecken.',
            'على الأقل يخيف ذلك اللصوص.',
          ),
        ],
        questions: [
          Phrase(
            'Welche technischen Geräte sind für Sie unverzichtbar?',
            'أي أجهزة تقنية لا يمكنك أن تستغني عنها؟',
          ),
          Phrase(
            'Würden Sie einen Lautsprecher aufstellen, der ständig mithört?',
            'هل تضع في بيتك مكبّر صوت يسمع دائماً؟',
          ),
          Phrase(
            'Was tun Sie, wenn zu Hause der Strom ausfällt?',
            'ماذا تفعل عندما تنقطع الكهرباء في البيت؟',
          ),
          Phrase(
            'Welche Hausarbeit hätten Sie gern automatisiert?',
            'أي عمل منزلي تودّ أن يصبح آلياً؟',
          ),
          Phrase(
            'Macht Technik das Leben wirklich einfacher?',
            'هل تجعل التقنية الحياة أسهل فعلاً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-digital-detox',
    titleGerman: 'Eine Woche ohne Handy',
    title: 'أسبوع بلا هاتف',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Annika',
            'Du hast dein Telefon tatsächlich eine ganze Woche in die Schublade gelegt?',
            'هل وضعت هاتفك فعلاً في الدرج أسبوعاً كاملاً؟',
          ),
          DialogueLine(
            'Sofiane',
            'Ja, und die ersten beiden Tage waren die Hölle. Ich habe ständig nach etwas gegriffen, das nicht da war.',
            'نعم، وكان أول يومين جحيماً. كنت أمدّ يدي دائماً إلى شيء غير موجود.',
          ),
          DialogueLine(
            'Annika',
            'Und danach? Hast du etwas Wichtiges verpasst?',
            'وبعد ذلك؟ هل فاتك شيء مهمّ؟',
          ),
          DialogueLine(
            'Sofiane',
            'Eine Geburtstagseinladung. Dafür habe ich zwei Bücher ausgelesen und wieder durchgeschlafen.',
            'دعوة إلى عيد ميلاد. لكني أنهيت كتابين وعدت أنام الليل كلّه.',
          ),
          DialogueLine(
            'Annika',
            'Wie hast du dich ohne Karte zurechtgefunden?',
            'وكيف كنت تعرف الطريق بلا خريطة؟',
          ),
          DialogueLine(
            'Sofiane',
            'Ich habe Passanten gefragt. Die waren überrascht, aber ausgesprochen freundlich.',
            'سألت المارّة. كانوا متفاجئين، لكنهم في غاية اللطف.',
          ),
          DialogueLine(
            'Annika',
            'Du bringst mich auf Ideen. Und was hast du beibehalten?',
            'أنت تعطيني أفكاراً. وماذا أبقيت من هذه العادات؟',
          ),
          DialogueLine(
            'Sofiane',
            'Im Schlafzimmer herrscht Handyverbot. Ein Wecker hat acht Euro gekostet.',
            'الهاتف ممنوع في غرفة النوم. والمنبّه كلّف ثمانية يورو.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich schaue unbewusst alle paar Minuten aufs Display.',
            'أنظر إلى الشاشة كل بضع دقائق بلا وعي.',
          ),
          Phrase(
            'Benachrichtigungen habe ich komplett ausgeschaltet.',
            'أوقفت الإشعارات تماماً.',
          ),
          Phrase(
            'Beim Essen kommen alle Telefone in einen Korb.',
            'أثناء الأكل توضع كل الهواتف في سلّة.',
          ),
          Phrase(
            'Die Angst, etwas zu verpassen, lässt mit der Zeit nach.',
            'الخوف من أن يفوتك شيء يقلّ مع الوقت.',
          ),
          Phrase(
            'Meine Bildschirmzeit hat mich erschreckt.',
            'أفزعني الوقت الذي أقضيه أمام الشاشة.',
          ),
          Phrase(
            'Langeweile kann erstaunlich schöpferisch machen.',
            'يمكن للملل أن يجعل الإنسان مبدعاً على نحو مدهش.',
          ),
          Phrase(
            'Wer mich wirklich braucht, ruft auf dem Festnetz an.',
            'من يحتاج إليّ فعلاً يتّصل بالهاتف الثابت.',
          ),
          Phrase(
            'Ganz verzichten will ich darauf auch nicht.',
            'لا أريد أن أستغني عنه تماماً أيضاً.',
          ),
          Phrase(
            'Im Funkloch verbrachte ich den entspanntesten Urlaub seit Langem.',
            'في منطقة بلا شبكة قضيت أهدأ عطلة منذ زمن.',
          ),
          Phrase(
            'Eltern sollten mit gutem Beispiel vorangehen.',
            'ينبغي أن يكون الأولياء قدوة حسنة.',
          ),
        ],
        questions: [
          Phrase(
            'Wie lange kämen Sie ohne Ihr Telefon aus?',
            'كم من الوقت تصبر بلا هاتفك؟',
          ),
          Phrase(
            'Was tun Sie morgens als Allererstes?',
            'ما أول شيء تفعله في الصباح؟',
          ),
          Phrase(
            'In welchen Situationen nervt Sie das Handy anderer Leute?',
            'في أي مواقف يزعجك هاتف الآخرين؟',
          ),
          Phrase(
            'Wie haben Sie sich verabredet, bevor es Smartphones gab?',
            'كيف كنت تتّفق على المواعيد قبل الهواتف الذكية؟',
          ),
          Phrase(
            'Wäre ein handyfreier Tag pro Woche etwas für Ihre Familie?',
            'هل يناسب عائلتك يوم في الأسبوع بلا هاتف؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-cinema-streaming',
    titleGerman: 'Kino oder Sofa?',
    title: 'السينما أم الأريكة؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Leopold',
            'Das Lichtspielhaus am Kanal macht zum Jahresende dicht.',
            'السينما القديمة عند القناة تغلق في آخر السنة.',
          ),
          DialogueLine(
            'Hiba',
            'Schade, aber ehrlich gesagt war ich seit drei Jahren nicht mehr dort.',
            'خسارة، لكني بصراحة لم أذهب إليه منذ ثلاث سنوات.',
          ),
          DialogueLine(
            'Leopold',
            'Genau deshalb schließt es ja! Alle hocken zu Hause vor ihren Serien.',
            'لهذا بالضبط يغلق! الجميع قابعون في البيت أمام مسلسلاتهم.',
          ),
          DialogueLine(
            'Hiba',
            'Da kann ich anhalten, wann ich will, und niemand raschelt neben mir mit der Tüte.',
            'هناك أستطيع أن أوقف الفيلم متى أريد، ولا أحد يخشخش بكيسه بجانبي.',
          ),
          DialogueLine(
            'Leopold',
            'Aber zweihundert Menschen, die im selben Moment die Luft anhalten, das hast du auf dem Sofa nicht.',
            'لكن مئتي شخص يحبسون أنفاسهم في اللحظة نفسها، هذا لا تجدينه على الأريكة.',
          ),
          DialogueLine(
            'Hiba',
            'Da ist etwas Wahres dran. Beim letzten Mal habe ich mit wildfremden Leuten geweint.',
            'في هذا شيء من الحقيقة. في المرّة الأخيرة بكيت مع ناس لا أعرفهم أبداً.',
          ),
          DialogueLine(
            'Leopold',
            'Heute Abend läuft ein Stummfilm mit Klavierbegleitung. Ich lade dich ein.',
            'يُعرض مساء اليوم فيلم صامت مع عزف بيانو. أنا أدعوك.',
          ),
          DialogueLine(
            'Hiba',
            'Das gibt es wirklich in keiner App. Wann soll ich da sein?',
            'هذا فعلاً لا يوجد في أي تطبيق. متى أحضر؟',
          ),
        ],
        phrases: [
          Phrase(
            'Die Handlung war vorhersehbar, die Bilder umwerfend.',
            'كانت القصة متوقّعة، لكن الصور رائعة.',
          ),
          Phrase(
            'Ich sehe Filme am liebsten im Original mit Untertiteln.',
            'أفضّل مشاهدة الأفلام بلغتها الأصلية مع ترجمة.',
          ),
          Phrase(
            'Bei so viel Auswahl verbringe ich den Abend mit Suchen.',
            'مع كل هذا الاختيار أقضي المساء في البحث.',
          ),
          Phrase(
            'Der Schluss lässt viele Fragen offen.',
            'تترك النهاية أسئلة كثيرة بلا جواب.',
          ),
          Phrase(
            'Verrate mir bloß nicht, wie es ausgeht!',
            'إياك أن تخبرني كيف ينتهي!',
          ),
          Phrase(
            'Die Hauptdarstellerin spielt ihre Rolle glänzend.',
            'تؤدّي الممثّلة الرئيسية دورها بامتياز.',
          ),
          Phrase(
            'Drei Abonnements kosten mehr als ein Kinoabend im Monat.',
            'ثلاثة اشتراكات تكلّف أكثر من سهرة سينما في الشهر.',
          ),
          Phrase(
            'Nach der Vorstellung diskutieren wir oft bis Mitternacht.',
            'بعد العرض كثيراً ما نتناقش حتى منتصف الليل.',
          ),
          Phrase(
            'Gewaltszenen halte ich mir die Augen zu.',
            'أغطّي عينيّ في مشاهد العنف.',
          ),
          Phrase(
            'Kleine Filmtheater leben von ihrem treuen Publikum.',
            'تعيش دور السينما الصغيرة من جمهورها الوفيّ.',
          ),
        ],
        questions: [
          Phrase(
            'Welcher Film hat Sie zuletzt wirklich berührt?',
            'أي فيلم أثّر فيك فعلاً في الفترة الأخيرة؟',
          ),
          Phrase(
            'Sehen Sie Filme lieber allein oder in Gesellschaft?',
            'هل تفضّل مشاهدة الأفلام وحدك أم مع غيرك؟',
          ),
          Phrase(
            'Welches Buch sollte Ihrer Meinung nach verfilmt werden?',
            'أي كتاب ينبغي أن يتحوّل إلى فيلم في رأيك؟',
          ),
          Phrase(
            'Sollte der Staat kleine Kinos finanziell unterstützen?',
            'هل ينبغي أن تدعم الدولة دور السينما الصغيرة بالمال؟',
          ),
          Phrase(
            'Können Serien beim Sprachenlernen helfen?',
            'هل تساعد المسلسلات في تعلّم اللغات؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-online-hate',
    titleGerman: 'Hass in den Kommentaren',
    title: 'الكراهية في التعليقات',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Mareike',
            'Was ist denn mit dir los? Du starrst seit zehn Minuten auf dein Handy.',
            'ما بك؟ تحدّق في هاتفك منذ عشر دقائق.',
          ),
          DialogueLine(
            'Adel',
            'Ich habe einen Leserbrief über Radwege geschrieben. Lies mal, was darunter steht.',
            'كتبت رسالة إلى الصحيفة عن مسالك الدراجات. اقرئي ما كُتب تحتها.',
          ),
          DialogueLine(
            'Mareike',
            'Das ist ja widerlich! Einer schreibt sogar, er wisse, wo du wohnst.',
            'هذا مقرف! بل كتب أحدهم أنه يعرف أين تسكن.',
          ),
          DialogueLine(
            'Adel',
            'Am liebsten würde ich ihm sofort antworten.',
            'أودّ أن أردّ عليه فوراً.',
          ),
          DialogueLine(
            'Mareike',
            'Tu das nicht, darauf wartet er nur. Mach zuerst Bildschirmfotos von allem.',
            'لا تفعل، فهذا ما ينتظره. صوّر أوّلاً الشاشة مع كل التعليقات.',
          ),
          DialogueLine(
            'Adel',
            'Und dann? Die Polizei hat doch Wichtigeres zu tun.',
            'ثم ماذا؟ لدى الشرطة أشياء أهمّ.',
          ),
          DialogueLine(
            'Mareike',
            'Eine Drohung ist strafbar, auch im Internet. Du kannst sie online anzeigen.',
            'التهديد يعاقب عليه القانون، حتى على الإنترنت. يمكنك أن تقدّم بلاغاً إلكترونياً.',
          ),
          DialogueLine(
            'Adel',
            'Du hast recht. Sonst gewinnen am Ende die Lautesten.',
            'أنت على حق. وإلا انتصر في النهاية الأعلى صوتاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Hinter falschen Namen fühlen sich manche unangreifbar.',
            'خلف الأسماء المزيّفة يشعر بعضهم بأن لا أحد يصل إليهم.',
          ),
          Phrase(
            'Meinungsfreiheit ist kein Freibrief für Beleidigungen.',
            'حرية الرأي لا تعني إذناً بالإهانة.',
          ),
          Phrase(
            'Ich habe den Beitrag bei der Plattform gemeldet.',
            'بلّغت المنصّة عن المنشور.',
          ),
          Phrase(
            'Schweigen wird leicht als Zustimmung verstanden.',
            'يُفهم السكوت بسهولة على أنه موافقة.',
          ),
          Phrase(
            'Ein freundlicher Kommentar kann viel bewirken.',
            'يمكن لتعليق لطيف أن يفعل الكثير.',
          ),
          Phrase(
            'Lies solche Sachen nicht kurz vor dem Einschlafen.',
            'لا تقرأ أشياء كهذه قبل النوم.',
          ),
          Phrase(
            'So etwas würde er mir niemals ins Gesicht sagen.',
            'لن يقول لي شيئاً كهذا في وجهي أبداً.',
          ),
          Phrase(
            'Sachliche Kritik ist jederzeit willkommen.',
            'النقد الموضوعي مرحّب به دائماً.',
          ),
          Phrase(
            'Die Redaktion hat die Kommentarspalte vorübergehend geschlossen.',
            'أغلقت هيئة التحرير قسم التعليقات مؤقتاً.',
          ),
          Phrase(
            'Such dir Rückhalt bei Menschen, denen du vertraust.',
            'اطلب الدعم من ناس تثق بهم.',
          ),
        ],
        questions: [
          Phrase(
            'Weshalb verhalten sich manche im Netz aggressiver als im echten Leben?',
            'لماذا يتصرّف بعضهم على الإنترنت بعدوانية أكثر من الحياة الواقعية؟',
          ),
          Phrase(
            'Haben Sie schon einmal öffentlich Ihre Meinung geschrieben?',
            'هل كتبت مرّة رأيك علناً؟',
          ),
          Phrase(
            'Sollte man im Netz seinen echten Namen angeben müssen?',
            'هل ينبغي إلزام الناس بأسمائهم الحقيقية على الإنترنت؟',
          ),
          Phrase(
            'Wie helfen Sie einem Freund, der gemobbt wird?',
            'كيف تساعد صديقاً يتعرّض للتنمّر؟',
          ),
          Phrase(
            'Wo endet für Sie die Meinungsfreiheit?',
            'أين تنتهي حرية الرأي عندك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-podcast',
    titleGerman: 'Wir machen einen Podcast',
    title: 'ننشئ بودكاست',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Fritzi',
            'Wenn wir uns unterhalten, lachen alle mit. Wir sollten das aufnehmen!',
            'عندما نتحدّث يضحك الجميع معنا. ينبغي أن نسجّل ذلك!',
          ),
          DialogueLine(
            'Mourad',
            'Du meinst eine eigene Sendung? Worüber würden wir denn sprechen?',
            'تقصدين برنامجاً خاصاً بنا؟ وعن ماذا نتكلّم؟',
          ),
          DialogueLine(
            'Fritzi',
            'Über Missverständnisse zwischen den Kulturen. Davon erleben wir doch täglich eins.',
            'عن سوء الفهم بين الثقافات. فنحن نعيش منه واحداً كل يوم.',
          ),
          DialogueLine(
            'Mourad',
            'Das Thema trägt mindestens zwanzig Folgen. Brauchen wir teure Technik?',
            'هذا الموضوع يكفي لعشرين حلقة على الأقل. هل نحتاج إلى أجهزة غالية؟',
          ),
          DialogueLine(
            'Fritzi',
            'Zwei Mikrofone und ein Zimmer mit vielen Kissen. Den Rest erledigt ein kostenloses Programm.',
            'ميكروفونان وغرفة فيها وسائد كثيرة. والباقي يقوم به برنامج مجاني.',
          ),
          DialogueLine(
            'Mourad',
            'Und wenn uns niemand zuhört?',
            'وإذا لم يستمع إلينا أحد؟',
          ),
          DialogueLine(
            'Fritzi',
            'Dann hatten wir wenigstens Spaß. Lieber zehn begeisterte Hörer als tausend gelangweilte.',
            'عندها نكون على الأقل قد استمتعنا. عشرة مستمعين متحمّسين أفضل من ألف مللوا.',
          ),
          DialogueLine(
            'Mourad',
            'Einverstanden. Aber kürzer als eine halbe Stunde, sonst schaltet mein Bruder ab.',
            'موافق. لكن أقلّ من نصف ساعة، وإلا أغلق أخي البرنامج.',
          ),
        ],
        phrases: [
          Phrase(
            'Beim Bügeln höre ich am liebsten Krimis.',
            'أثناء كيّ الملابس أفضّل سماع القصص البوليسية.',
          ),
          Phrase(
            'Die eigene Stimme klingt auf Aufnahmen fremd.',
            'يبدو صوت الإنسان غريباً عليه في التسجيلات.',
          ),
          Phrase(
            'Wir laden zu jeder Folge einen Gast ein.',
            'ندعو ضيفاً إلى كل حلقة.',
          ),
          Phrase(
            'Der Einstieg entscheidet darüber, ob jemand dranbleibt.',
            'البداية تحدّد هل يواصل المستمع.',
          ),
          Phrase(
            'Störgeräusche lassen sich nachträglich entfernen.',
            'يمكن إزالة الضجيج فيما بعد.',
          ),
          Phrase(
            'Neue Beiträge erscheinen jeden zweiten Dienstag.',
            'تصدر الحلقات الجديدة كل ثاني يوم ثلاثاء.',
          ),
          Phrase(
            'Unterwegs kann ich so mein Hörverstehen trainieren.',
            'هكذا أستطيع أن أدرّب فهمي السمعي في الطريق.',
          ),
          Phrase(
            'Manche reden eine Stunde, ohne etwas zu sagen.',
            'بعضهم يتكلّم ساعة ولا يقول شيئاً.',
          ),
          Phrase(
            'Stell dir vor, du erzählst es einer Freundin.',
            'تخيّل أنك تحكيه لصديقة.',
          ),
          Phrase(
            'Die Zuschriften unserer Hörer rühren mich.',
            'رسائل مستمعينا تؤثّر فيّ.',
          ),
        ],
        questions: [
          Phrase(
            'Worüber würden Sie eine eigene Sendung machen?',
            'عن ماذا تعمل برنامجاً خاصاً بك؟',
          ),
          Phrase(
            'Welche Podcasts oder Radiosendungen hören Sie regelmäßig?',
            'أي بودكاست أو برامج إذاعية تسمعها بانتظام؟',
          ),
          Phrase(
            'Wen würden Sie gern einmal interviewen?',
            'مع من تودّ أن تُجري مقابلة؟',
          ),
          Phrase(
            'Bleibt Gehörtes bei Ihnen besser hängen als Gelesenes?',
            'هل يبقى ما تسمعه في ذاكرتك أكثر مما تقرؤه؟',
          ),
          Phrase(
            'Was macht eine gute Erzählerin aus?',
            'ما الذي يميّز الراوية الجيدة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-library-future',
    titleGerman: 'Brauchen wir noch Bibliotheken?',
    title: 'هل ما زلنا نحتاج إلى المكتبات؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Stadtrat Benz',
            'Seien wir ehrlich: Wer leiht denn heute noch Bücher aus?',
            'لنكن صادقين: من يستعير الكتب اليوم؟',
          ),
          DialogueLine(
            'Frau Haddouche',
            'Letztes Jahr waren es hundertzehntausend Besuche. Mehr als im Fußballstadion.',
            'في السنة الماضية كانت هناك مئة وعشرة آلاف زيارة. أكثر من ملعب كرة القدم.',
          ),
          DialogueLine(
            'Stadtrat Benz',
            'Tatsächlich? Und was machen all diese Leute bei Ihnen?',
            'حقاً؟ وماذا يفعل كل هؤلاء الناس عندكم؟',
          ),
          DialogueLine(
            'Frau Haddouche',
            'Lernen, Bewerbungen schreiben, sich aufwärmen. Es ist der einzige Ort, an dem man nichts kaufen muss.',
            'يتعلّمون ويكتبون طلبات العمل ويتدفّؤون. إنه المكان الوحيد الذي لا يُطلب فيه منك أن تشتري شيئاً.',
          ),
          DialogueLine(
            'Stadtrat Benz',
            'Das Gebäude verschlingt trotzdem jedes Jahr zwei Millionen.',
            'لكن المبنى يبتلع كل سنة مليونين.',
          ),
          DialogueLine(
            'Frau Haddouche',
            'Rechnen Sie dagegen, was es kostet, wenn Kinder nicht richtig lesen lernen.',
            'احسب في المقابل كم يكلّف ألا يتعلّم الأطفال القراءة جيداً.',
          ),
          DialogueLine(
            'Stadtrat Benz',
            'Ein starkes Argument. Könnten Sie das dem Finanzausschuss vortragen?',
            'حجّة قوية. هل يمكنك أن تعرضي ذلك على لجنة المالية؟',
          ),
          DialogueLine(
            'Frau Haddouche',
            'Mit Vergnügen, und ich bringe drei junge Leserinnen mit.',
            'بكل سرور، وسأحضر معي ثلاث قارئات صغيرات.',
          ),
        ],
        phrases: [
          Phrase(
            'Hier darf man auch einfach nur sitzen.',
            'هنا يجوز لك أن تجلس فقط.',
          ),
          Phrase(
            'Der Ausweis kostet weniger als ein einziger Roman.',
            'تكلّف بطاقة الاشتراك أقلّ من رواية واحدة.',
          ),
          Phrase(
            'Inzwischen kann man sogar Bohrmaschinen ausleihen.',
            'يمكن الآن حتى استعارة آلات الثقب.',
          ),
          Phrase(
            'Alte Handschriften werden Seite für Seite digitalisiert.',
            'تُحوَّل المخطوطات القديمة إلى نسخ رقمية صفحة بعد صفحة.',
          ),
          Phrase(
            'Der Geruch alter Bücher versetzt mich in meine Kindheit.',
            'رائحة الكتب القديمة تعيدني إلى طفولتي.',
          ),
          Phrase(
            'Flüstern ist längst keine Pflicht mehr.',
            'لم يعد الهمس واجباً منذ زمن.',
          ),
          Phrase(
            'Zugang zu Wissen darf nicht vom Geldbeutel abhängen.',
            'يجب ألا يتوقّف الوصول إلى المعرفة على المال.',
          ),
          Phrase(
            'Das Buch, das du suchst, ist bis Monatsende verliehen.',
            'الكتاب الذي تبحث عنه معار حتى آخر الشهر.',
          ),
          Phrase(
            'Vor den Prüfungen ist kein Platz mehr frei.',
            'قبل الامتحانات لا يبقى مكان فارغ.',
          ),
          Phrase(
            'Ein Bücherbus versorgt die umliegenden Dörfer.',
            'حافلة كتب تخدم القرى المجاورة.',
          ),
        ],
        questions: [
          Phrase(
            'Wann haben Sie zuletzt eine Bücherei besucht?',
            'متى زرت مكتبة عامة آخر مرّة؟',
          ),
          Phrase(
            'Bevorzugen Sie gedruckte Bücher oder elektronische?',
            'هل تفضّل الكتب المطبوعة أم الإلكترونية؟',
          ),
          Phrase(
            'Wo sollte eine Stadt keinesfalls sparen?',
            'في ماذا لا ينبغي للمدينة أبداً أن توفّر؟',
          ),
          Phrase(
            'Was müsste eine Bibliothek anbieten, um junge Leute anzuziehen?',
            'ماذا يجب أن تقدّم المكتبة حتى تجذب الشباب؟',
          ),
          Phrase(
            'Welches Buch würden Sie jedem empfehlen?',
            'أي كتاب تنصح به الجميع؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-flying',
    titleGerman: 'Fliegen mit schlechtem Gewissen',
    title: 'السفر بالطائرة مع تأنيب الضمير',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Ortrun',
            'Viermal im Jahr nach Agadir? Das ist kein Klimaschutz, mein Lieber.',
            'أربع مرّات في السنة إلى أغادير؟ هذا ليس حماية للمناخ يا عزيزي.',
          ),
          DialogueLine(
            'Ismail',
            'Ich weiß. Aber meine Mutter ist krank, und auf dem Landweg brauche ich drei Tage.',
            'أعرف. لكن أمّي مريضة، وأحتاج في الطريق البرّي إلى ثلاثة أيام.',
          ),
          DialogueLine(
            'Ortrun',
            'Entschuldige, das wusste ich nicht. Dann ist das natürlich etwas völlig anderes.',
            'عفواً، لم أكن أعرف. إذن هذا طبعاً أمر آخر تماماً.',
          ),
          DialogueLine(
            'Ismail',
            'Mich ärgern eher Leute, die übers Wochenende zum Einkaufen nach London jetten.',
            'ما يزعجني أكثر هم الذين يطيرون إلى لندن في نهاية الأسبوع للتسوّق.',
          ),
          DialogueLine(
            'Ortrun',
            'Manchmal kostet so ein Flug weniger als meine Fahrkarte nach Hannover!',
            'أحياناً يكلّف سفر كهذا أقلّ من تذكرتي إلى هانوفر!',
          ),
          DialogueLine(
            'Ismail',
            'Da liegt der Fehler im System. Der Preis müsste die Schäden widerspiegeln.',
            'هنا الخطأ في النظام. ينبغي أن يعكس السعر الأضرار.',
          ),
          DialogueLine(
            'Ortrun',
            'Würdest du denn doppelt so viel für den Besuch zu Hause zahlen?',
            'وهل تدفع أنت الضعف لزيارة الأهل؟',
          ),
          DialogueLine(
            'Ismail',
            'Schweren Herzens. Dafür würde ich lieber seltener, aber länger fliegen.',
            'بصعوبة. لكني عندها أفضّل أن أسافر أقلّ وأبقى مدّة أطول.',
          ),
        ],
        phrases: [
          Phrase(
            'Kurzstrecken sollten generell auf die Schiene verlagert werden.',
            'ينبغي نقل المسافات القصيرة عموماً إلى القطارات.',
          ),
          Phrase(
            'Ich will niemandem den Urlaub vermiesen.',
            'لا أريد أن أفسد عطلة أحد.',
          ),
          Phrase(
            'Verzicht allein wird das Problem nicht lösen.',
            'الاستغناء وحده لن يحلّ المشكلة.',
          ),
          Phrase(
            'Der Weg kann selbst zum Erlebnis werden.',
            'يمكن أن يصبح الطريق نفسه تجربة جميلة.',
          ),
          Phrase(
            'Meine Familie lebt auf drei Kontinente verteilt.',
            'تعيش عائلتي موزّعة على ثلاث قارات.',
          ),
          Phrase(
            'Wer selten fliegt, kann ruhigen Gewissens einsteigen.',
            'من يسافر نادراً يستطيع أن يركب بضمير مرتاح.',
          ),
          Phrase(
            'Unternehmen verursachen weit mehr Ausstoß als Privatleute.',
            'تسبّب الشركات انبعاثات أكثر بكثير من الأفراد.',
          ),
          Phrase(
            'Auf vegetarisches Essen umzusteigen fiel mir leichter.',
            'كان الانتقال إلى الأكل النباتي أسهل عليّ.',
          ),
          Phrase(
            'Moralische Vorträge bewirken meist das Gegenteil.',
            'المواعظ الأخلاقية تأتي غالباً بنتيجة عكسية.',
          ),
          Phrase(
            'Die Aussicht aus dem Zugfenster entschädigt für alles.',
            'المنظر من نافذة القطار يعوّض عن كل شيء.',
          ),
        ],
        questions: [
          Phrase(
            'Auf welche Reise könnten Sie auf keinen Fall verzichten?',
            'أي سفر لا يمكنك أن تستغني عنه أبداً؟',
          ),
          Phrase(
            'Was tun Sie persönlich für das Klima?',
            'ماذا تفعل أنت شخصياً من أجل المناخ؟',
          ),
          Phrase(
            'Sollten Flugtickets deutlich teurer werden?',
            'هل ينبغي أن تصبح تذاكر الطيران أغلى بكثير؟',
          ),
          Phrase(
            'Wie halten Sie Kontakt zu Angehörigen, die weit weg wohnen?',
            'كيف تبقى على اتصال بأقارب يسكنون بعيداً؟',
          ),
          Phrase(
            'Wer ist stärker gefordert: der Einzelne oder die Politik?',
            'على من تقع المسؤولية أكثر: الفرد أم السياسة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-wind-turbines',
    titleGerman: 'Windräder hinter dem Dorf',
    title: 'طواحين الهواء خلف القرية',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Alois',
            'Zweihundert Meter hoch! Sie verschandeln uns die ganze Landschaft.',
            'ارتفاعها مئتا متر! تشوّهون لنا المنظر الطبيعي كلّه.',
          ),
          DialogueLine(
            'Dr. Mansour',
            'Ich verstehe, dass Sie das beschäftigt. Schön finden muss man sie wirklich nicht.',
            'أفهم أن ذلك يشغلك. لا يجب على أحد أن يجدها جميلة.',
          ),
          DialogueLine(
            'Alois',
            'Und der Lärm? Mein Schwager hört seine Tag und Nacht.',
            'والضجيج؟ صهري يسمع طواحينه ليل نهار.',
          ),
          DialogueLine(
            'Dr. Mansour',
            'Ältere Anlagen waren tatsächlich lauter. Unsere stehen zwölfhundert Meter vom nächsten Haus entfernt.',
            'المنشآت القديمة كانت فعلاً أعلى صوتاً. أمّا طواحيننا فتبعد ألفاً ومئتي متر عن أقرب بيت.',
          ),
          DialogueLine(
            'Alois',
            'Den Strom bekommt am Ende doch die Großstadt, und wir haben den Schatten.',
            'في النهاية تحصل المدينة الكبيرة على الكهرباء، ونحن على الظلّ.',
          ),
          DialogueLine(
            'Dr. Mansour',
            'Genau deswegen beteiligen wir die Gemeinde: zweihunderttausend Euro im Jahr.',
            'لهذا بالضبط نشارك البلدة: مئتا ألف يورو في السنة.',
          ),
          DialogueLine(
            'Alois',
            'Damit ließe sich das Freibad retten. Steht das irgendwo schwarz auf weiß?',
            'بهذا يمكن إنقاذ المسبح المفتوح. هل هذا مكتوب في مكان ما؟',
          ),
          DialogueLine(
            'Dr. Mansour',
            'Im Vertragsentwurf auf Seite neun. Ich lasse Ihnen gern eine Kopie da.',
            'في مسوّدة العقد في الصفحة التاسعة. أترك لك نسخة بكل سرور.',
          ),
        ],
        phrases: [
          Phrase(
            'Alle wollen Ökostrom, aber keiner das Windrad vor der Tür.',
            'الجميع يريد كهرباء نظيفة، ولا أحد يريد طاحونة أمام بابه.',
          ),
          Phrase(
            'Für Zugvögel können die Rotoren gefährlich sein.',
            'قد تكون الشفرات خطيرة على الطيور المهاجرة.',
          ),
          Phrase(
            'Bei Flaute liefern sie keine einzige Kilowattstunde.',
            'بلا ريح لا تعطي كيلوواط ساعة واحداً.',
          ),
          Phrase(
            'Kohle und Gas haben ebenfalls ihren Preis.',
            'للفحم والغاز ثمنهما أيضاً.',
          ),
          Phrase(
            'Unsere Bedenken müssen ernst genommen werden.',
            'يجب أن تُؤخذ مخاوفنا بجدّية.',
          ),
          Phrase(
            'Die Bürgerversammlung verlief hitzig.',
            'كان اجتماع المواطنين ساخناً.',
          ),
          Phrase(
            'Ein Gutachten widerlegt diese Befürchtung.',
            'تقرير خبراء يدحض هذا التخوّف.',
          ),
          Phrase(
            'Anwohner erhalten vergünstigten Strom.',
            'يحصل السكّان على كهرباء بسعر مخفّض.',
          ),
          Phrase(
            'Bis zur Genehmigung vergehen oft sieben Jahre.',
            'تمرّ غالباً سبع سنوات حتى تصدر الرخصة.',
          ),
          Phrase(
            'Man gewöhnt sich schneller daran, als man glaubt.',
            'يتعوّد الإنسان عليها أسرع مما يظنّ.',
          ),
        ],
        questions: [
          Phrase(
            'Woher kommt der Strom in Ihrem Heimatland überwiegend?',
            'من أين تأتي الكهرباء في بلدك غالباً؟',
          ),
          Phrase(
            'Was würden Sie in Ihrer Nachbarschaft nicht dulden?',
            'ماذا لا تقبل في جوارك؟',
          ),
          Phrase(
            'Wie überzeugt man Menschen, die gegen ein Projekt sind?',
            'كيف نقنع ناساً يعارضون مشروعاً؟',
          ),
          Phrase(
            'Darf die Mehrheit über die Interessen weniger hinweggehen?',
            'هل يحقّ للأغلبية أن تتجاهل مصالح القلّة؟',
          ),
          Phrase(
            'Welche Landschaft liegt Ihnen besonders am Herzen?',
            'أي منظر طبيعي قريب إلى قلبك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-plastic',
    titleGerman: 'Einkaufen ohne Verpackung',
    title: 'التسوّق بلا تغليف',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Swantje',
            'Was klappert denn da in deinem Rucksack?',
            'ما هذا الذي يقرقع في حقيبتك؟',
          ),
          DialogueLine(
            'Hamza',
            'Leere Gläser. Ich gehe in den Laden, in dem man alles selbst abfüllt.',
            'مرطبانات فارغة. أذهب إلى المتجر الذي يعبّئ فيه الزبون كل شيء بنفسه.',
          ),
          DialogueLine(
            'Swantje',
            'Du schleppst also Gläser durch die Stadt, um hundert Gramm Nudeln zu holen?',
            'إذن تحمل المرطبانات عبر المدينة لتشتري مئة غرام من المعكرونة؟',
          ),
          DialogueLine(
            'Hamza',
            'Lach nicht, mein Müllbeutel reicht inzwischen für drei Wochen.',
            'لا تضحكي، كيس قمامتي صار يكفي ثلاثة أسابيع.',
          ),
          DialogueLine(
            'Swantje',
            'Und was kostet dich dieser Spaß?',
            'وكم تكلّفك هذه المتعة؟',
          ),
          DialogueLine(
            'Hamza',
            'Gewürze sind billiger, Nüsse teurer. Unterm Strich zahle ich ungefähr dasselbe.',
            'التوابل أرخص والمكسّرات أغلى. في المجموع أدفع الشيء نفسه تقريباً.',
          ),
          DialogueLine(
            'Swantje',
            'Mit zwei Kindern hätte ich dafür keine Nerven.',
            'مع طفلين لا أعصاب لي لذلك.',
          ),
          DialogueLine(
            'Hamza',
            'Dann fang klein an: feste Seife statt Plastikflasche. Das merkst du kaum.',
            'إذن ابدئي بشيء صغير: صابون صلب بدل القارورة البلاستيكية. لن تلاحظي الفرق.',
          ),
        ],
        phrases: [
          Phrase(
            'Dreifach verpackte Gurken bringen mich auf die Palme.',
            'الخيار المغلّف ثلاث مرّات يخرجني عن طوري.',
          ),
          Phrase(
            'Mikroplastik gelangt über das Wasser in unsere Nahrung.',
            'تصل جزيئات البلاستيك عبر الماء إلى طعامنا.',
          ),
          Phrase(
            'Recycling klingt gut, funktioniert aber nur teilweise.',
            'إعادة التدوير تبدو جيدة، لكنها تنجح جزئياً فقط.',
          ),
          Phrase(
            'Leitungswasser schmeckt hier besser als aus der Flasche.',
            'ماء الحنفية هنا ألذّ من ماء القوارير.',
          ),
          Phrase(
            'Mehrwegbecher bekommt man gegen Pfand.',
            'نحصل على أكواب قابلة للاستعمال المتكرّر مقابل تأمين.',
          ),
          Phrase(
            'Im Krankenhaus ist Einwegmaterial oft unumgänglich.',
            'في المستشفى لا مفرّ غالباً من المواد أحادية الاستعمال.',
          ),
          Phrase(
            'Niemand muss perfekt sein, um etwas zu verändern.',
            'لا يحتاج أحد أن يكون كاملاً ليغيّر شيئاً.',
          ),
          Phrase(
            'Bei der Strandreinigung haben wir vierzig Säcke gefüllt.',
            'ملأنا أربعين كيساً في حملة تنظيف الشاطئ.',
          ),
          Phrase(
            'Die Industrie ist stärker gefragt als der einzelne Kunde.',
            'المطلوب من الصناعة أكثر مما هو مطلوب من الزبون الواحد.',
          ),
          Phrase(
            'Reste bewahre ich in alten Marmeladengläsern auf.',
            'أحفظ بقايا الطعام في مرطبانات المربّى القديمة.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Verpackungen halten Sie für völlig überflüssig?',
            'أي تغليف تراه غير ضروري أبداً؟',
          ),
          Phrase(
            'Wie wird bei Ihnen zu Hause Abfall getrennt?',
            'كيف تُفرز النفايات في بيتك؟',
          ),
          Phrase(
            'Was könnten Supermärkte sofort besser machen?',
            'ماذا تستطيع المتاجر الكبيرة أن تحسّن فوراً؟',
          ),
          Phrase(
            'Hätten Sie die Geduld, alles selbst abzufüllen?',
            'هل لديك الصبر لتعبّئ كل شيء بنفسك؟',
          ),
          Phrase(
            'Welche kleine Gewohnheit haben Sie der Umwelt zuliebe geändert?',
            'أي عادة صغيرة غيّرتها من أجل البيئة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-drought',
    titleGerman: 'Der trockene Sommer',
    title: 'الصيف الجاف',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Bauer Lindner',
            'Seit neun Wochen kein Tropfen. Sehen Sie sich diesen Mais an!',
            'لا قطرة منذ تسعة أسابيع. انظري إلى هذه الذرة!',
          ),
          DialogueLine(
            'Amal',
            'Er reicht mir kaum bis zum Knie. Wie hoch sind Ihre Verluste?',
            'لا تكاد تصل إلى ركبتي. كم تبلغ خسائرك؟',
          ),
          DialogueLine(
            'Bauer Lindner',
            'Ungefähr die Hälfte der Ernte. Ein zweites solches Jahr überlebt der Hof nicht.',
            'نصف المحصول تقريباً. لن تتحمّل المزرعة سنة ثانية كهذه.',
          ),
          DialogueLine(
            'Amal',
            'Könnten Sie nicht mehr bewässern?',
            'ألا يمكنك أن تسقي أكثر؟',
          ),
          DialogueLine(
            'Bauer Lindner',
            'Der Brunnen gibt kaum noch etwas her, und die Gemeinde hat das Wasser rationiert.',
            'لا تكاد البئر تعطي شيئاً، والبلدة حدّدت كمية الماء.',
          ),
          DialogueLine(
            'Amal',
            'Und wie wollen Sie sich auf die Zukunft einstellen?',
            'وكيف تنوي أن تستعدّ للمستقبل؟',
          ),
          DialogueLine(
            'Bauer Lindner',
            'Mit Hirse und Kichererbsen. Mein Nachbar aus Marokko hat mich darauf gebracht.',
            'بالدخن والحمّص. جاري المغربي أعطاني الفكرة.',
          ),
          DialogueLine(
            'Amal',
            'Ein schöner Schluss für meinen Artikel: vom Süden lernen.',
            'خاتمة جميلة لمقالي: التعلّم من الجنوب.',
          ),
        ],
        phrases: [
          Phrase(
            'Der Fluss ist so niedrig, dass die Fähre nicht mehr fährt.',
            'النهر منخفض جداً حتى إن العبّارة لم تعد تعمل.',
          ),
          Phrase(
            'Auto waschen ist bis auf Weiteres untersagt.',
            'غسل السيارات ممنوع حتى إشعار آخر.',
          ),
          Phrase(
            'Wir fangen das Regenwasser in Tonnen auf.',
            'نجمع ماء المطر في براميل.',
          ),
          Phrase('Der Boden ist hart wie Beton.', 'التربة صلبة كالإسمنت.'),
          Phrase(
            'Nachts kühlt es sich kaum noch ab.',
            'لا يكاد الجوّ يبرد في الليل.',
          ),
          Phrase(
            'Die Preise für Gemüse werden zwangsläufig steigen.',
            'سترتفع أسعار الخضار حتماً.',
          ),
          Phrase(
            'Viele Bäume werfen schon im August ihre Blätter ab.',
            'أشجار كثيرة تسقط أوراقها منذ أغسطس.',
          ),
          Phrase(
            'Eine Dusche verbraucht weniger als ein Vollbad.',
            'يستهلك الدوش أقلّ من حوض مليء.',
          ),
          Phrase(
            'Extreme Wetterlagen häufen sich.',
            'تتكاثر حالات الطقس الشديدة.',
          ),
          Phrase(
            'Die Versicherung ersetzt nur einen Bruchteil des Schadens.',
            'لا يعوّض التأمين إلا جزءاً صغيراً من الضرر.',
          ),
        ],
        questions: [
          Phrase(
            'Wie wird in Ihrer Heimat mit Wassermangel umgegangen?',
            'كيف يتعامل الناس في بلدك مع نقص الماء؟',
          ),
          Phrase(
            'Wo verschwenden wir im Alltag am meisten Wasser?',
            'أين نهدر الماء أكثر في الحياة اليومية؟',
          ),
          Phrase(
            'Welche Veränderungen beim Wetter haben Sie selbst bemerkt?',
            'أي تغيّرات في الطقس لاحظتها بنفسك؟',
          ),
          Phrase(
            'Sollte Wasser für Schwimmbecken teurer sein als Trinkwasser?',
            'هل ينبغي أن يكون ماء المسابح أغلى من ماء الشرب؟',
          ),
          Phrase(
            'Was können reiche und arme Länder hier voneinander lernen?',
            'ماذا تتعلّم البلدان الغنية والفقيرة بعضها من بعض هنا؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-solar-panels',
    titleGerman: 'Strom vom eigenen Dach',
    title: 'كهرباء من سقف البيت',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Frau Nolte',
            'Ihr Dach zeigt nach Süden, das sind ideale Voraussetzungen.',
            'سقفك باتجاه الجنوب، وهذه شروط مثالية.',
          ),
          DialogueLine(
            'Herr Gharbi',
            'Das freut mich. Nach wie vielen Jahren hat sich die Anlage bezahlt gemacht?',
            'يسرّني ذلك. بعد كم سنة تعوّض المنظومة ثمنها؟',
          ),
          DialogueLine(
            'Frau Nolte',
            'Je nach Verbrauch nach zehn bis zwölf Jahren.',
            'حسب الاستهلاك بعد عشر سنوات إلى اثنتي عشرة سنة.',
          ),
          DialogueLine(
            'Herr Gharbi',
            'So lange? Und was, wenn ich vorher umziehe?',
            'كل هذا الوقت؟ وماذا لو انتقلت قبل ذلك؟',
          ),
          DialogueLine(
            'Frau Nolte',
            'Dann steigt der Wert des Hauses. Außerdem gibt es zurzeit günstige Kredite dafür.',
            'عندها ترتفع قيمة البيت. كما توجد حالياً قروض ميسّرة لذلك.',
          ),
          DialogueLine(
            'Herr Gharbi',
            'Brauche ich unbedingt einen Speicher im Keller?',
            'هل أحتاج حتماً إلى بطارية تخزين في القبو؟',
          ),
          DialogueLine(
            'Frau Nolte',
            'Nicht unbedingt. Waschen Sie einfach mittags, wenn die Sonne scheint.',
            'ليس حتماً. اغسل ببساطة عند الظهر عندما تشرق الشمس.',
          ),
          DialogueLine(
            'Herr Gharbi',
            'Verständlich erklärt. Schicken Sie mir bitte ein Angebot mit und eines ohne.',
            'شرح واضح. أرسلي إليّ من فضلك عرضاً مع البطارية وآخر بلاها.',
          ),
        ],
        phrases: [
          Phrase(
            'Überschüssigen Strom speist man ins Netz ein.',
            'الكهرباء الزائدة تُضخّ في الشبكة.',
          ),
          Phrase(
            'Auch bei bewölktem Himmel wird Energie erzeugt.',
            'تُنتج الطاقة حتى عندما تكون السماء غائمة.',
          ),
          Phrase(
            'Als Mieter kann man Module am Balkon anbringen.',
            'يستطيع المستأجر أن يركّب ألواحاً على الشرفة.',
          ),
          Phrase(
            'Der Denkmalschutz hat unseren Antrag abgelehnt.',
            'رفضت هيئة حماية المباني التاريخية طلبنا.',
          ),
          Phrase(
            'Die Montage war an zwei Tagen erledigt.',
            'انتهى التركيب في يومين.',
          ),
          Phrase(
            'Vergleichen Sie mindestens drei Anbieter.',
            'قارن بين ثلاثة عروض على الأقل.',
          ),
          Phrase(
            'Meine Stromrechnung hat sich halbiert.',
            'انخفضت فاتورة الكهرباء عندي إلى النصف.',
          ),
          Phrase(
            'Die Herstellung der Module verbraucht ebenfalls Rohstoffe.',
            'إنتاج الألواح يستهلك أيضاً مواد خام.',
          ),
          Phrase(
            'Der Ertrag lässt sich täglich am Handy ablesen.',
            'يمكن قراءة الإنتاج كل يوم على الهاتف.',
          ),
          Phrase(
            'Im Winter kommen wir ohne Zukauf nicht aus.',
            'في الشتاء لا نكتفي من دون شراء كهرباء إضافية.',
          ),
        ],
        questions: [
          Phrase(
            'Wie könnte man in Ihrem Land die Sonne besser nutzen?',
            'كيف يمكن استعمال الشمس أفضل في بلدك؟',
          ),
          Phrase(
            'Investieren Sie lieber langfristig, oder wollen Sie schnell Ergebnisse sehen?',
            'هل تفضّل الاستثمار الطويل أم تريد نتائج سريعة؟',
          ),
          Phrase(
            'Womit wird bei Ihnen geheizt oder gekühlt?',
            'بماذا يكون التدفئة أو التبريد في بيتك؟',
          ),
          Phrase(
            'Sollte jedes neue Haus Solarzellen haben müssen?',
            'هل ينبغي إلزام كل بيت جديد بالألواح الشمسية؟',
          ),
          Phrase(
            'Wovon hängt es ab, ob Sie einem Berater vertrauen?',
            'على ماذا يتوقّف أن تثق بمستشار؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-urban-garden',
    titleGerman: 'Tomaten mitten in der Stadt',
    title: 'طماطم في وسط المدينة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Hedwig',
            'Suchen Sie etwas Bestimmtes, oder bewundern Sie nur unsere Kürbisse?',
            'هل تبحث عن شيء معيّن، أم أنك معجب باليقطين عندنا فقط؟',
          ),
          DialogueLine(
            'Riadh',
            'Beides! Ich habe gehört, dass man hier ein eigenes Beet bekommen kann.',
            'الاثنان! سمعت أن الإنسان يستطيع أن يحصل هنا على حوض خاص به.',
          ),
          DialogueLine(
            'Hedwig',
            'Gerade ist eines frei geworden. Haben Sie Erfahrung mit dem Gärtnern?',
            'أصبح واحد منها فارغاً الآن. هل لديك خبرة في البستنة؟',
          ),
          DialogueLine(
            'Riadh',
            'Mein Großvater baute Oliven an. Mit norddeutschem Regen kenne ich mich weniger aus.',
            'كان جدّي يزرع الزيتون. لكني أقلّ معرفة بمطر شمال ألمانيا.',
          ),
          DialogueLine(
            'Hedwig',
            'Das lernt man schnell. Zwei Bedingungen: keine Chemie, und jeder gießt einmal pro Woche für alle.',
            'يُتعلّم ذلك بسرعة. شرطان: لا مواد كيميائية، وكل واحد يسقي للجميع مرّة في الأسبوع.',
          ),
          DialogueLine(
            'Riadh',
            'Einverstanden. Dürfte ich auch Minze pflanzen?',
            'موافق. هل يُسمح لي أن أزرع النعناع أيضاً؟',
          ),
          DialogueLine(
            'Hedwig',
            'Nur im Topf, sonst erobert sie den ganzen Garten!',
            'في أصيص فقط، وإلا احتلّ الحديقة كلّها!',
          ),
          DialogueLine(
            'Riadh',
            'Abgemacht. Dafür koche ich beim nächsten Treffen Tee für alle.',
            'اتّفقنا. وفي المقابل أعدّ الشاي للجميع في اللقاء القادم.',
          ),
        ],
        phrases: [
          Phrase(
            'Schnecken haben über Nacht den ganzen Salat vertilgt.',
            'التهمت الحلزونات كل الخسّ في ليلة واحدة.',
          ),
          Phrase(
            'Samen tauschen wir jeden Frühling untereinander.',
            'نتبادل البذور فيما بيننا كل ربيع.',
          ),
          Phrase(
            'Der Kompost stinkt nicht, wenn man ihn richtig anlegt.',
            'لا رائحة كريهة للسماد إذا أُعدّ جيداً.',
          ),
          Phrase(
            'Selbst gezogene Karotten sind krumm, aber köstlich.',
            'الجزر الذي نزرعه بأنفسنا أعوج، لكنه لذيذ.',
          ),
          Phrase(
            'Beim Umgraben vergesse ich jeden Ärger.',
            'أنسى كل ما يغضبني عندما أقلب التربة.',
          ),
          Phrase(
            'Die Stadt hat uns das Gelände vorläufig überlassen.',
            'تركت لنا المدينة الأرض مؤقتاً.',
          ),
          Phrase(
            'Hier wachsen Kräuter aus zwölf Nationen.',
            'تنمو هنا أعشاب من اثني عشر بلداً.',
          ),
          Phrase(
            'Kinder begreifen im Garten, woher das Essen kommt.',
            'يفهم الأطفال في الحديقة من أين يأتي الطعام.',
          ),
          Phrase(
            'Zwischen Hochhäusern summen jetzt wieder Bienen.',
            'عاد النحل يطنّ بين العمارات العالية.',
          ),
          Phrase(
            'Nach dem ersten Frost ernten wir den Grünkohl.',
            'بعد أول صقيع نحصد الكرنب الأخضر.',
          ),
        ],
        questions: [
          Phrase(
            'Was würden Sie auf einem eigenen Beet anbauen?',
            'ماذا تزرع في حوض خاص بك؟',
          ),
          Phrase(
            'Welche Erinnerungen verbinden Sie mit einem Garten?',
            'أي ذكريات لديك مرتبطة بحديقة؟',
          ),
          Phrase(
            'Wie grün ist die Gegend, in der Sie wohnen?',
            'ما مدى خضرة المنطقة التي تسكن فيها؟',
          ),
          Phrase(
            'Warum begeistern sich plötzlich so viele Städter fürs Gärtnern?',
            'لماذا صار كثير من سكّان المدن متحمّسين للبستنة فجأة؟',
          ),
          Phrase(
            'Welche Regeln braucht ein Ort, den viele gemeinsam nutzen?',
            'أي قواعد يحتاجها مكان يستعمله كثيرون معاً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-speed-limit',
    titleGerman: 'Tempolimit auf der Autobahn?',
    title: 'تحديد السرعة على الطريق السريع؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Volker',
            'Freie Bahn! Jetzt zeige ich dir, was der Wagen kann.',
            'الطريق خالٍ! الآن أريك ماذا تستطيع السيارة.',
          ),
          DialogueLine(
            'Imen',
            'Lieber nicht. Bei hundertachtzig bekomme ich Schweißausbrüche.',
            'الأفضل لا. عند سرعة مئة وثمانين أتصبّب عرقاً.',
          ),
          DialogueLine(
            'Volker',
            'Stell dich nicht so an, das ist völlig legal.',
            'لا تبالغي، هذا قانوني تماماً.',
          ),
          DialogueLine(
            'Imen',
            'Legal ja, aber vernünftig? Dein Bremsweg verlängert sich um ein Vielfaches.',
            'قانوني نعم، لكن هل هو معقول؟ تطول مسافة الفرملة أضعافاً.',
          ),
          DialogueLine(
            'Volker',
            'Ich fahre seit dreißig Jahren unfallfrei.',
            'أقود منذ ثلاثين سنة بلا حوادث.',
          ),
          DialogueLine(
            'Imen',
            'Und die anderen? In allen Nachbarländern gilt eine Obergrenze, und niemand fühlt sich dort eingesperrt.',
            'والآخرون؟ في كل البلدان المجاورة يوجد حدّ أقصى، ولا أحد يشعر هناك بأنه مقيّد.',
          ),
          DialogueLine(
            'Volker',
            'Zugegeben, in Frankreich komme ich tatsächlich entspannter an.',
            'أعترف أني أصل في فرنسا أكثر ارتياحاً فعلاً.',
          ),
          DialogueLine(
            'Imen',
            'Na bitte! Und getankt hast du dort vermutlich auch seltener.',
            'أرأيت! وعلى الأرجح ملأت الوقود هناك مرّات أقلّ أيضاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Der Zeitgewinn beträgt lediglich ein paar Minuten.',
            'الوقت الذي نوفّره بضع دقائق فقط.',
          ),
          Phrase(
            'Durch gleichmäßiges Tempo entstehen weniger Staus.',
            'السرعة المنتظمة تقلّل الازدحام.',
          ),
          Phrase(
            'Drängler gehören konsequent bestraft.',
            'من يلتصق بالسيارات أمامه يجب أن يُعاقَب بصرامة.',
          ),
          Phrase(
            'Für viele ist Schnellfahren ein Stück Freiheit.',
            'القيادة السريعة عند كثيرين جزء من الحرية.',
          ),
          Phrase(
            'Rasen ist kein Menschenrecht.',
            'القيادة المتهوّرة ليست حقّاً من حقوق الإنسان.',
          ),
          Phrase(
            'Bei Regen passe ich meine Geschwindigkeit an.',
            'عند المطر أضبط سرعتي.',
          ),
          Phrase(
            'Die Zahl der Verkehrstoten könnte deutlich sinken.',
            'يمكن أن ينخفض عدد قتلى الطرق بوضوح.',
          ),
          Phrase(
            'Vorschriften allein erziehen niemanden zur Rücksicht.',
            'القواعد وحدها لا تعلّم أحداً مراعاة غيره.',
          ),
          Phrase(
            'Mein Führerschein war für einen Monat weg.',
            'سُحبت منّي رخصة القيادة شهراً.',
          ),
          Phrase(
            'Auf Landstraßen passieren die schwersten Unfälle.',
            'أخطر الحوادث تقع على الطرق الريفية.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Verkehrsregeln werden in Ihrem Land oft missachtet?',
            'أي قواعد مرور يتجاهلها الناس كثيراً في بلدك؟',
          ),
          Phrase(
            'Fühlen Sie sich als Beifahrer wohl?',
            'هل ترتاح عندما يقود غيرك وأنت بجانبه؟',
          ),
          Phrase(
            'Was ärgert Sie im Straßenverkehr am meisten?',
            'ما الذي يغضبك أكثر في حركة المرور؟',
          ),
          Phrase(
            'Wann ist ein Verbot sinnvoller als ein Appell?',
            'متى يكون المنع أنفع من النصيحة؟',
          ),
          Phrase(
            'Sollten ältere Autofahrer regelmäßig getestet werden?',
            'هل ينبغي اختبار السائقين الكبار في السنّ بانتظام؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-free-transit',
    titleGerman: 'Busse und Bahnen für alle umsonst',
    title: 'حافلات وقطارات مجانية للجميع',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Moderatorin',
            'Herr Slimani, Sie fordern Busse zum Nulltarif. Wer soll das bezahlen?',
            'سيد سليماني، تطالب بحافلات مجانية. من يدفع ذلك؟',
          ),
          DialogueLine(
            'Herr Slimani',
            'Diejenigen, die davon profitieren: Betriebe, Geschäfte und auch die Autofahrer, die seltener im Stau stehen.',
            'من يستفيدون منها: الشركات والمتاجر، وأيضاً السائقون الذين يقلّ انتظارهم في الازدحام.',
          ),
          DialogueLine(
            'Moderatorin',
            'Kritiker sagen, die Fahrzeuge seien schon jetzt überfüllt.',
            'يقول المنتقدون إن المركبات مزدحمة منذ الآن.',
          ),
          DialogueLine(
            'Herr Slimani',
            'Damit haben sie recht. Erst müssen mehr Busse her, dann darf der Preis fallen.',
            'هم على حق. يجب توفير حافلات أكثر أوّلاً، ثم ينخفض السعر.',
          ),
          DialogueLine(
            'Moderatorin',
            'Und was hat jemand davon, bei dem nur zweimal täglich einer hält?',
            'وماذا يستفيد من لا تقف عنده إلا حافلتان في اليوم؟',
          ),
          DialogueLine(
            'Herr Slimani',
            'Für die Dörfer brauchen wir Rufbusse, die man per App oder Telefon bestellt.',
            'للقرى نحتاج إلى حافلات تُطلب بالتطبيق أو الهاتف.',
          ),
          DialogueLine(
            'Moderatorin',
            'Wäre eine günstige Monatskarte nicht der realistischere Weg?',
            'ألا تكون بطاقة شهرية رخيصة طريقاً أكثر واقعية؟',
          ),
          DialogueLine(
            'Herr Slimani',
            'Als ersten Schritt akzeptiere ich das. Für Kinder sollte die Fahrt aber sofort frei sein.',
            'أقبل ذلك كخطوة أولى. لكن ينبغي أن تكون الرحلة مجانية للأطفال فوراً.',
          ),
        ],
        phrases: [
          Phrase(
            'Im Berufsverkehr steht man dicht an dicht.',
            'في وقت الذروة يقف الناس متلاصقين.',
          ),
          Phrase(
            'Pünktlichkeit ist mir wichtiger als ein niedriger Preis.',
            'الدقّة في المواعيد أهمّ عندي من السعر المنخفض.',
          ),
          Phrase(
            'Der Anschluss wartet grundsätzlich nicht.',
            'وسيلة النقل التالية لا تنتظر أبداً.',
          ),
          Phrase(
            'Fahrkartenautomaten sind für Touristen ein Rätsel.',
            'آلات التذاكر لغز عند السيّاح.',
          ),
          Phrase(
            'Wer schwarzfährt, zahlt sechzig Euro Strafe.',
            'من يركب بلا تذكرة يدفع غرامة ستين يورو.',
          ),
          Phrase(
            'Seit der Umstellung nutze ich mein Auto kaum noch.',
            'منذ تغيير النظام لا أكاد أستعمل سيارتي.',
          ),
          Phrase(
            'Luxemburg hat es vorgemacht.',
            'لوكسمبورغ أعطت المثال قبل غيرها.',
          ),
          Phrase(
            'Nachts fühle ich mich an der Haltestelle unsicher.',
            'لا أشعر بالأمان ليلاً في محطة الحافلة.',
          ),
          Phrase(
            'Es fehlen vor allem Fahrerinnen und Fahrer.',
            'الناقص قبل كل شيء هم السائقون والسائقات.',
          ),
          Phrase(
            'Mobilität bedeutet Teilhabe am gesellschaftlichen Leben.',
            'التنقّل يعني المشاركة في حياة المجتمع.',
          ),
        ],
        questions: [
          Phrase(
            'Wie zufrieden sind Sie mit Bus und Bahn an Ihrem Wohnort?',
            'ما مدى رضاك عن الحافلات والقطارات حيث تسكن؟',
          ),
          Phrase(
            'Was müsste passieren, damit mehr Leute das Auto stehen lassen?',
            'ماذا يجب أن يحدث حتى يترك ناس أكثر سياراتهم؟',
          ),
          Phrase(
            'Was erleben Sie unterwegs in öffentlichen Verkehrsmitteln?',
            'ماذا يحدث لك في وسائل النقل العام؟',
          ),
          Phrase(
            'Welche Leistungen sollten in einer Stadt kostenlos sein?',
            'أي خدمات ينبغي أن تكون مجانية في المدينة؟',
          ),
          Phrase(
            'Wie bewegen sich ältere Menschen in Ihrer Gegend fort?',
            'كيف يتنقّل كبار السنّ في منطقتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-insects',
    titleGerman: 'Warum wir Insekten brauchen',
    title: 'لماذا نحتاج إلى الحشرات',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Quirin',
            'Bleiben Sie ganz ruhig, die Biene interessiert sich nur für Ihr Parfüm.',
            'ابقي هادئة تماماً، النحلة لا يهمّها إلا عطرك.',
          ),
          DialogueLine(
            'Leyla',
            'Leicht gesagt! Mich hat als Kind eine Wespe in den Hals gestochen.',
            'الكلام سهل! لسعني دبور في رقبتي وأنا طفلة.',
          ),
          DialogueLine(
            'Quirin',
            'Das prägt natürlich. Dennoch: Ohne sie gäbe es kaum Äpfel, Kirschen oder Kürbisse.',
            'هذا يترك أثراً طبعاً. ومع ذلك: من دونها لما وُجد تفّاح أو كرز أو يقطين تقريباً.',
          ),
          DialogueLine('Leyla', 'Auch keinen Kaffee?', 'ولا قهوة أيضاً؟'),
          DialogueLine(
            'Quirin',
            'Deutlich weniger. Und der Bestand ist hier in dreißig Jahren um drei Viertel geschrumpft.',
            'أقلّ بكثير. وانخفض عددها هنا في ثلاثين سنة بثلاثة أرباع.',
          ),
          DialogueLine(
            'Leyla',
            'Deshalb war die Windschutzscheibe meines Vaters früher immer so verklebt!',
            'لهذا كان زجاج سيارة أبي الأمامي متّسخاً دائماً في الماضي!',
          ),
          DialogueLine(
            'Quirin',
            'Genau, daran erinnern sich viele. Heute kommt man sauber in Italien an.',
            'بالضبط، كثيرون يتذكّرون ذلك. اليوم نصل إلى إيطاليا بزجاج نظيف.',
          ),
          DialogueLine(
            'Leyla',
            'Was kann ich denn auf meinem winzigen Balkon ausrichten?',
            'وماذا أستطيع أن أفعل في شرفتي الصغيرة جداً؟',
          ),
        ],
        phrases: [
          Phrase(
            'Heimische Wildblumen locken Schmetterlinge an.',
            'الأزهار البرّية المحلية تجذب الفراشات.',
          ),
          Phrase(
            'Lassen Sie eine Ecke im Garten einfach verwildern.',
            'اتركوا زاوية في الحديقة تنمو كما تشاء.',
          ),
          Phrase(
            'Steingärten bieten keinerlei Nahrung.',
            'الحدائق الحجرية لا تقدّم أي غذاء.',
          ),
          Phrase(
            'Helle Straßenlampen bringen Nachtfalter vom Weg ab.',
            'مصابيح الشوارع القوية تضلّل فراشات الليل.',
          ),
          Phrase(
            'Ein Ameisenstaat ist perfekt organisiert.',
            'مجتمع النمل منظّم على نحو مثالي.',
          ),
          Phrase(
            'Mücken dienen Fledermäusen als Futter.',
            'البعوض غذاء للخفافيش.',
          ),
          Phrase(
            'Der Landwirt verzichtet auf Spritzmittel am Feldrand.',
            'يستغني المزارع عن المبيدات على أطراف الحقل.',
          ),
          Phrase(
            'Spinnen fange ich mit einem Glas und trage sie hinaus.',
            'أمسك العناكب بكأس وأخرجها.',
          ),
          Phrase(
            'In manchen Ländern stehen Heuschrecken auf der Speisekarte.',
            'في بعض البلدان يوجد الجراد في قائمة الطعام.',
          ),
          Phrase(
            'Alles in der Natur hängt miteinander zusammen.',
            'كل شيء في الطبيعة مترابط.',
          ),
        ],
        questions: [
          Phrase(
            'Vor welchen Tieren ekeln oder fürchten Sie sich?',
            'أي حيوانات تثير قرفك أو خوفك؟',
          ),
          Phrase(
            'Wie hat sich die Natur an Ihrem Heimatort verändert?',
            'كيف تغيّرت الطبيعة في مكان نشأتك؟',
          ),
          Phrase(
            'Würden Sie Insekten essen, wenn sie gut zubereitet sind?',
            'هل تأكل الحشرات إذا أُعدّت جيداً؟',
          ),
          Phrase(
            'Welche Tierart sollte unbedingt geschützt werden?',
            'أي نوع من الحيوانات تجب حمايته حتماً؟',
          ),
          Phrase(
            'Was haben Sie zuletzt in der Natur beobachtet?',
            'ماذا لاحظت في الطبيعة آخر مرّة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-meat-tax',
    titleGerman: 'Soll Fleisch teurer werden?',
    title: 'هل ينبغي أن يغلى اللحم؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Metzger Haas',
            'Eine Fleischsteuer? Damit treibt man uns kleine Betriebe in den Ruin!',
            'ضريبة على اللحم؟ هذا يدفعنا نحن المحلات الصغيرة إلى الإفلاس!',
          ),
          DialogueLine(
            'Selma',
            'Im Gegenteil, Ihnen könnte sie sogar nützen. Leiden würden die Billiganbieter.',
            'بالعكس، قد تفيدك أنت. من سيتضرّر هم باعة اللحم الرخيص.',
          ),
          DialogueLine(
            'Metzger Haas',
            'Wie meinen Sie das? Teurer ist teurer.',
            'كيف تقصدين ذلك؟ الأغلى أغلى.',
          ),
          DialogueLine(
            'Selma',
            'Wenn das Kilo überall mehr kostet, zählt wieder die Qualität. Und die gibt es bei Ihnen.',
            'إذا صار الكيلو أغلى في كل مكان، عادت الجودة هي المهمّة. وهي موجودة عندك.',
          ),
          DialogueLine(
            'Metzger Haas',
            'Aber eine Familie mit wenig Geld kann sich dann den Sonntagsbraten nicht mehr leisten.',
            'لكن عائلة قليلة المال لن تقدر عندها على لحم يوم الأحد.',
          ),
          DialogueLine(
            'Selma',
            'Das müsste man ausgleichen, etwa indem Obst und Gemüse steuerfrei werden.',
            'يجب تعويض ذلك، مثلاً بإلغاء الضريبة على الفواكه والخضار.',
          ),
          DialogueLine(
            'Metzger Haas',
            'Darüber ließe sich reden. Meine Oma aß ohnehin nur sonntags welches.',
            'يمكن الحديث في ذلك. جدّتي كانت على كل حال لا تأكله إلا يوم الأحد.',
          ),
          DialogueLine(
            'Selma',
            'Meine auch! Geben Sie mir bitte zwei Scheiben, dafür richtig gute.',
            'وجدّتي أيضاً! أعطني من فضلك شريحتين، لكن من أجود نوع.',
          ),
        ],
        phrases: [
          Phrase(
            'In den Ställen herrschen teils unwürdige Zustände.',
            'في بعض الحظائر أوضاع لا تليق.',
          ),
          Phrase(
            'Ich möchte wissen, wie das Tier gelebt hat.',
            'أريد أن أعرف كيف عاش الحيوان.',
          ),
          Phrase(
            'Für ein Kilo Rind braucht man enorm viel Futter.',
            'يحتاج كيلو لحم البقر إلى علف كثير جداً.',
          ),
          Phrase(
            'Der Staat soll sich aus meinem Kühlschrank heraushalten.',
            'على الدولة ألا تتدخّل في ثلاجتي.',
          ),
          Phrase(
            'Pflanzliche Burger schmecken inzwischen verblüffend echt.',
            'صار طعم البرغر النباتي قريباً من الحقيقي على نحو مدهش.',
          ),
          Phrase(
            'Traditionelle Gerichte gehören zu unserer Identität.',
            'الأطباق التقليدية جزء من هويتنا.',
          ),
          Phrase(
            'Wir verarbeiten vom Tier möglichst alles.',
            'نستعمل كل أجزاء الحيوان قدر الإمكان.',
          ),
          Phrase(
            'In unserer Kantine ist der Montag fleischfrei.',
            'يوم الاثنين بلا لحم في مطعم شركتنا.',
          ),
          Phrase('Verbote erzeugen bloß Trotz.', 'المنع لا يولّد إلا العناد.'),
          Phrase(
            'Lieber selten und gut als täglich und billig.',
            'قليل وجيد أفضل من كل يوم ورخيص.',
          ),
        ],
        questions: [
          Phrase(
            'Wie oft kommt bei Ihnen Fleisch auf den Tisch?',
            'كم مرّة تأكلون اللحم في بيتكم؟',
          ),
          Phrase(
            'Welches Gericht würden Sie einem deutschen Gast servieren?',
            'أي طبق تقدّمه لضيف ألماني؟',
          ),
          Phrase(
            'Darf der Staat unser Essverhalten beeinflussen?',
            'هل يحقّ للدولة أن تؤثّر في طريقة أكلنا؟',
          ),
          Phrase(
            'Wie hat sich Ihre Ernährung im Laufe der Jahre verändert?',
            'كيف تغيّر غذاؤك مع مرور السنين؟',
          ),
          Phrase(
            'Bei welchen Lebensmitteln achten Sie besonders auf Qualität?',
            'في أي أطعمة تنتبه خاصة إلى الجودة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-zoo',
    titleGerman: 'Tiere im Zoo: ja oder nein?',
    title: 'الحيوانات في حديقة الحيوان: نعم أم لا؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Kunigunde',
            'Sie schauen so finster. Gefällt Ihnen unser Löwe nicht?',
            'تبدو عابساً. ألا يعجبك أسدنا؟',
          ),
          DialogueLine(
            'Fares',
            'Doch, gerade deshalb. Er läuft seit zehn Minuten dieselben acht Schritte hin und her.',
            'بلى، ولهذا السبب بالذات. منذ عشر دقائق يمشي الخطوات الثماني نفسها ذهاباً وإياباً.',
          ),
          DialogueLine(
            'Kunigunde',
            'Das beschäftigt uns auch. Nächstes Jahr bekommt er ein viermal so großes Gelände.',
            'هذا يشغلنا أيضاً. في السنة القادمة يحصل على مساحة أكبر بأربع مرّات.',
          ),
          DialogueLine(
            'Fares',
            'Aber er wird die Savanne nie sehen. Wozu halten wir ihn überhaupt?',
            'لكنه لن يرى السهول الأفريقية أبداً. لماذا نحتجزه أصلاً؟',
          ),
          DialogueLine(
            'Kunigunde',
            'Manche Arten gäbe es ohne Zoos gar nicht mehr. Wir züchten sie und wildern sie wieder aus.',
            'بعض الأنواع لما بقيت من دون حدائق الحيوان. نحن نربّيها ثم نعيدها إلى الطبيعة.',
          ),
          DialogueLine(
            'Fares',
            'Das gilt doch höchstens für einen Bruchteil der Tiere hier.',
            'لكن هذا يصحّ على جزء صغير فقط من الحيوانات هنا.',
          ),
          DialogueLine(
            'Kunigunde',
            'Stimmt. Dafür sehen Kinder hier zum ersten Mal, was sie schützen sollen.',
            'صحيح. لكن الأطفال يرون هنا لأول مرّة ما عليهم أن يحموه.',
          ),
          DialogueLine(
            'Fares',
            'Dann verzichten Sie wenigstens auf Eisbären. Die gehören nicht nach Sachsen.',
            'إذن استغنوا على الأقل عن الدببة القطبية. مكانها ليس في ساكسونيا.',
          ),
        ],
        phrases: [
          Phrase(
            'Tiere sind nicht zu unserer Unterhaltung da.',
            'لم توجد الحيوانات لتسليتنا.',
          ),
          Phrase(
            'Das Jungtier wurde von Hand aufgezogen.',
            'رُبّي الصغير باليد.',
          ),
          Phrase(
            'In freier Wildbahn würden sie nicht so alt.',
            'في البرّية لما عاشت حتى هذا العمر.',
          ),
          Phrase(
            'Affen langweilen sich ohne Beschäftigung.',
            'تملّ القرود بلا شيء تفعله.',
          ),
          Phrase(
            'Bitte klopfen Sie nicht an die Scheibe.',
            'لا تطرقوا على الزجاج من فضلكم.',
          ),
          Phrase(
            'Ein Dokumentarfilm zeigt mehr als jeder Käfig.',
            'فيلم وثائقي يُظهر أكثر من أي قفص.',
          ),
          Phrase(
            'Unsere Tierärztin untersucht die Herde wöchentlich.',
            'تفحص طبيبتنا البيطرية القطيع كل أسبوع.',
          ),
          Phrase(
            'Der Eintritt finanziert auch Projekte in Afrika.',
            'يموّل ثمن الدخول أيضاً مشاريع في أفريقيا.',
          ),
          Phrase(
            'Die Gitter sind durch Wassergräben ersetzt worden.',
            'عُوّضت القضبان بخنادق ماء.',
          ),
          Phrase(
            'Ich könnte stundenlang den Elefanten zusehen.',
            'أستطيع أن أشاهد الفيلة ساعات.',
          ),
        ],
        questions: [
          Phrase(
            'Waren Sie als Kind gern im Zoo?',
            'هل كنت تحبّ حديقة الحيوان وأنت طفل؟',
          ),
          Phrase(
            'Welche Rechte sollten Tiere haben?',
            'أي حقوق ينبغي أن تكون للحيوانات؟',
          ),
          Phrase(
            'Unter welchen Bedingungen finden Sie Tierhaltung vertretbar?',
            'بأي شروط تقبل تربية الحيوانات؟',
          ),
          Phrase(
            'Was halten Sie von Tieren im Zirkus?',
            'ما رأيك في الحيوانات في السيرك؟',
          ),
          Phrase(
            'Wie bringt man Kindern Respekt vor Tieren bei?',
            'كيف نعلّم الأطفال احترام الحيوانات؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-prevention',
    titleGerman: 'Vorsorge statt Nachsorge',
    title: 'الوقاية خير من العلاج',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Dr. Falkenberg',
            'Ihre letzte Vorsorgeuntersuchung liegt sieben Jahre zurück, Herr Jaziri.',
            'مرّت سبع سنوات على آخر فحص وقائي لك يا سيد جزيري.',
          ),
          DialogueLine(
            'Herr Jaziri',
            'Mir fehlt ja nichts. Und ehrlich gesagt habe ich Angst vor dem Ergebnis.',
            'لا أشكو من شيء. وبصراحة أخاف من النتيجة.',
          ),
          DialogueLine(
            'Dr. Falkenberg',
            'Das geht vielen so. Aber je eher man etwas entdeckt, desto harmloser ist die Behandlung.',
            'هذا حال كثيرين. لكن كلما اكتُشف الشيء مبكراً كان العلاج أخفّ.',
          ),
          DialogueLine(
            'Herr Jaziri',
            'Was genau würden Sie denn überprüfen?',
            'وماذا تفحصين بالضبط؟',
          ),
          DialogueLine(
            'Dr. Falkenberg',
            'Blutdruck, Blutzucker, Haut und Herz. In einer Dreiviertelstunde sind wir fertig.',
            'ضغط الدم والسكّر والجلد والقلب. ننتهي في ثلاثة أرباع الساعة.',
          ),
          DialogueLine(
            'Herr Jaziri',
            'Und wer kommt dafür auf?',
            'ومن يدفع تكاليف ذلك؟',
          ),
          DialogueLine(
            'Dr. Falkenberg',
            'Ihre Krankenkasse, vollständig. Manche belohnen einen sogar mit einem Bonus.',
            'صندوق التأمين الصحي، بالكامل. بل إن بعضها يكافئك بمبلغ.',
          ),
          DialogueLine(
            'Herr Jaziri',
            'Dann habe ich wohl keine Ausrede mehr. Tragen Sie mich bitte ein.',
            'إذن لم يعد لي عذر على ما يبدو. سجّليني من فضلك.',
          ),
        ],
        phrases: [
          Phrase(
            'Männer gehen im Schnitt seltener zum Arzt.',
            'يذهب الرجال إلى الطبيب أقلّ في المتوسّط.',
          ),
          Phrase(
            'Mein Hautarzt hat einen auffälligen Fleck entfernt.',
            'أزال طبيب الجلد بقعة مشبوهة.',
          ),
          Phrase(
            'Ich möchte über sämtliche Risiken aufgeklärt werden.',
            'أريد أن تُشرح لي كل المخاطر.',
          ),
          Phrase(
            'Treppen statt Aufzug sind der billigste Sport.',
            'الدرج بدل المصعد أرخص رياضة.',
          ),
          Phrase(
            'Bei uns in der Familie liegt Diabetes.',
            'مرض السكّر موجود في عائلتنا.',
          ),
          Phrase(
            'Zu viel Kontrolle kann auch verunsichern.',
            'كثرة الفحوص قد تقلق الإنسان أيضاً.',
          ),
          Phrase(
            'Den Befund erhalten Sie in etwa einer Woche.',
            'تحصل على نتيجة الفحص بعد أسبوع تقريباً.',
          ),
          Phrase(
            'Kommen Sie bitte nüchtern zur Blutabnahme.',
            'تعال من فضلك على معدة فارغة لسحب الدم.',
          ),
          Phrase(
            'Er hat sein Leben daraufhin komplett umgekrempelt.',
            'غيّر حياته بعد ذلك كلّياً.',
          ),
          Phrase(
            'Ein gutes Gewissen ist die beste Medizin.',
            'راحة الضمير أفضل دواء.',
          ),
        ],
        questions: [
          Phrase(
            'Was tun Sie, um gesund zu bleiben?',
            'ماذا تفعل لتبقى بصحّة جيدة؟',
          ),
          Phrase(
            'Weshalb schieben viele Menschen den Arztbesuch auf?',
            'لماذا يؤجّل كثير من الناس زيارة الطبيب؟',
          ),
          Phrase(
            'Sollte man für einen gesunden Lebensstil belohnt werden?',
            'هل ينبغي مكافأة من يعيش حياة صحّية؟',
          ),
          Phrase(
            'Wie ist die Gesundheitsversorgung in Ihrer Heimat organisiert?',
            'كيف نُظّمت الرعاية الصحّية في بلدك؟',
          ),
          Phrase(
            'Möchten Sie wissen, welche Krankheiten Sie später bekommen könnten?',
            'هل تريد أن تعرف أي أمراض قد تصيبك لاحقاً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-online-doctor',
    titleGerman: 'Sprechstunde per Video',
    title: 'استشارة طبية بالفيديو',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Dr. Petri',
            'Guten Morgen, Frau Belhadj. Sehen und hören Sie mich gut?',
            'صباح الخير سيدة بلحاج. هل ترينني وتسمعينني جيداً؟',
          ),
          DialogueLine(
            'Frau Belhadj',
            'Ja, einwandfrei. Ich habe seit vorgestern einen juckenden Ausschlag am Unterarm.',
            'نعم، بلا مشكلة. لديّ منذ أول أمس طفح يحكّني على ساعدي.',
          ),
          DialogueLine(
            'Dr. Petri',
            'Halten Sie den Arm bitte näher an die Kamera. Haben Sie ein neues Waschmittel benutzt?',
            'قرّبي ذراعك من الكاميرا من فضلك. هل استعملت مسحوق غسيل جديداً؟',
          ),
          DialogueLine(
            'Frau Belhadj',
            'Das nicht, aber ich war am Sonntag wandern und habe Pflanzen gesammelt.',
            'لا، لكني كنت يوم الأحد في نزهة جبلية وجمعت نباتات.',
          ),
          DialogueLine(
            'Dr. Petri',
            'Dann handelt es sich höchstwahrscheinlich um eine Kontaktallergie.',
            'إذن الأرجح جداً أنها حساسية من اللمس.',
          ),
          DialogueLine(
            'Frau Belhadj',
            'Reicht eine Salbe, oder muss ich doch in die Praxis kommen?',
            'هل يكفي مرهم، أم عليّ أن آتي إلى العيادة رغم ذلك؟',
          ),
          DialogueLine(
            'Dr. Petri',
            'Die Salbe genügt vorerst. Das Rezept schicke ich Ihnen elektronisch.',
            'يكفي المرهم في الوقت الحالي. وأرسل إليك الوصفة إلكترونياً.',
          ),
          DialogueLine(
            'Frau Belhadj',
            'Wunderbar, das hat mir zwei Stunden im Wartezimmer erspart.',
            'رائع، وفّر عليّ ذلك ساعتين في غرفة الانتظار.',
          ),
        ],
        phrases: [
          Phrase(
            'Sollte Fieber hinzukommen, melden Sie sich umgehend.',
            'إذا ظهرت حرارة أيضاً فاتّصلوا فوراً.',
          ),
          Phrase(
            'Abtasten kann ich Sie aus der Ferne leider nicht.',
            'لا أستطيع للأسف أن أفحصك باللمس عن بُعد.',
          ),
          Phrase(
            'Auf dem Land ist der nächste Facharzt weit weg.',
            'في الريف يكون أقرب طبيب مختصّ بعيداً.',
          ),
          Phrase(
            'Die Verbindung ist mittendrin abgebrochen.',
            'انقطع الاتصال في المنتصف.',
          ),
          Phrase(
            'Meine Oma kommt damit erstaunlich gut zurecht.',
            'تتعامل جدّتي مع ذلك جيداً على نحو مدهش.',
          ),
          Phrase(
            'Beim ersten Kontakt ziehe ich ein persönliches Gespräch vor.',
            'في أول لقاء أفضّل حديثاً مباشراً.',
          ),
          Phrase(
            'Sie sollten Ihre Beschwerden vorher aufschreiben.',
            'ينبغي أن تكتبي شكواك قبل ذلك.',
          ),
          Phrase(
            'Fotos in guter Qualität erleichtern die Diagnose.',
            'الصور الجيدة تسهّل التشخيص.',
          ),
          Phrase(
            'Selbstdiagnosen im Internet führen oft in die Irre.',
            'التشخيص الذاتي على الإنترنت كثيراً ما يضلّل.',
          ),
          Phrase(
            'Ansteckende Patienten bleiben so der Praxis fern.',
            'هكذا يبقى المرضى المُعدون بعيدين عن العيادة.',
          ),
        ],
        questions: [
          Phrase(
            'Bei welchen Beschwerden würden Sie einen Arzt per Video fragen?',
            'في أي شكوى تسأل طبيباً بالفيديو؟',
          ),
          Phrase(
            'Suchen Sie im Internet nach Symptomen, wenn Sie krank sind?',
            'هل تبحث عن الأعراض على الإنترنت عندما تمرض؟',
          ),
          Phrase(
            'Was geht bei einer Behandlung auf Distanz verloren?',
            'ماذا يضيع في العلاج عن بُعد؟',
          ),
          Phrase(
            'Wie lange wartet man in Ihrem Land auf einen Termin beim Facharzt?',
            'كم ينتظر الناس في بلدك موعداً عند طبيب مختصّ؟',
          ),
          Phrase(
            'Welche Eigenschaften schätzen Sie an einem guten Arzt?',
            'أي صفات تقدّرها في الطبيب الجيد؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-alternative-medicine',
    titleGerman: 'Hilft Homöopathie?',
    title: 'هل تنفع المعالجة المثلية؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Philine',
            'Nimm fünf von diesen Kügelchen, dann bist du morgen wieder gesund.',
            'خذ خمساً من هذه الحبيبات، وستشفى غداً.',
          ),
          DialogueLine(
            'Marouane',
            'Danke, aber darin ist doch praktisch nur Zucker.',
            'شكراً، لكن ليس فيها عملياً إلا السكّر.',
          ),
          DialogueLine(
            'Philine',
            'Meiner Schwester haben sie gegen die Migräne geholfen.',
            'ساعدت أختي ضدّ الصداع النصفي.',
          ),
          DialogueLine(
            'Marouane',
            'Das bestreite ich nicht. Schon der Glaube an ein Mittel kann Schmerzen lindern.',
            'لا أنكر ذلك. مجرّد الإيمان بالدواء قد يخفّف الألم.',
          ),
          DialogueLine(
            'Philine',
            'Na also! Wenn es wirkt, ist der Grund doch zweitrangig.',
            'أرأيت! إذا نفع فالسبب ليس مهمّاً جداً.',
          ),
          DialogueLine(
            'Marouane',
            'Bei einer Erkältung vielleicht. Bei einer Lungenentzündung verliert man damit wertvolle Zeit.',
            'في الزكام ربّما. أمّا في التهاب الرئة فتضيع بها وقتاً ثميناً.',
          ),
          DialogueLine(
            'Philine',
            'Dann würde ich natürlich auch zum Arzt gehen. Ich bin ja nicht lebensmüde.',
            'عندها أذهب طبعاً إلى الطبيب أيضاً. لست مجنونة.',
          ),
          DialogueLine(
            'Marouane',
            'Darauf können wir uns einigen. Und jetzt hätte ich gern deinen Ingwertee.',
            'يمكننا أن نتّفق على ذلك. والآن أودّ شاي الزنجبيل الذي تعدّينه.',
          ),
        ],
        phrases: [
          Phrase(
            'Pflanzliche Mittel haben ebenfalls Nebenwirkungen.',
            'للأدوية النباتية آثار جانبية أيضاً.',
          ),
          Phrase(
            'Der Heilpraktiker nimmt sich eine ganze Stunde Zeit.',
            'المعالج الطبيعي يخصّص ساعة كاملة.',
          ),
          Phrase(
            'Eine Studie mit tausend Teilnehmern fand keinen Unterschied.',
            'لم تجد دراسة على ألف مشارك أي فرق.',
          ),
          Phrase(
            'Akupunktur hat meine Rückenschmerzen spürbar verringert.',
            'خفّف الوخز بالإبر آلام ظهري بوضوح.',
          ),
          Phrase(
            'Großmutters Hausmittel sind nicht zu unterschätzen.',
            'لا ينبغي التقليل من وصفات الجدّة المنزلية.',
          ),
          Phrase(
            'Mit der Verzweiflung Kranker wird viel Geld verdient.',
            'يُكسب مال كثير من يأس المرضى.',
          ),
          Phrase(
            'Besprechen Sie das unbedingt mit Ihrem behandelnden Arzt.',
            'تحدّث في ذلك حتماً مع طبيبك المعالج.',
          ),
          Phrase(
            'Körper und Seele lassen sich nicht trennen.',
            'لا يمكن الفصل بين الجسد والنفس.',
          ),
          Phrase(
            'Beweise zählen für mich mehr als Einzelfälle.',
            'البراهين أهمّ عندي من الحالات الفردية.',
          ),
          Phrase(
            'Schaden kann es jedenfalls nicht.',
            'على كل حال لا يمكن أن يضرّ.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Hausmittel verwendet man in Ihrer Familie?',
            'أي وصفات منزلية تستعملها عائلتك؟',
          ),
          Phrase(
            'Wem glauben Sie in Gesundheitsfragen am ehesten?',
            'من تصدّق أكثر في أمور الصحّة؟',
          ),
          Phrase(
            'Sollten Krankenkassen für umstrittene Methoden bezahlen?',
            'هل ينبغي أن تدفع صناديق التأمين ثمن طرق مختلف عليها؟',
          ),
          Phrase(
            'Wie wichtig ist das Gespräch beim Arzt für die Heilung?',
            'ما أهمّية الحديث مع الطبيب في الشفاء؟',
          ),
          Phrase(
            'Was hilft Ihnen, wenn Sie nicht einschlafen können?',
            'ماذا يساعدك عندما لا تستطيع أن تنام؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-sugar-tax',
    titleGerman: 'Zu viel Zucker im Regal',
    title: 'سكّر كثير على الرفوف',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Janne',
            'Leg die Limo ruhig in den Wagen, Geburtstag ist nur einmal im Jahr.',
            'ضع المشروب الغازي في العربة بلا تردّد، فعيد الميلاد مرّة في السنة.',
          ),
          DialogueLine(
            'Tarek',
            'Hast du mal aufs Etikett geschaut? Da stecken zweiunddreißig Stück Würfelzucker drin.',
            'هل نظرت إلى الملصق؟ فيها اثنان وثلاثون مكعّب سكّر.',
          ),
          DialogueLine(
            'Janne',
            'Zweiunddreißig? In einer einzigen Flasche?',
            'اثنان وثلاثون؟ في قارورة واحدة؟',
          ),
          DialogueLine(
            'Tarek',
            'Ja. In Großbritannien mussten die Hersteller umdenken, seit es dort eine Abgabe gibt.',
            'نعم. في بريطانيا اضطرّ المنتجون إلى تغيير تفكيرهم منذ وُجدت هناك ضريبة.',
          ),
          DialogueLine(
            'Janne',
            'Und die Kinder dort? Trinken die jetzt etwa Wasser?',
            'والأطفال هناك؟ هل يشربون الآن الماء؟',
          ),
          DialogueLine(
            'Tarek',
            'Nein, aber in der Limonade ist deutlich weniger Zucker, und kaum einer hat es gemerkt.',
            'لا، لكن السكّر في المشروبات أقلّ بكثير، ولم يكد أحد ينتبه.',
          ),
          DialogueLine(
            'Janne',
            'Dann mischen wir Apfelsaft mit Sprudel. Aber der Schokokuchen bleibt!',
            'إذن نخلط عصير التفّاح بالماء الغازي. لكن كعكة الشوكولاتة تبقى!',
          ),
          DialogueLine(
            'Tarek',
            'Selbstverständlich. Ein Fest ohne Kuchen wäre ja unmenschlich.',
            'طبعاً. حفلة بلا كعكة شيء لا يُحتمل.',
          ),
        ],
        phrases: [
          Phrase(
            'Selbst in Wurst versteckt sich Süßes.',
            'حتى في النقانق يختبئ شيء من السكّر.',
          ),
          Phrase(
            'Kinderwerbung für Süßigkeiten gehört verboten.',
            'ينبغي منع إعلانات الحلويات الموجّهة إلى الأطفال.',
          ),
          Phrase(
            'Unser Zahnarzt schlägt längst Alarm.',
            'طبيب أسناننا يدقّ ناقوس الخطر منذ زمن.',
          ),
          Phrase(
            'Mein Geschmack hat sich innerhalb weniger Wochen umgestellt.',
            'تعوّد ذوقي على التغيير في بضعة أسابيع.',
          ),
          Phrase(
            'Freiwillige Zusagen der Industrie haben wenig gebracht.',
            'الوعود الطوعية من الصناعة لم تأتِ بالكثير.',
          ),
          Phrase(
            'Eine Ampel auf der Packung wäre leicht verständlich.',
            'إشارة بألوان المرور على العلبة تكون سهلة الفهم.',
          ),
          Phrase(
            'Naschen gehört zum Leben dazu.',
            'أكل الحلويات جزء من الحياة.',
          ),
          Phrase(
            'Übergewicht hat nicht nur mit Disziplin zu tun.',
            'السمنة لا تتعلّق بالانضباط فقط.',
          ),
          Phrase(
            'Obst wird in Schulen gratis verteilt.',
            'تُوزَّع الفواكه مجاناً في المدارس.',
          ),
          Phrase(
            'Statt Bonbons bekommen die Gäste kleine Pflanzen.',
            'بدل الحلوى يحصل الضيوف على نباتات صغيرة.',
          ),
        ],
        questions: [
          Phrase(
            'Auf welche Süßigkeit könnten Sie nur schwer verzichten?',
            'أي حلوى يصعب عليك أن تستغني عنها؟',
          ),
          Phrase(
            'Lesen Sie beim Einkaufen die Zutatenliste?',
            'هل تقرأ قائمة المكوّنات عند الشراء؟',
          ),
          Phrase(
            'Wer ist schuld, wenn Kinder zu viel Süßes essen?',
            'من المسؤول عندما يأكل الأطفال حلويات كثيرة؟',
          ),
          Phrase(
            'Ändern höhere Preise wirklich unsere Gewohnheiten?',
            'هل تغيّر الأسعار المرتفعة عاداتنا فعلاً؟',
          ),
          Phrase(
            'Welche Rolle spielt Süßes bei Festen in Ihrer Kultur?',
            'ما دور الحلويات في أعياد ثقافتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-organ-donation',
    titleGerman: 'Der Ausweis im Portemonnaie',
    title: 'البطاقة في المحفظة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Irmtraud',
            'Was ist das für eine orangefarbene Karte zwischen deinen Geldscheinen?',
            'ما هذه البطاقة البرتقالية بين أوراقك النقدية؟',
          ),
          DialogueLine(
            'Hatem',
            'Mein Organspendeausweis. Ich trage ihn seit dem Unfall meines Cousins bei mir.',
            'بطاقة التبرّع بأعضائي. أحملها معي منذ حادث ابن عمّي.',
          ),
          DialogueLine(
            'Irmtraud',
            'Darf ich fragen, was damals passiert ist?',
            'هل لي أن أسأل ماذا حدث آنذاك؟',
          ),
          DialogueLine(
            'Hatem',
            'Er brauchte eine neue Niere. Vier Jahre hat er gewartet, dann kam nachts der Anruf.',
            'كان يحتاج إلى كلية جديدة. انتظر أربع سنوات، ثم جاء الاتصال ليلاً.',
          ),
          DialogueLine(
            'Irmtraud',
            'Mir ist der Gedanke irgendwie unheimlich. Ich schiebe ihn immer weg.',
            'الفكرة تخيفني نوعاً ما. أنا أبعدها عنّي دائماً.',
          ),
          DialogueLine(
            'Hatem',
            'Das ist verständlich. Man darf übrigens auch „Nein“ ankreuzen.',
            'هذا مفهوم. وبالمناسبة يجوز أن تضعي علامة على «لا» أيضاً.',
          ),
          DialogueLine(
            'Irmtraud',
            'Und was habe ich dann davon?',
            'وماذا أستفيد عندها؟',
          ),
          DialogueLine(
            'Hatem',
            'Deine Familie muss nicht im schlimmsten Moment raten, was du gewollt hättest.',
            'لا تضطرّ عائلتك في أصعب لحظة إلى أن تخمّن ماذا كنت تريدين.',
          ),
        ],
        phrases: [
          Phrase(
            'Auf der Warteliste stehen Tausende.',
            'آلاف الناس على قائمة الانتظار.',
          ),
          Phrase(
            'In manchen Ländern gilt jeder als Spender, der nicht widerspricht.',
            'في بعض البلدان يُعتبر متبرّعاً كل من لا يعترض.',
          ),
          Phrase(
            'Darüber muss jeder in Ruhe für sich entscheiden.',
            'على كل واحد أن يقرّر ذلك بنفسه وبهدوء.',
          ),
          Phrase(
            'Zwei Ärzte müssen unabhängig voneinander den Tod feststellen.',
            'يجب أن يثبت طبيبان الوفاة كلّ على حدة.',
          ),
          Phrase('Meine Religion spricht nicht dagegen.', 'ديني لا يمنع ذلك.'),
          Phrase(
            'Der Empfänger erfährt nicht, von wem das Organ stammt.',
            'لا يعرف المتلقّي ممّن جاء العضو.',
          ),
          Phrase(
            'Blut spende ich viermal im Jahr.',
            'أتبرّع بالدم أربع مرّات في السنة.',
          ),
          Phrase(
            'Er feiert seither zweimal Geburtstag.',
            'منذ ذلك الحين يحتفل بعيد ميلاده مرّتين.',
          ),
          Phrase(
            'Man kann seine Meinung jederzeit ändern.',
            'يمكن للإنسان أن يغيّر رأيه في أي وقت.',
          ),
          Phrase(
            'Über den Tod wird in Familien selten gesprochen.',
            'نادراً ما تتكلّم العائلات عن الموت.',
          ),
        ],
        questions: [
          Phrase(
            'Kennen Sie jemanden, dem eine Spende geholfen hat?',
            'هل تعرف أحداً ساعده تبرّع؟',
          ),
          Phrase(
            'Wie wird das Thema in Ihrer Heimat gesehen?',
            'كيف يُنظر إلى هذا الموضوع في بلدك؟',
          ),
          Phrase(
            'Ist Schweigen für Sie eine Zustimmung?',
            'هل السكوت عندك موافقة؟',
          ),
          Phrase(
            'Wären Sie bereit, regelmäßig Blut zu spenden?',
            'هل أنت مستعدّ للتبرّع بالدم بانتظام؟',
          ),
          Phrase(
            'Mit wem sprechen Sie über schwierige Themen?',
            'مع من تتحدّث في المواضيع الصعبة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-noise',
    titleGerman: 'Ruhe, bitte!',
    title: 'هدوء من فضلكم!',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Gastwirt Ebner',
            'Sie sind doch wissentlich in eine Kneipenstraße gezogen, oder nicht?',
            'لقد انتقلت وأنت تعلمين إلى شارع فيه حانات، أليس كذلك؟',
          ),
          DialogueLine(
            'Frau Trabelsi',
            'Damals schloss die Terrasse um zehn. Jetzt sitzen die Leute bis eins unter meinem Fenster.',
            'آنذاك كانت الشرفة تغلق في العاشرة. الآن يجلس الناس تحت نافذتي حتى الواحدة.',
          ),
          DialogueLine(
            'Gastwirt Ebner',
            'Im Sommer verdiene ich das Geld, mit dem ich über den Winter komme.',
            'في الصيف أكسب المال الذي أعيش به في الشتاء.',
          ),
          DialogueLine(
            'Frau Trabelsi',
            'Das respektiere ich. Aber ich stehe um halb sechs auf und operiere Menschen.',
            'أحترم ذلك. لكني أنهض في الخامسة والنصف وأجري عمليات للناس.',
          ),
          DialogueLine(
            'Gastwirt Ebner',
            'Oh. Unausgeschlafen möchte ich dann nicht bei Ihnen auf dem Tisch liegen.',
            'آه. إذن لا أودّ أن أكون على طاولة عملياتك وأنت لم تنامي.',
          ),
          DialogueLine(
            'Frau Trabelsi',
            'Eben. Könnten die Gäste werktags ab elf nach drinnen gehen?',
            'بالضبط. هل يمكن أن يدخل الزبائن في أيام العمل ابتداءً من الحادية عشرة؟',
          ),
          DialogueLine(
            'Gastwirt Ebner',
            'Und freitags und samstags bis Mitternacht draußen?',
            'وفي الجمعة والسبت خارجاً حتى منتصف الليل؟',
          ),
          DialogueLine(
            'Frau Trabelsi',
            'Damit könnte ich leben. An diesen Tagen habe ich ohnehin meistens frei.',
            'يمكنني أن أتعايش مع ذلك. في هذين اليومين أكون غالباً في إجازة.',
          ),
        ],
        phrases: [
          Phrase(
            'Dauerhafter Krach macht nachweislich krank.',
            'ثبت أن الضجيج الدائم يسبّب المرض.',
          ),
          Phrase(
            'Das Laubgebläse raubt mir den letzten Nerv.',
            'آلة نفخ الأوراق تفقدني أعصابي.',
          ),
          Phrase(
            'Spielende Kinder gelten rechtlich nicht als Lärm.',
            'لعب الأطفال لا يُعدّ ضجيجاً في القانون.',
          ),
          Phrase(
            'Ohrstöpsel drücken und fallen nachts heraus.',
            'سدّادات الأذن تضغط وتسقط ليلاً.',
          ),
          Phrase(
            'Die Mittagsruhe wird hier streng eingehalten.',
            'تُحترم فترة الهدوء في الظهيرة هنا بصرامة.',
          ),
          Phrase(
            'Neue Fenster haben den Pegel um die Hälfte gesenkt.',
            'خفّضت النوافذ الجديدة مستوى الصوت إلى النصف.',
          ),
          Phrase(
            'Für mich ist Stille der wahre Luxus.',
            'الصمت عندي هو الرفاهية الحقيقية.',
          ),
          Phrase(
            'Sprechen Sie die Leute an, bevor Sie sich beschweren.',
            'تحدّثوا إلى الناس قبل أن تشتكوا.',
          ),
          Phrase(
            'Eine lebendige Stadt ist niemals ganz still.',
            'المدينة الحيّة لا تكون صامتة تماماً أبداً.',
          ),
          Phrase(
            'Ein Messgerät hat achtzig Dezibel angezeigt.',
            'أظهر جهاز القياس ثمانين ديسيبل.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Geräusche mögen Sie, und welche ertragen Sie nicht?',
            'أي أصوات تحبّها، وأيها لا تتحمّله؟',
          ),
          Phrase(
            'Wo finden Sie in Ihrem Alltag Ruhe?',
            'أين تجد الهدوء في حياتك اليومية؟',
          ),
          Phrase(
            'Wie reagieren Sie, wenn nachts nebenan gefeiert wird?',
            'كيف تتصرّف عندما يحتفل الجيران ليلاً؟',
          ),
          Phrase(
            'Leben Sie lieber zentral und laut oder abgelegen und still?',
            'هل تفضّل العيش في الوسط مع الضجيج أم بعيداً مع الهدوء؟',
          ),
          Phrase(
            'Welche Ruhezeiten gelten in Ihrer Kultur?',
            'أي أوقات هدوء معروفة في ثقافتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-caring-relatives',
    titleGerman: 'Wer pflegt Mama?',
    title: 'من يعتني بأمّي؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Gesine',
            'Mama hat gestern zum dritten Mal den Herd angelassen. So geht es nicht weiter.',
            'تركت أمّي أمس الموقد مشتعلاً للمرّة الثالثة. لا يمكن أن يستمرّ الأمر هكذا.',
          ),
          DialogueLine(
            'Bruder Karim',
            'Ins Heim will sie aber auf keinen Fall. Das hat sie mir hundertmal gesagt.',
            'لكنها لا تريد دار المسنّين أبداً. قالت لي ذلك مئة مرّة.',
          ),
          DialogueLine(
            'Gesine',
            'Und wer soll sich kümmern? Ich wohne fünfhundert Kilometer entfernt und habe zwei Kinder.',
            'ومن سيعتني بها؟ أسكن على بعد خمسمئة كيلومتر ولديّ طفلان.',
          ),
          DialogueLine(
            'Bruder Karim',
            'Ich könnte meine Stelle auf sechzig Prozent reduzieren.',
            'أستطيع أن أخفّض عملي إلى ستّين في المئة.',
          ),
          DialogueLine(
            'Gesine',
            'Das ehrt dich, aber du unterschätzt es. Nach einem Jahr bist du selbst ein Pflegefall.',
            'هذا نبل منك، لكنك تستخفّ بالأمر. بعد سنة تصبح أنت نفسك بحاجة إلى رعاية.',
          ),
          DialogueLine(
            'Bruder Karim',
            'Dann holen wir vormittags einen Pflegedienst, und donnerstags geht sie in die Tagesgruppe.',
            'إذن نستعين صباحاً بخدمة رعاية، ويوم الخميس تذهب إلى المجموعة النهارية.',
          ),
          DialogueLine(
            'Gesine',
            'Und ich übernehme sie in den Schulferien. Und die ganzen Anträge.',
            'وأنا آخذها في العطل المدرسية. وأتكفّل بكل الطلبات الإدارية.',
          ),
          DialogueLine(
            'Bruder Karim',
            'Danke. Zusammen kriegen wir das hin, sie hat es ja mit uns auch geschafft.',
            'شكراً. معاً سننجح في ذلك، فقد نجحت هي معنا أيضاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Pflegende Angehörige geraten leicht an ihre Grenzen.',
            'من يعتنون بأقاربهم يصلون بسهولة إلى أقصى طاقتهم.',
          ),
          Phrase(
            'Ein Umzug würde sie völlig verwirren.',
            'الانتقال سيربكها تماماً.',
          ),
          Phrase(
            'Der Treppenlift kostet neuntausend Euro.',
            'يكلّف مصعد الدرج تسعة آلاف يورو.',
          ),
          Phrase(
            'Manchmal erkennt er seine eigene Tochter nicht.',
            'أحياناً لا يعرف ابنته نفسها.',
          ),
          Phrase(
            'In diesem Heim wird gesungen und gekocht.',
            'في هذه الدار يغنّون ويطبخون.',
          ),
          Phrase(
            'Ein schlechtes Gewissen hilft keinem von uns.',
            'تأنيب الضمير لا يساعد أحداً منّا.',
          ),
          Phrase(
            'Sie sollte mitentscheiden, solange sie kann.',
            'ينبغي أن تشارك في القرار ما دامت تستطيع.',
          ),
          Phrase(
            'Für die Vollmacht brauchen wir einen Notar.',
            'نحتاج إلى كاتب عدل من أجل التوكيل.',
          ),
          Phrase(
            'Pflegekräfte verdienen mehr Anerkennung und mehr Geld.',
            'يستحقّ العاملون في الرعاية تقديراً أكثر ومالاً أكثر.',
          ),
          Phrase(
            'An guten Tagen erzählt sie Geschichten von früher.',
            'في الأيام الجيدة تحكي قصصاً من الماضي.',
          ),
        ],
        questions: [
          Phrase(
            'Wer kümmert sich in Ihrem Land um alte Menschen?',
            'من يعتني بكبار السنّ في بلدك؟',
          ),
          Phrase(
            'Wie möchten Sie selbst im Alter leben?',
            'كيف تريد أن تعيش أنت عندما تكبر؟',
          ),
          Phrase(
            'Sollten Arbeitgeber für Pflegezeiten freigeben müssen?',
            'هل ينبغي إلزام أرباب العمل بمنح إجازة للرعاية؟',
          ),
          Phrase(
            'Was schulden Kinder ihren Eltern?',
            'بماذا يدين الأبناء لوالديهم؟',
          ),
          Phrase(
            'Könnten Roboter eines Tages pflegen?',
            'هل تستطيع الروبوتات يوماً أن تعتني بالناس؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-psychotherapy',
    titleGerman: 'Darüber reden hilft',
    title: 'الكلام يساعد',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Wenzel',
            'Mir geht es gut. Ich bin nur müde. Seit einem halben Jahr, um genau zu sein.',
            'أنا بخير. أنا متعب فقط. منذ نصف سنة بالضبط.',
          ),
          DialogueLine(
            'Yasmine',
            'Du hast das Training aufgegeben und gehst nicht mehr ans Telefon. Ich mache mir Sorgen.',
            'تركت التدريب ولم تعد تردّ على الهاتف. أنا قلقة.',
          ),
          DialogueLine(
            'Wenzel',
            'Und was schlägst du vor? Mich auf die Couch legen und über meine Kindheit jammern?',
            'وماذا تقترحين؟ أن أستلقي على الأريكة وأشكو من طفولتي؟',
          ),
          DialogueLine(
            'Yasmine',
            'Das stellst du dir falsch vor. Bei mir ging es um ganz praktische Dinge.',
            'تصوّرك خاطئ. عندي كان الأمر متعلّقاً بأشياء عملية جداً.',
          ),
          DialogueLine(
            'Wenzel',
            'Du warst in Therapie? Davon hast du nie etwas erzählt.',
            'هل كنت في علاج نفسي؟ لم تحكي لي عن ذلك أبداً.',
          ),
          DialogueLine(
            'Yasmine',
            'Weil ich mich geschämt habe. Heute finde ich das albern, bei einem Beinbruch schämt man sich ja auch nicht.',
            'لأني كنت أخجل. اليوم أرى ذلك سخيفاً، فلا أحد يخجل من كسر في الساق.',
          ),
          DialogueLine(
            'Wenzel',
            'So habe ich das noch nie gesehen. Wie fängt man da an?',
            'لم أنظر إلى الأمر هكذا من قبل. كيف يبدأ الإنسان؟',
          ),
          DialogueLine(
            'Yasmine',
            'Mit einem Erstgespräch. Ich sitze gern neben dir, wenn du anrufst.',
            'بلقاء أول. وأنا أجلس بجانبك بكل سرور عندما تتّصل.',
          ),
        ],
        phrases: [
          Phrase(
            'Niemand muss allein damit fertigwerden.',
            'لا أحد مجبر على أن يواجه ذلك وحده.',
          ),
          Phrase(
            'Eine Depression ist mehr als schlechte Laune.',
            'الاكتئاب أكثر من مزاج سيّئ.',
          ),
          Phrase(
            'Die Telefonseelsorge ist rund um die Uhr erreichbar.',
            'خطّ الدعم النفسي متاح على مدار الساعة.',
          ),
          Phrase(
            'Auf einen Therapieplatz wartet man leider monatelang.',
            'للأسف ينتظر الناس أشهراً مكاناً في العلاج.',
          ),
          Phrase(
            'Kleine Schritte sind auch Fortschritte.',
            'الخطوات الصغيرة تقدّم أيضاً.',
          ),
          Phrase(
            'Bewegung an der frischen Luft hebt die Stimmung.',
            'الحركة في الهواء الطلق ترفع المعنويات.',
          ),
          Phrase(
            'Du musst nicht immer stark sein.',
            'لست مجبراً على أن تكون قوياً دائماً.',
          ),
          Phrase(
            'Was hier besprochen wird, bleibt unter uns.',
            'ما نتحدّث فيه هنا يبقى بيننا.',
          ),
          Phrase(
            'Ich habe gelernt, meine Gefühle zu benennen.',
            'تعلّمت أن أسمّي مشاعري.',
          ),
          Phrase(
            'Gut gemeinte Ratschläge können auch verletzen.',
            'النصائح بنيّة حسنة قد تجرح أيضاً.',
          ),
        ],
        questions: [
          Phrase(
            'Was tut Ihnen gut, wenn Sie traurig sind?',
            'ما الذي يريحك عندما تكون حزيناً؟',
          ),
          Phrase(
            'Wird in Ihrer Heimat offen über seelische Krankheiten gesprochen?',
            'هل يتحدّث الناس في بلدك بصراحة عن الأمراض النفسية؟',
          ),
          Phrase(
            'Woran merken Sie, dass ein Freund Hilfe braucht?',
            'كيف تلاحظ أن صديقاً يحتاج إلى مساعدة؟',
          ),
          Phrase(
            'Sollte es psychologische Beratung an jeder Schule geben?',
            'هل ينبغي أن توجد استشارة نفسية في كل مدرسة؟',
          ),
          Phrase(
            'Fällt es Männern schwerer, über Gefühle zu reden?',
            'هل يصعب على الرجال أكثر أن يتحدّثوا عن المشاعر؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-sports-injury',
    titleGerman: 'Zu früh wieder aufs Feld',
    title: 'العودة إلى الملعب قبل الأوان',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Trainerin Ute',
            'Du humpelst immer noch. Sag mir bitte die Wahrheit über dein Knie.',
            'ما زلت تعرج. قل لي الحقيقة عن ركبتك من فضلك.',
          ),
          DialogueLine(
            'Bilal',
            'Es zieht nur ein bisschen. Mit einer Spritze könnte ich am Samstag auflaufen.',
            'يؤلمني قليلاً فقط. بحقنة أستطيع أن ألعب يوم السبت.',
          ),
          DialogueLine(
            'Trainerin Ute',
            'Und am Sonntag? Und in zehn Jahren, wenn du mit deinen Kindern rennen willst?',
            'ويوم الأحد؟ وبعد عشر سنوات عندما تريد أن تركض مع أطفالك؟',
          ),
          DialogueLine(
            'Bilal',
            'Es ist das wichtigste Spiel meines Lebens! Wir haben sieben Jahre darauf hingearbeitet.',
            'إنها أهمّ مباراة في حياتي! عملنا من أجلها سبع سنوات.',
          ),
          DialogueLine(
            'Trainerin Ute',
            'Ich weiß. Mit neunzehn habe ich genau diese Entscheidung falsch getroffen.',
            'أعرف. في التاسعة عشرة أخطأت في هذا القرار نفسه.',
          ),
          DialogueLine(
            'Bilal',
            'Deshalb hast du so früh aufgehört?',
            'لهذا توقّفت مبكراً جداً؟',
          ),
          DialogueLine(
            'Trainerin Ute',
            'Ja. Darum bleibst du am Samstag auf der Bank, neben mir. Und du sprichst vor dem Anpfiff zur Mannschaft.',
            'نعم. لذلك تبقى يوم السبت على مقعد البدلاء بجانبي. وتتكلّم إلى الفريق قبل صافرة البداية.',
          ),
          DialogueLine(
            'Bilal',
            'Es tut weh, das zu hören. Aber wahrscheinlich hast du recht.',
            'يؤلمني أن أسمع ذلك. لكنك على الأرجح على حق.',
          ),
        ],
        phrases: [
          Phrase(
            'Das Band ist nicht gerissen, nur überdehnt.',
            'الرباط ليس ممزّقاً، بل ممدّد فقط.',
          ),
          Phrase(
            'Kühl die Stelle und lagere das Bein hoch.',
            'برّد الموضع وارفع ساقك.',
          ),
          Phrase(
            'Der Physiotherapeut kommt dreimal pro Woche.',
            'يأتي المعالج الطبيعي ثلاث مرّات في الأسبوع.',
          ),
          Phrase(
            'Vor dem Laufen wärme ich mich gründlich auf.',
            'قبل الجري أسخّن جسمي جيداً.',
          ),
          Phrase(
            'Schmerz ist ein Warnsignal des Körpers.',
            'الألم إشارة تحذير من الجسم.',
          ),
          Phrase(
            'Ehrgeiz ist gut, Übertreibung gefährlich.',
            'الطموح جيد، والمبالغة خطيرة.',
          ),
          Phrase(
            'Im Profisport werden Verletzungen oft verschwiegen.',
            'في الرياضة الاحترافية كثيراً ما تُخفى الإصابات.',
          ),
          Phrase(
            'Nach der Pause fühle ich mich fitter denn je.',
            'بعد الاستراحة أشعر بأني أكثر لياقة من أي وقت.',
          ),
          Phrase(
            'Hobbysportler überschätzen ihre Kräfte gern.',
            'الرياضيون الهواة يبالغون غالباً في تقدير قوّتهم.',
          ),
          Phrase(
            'Ohne Helm lasse ich niemanden aufs Eis.',
            'لا أترك أحداً يدخل الجليد بلا خوذة.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Sportart würden Sie gern einmal ausprobieren?',
            'أي رياضة تودّ أن تجرّبها مرّة؟',
          ),
          Phrase(
            'Haben Sie sich schon einmal beim Sport verletzt?',
            'هل أُصبت مرّة في الرياضة؟',
          ),
          Phrase(
            'Hören Sie auf Ihren Körper oder auf Ihren Willen?',
            'هل تستمع إلى جسمك أم إلى إرادتك؟',
          ),
          Phrase(
            'Wer sollte entscheiden, ob ein verletzter Spieler antritt?',
            'من ينبغي أن يقرّر هل يلعب لاعب مصاب؟',
          ),
          Phrase(
            'Was kann man aus einer Niederlage lernen?',
            'ماذا نتعلّم من الهزيمة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-rent-increase',
    titleGerman: 'Die Mieterhöhung',
    title: 'رفع الإيجار',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Frau Kratz',
            'Sie haben mein Schreiben bekommen? Ab März verlange ich hundertvierzig Euro mehr.',
            'هل وصلتك رسالتي؟ ابتداءً من مارس أطلب مئة وأربعين يورو أكثر.',
          ),
          DialogueLine(
            'Herr Zaidi',
            'Ja, und ich war damit beim Mieterverein. So viel ist nicht zulässig.',
            'نعم، وعرضتها على جمعية المستأجرين. هذا القدر غير مسموح به.',
          ),
          DialogueLine(
            'Frau Kratz',
            'Wieso denn? In der Nachbarstraße zahlen die Leute längst mehr.',
            'ولماذا؟ في الشارع المجاور يدفع الناس أكثر منذ زمن.',
          ),
          DialogueLine(
            'Herr Zaidi',
            'Innerhalb von drei Jahren sind höchstens fünfzehn Prozent erlaubt. Und die Heizung fällt seit November ständig aus.',
            'خلال ثلاث سنوات يُسمح بخمسة عشر في المئة على الأكثر. والتدفئة تتعطّل دائماً منذ نوفمبر.',
          ),
          DialogueLine(
            'Frau Kratz',
            'Der Handwerker hat mich zweimal versetzt. Das ist mir selbst unangenehm.',
            'أخلف العامل موعده معي مرّتين. هذا يحرجني أنا نفسي.',
          ),
          DialogueLine(
            'Herr Zaidi',
            'Dann ein Vorschlag: Sie reparieren sie bis Weihnachten, und ich akzeptiere sechzig Euro.',
            'إذن أقترح: تصلحينها قبل عيد الميلاد، وأقبل أنا ستّين يورو.',
          ),
          DialogueLine(
            'Frau Kratz',
            'Achtzig, und das Bad lasse ich gleich mit streichen.',
            'ثمانون، وأعيد دهن الحمّام في الوقت نفسه.',
          ),
          DialogueLine(
            'Herr Zaidi',
            'Siebzig mit Bad, dann unterschreibe ich noch heute.',
            'سبعون مع الحمّام، وأوقّع اليوم نفسه.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Hälfte meines Lohns geht für das Wohnen drauf.',
            'نصف أجري يذهب إلى السكن.',
          ),
          Phrase(
            'Er hat Eigenbedarf angemeldet.',
            'أعلن أنه يحتاج إلى الشقّة لنفسه.',
          ),
          Phrase(
            'Wegen des Schimmels darf ich die Miete mindern.',
            'يحقّ لي أن أخصم من الإيجار بسبب العفن.',
          ),
          Phrase(
            'Lassen Sie sich alles schriftlich geben.',
            'اطلب كل شيء كتابياً.',
          ),
          Phrase(
            'Sie wohnt seit einundvierzig Jahren im selben Haus.',
            'تسكن في البيت نفسه منذ واحد وأربعين سنة.',
          ),
          Phrase(
            'Eine Tiefgarage braucht hier wirklich keiner.',
            'لا أحد يحتاج هنا فعلاً إلى موقف تحت الأرض.',
          ),
          Phrase(
            'Nach der Sanierung war die Wohnung unbezahlbar.',
            'بعد الترميم أصبحت الشقّة باهظة الثمن.',
          ),
          Phrase(
            'Wir haben eine Hausgemeinschaft gegründet und gemeinsam verhandelt.',
            'أسّسنا جمعية لسكّان المبنى وتفاوضنا معاً.',
          ),
          Phrase(
            'Die Nebenkostenabrechnung enthält einen Fehler.',
            'في حساب المصاريف الإضافية خطأ.',
          ),
          Phrase(
            'Auch private Vermieter müssen ihre Kredite bedienen.',
            'على المؤجّرين الأفراد أيضاً أن يسدّدوا قروضهم.',
          ),
        ],
        questions: [
          Phrase(
            'Welcher Teil des Einkommens darf höchstens für Miete weggehen?',
            'ما أكبر جزء من الدخل ينبغي أن يذهب إلى الإيجار؟',
          ),
          Phrase(
            'Welche Rechte haben Mieter in Ihrer Heimat?',
            'أي حقوق للمستأجرين في بلدك؟',
          ),
          Phrase(
            'Was war Ihre schlimmste Erfahrung bei der Wohnungssuche?',
            'ما أسوأ تجربة لك في البحث عن شقّة؟',
          ),
          Phrase(
            'Verhandeln Sie gern, oder nehmen Sie Preise einfach hin?',
            'هل تحبّ التفاوض، أم تقبل الأسعار كما هي؟',
          ),
          Phrase(
            'Sollte die Stadt selbst mehr Wohnungen bauen?',
            'هل ينبغي أن تبني المدينة نفسها شققاً أكثر؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-rent-or-buy',
    titleGerman: 'Kaufen oder weiter mieten?',
    title: 'الشراء أم مواصلة الإيجار؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Annelie',
            'Hast du den Balkon gesehen? Da könnten wir jeden Morgen frühstücken, in den eigenen vier Wänden!',
            'هل رأيت الشرفة؟ نستطيع أن نفطر فيها كل صباح، في بيت لنا!',
          ),
          DialogueLine(
            'Mehdi',
            'Schön ist er. Aber dreißig Jahre lang Raten abzahlen? Da bin ich fast siebzig.',
            'هي جميلة. لكن دفع أقساط ثلاثين سنة؟ أكون عندها قريباً من السبعين.',
          ),
          DialogueLine(
            'Annelie',
            'Dafür gehört sie dann uns. Mit der Miete machen wir nur jemand anderen reich.',
            'لكنها تكون عندها لنا. بالإيجار نغني شخصاً آخر فقط.',
          ),
          DialogueLine(
            'Mehdi',
            'Und wenn ich in Lyon eine Stelle angeboten bekomme? Als Mieter packt man und geht.',
            'وإذا عُرضت عليّ وظيفة في ليون؟ المستأجر يحزم أمتعته ويرحل.',
          ),
          DialogueLine(
            'Annelie',
            'Dann vermieten wir sie eben. Meine Eltern haben das genauso gemacht.',
            'إذن نؤجّرها. والداي فعلا ذلك بالضبط.',
          ),
          DialogueLine(
            'Mehdi',
            'Deine Eltern haben damals ein Fünftel von heute bezahlt.',
            'دفع والداك آنذاك خُمس الثمن الحالي.',
          ),
          DialogueLine(
            'Annelie',
            'Lass uns wenigstens ausrechnen, was uns die Bank anbietet.',
            'لنحسب على الأقل ماذا يعرض علينا البنك.',
          ),
          DialogueLine(
            'Mehdi',
            'Gut, rechnen kostet nichts. Aber den Dachboden schaut sich vorher ein Fachmann an.',
            'حسناً، الحساب لا يكلّف شيئاً. لكن خبيراً يفحص العلّية قبل ذلك.',
          ),
        ],
        phrases: [
          Phrase(
            'Ohne Eigenkapital gibt keine Bank einen Kredit.',
            'بلا رأس مال خاص لا يعطي أي بنك قرضاً.',
          ),
          Phrase(
            'Zum Kaufpreis kommen noch Steuern und Gebühren.',
            'تُضاف إلى ثمن الشراء ضرائب ورسوم.',
          ),
          Phrase(
            'Der Makler verschwieg den Wasserschaden.',
            'أخفى الوسيط العقاري ضرر الماء.',
          ),
          Phrase(
            'Ein Haus im Grünen war immer mein Traum.',
            'كان حلمي دائماً بيتاً وسط الطبيعة.',
          ),
          Phrase(
            'Eigentum verpflichtet, sagt mein Vater.',
            'الملكية مسؤولية، كما يقول أبي.',
          ),
          Phrase(
            'Die Zinsen sind im letzten Halbjahr gestiegen.',
            'ارتفعت الفوائد في نصف السنة الأخير.',
          ),
          Phrase(
            'Wir möchten uns nicht bis zur Rente verschulden.',
            'لا نريد أن نبقى مدينين حتى التقاعد.',
          ),
          Phrase(
            'Als Altersvorsorge ist eine Wohnung sinnvoll.',
            'الشقّة مفيدة كضمان للشيخوخة.',
          ),
          Phrase(
            'Bei der Besichtigung drängelten sich vierzig Interessenten.',
            'تزاحم أربعون مهتمّاً في المعاينة.',
          ),
          Phrase(
            'Schlaf eine Nacht darüber, bevor du unterschreibst.',
            'نم ليلة وفكّر قبل أن توقّع.',
          ),
        ],
        questions: [
          Phrase(
            'Ist in Ihrem Land der Kauf oder die Miete üblicher?',
            'هل الشراء أم الإيجار أكثر انتشاراً في بلدك؟',
          ),
          Phrase('Wie sähe Ihr Traumhaus aus?', 'كيف يبدو بيت أحلامك؟'),
          Phrase(
            'Würden Sie für eine Immobilie Schulden machen?',
            'هل تستدين من أجل عقار؟',
          ),
          Phrase(
            'Was bedeutet Heimat für Sie: ein Ort oder Menschen?',
            'ماذا يعني الوطن عندك: مكان أم ناس؟',
          ),
          Phrase(
            'Wer hat in Ihrer Familie das letzte Wort bei großen Ausgaben?',
            'لمن الكلمة الأخيرة في عائلتك في المصاريف الكبيرة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-tiny-house',
    titleGerman: 'Leben auf zwanzig Quadratmetern',
    title: 'العيش في عشرين متراً مربّعاً',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Falk',
            'Willkommen in meinem Palast! Pass auf den Kopf auf.',
            'أهلاً بك في قصري! انتبهي إلى رأسك.',
          ),
          DialogueLine(
            'Meriem',
            'Moment, das ist alles? Wo schläfst du denn?',
            'لحظة، هذا كل شيء؟ وأين تنام؟',
          ),
          DialogueLine(
            'Falk',
            'Oben, unter dem Dachfenster. Nachts sehe ich die Sterne.',
            'في الأعلى، تحت نافذة السقف. أرى النجوم ليلاً.',
          ),
          DialogueLine(
            'Meriem',
            'Romantisch! Und wohin mit den Winterjacken, den Büchern, dem Kinderwagen?',
            'رومانسي! وأين تضع معاطف الشتاء والكتب وعربة الأطفال؟',
          ),
          DialogueLine(
            'Falk',
            'Ich habe zwei Drittel meiner Sachen verschenkt. Vermisst habe ich bisher nur den Toaster.',
            'أهديت ثلثي أغراضي. ولم أفتقد حتى الآن إلا محمّصة الخبز.',
          ),
          DialogueLine(
            'Meriem',
            'Als Single verstehe ich das. Mit meinen Zwillingen würde ich nach zwei Tagen durchdrehen.',
            'لمن يعيش وحده أفهم ذلك. أمّا أنا مع توأمي فسأجنّ بعد يومين.',
          ),
          DialogueLine(
            'Falk',
            'Es passt eben zu einer bestimmten Lebensphase. Dafür arbeite ich nur noch drei Tage.',
            'هو يناسب مرحلة معيّنة من الحياة. لكني في المقابل لم أعد أعمل إلا ثلاثة أيام.',
          ),
          DialogueLine(
            'Meriem',
            'Um diese Freiheit beneide ich dich allerdings.',
            'على هذه الحرية أغبطك فعلاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Der Tisch lässt sich an die Wand klappen.',
            'يمكن طيّ الطاولة على الحائط.',
          ),
          Phrase(
            'Weniger Fläche bedeutet weniger Putzen.',
            'مساحة أقلّ تعني تنظيفاً أقلّ.',
          ),
          Phrase(
            'Einen legalen Stellplatz zu bekommen war das Schwierigste.',
            'كان الأصعب أن أجد مكاناً قانونياً لوضع البيت.',
          ),
          Phrase(
            'Bei Sturm wackelt das ganze Häuschen.',
            'في العاصفة يهتزّ البيت الصغير كلّه.',
          ),
          Phrase(
            'Streiten kann man sich hier nicht aus dem Weg gehen.',
            'عند الخلاف لا يمكن أن يتجنّب أحدنا الآخر هنا.',
          ),
          Phrase(
            'Jeder Gegenstand hat seinen festen Platz.',
            'لكل شيء مكانه الثابت.',
          ),
          Phrase(
            'Alleinstehende bewohnen oft riesige Altbauwohnungen.',
            'كثيراً ما يسكن من يعيشون وحدهم شققاً قديمة واسعة جداً.',
          ),
          Phrase(
            'Besuch empfange ich im Sommer vor der Tür.',
            'أستقبل الزوّار في الصيف أمام الباب.',
          ),
          Phrase(
            'Das Holz stammt aus einer abgerissenen Scheune.',
            'جاء الخشب من مخزن مهدوم.',
          ),
          Phrase(
            'Auf Dauer wäre mir das zu eng.',
            'على المدى الطويل يكون ذلك ضيّقاً عليّ.',
          ),
        ],
        questions: [
          Phrase(
            'Wie viel Platz braucht ein Mensch zum Wohnen?',
            'كم يحتاج الإنسان من مساحة للسكن؟',
          ),
          Phrase(
            'Von welchen Dingen könnten Sie sich leicht trennen?',
            'عن أي أشياء تستطيع أن تتخلّى بسهولة؟',
          ),
          Phrase('Wie haben Ihre Großeltern gewohnt?', 'كيف كان يسكن أجدادك؟'),
          Phrase(
            'Mit wem könnten Sie auf engstem Raum auskommen?',
            'مع من تستطيع أن تعيش في مكان ضيّق جداً؟',
          ),
          Phrase(
            'Können kleine Häuser die Wohnungsnot lindern?',
            'هل تخفّف البيوت الصغيرة أزمة السكن؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-building-project',
    titleGerman: 'Hochhaus neben dem Park',
    title: 'برج سكني بجانب الحديقة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Architektin Rehm',
            'Auf diesem Modell sehen Sie, wie sich das Gebäude in die Umgebung einfügt.',
            'ترون في هذا النموذج كيف ينسجم المبنى مع محيطه.',
          ),
          DialogueLine(
            'Herr Chebbi',
            'Mit Verlaub, siebzehn Stockwerke neben dreistöckigen Häusern fügen sich nirgends ein.',
            'مع احترامي، سبعة عشر طابقاً بجانب بيوت من ثلاثة طوابق لا تنسجم مع أي مكان.',
          ),
          DialogueLine(
            'Architektin Rehm',
            'Dafür bleibt drum herum mehr Grün erhalten, als wenn wir in die Breite bauen.',
            'في المقابل تبقى حوله مساحة خضراء أكبر مما لو بنينا عرضاً.',
          ),
          DialogueLine(
            'Herr Chebbi',
            'Und die Schatten? Unser Spielplatz läge ab vierzehn Uhr im Dunkeln.',
            'والظلال؟ سيكون ملعب أطفالنا في الظلام من الساعة الثانية بعد الظهر.',
          ),
          DialogueLine(
            'Architektin Rehm',
            'Das haben wir simuliert. Wenn wir den Turm um zwölf Meter verschieben, bekommt er bis fünf Sonne.',
            'قمنا بمحاكاة ذلك. إذا نقلنا البرج اثني عشر متراً تصله الشمس حتى الخامسة.',
          ),
          DialogueLine(
            'Herr Chebbi',
            'Warum erfahren wir davon erst heute?',
            'ولماذا لا نعرف ذلك إلا اليوم؟',
          ),
          DialogueLine(
            'Architektin Rehm',
            'Da haben wir Sie zu spät einbezogen, das tut mir leid. Wie viele Wohnungen halten Sie für angemessen?',
            'لقد أشركناكم متأخّرين، وأعتذر عن ذلك. كم شقّة ترون أنها مناسبة؟',
          ),
          DialogueLine(
            'Herr Chebbi',
            'Elf Etagen, und im Erdgeschoss eine Kita. Dann könnte ich es den Nachbarn vermitteln.',
            'أحد عشر طابقاً، وفي الطابق الأرضي روضة. عندها أستطيع أن أقنع الجيران.',
          ),
        ],
        phrases: [
          Phrase(
            'Alte Bäume lassen sich nicht einfach ersetzen.',
            'الأشجار القديمة لا تُعوَّض بسهولة.',
          ),
          Phrase(
            'Die Baustelle wird uns drei Jahre begleiten.',
            'سترافقنا ورشة البناء ثلاث سنوات.',
          ),
          Phrase(
            'Glasfassaden heizen sich im Sommer extrem auf.',
            'تسخن الواجهات الزجاجية كثيراً في الصيف.',
          ),
          Phrase(
            'Die Pläne liegen sechs Wochen im Rathaus aus.',
            'التصاميم معروضة ستة أسابيع في البلدية.',
          ),
          Phrase(
            'Leer stehende Büros könnte man umbauen.',
            'يمكن تحويل المكاتب الفارغة.',
          ),
          Phrase(
            'Dreißig Prozent der Wohnungen sind für Geringverdiener vorgesehen.',
            'ثلاثون في المئة من الشقق مخصّصة لذوي الدخل المحدود.',
          ),
          Phrase(
            'Der Ausblick von oben soll öffentlich zugänglich sein.',
            'ينبغي أن يكون المنظر من الأعلى متاحاً للجميع.',
          ),
          Phrase(
            'Eine Stadt ohne Veränderung ist ein Museum.',
            'مدينة بلا تغيير متحف.',
          ),
          Phrase(
            'Am Ende hat ein Bürgerentscheid den Streit beendet.',
            'في النهاية أنهى استفتاء محلّي الخلاف.',
          ),
          Phrase(
            'Beton speichert Hitze bis tief in die Nacht.',
            'يحتفظ الإسمنت بالحرارة حتى ساعة متأخّرة من الليل.',
          ),
        ],
        questions: [
          Phrase(
            'Welches Gebäude in Ihrer Stadt gefällt Ihnen am besten?',
            'أي مبنى في مدينتك يعجبك أكثر؟',
          ),
          Phrase(
            'Was sollte man abreißen, was unbedingt erhalten?',
            'ماذا ينبغي أن نهدم وماذا يجب أن نحافظ عليه؟',
          ),
          Phrase(
            'Wohnen Sie lieber hoch oben oder nahe am Boden?',
            'هل تفضّل السكن في الأعلى أم قريباً من الأرض؟',
          ),
          Phrase(
            'Wie früh sollten Anwohner über Bauvorhaben informiert werden?',
            'متى ينبغي إخبار السكّان بمشاريع البناء؟',
          ),
          Phrase(
            'Was fehlt in Ihrem Viertel am dringendsten?',
            'ما أكثر شيء ينقص حيّك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-moving-abroad',
    titleGerman: 'Auswandern mit fünfzig',
    title: 'الهجرة في الخمسين',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Roswitha',
            'Im Herbst ziehe ich nach Portugal. Für immer.',
            'في الخريف أنتقل إلى البرتغال. إلى الأبد.',
          ),
          DialogueLine(
            'Nizar',
            'Mutig! Warst du dort schon einmal außerhalb der Ferienzeit?',
            'شجاعة منك! هل كنت هناك مرّة خارج موسم العطل؟',
          ),
          DialogueLine(
            'Roswitha',
            'Im Januar, extra zur Probe. Die Wohnung war eiskalt, und ich fand es trotzdem herrlich.',
            'في يناير، للتجربة خصيصاً. كانت الشقّة باردة جداً، ومع ذلك وجدت الأمر رائعاً.',
          ),
          DialogueLine(
            'Nizar',
            'Gut, dann bist du kein Träumer. Wie steht es um die Sprache?',
            'جيد، إذن لست حالمة. وماذا عن اللغة؟',
          ),
          DialogueLine(
            'Roswitha',
            'Ich lerne seit einem Jahr. Beim Bäcker klappt es, beim Finanzamt noch nicht.',
            'أتعلّمها منذ سنة. أنجح عند الخبّاز، لكن ليس بعد في مصلحة الضرائب.',
          ),
          DialogueLine(
            'Nizar',
            'Das kenne ich. Mein Tipp: Such dir in der ersten Woche einen Verein, nicht andere Deutsche.',
            'أعرف ذلك. نصيحتي: ابحثي في الأسبوع الأول عن نادٍ، لا عن ألمان آخرين.',
          ),
          DialogueLine(
            'Roswitha',
            'Hattest du nie Heimweh?',
            'ألم تشعر يوماً بالحنين إلى الوطن؟',
          ),
          DialogueLine(
            'Nizar',
            'Doch, im zweiten Jahr. Das erste ist Abenteuer, das zweite Alltag. Halte durch, danach wird es ein Zuhause.',
            'بلى، في السنة الثانية. الأولى مغامرة والثانية حياة يومية. اصبري، بعدها يصبح المكان بيتك.',
          ),
        ],
        phrases: [
          Phrase(
            'Mein Abschluss wird dort nicht ohne Weiteres anerkannt.',
            'شهادتي لا تُعترف هناك بسهولة.',
          ),
          Phrase(
            'Man lässt Freunde zurück, die man nicht ersetzen kann.',
            'يترك الإنسان وراءه أصدقاء لا يُعوَّضون.',
          ),
          Phrase(
            'Mit offenen Armen wurden wir im Dorf empfangen.',
            'استقبلنا أهل القرية بأذرع مفتوحة.',
          ),
          Phrase(
            'Die Hälfte aller Auswanderer kehrt irgendwann zurück.',
            'نصف المهاجرين يعود في يوم من الأيام.',
          ),
          Phrase(
            'Zwischen zwei Kulturen zu leben ist anstrengend und bereichernd.',
            'العيش بين ثقافتين متعب ومفيد في الوقت نفسه.',
          ),
          Phrase(
            'Ein finanzielles Polster für sechs Monate ist Pflicht.',
            'احتياط مالي لستة أشهر أمر ضروري.',
          ),
          Phrase(
            'Den Kindern fiel der Wechsel leichter als uns.',
            'كان الانتقال أسهل على الأطفال منّا.',
          ),
          Phrase(
            'Aus der Ferne sieht man das eigene Land anders.',
            'من بعيد يرى الإنسان بلده بشكل مختلف.',
          ),
          Phrase(
            'Hier bin ich „der Deutsche“, dort „der Tunesier“.',
            'هنا أنا «الألماني»، وهناك «التونسي».',
          ),
          Phrase(
            'Ein Koffer Bücher musste unbedingt mit.',
            'كان لا بدّ أن آخذ معي حقيبة كتب.',
          ),
        ],
        questions: [
          Phrase(
            'In welchem Land würden Sie gern ein Jahr verbringen?',
            'في أي بلد تودّ أن تقضي سنة؟',
          ),
          Phrase(
            'Was würden Sie aus Ihrer Heimat am meisten vermissen?',
            'ماذا تشتاق إليه أكثر من بلدك؟',
          ),
          Phrase(
            'Gibt es ein richtiges Alter für einen Neuanfang?',
            'هل هناك عمر مناسب لبداية جديدة؟',
          ),
          Phrase(
            'Wie lernt man in einem fremden Land Einheimische kennen?',
            'كيف يتعرّف الإنسان على أهل البلد في بلد غريب؟',
          ),
          Phrase(
            'Was macht einen Ort für Sie zum Zuhause?',
            'ما الذي يجعل المكان بيتاً لك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-inheritance',
    titleGerman: 'Streit ums Erbe',
    title: 'خلاف على الميراث',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Ottilie',
            'Ein Interessent bietet dreihundertzwanzigtausend für Omas Haus. Wir sollten zuschlagen.',
            'عرض أحد المهتمّين ثلاثمئة وعشرين ألفاً على بيت الجدّة. ينبغي أن نقبل.',
          ),
          DialogueLine(
            'Vetter Samir',
            'Verkaufen? In dieser Küche haben wir jeden Sommer Marmelade gekocht!',
            'نبيعه؟ في هذا المطبخ كنّا نعدّ المربّى كل صيف!',
          ),
          DialogueLine(
            'Ottilie',
            'Von Erinnerungen kann ich das kaputte Dach nicht bezahlen.',
            'بالذكريات لا أستطيع أن أدفع ثمن السقف المكسور.',
          ),
          DialogueLine(
            'Vetter Samir',
            'Und wenn ich dir deinen Anteil nach und nach abkaufe?',
            'وماذا لو اشتريت منك حصّتك شيئاً فشيئاً؟',
          ),
          DialogueLine(
            'Ottilie',
            'Nach und nach heißt bei dir vermutlich bis zweitausendsechzig.',
            'شيئاً فشيئاً تعني عندك على الأرجح حتى سنة ألفين وستّين.',
          ),
          DialogueLine(
            'Vetter Samir',
            'Nein, ich habe gerechnet: acht Jahre, mit Vertrag und Zinsen.',
            'لا، لقد حسبت: ثماني سنوات، بعقد وفوائد.',
          ),
          DialogueLine(
            'Ottilie',
            'Das klingt ernsthafter, als ich dachte. Und im Sommer dürfte ich weiter kommen?',
            'هذا يبدو أكثر جدّية مما ظننت. وهل يمكنني أن أستمرّ في المجيء صيفاً؟',
          ),
          DialogueLine(
            'Vetter Samir',
            'Natürlich. Jemand muss mir schließlich beim Marmeladekochen helfen.',
            'طبعاً. لا بدّ أن يساعدني أحد في إعداد المربّى.',
          ),
        ],
        phrases: [
          Phrase(
            'Ein klares Testament erspart der Familie viel Kummer.',
            'الوصية الواضحة توفّر على العائلة حزناً كثيراً.',
          ),
          Phrase(
            'Ihm ging es nie ums Geld, sondern um Anerkennung.',
            'لم يكن الأمر عنده يوماً يتعلّق بالمال، بل بالتقدير.',
          ),
          Phrase(
            'Schulden werden nämlich ebenfalls vererbt.',
            'الديون تُورَّث أيضاً.',
          ),
          Phrase(
            'Den Ring hat sie mir noch zu Lebzeiten geschenkt.',
            'أهدتني الخاتم وهي ما زالت على قيد الحياة.',
          ),
          Phrase(
            'Seit der Beerdigung reden die Brüder kein Wort miteinander.',
            'منذ الجنازة لا يتكلّم الإخوة معاً كلمة واحدة.',
          ),
          Phrase(
            'Eine neutrale Person sollte zwischen uns vermitteln.',
            'ينبغي أن يتوسّط بيننا شخص محايد.',
          ),
          Phrase(
            'Der wertvollste Gegenstand war ihr handgeschriebenes Kochbuch.',
            'كان أثمن شيء كتاب الطبخ الذي كتبته بيدها.',
          ),
          Phrase(
            'Große Vermögen sollten höher besteuert werden.',
            'ينبغي فرض ضرائب أعلى على الثروات الكبيرة.',
          ),
          Phrase(
            'Er hat alles einem Tierheim vermacht.',
            'أوصى بكل شيء لملجأ حيوانات.',
          ),
          Phrase(
            'Kein Haus ist es wert, dass eine Familie zerbricht.',
            'لا يستحقّ أي بيت أن تتفكّك عائلة من أجله.',
          ),
        ],
        questions: [
          Phrase(
            'Welcher Gegenstand Ihrer Familie bedeutet Ihnen viel?',
            'أي شيء من عائلتك له معنى كبير عندك؟',
          ),
          Phrase(
            'Wie wird in Ihrer Kultur ein Erbe aufgeteilt?',
            'كيف يُقسم الميراث في ثقافتك؟',
          ),
          Phrase(
            'Sollte man zu Lebzeiten über sein Testament sprechen?',
            'هل ينبغي أن يتحدّث الإنسان عن وصيته وهو حيّ؟',
          ),
          Phrase(
            'Wie vermeidet man in der Familie Streit ums Geld?',
            'كيف نتجنّب الخلاف على المال في العائلة؟',
          ),
          Phrase(
            'Was möchten Sie der nächsten Generation hinterlassen?',
            'ماذا تريد أن تترك للجيل القادم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-patchwork-family',
    titleGerman: 'Deine, meine, unsere Kinder',
    title: 'أطفالك وأطفالي وأطفالنا',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Lea',
            'Nächsten Monat ziehen wir zusammen: zwei Erwachsene, vier Kinder, ein Badezimmer.',
            'الشهر القادم نسكن معاً: شخصان كبيران وأربعة أطفال وحمّام واحد.',
          ),
          DialogueLine(
            'Aymen',
            'Glückwunsch und mein Beileid! Bei uns dauerte es zwei Jahre, bis Ruhe einkehrte.',
            'مبروك وأعانك الله! عندنا احتاج الأمر إلى سنتين حتى ساد الهدوء.',
          ),
          DialogueLine(
            'Lea',
            'Seine Tochter spricht nicht mit mir. Sie nennt mich „die Neue“.',
            'ابنته لا تتكلّم معي. تسمّيني «الجديدة».',
          ),
          DialogueLine(
            'Aymen',
            'Versuch bloß nicht, ihre Mutter zu ersetzen. Sei einfach da und verlässlich.',
            'لا تحاولي أبداً أن تأخذي مكان أمّها. كوني حاضرة وجديرة بالثقة فقط.',
          ),
          DialogueLine(
            'Lea',
            'Und wenn sie die Regeln nicht akzeptiert?',
            'وإذا لم تقبل القواعد؟',
          ),
          DialogueLine(
            'Aymen',
            'Unangenehmes klärt anfangs besser der eigene Vater mit ihr.',
            'في البداية الأفضل أن يناقش أبوها معها الأمور المزعجة.',
          ),
          DialogueLine(
            'Lea',
            'Das erleichtert mich. Ich dachte, ich müsste sofort alles richtig machen.',
            'هذا يريحني. ظننت أن عليّ أن أفعل كل شيء صحيحاً فوراً.',
          ),
          DialogueLine(
            'Aymen',
            'Bei uns kam der Durchbruch beim gemeinsamen Pizzabacken. Und plant ein zweites Bad ein!',
            'عندنا جاء التغيير ونحن نعدّ البيتزا معاً. وخطّطوا لحمّام ثانٍ!',
          ),
        ],
        phrases: [
          Phrase(
            'An Weihnachten wird der Kalender zur Wissenschaft.',
            'في عيد الميلاد يصبح تنظيم المواعيد علماً.',
          ),
          Phrase(
            'Die Kinder pendeln zwischen zwei Haushalten.',
            'يتنقّل الأطفال بين بيتين.',
          ),
          Phrase(
            'Mit meiner Ex-Frau verstehe ich mich inzwischen gut.',
            'صرت أتفاهم جيداً مع زوجتي السابقة.',
          ),
          Phrase(
            'Eifersucht unter Stiefgeschwistern ist völlig normal.',
            'الغيرة بين الإخوة غير الأشقّاء أمر طبيعي تماماً.',
          ),
          Phrase(
            'Jedes Kind braucht einen Rückzugsort.',
            'يحتاج كل طفل إلى مكان خاص يلجأ إليه.',
          ),
          Phrase(
            'Rechtlich darf ich in der Schule nichts unterschreiben.',
            'لا يحقّ لي قانونياً أن أوقّع شيئاً في المدرسة.',
          ),
          Phrase(
            'Der Kleine hat plötzlich sechs Großeltern.',
            'صار للصغير فجأة ستة أجداد.',
          ),
          Phrase(
            'Schlecht über den anderen Elternteil zu reden ist tabu.',
            'الكلام بسوء عن الوالد الآخر ممنوع تماماً.',
          ),
          Phrase(
            'Liebe lässt sich nicht erzwingen, Respekt schon eher.',
            'الحب لا يُفرض، أمّا الاحترام فأقرب إلى ذلك.',
          ),
          Phrase(
            'Familie ist, wo man sich nicht verstellen muss.',
            'العائلة حيث لا يحتاج الإنسان إلى التصنّع.',
          ),
        ],
        questions: [
          Phrase(
            'Was gehört für Sie zu einer Familie?',
            'ما الذي يكوّن العائلة عندك؟',
          ),
          Phrase(
            'Welche Regeln galten bei Ihnen zu Hause?',
            'أي قواعد كانت في بيتكم؟',
          ),
          Phrase(
            'Wie lernen sich Kinder kennen, die plötzlich zusammenleben?',
            'كيف يتعارف أطفال صاروا يعيشون معاً فجأة؟',
          ),
          Phrase(
            'Hat sich das Bild der Familie in Ihrer Heimat gewandelt?',
            'هل تغيّرت صورة العائلة في بلدك؟',
          ),
          Phrase(
            'Wen außerhalb der Verwandtschaft zählen Sie zur Familie?',
            'من تعتبره من العائلة وهو ليس قريباً لك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-marriage-today',
    titleGerman: 'Heiraten oder nicht?',
    title: 'الزواج أم لا؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Valentin',
            'Wozu brauche ich einen Stempel vom Standesamt, wenn ich jemanden liebe?',
            'لماذا أحتاج إلى ختم من مكتب الزواج إذا كنت أحبّ أحداً؟',
          ),
          DialogueLine(
            'Dorra',
            'Weil es im Ernstfall einen Unterschied macht. Im Krankenhaus zum Beispiel.',
            'لأن ذلك يُحدث فرقاً عند الشدّة. في المستشفى مثلاً.',
          ),
          DialogueLine(
            'Valentin',
            'Dafür gibt es Vollmachten. Jede dritte Ehe wird ohnehin geschieden.',
            'لذلك توجد توكيلات. وعلى كل حال ينتهي كل زواج ثالث بالطلاق.',
          ),
          DialogueLine(
            'Dorra',
            'Und zwei von dreien halten! Uns hat das Versprechen durch schwere Zeiten getragen.',
            'واثنان من ثلاثة يدومان! حملنا هذا الوعد في أوقات صعبة.',
          ),
          DialogueLine(
            'Valentin',
            'Ohne Trauschein bleibt man freiwillig zusammen. Das finde ich romantischer.',
            'بلا عقد زواج يبقى الناس معاً باختيارهم. أجد ذلك أكثر رومانسية.',
          ),
          DialogueLine(
            'Dorra',
            'Hast du sie mal gefragt, warum es ihr so wichtig ist?',
            'هل سألتها مرّة لماذا يهمّها الأمر إلى هذا الحدّ؟',
          ),
          DialogueLine(
            'Valentin',
            'Ehrlich gesagt nicht. Ich habe immer nur meine Argumente aufgezählt.',
            'بصراحة لا. كنت أعدّد حججي فقط دائماً.',
          ),
          DialogueLine(
            'Dorra',
            'Dann fang mit dieser Frage an. Eine Ehe besteht zur Hälfte aus Zuhören.',
            'إذن ابدأ بهذا السؤال. نصف الزواج هو الاستماع.',
          ),
        ],
        phrases: [
          Phrase(
            'Gefeiert wird im kleinsten Kreis.',
            'نحتفل مع أقرب الناس فقط.',
          ),
          Phrase(
            'Unsere Eltern hielten nichts von wilder Ehe.',
            'لم يكن والدانا يقبلان العيش معاً بلا زواج.',
          ),
          Phrase(
            'Steuerlich lohnt sich die Heirat nicht für jeden.',
            'من ناحية الضرائب لا يفيد الزواج الجميع.',
          ),
          Phrase(
            'Den Doppelnamen kann sich niemand merken.',
            'لا أحد يستطيع أن يتذكّر الاسم المزدوج.',
          ),
          Phrase(
            'Sie haben sich nach zehn Jahren zum zweiten Mal getraut.',
            'عقدا زواجهما للمرّة الثانية بعد عشر سنوات.',
          ),
          Phrase(
            'Eine Hochzeit mit dreihundert Gästen ist bei uns normal.',
            'عرس بثلاثمئة ضيف أمر عادي عندنا.',
          ),
          Phrase(
            'Kompromisse sind kein Zeichen von Schwäche.',
            'الحلول الوسط ليست علامة ضعف.',
          ),
          Phrase(
            'Der Ehevertrag schützt beide Seiten.',
            'يحمي عقد الشروط المالية بين الزوجين الطرفين.',
          ),
          Phrase(
            'Meine Großeltern begehen bald ihre diamantene Hochzeit.',
            'يحتفل جدّاي قريباً بمرور ستّين سنة على زواجهما.',
          ),
          Phrase(
            'Alleinstehend zu sein ist eine ebenso gute Lebensform.',
            'العيش بلا شريك نمط حياة جيد كغيره.',
          ),
        ],
        questions: [
          Phrase(
            'Was ist Ihrer Ansicht nach das Geheimnis einer guten Beziehung?',
            'ما سرّ العلاقة الجيدة في نظرك؟',
          ),
          Phrase(
            'Wie läuft eine Hochzeit in Ihrer Heimat ab?',
            'كيف يجري العرس في بلدك؟',
          ),
          Phrase(
            'Sollte man vor der Ehe zusammen gewohnt haben?',
            'هل ينبغي أن يسكن الاثنان معاً قبل الزواج؟',
          ),
          Phrase(
            'Welche Rolle spielt die Familie bei der Partnerwahl?',
            'ما دور العائلة في اختيار الشريك؟',
          ),
          Phrase(
            'In welchem Alter heiraten die Leute bei Ihnen meistens?',
            'في أي عمر يتزوّج الناس عندكم غالباً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-minimalism',
    titleGerman: 'Weniger ist mehr?',
    title: 'هل القليل أفضل؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Ulrike',
            'Diese Fondue-Schüssel kann ich unmöglich weggeben, die war ein Hochzeitsgeschenk.',
            'لا أستطيع أبداً أن أتخلّى عن وعاء الفوندو هذا، كان هدية زواج.',
          ),
          DialogueLine(
            'Oussama',
            'Wann hast du sie zuletzt benutzt?',
            'متى استعملته آخر مرّة؟',
          ),
          DialogueLine(
            'Ulrike',
            'Ähm, vor der Scheidung. Also vor elf Jahren.',
            'قبل الطلاق. يعني قبل إحدى عشرة سنة.',
          ),
          DialogueLine(
            'Oussama',
            'Merkst du was? Du bewahrst Dinge auf für ein Leben, das du gar nicht mehr führst.',
            'هل تلاحظين شيئاً؟ أنت تحتفظين بأشياء لحياة لم تعودي تعيشينها.',
          ),
          DialogueLine(
            'Ulrike',
            'Autsch. Das saß. Und wie entscheidest du, was bleiben darf?',
            'آه. أصبت الهدف. وكيف تقرّر ما يبقى؟',
          ),
          DialogueLine(
            'Oussama',
            'Drei Kisten: behalten, verschenken, unsicher. Was nach sechs Monaten noch in der dritten liegt, kommt weg.',
            'ثلاثة صناديق: أحتفظ به، أهديه، غير متأكّد. وما يبقى في الثالث بعد ستة أشهر يخرج.',
          ),
          DialogueLine(
            'Ulrike',
            'Und Fotos? Kommen die etwa auch in eine Kiste?',
            'والصور؟ هل توضع هي أيضاً في صندوق؟',
          ),
          DialogueLine(
            'Oussama',
            'Fotos bleiben. Es geht darum, Platz für das Wichtige zu schaffen, nicht darum, leer zu leben.',
            'الصور تبقى. المقصود أن نترك مكاناً للأشياء المهمّة، لا أن نعيش في فراغ.',
          ),
        ],
        phrases: [
          Phrase(
            'Besitz kann zur Last werden.',
            'يمكن أن تصبح الممتلكات عبئاً.',
          ),
          Phrase(
            'Verzichten kann nur, wer genug hat.',
            'لا يستغني إلا من لديه ما يكفي.',
          ),
          Phrase(
            'Seitdem finde ich meine Schlüssel auf Anhieb.',
            'منذ ذلك الحين أجد مفاتيحي فوراً.',
          ),
          Phrase(
            'Spontankäufe verkneife ich mir seit Januar.',
            'منذ يناير أمنع نفسي من الشراء المفاجئ.',
          ),
          Phrase(
            'Bücher aussortieren bringe ich nicht übers Herz.',
            'لا يطاوعني قلبي على التخلّص من الكتب.',
          ),
          Phrase(
            'Leere Räume wirken auf mich ungemütlich.',
            'الغرف الفارغة تبدو لي غير مريحة.',
          ),
          Phrase(
            'Gemeinsam genutzte Dinge spart man sich zu kaufen.',
            'الأشياء التي نستعملها معاً لا نحتاج إلى شرائها.',
          ),
          Phrase(
            'Zum Geburtstag wünsche ich mir Zeit statt Zeug.',
            'أتمنّى في عيد ميلادي وقتاً لا أشياء.',
          ),
          Phrase(
            'Auf dem Flohmarkt bekam ich dafür noch zweihundert Euro.',
            'حصلت مقابلها على مئتي يورو في سوق الأغراض القديمة.',
          ),
          Phrase(
            'Der Trend selbst ist längst ein Geschäft geworden.',
            'صارت هذه الموضة نفسها تجارة منذ زمن.',
          ),
        ],
        questions: [
          Phrase(
            'Sammeln Sie etwas, oder werfen Sie schnell weg?',
            'هل تجمع أشياء أم ترميها بسرعة؟',
          ),
          Phrase(
            'Welche drei Dinge würden Sie aus einem brennenden Haus retten?',
            'أي ثلاثة أشياء تنقذها من بيت يحترق؟',
          ),
          Phrase('Macht Einkaufen Sie glücklich?', 'هل يسعدك التسوّق؟'),
          Phrase(
            'Was schenken Sie jemandem, der schon alles hat?',
            'ماذا تهدي لمن لديه كل شيء؟',
          ),
          Phrase(
            'Ist ein einfaches Leben ein besseres Leben?',
            'هل الحياة البسيطة حياة أفضل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-mass-tourism',
    titleGerman: 'Zu viele Touristen',
    title: 'سيّاح أكثر من اللازم',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Hotelier Moser',
            'Zwölftausend Tagesgäste im August, das ist Rekord! Der ganze Ort lebt davon.',
            'اثنا عشر ألف زائر في اليوم في أغسطس، رقم قياسي! القرية كلّها تعيش من ذلك.',
          ),
          DialogueLine(
            'Frau Sahli',
            'Und wir Einheimischen kommen nicht mehr aus der eigenen Einfahrt heraus.',
            'ونحن أهل القرية لم نعد نستطيع أن نخرج من مدخل بيتنا.',
          ),
          DialogueLine(
            'Hotelier Moser',
            'Ohne die Gäste gäbe es hier weder Arzt noch Apotheke.',
            'من دون الزوّار لما كان هنا طبيب ولا صيدلية.',
          ),
          DialogueLine(
            'Frau Sahli',
            'Das bestreitet niemand. Aber meine Tochter findet keine Wohnung, weil alles an Urlauber vermietet wird.',
            'لا أحد ينكر ذلك. لكن ابنتي لا تجد شقّة لأن كل شيء يُؤجَّر للسيّاح.',
          ),
          DialogueLine(
            'Hotelier Moser',
            'Was wäre denn Ihr Vorschlag? Schranken aufstellen?',
            'وما اقتراحك إذن؟ أن نضع حواجز؟',
          ),
          DialogueLine(
            'Frau Sahli',
            'Parkplätze nur mit Reservierung und ein Bus vom Tal herauf. Wer übernachtet, hat Vorrang.',
            'مواقف سيارات بالحجز فقط، وحافلة من الوادي. ومن يبيت هنا له الأولوية.',
          ),
          DialogueLine(
            'Hotelier Moser',
            'Übernachtungsgäste bringen auch mehr ein. Das käme mir sogar entgegen.',
            'من يبيتون يأتون بمال أكثر أيضاً. بل إن ذلك يناسبني.',
          ),
          DialogueLine(
            'Frau Sahli',
            'Dann stellen wir es dem Gemeinderat zusammen vor. Das wird Eindruck machen.',
            'إذن نعرض ذلك معاً على المجلس البلدي. سيترك هذا أثراً.',
          ),
        ],
        phrases: [
          Phrase(
            'Für ein einziges Foto stehen sie zwei Stunden an.',
            'يقفون في الصفّ ساعتين من أجل صورة واحدة.',
          ),
          Phrase(
            'In der Nebensaison zeigt sich die Stadt von ihrer besten Seite.',
            'خارج الموسم تظهر المدينة في أجمل صورها.',
          ),
          Phrase(
            'Kreuzfahrtschiffe spucken morgens Tausende Menschen aus.',
            'تنزل السفن السياحية صباحاً آلاف الناس.',
          ),
          Phrase(
            'Souvenirläden haben den alten Buchladen verdrängt.',
            'أزاحت محلات التذكارات المكتبة القديمة.',
          ),
          Phrase(
            'Ein Eintrittsgeld für die Altstadt halte ich für übertrieben.',
            'أرى أن رسم دخول المدينة القديمة مبالغ فيه.',
          ),
          Phrase(
            'Wer die Sprache ein bisschen lernt, wird herzlicher empfangen.',
            'من يتعلّم اللغة قليلاً يُستقبل بحرارة أكبر.',
          ),
          Phrase(
            'Der Strand wird jede Nacht maschinell gereinigt.',
            'يُنظَّف الشاطئ كل ليلة بالآلات.',
          ),
          Phrase(
            'Abseits der bekannten Wege trifft man niemanden.',
            'بعيداً عن الطرق المعروفة لا يلتقي الإنسان بأحد.',
          ),
          Phrase(
            'Sogar das Trinkwasser wird im Hochsommer knapp.',
            'حتى ماء الشرب يقلّ في ذروة الصيف.',
          ),
          Phrase(
            'Reisen baut Vorurteile ab, sofern man hinsieht.',
            'السفر يزيل الأحكام المسبقة إذا نظر الإنسان جيداً.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Orte in Ihrem Land sind überlaufen?',
            'أي أماكن في بلدك مزدحمة بالسيّاح؟',
          ),
          Phrase(
            'Wie verhalten Sie sich als guter Gast in einem fremden Land?',
            'كيف تتصرّف كضيف جيد في بلد غريب؟',
          ),
          Phrase(
            'Dürfen beliebte Orte die Zahl der Besucher begrenzen?',
            'هل يحقّ للأماكن المحبوبة أن تحدّد عدد الزوّار؟',
          ),
          Phrase(
            'Welchen Geheimtipp aus Ihrer Region verraten Sie uns?',
            'أي مكان غير معروف من منطقتك تدلّنا عليه؟',
          ),
          Phrase(
            'Reisen Sie lieber mit Plan oder ins Blaue?',
            'هل تفضّل السفر بخطّة أم بلا تخطيط؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-modern-art',
    titleGerman: 'Ist das Kunst?',
    title: 'هل هذا فنّ؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Theodora',
            'Bleib mal hier stehen. Was siehst du auf diesem Bild?',
            'قف هنا قليلاً. ماذا ترى في هذه اللوحة؟',
          ),
          DialogueLine(
            'Rafik',
            'Eine weiße Leinwand mit einem Kratzer. Hat jemand vergessen, es fertigzumalen?',
            'قماشاً أبيض فيه خدش. هل نسي أحد أن يكمل الرسم؟',
          ),
          DialogueLine(
            'Theodora',
            'Der Kratzer ist die Idee. Die Künstlerin malte es in der Woche, als ihr Mann sie verließ.',
            'الخدش هو الفكرة. رسمتها الفنّانة في الأسبوع الذي تركها فيه زوجها.',
          ),
          DialogueLine(
            'Rafik',
            'Gut, jetzt tut sie mir leid. Aber muss man erst die Geschichte kennen, damit es wirkt?',
            'حسناً، الآن أشفق عليها. لكن هل يجب أن نعرف القصّة أوّلاً حتى تؤثّر فينا؟',
          ),
          DialogueLine(
            'Theodora',
            'Eine berechtigte Frage. Bei Musik verlangst du auch keine Erklärung.',
            'سؤال في محلّه. في الموسيقى لا تطلب أنت أيضاً تفسيراً.',
          ),
          DialogueLine(
            'Rafik',
            'Aber da höre ich, dass jemand etwas kann. Das hier hätte mein Neffe auch hinbekommen.',
            'لكني هناك أسمع أن أحداً يتقن شيئاً. أمّا هذه فكان ابن أختي يستطيعها أيضاً.',
          ),
          DialogueLine(
            'Theodora',
            'Hat er aber nicht. Immerhin diskutieren wir seit zehn Minuten darüber.',
            'لكنه لم يفعل. على الأقل نحن نتناقش فيها منذ عشر دقائق.',
          ),
          DialogueLine(
            'Rafik',
            'Stimmt, vor dem schönen Blumenbild bin ich nach zehn Sekunden weitergegangen.',
            'صحيح، أمام لوحة الأزهار الجميلة مشيت بعد عشر ثوانٍ.',
          ),
        ],
        phrases: [
          Phrase(
            'Das Werk löst in mir Unbehagen aus.',
            'يثير هذا العمل في نفسي ضيقاً.',
          ),
          Phrase(
            'Eine Reinigungskraft hielt die Installation für Müll.',
            'ظنّت عاملة تنظيف أن العمل الفنّي نفايات.',
          ),
          Phrase(
            'Die Versteigerung brachte elf Millionen ein.',
            'جلب المزاد أحد عشر مليوناً.',
          ),
          Phrase(
            'Zu Lebzeiten verkaufte er kaum ein Gemälde.',
            'لم يكد يبيع لوحة في حياته.',
          ),
          Phrase(
            'Kunst muss nicht gefallen, sie darf stören.',
            'لا يجب أن يعجب الفنّ، بل يجوز أن يزعج.',
          ),
          Phrase(
            'Jeder Betrachter nimmt etwas anderes wahr.',
            'كل ناظر يرى شيئاً مختلفاً.',
          ),
          Phrase(
            'Die Farben scheinen förmlich zu leuchten.',
            'تكاد الألوان تضيء.',
          ),
          Phrase(
            'Graffiti an Hauswänden sind für mich echte Volkskunst.',
            'الرسوم على جدران البيوت عندي فنّ شعبي حقيقي.',
          ),
          Phrase(
            'Mit dem Audioguide habe ich viel mehr verstanden.',
            'مع الدليل الصوتي فهمت أكثر بكثير.',
          ),
          Phrase(
            'Ohne staatliche Förderung müssten viele Museen schließen.',
            'من دون دعم الدولة لاضطرّت متاحف كثيرة إلى الإغلاق.',
          ),
        ],
        questions: [
          Phrase(
            'Was macht für Sie ein Bild zu Kunst?',
            'ما الذي يجعل الصورة فنّاً عندك؟',
          ),
          Phrase(
            'Welches Kunstwerk hat Sie einmal beeindruckt?',
            'أي عمل فنّي أثّر فيك يوماً؟',
          ),
          Phrase(
            'Sind Sie selbst in irgendeiner Weise kreativ?',
            'هل أنت مبدع بطريقة ما؟',
          ),
          Phrase(
            'Sollten Museen für alle gratis sein?',
            'هل ينبغي أن تكون المتاحف مجانية للجميع؟',
          ),
          Phrase(
            'Wie wichtig ist Kunstunterricht in der Schule?',
            'ما أهمّية حصص الفنّ في المدرسة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-theatre-review',
    titleGerman: 'Nach der Premiere',
    title: 'بعد العرض الأول',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Balthasar',
            'Grandios! Hamlet im Supermarkt, darauf muss man erst einmal kommen!',
            'رائع! هاملت في متجر كبير، من تخطر له مثل هذه الفكرة!',
          ),
          DialogueLine(
            'Khaoula',
            'Du fandest das gut? Ich habe die erste Stunde nur überlegt, warum er ständig Joghurt isst.',
            'هل أعجبك ذلك؟ قضيت الساعة الأولى أفكّر لماذا يأكل الزبادي طوال الوقت.',
          ),
          DialogueLine(
            'Balthasar',
            'Das steht für die Vergänglichkeit. Alles hat ein Verfallsdatum!',
            'هذا يرمز إلى الفناء. لكل شيء تاريخ انتهاء!',
          ),
          DialogueLine(
            'Khaoula',
            'Ach so. Und das Geschrei im zweiten Akt? Ich habe nur die Hälfte verstanden.',
            'هكذا إذن. والصراخ في الفصل الثاني؟ لم أفهم إلا النصف.',
          ),
          DialogueLine(
            'Balthasar',
            'Da gebe ich dir recht, das war übertrieben. Aber Ophelia! Hat sie dich nicht berührt?',
            'أوافقك هنا، كان ذلك مبالغاً فيه. لكن أوفيليا! ألم تؤثّر فيك؟',
          ),
          DialogueLine(
            'Khaoula',
            'Doch, sie war mit Abstand die Beste. Bei ihrem Lied war es im Saal totenstill.',
            'بلى، كانت الأفضل بفارق كبير. عند أغنيتها ساد القاعة صمت تامّ.',
          ),
          DialogueLine(
            'Balthasar',
            'Siehst du, dann hat sich der Abend ja gelohnt.',
            'أرأيت، إذن كانت الأمسية تستحقّ.',
          ),
          DialogueLine(
            'Khaoula',
            'Für die eine Szene schon. Nächstes Mal suche ich aus, und zwar eine Komödie.',
            'من أجل ذلك المشهد نعم. في المرّة القادمة أختار أنا، وستكون كوميديا.',
          ),
        ],
        phrases: [
          Phrase(
            'Das Publikum spendete minutenlang Beifall.',
            'صفّق الجمهور دقائق طويلة.',
          ),
          Phrase(
            'Einige verließen empört die Vorstellung.',
            'غادر بعضهم العرض غاضبين.',
          ),
          Phrase(
            'Das Bühnenbild bestand aus einem einzigen Stuhl.',
            'كان ديكور المسرح من كرسي واحد.',
          ),
          Phrase(
            'Die Kritik in der Zeitung fiel vernichtend aus.',
            'كان النقد في الصحيفة قاسياً جداً.',
          ),
          Phrase(
            'Klassiker müssen immer wieder neu gedeutet werden.',
            'يجب تفسير الأعمال الكلاسيكية من جديد دائماً.',
          ),
          Phrase(
            'Er blieb mitten im Monolog hängen.',
            'توقّف ونسي النصّ في وسط المونولوج.',
          ),
          Phrase(
            'Restkarten gibt es an der Abendkasse zum halben Preis.',
            'تُباع التذاكر المتبقية بنصف الثمن عند شبّاك المساء.',
          ),
          Phrase(
            'Unsere Laienspielgruppe probt im Gemeindesaal.',
            'تتدرّب فرقة الهواة عندنا في قاعة البلدية.',
          ),
          Phrase(
            'Kostüme und Musik passten hervorragend zusammen.',
            'كانت الملابس والموسيقى منسجمة بشكل ممتاز.',
          ),
          Phrase(
            'Ich brauche nach so einem Stück frische Luft.',
            'أحتاج بعد مسرحية كهذه إلى هواء نقيّ.',
          ),
        ],
        questions: [
          Phrase(
            'Welches Stück oder Konzert ist Ihnen in Erinnerung geblieben?',
            'أي مسرحية أو حفل بقي في ذاكرتك؟',
          ),
          Phrase(
            'Dürfen Regisseure alte Texte völlig verändern?',
            'هل يحقّ للمخرجين أن يغيّروا النصوص القديمة كلّياً؟',
          ),
          Phrase(
            'Würden Sie sich auf eine Bühne trauen?',
            'هل تجرؤ على الصعود إلى المسرح؟',
          ),
          Phrase(
            'Was tun Sie, wenn Ihnen eine Aufführung nicht gefällt?',
            'ماذا تفعل إذا لم يعجبك عرض؟',
          ),
          Phrase(
            'Welche Geschichte würden Sie auf die Bühne bringen?',
            'أي قصّة تقدّمها على المسرح؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-city-festival',
    titleGerman: 'Ein Fest für das ganze Viertel',
    title: 'حفلة للحيّ كلّه',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Margarethe',
            'Wir haben sieben Wochen und dreihundertachtzig Euro. Das ist sportlich.',
            'لدينا سبعة أسابيع وثلاثمئة وثمانون يورو. هذا تحدٍّ كبير.',
          ),
          DialogueLine(
            'Slim',
            'Die Straßensperrung habe ich schon beantragt. Uns fehlt noch eine Bühne.',
            'قدّمت طلب إغلاق الشارع. وما زالت تنقصنا منصّة.',
          ),
          DialogueLine(
            'Margarethe',
            'Der Spediteur aus Nummer neun könnte uns seinen Anhänger leihen.',
            'صاحب شركة النقل في الرقم تسعة يستطيع أن يعيرنا مقطورته.',
          ),
          DialogueLine(
            'Slim',
            'Genial! Und statt Essen zu kaufen, bringt jeder ein Gericht aus seiner Heimat mit.',
            'فكرة رائعة! وبدل شراء الأكل يحضر كل واحد طبقاً من بلده.',
          ),
          DialogueLine(
            'Margarethe',
            'Das Gesundheitsamt will aber wissen, was in den Speisen steckt.',
            'لكن مصلحة الصحّة تريد أن تعرف ما في الأطعمة.',
          ),
          DialogueLine(
            'Slim',
            'Dann malen die Kinder Schilder mit den Zutaten. So haben sie auch etwas zu tun.',
            'إذن يرسم الأطفال لافتات بالمكوّنات. هكذا يكون لديهم ما يفعلونه أيضاً.',
          ),
          DialogueLine(
            'Margarethe',
            'Und wer räumt nachts um elf die Bänke weg?',
            'ومن يرفع المقاعد في الحادية عشرة ليلاً؟',
          ),
          DialogueLine(
            'Slim',
            'Die, die am lautesten getanzt haben. Ich mache schon mal eine Liste!',
            'أولئك الذين رقصوا بأعلى صوت. سأعدّ القائمة من الآن!',
          ),
        ],
        phrases: [
          Phrase(
            'Bei Regen weichen wir in die Turnhalle aus.',
            'إذا أمطرت ننتقل إلى قاعة الرياضة.',
          ),
          Phrase(
            'Die Nachbarn sollten rechtzeitig Bescheid wissen.',
            'ينبغي أن يعرف الجيران في الوقت المناسب.',
          ),
          Phrase(
            'Eine Sambagruppe zog trommelnd durch die Gassen.',
            'سارت فرقة سامبا في الأزقّة وهي تقرع الطبول.',
          ),
          Phrase(
            'Der Erlös kommt dem Jugendzentrum zugute.',
            'يذهب الربح إلى مركز الشباب.',
          ),
          Phrase(
            'Örtliche Geschäfte haben Preise für die Tombola gestiftet.',
            'تبرّعت متاجر محلية بجوائز لليانصيب.',
          ),
          Phrase(
            'Um zweiundzwanzig Uhr muss die Musik leiser werden.',
            'في العاشرة ليلاً يجب خفض صوت الموسيقى.',
          ),
          Phrase('Ich melde mich freiwillig für den Grill.', 'أتطوّع للشواء.'),
          Phrase(
            'Leute, die sonst nur nicken, kamen ins Gespräch.',
            'تحدّث معاً ناس كانوا يكتفون بهزّ الرأس.',
          ),
          Phrase(
            'Die Lichterketten hat jemand in letzter Minute repariert.',
            'أصلح أحدهم سلاسل الأضواء في آخر دقيقة.',
          ),
          Phrase(
            'Ohne Versicherung dürfen wir gar nichts veranstalten.',
            'من دون تأمين لا يحقّ لنا أن ننظّم أي شيء.',
          ),
        ],
        questions: [
          Phrase(
            'Welches Fest würden Sie gern in Ihrer Straße feiern?',
            'أي حفلة تودّ أن تُقام في شارعك؟',
          ),
          Phrase(
            'Welche Aufgabe übernehmen Sie bei einer Feier am liebsten?',
            'أي مهمّة تفضّل أن تتولّاها في حفلة؟',
          ),
          Phrase(
            'Wie kommen Nachbarn besser miteinander in Kontakt?',
            'كيف يتقارب الجيران أكثر؟',
          ),
          Phrase(
            'Was darf auf einem gelungenen Fest nicht fehlen?',
            'ماذا لا ينبغي أن يغيب عن حفلة ناجحة؟',
          ),
          Phrase(
            'Welche öffentlichen Feste gibt es in Ihrer Heimatstadt?',
            'أي احتفالات عامة توجد في مدينتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-procrastination',
    titleGerman: 'Morgen fange ich an',
    title: 'غداً أبدأ',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Till',
            'Schau, wie die Fenster glänzen! Und den Backofen habe ich auch geschrubbt.',
            'انظري كيف تلمع النوافذ! ونظّفت الفرن أيضاً.',
          ),
          DialogueLine(
            'Farah',
            'Du putzt nie. Welche Arbeit müsstest du eigentlich gerade erledigen?',
            'أنت لا تنظّف أبداً. أي عمل كان عليك في الحقيقة أن تنجزه الآن؟',
          ),
          DialogueLine(
            'Till',
            'Meine Hausarbeit. Abgabe ist am Montag, und ich habe bisher eine Überschrift.',
            'بحثي الجامعي. موعد التسليم يوم الاثنين، وليس لديّ حتى الآن إلا عنوان.',
          ),
          DialogueLine(
            'Farah',
            'Was hält dich denn ab? Faulheit ist es ja offensichtlich nicht.',
            'وما الذي يمنعك؟ واضح أنه ليس الكسل.',
          ),
          DialogueLine(
            'Till',
            'Ich habe Angst, dass es schlecht wird. Also schreibe ich lieber gar nichts.',
            'أخاف أن يكون سيّئاً. لذلك أفضّل ألا أكتب شيئاً.',
          ),
          DialogueLine(
            'Farah',
            'Dann schreib absichtlich eine schlechte Seite. Fünfundzwanzig Minuten, danach Pause.',
            'إذن اكتب عمداً صفحة سيّئة. خمس وعشرون دقيقة، ثم استراحة.',
          ),
          DialogueLine(
            'Till',
            'Eine schlechte Seite schaffe ich garantiert. Bleibst du so lange hier?',
            'صفحة سيّئة أستطيعها بالتأكيد. هل تبقين هنا حتى أنتهي؟',
          ),
          DialogueLine(
            'Farah',
            'Klar, ich mache nebenbei meine Steuererklärung. Die schiebe ich seit Mai auf.',
            'طبعاً، وسأعمل في الأثناء إقراري الضريبي. أؤجّله منذ مايو.',
          ),
        ],
        phrases: [
          Phrase(
            'Ohne Termindruck bringe ich nichts zustande.',
            'بلا ضغط موعد لا أنجز شيئاً.',
          ),
          Phrase(
            'Das Schwerste erledige ich gleich morgens.',
            'أنجز أصعب شيء في الصباح مباشرة.',
          ),
          Phrase(
            'Große Aufgaben zerlege ich in winzige Schritte.',
            'أقسم المهامّ الكبيرة إلى خطوات صغيرة جداً.',
          ),
          Phrase(
            'Meine Liste wird länger statt kürzer.',
            'قائمتي تطول بدل أن تقصر.',
          ),
          Phrase(
            'Perfektionismus lähmt mehr, als er nützt.',
            'السعي إلى الكمال يشلّ أكثر مما ينفع.',
          ),
          Phrase(
            'Belohn dich, sobald du etwas geschafft hast.',
            'كافئ نفسك بمجرّد أن تنجز شيئاً.',
          ),
          Phrase(
            'Abends ärgere ich mich dann über mich selbst.',
            'ثم أغضب من نفسي في المساء.',
          ),
          Phrase(
            'Gemeinsam in der Bibliothek fällt es mir leichter.',
            'يسهل عليّ الأمر عندما نكون معاً في المكتبة.',
          ),
          Phrase(
            'Manche Probleme erledigen sich tatsächlich von allein.',
            'بعض المشاكل تُحلّ وحدها فعلاً.',
          ),
          Phrase(
            'Der Anfang ist getan, der Rest läuft fast von selbst.',
            'تمّت البداية، والباقي يسير وحده تقريباً.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Aufgaben schieben Sie am liebsten auf?',
            'أي مهامّ تؤجّلها أكثر من غيرها؟',
          ),
          Phrase(
            'Wie bringen Sie sich dazu, trotzdem anzufangen?',
            'كيف تجبر نفسك على أن تبدأ رغم ذلك؟',
          ),
          Phrase(
            'Arbeiten Sie besser unter Druck oder in Ruhe?',
            'هل تعمل أفضل تحت الضغط أم في هدوء؟',
          ),
          Phrase(
            'Zu welcher Tageszeit sind Sie besonders leistungsfähig?',
            'في أي وقت من اليوم يكون أداؤك أفضل؟',
          ),
          Phrase(
            'Was wollten Sie schon immer tun und haben es nie begonnen?',
            'ماذا أردت دائماً أن تفعل ولم تبدأه أبداً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-formal-you',
    titleGerman: 'Du oder Sie im Büro?',
    title: '«أنت» أم «حضرتك» في المكتب؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Herr Brandstetter',
            'Haben Sie die Rundmail gelesen? Ab Montag sollen sich alle duzen, sogar mit der Geschäftsführung!',
            'هل قرأت الرسالة العامة؟ ابتداءً من الاثنين على الجميع أن يستعملوا «أنت»، حتى مع الإدارة!',
          ),
          DialogueLine(
            'Frau Ouali',
            'Ja, ich freue mich darauf. In meiner alten Firma war das selbstverständlich.',
            'نعم، وأنا سعيدة بذلك. في شركتي القديمة كان ذلك أمراً عادياً.',
          ),
          DialogueLine(
            'Herr Brandstetter',
            'Ich arbeite hier seit achtundzwanzig Jahren. Ein „Sie“ bedeutet für mich Respekt.',
            'أعمل هنا منذ ثمانٍ وعشرين سنة. صيغة «حضرتك» تعني الاحترام عندي.',
          ),
          DialogueLine(
            'Frau Ouali',
            'Den zeigt man doch durch sein Verhalten. Man kann auch höflich beleidigen.',
            'الاحترام يظهر في السلوك. ويمكن للإنسان أن يهين بأدب أيضاً.',
          ),
          DialogueLine(
            'Herr Brandstetter',
            'Mag sein. Aber eine Kündigung per „Du“ fände ich geradezu zynisch.',
            'ربّما. لكن رسالة فصل بصيغة «أنت» أراها استهزاءً.',
          ),
          DialogueLine(
            'Frau Ouali',
            'Ein guter Punkt. Vielleicht sollte es freiwillig bleiben.',
            'ملاحظة جيدة. ربّما ينبغي أن يبقى الأمر اختيارياً.',
          ),
          DialogueLine(
            'Herr Brandstetter',
            'Damit könnte ich mich anfreunden. Mit Ihnen würde ich ja sogar gern.',
            'أستطيع أن أتقبّل ذلك. بل إني معك أودّ ذلك فعلاً.',
          ),
          DialogueLine(
            'Frau Ouali',
            'Dann fangen wir doch an: Ich bin Nesrine.',
            'إذن لنبدأ: أنا نسرين.',
          ),
        ],
        phrases: [
          Phrase(
            'Im Zweifel sieze ich lieber einmal zu viel.',
            'عند الشكّ أفضّل أن أستعمل صيغة الاحترام أكثر من اللازم.',
          ),
          Phrase(
            'Das Angebot geht traditionell vom Älteren aus.',
            'جرت العادة أن يأتي العرض من الأكبر سنّاً.',
          ),
          Phrase(
            'Unter Sportlern duzt man sich automatisch.',
            'بين الرياضيين يستعمل الناس «أنت» تلقائياً.',
          ),
          Phrase(
            'Im Englischen gibt es dieses Problem nicht.',
            'في الإنجليزية لا توجد هذه المشكلة.',
          ),
          Phrase(
            'Ein Kellner hat mich einfach mit Vornamen angesprochen.',
            'خاطبني نادل باسمي الأول مباشرة.',
          ),
          Phrase(
            'Die förmliche Anrede schafft eine gesunde Distanz.',
            'المخاطبة الرسمية تخلق مسافة صحّية.',
          ),
          Phrase(
            'Vor Kunden bleiben wir trotzdem beim Nachnamen.',
            'أمام الزبائن نبقى مع ذلك على اسم العائلة.',
          ),
          Phrase(
            'Anfangs vertat ich mich ständig.',
            'في البداية كنت أخطئ دائماً.',
          ),
          Phrase(
            'Einmal angeboten, kann man es kaum zurücknehmen.',
            'متى عُرض ذلك يصعب التراجع عنه.',
          ),
          Phrase(
            'In Schweden duzt man sogar den Minister.',
            'في السويد يخاطب الناس حتى الوزير بصيغة «أنت».',
          ),
        ],
        questions: [
          Phrase(
            'Wie zeigt man in Ihrer Sprache Respekt?',
            'كيف تعبّر عن الاحترام في لغتك؟',
          ),
          Phrase(
            'Wen würden Sie niemals duzen?',
            'من لا تخاطبه أبداً بصيغة «أنت»؟',
          ),
          Phrase(
            'Haben Sie bei der Anrede schon einmal einen Fehler gemacht?',
            'هل أخطأت مرّة في مخاطبة أحد؟',
          ),
          Phrase(
            'Verändert die Anrede das Arbeitsklima?',
            'هل تغيّر طريقة المخاطبة جوّ العمل؟',
          ),
          Phrase(
            'Wie möchten Sie von Fremden angesprochen werden?',
            'كيف تودّ أن يخاطبك الغرباء؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-humour',
    titleGerman: 'Darüber lacht man hier?',
    title: 'هل يضحك الناس هنا من هذا؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Knut',
            'Warum hat gestern bei meinem Witz keiner gelacht außer mir?',
            'لماذا لم يضحك أحد أمس من نكتتي غيري؟',
          ),
          DialogueLine(
            'Sabrina',
            'Weil du dabei ein Gesicht gemacht hast wie bei einer Beerdigung. Wir wussten nicht, dass es ein Witz war.',
            'لأن وجهك كان كأنك في جنازة. لم نعرف أنها نكتة.',
          ),
          DialogueLine(
            'Knut',
            'Das ist norddeutscher Humor! Je trockener, desto besser.',
            'هذه نكتة شمال ألمانيا! كلما كانت أجفّ كانت أفضل.',
          ),
          DialogueLine(
            'Sabrina',
            'Bei uns erzählt man mit Händen, Füßen und drei Stimmen.',
            'عندنا نحكي بالأيدي والأرجل وبثلاثة أصوات.',
          ),
          DialogueLine(
            'Knut',
            'Gibt es Themen, über die man bei euch keine Scherze macht?',
            'هل هناك مواضيع لا تمزحون فيها عندكم؟',
          ),
          DialogueLine(
            'Sabrina',
            'Über die Mutter eines anderen zum Beispiel. Da hört der Spaß sofort auf.',
            'عن أمّ شخص آخر مثلاً. هنا ينتهي المزاح فوراً.',
          ),
          DialogueLine(
            'Knut',
            'Gut zu wissen. Und worüber lacht deine Familie am lautesten?',
            'من الجيد أن أعرف. ومن ماذا تضحك عائلتك أكثر؟',
          ),
          DialogueLine(
            'Sabrina',
            'Ganz ehrlich? Über meine Geschichten von deutschen Mülltonnen.',
            'بكل صراحة؟ من قصصي عن حاويات القمامة الألمانية.',
          ),
        ],
        phrases: [
          Phrase(
            'Wortspiele verstehe ich erst mit Verzögerung.',
            'لا أفهم التلاعب بالكلمات إلا متأخّراً.',
          ),
          Phrase(
            'Über sich selbst lachen zu können ist eine Stärke.',
            'القدرة على الضحك من النفس قوّة.',
          ),
          Phrase(
            'Er zieht mich gern mit meinem Akzent auf.',
            'يحبّ أن يمازحني بسبب لهجتي.',
          ),
          Phrase(
            'Ironie geht in schriftlichen Nachrichten schnell verloren.',
            'تضيع السخرية بسرعة في الرسائل المكتوبة.',
          ),
          Phrase(
            'Dieser Kabarettist nimmt alle Parteien aufs Korn.',
            'هذا الفنّان الساخر ينتقد كل الأحزاب.',
          ),
          Phrase(
            'Auf Kosten Schwächerer mache ich keine Scherze.',
            'لا أمزح على حساب من هم أضعف.',
          ),
          Phrase(
            'Mir sind vor Lachen die Tränen gekommen.',
            'دمعت عيناي من الضحك.',
          ),
          Phrase(
            'Die Pointe habe ich leider vergessen.',
            'نسيت للأسف خاتمة النكتة.',
          ),
          Phrase(
            'Humor hilft, peinliche Momente zu überstehen.',
            'الفكاهة تساعد على تجاوز اللحظات المحرجة.',
          ),
          Phrase(
            'Manche Witze lassen sich einfach nicht übersetzen.',
            'بعض النكت لا يمكن ترجمتها ببساطة.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Art von Humor gefällt Ihnen?',
            'أي نوع من الفكاهة يعجبك؟',
          ),
          Phrase(
            'Wann haben Sie zum letzten Mal Tränen gelacht?',
            'متى ضحكت آخر مرّة حتى البكاء؟',
          ),
          Phrase(
            'Welche Klischees über Deutsche haben sich für Sie bestätigt?',
            'أي أفكار شائعة عن الألمان وجدتها صحيحة؟',
          ),
          Phrase('Darf Satire alles?', 'هل يحقّ للسخرية أن تقول كل شيء؟'),
          Phrase(
            'Können Sie einen Witz aus Ihrer Heimat erzählen?',
            'هل تستطيع أن تحكي نكتة من بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-office-romance',
    titleGerman: 'Verliebt in den Kollegen',
    title: 'الوقوع في حبّ زميل',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Pauline',
            'Kannst du schweigen? Lukas und ich sind seit drei Wochen ein Paar.',
            'هل تستطيع أن تكتم سرّاً؟ أنا ولوكاس معاً منذ ثلاثة أسابيع.',
          ),
          DialogueLine(
            'Achraf',
            'Lukas aus der Buchhaltung? Ich habe mich schon gewundert, warum du ständig Belege vorbeibringst.',
            'لوكاس من المحاسبة؟ كنت أتعجّب لماذا تحملين إليه الفواتير دائماً.',
          ),
          DialogueLine(
            'Pauline',
            'Ist es so offensichtlich? Wir wollten es eigentlich geheim halten.',
            'هل الأمر واضح إلى هذه الدرجة؟ كنّا نريد أن نبقيه سرّاً.',
          ),
          DialogueLine(
            'Achraf',
            'Verboten ist es nicht. Heikel würde es nur, wenn er dein Vorgesetzter wäre.',
            'ليس ممنوعاً. ولا يصبح حسّاساً إلا إذا كان رئيسك.',
          ),
          DialogueLine(
            'Pauline',
            'Er wechselt im Sommer in unsere Abteilung und wird vielleicht Teamleiter.',
            'ينتقل في الصيف إلى قسمنا وقد يصبح رئيس الفريق.',
          ),
          DialogueLine(
            'Achraf',
            'Dann würde ich es vorher selbst ansprechen, bevor die Gerüchteküche brodelt.',
            'إذن أنصحك أن تتحدّثي أنت في الأمر قبل أن تنتشر الإشاعات.',
          ),
          DialogueLine(
            'Pauline',
            'Und wenn es nicht hält? Dann sehe ich ihn trotzdem jeden Tag.',
            'وإذا لم تدم العلاقة؟ عندها أراه كل يوم رغم ذلك.',
          ),
          DialogueLine(
            'Achraf',
            'Das Risiko gehört dazu. Meine Eltern haben sich übrigens in der Kantine kennengelernt.',
            'المخاطرة جزء من ذلك. وبالمناسبة تعارف والداي في مطعم الشركة.',
          ),
        ],
        phrases: [
          Phrase(
            'Am Arbeitsplatz verhalten wir uns rein beruflich.',
            'نتصرّف في مكان العمل بشكل مهني بحت.',
          ),
          Phrase(
            'Getuschel im Flur ist mir unangenehm.',
            'يزعجني الهمس في الممرّ.',
          ),
          Phrase(
            'Gemeinsame Pausen fallen allen auf.',
            'الاستراحات المشتركة يلاحظها الجميع.',
          ),
          Phrase(
            'Der Betriebsrat sieht darin kein Problem.',
            'لا يرى مجلس العمّال مشكلة في ذلك.',
          ),
          Phrase(
            'Nach der Trennung ließ sie sich versetzen.',
            'بعد الانفصال طلبت نقلها.',
          ),
          Phrase(
            'Bevorzugung wäre den anderen gegenüber unfair.',
            'المحاباة تكون ظلماً للآخرين.',
          ),
          Phrase(
            'Wir reden abends viel zu oft über die Firma.',
            'نتحدّث في المساء عن الشركة أكثر من اللازم.',
          ),
          Phrase(
            'Ein Nein muss man ohne Wenn und Aber akzeptieren.',
            'يجب قبول «لا» من دون أي شرط.',
          ),
          Phrase(
            'Privates und Dienstliches trenne ich strikt.',
            'أفصل تماماً بين الأمور الشخصية والمهنية.',
          ),
          Phrase(
            'Bei der Weihnachtsfeier hat es zwischen ihnen gefunkt.',
            'بدأت الشرارة بينهما في حفل عيد الميلاد.',
          ),
        ],
        questions: [
          Phrase(
            'Wie eng sollten Kollegen Ihrer Ansicht nach befreundet sein?',
            'إلى أي حدّ ينبغي أن يكون الزملاء أصدقاء في رأيك؟',
          ),
          Phrase(
            'Wo lernen sich Paare in Ihrem Land kennen?',
            'أين يتعارف الأزواج في بلدك؟',
          ),
          Phrase(
            'Was darf ein Chef über das Privatleben der Mitarbeiter wissen?',
            'ماذا يحقّ للمدير أن يعرف عن حياة الموظّفين الخاصة؟',
          ),
          Phrase(
            'Können Sie ein Geheimnis gut für sich behalten?',
            'هل تستطيع أن تحفظ السرّ جيداً؟',
          ),
          Phrase(
            'Wie verhält man sich nach einer Trennung respektvoll?',
            'كيف يتصرّف الإنسان باحترام بعد الانفصال؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-crowdfunding',
    titleGerman: 'Geld von vielen für eine Idee',
    title: 'مال من كثيرين لفكرة واحدة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Henrike',
            'Du willst also zwanzigtausend Euro bei Fremden im Netz einsammeln?',
            'إذن تريد أن تجمع عشرين ألف يورو من غرباء على الإنترنت؟',
          ),
          DialogueLine(
            'Skander',
            'Ja, für ein Café, in dem Großmütter backen. Die Bank hat nur gelächelt.',
            'نعم، لمقهى تخبز فيه الجدّات. البنك اكتفى بالابتسام.',
          ),
          DialogueLine(
            'Henrike',
            'Die Idee ist herzerwärmend. Was bekommen die Unterstützer dafür?',
            'فكرة تدفئ القلب. وماذا يحصل عليه الداعمون مقابل ذلك؟',
          ),
          DialogueLine(
            'Skander',
            'Ab zehn Euro ein Rezept, ab hundert einen Backkurs bei Oma Inge.',
            'من عشرة يورو وصفة، ومن مئة دورة خبز مع الجدّة إنغه.',
          ),
          DialogueLine(
            'Henrike',
            'Fantastisch! Die ersten achtundvierzig Stunden sind entscheidend. Wer macht sofort mit?',
            'رائع! أول ثمانٍ وأربعين ساعة حاسمة. من يشارك فوراً؟',
          ),
          DialogueLine(
            'Skander',
            'Ungefähr sechzig Bekannte haben es mir fest zugesagt.',
            'وعدني نحو ستّين من معارفي وعداً أكيداً.',
          ),
          DialogueLine(
            'Henrike',
            'Und was passiert, wenn du die Summe nicht erreichst?',
            'وماذا يحدث إذا لم تصل إلى المبلغ؟',
          ),
          DialogueLine(
            'Skander',
            'Dann erhalten alle ihr Geld zurück, und ich fange mit einem Stand auf dem Markt an.',
            'عندها يستردّ الجميع مالهم، وأبدأ بطاولة في السوق.',
          ),
        ],
        phrases: [
          Phrase(
            'Ein kurzes Video überzeugt mehr als lange Texte.',
            'فيديو قصير يقنع أكثر من نصوص طويلة.',
          ),
          Phrase(
            'Vier von zehn Projekten scheitern.',
            'أربعة مشاريع من عشرة تفشل.',
          ),
          Phrase(
            'Halte deine Unterstützer regelmäßig auf dem Laufenden.',
            'أبقِ داعميك على اطّلاع بانتظام.',
          ),
          Phrase(
            'Die Lieferung verspätete sich um acht Monate.',
            'تأخّر التسليم ثمانية أشهر.',
          ),
          Phrase(
            'Betrüger nutzen die Gutmütigkeit der Leute aus.',
            'يستغلّ المحتالون طيبة الناس.',
          ),
          Phrase(
            'So testet man gleichzeitig, ob Bedarf besteht.',
            'هكذا نختبر في الوقت نفسه هل هناك حاجة.',
          ),
          Phrase(
            'Ich habe eine Fahrradbrücke mit fünfzig Euro unterstützt.',
            'دعمت جسراً للدراجات بخمسين يورو.',
          ),
          Phrase(
            'Jeder Beitrag zählt, wie klein er auch sein mag.',
            'كل مساهمة لها قيمتها مهما كانت صغيرة.',
          ),
          Phrase(
            'Von der Summe gehen noch Gebühren ab.',
            'تُخصم من المبلغ رسوم أيضاً.',
          ),
          Phrase(
            'Aus Unterstützern wurden treue Stammgäste.',
            'صار الداعمون زبائن أوفياء.',
          ),
        ],
        questions: [
          Phrase(
            'Für welche Idee würden Sie selbst Geld geben?',
            'لأي فكرة تعطي أنت مالاً؟',
          ),
          Phrase(
            'Welches Geschäft fehlt in Ihrem Stadtteil?',
            'أي متجر ينقص حيّك؟',
          ),
          Phrase(
            'Woran erkennen Sie, ob ein Projekt seriös ist?',
            'كيف تعرف أن المشروع جدّي؟',
          ),
          Phrase(
            'Bitten Sie leicht andere um Unterstützung?',
            'هل يسهل عليك أن تطلب الدعم من الآخرين؟',
          ),
          Phrase(
            'Was würden Sie als Belohnung für Ihre Unterstützer anbieten?',
            'ماذا تعرض مكافأة لداعميك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-mountain-rescue',
    titleGerman: 'Mit Turnschuhen auf den Gipfel',
    title: 'إلى القمّة بحذاء رياضي',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Bergretter Xaver',
            'Gestern haben wir zwei Studenten vom Grat geholt. In Turnschuhen, bei Neuschnee!',
            'أمس أنزلنا طالبين من حافة الجبل. بأحذية رياضية وفي ثلج جديد!',
          ),
          DialogueLine(
            'Ghada',
            'Unfassbar. Kommt so etwas häufig vor?',
            'لا يُصدَّق. هل يحدث ذلك كثيراً؟',
          ),
          DialogueLine(
            'Bergretter Xaver',
            'Immer öfter. Sie sehen ein hübsches Bild im Netz und laufen einfach los.',
            'أكثر فأكثر. يرون صورة جميلة على الإنترنت وينطلقون ببساطة.',
          ),
          DialogueLine(
            'Ghada',
            'Müssen die Leute den Einsatz wenigstens selbst bezahlen?',
            'هل عليهم على الأقل أن يدفعوا ثمن عملية الإنقاذ؟',
          ),
          DialogueLine(
            'Bergretter Xaver',
            'Meistens ja, ein Hubschrauber kostet schnell viertausend Euro. Aber wir fragen nie vorher.',
            'غالباً نعم، فالمروحية تكلّف بسرعة أربعة آلاف يورو. لكننا لا نسأل أبداً قبل ذلك.',
          ),
          DialogueLine(
            'Ghada',
            'Und Sie selbst? Sie riskieren Ihr Leben und bekommen nicht einmal Lohn.',
            'وأنت؟ تخاطر بحياتك ولا تحصل حتى على أجر.',
          ),
          DialogueLine(
            'Bergretter Xaver',
            'Mich hat man mit siebzehn aus einer Spalte gezogen. Seither gebe ich etwas zurück.',
            'أخرجوني في السابعة عشرة من شقّ في الجليد. ومنذ ذلك الحين أردّ الجميل.',
          ),
          DialogueLine(
            'Ghada',
            'Das nötigt mir Respekt ab. Ich kaufe morgen richtige Wanderschuhe, versprochen.',
            'هذا يفرض عليّ احترامك. سأشتري غداً حذاء جبال حقيقياً، أعدك.',
          ),
        ],
        phrases: [
          Phrase(
            'Vor dem Aufbruch prüfe ich den Lawinenbericht.',
            'قبل الانطلاق أراجع تقرير الانهيارات الثلجية.',
          ),
          Phrase(
            'Das Wetter schlägt in den Bergen blitzschnell um.',
            'يتغيّر الطقس في الجبال بسرعة البرق.',
          ),
          Phrase('Umkehren ist keine Schande.', 'العودة ليست عيباً.'),
          Phrase(
            'Hinterlassen Sie in der Hütte Ihre geplante Route.',
            'اتركوا في الكوخ الجبلي مساركم المخطّط.',
          ),
          Phrase(
            'Der Hund spürte den Verschütteten nach zwanzig Minuten auf.',
            'عثر الكلب على المطمور بعد عشرين دقيقة.',
          ),
          Phrase(
            'Ihr Handyakku war natürlich leer.',
            'كانت بطارية هاتفهم فارغة طبعاً.',
          ),
          Phrase(
            'Oben auf dem Gipfel verstummen alle.',
            'على القمّة يصمت الجميع.',
          ),
          Phrase(
            'Leichtsinn und Mut werden oft verwechselt.',
            'كثيراً ما يخلط الناس بين التهوّر والشجاعة.',
          ),
          Phrase(
            'Mit einer Mitgliedschaft im Alpenverein ist man versichert.',
            'من ينتسب إلى نادي الجبال يكون مؤمَّناً.',
          ),
          Phrase(
            'Bei Gewitter runter vom Grat, und zwar sofort!',
            'عند العاصفة الرعدية انزلوا من الحافة، وفوراً!',
          ),
        ],
        questions: [
          Phrase(
            'Welches Risiko gehen Sie bewusst ein?',
            'أي مخاطرة تقبلها عن قصد؟',
          ),
          Phrase(
            'Wer sollte die Rettung leichtsinniger Menschen bezahlen?',
            'من ينبغي أن يدفع ثمن إنقاذ المتهوّرين؟',
          ),
          Phrase(
            'Zieht es Sie eher in die Berge oder ans Meer?',
            'هل يجذبك الجبل أم البحر؟',
          ),
          Phrase(
            'Haben Sie sich schon einmal verlaufen?',
            'هل ضللت طريقك مرّة؟',
          ),
          Phrase(
            'Warum arbeiten Menschen freiwillig in gefährlichen Situationen?',
            'لماذا يعمل بعض الناس متطوّعين في مواقف خطيرة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-fasting-trends',
    titleGerman: 'Jeden Monat eine neue Diät',
    title: 'كل شهر حمية جديدة',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Cordula',
            'Nach achtzehn Uhr esse ich nichts mehr, und Kohlenhydrate sind gestrichen.',
            'بعد السادسة مساءً لا آكل شيئاً، وألغيت النشويات.',
          ),
          DialogueLine(
            'Wassim',
            'War letzten Monat nicht Obst verboten?',
            'ألم تكن الفواكه ممنوعة في الشهر الماضي؟',
          ),
          DialogueLine(
            'Cordula',
            'Das war eine andere Methode. Diese hier empfiehlt eine Ärztin mit Millionenpublikum.',
            'كانت تلك طريقة أخرى. أمّا هذه فتنصح بها طبيبة لها جمهور بالملايين.',
          ),
          DialogueLine(
            'Wassim',
            'Und zufällig verkauft sie auch die passenden Pülverchen, nehme ich an.',
            'وأفترض أنها تبيع بالصدفة المساحيق المناسبة أيضاً.',
          ),
          DialogueLine(
            'Cordula',
            'Na ja, ein Starterpaket für neunundfünfzig Euro. Wie machst du es eigentlich?',
            'يعني، حزمة البداية بتسعة وخمسين يورو. وكيف تفعل أنت؟',
          ),
          DialogueLine(
            'Wassim',
            'Ich koche mit frischen Zutaten, esse langsam und höre auf, wenn ich satt bin.',
            'أطبخ بمكوّنات طازجة وآكل ببطء وأتوقّف عندما أشبع.',
          ),
          DialogueLine(
            'Cordula',
            'Das klingt verdächtig einfach.',
            'هذا يبدو سهلاً على نحو يثير الشكّ.',
          ),
          DialogueLine(
            'Wassim',
            'Ist es auch. Setz dich, es gibt Linseneintopf mit Brot. Ja, mit Brot!',
            'وهو كذلك. اجلسي، لدينا يخنة عدس مع خبز. نعم، مع خبز!',
          ),
        ],
        phrases: [
          Phrase(
            'Nach drei Wochen hatte ich alles wieder drauf.',
            'بعد ثلاثة أسابيع عاد وزني كما كان.',
          ),
          Phrase(
            'Der Körper gewöhnt sich an regelmäßige Mahlzeiten.',
            'يتعوّد الجسم على الوجبات المنتظمة.',
          ),
          Phrase(
            'Während des Ramadan verändert sich mein ganzer Rhythmus.',
            'في رمضان يتغيّر إيقاع حياتي كلّه.',
          ),
          Phrase(
            'Schönheitsideale setzen besonders junge Leute unter Druck.',
            'معايير الجمال تضغط خاصة على الشباب.',
          ),
          Phrase(
            'Sie verträgt keine Milchprodukte.',
            'جسمها لا يتحمّل منتجات الحليب.',
          ),
          Phrase(
            'Heißhunger überkommt mich immer nachts.',
            'تأتيني رغبة شديدة في الأكل ليلاً دائماً.',
          ),
          Phrase(
            'Nahrungsergänzung ist für Gesunde meist unnötig.',
            'المكمّلات الغذائية غير ضرورية غالباً للأصحّاء.',
          ),
          Phrase(
            'Essen soll Freude machen und nicht Schuldgefühle.',
            'ينبغي أن يعطي الأكل فرحاً لا شعوراً بالذنب.',
          ),
          Phrase(
            'Verlässliche Tipps gibt die Ernährungsberatung der Kasse.',
            'يعطي مستشار التغذية في صندوق التأمين نصائح موثوقة.',
          ),
          Phrase(
            'Gemüse vom Markt hält sich deutlich länger.',
            'خضار السوق تبقى صالحة مدّة أطول بكثير.',
          ),
        ],
        questions: [
          Phrase(
            'Welchen Ernährungstrend halten Sie für Unsinn?',
            'أي موضة في التغذية تراها سخيفة؟',
          ),
          Phrase(
            'Haben Sie schon einmal freiwillig gefastet?',
            'هل صمت مرّة باختيارك؟',
          ),
          Phrase(
            'Was bedeutet gesundes Essen für Sie persönlich?',
            'ماذا يعني الأكل الصحّي عندك شخصياً؟',
          ),
          Phrase(
            'Woher beziehen Sie Ihr Wissen über Ernährung?',
            'من أين تأخذ معلوماتك عن التغذية؟',
          ),
          Phrase(
            'Essen Sie anders, wenn Sie allein sind?',
            'هل تأكل بشكل مختلف عندما تكون وحدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-anglicisms',
    titleGerman: 'Meeting, Deadline, Feedback',
    title: 'كلمات إنجليزية في الألمانية',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Gottlieb',
            '„Wir müssen das Meeting canceln.“ Warum sagt keiner mehr, dass eine Besprechung ausfällt?',
            '«نلغي الاجتماع» بكلمات إنجليزية! لماذا لم يعد أحد يقول إن الاجتماع لن يُعقد بالألمانية؟',
          ),
          DialogueLine(
            'Amira',
            'Weil es kürzer ist. Mir haben solche Wörter am Anfang sogar geholfen.',
            'لأنه أقصر. بل إن هذه الكلمات ساعدتني في البداية.',
          ),
          DialogueLine(
            'Gottlieb',
            'Aber unsere schöne Sprache verarmt doch dabei!',
            'لكن لغتنا الجميلة تفتقر بذلك!',
          ),
          DialogueLine(
            'Amira',
            'Früher hat man sich über französische Wörter beschwert. „Portemonnaie“ stört heute niemanden mehr.',
            'في الماضي كان الناس يشتكون من الكلمات الفرنسية. كلمة «محفظة» الفرنسية لا تزعج أحداً اليوم.',
          ),
          DialogueLine(
            'Gottlieb',
            'Da hast du mich erwischt. Ich sage sogar „Trottoir“.',
            'لقد غلبتني هنا. فأنا أقول حتى كلمة الرصيف بالفرنسية.',
          ),
          DialogueLine(
            'Amira',
            'Siehst du! Schwierig finde ich nur, wenn man damit wichtig klingen will.',
            'أرأيت! أجد الأمر مزعجاً فقط عندما يريد أحد أن يبدو مهمّاً.',
          ),
          DialogueLine(
            'Gottlieb',
            'Genau, wie auf dem Amt, wenn der Schalter plötzlich „Service-Point“ heißt.',
            'بالضبط، كما في المصلحة عندما يصبح للشبّاك فجأة اسم إنجليزي.',
          ),
          DialogueLine(
            'Amira',
            'Darin sind wir uns einig. Also, kommst du mit zum Lunch? Entschuldigung, zum Mittagessen!',
            'نحن متّفقان في ذلك. إذن هل تأتي معي إلى الغداء؟ عفواً، قلتها بالإنجليزية!',
          ),
        ],
        phrases: [
          Phrase(
            'Eine lebendige Sprache verändert sich ununterbrochen.',
            'اللغة الحيّة تتغيّر بلا توقّف.',
          ),
          Phrase(
            'Meine Enkelin verstehe ich nur noch mit Wörterbuch.',
            'لم أعد أفهم حفيدتي إلا بقاموس.',
          ),
          Phrase(
            'Für manche Begriffe existiert kein passendes deutsches Wort.',
            'لبعض المفاهيم لا توجد كلمة ألمانية مناسبة.',
          ),
          Phrase(
            'Dialekte verschwinden schneller als gedacht.',
            'تختفي اللهجات أسرع مما كنّا نظنّ.',
          ),
          Phrase(
            'Was die Jugend heute sagt, steht morgen im Lexikon.',
            'ما يقوله الشباب اليوم يوجد غداً في القاموس.',
          ),
          Phrase(
            'Verständlichkeit geht für mich vor Reinheit.',
            'الوضوح عندي قبل نقاء اللغة.',
          ),
          Phrase(
            'Im Arabischen mischen wir ebenfalls mehrere Sprachen.',
            'في العربية نخلط نحن أيضاً عدّة لغات.',
          ),
          Phrase(
            'Behördendeutsch müsste dringend vereinfacht werden.',
            'يجب تبسيط لغة الإدارات بسرعة.',
          ),
          Phrase(
            '„Kindergarten“ hat es umgekehrt ins Englische geschafft.',
            'وبالعكس دخلت كلمة «روضة» الألمانية إلى الإنجليزية.',
          ),
          Phrase(
            'Wörter prägen, wie wir die Welt sehen.',
            'الكلمات تشكّل نظرتنا إلى العالم.',
          ),
        ],
        questions: [
          Phrase(
            'Welches deutsche Wort klingt in Ihren Ohren komisch?',
            'أي كلمة ألمانية يبدو صوتها غريباً لأذنك؟',
          ),
          Phrase(
            'Welche Fremdwörter benutzt man in Ihrer Muttersprache?',
            'أي كلمات أجنبية تُستعمل في لغتك الأم؟',
          ),
          Phrase(
            'Sprechen junge Leute in Ihrer Heimat anders als alte?',
            'هل يتكلّم الشباب في بلدك بشكل مختلف عن الكبار؟',
          ),
          Phrase(
            'Sollte man eine Sprache vor Einflüssen schützen?',
            'هل ينبغي حماية اللغة من التأثيرات؟',
          ),
          Phrase(
            'Wechseln Sie im Gespräch manchmal die Sprache?',
            'هل تغيّر اللغة أحياناً في أثناء الحديث؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-train-delay',
    titleGerman: 'Geld zurück nach der Verspätung',
    title: 'استرداد المال بعد التأخير',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Mitarbeiter Holm',
            'Wie kann ich Ihnen weiterhelfen? Sie wirken ziemlich aufgebracht.',
            'كيف أستطيع أن أساعدك؟ تبدين منزعجة جداً.',
          ),
          DialogueLine(
            'Frau Dridi',
            'Das bin ich auch. Mein Zug kam mit drei Stunden Verspätung an, und ich habe ein Vorstellungsgespräch verpasst.',
            'وأنا كذلك. وصل قطاري متأخّراً ثلاث ساعات، وفاتتني مقابلة عمل.',
          ),
          DialogueLine(
            'Mitarbeiter Holm',
            'Das tut mir aufrichtig leid. Ab zwei Stunden erstatten wir die Hälfte des Fahrpreises.',
            'يؤسفني ذلك بصدق. من ساعتين نعيد نصف ثمن التذكرة.',
          ),
          DialogueLine(
            'Frau Dridi',
            'Nur die Hälfte? Und wer ersetzt mir das Taxi für siebenundvierzig Euro?',
            'النصف فقط؟ ومن يعوّضني عن سيارة الأجرة بسبعة وأربعين يورو؟',
          ),
          DialogueLine(
            'Mitarbeiter Holm',
            'Haben Sie die Quittung aufgehoben? Nach Mitternacht übernehmen wir solche Kosten.',
            'هل احتفظت بالإيصال؟ بعد منتصف الليل نتحمّل مثل هذه المصاريف.',
          ),
          DialogueLine(
            'Frau Dridi',
            'Hier ist sie. Könnten Sie mir außerdem die Verspätung bescheinigen? Für den Arbeitgeber.',
            'ها هو. وهل يمكنك أيضاً أن تعطيني شهادة بالتأخير؟ من أجل ربّ العمل.',
          ),
          DialogueLine(
            'Mitarbeiter Holm',
            'Selbstverständlich, mit Stempel. Vielleicht gibt man Ihnen einen neuen Termin.',
            'طبعاً، مع ختم. ربّما يعطونك موعداً جديداً.',
          ),
          DialogueLine(
            'Frau Dridi',
            'Das hoffe ich. Vielen Dank, Sie waren der erste freundliche Mensch heute.',
            'أرجو ذلك. شكراً جزيلاً، كنت أول إنسان لطيف اليوم.',
          ),
        ],
        phrases: [
          Phrase(
            'Wegen einer Signalstörung standen wir auf freier Strecke.',
            'بسبب عطل في الإشارات توقّفنا وسط الطريق.',
          ),
          Phrase(
            'Im Abteil verteilte jemand Kekse an alle.',
            'وزّع أحدهم البسكويت على الجميع في المقصورة.',
          ),
          Phrase(
            'Der Antrag lässt sich auch online stellen.',
            'يمكن تقديم الطلب على الإنترنت أيضاً.',
          ),
          Phrase(
            'Die Durchsage war völlig unverständlich.',
            'كان الإعلان غير مفهوم تماماً.',
          ),
          Phrase(
            'Reservierte Plätze verfallen nach fünfzehn Minuten.',
            'تسقط المقاعد المحجوزة بعد خمس عشرة دقيقة.',
          ),
          Phrase(
            'Ich verlange keinen Gutschein, sondern mein Geld.',
            'لا أطلب قسيمة، بل مالي.',
          ),
          Phrase(
            'Der Schaffner kann am allerwenigsten dafür.',
            'مراقب التذاكر آخر من يتحمّل المسؤولية.',
          ),
          Phrase(
            'Für wichtige Termine nehme ich eine Verbindung früher.',
            'للمواعيد المهمّة آخذ قطاراً أبكر.',
          ),
          Phrase(
            'Das Schienennetz wurde jahrzehntelang vernachlässigt.',
            'أُهملت شبكة السكك الحديدية عشرات السنين.',
          ),
          Phrase(
            'Durch den Umweg habe ich meine jetzige Frau kennengelernt.',
            'بفضل ذلك الالتفاف تعرّفت على زوجتي الحالية.',
          ),
        ],
        questions: [
          Phrase(
            'Wie reagieren Sie auf lange Verspätungen?',
            'كيف تتصرّف عند التأخيرات الطويلة؟',
          ),
          Phrase(
            'Beschweren Sie sich, wenn eine Leistung schlecht war?',
            'هل تشتكي عندما تكون الخدمة سيّئة؟',
          ),
          Phrase(
            'Was haben Sie unterwegs schon Kurioses erlebt?',
            'أي شيء غريب حدث لك في السفر؟',
          ),
          Phrase(
            'Wie wichtig ist Pünktlichkeit in Ihrer Kultur?',
            'ما أهمّية الدقّة في المواعيد في ثقافتك؟',
          ),
          Phrase(
            'Welche Entschädigung wäre bei einem verpassten Termin gerecht?',
            'أي تعويض يكون عادلاً عن موعد فات؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-second-chance',
    titleGerman: 'Eine zweite Chance nach der Haft',
    title: 'فرصة ثانية بعد السجن',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Bäckermeisterin Lotz',
            'Ich soll also jemanden einstellen, der drei Jahre im Gefängnis saß?',
            'إذن عليّ أن أوظّف شخصاً قضى ثلاث سنوات في السجن؟',
          ),
          DialogueLine(
            'Herr Mejri',
            'Ja. Jonas hat dort seinen Schulabschluss nachgeholt und will unbedingt Bäcker werden.',
            'نعم. حصل يوناس هناك على شهادته المدرسية ويريد بشدّة أن يصبح خبّازاً.',
          ),
          DialogueLine(
            'Bäckermeisterin Lotz',
            'Und meine Kundschaft? Hier kennt jeder jeden.',
            'وزبائني؟ هنا يعرف الجميع بعضهم بعضاً.',
          ),
          DialogueLine(
            'Herr Mejri',
            'Er möchte selbst offen damit umgehen. Er hat gestohlen, nie jemanden verletzt.',
            'يريد هو نفسه أن يكون صريحاً في ذلك. لقد سرق، ولم يؤذِ أحداً قطّ.',
          ),
          DialogueLine(
            'Bäckermeisterin Lotz',
            'Was passiert, wenn er wieder rückfällig wird?',
            'ماذا يحدث إذا عاد إلى السرقة؟',
          ),
          DialogueLine(
            'Herr Mejri',
            'Mit Arbeit sinkt die Gefahr deutlich. Und eine Betreuerin kommt jede Woche vorbei.',
            'مع العمل يقلّ الخطر كثيراً. وتأتي مشرفة كل أسبوع.',
          ),
          DialogueLine(
            'Bäckermeisterin Lotz',
            'Um drei Uhr nachts aufstehen ist die beste Prüfung. Zwei Wochen Probe, dann sehen wir weiter.',
            'النهوض في الثالثة ليلاً أفضل اختبار. أسبوعان للتجربة، ثم نرى.',
          ),
          DialogueLine(
            'Herr Mejri',
            'Mehr verlangt er gar nicht. Sie werden es nicht bereuen.',
            'لا يطلب أكثر من ذلك. لن تندمي على هذا.',
          ),
        ],
        phrases: [
          Phrase(
            'Jeder Mensch ist mehr als sein größter Fehler.',
            'كل إنسان أكثر من أكبر خطأ له.',
          ),
          Phrase(
            'Seine Strafe hat er vollständig verbüßt.',
            'قضى عقوبته كاملة.',
          ),
          Phrase(
            'Die Opfer dürfen dabei nicht vergessen werden.',
            'يجب ألا ننسى الضحايا في ذلك.',
          ),
          Phrase(
            'Ohne festen Wohnsitz bekommt man keine Stelle.',
            'بلا عنوان ثابت لا يحصل الإنسان على عمل.',
          ),
          Phrase(
            'Vertrauen muss er sich Stück für Stück erarbeiten.',
            'عليه أن يكسب الثقة شيئاً فشيئاً.',
          ),
          Phrase(
            'Seine alten Freunde meidet er konsequent.',
            'يتجنّب أصدقاءه القدامى تماماً.',
          ),
          Phrase(
            'In der Werkstatt lernte er, pünktlich zu sein.',
            'تعلّم في الورشة أن يحترم المواعيد.',
          ),
          Phrase(
            'Härtere Strafen verhindern nicht jede Tat.',
            'العقوبات الأقسى لا تمنع كل جريمة.',
          ),
          Phrase(
            'Heute bildet er selbst Lehrlinge aus.',
            'اليوم يدرّب هو نفسه متدرّبين.',
          ),
          Phrase(
            'Wegsehen löst das Problem jedenfalls nicht.',
            'غضّ النظر لا يحلّ المشكلة على كل حال.',
          ),
        ],
        questions: [
          Phrase(
            'Würden Sie jemandem mit Vorstrafe Arbeit geben?',
            'هل تعطي عملاً لشخص له سوابق؟',
          ),
          Phrase(
            'Was fällt Ihnen leichter: vergeben oder vergessen?',
            'ما الأسهل عليك: أن تسامح أم أن تنسى؟',
          ),
          Phrase(
            'Soll das Gefängnis eher bestrafen oder erziehen?',
            'هل ينبغي أن يعاقب السجن أم يصلح؟',
          ),
          Phrase(
            'Wer hat Ihnen einmal eine zweite Chance gegeben?',
            'من أعطاك مرّة فرصة ثانية؟',
          ),
          Phrase(
            'Wie kann eine Gemeinde beim Neuanfang helfen?',
            'كيف تساعد البلدة في البداية الجديدة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b2-bike-lane',
    titleGerman: 'Parkplätze oder Radweg?',
    title: 'مواقف سيارات أم مسلك للدراجات؟',
    units: [
      ConversationUnit(
        levelCode: 'B2',
        dialogue: [
          DialogueLine(
            'Apotheker Kühn',
            'Vierzehn Parkplätze fallen weg! Wie sollen meine kranken Kunden herkommen?',
            'تُلغى أربعة عشر موقفاً! كيف يصل إليّ زبائني المرضى؟',
          ),
          DialogueLine(
            'Olfa',
            'Für die bleiben zwei Kurzzeitplätze. Haben Sie mal gezählt, wer überhaupt mit dem Auto kommt?',
            'يبقى لهم موقفان لوقت قصير. هل عددت مرّة من يأتي بالسيارة أصلاً؟',
          ),
          DialogueLine(
            'Apotheker Kühn',
            'Gezählt nicht. Ich schätze, mindestens die Hälfte.',
            'لم أعدّهم. أقدّر أنهم النصف على الأقل.',
          ),
          DialogueLine(
            'Olfa',
            'Wir haben eine Woche lang gefragt: Es waren siebzehn Prozent.',
            'سألنا الناس أسبوعاً كاملاً: كانوا سبعة عشر في المئة.',
          ),
          DialogueLine(
            'Apotheker Kühn',
            'So wenige? Das überrascht mich ehrlich. Und die Lieferwagen?',
            'قليلون هكذا؟ هذا يفاجئني بصدق. وسيارات التوصيل؟',
          ),
          DialogueLine(
            'Olfa',
            'Dafür ist morgens bis zehn eine Ladezone vorgesehen.',
            'لها منطقة تفريغ صباحاً حتى العاشرة.',
          ),
          DialogueLine(
            'Apotheker Kühn',
            'Und wenn mein Umsatz einbricht, stehe ich allein da.',
            'وإذا تراجعت مبيعاتي أبقى وحدي.',
          ),
          DialogueLine(
            'Olfa',
            'Schlagen Sie eine Probezeit von einem Jahr vor. Darauf würde ich mich auch einlassen.',
            'اقترح مدّة تجريبية من سنة. أنا أيضاً أقبل ذلك.',
          ),
        ],
        phrases: [
          Phrase(
            'Gestern hätte mich eine Autotür beinahe erwischt.',
            'أمس كاد باب سيارة أن يصيبني.',
          ),
          Phrase(
            'Kinder fahren hier aus gutem Grund auf dem Bürgersteig.',
            'يسير الأطفال هنا بالدراجات على الرصيف لسبب وجيه.',
          ),
          Phrase(
            'Eine bloße Linie auf der Fahrbahn schützt niemanden.',
            'مجرّد خطّ على الطريق لا يحمي أحداً.',
          ),
          Phrase(
            'Radfahrer missachten ständig rote Ampeln.',
            'يتجاهل راكبو الدراجات الإشارة الحمراء دائماً.',
          ),
          Phrase(
            'Handwerker können ihr Werkzeug nicht im Korb transportieren.',
            'لا يستطيع الحرفيون أن ينقلوا أدواتهم في سلّة.',
          ),
          Phrase(
            'Mit dem Lastenrad bringe ich die Zwillinge in den Kindergarten.',
            'أوصل التوأم إلى الروضة بدراجة النقل.',
          ),
          Phrase(
            'Der öffentliche Raum gehört allen, nicht nur den Autos.',
            'المكان العام للجميع لا للسيارات فقط.',
          ),
          Phrase(
            'Bei uns im Hof wird jeden Monat ein Fahrrad gestohlen.',
            'تُسرق في ساحة بيتنا دراجة كل شهر.',
          ),
          Phrase(
            'Kopenhagen brauchte dafür vierzig Jahre.',
            'احتاجت كوبنهاغن إلى أربعين سنة من أجل ذلك.',
          ),
          Phrase(
            'Gegenseitige Rücksichtnahme kostet nichts.',
            'المراعاة المتبادلة لا تكلّف شيئاً.',
          ),
        ],
        questions: [
          Phrase(
            'Wie sicher fühlen Sie sich auf dem Fahrrad?',
            'ما مدى شعورك بالأمان على الدراجة؟',
          ),
          Phrase(
            'Wem sollte in der Innenstadt der meiste Platz gehören?',
            'لمن ينبغي أن تكون أكبر مساحة في وسط المدينة؟',
          ),
          Phrase(
            'Welche Verkehrsmittel nutzen Sie im Alltag?',
            'أي وسائل نقل تستعملها في حياتك اليومية؟',
          ),
          Phrase(
            'Können Sie Ihre Meinung ändern, wenn neue Zahlen vorliegen?',
            'هل تستطيع أن تغيّر رأيك إذا ظهرت أرقام جديدة؟',
          ),
          Phrase(
            'Was würde eine Hauptstraße für Fußgänger attraktiver machen?',
            'ماذا يجعل الشارع الرئيسي أجمل للمشاة؟',
          ),
        ],
      ),
    ],
  ),
];
