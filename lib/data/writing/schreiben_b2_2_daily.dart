import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';

/// بقية مهام B2 (الجزء 2): مهمّة لكل نهار، والأجزاء تتداول.
const schreibenB2Part2Daily = [
  WritingUnit(
    id: 'schreiben-b2-2-04',
    titleGerman: 'Urlaub kurzfristig verschieben',
    title: 'تأجيل الإجازة في اللحظة الأخيرة',
    situation: Phrase(
      'Sie arbeiten in einem Architekturbüro und haben für Mai Urlaub eingetragen. Nun möchten Sie ihn in den Juni verschieben. Schreiben Sie Ihrer Vorgesetzten, Frau Lindemann.',
      'تعمل في مكتب هندسة معمارية وسجّلت إجازة في مايو. تريد الآن أن تؤجّلها إلى يونيو. اكتب إلى مديرتك السيدة [[Lindemann]].',
    ),
    points: [
      Phrase(
        'Bitten Sie um Verständnis für Ihre Situation.',
        'اطلب تفهّم وضعك.',
      ),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Lindemann,',
      'für die Zeit vom 6. bis zum 17. Mai habe ich Urlaub eingetragen. Leider muss ich Sie bitten, diesen verschieben zu dürfen, und hoffe auf Ihr Verständnis.',
      'Meine Schwester hat ihre Hochzeit aus gesundheitlichen Gründen auf den 14. Juni verlegt. Da ich ihre Trauzeugin bin, möchte ich auf jeden Fall dabei sein.',
      'Mir ist bewusst, dass der Juni wegen der beiden Wettbewerbe besonders arbeitsreich ist und Sie jede Kraft brauchen.',
      'Ich könnte deshalb die Pläne für das Projekt Seeufer schon im Mai fertigstellen. Außerdem würde mir im Juni eine einzige Woche genügen, den Rest nehme ich im Herbst.',
      'Für eine kurze Rückmeldung wäre ich Ihnen dankbar.',
      'Mit freundlichen Grüßen\nLamia Ferchichi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Ich möchte Sie bitten, meinen Urlaub verschieben zu dürfen.',
        distractors: [
          'Ich verschieb mal meinen Urlaub, okay?',
          'Mein Urlaub wird verschoben, Punkt.',
          'Du musst meinen Urlaub verschieben.',
        ],
        optionsAreGerman: true,
        explanation: 'في رسالة رسمية نخاطب بـ[[Sie]]، ونطلب بـ[[Können Sie …?]] أو [[Ich möchte …]]: [[ich möchte Sie bitten]].',
      ),
    ],
    message: 'Sehr geehrter Herr Pohlmann,\naus familiären ___ muss ich meinen Urlaub verlegen. Mir ist ___, dass dies kurzfristig ist. Selbstverständlich ___ ich vorher alle offenen Aufgaben erledigen.\nMit freundlichen Grüßen\nWalid Khemiri',
    gaps: [
      WritingGap(
        answer: 'Gründen',
        distractors: ['Gründe', 'Grund'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[aus familiären Gründen]].',
      ),
      WritingGap(
        answer: 'bewusst',
        distractors: ['bekannt gegeben', 'wissend'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[mir ist bewusst]].',
      ),
      WritingGap(
        answer: 'werde',
        distractors: ['bin', 'habe'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich werde … erledigen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-05',
    titleGerman: 'Lärm im Büro',
    title: 'الضوضاء في المكتب',
    situation: Phrase(
      'Sie teilen sich ein Büro mit fünf Kollegen und können sich wegen des Lärms kaum konzentrieren. Schreiben Sie Ihrem Abteilungsleiter, Herrn Seifert.',
      'تتشارك مكتباً مع خمسة زملاء ولا تكاد تستطيع أن تركّز بسبب الضوضاء. اكتب إلى رئيس القسم السيد [[Seifert]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie, wie sich der Lärm auf Ihre Arbeit auswirkt.',
        'صف تأثير الضوضاء في عملك.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Seifert,',
      'seit dem Umzug in den dritten Stock arbeiten wir zu sechst in einem Raum. Darüber möchte ich gern mit Ihnen sprechen.',
      'Weil mehrere Kollegen gleichzeitig telefonieren, kann ich mich beim Prüfen der Rechnungen kaum konzentrieren. In der letzten Woche sind mir dadurch zwei Fehler passiert, was mich selbst sehr ärgert.',
      'Natürlich weiß ich, dass die Räume während des Umbaus knapp sind und niemand absichtlich stört.',
      'Vielleicht könnten wir den kleinen Besprechungsraum vormittags als stilles Büro nutzen und uns dort abwechseln. Alternativ würden mir zwei Tage pro Woche zu Hause schon sehr helfen.',
      'Über ein kurzes Gespräch in den nächsten Tagen würde ich mich freuen.',
      'Mit freundlichen Grüßen\nMounir Zaidi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تنتقد بموضوعية؟',
        answer: 'Der Lärm erschwert mir leider die Arbeit.',
        distractors: [
          'Die Kollegen sind einfach rücksichtslos.',
          'Hier ist es wie im Affenhaus!',
          'Sie haben uns schlecht untergebracht.',
        ],
        optionsAreGerman: true,
        explanation: 'النقد الموضوعي يصف الوقائع بلا اتّهام: [[der Lärm erschwert die Arbeit]].',
      ),
    ],
    message: 'Sehr geehrte Frau Voss,\nin unserem Büro ist es oft so laut, ___ ich mich nicht konzentrieren kann. ___ wäre es möglich, Trennwände aufzustellen? Das würde allen Kollegen ___.\nMit freundlichen Grüßen\nSihem Gharbi',
    gaps: [
      WritingGap(
        answer: 'dass',
        distractors: ['damit', 'ob'],
        explanation:
            '[[sodass]] تذكر النتيجة، والفعل في آخر الجملة: [[so laut, dass]].',
      ),
      WritingGap(
        answer: 'Vielleicht',
        distractors: ['Weder', 'Obwohl'],
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[vielleicht wäre es …]].',
      ),
      WritingGap(
        answer: 'helfen',
        distractors: ['geholfen', 'zu helfen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[würde … helfen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-06',
    titleGerman: 'Verspätung bei einem Bericht',
    title: 'تأخّر في تسليم تقرير',
    situation: Phrase(
      'Sie arbeiten in einem Forschungsinstitut. Sie sollten bis Freitag einen Bericht abgeben, schaffen es aber nicht rechtzeitig. Schreiben Sie Ihrer Chefin, Frau Doktor Engelhardt.',
      'تعمل في معهد أبحاث. كان عليك أن تسلّم تقريراً قبل الجمعة، لكنك لن تنهيه في الوقت. اكتب إلى رئيستك الدكتورة [[Engelhardt]].',
    ),
    points: [
      Phrase('Entschuldigen Sie sich.', 'اعتذر.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Beschreiben Sie, was bereits fertig ist.',
        'صف ما انتهى حتى الآن.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Engelhardt,',
      'leider kann ich Ihnen den Bericht über die Wasserproben nicht wie vereinbart am Freitag geben. Dafür möchte ich mich entschuldigen.',
      'Das Labor in Jena hat die letzten Ergebnisse erst gestern geschickt, und einige Werte weichen stark von den früheren ab. Ohne eine zweite Prüfung wären meine Aussagen nicht zuverlässig.',
      'Die Einleitung, alle Tabellen und die ersten drei Kapitel sind bereits fertig. Es fehlt nur noch der Schluss.',
      'Ich schlage vor, dass ich Ihnen den fertigen Teil morgen schicke, damit Sie ihn in Ruhe lesen können. Den vollständigen Bericht bekämen Sie dann spätestens am Mittwoch.',
      'Ich hoffe, dass Ihnen dieser Zeitplan hilft.',
      'Mit freundlichen Grüßen\nAymen Laabidi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Den Bericht bekommen Sie spätestens am Mittwoch.',
        distractors: [
          'Den Bericht Sie bekommen spätestens am Mittwoch.',
          'Der Bericht bekommen Sie spätestens am Mittwoch.',
          'Den Bericht bekommen Sie am spätestens Mittwoch.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[den Bericht bekommen Sie]].',
      ),
    ],
    message: 'Sehr geehrter Herr Doktor Kühn,\nleider ___ sich die Fertigstellung der Präsentation. Grund ___ ist ein technisches Problem. Bis Montag habe ich alle Folien noch einmal ___.\nMit freundlichen Grüßen\nNesrine Oueslati',
    gaps: [
      WritingGap(
        answer: 'verzögert',
        distractors: ['verzögern', 'verzögerte sie'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[die Fertigstellung verzögert sich]].',
      ),
      WritingGap(
        answer: 'dafür',
        distractors: ['davon', 'damit'],
        explanation:
            'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[Grund dafür]].',
      ),
      WritingGap(
        answer: 'überprüft',
        distractors: ['überprüfen', 'geprüfen'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ich habe … überprüft]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-07',
    titleGerman: 'Bitte um eine Gehaltserhöhung',
    title: 'طلب زيادة في الراتب',
    situation: Phrase(
      'Sie arbeiten seit drei Jahren in einem Hotel und haben inzwischen mehr Aufgaben. Schreiben Sie dem Hoteldirektor, Herrn Falkenberg, und bitten Sie um ein Gespräch.',
      'تعمل منذ ثلاث سنوات في فندق وصارت لديك مهامّ أكثر. اكتب إلى مدير الفندق السيد [[Falkenberg]] واطلب مقابلة.',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie, welche Aufgaben neu dazugekommen sind.',
        'صف المهامّ الجديدة التي أُضيفت.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Falkenberg,',
      'seit drei Jahren arbeite ich nun an der Rezeption Ihres Hauses, und zwar sehr gern. Heute wende ich mich mit einer persönlichen Bitte an Sie.',
      'In den letzten Monaten habe ich zusätzlich die Einarbeitung neuer Kollegen und die Bearbeitung der Beschwerden übernommen. Mein Gehalt ist dagegen seit meinem ersten Tag gleich geblieben.',
      'Ich verstehe, dass die Renovierung des Hauses viel gekostet hat und Sie genau rechnen müssen.',
      'Trotzdem würde ich gern mit Ihnen darüber sprechen, wie meine Arbeit künftig bezahlt wird. Denkbar wäre für mich auch eine Erhöhung in zwei Schritten.',
      'Hätten Sie nächste Woche eine halbe Stunde Zeit für mich?',
      'Mit freundlichen Grüßen\nRania Sfar',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Ich würde gern mit Ihnen über mein Gehalt sprechen.',
        distractors: [
          'Ich will endlich mehr Kohle.',
          'Geben Sie mir sofort mehr Geld!',
          'Mein Gehalt ist ein schlechter Witz.',
        ],
        optionsAreGerman: true,
        explanation: 'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[ich würde gern … sprechen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Amann,\nseit einem Jahr ___ ich das Lager allein. Deshalb möchte ich Sie um ein Gespräch ___ mein Gehalt bitten. Ich bin gern bereit, weitere Aufgaben zu ___.\nMit freundlichen Grüßen\nHaithem Bouzid',
    gaps: [
      WritingGap(
        answer: 'leite',
        distractors: ['leiten', 'leitet'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich leite]].',
      ),
      WritingGap(
        answer: 'über',
        distractors: ['für', 'an'],
        explanation: 'موضوع الكلام بعد [[sprechen]] يأتي مع [[über]] و[[Akkusativ]]: [[ein Gespräch über mein Gehalt]].',
      ),
      WritingGap(
        answer: 'übernehmen',
        distractors: ['übernimmt', 'übernommen'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[bereit sein, … zu übernehmen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-08',
    titleGerman: 'Ein Missverständnis mit einem Kunden',
    title: 'سوء فهم مع زبون',
    situation: Phrase(
      'Sie arbeiten in einer Druckerei. Durch Ihren Fehler hat ein Kunde zu wenige Einladungskarten bekommen. Schreiben Sie dem Kunden, Herrn Brückner.',
      'تعمل في مطبعة. بسبب خطئك تسلّم زبون عدداً أقلّ من بطاقات الدعوة. اكتب إلى الزبون السيد [[Brückner]].',
    ),
    points: [
      Phrase('Entschuldigen Sie sich.', 'اعتذر.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Zeigen Sie Verständnis für den Ärger des Kunden.',
        'أظهر تفهّماً لانزعاج الزبون.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Brückner,',
      'vielen Dank für Ihren Anruf von heute Morgen. Es tut mir sehr leid, dass Sie nur fünfzig statt hundertfünfzig Einladungskarten erhalten haben.',
      'Der Fehler liegt bei mir: Beim Aufschreiben Ihrer Bestellung habe ich eine Zahl vergessen, und niemand hat es bemerkt.',
      'Dass Sie darüber verärgert sind, kann ich gut verstehen, denn bis zu Ihrer Feier bleiben nur noch vier Wochen.',
      'Die fehlenden hundert Karten werden bereits gedruckt. Ein Fahrer bringt sie Ihnen morgen bis 17 Uhr nach Hause, selbstverständlich ohne zusätzliche Kosten. Auf die gesamte Rechnung erhalten Sie außerdem zwanzig Prozent Rabatt.',
      'Sollte noch etwas fehlen, erreichen Sie mich jederzeit direkt.',
      'Mit freundlichen Grüßen\nOlfa Mejri',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Sollte etwas fehlen, rufen Sie mich bitte an.',
        distractors: [
          'Sollte etwas fehlen, Sie rufen mich bitte an.',
          'Etwas sollte fehlen, rufen Sie mich bitte an.',
          'Wenn sollte etwas fehlen, rufen Sie mich bitte an.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط بلا [[wenn]]: الفعل في أول الجملة: [[sollte etwas fehlen, rufen Sie …]].',
      ),
    ],
    message: 'Sehr geehrte Frau Thalmann,\nwir ___, dass Ihre Lieferung beschädigt angekommen ist. Der Ersatz wurde bereits ___. Für die entstandenen Umstände erhalten Sie von ___ einen Gutschein.\nMit freundlichen Grüßen\nZied Karoui',
    gaps: [
      WritingGap(
        answer: 'bedauern',
        distractors: ['bedauert', 'zu bedauern'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[wir bedauern]].',
      ),
      WritingGap(
        answer: 'verschickt',
        distractors: ['verschicken', 'verschickend'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[wurde … verschickt]].',
      ),
      WritingGap(
        answer: 'uns',
        distractors: ['wir', 'unser'],
        explanation:
            'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[von uns]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-09',
    titleGerman: 'Homeoffice beantragen',
    title: 'طلب العمل من المنزل',
    situation: Phrase(
      'Sie möchten zwei Tage pro Woche von zu Hause arbeiten, weil Ihr Weg zur Arbeit sehr lang ist. Schreiben Sie Ihrer Teamleiterin, Frau Marquardt.',
      'تريد أن تعمل يومين في الأسبوع من المنزل لأن طريقك إلى العمل طويل جداً. اكتب إلى قائدة فريقك السيدة [[Marquardt]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erklären Sie, welche Aufgaben Sie zu Hause erledigen können.',
        'اشرح ما المهامّ التي يمكنك إنجازها في البيت.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Marquardt,',
      'seit meinem Umzug brauche ich morgens und abends jeweils fast zwei Stunden für den Weg. Deshalb würde ich gern an zwei Tagen in der Woche zu Hause arbeiten.',
      'Dienstags und donnerstags schreibe ich hauptsächlich Angebote und beantworte Anfragen. Beides lässt sich problemlos von zu Hause aus erledigen, vermutlich sogar schneller.',
      'Ich kann nachvollziehen, dass Ihnen der direkte Austausch im Team wichtig ist, und möchte ihn selbst auch nicht verlieren.',
      'Daher schlage ich eine Probezeit von sechs Wochen vor. An unseren gemeinsamen Besprechungen am Montag und Mittwoch nehme ich weiterhin persönlich teil. Danach könnten wir gemeinsam entscheiden, ob es funktioniert.',
      'Über Ihre Zustimmung würde ich mich sehr freuen.',
      'Mit freundlichen Grüßen\nFiras Mansouri',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة هي اقتراح مهذّب؟',
        answer: 'Wir könnten es zunächst sechs Wochen lang ausprobieren.',
        distractors: [
          'Wir machen das ab morgen so.',
          'Sie müssen das erlauben.',
          'Probieren wäre blöd.',
        ],
        optionsAreGerman: true,
        explanation: 'النصيحة بـ[[Konjunktiv II]]: [[sollte / könnte / würde]]: [[wir könnten es ausprobieren]].',
      ),
    ],
    message: 'Sehr geehrter Herr Lorenzen,\nviele meiner Aufgaben lassen sich auch zu Hause ___. Telefonisch bin ich von 9 bis 17 Uhr ___. An den Teamsitzungen werde ich natürlich weiterhin ___.\nMit freundlichen Grüßen\nDorra Maalej',
    gaps: [
      WritingGap(
        answer: 'erledigen',
        distractors: ['erledigt', 'zu erledigen'],
        explanation: '[[sich lassen]] مع المصدر بمعنى يمكن: [[lassen sich … erledigen]].',
      ),
      WritingGap(
        answer: 'erreichbar',
        distractors: ['erreicht haben', 'erreichend'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[ich bin erreichbar]].',
      ),
      WritingGap(
        answer: 'teilnehmen',
        distractors: ['teilgenommen', 'teilzunehmen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich werde … teilnehmen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-10',
    titleGerman: 'Probleme mit der neuen Software',
    title: 'مشكلات مع البرنامج الجديد',
    situation: Phrase(
      'In Ihrer Arztpraxis wurde ein neues Computerprogramm eingeführt, das viele Fehler hat. Schreiben Sie dem Praxisleiter, Herrn Doktor Winkler.',
      'أُدخل في عيادتك برنامج حاسوب جديد فيه أخطاء كثيرة. اكتب إلى مدير العيادة الدكتور [[Winkler]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Beschreiben Sie zwei Probleme mit dem Programm.',
        'صف مشكلتين في البرنامج.',
      ),
      Phrase(
        'Erklären Sie, welche Folgen das für die Patienten hat.',
        'اشرح نتائج ذلك على المرضى.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Doktor Winkler,',
      'vielen Dank, dass Sie in eine moderne Software investiert haben. Die neue Übersicht über alle Termine gefällt mir gut.',
      'Leider treten im Alltag zwei Schwierigkeiten auf. Zum einen stürzt das Programm mehrmals täglich ab, zum anderen werden Telefonnummern nicht richtig gespeichert.',
      'Für unsere Patienten bedeutet das längere Wartezeiten. Gestern konnten wir zudem drei Personen nicht über eine Terminänderung informieren, weil ihre Nummern fehlten.',
      'Ich möchte vorschlagen, dass ein Techniker der Firma einen Vormittag bei uns verbringt. Bis alles funktioniert, würden wir die wichtigsten Angaben zusätzlich auf Papier notieren.',
      'Gern stelle ich eine Liste aller Fehler zusammen, falls Sie das wünschen.',
      'Mit freundlichen Grüßen\nChaima Trabelsi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Zum einen ist es langsam, zum anderen fehlen Daten.',
        distractors: [
          'Zum einen ist es langsam, zum zweiten anderen fehlen Daten.',
          'Zum einen es ist langsam, zum anderen Daten fehlen.',
          'Zu einen ist es langsam, zu anderen fehlen Daten.',
        ],
        optionsAreGerman: true,
        explanation: 'أداة الربط من جزأين، ولكل جزء أول جزؤه الثاني: [[zum einen …, zum anderen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Doktor Haas,\nseit der Umstellung werden manche Rezepte doppelt ___. Das führt ___ Verwirrung bei den Patienten. Könnten Sie bitte den Hersteller ___ informieren?\nMit freundlichen Grüßen\nKhaled Ayari',
    gaps: [
      WritingGap(
        answer: 'ausgedruckt',
        distractors: ['ausdrucken', 'auszudrucken'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[werden … ausgedruckt]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['für', 'an'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[führen zu]].',
      ),
      WritingGap(
        answer: 'darüber',
        distractors: ['dafür', 'daran'],
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[informieren über: darüber]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-11',
    titleGerman: 'Schichttausch mit einem Kollegen',
    title: 'تبديل نوبة مع زميل',
    situation: Phrase(
      'Sie arbeiten in einem Pflegeheim. Wegen einer Prüfung möchten Sie Ihre Schicht mit einem Kollegen tauschen. Schreiben Sie der Pflegedienstleiterin, Frau Rosenthal.',
      'تعمل في دار رعاية. تريد أن تبدّل نوبتك مع زميل بسبب امتحان. اكتب إلى مديرة التمريض السيدة [[Rosenthal]].',
    ),
    points: [
      Phrase(
        'Bitten Sie um Verständnis für Ihre Situation.',
        'اطلب تفهّم وضعك.',
      ),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Beschreiben Sie, mit wem und wann Sie tauschen möchten.',
        'صف مع من ومتى تريد أن تبدّل.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrte Frau Rosenthal,',
      'für Donnerstag, den 21. November, bin ich zur Frühschicht eingeteilt. An diesem Tag kann ich leider nicht kommen und bitte Sie um Verständnis.',
      'Um neun Uhr findet meine Prüfung für die Weiterbildung in der Wundpflege statt. Den Termin habe ich erst am Montag erhalten, er lässt sich nicht ändern.',
      'Mit Herrn Yilmaz habe ich bereits gesprochen. Er wäre bereit, am Donnerstag für mich zu arbeiten. Dafür würde ich seine Spätschicht am Samstag übernehmen, sodass keine Lücke im Dienstplan entsteht.',
      'Die Bewohner der Station kennt er gut, eine Übergabe wäre also schnell gemacht.',
      'Könnten Sie mir bitte bis Ende der Woche mitteilen, ob Sie damit einverstanden sind?',
      'Mit freundlichen Grüßen\nYosra Nasri',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mein Kollege wäre bereit, die Schicht zu übernehmen.',
        distractors: [
          'Mein Kollege wäre bereit, die Schicht übernehmen.',
          'Mein Kollege wäre bereit, die Schicht überzunehmen.',
          'Mein Kollege würde bereit, die Schicht zu übernehmen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[bereit sein, … zu übernehmen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Wiegand,\nam 3. März bin ich ___ Nachtdienst eingeteilt. Frau Sommer hat sich bereit ___, mit mir zu tauschen. Bitte geben Sie uns Bescheid, ___ das möglich ist.\nMit freundlichen Grüßen\nMehdi Jlassi',
    gaps: [
      WritingGap(
        answer: 'zum',
        distractors: ['zur', 'beim'],
        explanation: '[[zu + dem = zum]] مع المذكّر والمحايد: [[zum Nachtdienst eingeteilt]].',
      ),
      WritingGap(
        answer: 'erklärt',
        distractors: ['erklären', 'klar'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[sie hat sich bereit erklärt]].',
      ),
      WritingGap(
        answer: 'ob',
        distractors: ['dass', 'wenn dass'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[Bescheid geben, ob …]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-12',
    titleGerman: 'Dank an einen Mentor',
    title: 'شكر لمرشد',
    situation: Phrase(
      'Ihr Praktikum in einem Museum ist zu Ende. Ihr Betreuer, Herr Althaus, hat Sie sehr unterstützt. Schreiben Sie ihm.',
      'انتهى تدريبك في متحف. دعمك المشرف السيد [[Althaus]] كثيراً. اكتب إليه.',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase('Beschreiben Sie, was Sie gelernt haben.', 'صف ما تعلّمته.'),
      Phrase('Erklären Sie, welche Pläne Sie jetzt haben.', 'اشرح خططك الآن.'),
      Phrase('Bitten Sie um ein Arbeitszeugnis.', 'اطلب شهادة عمل.'),
    ],
    model: [
      'Sehr geehrter Herr Althaus,',
      'gestern war mein letzter Tag im Museum. Für Ihre Geduld und Ihr Vertrauen in den vergangenen drei Monaten möchte ich mich herzlich bedanken.',
      'Besonders viel habe ich beim Aufbau der Ausstellung über alte Landkarten gelernt. Durch Sie weiß ich jetzt, wie man einen Text schreibt, den auch Zehnjährige gern lesen.',
      'Im Herbst beginne ich mein Studium der Kulturwissenschaften. Dass ich mich dafür entschieden habe, verdanke ich nicht zuletzt unseren Gesprächen in der Mittagspause.',
      'Eine Bitte habe ich noch: Könnten Sie mir ein Arbeitszeugnis ausstellen? Für die Bewerbung um ein Stipendium brauche ich es bis Ende August.',
      'Ich komme Sie bestimmt bald wieder besuchen.',
      'Mit herzlichen Grüßen\nEmna Driss',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Für Ihre Hilfe möchte ich mich bedanken.',
        distractors: [
          'Für Ihre Hilfe möchte ich mir bedanken.',
          'Für Ihre Hilfe ich möchte mich bedanken.',
          'Über Ihre Hilfe möchte ich mich bedanken.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich bedanken für]].',
      ),
    ],
    message: 'Sehr geehrte Frau Brandner,\nIhnen ___ ich, dass ich mich im Team so schnell wohlgefühlt habe. Die Zeit bei Ihnen hat meinen Berufswunsch ___. Darf ich Sie als Ansprechpartnerin in meiner Bewerbung ___?\nMit herzlichen Grüßen\nOussama Hamdi',
    gaps: [
      WritingGap(
        answer: 'verdanke',
        distractors: ['bedanke', 'danken'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[ich verdanke Ihnen]].',
      ),
      WritingGap(
        answer: 'bestätigt',
        distractors: ['bestätigen', 'zu bestätigen'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[die Zeit hat … bestätigt]].',
      ),
      WritingGap(
        answer: 'nennen',
        distractors: ['genannt', 'zu nennen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[darf ich … nennen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-13',
    titleGerman: 'Die Kantine soll gesünder werden',
    title: 'مطعم الشركة صحّي أكثر',
    situation: Phrase(
      'In der Kantine Ihrer Firma gibt es fast nur Pommes und Fleisch. Schreiben Sie an die Leiterin der Personalabteilung, Frau Oberländer.',
      'لا يكاد مطعم شركتك يقدّم سوى البطاطا المقلية واللحم. اكتب إلى رئيسة قسم الموظّفين السيدة [[Oberländer]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Beschreiben Sie, was Ihnen und Ihren Kollegen fehlt.',
        'صف ما ينقصك وينقص زملاءك.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Oberländer,',
      'dass wir eine eigene Kantine mit so freundlichem Personal haben, schätzen wir alle sehr. Auch die Preise sind angenehm niedrig.',
      'Was vielen von uns jedoch fehlt, ist Abwechslung. In der letzten Woche gab es viermal Pommes und nur an einem Tag frisches Gemüse. Kolleginnen, die kein Fleisch essen, müssen sich meistens mit Beilagen zufriedengeben.',
      'Mir ist klar, dass frische Zutaten teurer sind und die Küche für zweihundert Personen planen muss.',
      'Vielleicht könnte man mit einem vegetarischen Gericht pro Tag beginnen und dafür den Nachtisch streichen. Zusätzlich wäre eine kurze Umfrage unter den Mitarbeitern hilfreich, bei deren Auswertung ich gern mitarbeite.',
      'Für Ihre Rückmeldung danke ich Ihnen im Voraus.',
      'Mit freundlichen Grüßen\nHichem Rahmouni',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة هي اقتراح مهذّب؟',
        answer: 'Man könnte zunächst eine kurze Umfrage machen.',
        distractors: [
          'Man muss sofort alles ändern!',
          'Fragen Sie doch, wen Sie wollen.',
          'Eine Umfrage ist überflüssig.',
        ],
        optionsAreGerman: true,
        explanation: 'النصيحة بـ[[Konjunktiv II]]: [[sollte / könnte / würde]]: [[man könnte … machen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Kettler,\ndas Essen in unserer Kantine schmeckt gut, ist ___ oft sehr fett. Viele Kollegen wünschen ___ mehr Salat. Wäre es möglich, das Angebot ab April zu ___?\nMit freundlichen Grüßen\nInes Baklouti',
    gaps: [
      WritingGap(
        answer: 'aber',
        distractors: ['sondern', 'denn'],
        explanation: '[[aber]] تربط بين فكرتين متعارضتين: [[schmeckt gut, ist aber fett]].',
      ),
      WritingGap(
        answer: 'sich',
        distractors: ['ihnen', 'einander'],
        explanation: 'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[sie wünschen sich]].',
      ),
      WritingGap(
        answer: 'erweitern',
        distractors: ['erweitert', 'erweiternd'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[möglich sein, … zu erweitern]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-14',
    titleGerman: 'Teilnahme an einer Messe',
    title: 'المشاركة في معرض',
    situation: Phrase(
      'Sie arbeiten in einer Möbelfirma und möchten zu einer Fachmesse nach Mailand fahren. Schreiben Sie Ihrem Chef, Herrn Stadler.',
      'تعمل في شركة أثاث وتريد أن تسافر إلى معرض مهني في ميلانو. اكتب إلى مديرك السيد [[Stadler]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie, welchen Nutzen die Firma davon hat.',
        'صف فائدة ذلك للشركة.',
      ),
      Phrase(
        'Zeigen Sie, dass Sie an die Kosten gedacht haben.',
        'بيّن أنك فكّرت في التكاليف.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Stadler,',
      'vom 8. bis zum 11. April findet in Mailand die größte Möbelmesse Europas statt. Sehr gern würde ich unsere Firma dort vertreten.',
      'In den vergangenen Monaten haben mehrere Kunden nach Möbeln aus recycelten Stoffen gefragt. Auf der Messe stellen allein vierzig Hersteller solche Produkte vor, sodass wir direkt mit ihnen verhandeln könnten.',
      'Natürlich weiß ich, dass Reisen Geld kosten. Ich habe deshalb eine günstige Zugverbindung herausgesucht und könnte bei Verwandten übernachten.',
      'Damit das Geschäft nicht darunter leidet, würde ich nur zwei Tage bleiben. Nach meiner Rückkehr stelle ich dem Team die wichtigsten Neuheiten vor.',
      'Die Anmeldung ist noch bis zum 15. März möglich.',
      'Mit freundlichen Grüßen\nSlim Abidi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Damit nichts liegen bleibt, fahre ich nur zwei Tage.',
        distractors: [
          'Damit nichts bleibt liegen, fahre ich nur zwei Tage.',
          'Damit nichts liegen bleibt, ich fahre nur zwei Tage.',
          'Um nichts liegen bleibt, fahre ich nur zwei Tage.',
        ],
        optionsAreGerman: true,
        explanation: 'الهدف مع فاعل آخر: [[damit]] والفعل المصرّف في الآخر: [[damit nichts liegen bleibt]].',
      ),
    ],
    message: 'Sehr geehrte Frau Wessel,\nauf der Messe könnten wir neue Kunden ___. Die Kosten für die Fahrt halten ___ in Grenzen. Über Ihre Zustimmung ___ ich mich sehr freuen.\nMit freundlichen Grüßen\nMeriem Chebbi',
    gaps: [
      WritingGap(
        answer: 'gewinnen',
        distractors: ['gewonnen', 'zu gewinnen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[wir könnten … gewinnen]].',
      ),
      WritingGap(
        answer: 'sich',
        distractors: ['sie', 'ihnen'],
        explanation: 'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[die Kosten halten sich in Grenzen]].',
      ),
      WritingGap(
        answer: 'würde',
        distractors: ['werden', 'wurde'],
        explanation: 'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[ich würde mich freuen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-15',
    titleGerman: 'Ein Kurs passt nicht',
    title: 'دورة غير مناسبة',
    situation: Phrase(
      'Sie besuchen einen Deutschkurs, der viel zu leicht für Sie ist. Schreiben Sie der Leiterin der Sprachschule, Frau Petersen.',
      'تحضر دورة ألمانية سهلة جداً عليك. اكتب إلى مديرة مدرسة اللغات السيدة [[Petersen]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase('Beschreiben Sie das Problem.', 'صف المشكلة.'),
      Phrase(
        'Erklären Sie, warum die Zeit für Sie knapp ist.',
        'اشرح لماذا وقتك ضيّق.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Petersen,',
      'seit zwei Wochen besuche ich bei Ihnen den Abendkurs B1. Die Lehrerin erklärt alles sehr geduldig, und die Gruppe ist nett.',
      'Allerdings wiederholen wir Themen, die ich schon vor einem Jahr gelernt habe. Ich melde mich deshalb kaum noch, um den anderen nicht ständig die Antworten vorwegzunehmen.',
      'Im Juni möchte ich die Prüfung B2 ablegen, da ich sie für die Anerkennung meines Diploms brauche. Es bleiben mir also nur noch vier Monate.',
      'Wäre es möglich, dass ich in den Kurs von Herrn Nowak wechsle? Gern mache ich vorher einen Test. Den Unterschied beim Preis würde ich selbstverständlich bezahlen.',
      'Für eine schnelle Antwort wäre ich Ihnen dankbar.',
      'Mit freundlichen Grüßen\nBassem Turki',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Wäre es möglich, den Kurs zu wechseln?',
        distractors: [
          'Der Kurs ist total öde, ich will weg.',
          'Wechseln Sie mich, aber schnell!',
          'Kannst du mich umsetzen?',
        ],
        optionsAreGerman: true,
        explanation: 'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[wäre es möglich, …]].',
      ),
    ],
    message: 'Sehr geehrter Herr Direktor Maler,\nder Kurs ist leider zu schwer für mich, ___ ich mich gut vorbereite. Ich ___ gern in eine Gruppe mit langsamerem Tempo wechseln. Haben Sie noch einen ___ Platz?\nMit freundlichen Grüßen\nSafa Guesmi',
    gaps: [
      WritingGap(
        answer: 'obwohl',
        distractors: ['weil', 'damit'],
        explanation: '[[obwohl]] تعبّر عن عكس المتوقّع والفعل في آخر الجملة: [[obwohl ich mich … vorbereite]].',
      ),
      WritingGap(
        answer: 'würde',
        distractors: ['hätte', 'wäre'],
        explanation: 'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[ich würde … wechseln]].',
      ),
      WritingGap(
        answer: 'freien',
        distractors: ['freier', 'freies'],
        explanation: 'في [[Akkusativ]] المذكّر تنتهي الصفة بـ[[-en]]: [[einen freien Platz]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-16',
    titleGerman: 'Verschmutzter Spielplatz',
    title: 'ملعب متّسخ',
    situation: Phrase(
      'Der Spielplatz in Ihrer Straße ist verschmutzt und teilweise gefährlich. Schreiben Sie an die Stadtverwaltung, an Herrn Kleinschmidt.',
      'ملعب الأطفال في شارعك متّسخ وفيه خطر. اكتب إلى إدارة المدينة، إلى السيد [[Kleinschmidt]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Beschreiben Sie den Zustand des Platzes.', 'صف حالة المكان.'),
      Phrase(
        'Erklären Sie, warum der Platz wichtig ist.',
        'اشرح لماذا هذا المكان مهمّ.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Kleinschmidt,',
      'ich wohne mit meinen beiden Kindern in der Lerchenstraße und wende mich wegen des dortigen Spielplatzes an Sie.',
      'Seit Wochen liegen im Sand Scherben und Zigarettenreste. Außerdem fehlt an der Rutsche ein Brett, sodass sich in der letzten Woche ein Mädchen verletzt hat. Die Papierkörbe werden offenbar nur selten geleert.',
      'Für die Familien in unserem Viertel gibt es weit und breit keinen anderen Platz, denn die meisten Wohnungen haben weder Garten noch Balkon.',
      'Ich bitte Sie, die Rutsche möglichst bald reparieren zu lassen. Beim Saubermachen würden wir Eltern gern mithelfen, wenn die Stadt uns Handschuhe und Säcke zur Verfügung stellt.',
      'Ihrer Antwort sehe ich gern entgegen.',
      'Mit freundlichen Grüßen\nNajla Ksouri',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Bitte lassen Sie die Rutsche reparieren.',
        distractors: [
          'Bitte lassen Sie die Rutsche zu reparieren.',
          'Bitte lassen Sie die Rutsche repariert.',
          'Bitte Sie lassen die Rutsche reparieren.',
        ],
        optionsAreGerman: true,
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[lassen Sie … reparieren]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\nin unserem Park sind seit Tagen alle Lampen ___. Abends traut sich deshalb kaum noch jemand ___. Bitte kümmern Sie sich möglichst bald ___.\nMit freundlichen Grüßen\nRidha Hammami',
    gaps: [
      WritingGap(
        answer: 'defekt',
        distractors: ['Defekt', 'defekte'],
        explanation:
            'الصفة بعد [[sein]] بلا نهاية: [[die Lampen sind defekt]].',
      ),
      WritingGap(
        answer: 'dorthin',
        distractors: ['dort', 'dorther'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[sich dorthin trauen]].',
      ),
      WritingGap(
        answer: 'darum',
        distractors: ['davon', 'daran'],
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[sich kümmern um: darum]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-17',
    titleGerman: 'Absage nach einer Zusage',
    title: 'اعتذار بعد الموافقة',
    situation: Phrase(
      'Sie haben zugesagt, auf dem Sommerfest Ihrer Firma eine Rede zu halten. Nun geht das nicht. Schreiben Sie der Organisatorin, Frau Wittmann.',
      'وافقت على إلقاء كلمة في الحفل الصيفي لشركتك، ولم يعد ذلك ممكناً. اكتب إلى المنظِّمة السيدة [[Wittmann]].',
    ),
    points: [
      Phrase('Entschuldigen Sie sich.', 'اعتذر.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Wittmann,',
      'vor zwei Wochen habe ich Ihnen zugesagt, auf dem Sommerfest ein paar Worte zu sprechen. Zu meinem Bedauern muss ich diese Zusage zurücknehmen.',
      'Am selben Nachmittag hat mein Sohn seine Abschlussfeier in der Schule. Der Termin wurde wegen eines Wasserschadens verlegt, und ich möchte ihn auf keinen Fall enttäuschen.',
      'Ich weiß, dass Sie das Programm bereits gedruckt haben und Ihnen meine Absage zusätzliche Arbeit macht. Das ist mir sehr unangenehm.',
      'Frau Kaya aus dem Einkauf hat angeboten, meinen Platz zu übernehmen. Sie spricht hervorragend und ist seit zwanzig Jahren in der Firma. Meine Notizen bekommt sie selbstverständlich von mir.',
      'Ich wünsche Ihnen schon jetzt ein gelungenes Fest.',
      'Mit freundlichen Grüßen\nTaoufik Belkadhi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Leider muss ich meine Zusage zurücknehmen.',
        distractors: [
          'Leider ich muss meine Zusage zurücknehmen.',
          'Leider muss ich meine Zusage zurückzunehmen.',
          'Leider muss ich zurücknehmen meine Zusage.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[leider muss ich …]].',
      ),
    ],
    message: 'Sehr geehrter Herr Doktor Reuter,\nzu meinem ___ kann ich den Vortrag am 5. Mai nicht halten. Ich hoffe, dass Sie noch Ersatz ___. Gern stelle ich meine Unterlagen zur ___.\nMit freundlichen Grüßen\nAmira Zouari',
    gaps: [
      WritingGap(
        answer: 'Bedauern',
        distractors: ['bedauern sehr', 'Bedauerns'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[zu meinem Bedauern]].',
      ),
      WritingGap(
        answer: 'finden',
        distractors: ['gefunden', 'zu finden'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass Sie … finden]].',
      ),
      WritingGap(
        answer: 'Verfügung',
        distractors: ['Verfügungen', 'verfügen'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[zur Verfügung stellen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-18',
    titleGerman: 'Zu wenige Parkplätze für Räder',
    title: 'مواقف درّاجات قليلة',
    situation: Phrase(
      'Vor dem Krankenhaus, in dem Sie arbeiten, gibt es kaum Platz für Fahrräder. Schreiben Sie dem Verwaltungsleiter, Herrn Overbeck.',
      'أمام المستشفى الذي تعمل فيه مكان قليل جداً للدرّاجات. اكتب إلى مدير الإدارة السيد [[Overbeck]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie, welche Probleme dadurch entstehen.',
        'صف المشكلات الناتجة عن ذلك.',
      ),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Overbeck,',
      'wie viele Kollegen komme ich das ganze Jahr über mit dem Rad zur Arbeit. Leider finde ich vor dem Haupteingang immer seltener einen Platz.',
      'Es gibt nur zwölf Ständer für mehr als dreihundert Beschäftigte. Deshalb stehen die Räder am Zaun und auf dem Gehweg, was für Besucher mit Rollstuhl gefährlich werden kann. In diesem Monat wurden außerdem zwei Räder gestohlen.',
      'Mehr Ständer würden allen helfen: Die Wege wären frei, und auf dem Autoparkplatz bliebe mehr Platz für Patienten.',
      'Neben der Apotheke liegt eine Fläche, die nicht genutzt wird. Dort könnte man ein Dach und dreißig Ständer aufstellen. Einige Kollegen würden beim Aufbau mithelfen.',
      'Für ein Gespräch stehe ich gern zur Verfügung.',
      'Mit freundlichen Grüßen\nSeif Mabrouk',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Dort liegt eine Fläche, die nicht genutzt wird.',
        distractors: [
          'Dort liegt eine Fläche, die wird nicht genutzt.',
          'Dort liegt eine Fläche, der nicht genutzt wird.',
          'Dort liegt eine Fläche, die nicht nutzen wird.',
        ],
        optionsAreGerman: true,
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[eine Fläche, die … wird]].',
      ),
    ],
    message: 'Sehr geehrte Frau Hellwig,\nimmer mehr Mitarbeiter fahren mit ___ Fahrrad zur Arbeit. Leider fehlen sichere Plätze, ___ denen man es abstellen kann. Ein kleines Dach würde schon viel ___.\nMit freundlichen Grüßen\nRahma Souissi',
    gaps: [
      WritingGap(
        answer: 'dem',
        distractors: ['den', 'das'],
        explanation: 'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit dem Fahrrad]].',
      ),
      WritingGap(
        answer: 'an',
        distractors: ['in', 'über'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[Plätze, an denen]].',
      ),
      WritingGap(
        answer: 'verbessern',
        distractors: ['verbessert', 'besser'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[würde … verbessern]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-19',
    titleGerman: 'Rückfrage zu einem Vertrag',
    title: 'سؤال عن عقد',
    situation: Phrase(
      'Sie haben einen Arbeitsvertrag bekommen, aber einige Angaben stimmen nicht mit dem Gespräch überein. Schreiben Sie der Personalchefin, Frau Neuhaus.',
      'وصلك عقد عمل، لكن بعض البيانات لا تطابق ما قيل في المقابلة. اكتب إلى مديرة الموظّفين السيدة [[Neuhaus]].',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase(
        'Beschreiben Sie, was im Vertrag anders steht.',
        'صف ما كُتب في العقد مختلفاً.',
      ),
      Phrase(
        'Zeigen Sie, dass Sie die Stelle weiterhin möchten.',
        'بيّن أنك ما زلت تريد الوظيفة.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrte Frau Neuhaus,',
      'über die Zusage für die Stelle im Kundenservice habe ich mich sehr gefreut. Vielen Dank auch für den Vertrag, der gestern bei mir angekommen ist.',
      'Beim Durchlesen sind mir zwei Punkte aufgefallen. Im Gespräch hatten wir dreißig Urlaubstage vereinbart, im Vertrag stehen jedoch nur sechsundzwanzig. Außerdem ist als Arbeitsort Augsburg angegeben, obwohl wir über München gesprochen hatten.',
      'Vermutlich handelt es sich um ein Versehen, wie es leicht passieren kann. An meinem Wunsch, bei Ihnen zu arbeiten, ändert das natürlich nichts.',
      'Könnten Sie die beiden Angaben bitte prüfen und mir eine korrigierte Fassung schicken? Ich unterschreibe sie dann sofort.',
      'Mit freundlichen Grüßen\nKarim Ghorbel',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Es handelt sich vermutlich um ein Versehen.',
        distractors: [
          'Es handelt sich vermutlich über ein Versehen.',
          'Es handelt vermutlich um ein Versehen.',
          'Es handelt sich vermutlich um einem Versehen.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[es handelt sich um]].',
      ),
    ],
    message: 'Sehr geehrter Herr Grabowski,\nbeim Lesen des Vertrags ist mir ein Fehler ___. Mein Name wurde falsch ___. Ich bitte Sie ___ eine korrigierte Fassung.\nMit freundlichen Grüßen\nWissem Chaari',
    gaps: [
      WritingGap(
        answer: 'aufgefallen',
        distractors: ['auffallen', 'gefallen auf'],
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[mir ist … aufgefallen]].',
      ),
      WritingGap(
        answer: 'geschrieben',
        distractors: ['schreiben', 'schrieb'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[wurde … geschrieben]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['für', 'an'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[bitten um]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-20',
    titleGerman: 'Weiterbildung vorschlagen',
    title: 'اقتراح تكوين مهني',
    situation: Phrase(
      'Sie arbeiten in einer Steuerkanzlei und möchten einen Englischkurs machen, weil immer mehr Kunden kein Deutsch sprechen. Schreiben Sie dem Inhaber, Herrn Mahler.',
      'تعمل في مكتب ضرائب وتريد أن تأخذ دورة إنجليزية لأن زبائن أكثر لا يتكلّمون الألمانية. اكتب إلى المالك السيد [[Mahler]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Nennen Sie ein Beispiel aus Ihrem Arbeitsalltag.',
        'اذكر مثالاً من عملك اليومي.',
      ),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Mahler,',
      'in letzter Zeit melden sich bei uns immer häufiger Kunden, die nur Englisch sprechen. Aus diesem Grund möchte ich gern einen Sprachkurs besuchen.',
      'Erst vorgestern konnte ich einer jungen Architektin aus Irland nicht erklären, welche Unterlagen noch fehlen. Am Ende haben wir beide gezeichnet, was zwar lustig war, aber keinen guten Eindruck machte.',
      'Von besseren Sprachkenntnissen würde auch die Kanzlei profitieren, denn wir könnten neue Kunden gewinnen und Fehler vermeiden.',
      'Die Volkshochschule bietet ab September einen Kurs mit Schwerpunkt Finanzen an, immer mittwochs ab 17 Uhr. Er kostet 240 Euro. Vielleicht könnten wir uns die Gebühr teilen?',
      'Ich freue mich auf Ihre Meinung dazu.',
      'Mit freundlichen Grüßen\nHanen Labidi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Von diesem Kurs würden wir alle profitieren.',
        distractors: [
          'An diesem Kurs würden wir alle profitieren.',
          'Von diesem Kurs wir alle würden profitieren.',
          'Von dieser Kurs würden wir alle profitieren.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[profitieren von]].',
      ),
    ],
    message: 'Sehr geehrte Frau Lechner,\nich interessiere mich ___ den Computerkurs im Herbst. Meine Kenntnisse in der Tabellenkalkulation sind leider ___. Der Unterricht findet außerhalb der Arbeitszeit ___.\nMit freundlichen Grüßen\nTarek Ben Amor',
    gaps: [
      WritingGap(
        answer: 'für',
        distractors: ['an', 'über'],
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich interessieren für]].',
      ),
      WritingGap(
        answer: 'gering',
        distractors: ['geringe', 'geringer als'],
        explanation:
            'الصفة بعد [[sein]] بلا نهاية: [[die Kenntnisse sind gering]].',
      ),
      WritingGap(
        answer: 'statt',
        distractors: ['an', 'auf'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[findet … statt]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-21',
    titleGerman: 'Beschwerde über den Winterdienst',
    title: 'شكوى من إزالة الثلج',
    situation: Phrase(
      'Vor Ihrem Wohnhaus wird im Winter nicht gestreut, und Ihre Nachbarin ist gestürzt. Schreiben Sie der Hausverwalterin, Frau Eckert.',
      'لا يُرشّ الملح أمام منزلك في الشتاء، وسقطت جارتك. اكتب إلى مديرة المبنى السيدة [[Eckert]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Beschreiben Sie, was passiert ist.', 'صف ما حدث.'),
      Phrase(
        'Fragen Sie, wer für das Streuen zuständig ist.',
        'اسأل عن المسؤول عن رشّ الملح.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Eckert,',
      'ich schreibe Ihnen, weil der Weg vor unserem Haus seit dem Wochenende völlig vereist ist und sich niemand darum kümmert.',
      'Gestern früh ist Frau Sommer aus dem Erdgeschoss dort ausgerutscht und hat sich den Arm gebrochen. Sie ist sechsundsiebzig und lebt allein. Auch der Briefträger bringt die Post inzwischen nicht mehr bis zur Tür.',
      'Könnten Sie mir bitte mitteilen, wer in diesem Winter für das Streuen zuständig ist? Im Hausflur hängt noch der Plan vom letzten Jahr.',
      'Solange das nicht geklärt ist, könnten die Bewohner abwechselnd streuen. Dafür bräuchten wir allerdings Salz und eine Schaufel im Keller.',
      'Bitte melden Sie sich möglichst noch heute.',
      'Mit freundlichen Grüßen\nLotfi Jebali',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تنتقد بموضوعية؟',
        answer: 'Seit Samstag wurde vor dem Haus nicht gestreut.',
        distractors: [
          'Sie sind schuld an allem!',
          'Ihre Firma taugt überhaupt nichts.',
          'Es ist Ihnen wohl egal, wenn wir stürzen.',
        ],
        optionsAreGerman: true,
        explanation:
            'النقد الموضوعي يصف الوقائع بلا اتّهام: [[wurde nicht gestreut]].',
      ),
    ],
    message: 'Sehr geehrter Herr Kranz,\nseit drei Tagen funktioniert die Klingel nicht, ___ Besucher vor der Tür stehen bleiben. Wer ist für die Reparatur ___? Bitte geben Sie ___ kurz Bescheid.\nMit freundlichen Grüßen\nLeila Bouslama',
    gaps: [
      WritingGap(
        answer: 'sodass',
        distractors: ['trotzdem', 'um'],
        explanation: '[[sodass]] تذكر النتيجة، والفعل في آخر الجملة: [[sodass Besucher … stehen bleiben]].',
      ),
      WritingGap(
        answer: 'zuständig',
        distractors: ['verständlich', 'anständig'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[zuständig für]].',
      ),
      WritingGap(
        answer: 'mir',
        distractors: ['mich', 'ich'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[geben Sie mir Bescheid]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-22',
    titleGerman: 'Ein Vorschlag für mehr Ruhe',
    title: 'اقتراح لمزيد من الهدوء',
    situation: Phrase(
      'In der Bibliothek, in der Sie als Aushilfe arbeiten, beschweren sich viele Besucher über laute Gespräche. Schreiben Sie der Leiterin, Frau Sonntag.',
      'في المكتبة التي تعمل فيها مساعداً يشتكي كثير من الزوّار من الأحاديث العالية. اكتب إلى المديرة السيدة [[Sonntag]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Beschreiben Sie, was die Besucher stört.', 'صف ما يزعج الزوّار.'),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Sonntag,',
      'in den vergangenen Wochen haben mich mehrere Besucher auf den Lärm im zweiten Stock angesprochen. Darüber möchte ich Sie informieren.',
      'Gestört fühlen sich vor allem Studierende, die sich auf Prüfungen vorbereiten. Nachmittags treffen sich dort Schulklassen, es wird telefoniert, und am Samstag hat sogar jemand Geburtstag gefeiert.',
      'Ich kann gut verstehen, dass Sie ein offenes Haus wollen, in dem sich auch junge Leute wohlfühlen. Verbote allein würden wenig helfen.',
      'Mein Vorschlag wäre, den zweiten Stock als Ruhebereich zu kennzeichnen und dafür im Erdgeschoss Tische für Gruppen aufzustellen. Beim Umräumen würde ich gern helfen.',
      'Vielleicht können wir bei der nächsten Teamsitzung darüber sprechen.',
      'Mit freundlichen Grüßen\nMontassar Saidi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Viele fühlen sich durch die Gespräche gestört.',
        distractors: [
          'Viele fühlen sich durch die Gespräche stören.',
          'Viele fühlen durch die Gespräche gestört sich.',
          'Viele fühlen sich durch den Gesprächen gestört.',
        ],
        optionsAreGerman: true,
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[sich gestört fühlen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Dahlmann,\nim Lesesaal wird leider häufig ___. Manche Besucher sind deshalb schon ___ Hause gegangen. Ein freundliches Schild könnte das Problem ___.\nMit freundlichen Grüßen\nEya Khelifi',
    gaps: [
      WritingGap(
        answer: 'telefoniert',
        distractors: ['telefonieren', 'zu telefonieren'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[es wird … telefoniert]].',
      ),
      WritingGap(
        answer: 'nach',
        distractors: ['zu', 'in'],
        explanation: '[[nach Hause]] للاتجاه، و[[zu Hause]] للمكان: [[nach Hause gehen]].',
      ),
      WritingGap(
        answer: 'lösen',
        distractors: ['gelöst', 'zu lösen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[könnte … lösen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-23',
    titleGerman: 'Geplantes Betriebsfest',
    title: 'حفل الشركة المخطَّط له',
    situation: Phrase(
      'Ihre Chefin, Frau Baumgart, hat Sie gebeten, das Betriebsfest zu organisieren. Es gibt aber noch offene Fragen. Schreiben Sie ihr.',
      'طلبت منك مديرتك السيدة [[Baumgart]] أن تنظّم حفل الشركة، لكن هناك أسئلة مفتوحة. اكتب إليها.',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase(
        'Beschreiben Sie, was Sie bereits vorbereitet haben.',
        'صف ما حضّرته حتى الآن.',
      ),
      Phrase(
        'Fragen Sie nach dem Geld, das Ihnen zur Verfügung steht.',
        'اسأل عن المال المتاح لك.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Baumgart,',
      'vielen Dank, dass Sie mir die Organisation des Betriebsfestes anvertraut haben. Die Aufgabe macht mir großen Spaß.',
      'Inzwischen habe ich drei Orte besichtigt und mit einer kleinen Band gesprochen. Am besten hat mir der Biergarten am Kanal gefallen, da er bei Regen auch einen großen Saal hat. Er wäre am 12. Juli noch frei.',
      'Bevor ich ihn reserviere, müsste ich allerdings wissen, wie viel Geld wir ausgeben dürfen und ob die Familien der Mitarbeiter ebenfalls eingeladen sind.',
      'Um Kosten zu sparen, könnten wir das Dessert selbst mitbringen. Mehrere Kolleginnen haben sich dafür schon gemeldet.',
      'Der Wirt wartet bis Freitag auf unsere Entscheidung.',
      'Mit freundlichen Grüßen\nNidhal Mhiri',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Bevor ich reserviere, brauche ich Ihre Zustimmung.',
        distractors: [
          'Bevor reserviere ich, brauche ich Ihre Zustimmung.',
          'Bevor ich reserviere, ich brauche Ihre Zustimmung.',
          'Vor ich reserviere, brauche ich Ihre Zustimmung.',
        ],
        optionsAreGerman: true,
        explanation: '[[bevor]] للحدث الذي يأتي بعده، والفعل في آخر الجملة: [[bevor ich reserviere]].',
      ),
    ],
    message: 'Sehr geehrter Herr Althoff,\nfür die Feier habe ich einen passenden Raum ___. Könnten Sie mir sagen, wie viele Gäste Sie ___? Danach würde ich gern das Essen ___.\nMit freundlichen Grüßen\nSyrine Haddar',
    gaps: [
      WritingGap(
        answer: 'gefunden',
        distractors: ['finden', 'fand'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ich habe … gefunden]].',
      ),
      WritingGap(
        answer: 'erwarten',
        distractors: ['warten', 'erwartet haben sie'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[Gäste erwarten]].',
      ),
      WritingGap(
        answer: 'bestellen',
        distractors: ['bestellt', 'zu bestellen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich würde … bestellen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-24',
    titleGerman: 'Krank vor einer wichtigen Reise',
    title: 'مرض قبل سفر مهمّ',
    situation: Phrase(
      'Sie sollten morgen für Ihre Firma nach Zürich fahren, sind aber krank geworden. Schreiben Sie Ihrem Vorgesetzten, Herrn Ritter.',
      'كان عليك أن تسافر غداً إلى زيورخ من أجل شركتك، لكنك مرضت. اكتب إلى مديرك السيد [[Ritter]].',
    ),
    points: [
      Phrase(
        'Bitten Sie um Verständnis für Ihre Situation.',
        'اطلب تفهّم وضعك.',
      ),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Beschreiben Sie, was für die Reise schon vorbereitet ist.',
        'صف ما حُضّر للسفر حتى الآن.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Ritter,',
      'leider kann ich morgen nicht wie geplant nach Zürich fahren. Ich bedaure das sehr und bitte Sie um Verständnis.',
      'Seit heute Nacht habe ich hohes Fieber. Mein Arzt hat mich bis einschließlich Freitag krankgeschrieben, die Bescheinigung schicke ich Ihnen mit dieser Nachricht.',
      'Die Präsentation für unsere Schweizer Partner ist fertig und liegt im gemeinsamen Ordner. Auch das Zimmer und die Fahrkarten sind gebucht und können auf einen anderen Namen geändert werden.',
      'Frau Öztürk kennt das Projekt von Anfang an und könnte mich vertreten. Alternativ ließe sich das Treffen vielleicht per Video durchführen, dann wäre ich zumindest kurz dabei.',
      'Telefonisch bin ich ab Mittag erreichbar.',
      'Mit freundlichen Grüßen\nAchref Sboui',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das Treffen lässt sich auch per Video durchführen.',
        distractors: [
          'Das Treffen lässt auch per Video durchgeführt.',
          'Das Treffen lässt sich auch per Video durchzuführen.',
          'Das Treffen lassen sich auch per Video durchführen.',
        ],
        optionsAreGerman: true,
        explanation: '[[sich lassen]] مع المصدر بمعنى يمكن: [[lässt sich … durchführen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Hartung,\nwegen einer starken ___ kann ich heute nicht zur Arbeit kommen. Die Unterlagen für den Kunden liegen auf ___ Schreibtisch. Könnte mich bitte jemand bei dem Termin ___?\nMit freundlichen Grüßen\nSabrine Ouni',
    gaps: [
      WritingGap(
        answer: 'Erkältung',
        distractors: ['erkältet', 'Erkältungen haben'],
        explanation: 'حرف الجرّ هذا يأخذ [[Genitiv]]: [[wegen einer starken Erkältung]].',
      ),
      WritingGap(
        answer: 'meinem',
        distractors: ['meinen', 'meiner'],
        explanation: 'مع المكان ([[wo?]]) يأتي [[Dativ]]، ومع الاتجاه ([[wohin?]]) يأتي [[Akkusativ]]: [[auf meinem Schreibtisch]].',
      ),
      WritingGap(
        answer: 'vertreten',
        distractors: ['vertritt', 'zu vertreten'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[könnte mich … vertreten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-25',
    titleGerman: 'Kündigung eines Vereinsamts',
    title: 'الاستقالة من مهمّة في الجمعية',
    situation: Phrase(
      'Sie betreuen seit Jahren die Kindermannschaft eines Handballvereins, haben aber keine Zeit mehr. Schreiben Sie dem Vorsitzenden, Herrn Drechsler.',
      'تشرف منذ سنوات على فريق الأطفال في نادي كرة يد، ولم يعد لديك وقت. اكتب إلى الرئيس السيد [[Drechsler]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Zeigen Sie, dass Ihnen die Kinder wichtig sind.',
        'بيّن أن الأطفال مهمّون عندك.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Drechsler,',
      'seit sechs Jahren trainiere ich unsere Jüngsten. Heute muss ich Ihnen mitteilen, dass ich diese Aufgabe zum Ende der Saison abgebe.',
      'Im Sommer übernehme ich in meiner Firma eine neue Abteilung und werde oft unterwegs sein. Ein Trainer, der jedes zweite Mal fehlt, nützt den Kindern nichts.',
      'Die Entscheidung ist mir sehr schwergefallen, denn die Gruppe ist mir ans Herz gewachsen. Ich erinnere mich noch genau an das erste Tor von Paul, leider ins eigene Netz.',
      'Damit alles ruhig weiterläuft, könnte meine Kollegin Ela Demir ab April mittrainieren und die Mannschaft dann übernehmen. Zu den Turnieren am Wochenende komme ich weiterhin gern.',
      'Darüber würde ich gern persönlich mit Ihnen reden.',
      'Mit freundlichen Grüßen\nBechir Louati',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Entscheidung ist mir schwergefallen.',
        distractors: [
          'Die Entscheidung hat mir schwergefallen.',
          'Die Entscheidung ist mich schwergefallen.',
          'Die Entscheidung mir ist schwergefallen.',
        ],
        optionsAreGerman: true,
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[ist mir schwergefallen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Vorsitzende Lang,\naus beruflichen Gründen ___ ich mein Amt als Kassenwart abgeben. Die Unterlagen habe ich vollständig ___. Meinem Nachfolger erkläre ich gern, ___ alles funktioniert.\nMit freundlichen Grüßen\nGhada Chtourou',
    gaps: [
      WritingGap(
        answer: 'muss',
        distractors: ['müsst', 'müssen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich muss … abgeben]].',
      ),
      WritingGap(
        answer: 'geordnet',
        distractors: ['ordnen', 'ordentlich'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ich habe … geordnet]].',
      ),
      WritingGap(
        answer: 'wie',
        distractors: ['als', 'dass wie'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[erklären, wie …]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-26',
    titleGerman: 'Einführung für neue Kollegen',
    title: 'تعريف الزملاء الجدد بالعمل',
    situation: Phrase(
      'Neue Mitarbeiter in Ihrer Logistikfirma bekommen kaum Hilfe. Schreiben Sie der Betriebsleiterin, Frau Hagemann.',
      'لا يكاد الموظّفون الجدد في شركتك للنقل يتلقّون مساعدة. اكتب إلى مديرة الشركة السيدة [[Hagemann]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Berichten Sie von Ihrem eigenen Anfang in der Firma.',
        'احكِ عن بدايتك في الشركة.',
      ),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Hagemann,',
      'in dieser Woche haben zwei neue Kollegen angefangen, und beide wirkten schon am ersten Tag ziemlich verloren. Deshalb wende ich mich an Sie.',
      'Mir ging es vor zwei Jahren ähnlich. Niemand zeigte mir, wie man die Lieferscheine ausfüllt, und meine Pause verbrachte ich vor einer verschlossenen Tür, weil mir keiner den Code genannt hatte.',
      'Eine bessere Einführung würde sich für alle lohnen. Neue Mitarbeiter machen weniger Fehler und bleiben länger, und die Kollegen werden seltener unterbrochen.',
      'Ich schlage vor, dass jeder Neue im ersten Monat einen festen Paten bekommt. Ein kleines Heft mit den wichtigsten Abläufen könnte ich selbst zusammenstellen.',
      'Was halten Sie davon?',
      'Mit freundlichen Grüßen\nWafa Trimeche',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Niemand zeigte mir, wie man die Scheine ausfüllt.',
        distractors: [
          'Niemand zeigte mir, wie füllt man die Scheine aus.',
          'Niemand zeigte mich, wie man die Scheine ausfüllt.',
          'Niemand zeigte mir, wie man ausfüllt die Scheine.',
        ],
        optionsAreGerman: true,
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wie man … ausfüllt]].',
      ),
    ],
    message: 'Sehr geehrter Herr Teichmann,\nneue Kollegen wissen am Anfang oft nicht, an ___ sie sich wenden sollen. Ein fester Ansprechpartner würde ihnen den Einstieg ___. Ich wäre gern bereit, diese Aufgabe zu ___.\nMit freundlichen Grüßen\nMohamed Aziz Ferjani',
    gaps: [
      WritingGap(
        answer: 'wen',
        distractors: ['wem', 'wer'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[an wen sie sich wenden]].',
      ),
      WritingGap(
        answer: 'erleichtern',
        distractors: ['leichter', 'erleichtert'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[würde … erleichtern]].',
      ),
      WritingGap(
        answer: 'übernehmen',
        distractors: ['übernommen', 'übernimmt'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[bereit, … zu übernehmen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-27',
    titleGerman: 'Papier sparen im Amt',
    title: 'توفير الورق في الإدارة',
    situation: Phrase(
      'In der Behörde, in der Sie arbeiten, wird sehr viel Papier verbraucht. Schreiben Sie dem Amtsleiter, Herrn Vollmer.',
      'تستهلك الإدارة التي تعمل فيها ورقاً كثيراً. اكتب إلى مدير الإدارة السيد [[Vollmer]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Nennen Sie ein Beispiel.', 'اذكر مثالاً.'),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Vollmer,',
      'in unserer Abteilung haben wir im letzten Monat mehr als zwanzigtausend Blätter bedruckt. Ich glaube, dass wir diese Zahl deutlich senken könnten.',
      'So wird zum Beispiel jede Einladung zu einer Sitzung ausgedruckt, obwohl alle sie bereits per E-Mail erhalten haben. Die meisten Blätter landen noch am selben Tag im Müll.',
      'Selbstverständlich gibt es Unterlagen, die wir auf Papier aufbewahren müssen, und manche Bürger bevorzugen einen Brief. Das soll auch so bleiben.',
      'Man könnte jedoch die Drucker so einstellen, dass sie automatisch beide Seiten benutzen, und auf interne Ausdrucke ganz verzichten. Das würde Geld sparen, ohne dass jemand mehr Arbeit hat.',
      'Für ein kurzes Gespräch stehe ich gern bereit.',
      'Mit freundlichen Grüßen\nIkram Dhouib',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Er druckt alles aus, obwohl es schon per E-Mail kam.',
        distractors: [
          'Er druckt alles aus, obwohl es kam schon per E-Mail.',
          'Er druckt alles aus, trotz es schon per E-Mail kam.',
          'Er alles ausdruckt, obwohl es schon per E-Mail kam.',
        ],
        optionsAreGerman: true,
        explanation: '[[obwohl]] تعبّر عن عكس المتوقّع والفعل في آخر الجملة: [[obwohl es … kam]].',
      ),
    ],
    message: 'Sehr geehrte Frau Zimmer,\nim Büro bleibt das Licht oft die ganze Nacht ___. ___ Sie einverstanden sind, würde ich kleine Hinweise neben die Schalter hängen. So ließe sich ohne großen ___ Strom sparen.\nMit freundlichen Grüßen\nFathi Rezgallah',
    gaps: [
      WritingGap(
        answer: 'an',
        distractors: ['auf', 'ein'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[das Licht bleibt an]].',
      ),
      WritingGap(
        answer: 'Falls',
        distractors: ['Obwohl', 'Bevor'],
        explanation: '[[sofern]] و[[falls]] للشرط، والفعل في آخر الجملة: [[falls Sie einverstanden sind]].',
      ),
      WritingGap(
        answer: 'Aufwand',
        distractors: ['aufwendig', 'Aufwände zu'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[ohne großen Aufwand]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-28',
    titleGerman: 'Ausfall einer Lehrkraft',
    title: 'غياب مدرّس',
    situation: Phrase(
      'Ihre Tochter hat seit fünf Wochen keinen Mathematikunterricht, weil der Lehrer krank ist. Schreiben Sie der Schulleiterin, Frau Kessler.',
      'لم تأخذ ابنتك دروس الرياضيات منذ خمسة أسابيع لأن المدرّس مريض. اكتب إلى مديرة المدرسة السيدة [[Kessler]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erklären Sie, warum Sie sich Sorgen machen.',
        'اشرح لماذا أنت قلق.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Kessler,',
      'meine Tochter Nour besucht die Klasse 9c. Seit fünf Wochen fällt dort der Mathematikunterricht aus, und deshalb schreibe ich Ihnen heute.',
      'Im Mai finden die Abschlussprüfungen statt. Nour lernt zwar zu Hause weiter, doch die neuen Themen kann sie sich nicht allein beibringen, und auch wir Eltern stoßen dabei an unsere Grenzen.',
      'Dass Herr Ebert krank ist, tut uns sehr leid. Uns ist auch bekannt, wie schwer es ist, kurzfristig Ersatz zu finden.',
      'Könnten vielleicht Schüler aus der zwölften Klasse zweimal pro Woche mit den Kindern üben? Ein pensionierter Lehrer aus unserer Straße hat ebenfalls seine Hilfe angeboten.',
      'Über eine baldige Antwort würden sich viele Eltern freuen.',
      'Mit freundlichen Grüßen\nJihen Ammar',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die neuen Themen kann sie sich nicht allein beibringen.',
        distractors: [
          'Die neuen Themen kann sie sie nicht allein beibringen.',
          'Die neuen Themen sie kann sich nicht allein beibringen.',
          'Die neuen Themen kann sie sich nicht allein beizubringen.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[sich etwas beibringen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Direktor Franzen,\nmein Sohn hat ___ Schwierigkeiten im Fach Englisch. Gibt es an Ihrer Schule die ___, Nachhilfe zu bekommen? Für ein Gespräch richte ich mich gern ___ Ihnen.\nMit freundlichen Grüßen\nHabib Mzoughi',
    gaps: [
      WritingGap(
        answer: 'große',
        distractors: ['großen', 'großer'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[er hat große Schwierigkeiten]].',
      ),
      WritingGap(
        answer: 'Möglichkeit',
        distractors: ['möglich', 'Möglichkeiten'],
        explanation:
            'بعد [[ein / eine]] يأتي الاسم في المفرد: [[die Möglichkeit]].',
      ),
      WritingGap(
        answer: 'nach',
        distractors: ['mit', 'für'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich richten nach]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-29',
    titleGerman: 'Falsche Angaben im Prospekt',
    title: 'معلومات خاطئة في المنشور',
    situation: Phrase(
      'Sie haben eine Ferienwohnung gemietet, die nicht dem Prospekt entsprach. Schreiben Sie dem Vermieter, Herrn Gerlach.',
      'استأجرت شقّة للعطلة لم تطابق ما في المنشور. اكتب إلى المؤجّر السيد [[Gerlach]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Beschreiben Sie, was anders war als im Prospekt.',
        'صف ما كان مختلفاً عن المنشور.',
      ),
      Phrase(
        'Erklären Sie, welche Folgen das für Sie hat.',
        'اشرح نتائج ذلك عليك.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Gerlach,',
      'vom 3. bis zum 10. August haben wir in Ihrer Ferienwohnung gewohnt. Die Lage direkt am Wald und die freundliche Begrüßung haben uns sehr gefallen.',
      'Enttäuscht waren wir dagegen von der Wohnung selbst. Laut Prospekt sollte es zwei Schlafzimmer geben, tatsächlich stand das zweite Bett in der Küche. Auch die versprochene Waschmaschine fehlte.',
      'Mein Sohn hat deshalb die ganze Woche schlecht geschlafen, und für die Wäsche mussten wir zweimal in die Stadt fahren, was uns zusätzlich vierzig Euro gekostet hat.',
      'Ich halte es für angemessen, wenn Sie uns ein Viertel des Preises zurückzahlen. Den Prospekt sollten Sie außerdem ändern, damit andere Gäste richtig informiert sind.',
      'Ihrer Antwort sehe ich entgegen.',
      'Mit freundlichen Grüßen\nMoez Hentati',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تنتقد بموضوعية؟',
        answer: 'Die Wohnung hatte nur ein Schlafzimmer statt zwei.',
        distractors: [
          'Ihr Prospekt ist gelogen!',
          'So eine Bruchbude vermietet man nicht.',
          'Sie wollten uns absichtlich betrügen.',
        ],
        optionsAreGerman: true,
        explanation: 'النقد الموضوعي يصف الوقائع بلا اتّهام: [[nur ein Schlafzimmer statt zwei]].',
      ),
    ],
    message: 'Sehr geehrte Frau Ahrens,\ndas Hotelzimmer war leider nicht so ruhig, ___ es beschrieben wurde. Nachts hörte man jeden Lastwagen, ___ uns den Schlaf raubte. Wir bitten Sie daher um einen ___.\nMit freundlichen Grüßen\nSouhir Gargouri',
    gaps: [
      WritingGap(
        answer: 'wie',
        distractors: ['als', 'dass'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[so ruhig, wie]].',
      ),
      WritingGap(
        answer: 'was',
        distractors: ['das', 'welches'],
        explanation: 'الضمير [[was]] يعود على الجملة السابقة كلها: [[…, was uns den Schlaf raubte]].',
      ),
      WritingGap(
        answer: 'Preisnachlass',
        distractors: ['preiswert', 'Preise'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[einen Preisnachlass]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-30',
    titleGerman: 'Eine Führung für die Klasse',
    title: 'جولة لصفّ مدرسي',
    situation: Phrase(
      'Sie unterrichten an einer Berufsschule und möchten mit Ihrer Klasse eine Schokoladenfabrik besuchen. Schreiben Sie dem Besucherservice, an Frau Lorenz.',
      'تدرّس في مدرسة مهنية وتريد أن تزور مع صفّك مصنع شوكولاتة. اكتب إلى خدمة الزوّار، إلى السيدة [[Lorenz]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Beschreiben Sie Ihre Gruppe.', 'صف مجموعتك.'),
      Phrase(
        'Stellen Sie zwei Fragen zum Ablauf.',
        'اطرح سؤالين عن سير الزيارة.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Lorenz,',
      'im Unterricht beschäftigen wir uns gerade mit der Herstellung von Lebensmitteln. Deshalb würde ich mit meiner Klasse sehr gern Ihre Fabrik besichtigen.',
      'Wir sind zweiundzwanzig angehende Köchinnen und Köche zwischen siebzehn und dreißig Jahren sowie zwei Lehrkräfte. Eine Schülerin sitzt im Rollstuhl, drei Teilnehmer reagieren allergisch auf Nüsse.',
      'Dazu habe ich zwei Fragen: Sind alle Bereiche ohne Treppen erreichbar? Und wäre es möglich, dass die Gruppe selbst etwas herstellt, wenigstens eine einfache Praline?',
      'Am besten passt uns ein Dienstag oder Mittwoch im Oktober, gern schon ab acht Uhr. Sollte das nicht gehen, richten wir uns nach Ihren freien Terminen.',
      'Wir freuen uns auf Ihre Nachricht.',
      'Mit freundlichen Grüßen\nAnis Boughanmi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wir beschäftigen uns gerade mit Lebensmitteln.',
        distractors: [
          'Wir beschäftigen uns gerade an Lebensmitteln.',
          'Wir beschäftigen gerade mit Lebensmitteln.',
          'Wir beschäftigen uns gerade mit Lebensmittel.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich beschäftigen mit]].',
      ),
    ],
    message: 'Sehr geehrter Herr Nolte,\nunsere Gruppe ___ aus achtzehn Personen. Wie lange ___ die Führung ungefähr? Eine Teilnehmerin kann leider keine Treppen ___.\nMit freundlichen Grüßen\nMarouen Kacem',
    gaps: [
      WritingGap(
        answer: 'besteht',
        distractors: ['bestehen', 'bestellt'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[die Gruppe besteht aus]].',
      ),
      WritingGap(
        answer: 'dauert',
        distractors: ['dauern', 'gedauert'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[die Führung dauert]].',
      ),
      WritingGap(
        answer: 'steigen',
        distractors: ['steigt', 'gestiegen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[kann … steigen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-31',
    titleGerman: 'Bitte um flexible Arbeitszeit',
    title: 'طلب دوام مرن',
    situation: Phrase(
      'Ihr Sohn kommt in die Schule, und Sie möchten morgens später anfangen. Schreiben Sie Ihrem Chef in der Wäscherei, Herrn Böttcher.',
      'يبدأ ابنك المدرسة وتريد أن تبدأ العمل صباحاً في وقت متأخّر. اكتب إلى مديرك في المغسلة السيد [[Böttcher]].',
    ),
    points: [
      Phrase(
        'Bitten Sie um Verständnis für Ihre Situation.',
        'اطلب تفهّم وضعك.',
      ),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Zeigen Sie, dass die Arbeit nicht darunter leidet.',
        'بيّن أن العمل لن يتضرّر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Böttcher,',
      'im September kommt mein Sohn in die Schule. Dadurch ändert sich unser Alltag, und ich möchte Sie um Verständnis für eine Bitte bitten.',
      'Der Unterricht beginnt erst um acht Uhr, meine Schicht dagegen schon um sieben. Mein Mann arbeitet nachts, und eine Betreuung am frühen Morgen bietet die Schule leider nicht an.',
      'Um diese Zeit ist im Betrieb meist noch wenig zu tun, da die Hotels ihre Wäsche frühestens um halb neun bringen. Es würde also keine Lieferung zu spät fertig.',
      'Könnte ich künftig um halb neun anfangen und dafür bis siebzehn Uhr bleiben? In den Ferien arbeite ich gern wieder nach dem alten Plan.',
      'Für Ihre Unterstützung wäre ich sehr dankbar.',
      'Mit freundlichen Grüßen\nHajer Miled',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Dafür würde ich nachmittags länger bleiben.',
        distractors: [
          'Dafür ich würde nachmittags länger bleiben.',
          'Dafür würde ich nachmittags lang bleiben als.',
          'Dafür würde ich nachmittags länger geblieben.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[dafür würde ich …]].',
      ),
    ],
    message: 'Sehr geehrte Frau Stamm,\nab März kümmere ich mich ___ meinen kranken Vater. Deshalb würde ich meine Arbeitszeit gern ___. Statt vierzig ___ ich dann dreißig Stunden pro Woche arbeiten.\nMit freundlichen Grüßen\nSofiene Riahi',
    gaps: [
      WritingGap(
        answer: 'um',
        distractors: ['für', 'an'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich kümmern um]].',
      ),
      WritingGap(
        answer: 'verringern',
        distractors: ['verringert', 'zu verringern'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich würde … verringern]].',
      ),
      WritingGap(
        answer: 'könnte',
        distractors: ['konnte', 'gekonnt'],
        explanation: 'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[ich könnte … arbeiten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-32',
    titleGerman: 'Unklare Stromrechnung',
    title: 'فاتورة كهرباء غير واضحة',
    situation: Phrase(
      'Ihre Stromrechnung ist doppelt so hoch wie im letzten Jahr. Schreiben Sie dem Kundenberater der Stadtwerke, Herrn Hübner.',
      'فاتورة الكهرباء ضعف ما كانت عليه في العام الماضي. اكتب إلى مستشار الزبائن في شركة الكهرباء السيد [[Hübner]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erklären Sie, warum Ihnen die Rechnung falsch vorkommt.',
        'اشرح لماذا تبدو لك الفاتورة خاطئة.',
      ),
      Phrase(
        'Schlagen Sie vor, wie man die Sache klären kann.',
        'اقترح كيف يمكن توضيح الأمر.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrter Herr Hübner,',
      'gestern habe ich Ihre Jahresrechnung mit der Nummer 40-718 erhalten. Ich soll 980 Euro nachzahlen, was mich ehrlich gesagt erschreckt hat.',
      'Dieser Betrag kann meiner Ansicht nach nicht stimmen. Ich lebe allein, war von Januar bis März im Ausland und habe mir erst im vorigen Jahr einen sparsamen Kühlschrank gekauft. Eigentlich müsste ich also weniger verbraucht haben.',
      'Möglicherweise wurde der Zähler meines Nachbarn abgelesen. Ich schlage vor, dass ein Mitarbeiter vorbeikommt und beide Geräte überprüft. Ein Foto meines Zählers füge ich dieser Nachricht bei.',
      'Bis zur Klärung zahle ich weiterhin den bisherigen Betrag. Bitte bestätigen Sie mir das schriftlich.',
      'Mit freundlichen Grüßen\nImed Khalfallah',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Vielleicht wurde der falsche Zähler abgelesen.',
        distractors: [
          'Vielleicht der falsche Zähler wurde abgelesen.',
          'Vielleicht wurde der falsche Zähler ablesen.',
          'Vielleicht wurden der falsche Zähler abgelesen.',
        ],
        optionsAreGerman: true,
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[wurde … abgelesen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Pfeiffer,\ndie letzte Rechnung ist ___ hoch wie die vom Vorjahr. Dabei habe ich weniger Wasser ___ als sonst. Ich bitte Sie, die Angaben noch einmal zu ___.\nMit freundlichen Grüßen\nNawel Brahmi',
    gaps: [
      WritingGap(
        answer: 'doppelt so',
        distractors: ['doppelt als', 'zweimal mehr'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[doppelt so hoch wie]].',
      ),
      WritingGap(
        answer: 'verbraucht',
        distractors: ['verbrauchen', 'gebraucht zu'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ich habe … verbraucht]].',
      ),
      WritingGap(
        answer: 'prüfen',
        distractors: ['prüft', 'geprüft'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[ich bitte Sie, … zu prüfen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-33',
    titleGerman: 'Konflikt im Projektteam',
    title: 'خلاف في فريق المشروع',
    situation: Phrase(
      'In Ihrem Projektteam gibt es Streit über die Verteilung der Arbeit. Schreiben Sie der Projektleiterin, Frau Behrens.',
      'في فريق مشروعك خلاف حول توزيع العمل. اكتب إلى قائدة المشروع السيدة [[Behrens]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie den Konflikt, ohne jemanden zu beleidigen.',
        'صف الخلاف دون أن تهين أحداً.',
      ),
      Phrase(
        'Erklären Sie, welche Folgen er für das Projekt hat.',
        'اشرح نتائجه على المشروع.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Behrens,',
      'die Stimmung in unserem Team hat sich in letzter Zeit leider verschlechtert. Ich möchte Sie darüber informieren, bevor daraus ein größeres Problem wird.',
      'Es geht um die Verteilung der Aufgaben. Einige von uns übernehmen fast alle Kundentermine, während andere nur am Computer arbeiten. Beide Seiten haben inzwischen das Gefühl, mehr zu leisten.',
      'Da kaum noch miteinander gesprochen wird, haben wir vorige Woche zwei Termine verpasst. Auch der Zeitplan für Mai ist dadurch in Gefahr.',
      'Hilfreich wäre meiner Meinung nach ein gemeinsames Gespräch, das Sie leiten. Danach könnten wir die Aufgaben für jeden Monat neu verteilen und schriftlich festhalten.',
      'Vielen Dank, dass Sie sich darum kümmern.',
      'Mit freundlichen Grüßen\nAmeni Zribi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Einige telefonieren, während andere am Computer arbeiten.',
        distractors: [
          'Einige telefonieren, während andere arbeiten am Computer.',
          'Einige telefonieren, während dessen andere am Computer arbeiten.',
          'Einige telefonieren, während am Computer andere arbeitet.',
        ],
        optionsAreGerman: true,
        explanation: '[[während]] لحدثين في الوقت نفسه، والفعل في آخر الجملة: [[während andere … arbeiten]].',
      ),
    ],
    message: 'Sehr geehrter Herr Jung,\nzwischen zwei Kollegen ist es zu einem Streit ___. Seitdem reden sie nicht mehr ___. Ich würde Sie bitten, zwischen den beiden zu ___.\nMit freundlichen Grüßen\nRaouf Selmi',
    gaps: [
      WritingGap(
        answer: 'gekommen',
        distractors: ['kommen', 'bekommen'],
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[es ist … gekommen]].',
      ),
      WritingGap(
        answer: 'miteinander',
        distractors: ['voneinander weg', 'aneinander'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[miteinander reden]].',
      ),
      WritingGap(
        answer: 'vermitteln',
        distractors: ['vermittelt', 'mitteilen'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[ich bitte Sie, … zu vermitteln]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-34',
    titleGerman: 'Material für den Kindergarten',
    title: 'لوازم للروضة',
    situation: Phrase(
      'Sie arbeiten in einem Kindergarten, in dem viele Spielsachen kaputt sind. Schreiben Sie der Trägerin der Einrichtung, Frau Steinbach.',
      'تعمل في روضة أطفال كثير من ألعابها مكسور. اكتب إلى المسؤولة عن المؤسّسة السيدة [[Steinbach]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erklären Sie, was die Kinder am dringendsten brauchen.',
        'اشرح ما يحتاجه الأطفال بشدّة.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Steinbach,',
      'seit vier Jahren arbeite ich in der Gruppe „Waldwichtel“. Leider sind inzwischen viele unserer Spielsachen beschädigt oder unvollständig, und deshalb wende ich mich an Sie.',
      'Am dringendsten brauchen wir Bausteine und Bilderbücher. Von den alten Büchern fehlen oft die letzten Seiten, sodass die Kinder nie erfahren, wie die Geschichte ausgeht. Auch zwei Dreiräder haben keine Räder mehr.',
      'Ich weiß, dass das Geld knapp ist und zuerst das Dach repariert werden musste.',
      'Vielleicht genügt für den Anfang ein kleiner Betrag von dreihundert Euro. Zusätzlich könnten wir im Mai einen Flohmarkt mit den Eltern veranstalten und den Gewinn für neue Spiele verwenden.',
      'Eine genaue Liste schicke ich Ihnen gern.',
      'Mit freundlichen Grüßen\nKhadija Belaid',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Zuerst musste das Dach repariert werden.',
        distractors: [
          'Zuerst musste das Dach reparieren werden.',
          'Zuerst das Dach musste repariert werden.',
          'Zuerst musste das Dach repariert worden.',
        ],
        optionsAreGerman: true,
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[musste … repariert werden]].',
      ),
    ],
    message: 'Sehr geehrter Herr Pastor Wild,\nunsere Theatergruppe sucht einen Raum, ___ sie einmal pro Woche proben kann. Viel Geld steht uns leider nicht ___ Verfügung. Zum Dank würden wir gern bei Ihrem Fest ___.\nMit freundlichen Grüßen\nAïcha Tounsi',
    gaps: [
      WritingGap(
        answer: 'in dem',
        distractors: ['in den', 'an den'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[ein Raum, in dem]].',
      ),
      WritingGap(
        answer: 'zur',
        distractors: ['zum', 'in'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[zur Verfügung stehen]].',
      ),
      WritingGap(
        answer: 'auftreten',
        distractors: ['aufgetreten', 'aufzutreten'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[wir würden … auftreten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-35',
    titleGerman: 'Probleme mit einem Lieferanten',
    title: 'مشكلات مع مورّد',
    situation: Phrase(
      'Sie arbeiten in einem Restaurant. Der Gemüselieferant kommt ständig zu spät. Schreiben Sie dem Geschäftsführer des Lieferanten, Herrn Kaminski.',
      'تعمل في مطعم. يأتي مورّد الخضار متأخّراً باستمرار. اكتب إلى مدير شركة التوريد السيد [[Kaminski]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Beschreiben Sie, was in letzter Zeit passiert ist.',
        'صف ما حدث في الفترة الأخيرة.',
      ),
      Phrase(
        'Erklären Sie, welche Folgen das für Sie hat.',
        'اشرح نتائج ذلك عليك.',
      ),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Sehr geehrter Herr Kaminski,',
      'seit fünf Jahren beziehen wir unser Gemüse von Ihnen und waren mit der Qualität immer äußerst zufrieden.',
      'In den letzten Wochen kommt die Ware jedoch kaum noch pünktlich. Vereinbart ist acht Uhr, am Mittwoch stand Ihr Fahrer aber erst um Viertel nach elf vor der Tür. Am Freitag fehlten außerdem sämtliche Kräuter.',
      'Für unsere Küche ist das ein ernstes Problem, da wir um zwölf öffnen. Zweimal mussten wir Gerichte von der Karte streichen, worüber sich mehrere Gäste beschwert haben.',
      'Wäre es möglich, die Lieferung am Vorabend zu bringen? Unser Lager ist bis 22 Uhr besetzt. Sollte sich nichts ändern, müssten wir uns leider nach einem anderen Partner umsehen.',
      'Mit freundlichen Grüßen\nHamza Gabsi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Sollte sich nichts ändern, kündigen wir den Vertrag.',
        distractors: [
          'Sollte sich nichts ändern, wir kündigen den Vertrag.',
          'Sollte nichts sich ändert, kündigen wir den Vertrag.',
          'Sich sollte nichts ändern, kündigen wir den Vertrag.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط بلا [[wenn]]: الفعل في أول الجملة: [[sollte sich nichts ändern, kündigen wir …]].',
      ),
    ],
    message: 'Sehr geehrte Frau Winter,\ndie bestellten Stühle sind noch immer nicht ___. Unsere Eröffnung findet ___ in zehn Tagen statt. Bitte nennen Sie uns ___ Liefertermin.\nMit freundlichen Grüßen\nMaher Jaziri',
    gaps: [
      WritingGap(
        answer: 'eingetroffen',
        distractors: ['eintreffen', 'getroffen ein'],
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[sind … eingetroffen]].',
      ),
      WritingGap(
        answer: 'bereits',
        distractors: ['noch nie', 'einst'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[bereits in zehn Tagen]].',
      ),
      WritingGap(
        answer: 'einen verbindlichen',
        distractors: ['ein verbindlicher', 'einem verbindlichen'],
        explanation: 'في [[Akkusativ]] المذكّر تنتهي الصفة بـ[[-en]]: [[einen verbindlichen Termin]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-36',
    titleGerman: 'Tag der offenen Tür',
    title: 'يوم الأبواب المفتوحة',
    situation: Phrase(
      'Die Feuerwehr Ihres Ortes plant einen Tag der offenen Tür. Sie sind freiwilliges Mitglied und haben Ideen. Schreiben Sie dem Leiter, Herrn Schäfer.',
      'تخطّط إدارة الإطفاء في بلدتك ليوم أبواب مفتوحة. أنت عضو متطوّع ولديك أفكار. اكتب إلى المدير السيد [[Schäfer]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Stellen Sie zwei Ideen vor.', 'اعرض فكرتين.'),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase('Bieten Sie Ihre Hilfe an.', 'اعرض مساعدتك.'),
    ],
    model: [
      'Sehr geehrter Herr Schäfer,',
      'mit großer Freude habe ich gehört, dass wir im Juni einen Tag der offenen Tür veranstalten. Dazu möchte ich gern etwas beitragen.',
      'Kinder könnten zum Beispiel mit einem kleinen Schlauch auf Dosen zielen. Für Erwachsene stelle ich mir einen kurzen Kurs vor, in dem wir zeigen, wie man brennendes Fett richtig löscht. Viele greifen nämlich immer noch zu Wasser.',
      'Von einem solchen Tag hätten alle etwas: Die Besucher lernen etwas Nützliches, und wir finden vielleicht neue Mitglieder, die wir dringend brauchen.',
      'Die Station für die Kinder würde ich selbst betreuen. Meine Frau backt außerdem vier Bleche Kuchen, natürlich ohne dass etwas anbrennt.',
      'Wann treffen wir uns zur Planung?',
      'Mit freundlichen Grüßen\nAdel Ghannouchi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich stelle mir einen kurzen Kurs vor.',
        distractors: [
          'Ich stelle mich einen kurzen Kurs vor.',
          'Ich vorstelle mir einen kurzen Kurs.',
          'Ich stelle mir ein kurzer Kurs vor.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich stelle mir … vor]].',
      ),
    ],
    message: 'Sehr geehrte Frau Bürgermeisterin Moll,\nbeim Stadtfest würde unser Verein gern einen Stand ___. Wir könnten Spezialitäten aus unserer Heimat ___. Bitte teilen Sie uns mit, bis ___ wir uns anmelden müssen.\nMit freundlichen Grüßen\nZeineb Mokni',
    gaps: [
      WritingGap(
        answer: 'aufbauen',
        distractors: ['aufgebaut', 'aufzubauen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[würde … aufbauen]].',
      ),
      WritingGap(
        answer: 'anbieten',
        distractors: ['angeboten', 'anbietet'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[wir könnten … anbieten]].',
      ),
      WritingGap(
        answer: 'wann',
        distractors: ['wenn', 'als'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[bis wann wir …]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-37',
    titleGerman: 'Anfrage wegen einer Referenz',
    title: 'طلب توصية',
    situation: Phrase(
      'Sie bewerben sich um eine Stelle und möchten Ihren früheren Professor, Herrn Doktor Lindner, als Referenz angeben. Schreiben Sie ihm.',
      'تتقدّم لوظيفة وتريد أن تذكر أستاذك السابق الدكتور [[Lindner]] مرجعاً. اكتب إليه.',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erinnern Sie ihn daran, woher er Sie kennt.',
        'ذكّره من أين يعرفك.',
      ),
      Phrase('Beschreiben Sie die Stelle.', 'صف الوظيفة.'),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrter Herr Doktor Lindner,',
      'ich bewerbe mich zurzeit um eine Stelle und möchte Sie fragen, ob ich Sie als Referenz angeben darf.',
      'Vielleicht erinnern Sie sich noch an mich: Vor drei Jahren habe ich Ihr Seminar über Brückenbau besucht und danach bei Ihnen meine Abschlussarbeit über alte Holzbrücken geschrieben. Damals sind wir gemeinsam in den Spreewald gefahren.',
      'Die Stelle ist in einem Ingenieurbüro in Dresden, das historische Brücken renoviert. Gesucht wird jemand, der sowohl rechnen als auch mit den Behörden verhandeln kann. Das wäre genau die Arbeit, die ich mir immer gewünscht habe.',
      'Da die Frist am 20. Mai endet, wäre ich Ihnen für eine Antwort bis Mitte des Monats sehr dankbar.',
      'Mit freundlichen Grüßen\nGhofrane Dridi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich möchte Sie fragen, ob ich Sie nennen darf.',
        distractors: [
          'Ich möchte Ihnen fragen, ob ich Sie nennen darf.',
          'Ich möchte Sie fragen, ob darf ich Sie nennen.',
          'Ich möchte Sie fragen, dass ich Sie nennen darf.',
        ],
        optionsAreGerman: true,
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[fragen, ob ich … darf]].',
      ),
    ],
    message: 'Sehr geehrte Frau Professorin Kuhn,\nich erinnere mich gern ___ Ihren Unterricht. Zurzeit bewerbe ich mich ___ ein Stipendium. Wären Sie bereit, mir ein kurzes Empfehlungsschreiben ___?\nMit freundlichen Grüßen\nAlaeddine Fourati',
    gaps: [
      WritingGap(
        answer: 'an',
        distractors: ['auf', 'über'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich erinnern an]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['für', 'an'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich bewerben um]].',
      ),
      WritingGap(
        answer: 'auszustellen',
        distractors: ['ausstellen', 'zu ausstellen'],
        explanation:
            'مع الفعل المنفصل تأتي [[zu]] بين الجزأين: [[auszustellen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-38',
    titleGerman: 'Störung durch Bauarbeiten',
    title: 'إزعاج أشغال البناء',
    situation: Phrase(
      'Sie betreiben ein kleines Café. Vor der Tür wird seit Wochen gebaut, und die Gäste bleiben weg. Schreiben Sie dem Bauleiter, Herrn Petzold.',
      'تدير مقهى صغيراً. منذ أسابيع هناك أشغال أمام الباب ولم يعد الزبائن يأتون. اكتب إلى مسؤول الأشغال السيد [[Petzold]].',
    ),
    points: [
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Beschreiben Sie, was Sie besonders stört.', 'صف ما يزعجك أكثر.'),
      Phrase(
        'Erklären Sie, welche Folgen das für Sie hat.',
        'اشرح نتائج ذلك عليك.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Petzold,',
      'dass die Wasserleitungen in der Mühlgasse erneuert werden müssen, sehe ich vollkommen ein. Ihre Mitarbeiter sind außerdem immer freundlich.',
      'Schwierig ist für mich, dass die Maschinen direkt vor meinem Café abgestellt werden, und zwar auch am Wochenende, wenn gar nicht gearbeitet wird. Von der Straße aus ist mein Eingang dadurch nicht mehr zu sehen.',
      'Seit Beginn der Arbeiten sind meine Einnahmen um fast die Hälfte gesunken. Lange kann ich das nicht mehr durchhalten.',
      'Könnten die Maschinen über Nacht hinter der alten Post stehen? Ein großes Schild mit dem Hinweis „Café geöffnet“ würde mir ebenfalls helfen. Ihre Kollegen bekommen dafür jeden Morgen einen Kaffee von mir.',
      'Mit freundlichen Grüßen\nNoureddine Hachani',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Eingang ist von der Straße aus nicht zu sehen.',
        distractors: [
          'Der Eingang ist von der Straße aus nicht sehen.',
          'Der Eingang hat von der Straße aus nicht zu sehen.',
          'Der Eingang ist von der Straße aus nicht zu gesehen.',
        ],
        optionsAreGerman: true,
        explanation: '[[sein + zu + Infinitiv]] بمعنى يجب أو يمكن: [[ist … nicht zu sehen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Architektin Noll,\nseit Montag wird bereits um sechs Uhr morgens ___. Laut Vertrag dürfen die Arbeiten aber erst um sieben ___. Ich bitte Sie, sich an diese Zeiten ___ halten.\nMit freundlichen Grüßen\nBasma Chelbi',
    gaps: [
      WritingGap(
        answer: 'gebohrt',
        distractors: ['bohren', 'zu bohren'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[es wird … gebohrt]].',
      ),
      WritingGap(
        answer: 'beginnen',
        distractors: ['begonnen', 'zu beginnen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[dürfen … beginnen]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['um', 'für'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[ich bitte Sie, sich … zu halten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-39',
    titleGerman: 'Ein Praktikumsplatz für den Sommer',
    title: 'مكان تدريب للصيف',
    situation: Phrase(
      'Sie studieren Biologie und möchten im Sommer ein Praktikum in einem Naturpark machen. Schreiben Sie der Leiterin, Frau Wolters.',
      'تدرس علم الأحياء وتريد أن تتدرّب في الصيف في محمية طبيعية. اكتب إلى المديرة السيدة [[Wolters]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie Ihre bisherigen Erfahrungen.',
        'صف خبراتك السابقة.',
      ),
      Phrase('Schlagen Sie einen Zeitraum vor.', 'اقترح مدّة.'),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrte Frau Wolters,',
      'auf Ihrer Internetseite habe ich gelesen, dass in Ihrem Naturpark wieder Fischotter leben. Als Biologiestudentin würde ich Ihr Team im Sommer sehr gern unterstützen.',
      'Im vergangenen Jahr habe ich in Tunesien an einem Projekt zum Schutz von Meeresschildkröten teilgenommen. Dabei habe ich gelernt, Tiere geduldig zu beobachten und Daten sorgfältig aufzuschreiben. Frühes Aufstehen und schlechtes Wetter machen mir nichts aus.',
      'Am besten würde mir die Zeit vom 15. Juli bis zum 15. September passen. Ein kürzerer Aufenthalt wäre jedoch ebenfalls möglich.',
      'Gibt es bei Ihnen noch einen freien Platz, und könnte ich eventuell im Park übernachten?',
      'Meinen Lebenslauf füge ich bei. Über eine Antwort freue ich mich.',
      'Mit freundlichen Grüßen\nMolka Sahli',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Schlechtes Wetter macht mir nichts aus.',
        distractors: [
          'Schlechtes Wetter macht mich nichts aus.',
          'Schlechtes Wetter ausmacht mir nichts.',
          'Schlechtes Wetter machen mir nichts aus.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[es macht mir nichts aus]].',
      ),
    ],
    message: 'Sehr geehrter Herr Fuhrmann,\nmit großem Interesse habe ich Ihre Anzeige ___. Während meines Studiums habe ich bereits Erfahrungen im Labor ___. Für ein Gespräch komme ich gern ___ Ihnen nach Bonn.\nMit freundlichen Grüßen\nIskander Marzouki',
    gaps: [
      WritingGap(
        answer: 'gelesen',
        distractors: ['lesen', 'las'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ich habe … gelesen]].',
      ),
      WritingGap(
        answer: 'gesammelt',
        distractors: ['sammeln', 'sammelnd'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[Erfahrungen sammeln]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['bei', 'nach'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[zu Ihnen kommen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-40',
    titleGerman: 'Verlorene Unterlagen',
    title: 'وثائق ضائعة',
    situation: Phrase(
      'Sie haben beim Amt wichtige Unterlagen abgegeben, die nun verschwunden sind. Schreiben Sie der zuständigen Mitarbeiterin, Frau Radke.',
      'سلّمت إلى الدائرة وثائق مهمّة، وهي الآن ضائعة. اكتب إلى الموظّفة المسؤولة السيدة [[Radke]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie, wann und wo Sie die Unterlagen abgegeben haben.',
        'صف متى وأين سلّمت الوثائق.',
      ),
      Phrase(
        'Erklären Sie, welche Folgen das für Sie hat.',
        'اشرح نتائج ذلك عليك.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Radke,',
      'in Ihrem Schreiben vom 2. Februar bitten Sie mich, meine Geburtsurkunde und die Übersetzung einzureichen. Beides habe ich jedoch schon abgegeben.',
      'Am 11. Januar war ich gegen zehn Uhr in Zimmer 214 und habe die Papiere einem jungen Kollegen von Ihnen überreicht. Er hat mir den Eingang auf einem Zettel bestätigt, den ich hier als Foto mitschicke.',
      'Für mich ist die Sache dringend, denn ohne die Unterlagen kann ich meinen neuen Ausweis nicht bekommen. Eine weitere Übersetzung würde mich außerdem neunzig Euro kosten.',
      'Könnten Sie bitte noch einmal suchen, vielleicht auch in der Akte meines Bruders Amine? Wir haben am selben Tag dieselben Papiere abgegeben.',
      'Mit freundlichen Grüßen\nSami Nefzi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Könnten Sie bitte noch einmal in der Akte nachsehen?',
        distractors: [
          'Suchen Sie gefälligst ordentlich!',
          'Schau halt noch mal in die Akte.',
          'Wo haben Sie das wieder hingetan?',
        ],
        optionsAreGerman: true,
        explanation: 'في رسالة رسمية نخاطب بـ[[Sie]]، ونطلب بـ[[Können Sie …?]] أو [[Ich möchte …]]: [[könnten Sie bitte]].',
      ),
    ],
    message: 'Sehr geehrter Herr Zander,\nmeinen Antrag habe ich ___ am 4. Mai abgegeben. Bis heute habe ich leider keine Antwort ___. Könnten Sie mir sagen, wie lange die Bearbeitung noch ___?\nMit freundlichen Grüßen\nFaten Ben Salah',
    gaps: [
      WritingGap(
        answer: 'bereits',
        distractors: ['noch nicht', 'erst wenn'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[bereits am 4. Mai]].',
      ),
      WritingGap(
        answer: 'erhalten',
        distractors: ['erhält', 'enthalten'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ich habe … erhalten]].',
      ),
      WritingGap(
        answer: 'dauert',
        distractors: ['dauern', 'gedauert'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wie lange die Bearbeitung dauert]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-41',
    titleGerman: 'Ein Lob für das Personal',
    title: 'ثناء على العاملين',
    situation: Phrase(
      'Ihre Großmutter wurde in einem Krankenhaus sehr gut betreut. Schreiben Sie der Klinikleiterin, Frau Doktor Sievers.',
      'تلقّت جدّتك رعاية ممتازة في مستشفى. اكتب إلى مديرة المستشفى الدكتورة [[Sievers]].',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase(
        'Beschreiben Sie eine Situation, die Sie beeindruckt hat.',
        'صف موقفاً أثّر فيك.',
      ),
      Phrase(
        'Nennen Sie etwas, was man noch verbessern könnte.',
        'اذكر شيئاً يمكن تحسينه.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Sievers,',
      'im März lag meine Großmutter zwölf Tage auf Ihrer Station 5. Ihrem gesamten Team möchte ich im Namen unserer Familie herzlich danken.',
      'Besonders beeindruckt hat uns Pfleger Jannik. Als meine Großmutter vor der Operation große Angst hatte, setzte er sich nach seinem Dienst zu ihr und ließ sich zeigen, wie man arabischen Kaffee kocht.',
      'Nur eine Kleinigkeit ist uns aufgefallen: Die Formulare gab es ausschließlich auf Deutsch, sodass sie vieles nicht allein lesen konnte.',
      'Vielleicht könnten Sie die wichtigsten Seiten übersetzen lassen. Bei den arabischen Texten würde ich gern kostenlos helfen.',
      'Bitte geben Sie unseren Dank auch an die Küche weiter.',
      'Mit herzlichen Grüßen\nYassine Chouchane',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Als sie Angst hatte, setzte er sich zu ihr.',
        distractors: [
          'Wenn sie Angst hatte gestern, er setzte sich zu ihr.',
          'Als hatte sie Angst, setzte er sich zu ihr.',
          'Als sie Angst hatte, er setzte sich zu ihr.',
        ],
        optionsAreGerman: true,
        explanation: '[[als]] لحدث واحد في الماضي، و[[wenn]] لما يتكرّر أو للمستقبل: [[als sie Angst hatte]].',
      ),
    ],
    message: 'Sehr geehrter Herr Busfahrer-Teamleiter Kern,\neiner Ihrer Fahrer hat mir gestern sehr ___. Als ich meinen Rucksack vergessen hatte, brachte er ihn mir persönlich ___. Bitte richten Sie ihm meinen herzlichen Dank ___.\nMit freundlichen Grüßen\nWiem Hamrouni',
    gaps: [
      WritingGap(
        answer: 'geholfen',
        distractors: ['helfen', 'half'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[er hat mir … geholfen]].',
      ),
      WritingGap(
        answer: 'zurück',
        distractors: ['vorbei an', 'weiter'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[er brachte ihn … zurück]].',
      ),
      WritingGap(
        answer: 'aus',
        distractors: ['an', 'auf'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[richten Sie … aus]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-42',
    titleGerman: 'Neue Öffnungszeiten im Schwimmbad',
    title: 'أوقات جديدة للمسبح',
    situation: Phrase(
      'Das Schwimmbad schließt seit Kurzem schon um 18 Uhr. Für Berufstätige ist das ungünstig. Schreiben Sie dem Betreiber, Herrn Hoffmeister.',
      'صار المسبح يغلق في السادسة مساءً، وهذا لا يناسب العاملين. اكتب إلى مدير المسبح السيد [[Hoffmeister]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Erklären Sie, wen die neue Regelung besonders trifft.',
        'اشرح من يتأثّر أكثر بالنظام الجديد.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Hoffmeister,',
      'seit vielen Jahren schwimme ich regelmäßig bei Ihnen. Das renovierte Becken und die sauberen Duschen gefallen mir ausgesprochen gut.',
      'Seit dem 1. Oktober schließt das Bad jedoch schon um 18 Uhr. Das trifft vor allem Berufstätige, die erst danach Feierabend haben. Auch unsere Gruppe „Schwimmen nach dem Schlaganfall“, die abends übte, steht nun ohne Termin da.',
      'Vermutlich möchten Sie Energie sparen, was angesichts der hohen Preise verständlich ist.',
      'Könnte das Bad nicht wenigstens an zwei Abenden bis 21 Uhr geöffnet bleiben und dafür an ruhigen Vormittagen später öffnen? Einen etwas höheren Eintritt am Abend würden viele von uns akzeptieren.',
      'Ich hoffe auf Ihr Entgegenkommen.',
      'Mit freundlichen Grüßen\nRamzi Tlemcani',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das trifft alle, die abends schwimmen möchten.',
        distractors: [
          'Das trifft alle, die möchten abends schwimmen.',
          'Das trifft alle, denen abends schwimmen möchten.',
          'Das trifft allen, die abends schwimmen möchten.',
        ],
        optionsAreGerman: true,
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[alle, die … möchten]].',
      ),
    ],
    message: 'Sehr geehrte Frau Apotheker,\nIhre Filiale am Markt ist samstags leider ___. Viele Menschen haben aber nur am Wochenende Zeit ___ Einkaufen. Könnten Sie ___ einmal im Monat öffnen?\nMit freundlichen Grüßen\nLobna Kefi',
    gaps: [
      WritingGap(
        answer: 'geschlossen',
        distractors: ['schließen', 'schließend'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[ist … geschlossen]].',
      ),
      WritingGap(
        answer: 'zum',
        distractors: ['zur', 'beim'],
        explanation:
            '[[zu + dem = zum]] مع المذكّر والمحايد: [[Zeit zum Einkaufen]].',
      ),
      WritingGap(
        answer: 'wenigstens',
        distractors: ['am wenigsten', 'weniger'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[wenigstens einmal]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-43',
    titleGerman: 'Eine Idee für das Schaufenster',
    title: 'فكرة لواجهة المتجر',
    situation: Phrase(
      'Sie arbeiten in einer Buchhandlung, in die immer weniger junge Leute kommen. Schreiben Sie der Inhaberin, Frau Wegmann.',
      'تعمل في متجر كتب يقلّ فيه الزبائن الشباب. اكتب إلى المالكة السيدة [[Wegmann]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Stellen Sie Ihre Idee vor.', 'اعرض فكرتك.'),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
    ],
    model: [
      'Sehr geehrte Frau Wegmann,',
      'in den letzten Monaten ist mir aufgefallen, dass kaum noch Jugendliche in unsere Buchhandlung kommen. Dagegen würde ich gern etwas unternehmen.',
      'Meine Idee ist folgende: Jeden Monat gestaltet eine Schulklasse aus der Umgebung unser Schaufenster zu ihrem Lieblingsbuch. Auf kleinen Karten schreiben die Schüler, warum man es lesen sollte.',
      'Ich weiß, dass Sie auf das Fenster zu Recht stolz sind und es seit zwanzig Jahren selbst dekorieren. Vielleicht könnten wir deshalb mit der kleinen Seite neben der Tür anfangen.',
      'Die Kinder bringen sicher Eltern und Großeltern mit, und wir gewinnen neue Kunden, ohne Geld für Werbung auszugeben. Die Schulen freuen sich über ein echtes Projekt.',
      'Darf ich Ihnen eine Skizze zeigen?',
      'Mit freundlichen Grüßen\nDonia Meddeb',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wir gewinnen Kunden, ohne Geld auszugeben.',
        distractors: [
          'Wir gewinnen Kunden, ohne Geld ausgeben.',
          'Wir gewinnen Kunden, ohne Geld zu ausgeben.',
          'Wir gewinnen Kunden, ohne auszugeben Geld.',
        ],
        optionsAreGerman: true,
        explanation: '[[ohne … zu]] و[[statt … zu]] مع المصدر عندما يكون الفاعل نفسه: [[ohne Geld auszugeben]].',
      ),
    ],
    message: 'Sehr geehrter Herr Buchner,\nunser Laden könnte ___ Abend Lesungen anbieten. Autoren aus der Region würden sich bestimmt ___ freuen. Die Kosten wären ___, da wir die Stühle schon haben.\nMit freundlichen Grüßen\nTasnim Bejaoui',
    gaps: [
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Abend]].',
      ),
      WritingGap(
        answer: 'darüber',
        distractors: ['davon', 'damit'],
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[sich freuen über: darüber]].',
      ),
      WritingGap(
        answer: 'niedrig',
        distractors: ['niedrige', 'niedrigen'],
        explanation:
            'الصفة بعد [[sein]] بلا نهاية: [[die Kosten wären niedrig]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-44',
    titleGerman: 'Diensthandy und Feierabend',
    title: 'هاتف العمل وبعد الدوام',
    situation: Phrase(
      'Sie bekommen auch abends und am Wochenende dienstliche Nachrichten. Schreiben Sie Ihrer Chefin in der Werbeagentur, Frau Tillmann.',
      'تصلك رسائل عمل حتى في المساء وفي نهاية الأسبوع. اكتب إلى مديرتك في وكالة الإعلانات السيدة [[Tillmann]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erklären Sie, welche Folgen das für Sie hat.',
        'اشرح نتائج ذلك عليك.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Tillmann,',
      'seit wir den neuen Gruppenchat benutzen, erhalte ich fast täglich noch nach 21 Uhr Nachrichten zu unseren Projekten. Darüber möchte ich offen mit Ihnen sprechen.',
      'Obwohl die meisten Fragen nicht dringend sind, fühle ich mich verpflichtet, sofort zu antworten. Dadurch komme ich abends schlecht zur Ruhe und bin am nächsten Morgen oft müde.',
      'Mir ist klar, dass Sie tagsüber von Termin zu Termin eilen und viele Ideen erst später aufschreiben können.',
      'Vielleicht könnten Sie die Nachrichten so einstellen, dass sie erst um acht Uhr morgens verschickt werden. Für echte Notfälle würde ein Anruf genügen, und dafür bin ich selbstverständlich erreichbar.',
      'Ich bin sicher, dass das auch den Kollegen helfen würde.',
      'Mit freundlichen Grüßen\nAroua Bennour',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Seit wir den Chat haben, schlafe ich schlechter.',
        distractors: [
          'Seit wir haben den Chat, schlafe ich schlechter.',
          'Seit wir den Chat haben, ich schlafe schlechter.',
          'Seitdem haben wir den Chat, schlechter ich schlafe.',
        ],
        optionsAreGerman: true,
        explanation: 'أداة الربط هذه تفتح جملة فرعية، والفعل المصرّف في آخرها: [[seit wir den Chat haben]].',
      ),
    ],
    message: 'Sehr geehrter Herr Kolb,\nam Wochenende möchte ich mich ___ und keine E-Mails lesen. In dringenden Fällen können Sie mich natürlich jederzeit ___. Ich hoffe, Sie haben dafür ___.\nMit freundlichen Grüßen\nRayen Cherif',
    gaps: [
      WritingGap(
        answer: 'erholen',
        distractors: ['erholt', 'zu erholen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich möchte mich erholen]].',
      ),
      WritingGap(
        answer: 'anrufen',
        distractors: ['angerufen', 'anzurufen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[können … anrufen]].',
      ),
      WritingGap(
        answer: 'Verständnis',
        distractors: ['verstehen', 'verständlich'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[Verständnis haben für]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-45',
    titleGerman: 'Den Betriebsrat fragen',
    title: 'سؤال ممثّلي الموظّفين',
    situation: Phrase(
      'In Ihrer Fabrik sollen die Pausen kürzer werden. Schreiben Sie der Vorsitzenden des Betriebsrats, Frau Schuster.',
      'ستُقصَّر الاستراحات في مصنعك. اكتب إلى رئيسة ممثّلي الموظّفين السيدة [[Schuster]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erklären Sie, warum die Pausen wichtig sind.',
        'اشرح لماذا الاستراحات مهمّة.',
      ),
      Phrase(
        'Fragen Sie nach der rechtlichen Situation.',
        'اسأل عن الوضع القانوني.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Schuster,',
      'am Schwarzen Brett steht, dass die Mittagspause ab März nur noch zwanzig Minuten dauern soll. Viele von uns sind darüber beunruhigt, deshalb schreibe ich Ihnen.',
      'Wir stehen acht Stunden lang an lauten Maschinen. Wer nicht genug Zeit hat, sich zu setzen und etwas Warmes zu essen, wird unaufmerksam, und dann passieren Unfälle. Allein der Weg zur Kantine dauert schon fünf Minuten.',
      'Wissen Sie, ob eine solche Änderung überhaupt erlaubt ist? Und muss der Betriebsrat vorher zustimmen?',
      'Ich schlage vor, alle Schichten zu einer kurzen Versammlung einzuladen. Statt die Pausen zu kürzen, könnte man vielleicht den Schichtwechsel besser planen.',
      'Beim Verteilen der Einladungen helfe ich gern.',
      'Mit freundlichen Grüßen\nNabil Gharsalli',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wissen Sie, ob das überhaupt erlaubt ist?',
        distractors: [
          'Wissen Sie, ob ist das überhaupt erlaubt?',
          'Wissen Sie, dass das überhaupt erlaubt ist oder?',
          'Wissen Sie, ob das überhaupt erlauben ist?',
        ],
        optionsAreGerman: true,
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wissen, ob … erlaubt ist]].',
      ),
    ],
    message: 'Sehr geehrter Herr Betriebsrat Lutz,\nab April sollen wir auch samstags ___. In meinem Vertrag ist davon aber keine ___. Muss ich dieser Änderung ___?\nMit freundlichen Grüßen\nHenda Yacoubi',
    gaps: [
      WritingGap(
        answer: 'arbeiten',
        distractors: ['arbeitet', 'gearbeitet'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollen … arbeiten]].',
      ),
      WritingGap(
        answer: 'Rede',
        distractors: ['Reden', 'geredet'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[davon ist die Rede]].',
      ),
      WritingGap(
        answer: 'zustimmen',
        distractors: ['zugestimmt', 'zuzustimmen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[muss ich … zustimmen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-46',
    titleGerman: 'Nachbarn und Grillrauch',
    title: 'الجيران ودخان الشواء',
    situation: Phrase(
      'Ihr Nachbar Herr Imhoff hat sich beschwert, weil Sie auf dem Balkon grillen. Schreiben Sie ihm einen höflichen Brief.',
      'اشتكى جارك السيد [[Imhoff]] لأنك تشوي على الشرفة. اكتب إليه رسالة مهذّبة.',
    ),
    points: [
      Phrase('Entschuldigen Sie sich.', 'اعتذر.'),
      Phrase(
        'Zeigen Sie Verständnis für seinen Ärger.',
        'أظهر تفهّماً لانزعاجه.',
      ),
      Phrase('Erklären Sie Ihre Sicht.', 'اشرح وجهة نظرك.'),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Imhoff,',
      'vielen Dank, dass Sie mich direkt angesprochen haben. Es tut mir leid, dass am Sonntag so viel Rauch in Ihre Wohnung gezogen ist.',
      'Ich kann gut verstehen, dass Sie verärgert waren, zumal Sie gerade Ihre Wäsche aufgehängt hatten. Mit einer Allergie ist so etwas besonders unangenehm.',
      'Allerdings grillen wir höchstens zweimal im Monat, und die Hausordnung erlaubt es ausdrücklich. Für unsere Kinder ist es im Sommer das schönste Essen der Woche.',
      'Wir haben uns deshalb einen elektrischen Grill gekauft, der fast keinen Rauch macht. Außerdem sagen wir Ihnen künftig am Vortag Bescheid. Am schönsten wäre es natürlich, wenn Sie beim nächsten Mal mitessen.',
      'Mit freundlichen Grüßen\nFamilie Souid',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Sie waren verärgert, zumal Ihre Wäsche draußen hing.',
        distractors: [
          'Sie waren verärgert, zumal hing Ihre Wäsche draußen.',
          'Sie waren verärgert, zumal Ihre Wäsche hing draußen.',
          'Sie verärgert waren, zumal Ihre Wäsche draußen hing.',
        ],
        optionsAreGerman: true,
        explanation: '[[zumal]] تضيف سبباً مهمّاً، والفعل في آخر الجملة: [[zumal Ihre Wäsche … hing]].',
      ),
    ],
    message: 'Sehr geehrte Frau Quast,\nes tut mir leid, dass Sie sich ___ unsere Musik geärgert haben. In Zukunft werden wir die Fenster ___. Sollte es noch einmal zu laut sein, klingeln Sie bitte einfach ___ uns.\nMit freundlichen Grüßen\nFamilie Achour',
    gaps: [
      WritingGap(
        answer: 'über',
        distractors: ['an', 'von'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich ärgern über]].',
      ),
      WritingGap(
        answer: 'schließen',
        distractors: ['geschlossen', 'zu schließen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[wir werden … schließen]].',
      ),
      WritingGap(
        answer: 'bei',
        distractors: ['zu', 'an'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[bei uns klingeln]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-47',
    titleGerman: 'Übersetzer für einen Elternabend',
    title: 'مترجم لاجتماع الأولياء',
    situation: Phrase(
      'Sie sind Elternvertreter in einer Grundschule. Viele Eltern verstehen bei den Treffen nur wenig Deutsch. Schreiben Sie dem Schulleiter, Herrn Wiesner.',
      'أنت ممثّل الأولياء في مدرسة ابتدائية. كثير من الأولياء لا يفهمون الألمانية جيداً في الاجتماعات. اكتب إلى مدير المدرسة السيد [[Wiesner]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie, was beim letzten Treffen passiert ist.',
        'صف ما حدث في الاجتماع الأخير.',
      ),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Wiesner,',
      'als Elternvertreter der Klasse 2a möchte ich Sie auf ein Problem hinweisen, das mir bei unseren Treffen aufgefallen ist.',
      'Beim letzten Elternabend saßen sechs Mütter und Väter schweigend in der letzten Reihe. Später stellte sich heraus, dass sie die Informationen über den Schwimmkurs nicht verstanden hatten. Vier Kinder standen dann ohne Badehose da.',
      'Eine Übersetzung würde beiden Seiten helfen: Die Eltern könnten ihre Kinder besser unterstützen, und die Lehrkräfte müssten nicht alles dreimal erklären.',
      'In unserer Elternschaft gibt es mehrere Personen, die Arabisch, Türkisch oder Ukrainisch sprechen und freiwillig dolmetschen würden. Dafür bräuchten wir nur drei Tische und etwas mehr Zeit.',
      'Darf ich das für November vorbereiten?',
      'Mit freundlichen Grüßen\nFethi Ouertani',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich möchte Sie auf ein Problem hinweisen.',
        distractors: [
          'Ich möchte Ihnen auf ein Problem hinweisen.',
          'Ich möchte Sie für ein Problem hinweisen.',
          'Ich hinweise Sie auf ein Problem möchte.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[hinweisen auf]].',
      ),
    ],
    message: 'Sehr geehrte Frau Rektorin Blum,\neinige Eltern haben die Einladung nicht ___, weil sie nur auf Deutsch geschrieben war. Kurze Sätze und Bilder würden ihnen das Lesen ___. Gern helfe ich Ihnen ___ Übersetzen.\nMit freundlichen Grüßen\nNajet Mestiri',
    gaps: [
      WritingGap(
        answer: 'verstanden',
        distractors: ['verstehen', 'verständigen'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[sie haben … verstanden]].',
      ),
      WritingGap(
        answer: 'erleichtern',
        distractors: ['leichter', 'erleichtert'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[würden … erleichtern]].',
      ),
      WritingGap(
        answer: 'beim',
        distractors: ['bei der', 'am'],
        explanation:
            '[[bei + dem = beim]] مع المذكّر والمحايد: [[beim Übersetzen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-48',
    titleGerman: 'Rückzahlung einer Kaution',
    title: 'استرداد مبلغ الضمان',
    situation: Phrase(
      'Sie sind vor vier Monaten ausgezogen und haben Ihre Kaution noch nicht zurückbekommen. Schreiben Sie Ihrem früheren Vermieter, Herrn Thoma.',
      'غادرت شقّتك قبل أربعة أشهر ولم تستردّ مبلغ الضمان بعد. اكتب إلى المؤجّر السابق السيد [[Thoma]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase('Beschreiben Sie die Situation.', 'صف الوضع.'),
      Phrase(
        'Erklären Sie, welche Folgen das für Sie hat.',
        'اشرح نتائج ذلك عليك.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Thoma,',
      'die drei Jahre in Ihrer Wohnung in der Kastanienallee habe ich in guter Erinnerung. Auf Ihre Hilfe konnte ich mich dort immer verlassen.',
      'Umso mehr wundert es mich, dass ich meine Kaution von 1.200 Euro noch nicht zurückerhalten habe. Bei der Übergabe am 30. Juni haben wir gemeinsam festgestellt, dass alles in Ordnung ist. Das Protokoll tragen unsere beiden Unterschriften.',
      'Für mich ist dieses Geld wichtig, weil ich meinem Bruder die Kaution für die neue Wohnung noch schulde.',
      'Bitte überweisen Sie mir den Betrag bis zum 15. November. Falls Sie ihn nicht auf einmal zahlen können, wäre ich auch mit zwei Teilen einverstanden.',
      'Mit freundlichen Grüßen\nSelim Belhaj',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Auf Ihre Hilfe konnte ich mich verlassen.',
        distractors: [
          'An Ihre Hilfe konnte ich mich verlassen.',
          'Auf Ihre Hilfe ich konnte mich verlassen.',
          'Auf Ihre Hilfe konnte ich verlassen.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich verlassen auf]].',
      ),
    ],
    message: 'Sehr geehrte Frau Vogt,\nich habe Ihnen das Geld vor drei Wochen ___. Leider ist die Ware bis heute nicht ___. Bitte zahlen Sie mir den Betrag innerhalb von zehn Tagen ___.\nMit freundlichen Grüßen\nMariem Khlifi',
    gaps: [
      WritingGap(
        answer: 'überwiesen',
        distractors: ['überweisen', 'überwies'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ich habe … überwiesen]].',
      ),
      WritingGap(
        answer: 'angekommen',
        distractors: ['ankommen', 'angekommt'],
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[ist … angekommen]].',
      ),
      WritingGap(
        answer: 'zurück',
        distractors: ['ab', 'vor'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[zahlen Sie … zurück]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-2-49',
    titleGerman: 'Ein Dienstwagen für den Außendienst',
    title: 'سيارة عمل للزيارات الخارجية',
    situation: Phrase(
      'Sie arbeiten bei einem ambulanten Pflegedienst und besuchen Ihre Patienten mit dem eigenen Auto. Schreiben Sie der Geschäftsführerin, Frau Mertens.',
      'تعمل في خدمة رعاية منزلية وتزور مرضاك بسيارتك الخاصة. اكتب إلى المديرة السيدة [[Mertens]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie, welche Schwierigkeiten es gibt.',
        'صف الصعوبات الموجودة.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Mertens,',
      'täglich fahre ich mit meinem privaten Auto zu elf Patienten. Da dies immer schwieriger wird, möchte ich Sie um eine Lösung bitten.',
      'Mein Wagen ist vierzehn Jahre alt und war in diesem Winter dreimal in der Werkstatt. Zweimal musste ich deshalb Termine absagen, und eine Patientin wartete vergeblich auf ihre Spritze.',
      'Ich weiß, dass ein neues Auto teuer ist und der Betrieb gerade erst umgezogen ist.',
      'Vielleicht könnten sich zwei Kolleginnen mit verschiedenen Schichten einen Wagen teilen. Für die Patienten in der Innenstadt würde mir sogar ein Elektrofahrrad reichen, denn dort findet man ohnehin keinen Parkplatz.',
      'Gern bespreche ich die Einzelheiten persönlich mit Ihnen.',
      'Mit freundlichen Grüßen\nHouda Ben Youssef',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Zwei Kolleginnen könnten sich einen Wagen teilen.',
        distractors: [
          'Zwei Kolleginnen könnten sich einen Wagen geteilt.',
          'Zwei Kolleginnen könnten sich ein Wagen teilen.',
          'Zwei Kolleginnen sich könnten einen Wagen teilen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[könnten sich … teilen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Sauer,\nfür meine Kundenbesuche bin ich ___ ein Auto angewiesen. Mein eigenes ist leider ___ gegangen. Könnte ich vorübergehend einen Wagen der Firma ___?\nMit freundlichen Grüßen\nSkander Mejdoub',
    gaps: [
      WritingGap(
        answer: 'auf',
        distractors: ['für', 'an'],
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[angewiesen sein auf]].',
      ),
      WritingGap(
        answer: 'kaputt',
        distractors: ['Kaputtes', 'kaputte'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[ist kaputt gegangen]].',
      ),
      WritingGap(
        answer: 'benutzen',
        distractors: ['benutzt', 'zu benutzen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[könnte ich … benutzen]].',
      ),
    ],
  ),
];
