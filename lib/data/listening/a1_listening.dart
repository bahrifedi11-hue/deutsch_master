import '../../models/conversation.dart';
import '../../models/listening.dart';

/// تمارين الاستماع في A1: واحد لكل نهار في هدف المستوى.
const a1Listening = <ListeningUnit>[
  ListeningUnit(
    id: 'hoeren-a1-01',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Welche Wohnung?',
    title: 'أي شقة؟',
    lines: [
      DialogueLine(
        'Frau Lang',
        'Guten Tag! Kann ich Ihnen helfen?',
        'طاب يومك! هل أستطيع أن أساعدك؟',
      ),
      DialogueLine(
        'Tarek',
        'Ja, bitte. Ich möchte zu Familie Yildiz. Wohnt sie im dritten Stock?',
        'نعم من فضلك. أريد الذهاب إلى عائلة يلدز. هل تسكن في الطابق الثالث؟',
      ),
      DialogueLine(
        'Frau Lang',
        'Nein, im dritten Stock wohne ich. Familie Yildiz wohnt im vierten.',
        'لا، في الطابق الثالث أسكن أنا. عائلة يلدز تسكن في الرابع.',
      ),
      DialogueLine(
        'Tarek',
        'Ach so. Links oder rechts?',
        'آه، فهمت. إلى اليسار أم إلى اليمين؟',
      ),
      DialogueLine(
        'Frau Lang',
        'Rechts, die Wohnung mit der roten Tür. Aber der Aufzug ist heute kaputt.',
        'إلى اليمين، الشقة ذات الباب الأحمر. لكن المصعد معطّل اليوم.',
      ),
      DialogueLine(
        'Tarek',
        'Kein Problem, dann nehme ich die Treppe. Danke!',
        'لا مشكلة، إذن أصعد بالدرج. شكراً!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wo wohnt Familie Yildiz?',
        options: ['Im dritten Stock.', 'Im vierten Stock.', 'Im ersten Stock.'],
        answer: 1,
        explanation: '[[Familie Yildiz wohnt im vierten]]. أما الطابق الثالث فتسكن فيه السيدة لانغ.',
      ),
      ListeningQuestion(
        'Welche Farbe hat die Tür?',
        options: ['Rot.', 'Grün.', 'Weiß.'],
        answer: 0,
        explanation: 'تقول السيدة لانغ: [[die Wohnung mit der roten Tür]]، أي الباب أحمر.',
      ),
      ListeningQuestion(
        'Wie geht Tarek nach oben?',
        options: ['Mit dem Aufzug.', 'Er wartet unten.', 'Zu Fuß.'],
        answer: 2,
        explanation: 'المصعد معطّل، لذلك يقول: [[dann nehme ich die Treppe]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-02',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Der Zug nach Hamburg',
    title: 'القطار إلى هامبورغ',
    lines: [
      DialogueLine(
        'Durchsage',
        'Achtung an Gleis sieben!',
        'انتباه على الرصيف السابع!',
      ),
      DialogueLine(
        'Durchsage',
        'Der Zug nach Hamburg hat heute zwanzig Minuten Verspätung.',
        'قطار هامبورغ متأخّر اليوم عشرين دقيقة.',
      ),
      DialogueLine(
        'Durchsage',
        'Er fährt heute nicht von Gleis sieben, sondern von Gleis neun.',
        'لا ينطلق اليوم من الرصيف السابع، بل من الرصيف التاسع.',
      ),
      DialogueLine(
        'Durchsage',
        'Bitte gehen Sie jetzt zu Gleis neun.',
        'اذهبوا الآن من فضلكم إلى الرصيف التاسع.',
      ),
      DialogueLine(
        'Durchsage',
        'Im Zug gibt es heute leider kein Restaurant.',
        'لا يوجد مطعم في القطار اليوم مع الأسف.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Der Zug nach Hamburg ist pünktlich.',
        correct: false,
        explanation: 'القطار ليس في موعده: [[zwanzig Minuten Verspätung]] تعني تأخيراً بعشرين دقيقة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Reisenden sollen zu Gleis neun gehen.',
        correct: true,
        explanation:
            'يُطلب منهم ذلك مباشرة: [[Bitte gehen Sie jetzt zu Gleis neun]].',
      ),
      ListeningQuestion.trueFalse(
        'Im Zug kann man im Restaurant essen.',
        correct: false,
        explanation: '[[kein Restaurant]] تنفي وجود مطعم: [[kein]] تنفي الاسم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-03',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Der Termin bei Doktor Vogt',
    title: 'الموعد عند الدكتور فوغت',
    lines: [
      DialogueLine(
        'Praxis Dr. Vogt',
        'Guten Tag, Herr Karimi, hier ist die Praxis Doktor Vogt.',
        'طاب يومك يا سيد كريمي، هنا عيادة الدكتور فوغت.',
      ),
      DialogueLine(
        'Praxis Dr. Vogt',
        'Sie haben morgen um neun Uhr einen Termin.',
        'لديك موعد غداً في الساعة التاسعة.',
      ),
      DialogueLine(
        'Praxis Dr. Vogt',
        'Leider ist der Doktor morgen krank.',
        'مع الأسف، الدكتور مريض غداً.',
      ),
      DialogueLine(
        'Praxis Dr. Vogt',
        'Können Sie am Donnerstag um elf Uhr kommen?',
        'هل تستطيع أن تأتي يوم الخميس في الساعة الحادية عشرة؟',
      ),
      DialogueLine(
        'Praxis Dr. Vogt',
        'Bitte rufen Sie uns heute bis siebzehn Uhr an.',
        'اتصل بنا اليوم من فضلك قبل الساعة الخامسة مساءً.',
      ),
      DialogueLine(
        'Praxis Dr. Vogt',
        'Und bringen Sie bitte Ihre Karte mit. Auf Wiederhören!',
        'وأحضر معك بطاقتك من فضلك. إلى اللقاء!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum gibt es morgen keinen Termin?',
        options: [
          'Die Praxis hat Urlaub.',
          'Herr Karimi ist krank.',
          'Der Doktor ist krank.',
        ],
        answer: 2,
        explanation: '[[Leider ist der Doktor morgen krank]]: المريض هو الطبيب، لا السيد كريمي.',
      ),
      ListeningQuestion(
        'Wann ist der neue Termin?',
        options: [
          'Am Donnerstag um elf Uhr.',
          'Am Donnerstag um neun Uhr.',
          'Morgen um elf Uhr.',
        ],
        answer: 0,
        explanation: 'الموعد المقترح: [[am Donnerstag um elf Uhr]]. أما التاسعة فكانت الموعد القديم.',
      ),
      ListeningQuestion(
        'Was soll Herr Karimi heute machen?',
        options: [
          'Zur Praxis gehen.',
          'Die Praxis anrufen.',
          'Eine Karte kaufen.',
        ],
        answer: 1,
        explanation: '[[rufen Sie uns heute … an]]: الفعل [[anrufen]] ينفصل، و[[an]] تأتي في آخر الجملة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-04',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Im Restaurant bestellen',
    title: 'الطلب في المطعم',
    lines: [
      DialogueLine(
        'Kellner',
        'Guten Abend! Was möchten Sie essen?',
        'مساء الخير! ماذا تريدين أن تأكلي؟',
      ),
      DialogueLine(
        'Frau Sommer',
        'Ich esse kein Fleisch. Haben Sie Fisch?',
        'أنا لا آكل اللحم. هل لديكم سمك؟',
      ),
      DialogueLine(
        'Kellner',
        'Heute leider nicht. Aber die Gemüsesuppe ist sehr gut.',
        'اليوم لا مع الأسف. لكن حساء الخضار لذيذ جداً.',
      ),
      DialogueLine(
        'Frau Sommer',
        'Gut, dann nehme ich die Suppe und einen kleinen Salat.',
        'حسناً، إذن آخذ الحساء وسلطة صغيرة.',
      ),
      DialogueLine(
        'Kellner',
        'Und zu trinken? Ein Wasser?',
        'وماذا تشربين؟ ماء؟',
      ),
      DialogueLine(
        'Frau Sommer',
        'Nein, lieber einen Apfelsaft, bitte.',
        'لا، أفضّل عصير تفاح من فضلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was isst Frau Sommer?',
        options: [
          'Suppe und Salat.',
          'Fisch und Salat.',
          'Fleisch mit Gemüse.',
        ],
        answer: 0,
        explanation: 'تقول: [[dann nehme ich die Suppe und einen kleinen Salat]]. السمك غير موجود اليوم.',
      ),
      ListeningQuestion(
        'Was gibt es heute nicht?',
        options: ['Gemüsesuppe.', 'Fisch.', 'Apfelsaft.'],
        answer: 1,
        explanation: 'تسأل عن السمك فيجيب النادل: [[Heute leider nicht]].',
      ),
      ListeningQuestion(
        'Was trinkt sie?',
        options: ['Wasser.', 'Tee.', 'Apfelsaft.'],
        answer: 2,
        explanation:
            '[[lieber]] تعني «أفضّل»: ترفض الماء وتختار [[einen Apfelsaft]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-05',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Angebote im Supermarkt',
    title: 'عروض في السوبرماركت',
    lines: [
      DialogueLine(
        'Durchsage',
        'Liebe Kundinnen und Kunden!',
        'زبوناتنا وزبائننا الأعزاء!',
      ),
      DialogueLine(
        'Durchsage',
        'Heute sind die Tomaten besonders billig: Ein Kilo kostet nur einen Euro fünfzig.',
        'اليوم الطماطم رخيصة جداً: الكيلو بيورو وخمسين سنتاً فقط.',
      ),
      DialogueLine(
        'Durchsage',
        'Unser Brot ist frisch. Sie finden es neben der Kasse.',
        'خبزنا طازج. تجدونه بجانب الصندوق.',
      ),
      DialogueLine(
        'Durchsage',
        'Bitte beachten Sie: Wir schließen heute schon um achtzehn Uhr.',
        'انتبهوا من فضلكم: نغلق اليوم باكراً في الساعة السادسة مساءً.',
      ),
      DialogueLine(
        'Durchsage',
        'Morgen sind wir wieder bis zwanzig Uhr für Sie da.',
        'غداً نبقى في خدمتكم من جديد حتى الساعة الثامنة مساءً.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Ein Kilo Tomaten kostet heute einen Euro fünfzig.',
        correct: true,
        explanation: '[[Ein Kilo kostet nur einen Euro fünfzig]]: يورو واحد وخمسون سنتاً.',
      ),
      ListeningQuestion.trueFalse(
        'Das Brot ist neben den Tomaten.',
        correct: false,
        explanation: 'الخبز [[neben der Kasse]]، أي بجانب الصندوق.',
      ),
      ListeningQuestion.trueFalse(
        'Der Supermarkt schließt heute um zwanzig Uhr.',
        correct: false,
        explanation:
            'اليوم الإغلاق [[um achtzehn Uhr]]، والساعة الثامنة مساءً غداً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-06',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Mia kommt später',
    title: 'ميا تصل متأخّرة',
    lines: [
      DialogueLine(
        'Mia',
        'Hallo Jonas, hier ist Mia.',
        'مرحباً يوناس، أنا ميا.',
      ),
      DialogueLine(
        'Mia',
        'Du, ich bin noch im Büro und komme später.',
        'اسمع، ما زلت في المكتب وسأتأخّر.',
      ),
      DialogueLine(
        'Mia',
        'Der Film beginnt um acht, richtig?',
        'يبدأ الفيلم في الثامنة، أليس كذلك؟',
      ),
      DialogueLine(
        'Mia',
        'Dann treffen wir uns nicht im Café, sondern direkt vor dem Kino.',
        'إذن لا نلتقي في المقهى، بل مباشرة أمام السينما.',
      ),
      DialogueLine(
        'Mia',
        'Kannst du bitte schon die Karten kaufen? Ich bezahle dann die Cola.',
        'هل تستطيع أن تشتري التذاكر من فضلك؟ وأنا أدفع ثمن الكولا.',
      ),
      DialogueLine('Mia', 'Bis gleich!', 'إلى اللقاء بعد قليل!'),
    ],
    questions: [
      ListeningQuestion(
        'Wo ist Mia jetzt?',
        options: ['Im Café.', 'Im Büro.', 'Vor dem Kino.'],
        answer: 1,
        explanation:
            'تقول: [[ich bin noch im Büro]]. [[noch]] تعني أنها ما زالت هناك.',
      ),
      ListeningQuestion(
        'Wo treffen sich Mia und Jonas?',
        options: ['Vor dem Kino.', 'Im Café.', 'Im Büro.'],
        answer: 0,
        explanation: '[[nicht im Café, sondern direkt vor dem Kino]]: ما بعد [[sondern]] هو الصحيح.',
      ),
      ListeningQuestion(
        'Was soll Jonas kaufen?',
        options: ['Cola.', 'Kaffee.', 'Die Karten.'],
        answer: 2,
        explanation: 'تسأله: [[Kannst du bitte schon die Karten kaufen?]] والكولا تدفعها هي.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-07',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Am Fahrkartenschalter',
    title: 'عند شباك التذاكر',
    lines: [
      DialogueLine(
        'Samir',
        'Guten Morgen, eine Fahrkarte nach Köln, bitte.',
        'صباح الخير، تذكرة إلى كولونيا من فضلك.',
      ),
      DialogueLine(
        'Mitarbeiterin',
        'Einfach oder hin und zurück?',
        'ذهاب فقط أم ذهاب وإياب؟',
      ),
      DialogueLine(
        'Samir',
        'Einfach. Wann fährt der nächste Zug?',
        'ذهاب فقط. متى ينطلق القطار القادم؟',
      ),
      DialogueLine(
        'Mitarbeiterin',
        'Um zehn Uhr fünfzehn. Aber da müssen Sie in Bonn umsteigen.',
        'في العاشرة والربع. لكن عليك أن تغيّر القطار في بون.',
      ),
      DialogueLine('Samir', 'Und ohne Umsteigen?', 'ومن دون تغيير القطار؟'),
      DialogueLine(
        'Mitarbeiterin',
        'Um elf Uhr. Der Zug kostet neunundzwanzig Euro.',
        'في الحادية عشرة. القطار بتسعة وعشرين يورو.',
      ),
      DialogueLine(
        'Samir',
        'Dann nehme ich den Zug um elf.',
        'إذن آخذ قطار الحادية عشرة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wohin fährt Samir?',
        options: ['Nach Bonn.', 'Nach Hamburg.', 'Nach Köln.'],
        answer: 2,
        explanation: 'يطلب [[eine Fahrkarte nach Köln]]. أما بون فهي مكان تغيير القطار فقط.',
      ),
      ListeningQuestion(
        'Wann fährt er?',
        options: ['Um zehn Uhr fünfzehn.', 'Um elf Uhr.', 'Um neun Uhr.'],
        answer: 1,
        explanation: 'يختار القطار المباشر: [[Dann nehme ich den Zug um elf]].',
      ),
      ListeningQuestion(
        'Was kostet die Fahrkarte?',
        options: ['29 Euro.', '92 Euro.', '19 Euro.'],
        answer: 0,
        explanation: '[[neunundzwanzig]]: في الألمانية تأتي الآحاد قبل العشرات، تسعة وعشرون.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-08',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Im Schwimmbad',
    title: 'في المسبح',
    lines: [
      DialogueLine(
        'Durchsage',
        'Liebe Badegäste, bitte hören Sie kurz zu.',
        'ضيوف المسبح الأعزاء، انتبهوا لحظة من فضلكم.',
      ),
      DialogueLine(
        'Durchsage',
        'Das große Becken ist heute ab fünfzehn Uhr geschlossen.',
        'الحوض الكبير مغلق اليوم ابتداءً من الساعة الثالثة بعد الظهر.',
      ),
      DialogueLine(
        'Durchsage',
        'Dann beginnt dort der Schwimmkurs für Kinder.',
        'في ذلك الوقت تبدأ هناك دورة السباحة للأطفال.',
      ),
      DialogueLine(
        'Durchsage',
        'Das kleine Becken ist den ganzen Tag offen.',
        'الحوض الصغير مفتوح طوال اليوم.',
      ),
      DialogueLine(
        'Durchsage',
        'Und noch eine Bitte: Laufen Sie hier nicht, der Boden ist nass!',
        'ورجاء آخر: لا تركضوا هنا، فالأرض مبلّلة!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Ab fünfzehn Uhr ist das große Becken zu.',
        correct: true,
        explanation: '[[geschlossen]] و[[zu]] بمعنى واحد هنا: مغلق، ابتداءً من الثالثة بعد الظهر.',
      ),
      ListeningQuestion.trueFalse(
        'Der Schwimmkurs ist im kleinen Becken.',
        correct: false,
        explanation: 'الدورة في الحوض الكبير: [[dort]] تعود إليه.',
      ),
      ListeningQuestion.trueFalse(
        'Man darf im Schwimmbad nicht laufen.',
        correct: true,
        explanation: '[[Laufen Sie hier nicht]] طلب منفي، والسبب: [[der Boden ist nass]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-09',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Das Auto ist fertig',
    title: 'السيارة جاهزة',
    lines: [
      DialogueLine(
        'Autohaus Brandt',
        'Guten Tag, Frau Nowak, hier ist das Autohaus Brandt.',
        'طاب يومك يا سيدة نوفاك، هنا ورشة سيارات براندت.',
      ),
      DialogueLine(
        'Autohaus Brandt',
        'Ihr Auto ist jetzt fertig.',
        'سيارتك جاهزة الآن.',
      ),
      DialogueLine(
        'Autohaus Brandt',
        'Die Reparatur kostet hundertsechzig Euro.',
        'ثمن التصليح مئة وستون يورو.',
      ),
      DialogueLine(
        'Autohaus Brandt',
        'Sie können das Auto heute bis achtzehn Uhr abholen.',
        'تستطيعين أن تأخذي السيارة اليوم حتى السادسة مساءً.',
      ),
      DialogueLine(
        'Autohaus Brandt',
        'Morgen ist Samstag, da haben wir nur bis zwölf Uhr offen.',
        'غداً السبت، نفتح فقط حتى الثانية عشرة.',
      ),
      DialogueLine(
        'Autohaus Brandt',
        'Vielen Dank und auf Wiederhören!',
        'شكراً جزيلاً وإلى اللقاء!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was kostet die Reparatur?',
        options: ['60 Euro.', '160 Euro.', '106 Euro.'],
        answer: 1,
        explanation:
            '[[hundertsechzig]] = [[hundert]] (مئة) + [[sechzig]] (ستون).',
      ),
      ListeningQuestion(
        'Bis wann ist das Autohaus heute offen?',
        options: ['Bis zwölf Uhr.', 'Bis sechzehn Uhr.', 'Bis achtzehn Uhr.'],
        answer: 2,
        explanation:
            'اليوم [[bis achtzehn Uhr]]، أما الثانية عشرة فهي ليوم السبت.',
      ),
      ListeningQuestion(
        'Welcher Tag ist heute?',
        options: ['Freitag.', 'Samstag.', 'Sonntag.'],
        answer: 0,
        explanation: '[[Morgen ist Samstag]]، إذن اليوم هو الجمعة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-10',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Eine Jacke kaufen',
    title: 'شراء سترة',
    lines: [
      DialogueLine(
        'Verkäuferin',
        'Hallo, suchen Sie etwas?',
        'مرحباً، هل تبحث عن شيء؟',
      ),
      DialogueLine(
        'Lukas',
        'Ja, eine Jacke für den Winter. Die blaue hier gefällt mir.',
        'نعم، سترة للشتاء. هذه الزرقاء تعجبني.',
      ),
      DialogueLine(
        'Verkäuferin',
        'Welche Größe brauchen Sie?',
        'أي مقاس تحتاج؟',
      ),
      DialogueLine(
        'Lukas',
        'Größe M. Oh, die ist zu klein. Haben Sie die auch in L?',
        'مقاس M. أوه، إنها صغيرة جداً. هل لديكم منها مقاس L؟',
      ),
      DialogueLine(
        'Verkäuferin',
        'In L haben wir nur noch die schwarze.',
        'في مقاس L بقيت لدينا السوداء فقط.',
      ),
      DialogueLine(
        'Lukas',
        'Schwarz ist auch schön. Was kostet sie?',
        'الأسود جميل أيضاً. كم ثمنها؟',
      ),
      DialogueLine(
        'Verkäuferin',
        'Sie ist reduziert: siebzig Euro.',
        'عليها تخفيض: سبعون يورو.',
      ),
      DialogueLine('Lukas', 'Super, die nehme ich.', 'ممتاز، سآخذها.'),
    ],
    questions: [
      ListeningQuestion(
        'Was ist das Problem mit der blauen Jacke?',
        options: ['Sie ist zu teuer.', 'Sie ist zu klein.', 'Sie ist zu groß.'],
        answer: 1,
        explanation: 'يجرّبها ويقول: [[die ist zu klein]].',
      ),
      ListeningQuestion(
        'Welche Jacke kauft Lukas?',
        options: ['Die blaue.', 'Er kauft keine Jacke.', 'Die schwarze.'],
        answer: 2,
        explanation:
            'في مقاس L توجد السوداء فقط، وفي النهاية يقول: [[die nehme ich]].',
      ),
      ListeningQuestion(
        'Wie viel kostet die Jacke?',
        options: ['70 Euro.', '17 Euro.', '77 Euro.'],
        answer: 0,
        explanation: '[[siebzig]] سبعون، و[[siebzehn]] سبعة عشر: انتبه إلى نهاية الكلمة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-11',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Am Flughafen',
    title: 'في المطار',
    lines: [
      DialogueLine(
        'Durchsage',
        'Achtung, eine Information für die Fluggäste nach Zürich.',
        'انتباه، معلومة لركّاب رحلة زيورخ.',
      ),
      DialogueLine(
        'Durchsage',
        'Ihr Flug ist jetzt zum Einsteigen bereit.',
        'رحلتكم جاهزة الآن لصعود الركّاب.',
      ),
      DialogueLine(
        'Durchsage',
        'Bitte kommen Sie zu Ausgang B zwölf.',
        'تعالوا من فضلكم إلى البوابة B 12.',
      ),
      DialogueLine(
        'Durchsage',
        'Familien mit kleinen Kindern steigen zuerst ein.',
        'العائلات مع أطفال صغار تصعد أولاً.',
      ),
      DialogueLine(
        'Durchsage',
        'Haben Sie bitte Ihren Pass und Ihre Bordkarte in der Hand.',
        'جهّزوا من فضلكم جواز السفر وبطاقة الصعود في اليد.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Fluggäste nach Zürich sollen noch warten.',
        correct: false,
        explanation: 'الصعود يبدأ الآن: [[jetzt zum Einsteigen bereit]].',
      ),
      ListeningQuestion.trueFalse(
        'Familien mit kleinen Kindern dürfen zuerst einsteigen.',
        correct: true,
        explanation: '[[steigen zuerst ein]]: [[zuerst]] تعني «قبل الآخرين».',
      ),
      ListeningQuestion.trueFalse(
        'Man braucht nur die Bordkarte.',
        correct: false,
        explanation:
            'يحتاج الركّاب إلى شيئين: [[Ihren Pass und Ihre Bordkarte]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-12',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Omas Geburtstag',
    title: 'عيد ميلاد الجدة',
    lines: [
      DialogueLine(
        'Papa',
        'Hallo Lea, hier ist Papa.',
        'مرحباً ليا، أنا بابا.',
      ),
      DialogueLine(
        'Papa',
        'Du weißt, Oma hat am Sonntag Geburtstag. Sie wird achtzig!',
        'تعرفين أن عيد ميلاد الجدة يوم الأحد. ستبلغ الثمانين!',
      ),
      DialogueLine(
        'Papa',
        'Wir feiern bei uns im Garten, um drei Uhr.',
        'نحتفل عندنا في الحديقة في الساعة الثالثة.',
      ),
      DialogueLine(
        'Papa',
        'Mama macht den Kuchen. Kannst du Blumen mitbringen?',
        'ماما تحضّر الكعكة. هل تستطيعين أن تحضري زهوراً؟',
      ),
      DialogueLine(
        'Papa',
        'Und komm bitte mit dem Bus, wir haben keinen Parkplatz.',
        'وتعالي بالحافلة من فضلك، فليس عندنا مكان لركن السيارة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie alt wird Oma?',
        options: ['Achtzehn.', 'Achtzig.', 'Achtundachtzig.'],
        answer: 1,
        explanation: '[[Sie wird achtzig]]: النهاية [[-zig]] للعشرات، ثمانون.',
      ),
      ListeningQuestion(
        'Wo ist die Feier?',
        options: ['Im Restaurant.', 'Bei Oma.', 'Im Garten der Eltern.'],
        answer: 2,
        explanation: 'يقول الأب: [[Wir feiern bei uns im Garten]]. [[bei uns]] تعني في بيت الوالدين.',
      ),
      ListeningQuestion(
        'Was soll Lea mitbringen?',
        options: ['Blumen.', 'Einen Kuchen.', 'Getränke.'],
        answer: 0,
        explanation:
            '[[Kannst du Blumen mitbringen?]] أما الكعكة فتحضّرها الأم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-13',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Nach dem Weg fragen',
    title: 'السؤال عن الطريق',
    lines: [
      DialogueLine(
        'Amira',
        'Entschuldigung, wo ist die Post?',
        'عفواً، أين مكتب البريد؟',
      ),
      DialogueLine(
        'Passant',
        'Die Post? Gehen Sie hier geradeaus bis zur Ampel.',
        'مكتب البريد؟ امشي هنا مستقيماً حتى إشارة المرور.',
      ),
      DialogueLine('Amira', 'Und dann links?', 'ثم إلى اليسار؟'),
      DialogueLine(
        'Passant',
        'Nein, an der Ampel rechts. Die Post ist neben der Bäckerei.',
        'لا، عند الإشارة إلى اليمين. مكتب البريد بجانب المخبز.',
      ),
      DialogueLine('Amira', 'Ist es weit?', 'هل هو بعيد؟'),
      DialogueLine(
        'Passant',
        'Nein, nur fünf Minuten zu Fuß. Aber sie macht um zwölf zu!',
        'لا، خمس دقائق فقط مشياً. لكنه يغلق في الثانية عشرة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was macht Amira an der Ampel?',
        options: ['Sie geht links.', 'Sie geht rechts.', 'Sie geht geradeaus.'],
        answer: 1,
        explanation: 'تسأل: [[Und dann links?]] فيصحّح لها: [[Nein, an der Ampel rechts]].',
      ),
      ListeningQuestion(
        'Wo ist die Post?',
        options: ['Neben der Bäckerei.', 'An der Ampel.', 'Neben der Bank.'],
        answer: 0,
        explanation: '[[Die Post ist neben der Bäckerei]]. الإشارة هي المكان الذي تغيّر فيه الاتجاه.',
      ),
      ListeningQuestion(
        'Wie lange dauert der Weg?',
        options: ['Zwölf Minuten.', 'Fünfzehn Minuten.', 'Fünf Minuten.'],
        answer: 2,
        explanation:
            '[[nur fünf Minuten zu Fuß]]. أما [[um zwölf]] فهو وقت الإغلاق.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-14',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Ein Kind sucht seine Mutter',
    title: 'طفل يبحث عن أمه',
    lines: [
      DialogueLine(
        'Durchsage',
        'Achtung, eine wichtige Information!',
        'انتباه، معلومة مهمّة!',
      ),
      DialogueLine(
        'Durchsage',
        'Der kleine Emil sucht seine Mutter.',
        'الصغير إميل يبحث عن أمه.',
      ),
      DialogueLine(
        'Durchsage',
        'Er ist vier Jahre alt und trägt einen gelben Pullover.',
        'عمره أربع سنوات ويلبس كنزة صفراء.',
      ),
      DialogueLine(
        'Durchsage',
        'Er wartet an der Information im Erdgeschoss, direkt am Eingang.',
        'ينتظر عند الاستعلامات في الطابق الأرضي، عند المدخل مباشرة.',
      ),
      DialogueLine(
        'Durchsage',
        'Die Mutter von Emil soll bitte sofort kommen.',
        'على أم إميل أن تأتي حالاً من فضلها.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Emil ist vier Jahre alt.',
        correct: true,
        explanation: '[[Er ist vier Jahre alt]]: نقول العمر بالفعل [[sein]]، لا [[haben]].',
      ),
      ListeningQuestion.trueFalse(
        'Emil trägt einen blauen Pullover.',
        correct: false,
        explanation: 'لون الكنزة أصفر: [[einen gelben Pullover]].',
      ),
      ListeningQuestion.trueFalse(
        'Emil wartet im Erdgeschoss.',
        correct: true,
        explanation:
            '[[an der Information im Erdgeschoss]]، أي في الطابق الأرضي.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-15',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Der Deutschkurs beginnt',
    title: 'بداية دورة الألمانية',
    lines: [
      DialogueLine(
        'Sprachschule',
        'Guten Tag, Frau Diallo, hier ist die Sprachschule Lingua Nova.',
        'طاب يومك يا سيدة ديالو، هنا مدرسة اللغات «لينغوا نوفا».',
      ),
      DialogueLine(
        'Sprachschule',
        'Ihr Deutschkurs beginnt am Montag, dem dritten März.',
        'تبدأ دورتك للألمانية يوم الاثنين الثالث من مارس.',
      ),
      DialogueLine(
        'Sprachschule',
        'Der Unterricht ist immer von neun bis zwölf Uhr.',
        'الدرس دائماً من التاسعة إلى الثانية عشرة.',
      ),
      DialogueLine(
        'Sprachschule',
        'Sie sind in Raum zwanzig, im zweiten Stock.',
        'أنتِ في القاعة عشرين في الطابق الثاني.',
      ),
      DialogueLine(
        'Sprachschule',
        'Das Buch bekommen Sie im Kurs. Bringen Sie nur ein Heft und einen Stift mit.',
        'الكتاب تحصلين عليه في الدورة. أحضري معك دفتراً وقلماً فقط.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wann beginnt der Kurs?',
        options: [
          'Am zweiten März.',
          'Am dreizehnten März.',
          'Am dritten März.',
        ],
        answer: 2,
        explanation:
            '[[am Montag, dem dritten März]]: [[dritten]] من العدد [[drei]].',
      ),
      ListeningQuestion(
        'Wo ist der Unterricht?',
        options: ['In Raum zwanzig.', 'In Raum zwei.', 'In Raum zwölf.'],
        answer: 0,
        explanation:
            '[[in Raum zwanzig, im zweiten Stock]]: القاعة 20، والطابق 2.',
      ),
      ListeningQuestion(
        'Was muss Frau Diallo mitbringen?',
        options: ['Das Kursbuch.', 'Heft und Stift.', 'Einen Pass.'],
        answer: 1,
        explanation:
            'الكتاب تعطيه المدرسة؛ تُحضر هي [[nur ein Heft und einen Stift]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-16',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Pläne für Samstag',
    title: 'خطط يوم السبت',
    lines: [
      DialogueLine(
        'Nele',
        'Omar, was machst du am Samstag?',
        'عمر، ماذا تفعل يوم السبت؟',
      ),
      DialogueLine(
        'Omar',
        'Am Vormittag muss ich arbeiten. Am Nachmittag habe ich Zeit.',
        'صباحاً يجب أن أعمل. بعد الظهر عندي وقت.',
      ),
      DialogueLine('Nele', 'Wollen wir schwimmen gehen?', 'هل نذهب للسباحة؟'),
      DialogueLine(
        'Omar',
        'Ach, es ist so kalt. Gehen wir lieber ins Museum!',
        'آه، الجو بارد جداً. لنذهب بالأحرى إلى المتحف!',
      ),
      DialogueLine(
        'Nele',
        'Gute Idee. Um wie viel Uhr?',
        'فكرة جيدة. في أي ساعة؟',
      ),
      DialogueLine(
        'Omar',
        'Um halb drei am Eingang. Danach können wir Kaffee trinken.',
        'في الثانية والنصف عند المدخل. بعد ذلك نستطيع أن نشرب القهوة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was macht Omar am Samstagvormittag?',
        options: ['Er schläft.', 'Er arbeitet.', 'Er geht schwimmen.'],
        answer: 1,
        explanation:
            '[[Am Vormittag muss ich arbeiten]]. وقته الحرّ بعد الظهر.',
      ),
      ListeningQuestion(
        'Wohin gehen Nele und Omar?',
        options: ['Ins Schwimmbad.', 'Ins Kino.', 'Ins Museum.'],
        answer: 2,
        explanation: 'السباحة اقتراح نيله، وعمر يغيّره: [[Gehen wir lieber ins Museum!]]',
      ),
      ListeningQuestion(
        'Wann treffen sie sich?',
        options: ['Um 14.30 Uhr.', 'Um 15.30 Uhr.', 'Um 13.30 Uhr.'],
        answer: 0,
        explanation: '[[halb drei]] تعني نصف ساعة قبل الثالثة، أي 14:30.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-17',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'In der Bibliothek',
    title: 'في المكتبة العامة',
    lines: [
      DialogueLine(
        'Durchsage',
        'Liebe Besucherinnen und Besucher, es ist jetzt Viertel vor sieben.',
        'زائراتنا وزوّارنا الأعزاء، الساعة الآن السابعة إلا ربعاً.',
      ),
      DialogueLine(
        'Durchsage',
        'Die Bibliothek schließt in fünfzehn Minuten.',
        'تغلق المكتبة بعد خمس عشرة دقيقة.',
      ),
      DialogueLine(
        'Durchsage',
        'Möchten Sie noch Bücher ausleihen? Dann gehen Sie bitte jetzt zur Kasse im Erdgeschoss.',
        'هل تريدون استعارة كتب بعد؟ إذن اذهبوا الآن من فضلكم إلى الشباك في الطابق الأرضي.',
      ),
      DialogueLine(
        'Durchsage',
        'Die Computer sind schon aus.',
        'الحواسيب مطفأة بالفعل.',
      ),
      DialogueLine(
        'Durchsage',
        'Morgen ist Sonntag, da haben wir nicht geöffnet.',
        'غداً الأحد، ونحن لا نفتح فيه.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Bibliothek schließt um sieben Uhr.',
        correct: true,
        explanation: '[[Viertel vor sieben]] زائد [[fünfzehn Minuten]] = السابعة تماماً.',
      ),
      ListeningQuestion.trueFalse(
        'Man kann jetzt noch am Computer arbeiten.',
        correct: false,
        explanation: '[[Die Computer sind schon aus]]: [[aus]] تعني هنا مطفأة.',
      ),
      ListeningQuestion.trueFalse(
        'Morgen ist die Bibliothek zu.',
        correct: true,
        explanation: 'غداً الأحد: [[da haben wir nicht geöffnet]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-18',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Schlüssel vergessen',
    title: 'نسيان المفتاح',
    lines: [
      DialogueLine(
        'Paul',
        'Hallo Schatz, hier ist Paul. Ich habe ein Problem.',
        'مرحباً حبيبتي، أنا باول. عندي مشكلة.',
      ),
      DialogueLine(
        'Paul',
        'Mein Schlüssel liegt zu Hause auf dem Küchentisch.',
        'مفتاحي في البيت على طاولة المطبخ.',
      ),
      DialogueLine(
        'Paul',
        'Wann kommst du nach Hause?',
        'متى تعودين إلى البيت؟',
      ),
      DialogueLine(
        'Paul',
        'Ich warte bei unserer Nachbarin, Frau Weber. Sie macht gerade Tee.',
        'أنتظر عند جارتنا السيدة فيبر. هي تحضّر الشاي الآن.',
      ),
      DialogueLine(
        'Paul',
        'Du musst dich also nicht beeilen. Und bring bitte Milch mit!',
        'فلا داعي أن تستعجلي. وأحضري حليباً من فضلك!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wo ist Pauls Schlüssel?',
        options: ['Im Büro.', 'In der Küche.', 'Bei Frau Weber.'],
        answer: 1,
        explanation: '[[zu Hause auf dem Küchentisch]]، أي في المطبخ.',
      ),
      ListeningQuestion(
        'Wo wartet Paul?',
        options: ['Bei der Nachbarin.', 'Vor der Tür.', 'Im Café.'],
        answer: 0,
        explanation:
            '[[Ich warte bei unserer Nachbarin]]: [[bei]] تعني «عند» شخص.',
      ),
      ListeningQuestion(
        'Was soll Pauls Frau mitbringen?',
        options: ['Tee.', 'Den Schlüssel.', 'Milch.'],
        answer: 2,
        explanation: 'في آخر الرسالة: [[bring bitte Milch mit!]] أما الشاي فتحضّره الجارة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-19',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Beim Arzt',
    title: 'عند الطبيب',
    lines: [
      DialogueLine(
        'Ärztin',
        'Guten Tag, Herr Wolf. Was fehlt Ihnen?',
        'طاب يومك يا سيد فولف. ممَّ تشكو؟',
      ),
      DialogueLine(
        'Herr Wolf',
        'Mein Hals tut weh und ich habe Fieber.',
        'حلقي يؤلمني وعندي حمّى.',
      ),
      DialogueLine('Ärztin', 'Seit wann haben Sie das?', 'منذ متى عندك هذا؟'),
      DialogueLine('Herr Wolf', 'Seit drei Tagen.', 'منذ ثلاثة أيام.'),
      DialogueLine(
        'Ärztin',
        'Nehmen Sie diese Tabletten, zweimal am Tag, nach dem Essen.',
        'خذ هذه الأقراص مرّتين في اليوم بعد الأكل.',
      ),
      DialogueLine('Herr Wolf', 'Darf ich arbeiten?', 'هل يُسمح لي بالعمل؟'),
      DialogueLine(
        'Ärztin',
        'Nein, bleiben Sie bis Freitag im Bett und trinken Sie viel Tee.',
        'لا، ابقَ في السرير حتى يوم الجمعة واشرب كثيراً من الشاي.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was tut Herrn Wolf weh?',
        options: ['Der Kopf.', 'Der Bauch.', 'Der Hals.'],
        answer: 2,
        explanation: 'يقول: [[Mein Hals tut weh]]. الفعل [[wehtun]] ينفصل: [[tut … weh]].',
      ),
      ListeningQuestion(
        'Wie oft nimmt er die Tabletten?',
        options: ['Dreimal am Tag.', 'Zweimal am Tag.', 'Einmal am Tag.'],
        answer: 1,
        explanation: '[[zweimal am Tag]]. أما ثلاثة فهو عدد أيام المرض.',
      ),
      ListeningQuestion(
        'Was soll Herr Wolf machen?',
        options: ['Zu Hause bleiben.', 'Arbeiten.', 'Am Freitag wiederkommen.'],
        answer: 0,
        explanation:
            'الطبيبة تمنعه من العمل: [[bleiben Sie bis Freitag im Bett]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-20',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Der Bus fährt nicht',
    title: 'الحافلة لا تسير',
    lines: [
      DialogueLine(
        'Durchsage',
        'Liebe Fahrgäste, eine Information zur Linie fünf.',
        'ركّابنا الأعزاء، معلومة عن الخط رقم خمسة.',
      ),
      DialogueLine(
        'Durchsage',
        'Der Bus Nummer fünf fährt heute nicht zum Rathaus.',
        'الحافلة رقم خمسة لا تذهب اليوم إلى البلدية.',
      ),
      DialogueLine(
        'Durchsage',
        'Dort ist ein großes Fest.',
        'هناك احتفال كبير.',
      ),
      DialogueLine(
        'Durchsage',
        'Bitte nehmen Sie die Straßenbahn Linie zwei.',
        'خذوا من فضلكم الترام الخط الثاني.',
      ),
      DialogueLine(
        'Durchsage',
        'Sie fährt alle zehn Minuten vom Bahnhof ab.',
        'ينطلق كل عشر دقائق من محطة القطار.',
      ),
      DialogueLine(
        'Durchsage',
        'Ihre Fahrkarte ist auch dort gültig.',
        'تذكرتكم صالحة هناك أيضاً.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Der Bus fährt heute zum Rathaus.',
        correct: false,
        explanation: '[[Der Bus Nummer fünf fährt heute nicht zum Rathaus]]: [[nicht]] تنفي الجملة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Straßenbahn fährt alle zehn Minuten.',
        correct: true,
        explanation: '[[alle zehn Minuten]]: كل عشر دقائق.',
      ),
      ListeningQuestion.trueFalse(
        'Für die Straßenbahn braucht man eine neue Fahrkarte.',
        correct: false,
        explanation:
            'التذكرة نفسها [[auch dort gültig]]، أي صالحة في الترام أيضاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-21',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Die Wohnungsbesichtigung',
    title: 'معاينة الشقة',
    lines: [
      DialogueLine(
        'Herr Busch',
        'Guten Abend, Frau Petrova, hier spricht Busch.',
        'مساء الخير يا سيدة بتروفا، معك بوش.',
      ),
      DialogueLine(
        'Herr Busch',
        'Sie möchten die Wohnung in der Lindenstraße sehen.',
        'تريدين رؤية الشقة في شارع ليندن.',
      ),
      DialogueLine(
        'Herr Busch',
        'Das geht am Mittwoch um halb sechs.',
        'هذا ممكن يوم الأربعاء في الخامسة والنصف.',
      ),
      DialogueLine(
        'Herr Busch',
        'Die Wohnung hat zwei Zimmer und einen Balkon.',
        'الشقة فيها غرفتان وشرفة.',
      ),
      DialogueLine(
        'Herr Busch',
        'Sie kostet sechshundert Euro im Monat, mit Heizung.',
        'إيجارها ستمئة يورو في الشهر مع التدفئة.',
      ),
      DialogueLine(
        'Herr Busch',
        'Tiere sind im Haus leider nicht erlaubt.',
        'الحيوانات غير مسموح بها في المبنى مع الأسف.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wann kann Frau Petrova die Wohnung sehen?',
        options: [
          'Am Mittwoch um 17.30 Uhr.',
          'Am Mittwoch um 18.30 Uhr.',
          'Am Montag um 17.30 Uhr.',
        ],
        answer: 0,
        explanation:
            '[[am Mittwoch um halb sechs]]: نصف ساعة قبل السادسة، أي 17:30.',
      ),
      ListeningQuestion(
        'Wie ist die Wohnung?',
        options: [
          'Sie hat drei Zimmer.',
          'Sie hat einen Balkon.',
          'Sie hat einen Garten.',
        ],
        answer: 1,
        explanation:
            '[[zwei Zimmer und einen Balkon]]: غرفتان لا ثلاث، ولا ذكر لحديقة.',
      ),
      ListeningQuestion(
        'Was ist im Haus verboten?',
        options: ['Kinder.', 'Musik.', 'Tiere.'],
        answer: 2,
        explanation: '[[Tiere sind im Haus leider nicht erlaubt]]: [[nicht erlaubt]] تعني ممنوع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-22',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Im Hotel',
    title: 'في الفندق',
    lines: [
      DialogueLine(
        'Rezeption',
        'Guten Abend, willkommen im Hotel Seeblick!',
        'مساء الخير، أهلاً بك في فندق «زيبليك»!',
      ),
      DialogueLine(
        'Frau Klein',
        'Guten Abend, ich habe ein Zimmer reserviert, auf den Namen Klein.',
        'مساء الخير، حجزت غرفة باسم كلاين.',
      ),
      DialogueLine(
        'Rezeption',
        'Ja, ein Einzelzimmer für drei Nächte. Hier ist Ihr Schlüssel, Zimmer 214.',
        'نعم، غرفة لشخص واحد لثلاث ليالٍ. هذا مفتاحك، الغرفة 214.',
      ),
      DialogueLine(
        'Frau Klein',
        'Danke. Gibt es im Zimmer Internet?',
        'شكراً. هل يوجد إنترنت في الغرفة؟',
      ),
      DialogueLine(
        'Rezeption',
        'Ja, das ist kostenlos. Und Frühstück gibt es ab sieben Uhr.',
        'نعم، وهو مجاني. والفطور ابتداءً من السابعة.',
      ),
      DialogueLine(
        'Frau Klein',
        'Schade, ich muss schon um sechs los.',
        'خسارة، يجب أن أنطلق في السادسة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie lange bleibt Frau Klein?',
        options: ['Zwei Nächte.', 'Drei Nächte.', 'Vier Nächte.'],
        answer: 1,
        explanation: '[[ein Einzelzimmer für drei Nächte]]، أي ثلاث ليالٍ.',
      ),
      ListeningQuestion(
        'Was kostet das Internet?',
        options: ['Sieben Euro.', 'Drei Euro.', 'Es kostet nichts.'],
        answer: 2,
        explanation:
            '[[kostenlos]] تعني مجاني: [[-los]] في آخر الكلمة تعني «من دون».',
      ),
      ListeningQuestion(
        'Warum isst Frau Klein kein Frühstück?',
        options: [
          'Sie muss früh weg.',
          'Es ist zu teuer.',
          'Sie hat keinen Hunger.',
        ],
        answer: 0,
        explanation:
            'الفطور من السابعة، وهي تقول: [[ich muss schon um sechs los]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-23',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Im Zug',
    title: 'في القطار',
    lines: [
      DialogueLine(
        'Durchsage',
        'Sehr geehrte Fahrgäste, willkommen im Zug nach Berlin.',
        'ركّابنا الكرام، أهلاً بكم في القطار إلى برلين.',
      ),
      DialogueLine(
        'Durchsage',
        'In wenigen Minuten sind wir in Leipzig.',
        'بعد دقائق قليلة نصل إلى لايبزيغ.',
      ),
      DialogueLine(
        'Durchsage',
        'Der Ausstieg ist in Fahrtrichtung links.',
        'النزول من جهة اليسار في اتجاه السير.',
      ),
      DialogueLine(
        'Durchsage',
        'Der Bus zum Zoo wartet vor dem Bahnhof.',
        'الحافلة إلى حديقة الحيوان تنتظر أمام المحطة.',
      ),
      DialogueLine(
        'Durchsage',
        'Reisende nach Berlin bleiben bitte im Zug.',
        'على المسافرين إلى برلين البقاء في القطار من فضلهم.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Der nächste Bahnhof ist Leipzig.',
        correct: true,
        explanation: '[[In wenigen Minuten sind wir in Leipzig]]: المحطة القادمة لايبزيغ.',
      ),
      ListeningQuestion.trueFalse(
        'Man steigt rechts aus.',
        correct: false,
        explanation: 'النزول من اليسار: [[in Fahrtrichtung links]].',
      ),
      ListeningQuestion.trueFalse(
        'Reisende nach Berlin müssen in Leipzig umsteigen.',
        correct: false,
        explanation: 'هم في القطار الصحيح: [[Reisende nach Berlin bleiben bitte im Zug]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-24',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Fußball fällt aus',
    title: 'إلغاء كرة القدم',
    lines: [
      DialogueLine(
        'Trainer Ben',
        'Hallo Yusuf, hier ist Ben, dein Trainer.',
        'مرحباً يوسف، أنا بن، مدرّبك.',
      ),
      DialogueLine(
        'Trainer Ben',
        'Heute spielen wir nicht. Es regnet stark und der Platz ist nass.',
        'اليوم لا نلعب. المطر غزير والملعب مبلّل.',
      ),
      DialogueLine(
        'Trainer Ben',
        'Das nächste Training ist am Dienstag um siebzehn Uhr in der Sporthalle.',
        'التدريب القادم يوم الثلاثاء في الخامسة مساءً في القاعة الرياضية.',
      ),
      DialogueLine(
        'Trainer Ben',
        'Bring bitte andere Schuhe mit. In der Halle brauchst du saubere Schuhe.',
        'أحضر حذاءً آخر من فضلك. في القاعة تحتاج إلى حذاء نظيف.',
      ),
      DialogueLine(
        'Trainer Ben',
        'Sag das bitte auch deinem Bruder. Tschüss!',
        'قل ذلك لأخيك أيضاً من فضلك. مع السلامة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum gibt es heute kein Training?',
        options: [
          'Der Trainer ist krank.',
          'Die Halle ist zu.',
          'Das Wetter ist schlecht.',
        ],
        answer: 2,
        explanation: 'السبب المطر: [[Es regnet stark und der Platz ist nass]].',
      ),
      ListeningQuestion(
        'Wann ist das nächste Training?',
        options: ['Am Dienstag.', 'Am Donnerstag.', 'Am Samstag.'],
        answer: 0,
        explanation: '[[am Dienstag um siebzehn Uhr]]. انتبه: [[Dienstag]] الثلاثاء، و[[Donnerstag]] الخميس.',
      ),
      ListeningQuestion(
        'Was braucht Yusuf für die Halle?',
        options: ['Eine Jacke.', 'Saubere Schuhe.', 'Einen Ball.'],
        answer: 1,
        explanation:
            '[[In der Halle brauchst du saubere Schuhe]]، أي حذاء نظيف.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-25',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Die neue Kollegin',
    title: 'الزميلة الجديدة',
    lines: [
      DialogueLine(
        'Herr Arslan',
        'Guten Morgen! Sind Sie die neue Kollegin?',
        'صباح الخير! هل أنتِ الزميلة الجديدة؟',
      ),
      DialogueLine(
        'Elena',
        'Ja, ich heiße Elena Rossi. Ich komme aus Italien.',
        'نعم، اسمي إيلينا روسي. أنا من إيطاليا.',
      ),
      DialogueLine(
        'Herr Arslan',
        'Herzlich willkommen! Seit wann sind Sie in Deutschland?',
        'أهلاً وسهلاً! منذ متى أنتِ في ألمانيا؟',
      ),
      DialogueLine(
        'Elena',
        'Seit einem Jahr. Vorher habe ich in Wien gelebt.',
        'منذ سنة. قبل ذلك عشت في فيينا.',
      ),
      DialogueLine(
        'Herr Arslan',
        'Ihr Büro ist hier, neben der Küche. Kommen Sie, wir trinken einen Kaffee.',
        'مكتبك هنا بجانب المطبخ. تعالي نشرب قهوة.',
      ),
      DialogueLine(
        'Elena',
        'Gern, aber für mich bitte Tee.',
        'بكل سرور، لكن لي شاي من فضلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Woher kommt Elena?',
        options: ['Aus Österreich.', 'Aus Deutschland.', 'Aus Italien.'],
        answer: 2,
        explanation:
            '[[Ich komme aus Italien]]. في فيينا عاشت فقط: [[in Wien gelebt]].',
      ),
      ListeningQuestion(
        'Wie lange lebt sie in Deutschland?',
        options: ['Ein Jahr.', 'Zwei Jahre.', 'Einen Monat.'],
        answer: 0,
        explanation: '[[Seit einem Jahr]]: بعد [[seit]] يأتي [[Dativ]].',
      ),
      ListeningQuestion(
        'Was möchte Elena trinken?',
        options: ['Kaffee.', 'Tee.', 'Wasser.'],
        answer: 1,
        explanation: 'القهوة اقتراح السيد أرسلان، وهي تقول: [[aber für mich bitte Tee]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-26',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Im Museum',
    title: 'في المتحف',
    lines: [
      DialogueLine(
        'Durchsage',
        'Liebe Gäste, herzlich willkommen im Stadtmuseum!',
        'ضيوفنا الأعزاء، أهلاً بكم في متحف المدينة!',
      ),
      DialogueLine(
        'Durchsage',
        'Unsere Führung auf Deutsch beginnt in fünf Minuten.',
        'جولتنا بالألمانية تبدأ بعد خمس دقائق.',
      ),
      DialogueLine(
        'Durchsage',
        'Treffpunkt ist die große Uhr am Eingang.',
        'مكان اللقاء عند الساعة الكبيرة في المدخل.',
      ),
      DialogueLine(
        'Durchsage',
        'Die Führung dauert eine Stunde und kostet vier Euro.',
        'تدوم الجولة ساعة وثمنها أربعة يورو.',
      ),
      DialogueLine(
        'Durchsage',
        'Für Kinder ist sie kostenlos.',
        'وهي مجانية للأطفال.',
      ),
      DialogueLine(
        'Durchsage',
        'Bitte machen Sie im Museum keine Fotos.',
        'لا تلتقطوا صوراً في المتحف من فضلكم.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Führung dauert vier Stunden.',
        correct: false,
        explanation: 'تدوم ساعة واحدة: [[dauert eine Stunde]]. أما [[vier]] فهو الثمن باليورو.',
      ),
      ListeningQuestion.trueFalse(
        'Kinder bezahlen nichts.',
        correct: true,
        explanation: '[[Für Kinder ist sie kostenlos]]: لا يدفع الأطفال شيئاً.',
      ),
      ListeningQuestion.trueFalse(
        'Man darf im Museum fotografieren.',
        correct: false,
        explanation: '[[machen Sie im Museum keine Fotos]]: [[keine]] تنفي، فالتصوير ممنوع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-27',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Das Paket beim Nachbarn',
    title: 'الطرد عند الجار',
    lines: [
      DialogueLine(
        'Paketdienst',
        'Guten Tag, Herr Haddad, hier ist der Paketdienst Flitz.',
        'طاب يومك يا سيد حداد، هنا خدمة الطرود «فليتس».',
      ),
      DialogueLine(
        'Paketdienst',
        'Ich war heute um zehn Uhr bei Ihnen, aber Sie waren nicht da.',
        'كنت عندك اليوم في العاشرة، لكنك لم تكن هناك.',
      ),
      DialogueLine(
        'Paketdienst',
        'Ihr Paket ist jetzt bei Ihrem Nachbarn, Herrn Otto.',
        'طردك الآن عند جارك السيد أوتو.',
      ),
      DialogueLine(
        'Paketdienst',
        'Er wohnt unter Ihnen, im ersten Stock.',
        'يسكن تحتك في الطابق الأول.',
      ),
      DialogueLine(
        'Paketdienst',
        'Er ist heute ab siebzehn Uhr zu Hause. Einen schönen Tag!',
        'سيكون اليوم في البيت ابتداءً من الخامسة مساءً. يوماً سعيداً!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wo ist das Paket?',
        options: ['Bei der Post.', 'Beim Nachbarn.', 'Vor der Tür.'],
        answer: 1,
        explanation: '[[Ihr Paket ist jetzt bei Ihrem Nachbarn]]، أي عند الجار. [[beim]] = [[bei]] + [[dem]].',
      ),
      ListeningQuestion(
        'Wo wohnt Herr Otto?',
        options: ['Im ersten Stock.', 'Im zweiten Stock.', 'Im Erdgeschoss.'],
        answer: 0,
        explanation:
            '[[Er wohnt unter Ihnen, im ersten Stock]]، أي في الطابق الأول.',
      ),
      ListeningQuestion(
        'Wann kann Herr Haddad das Paket holen?',
        options: ['Um zehn Uhr.', 'Morgen früh.', 'Ab siebzehn Uhr.'],
        answer: 2,
        explanation: '[[ab siebzehn Uhr]]: [[ab]] تعني «ابتداءً من». العاشرة كانت وقت مرور عامل الطرود.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-28',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Obst auf dem Markt',
    title: 'فواكه في السوق',
    lines: [
      DialogueLine(
        'Händler',
        'Guten Morgen! Die Erdbeeren sind heute sehr süß.',
        'صباح الخير! الفراولة اليوم حلوة جداً.',
      ),
      DialogueLine(
        'Frau Brandt',
        'Oh, schön! Was kostet ein Kilo?',
        'أوه، جميل! كم ثمن الكيلو؟',
      ),
      DialogueLine('Händler', 'Fünf Euro.', 'خمسة يورو.'),
      DialogueLine(
        'Frau Brandt',
        'Das ist mir zu teuer. Geben Sie mir bitte zwei Kilo Äpfel.',
        'هذا غالٍ عليّ. أعطني من فضلك كيلوين من التفاح.',
      ),
      DialogueLine(
        'Händler',
        'Gern. Die roten oder die grünen?',
        'بكل سرور. الأحمر أم الأخضر؟',
      ),
      DialogueLine(
        'Frau Brandt',
        'Die grünen, ich möchte einen Kuchen backen.',
        'الأخضر، أريد أن أخبز كعكة.',
      ),
      DialogueLine(
        'Händler',
        'Bitte schön. Das macht vier Euro zwanzig.',
        'تفضّلي. المجموع أربعة يورو وعشرون سنتاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was kauft Frau Brandt?',
        options: ['Äpfel.', 'Erdbeeren.', 'Einen Kuchen.'],
        answer: 0,
        explanation: 'الفراولة غالية عليها، فتطلب [[zwei Kilo Äpfel]].',
      ),
      ListeningQuestion(
        'Wie viel bezahlt sie?',
        options: ['5 Euro.', '2 Euro 40.', '4 Euro 20.'],
        answer: 2,
        explanation: '[[Das macht vier Euro zwanzig]]: المجموع 4,20 يورو.',
      ),
      ListeningQuestion(
        'Was macht sie mit dem Obst?',
        options: ['Einen Salat.', 'Einen Kuchen.', 'Saft.'],
        answer: 1,
        explanation: '[[ich möchte einen Kuchen backen]]، أي ستخبز كعكة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-29',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Im Kaufhaus',
    title: 'في المتجر الكبير',
    lines: [
      DialogueLine(
        'Durchsage',
        'Liebe Kunden, heute ist im Kaufhaus Hansen Kindertag!',
        'زبائننا الأعزاء، اليوم يوم الأطفال في متجر هانزن!',
      ),
      DialogueLine(
        'Durchsage',
        'Alle Spielsachen kosten heute nur die Hälfte.',
        'كل الألعاب اليوم بنصف الثمن.',
      ),
      DialogueLine(
        'Durchsage',
        'Sie finden sie im dritten Stock.',
        'تجدونها في الطابق الثالث.',
      ),
      DialogueLine(
        'Durchsage',
        'Um vierzehn Uhr kommt ein Clown in unser Café.',
        'في الثانية بعد الظهر يأتي مهرّج إلى مقهانا.',
      ),
      DialogueLine(
        'Durchsage',
        'Dort bekommt jedes Kind ein Eis.',
        'هناك يحصل كل طفل على مثلّجات.',
      ),
      DialogueLine(
        'Durchsage',
        'Wir wünschen Ihnen viel Spaß!',
        'نتمنى لكم وقتاً ممتعاً!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Spielsachen sind heute billiger.',
        correct: true,
        explanation: '[[nur die Hälfte]] تعني نصف الثمن، إذن هي أرخص.',
      ),
      ListeningQuestion.trueFalse(
        'Der Clown ist im dritten Stock.',
        correct: false,
        explanation:
            'في الطابق الثالث الألعاب؛ المهرّج يأتي [[in unser Café]].',
      ),
      ListeningQuestion.trueFalse(
        'Kinder bekommen im Café ein Eis.',
        correct: true,
        explanation:
            '[[Dort bekommt jedes Kind ein Eis]]: [[dort]] تعود إلى المقهى.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-30',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Hilfe beim Umzug',
    title: 'المساعدة في الانتقال',
    lines: [
      DialogueLine(
        'Sofia',
        'Hi Daniel, hier ist Sofia. Am Freitag bekomme ich endlich meine neue Wohnung!',
        'مرحباً دانيال، أنا صوفيا. يوم الجمعة أستلم أخيراً شقتي الجديدة!',
      ),
      DialogueLine(
        'Sofia',
        'Am Samstag ziehe ich um. Kannst du mir helfen?',
        'يوم السبت أنتقل. هل تستطيع أن تساعدني؟',
      ),
      DialogueLine(
        'Sofia',
        'Mein Bruder hat ein großes Auto, aber der Schrank ist sehr schwer.',
        'أخي عنده سيارة كبيرة، لكن الخزانة ثقيلة جداً.',
      ),
      DialogueLine('Sofia', 'Wir fangen um acht Uhr an.', 'نبدأ في الثامنة.'),
      DialogueLine(
        'Sofia',
        'Am Abend gibt es für alle Pizza!',
        'وفي المساء بيتزا للجميع!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wann zieht Sofia um?',
        options: ['Am Freitag.', 'Am Samstag.', 'Am Sonntag.'],
        answer: 1,
        explanation: '[[Am Samstag ziehe ich um]]. يوم الجمعة تستلم الشقة فقط.',
      ),
      ListeningQuestion(
        'Was ist schwer?',
        options: ['Der Tisch.', 'Das Bett.', 'Der Schrank.'],
        answer: 2,
        explanation:
            '[[der Schrank ist sehr schwer]]: لذلك تحتاج إلى المساعدة.',
      ),
      ListeningQuestion(
        'Was gibt es am Abend?',
        options: ['Pizza.', 'Kuchen.', 'Suppe.'],
        answer: 0,
        explanation: '[[Am Abend gibt es für alle Pizza!]] بيتزا للجميع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-31',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Das neue Handy',
    title: 'الهاتف الجديد',
    lines: [
      DialogueLine(
        'Verkäufer',
        'Guten Tag, was kann ich für Sie tun?',
        'طاب يومك، ماذا أستطيع أن أفعل لك؟',
      ),
      DialogueLine(
        'Frau Demir',
        'Ich suche ein Handy für meinen Vater. Es soll einfach sein.',
        'أبحث عن هاتف لأبي. يجب أن يكون سهلاً.',
      ),
      DialogueLine(
        'Verkäufer',
        'Dieses hier hat große Tasten und kostet neunzig Euro.',
        'هذا فيه أزرار كبيرة وثمنه تسعون يورو.',
      ),
      DialogueLine(
        'Frau Demir',
        'Kann man damit auch Fotos machen?',
        'هل يمكن التقاط الصور به أيضاً؟',
      ),
      DialogueLine(
        'Verkäufer',
        'Ja, aber die Fotos sind nicht so gut.',
        'نعم، لكن الصور ليست جيدة كثيراً.',
      ),
      DialogueLine(
        'Frau Demir',
        'Das ist egal, er telefoniert nur. Ich nehme es.',
        'لا يهمّ، هو يتّصل فقط. سآخذه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Für wen ist das Handy?',
        options: ['Für Frau Demir.', 'Für ihre Mutter.', 'Für ihren Vater.'],
        answer: 2,
        explanation:
            '[[ein Handy für meinen Vater]]: بعد [[für]] يأتي [[Akkusativ]].',
      ),
      ListeningQuestion(
        'Was ist an dem Handy gut?',
        options: ['Die Fotos.', 'Die großen Tasten.', 'Die Farbe.'],
        answer: 1,
        explanation:
            'البائع يقول: [[Dieses hier hat große Tasten]]، والصور ليست جيدة.',
      ),
      ListeningQuestion(
        'Was kostet das Handy?',
        options: ['90 Euro.', '19 Euro.', '99 Euro.'],
        answer: 0,
        explanation: '[[neunzig]] تسعون، و[[neunzehn]] تسعة عشر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-32',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Auf dem Schiff',
    title: 'على السفينة',
    lines: [
      DialogueLine(
        'Durchsage',
        'Guten Morgen, meine Damen und Herren! Hier spricht Ihr Kapitän.',
        'صباح الخير سيداتي وسادتي! معكم القبطان.',
      ),
      DialogueLine(
        'Durchsage',
        'Unsere Fahrt zur Insel dauert neunzig Minuten.',
        'رحلتنا إلى الجزيرة تدوم تسعين دقيقة.',
      ),
      DialogueLine(
        'Durchsage',
        'Das Wetter ist sonnig, aber es ist sehr windig.',
        'الطقس مشمس، لكن الريح قوية جداً.',
      ),
      DialogueLine(
        'Durchsage',
        'Oben brauchen Sie also eine Jacke.',
        'إذن تحتاجون في الأعلى إلى سترة.',
      ),
      DialogueLine(
        'Durchsage',
        'Essen und Getränke bekommen Sie unten im Restaurant.',
        'الطعام والمشروبات في المطعم في الأسفل.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Fahrt dauert eineinhalb Stunden.',
        correct: true,
        explanation: '[[neunzig Minuten]] = ساعة ونصف.',
      ),
      ListeningQuestion.trueFalse(
        'Es regnet auf dem Meer.',
        correct: false,
        explanation: '[[Das Wetter ist sonnig]]: لا مطر، بل ريح فقط.',
      ),
      ListeningQuestion.trueFalse(
        'Das Restaurant ist unten.',
        correct: true,
        explanation: '[[unten im Restaurant]]: [[unten]] في الأسفل، و[[oben]] في الأعلى.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-33',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Nachricht von der Schule',
    title: 'رسالة من المدرسة',
    lines: [
      DialogueLine(
        'Frau Peters',
        'Guten Tag, Frau Mansour, hier ist Peters von der Grundschule.',
        'طاب يومك يا سيدة منصور، هنا بيترس من المدرسة الابتدائية.',
      ),
      DialogueLine(
        'Frau Peters',
        'Ihrer Tochter Lina geht es nicht gut. Sie hat Bauchschmerzen.',
        'ابنتك لينا ليست بخير. عندها ألم في البطن.',
      ),
      DialogueLine(
        'Frau Peters',
        'Können Sie sie bitte bald abholen?',
        'هل تستطيعين أن تأتي لأخذها قريباً من فضلك؟',
      ),
      DialogueLine(
        'Frau Peters',
        'Sie wartet bei mir im Lehrerzimmer.',
        'هي تنتظر عندي في غرفة المعلّمين.',
      ),
      DialogueLine(
        'Frau Peters',
        'Meine Nummer ist null vier null, zweiundzwanzig, dreizehn.',
        'رقمي هو صفر أربعة صفر، اثنان وعشرون، ثلاثة عشر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was hat Lina?',
        options: ['Kopfschmerzen.', 'Bauchschmerzen.', 'Fieber.'],
        answer: 1,
        explanation: '[[Sie hat Bauchschmerzen]]: [[der Bauch]] البطن.',
      ),
      ListeningQuestion(
        'Was soll Frau Mansour machen?',
        options: ['Lina abholen.', 'Zum Arzt gehen.', 'Am Abend anrufen.'],
        answer: 0,
        explanation: 'المعلّمة تطلب: [[Können Sie sie bitte bald abholen?]]',
      ),
      ListeningQuestion(
        'Wo wartet Lina?',
        options: ['Vor der Schule.', 'In der Klasse.', 'Im Lehrerzimmer.'],
        answer: 2,
        explanation:
            '[[Sie wartet bei mir im Lehrerzimmer]]، أي في غرفة المعلّمين.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-34',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Wer ist das auf dem Foto?',
    title: 'من هذا في الصورة؟',
    lines: [
      DialogueLine(
        'Hannah',
        'Karim, ist das deine Familie?',
        'كريم، هل هذه عائلتك؟',
      ),
      DialogueLine(
        'Karim',
        'Ja, das Foto ist vom letzten Sommer. Hier sind meine Eltern.',
        'نعم، الصورة من الصيف الماضي. هنا والداي.',
      ),
      DialogueLine(
        'Hannah',
        'Und die Frau mit den kurzen Haaren? Ist das deine Schwester?',
        'والمرأة ذات الشعر القصير؟ هل هي أختك؟',
      ),
      DialogueLine(
        'Karim',
        'Nein, das ist meine Tante Salma. Sie ist Ärztin.',
        'لا، هذه خالتي سلمى. هي طبيبة.',
      ),
      DialogueLine('Hannah', 'Und wo bist du?', 'وأين أنت؟'),
      DialogueLine(
        'Karim',
        'Ich bin nicht auf dem Foto. Ich habe es gemacht!',
        'أنا لست في الصورة. أنا التقطتها!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer ist die Frau mit den kurzen Haaren?',
        options: ['Karims Schwester.', 'Karims Mutter.', 'Karims Tante.'],
        answer: 2,
        explanation:
            'هانا تظنّ أنها أخته، فيصحّح لها: [[das ist meine Tante Salma]].',
      ),
      ListeningQuestion(
        'Was ist Salma von Beruf?',
        options: ['Ärztin.', 'Lehrerin.', 'Fotografin.'],
        answer: 0,
        explanation: '[[Sie ist Ärztin]]: مع المهنة لا نستعمل أداة.',
      ),
      ListeningQuestion(
        'Wo ist Karim auf dem Foto?',
        options: [
          'Neben den Eltern.',
          'Er ist nicht auf dem Foto.',
          'Neben der Tante.',
        ],
        answer: 1,
        explanation: 'هو الذي التقط الصورة: [[Ich bin nicht auf dem Foto. Ich habe es gemacht!]]',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-35',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'In der U-Bahn',
    title: 'في المترو',
    lines: [
      DialogueLine(
        'Durchsage',
        'Nächster Halt: Theaterplatz.',
        'المحطة القادمة: ساحة المسرح.',
      ),
      DialogueLine(
        'Durchsage',
        'Hier können Sie in die Linien eins und vier umsteigen.',
        'هنا تستطيعون التغيير إلى الخطّين الأول والرابع.',
      ),
      DialogueLine(
        'Durchsage',
        'Achtung: Die Station Marktplatz ist heute geschlossen.',
        'انتباه: محطة ساحة السوق مغلقة اليوم.',
      ),
      DialogueLine(
        'Durchsage',
        'Der Zug hält dort nicht.',
        'لا يتوقّف المترو هناك.',
      ),
      DialogueLine(
        'Durchsage',
        'Möchten Sie zum Markt? Dann steigen Sie bitte schon hier aus und gehen Sie fünf Minuten zu Fuß.',
        'هل تريدون الذهاب إلى السوق؟ إذن انزلوا هنا من فضلكم وامشوا خمس دقائق.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Am Theaterplatz kann man umsteigen.',
        correct: true,
        explanation: '[[Hier können Sie in die Linien eins und vier umsteigen]]، و[[hier]] هي ساحة المسرح.',
      ),
      ListeningQuestion.trueFalse(
        'Der Zug hält heute am Marktplatz.',
        correct: false,
        explanation: 'المحطة مغلقة: [[Der Zug hält dort nicht]].',
      ),
      ListeningQuestion.trueFalse(
        'Zum Markt kann man zu Fuß gehen.',
        correct: true,
        explanation:
            '[[gehen Sie fünf Minuten zu Fuß]]: المسافة خمس دقائق مشياً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-36',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Ein Tisch für sechs',
    title: 'طاولة لستة أشخاص',
    lines: [
      DialogueLine(
        'Restaurant Adria',
        'Guten Tag, Herr Fischer, hier ist das Restaurant Adria.',
        'طاب يومك يا سيد فيشر، هنا مطعم «أدريا».',
      ),
      DialogueLine(
        'Restaurant Adria',
        'Sie möchten für Samstag einen Tisch für sechs Personen.',
        'تريد ليوم السبت طاولة لستة أشخاص.',
      ),
      DialogueLine(
        'Restaurant Adria',
        'Um neunzehn Uhr ist leider alles voll.',
        'في السابعة مساءً كل شيء محجوز مع الأسف.',
      ),
      DialogueLine(
        'Restaurant Adria',
        'Aber um zwanzig Uhr haben wir einen schönen Tisch am Fenster.',
        'لكن في الثامنة مساءً عندنا طاولة جميلة بجانب النافذة.',
      ),
      DialogueLine(
        'Restaurant Adria',
        'Ist das in Ordnung? Dann schreiben Sie uns bitte eine Nachricht.',
        'هل هذا مناسب؟ إذن اكتب لنا رسالة من فضلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Für wie viele Personen ist der Tisch?',
        options: ['Für sechs.', 'Für sieben.', 'Für acht.'],
        answer: 0,
        explanation: '[[einen Tisch für sechs Personen]]، أي لستة أشخاص.',
      ),
      ListeningQuestion(
        'Wann gibt es einen Tisch?',
        options: ['Um 19 Uhr.', 'Um 18 Uhr.', 'Um 20 Uhr.'],
        answer: 2,
        explanation: 'في 19 [[alles voll]]، أي لا مكان؛ الطاولة متاحة [[um zwanzig Uhr]].',
      ),
      ListeningQuestion(
        'Was soll Herr Fischer machen?',
        options: [
          'Im Restaurant anrufen.',
          'Eine Nachricht schreiben.',
          'Am Freitag kommen.',
        ],
        answer: 1,
        explanation:
            '[[schreiben Sie uns bitte eine Nachricht]]: كتابة لا اتصال.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-37',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Wie war der Urlaub?',
    title: 'كيف كانت الإجازة؟',
    lines: [
      DialogueLine(
        'Jan',
        'Hallo Marta! Wie war dein Urlaub?',
        'مرحباً مارتا! كيف كانت إجازتك؟',
      ),
      DialogueLine(
        'Marta',
        'Sehr schön! Wir waren zehn Tage in Spanien.',
        'جميلة جداً! كنّا عشرة أيام في إسبانيا.',
      ),
      DialogueLine('Jan', 'Am Meer?', 'على البحر؟'),
      DialogueLine(
        'Marta',
        'Nein, in den Bergen. Wir sind jeden Tag gewandert.',
        'لا، في الجبال. كنّا نمشي كل يوم في الطبيعة.',
      ),
      DialogueLine('Jan', 'Und das Wetter?', 'والطقس؟'),
      DialogueLine(
        'Marta',
        'Am ersten Tag hat es geregnet, danach war es warm. Nur das Hotel war laut.',
        'في اليوم الأول أمطرت، ثم صار الجو دافئاً. الفندق فقط كان صاخباً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wo war Marta?',
        options: ['Am Meer.', 'In den Bergen.', 'In einer Stadt.'],
        answer: 1,
        explanation: 'يان يسأل عن البحر فتجيب: [[Nein, in den Bergen]].',
      ),
      ListeningQuestion(
        'Was hat sie jeden Tag gemacht?',
        options: [
          'Sie ist gewandert.',
          'Sie ist geschwommen.',
          'Sie hat Spanisch gelernt.',
        ],
        answer: 0,
        explanation: '[[Wir sind jeden Tag gewandert]]: الفعل [[wandern]] مع [[sein]] في الماضي.',
      ),
      ListeningQuestion(
        'Was war nicht gut?',
        options: ['Das Wetter am Ende.', 'Das Essen.', 'Das Hotel.'],
        answer: 2,
        explanation: '[[Nur das Hotel war laut]]: كان الفندق صاخباً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-38',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Im Zoo',
    title: 'في حديقة الحيوان',
    lines: [
      DialogueLine(
        'Durchsage',
        'Liebe Kinder, liebe Eltern!',
        'أطفالنا الأعزاء، آباءنا الأعزاء!',
      ),
      DialogueLine(
        'Durchsage',
        'In zehn Minuten bekommen unsere Affen ihr Essen.',
        'بعد عشر دقائق تأكل القرود عندنا.',
      ),
      DialogueLine(
        'Durchsage',
        'Kommt alle zum Affenhaus und seht zu!',
        'تعالوا جميعاً إلى بيت القرود وشاهدوا!',
      ),
      DialogueLine(
        'Durchsage',
        'Aber bitte gebt den Tieren kein Brot, das macht sie krank.',
        'لكن لا تعطوا الحيوانات خبزاً من فضلكم، فهو يُمرضها.',
      ),
      DialogueLine(
        'Durchsage',
        'Das Haus der Vögel ist heute leider geschlossen.',
        'بيت الطيور مغلق اليوم مع الأسف.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Affen fressen in zehn Minuten.',
        correct: true,
        explanation: '[[In zehn Minuten bekommen unsere Affen ihr Essen]]. للحيوان نقول [[fressen]].',
      ),
      ListeningQuestion.trueFalse(
        'Die Kinder dürfen den Tieren Brot geben.',
        correct: false,
        explanation: '[[gebt den Tieren kein Brot]]: الخبز يُمرض الحيوانات.',
      ),
      ListeningQuestion.trueFalse(
        'Man kann heute alle Tiere sehen.',
        correct: false,
        explanation:
            'بيت الطيور [[heute leider geschlossen]]، فلا تُرى الطيور.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-39',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Der Job im Café',
    title: 'العمل في المقهى',
    lines: [
      DialogueLine(
        'Frau Engel',
        'Hallo Bilal, hier ist Frau Engel vom Café Morgenrot.',
        'مرحباً بلال، أنا السيدة إنغل من مقهى «مورغنروت».',
      ),
      DialogueLine(
        'Frau Engel',
        'Wir haben eine gute Nachricht: Sie können bei uns arbeiten!',
        'عندنا خبر سارّ: تستطيع أن تعمل عندنا!',
      ),
      DialogueLine(
        'Frau Engel',
        'Sie fangen am ersten Mai an.',
        'تبدأ في الأول من مايو.',
      ),
      DialogueLine(
        'Frau Engel',
        'Sie arbeiten am Wochenende, von acht bis vierzehn Uhr.',
        'تعمل في عطلة نهاية الأسبوع من الثامنة إلى الثانية بعد الظهر.',
      ),
      DialogueLine(
        'Frau Engel',
        'Bitte ziehen Sie eine schwarze Hose an. Das T-Shirt bekommen Sie von uns.',
        'البس من فضلك بنطالاً أسود. القميص تأخذه منّا.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wann beginnt der Job?',
        options: ['Am ersten März.', 'Am achten Mai.', 'Am ersten Mai.'],
        answer: 2,
        explanation: '[[Sie fangen am ersten Mai an]]: الفعلان [[anfangen]] و[[beginnen]] بمعنى واحد.',
      ),
      ListeningQuestion(
        'Wann arbeitet Bilal?',
        options: [
          'Samstag und Sonntag.',
          'Montag bis Freitag.',
          'Jeden Abend.',
        ],
        answer: 0,
        explanation: '[[am Wochenende]] هو السبت والأحد.',
      ),
      ListeningQuestion(
        'Was braucht Bilal von zu Hause?',
        options: ['Ein T-Shirt.', 'Eine schwarze Hose.', 'Schwarze Schuhe.'],
        answer: 1,
        explanation: 'القميص من المقهى: [[Das T-Shirt bekommen Sie von uns]]، أما البنطال فمن عنده.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-40',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Mein Tag',
    title: 'يومي',
    lines: [
      DialogueLine(
        'Reporterin',
        'Herr Lorenz, Sie sind Bäcker. Wann stehen Sie auf?',
        'سيد لورنتس، أنت خبّاز. متى تستيقظ؟',
      ),
      DialogueLine(
        'Herr Lorenz',
        'Um zwei Uhr in der Nacht. Um drei beginnt meine Arbeit.',
        'في الثانية ليلاً. وعملي يبدأ في الثالثة.',
      ),
      DialogueLine(
        'Reporterin',
        'Oh, das ist früh! Und wann sind Sie fertig?',
        'أوه، هذا مبكّر! ومتى تنتهي؟',
      ),
      DialogueLine(
        'Herr Lorenz',
        'Um elf. Dann esse ich mit meiner Frau.',
        'في الحادية عشرة. ثم آكل مع زوجتي.',
      ),
      DialogueLine(
        'Reporterin',
        'Schlafen Sie am Nachmittag?',
        'هل تنام بعد الظهر؟',
      ),
      DialogueLine(
        'Herr Lorenz',
        'Nein, da arbeite ich im Garten. Ich gehe um sieben Uhr abends ins Bett.',
        'لا، حينها أعمل في الحديقة. أذهب إلى السرير في السابعة مساءً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wann steht Herr Lorenz auf?',
        options: ['Um zwei Uhr.', 'Um drei Uhr.', 'Um sieben Uhr.'],
        answer: 0,
        explanation: '[[Um zwei Uhr in der Nacht]]. في الثالثة يبدأ العمل.',
      ),
      ListeningQuestion(
        'Was macht er am Nachmittag?',
        options: ['Er schläft.', 'Er backt Brot.', 'Er arbeitet im Garten.'],
        answer: 2,
        explanation: 'لا ينام بعد الظهر: [[da arbeite ich im Garten]].',
      ),
      ListeningQuestion(
        'Wann geht er ins Bett?',
        options: ['Um 7 Uhr.', 'Um 19 Uhr.', 'Um 23 Uhr.'],
        answer: 1,
        explanation:
            '[[um sieben Uhr abends]] هي الساعة 19، لا السابعة صباحاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-41',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Auf dem Parkplatz',
    title: 'في موقف السيارات',
    lines: [
      DialogueLine(
        'Durchsage',
        'Achtung, eine Durchsage für den Fahrer eines weißen Autos.',
        'انتباه، إعلان لسائق سيارة بيضاء.',
      ),
      DialogueLine(
        'Durchsage',
        'Das Kennzeichen ist M K zwölf fünfzig.',
        'رقم اللوحة M K 1250.',
      ),
      DialogueLine(
        'Durchsage',
        'Ihr Auto steht vor dem Ausgang.',
        'سيارتك واقفة أمام المخرج.',
      ),
      DialogueLine(
        'Durchsage',
        'Andere Autos können nicht wegfahren.',
        'لا تستطيع السيارات الأخرى أن تخرج.',
      ),
      DialogueLine(
        'Durchsage',
        'Bitte kommen Sie sofort zum Parkplatz und fahren Sie Ihr Auto weg. Vielen Dank!',
        'تعالَ حالاً من فضلك إلى موقف السيارات وأبعد سيارتك. شكراً جزيلاً!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Das Auto ist weiß.',
        correct: true,
        explanation: 'الإعلان [[für den Fahrer eines weißen Autos]].',
      ),
      ListeningQuestion.trueFalse(
        'Das Auto ist kaputt.',
        correct: false,
        explanation: 'السيارة سليمة، لكنها في مكان خاطئ: [[vor dem Ausgang]].',
      ),
      ListeningQuestion.trueFalse(
        'Der Fahrer soll zum Parkplatz kommen.',
        correct: true,
        explanation:
            '[[Bitte kommen Sie sofort zum Parkplatz]]: [[sofort]] تعني حالاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-42',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Zusammen lernen',
    title: 'الدراسة معاً',
    lines: [
      DialogueLine(
        'Aylin',
        'Hallo Tom, hier ist Aylin aus dem Deutschkurs.',
        'مرحباً توم، أنا أيلين من دورة الألمانية.',
      ),
      DialogueLine(
        'Aylin',
        'Am Mittwoch haben wir einen Test, und ich verstehe die Artikel nicht.',
        'يوم الأربعاء عندنا اختبار، وأنا لا أفهم أدوات التعريف.',
      ),
      DialogueLine(
        'Aylin',
        'Können wir morgen zusammen lernen?',
        'هل نستطيع أن ندرس معاً غداً؟',
      ),
      DialogueLine(
        'Aylin',
        'Die Bibliothek ist zu, aber du kannst zu mir kommen.',
        'المكتبة مغلقة، لكنك تستطيع أن تأتي إلى بيتي.',
      ),
      DialogueLine(
        'Aylin',
        'Bring bitte dein Wörterbuch mit. Meins habe ich verloren.',
        'أحضر قاموسك من فضلك. قاموسي أضعته.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist am Mittwoch?',
        options: ['Eine Party.', 'Ein Test.', 'Kein Unterricht.'],
        answer: 1,
        explanation: '[[Am Mittwoch haben wir einen Test]]، أي اختبار.',
      ),
      ListeningQuestion(
        'Wo wollen sie lernen?',
        options: [
          'Bei Aylin zu Hause.',
          'In der Bibliothek.',
          'In der Schule.',
        ],
        answer: 0,
        explanation: 'المكتبة مغلقة، لذلك: [[du kannst zu mir kommen]].',
      ),
      ListeningQuestion(
        'Was soll Tom mitbringen?',
        options: ['Ein Heft.', 'Einen Stift.', 'Ein Wörterbuch.'],
        answer: 2,
        explanation:
            '[[Bring bitte dein Wörterbuch mit]]، لأنها أضاعت قاموسها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-43',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Ein Geschenk für Ben',
    title: 'هدية لبن',
    lines: [
      DialogueLine(
        'Clara',
        'Mehdi, Ben hat morgen Geburtstag. Was schenken wir ihm?',
        'مهدي، عيد ميلاد بن غداً. ماذا نهديه؟',
      ),
      DialogueLine('Mehdi', 'Vielleicht ein Buch?', 'ربما كتاباً؟'),
      DialogueLine(
        'Clara',
        'Er liest nicht gern. Aber er kocht jeden Tag.',
        'لا يحبّ القراءة. لكنه يطبخ كل يوم.',
      ),
      DialogueLine(
        'Mehdi',
        'Dann kaufen wir eine große Pfanne!',
        'إذن نشتري مقلاة كبيرة!',
      ),
      DialogueLine(
        'Clara',
        'Super! Ich gehe heute in die Stadt. Jeder bezahlt fünfzehn Euro, ja?',
        'ممتاز! أذهب اليوم إلى المدينة. كل واحد يدفع خمسة عشر يورو، موافق؟',
      ),
      DialogueLine(
        'Mehdi',
        'Einverstanden. Und ich schreibe die Karte.',
        'موافق. وأنا أكتب البطاقة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was macht Ben gern?',
        options: ['Lesen.', 'Malen.', 'Kochen.'],
        answer: 2,
        explanation: '[[Er liest nicht gern. Aber er kocht jeden Tag]]: بعد [[aber]] يأتي ما يحبّه.',
      ),
      ListeningQuestion(
        'Was bekommt Ben?',
        options: ['Ein Buch.', 'Eine Pfanne.', 'Ein Spiel.'],
        answer: 1,
        explanation: '[[Dann kaufen wir eine große Pfanne!]] الكتاب كان الاقتراح الأول فقط.',
      ),
      ListeningQuestion(
        'Wie viel bezahlt Mehdi?',
        options: ['15 Euro.', '50 Euro.', '5 Euro.'],
        answer: 0,
        explanation: '[[Jeder bezahlt fünfzehn Euro]]: [[jeder]] تعني كل واحد.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-44',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Im Kino',
    title: 'في السينما',
    lines: [
      DialogueLine(
        'Durchsage',
        'Guten Abend und willkommen im Kino Lichtblick!',
        'مساء الخير وأهلاً بكم في سينما «ليشتبليك»!',
      ),
      DialogueLine(
        'Durchsage',
        'Unser Film beginnt heute zehn Minuten später.',
        'يبدأ فيلمنا اليوم متأخّراً عشر دقائق.',
      ),
      DialogueLine(
        'Durchsage',
        'Sie können in dieser Zeit noch Popcorn und Getränke kaufen.',
        'تستطيعون في هذا الوقت شراء الفشار والمشروبات.',
      ),
      DialogueLine(
        'Durchsage',
        'Die Toiletten sind unten, neben der Garderobe.',
        'المراحيض في الأسفل بجانب مكان المعاطف.',
      ),
      DialogueLine(
        'Durchsage',
        'Bitte machen Sie jetzt Ihre Handys aus.',
        'أطفئوا هواتفكم الآن من فضلكم.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Der Film beginnt pünktlich.',
        correct: false,
        explanation: '[[zehn Minuten später]]: يتأخّر الفيلم عشر دقائق.',
      ),
      ListeningQuestion.trueFalse(
        'Man kann jetzt noch etwas zu trinken kaufen.',
        correct: true,
        explanation: '[[Sie können in dieser Zeit noch Popcorn und Getränke kaufen]]. المشروبات هي [[Getränke]].',
      ),
      ListeningQuestion.trueFalse(
        'Die Besucher sollen ihre Handys ausmachen.',
        correct: true,
        explanation:
            '[[machen Sie jetzt Ihre Handys aus]]: الفعل [[ausmachen]] ينفصل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-45',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Ansage der Praxis',
    title: 'تسجيل العيادة',
    lines: [
      DialogueLine(
        'Praxis Dr. Sander',
        'Guten Tag, hier ist die Zahnarztpraxis Doktor Sander.',
        'طاب يومكم، هنا عيادة الأسنان للدكتور زاندر.',
      ),
      DialogueLine(
        'Praxis Dr. Sander',
        'Unsere Praxis ist im Moment geschlossen.',
        'عيادتنا مغلقة في هذه اللحظة.',
      ),
      DialogueLine(
        'Praxis Dr. Sander',
        'Wir sind von Montag bis Donnerstag von acht bis sechzehn Uhr für Sie da.',
        'نحن في خدمتكم من الاثنين إلى الخميس من الثامنة إلى الرابعة عصراً.',
      ),
      DialogueLine(
        'Praxis Dr. Sander',
        'Am Freitag arbeiten wir nur bis zwölf Uhr.',
        'يوم الجمعة نعمل فقط حتى الثانية عشرة.',
      ),
      DialogueLine(
        'Praxis Dr. Sander',
        'Haben Sie starke Schmerzen? Dann rufen Sie die Nummer hundertsechzehn an.',
        'عندكم ألم شديد؟ إذن اتصلوا بالرقم مئة وستة عشر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer spricht hier?',
        options: ['Eine Zahnarztpraxis.', 'Ein Krankenhaus.', 'Eine Apotheke.'],
        answer: 0,
        explanation: '[[hier ist die Zahnarztpraxis Doktor Sander]]: [[der Zahnarzt]] طبيب الأسنان.',
      ),
      ListeningQuestion(
        'Wann ist die Praxis am Freitag offen?',
        options: ['Bis sechzehn Uhr.', 'Gar nicht.', 'Bis zwölf Uhr.'],
        answer: 2,
        explanation: '[[Am Freitag arbeiten wir nur bis zwölf Uhr]]. الرابعة عصراً للأيام الأخرى.',
      ),
      ListeningQuestion(
        'Was macht man bei starken Schmerzen?',
        options: [
          'Man wartet bis Montag.',
          'Man ruft die 116 an.',
          'Man schreibt eine Mail.',
        ],
        answer: 1,
        explanation: '[[rufen Sie die Nummer hundertsechzehn an]]: مئة وستة عشر، [[hundert]] + [[sechzehn]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-46',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Im Taxi',
    title: 'في سيارة الأجرة',
    lines: [
      DialogueLine(
        'Fahrer',
        'Guten Morgen, wohin möchten Sie?',
        'صباح الخير، إلى أين تريدين؟',
      ),
      DialogueLine(
        'Frau Moreau',
        'Zum Krankenhaus, bitte. Meine Freundin hat ein Baby bekommen!',
        'إلى المستشفى من فضلك. صديقتي أنجبت طفلاً!',
      ),
      DialogueLine(
        'Fahrer',
        'Oh, wie schön! Ein Junge oder ein Mädchen?',
        'أوه، ما أجمل ذلك! ولد أم بنت؟',
      ),
      DialogueLine(
        'Frau Moreau',
        'Ein Mädchen, es heißt Ida. Halten Sie bitte kurz am Blumenladen?',
        'بنت، اسمها إيدا. هل تتوقّف لحظة عند محل الزهور من فضلك؟',
      ),
      DialogueLine(
        'Fahrer',
        'Natürlich. Bis zum Krankenhaus sind es dann noch zehn Minuten.',
        'طبعاً. ثم تبقى عشر دقائق حتى المستشفى.',
      ),
      DialogueLine(
        'Frau Moreau',
        'Wunderbar, ich habe Zeit.',
        'رائع، عندي وقت.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum fährt Frau Moreau ins Krankenhaus?',
        options: [
          'Sie ist krank.',
          'Sie arbeitet dort.',
          'Sie besucht eine Freundin.',
        ],
        answer: 2,
        explanation: '[[Meine Freundin hat ein Baby bekommen!]] إذن هي ذاهبة لزيارة صديقتها.',
      ),
      ListeningQuestion(
        'Wer ist Ida?',
        options: ['Das Baby.', 'Die Freundin.', 'Die Ärztin.'],
        answer: 0,
        explanation: '[[Ein Mädchen, es heißt Ida]]: نقول [[es]] لأن الاسم [[das Mädchen]].',
      ),
      ListeningQuestion(
        'Wo hält das Taxi kurz?',
        options: ['Am Bahnhof.', 'Am Blumenladen.', 'An der Apotheke.'],
        answer: 1,
        explanation:
            '[[Halten Sie bitte kurz am Blumenladen?]] تريد أن تشتري زهوراً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-47',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Beim Sportfest',
    title: 'في المهرجان الرياضي',
    lines: [
      DialogueLine(
        'Durchsage',
        'Hallo und willkommen zum Sportfest!',
        'مرحباً وأهلاً بكم في المهرجان الرياضي!',
      ),
      DialogueLine(
        'Durchsage',
        'Um elf Uhr laufen die Kinder bis zehn Jahre.',
        'في الحادية عشرة يركض الأطفال حتى سنّ العاشرة.',
      ),
      DialogueLine(
        'Durchsage',
        'Die Erwachsenen starten um zwölf.',
        'الكبار ينطلقون في الثانية عشرة.',
      ),
      DialogueLine(
        'Durchsage',
        'Wasser und Obst gibt es kostenlos am roten Zelt.',
        'الماء والفواكه مجاناً عند الخيمة الحمراء.',
      ),
      DialogueLine(
        'Durchsage',
        'Es ist heute sehr heiß. Tragen Sie bitte einen Hut!',
        'الجو حارّ جداً اليوم. ارتدوا قبعة من فضلكم!',
      ),
      DialogueLine('Durchsage', 'Viel Glück für alle!', 'حظاً سعيداً للجميع!'),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Kinder laufen vor den Erwachsenen.',
        correct: true,
        explanation: 'الأطفال في الحادية عشرة: [[Um elf Uhr laufen die Kinder]]، والكبار في الثانية عشرة.',
      ),
      ListeningQuestion.trueFalse(
        'Das Obst kostet einen Euro.',
        correct: false,
        explanation: '[[Wasser und Obst gibt es kostenlos]]: من دون مقابل.',
      ),
      ListeningQuestion.trueFalse(
        'Heute ist es kalt.',
        correct: false,
        explanation: '[[Es ist heute sehr heiß]]: [[heiß]] عكس [[kalt]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-48',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Die verlorene Tasche',
    title: 'الحقيبة الضائعة',
    lines: [
      DialogueLine(
        'Fundbüro',
        'Guten Tag, Frau Schuster, hier ist das Fundbüro.',
        'طاب يومك يا سيدة شوستر، هنا مكتب المفقودات.',
      ),
      DialogueLine(
        'Fundbüro',
        'Wir haben Ihre braune Tasche gefunden. Sie war im Bus.',
        'وجدنا حقيبتك البنّية. كانت في الحافلة.',
      ),
      DialogueLine(
        'Fundbüro',
        'Das Handy und die Brille sind da, aber es ist kein Geld in der Tasche.',
        'الهاتف والنظارة موجودان، لكن لا نقود في الحقيبة.',
      ),
      DialogueLine(
        'Fundbüro',
        'Sie können sie morgen ab neun Uhr abholen.',
        'تستطيعين أخذها غداً ابتداءً من التاسعة.',
      ),
      DialogueLine(
        'Fundbüro',
        'Bringen Sie bitte Ihren Ausweis mit.',
        'أحضري بطاقة هويتك من فضلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wo war die Tasche?',
        options: ['Im Bus.', 'Im Zug.', 'Im Café.'],
        answer: 0,
        explanation: '[[Sie war im Bus]]. [[sie]] تعود إلى [[die Tasche]].',
      ),
      ListeningQuestion(
        'Was ist nicht mehr in der Tasche?',
        options: ['Das Handy.', 'Das Geld.', 'Die Brille.'],
        answer: 1,
        explanation: '[[es ist kein Geld in der Tasche]]. الهاتف والنظارة موجودان: [[sind da]].',
      ),
      ListeningQuestion(
        'Was braucht Frau Schuster?',
        options: ['Ein Foto.', 'Fünf Euro.', 'Ihren Ausweis.'],
        answer: 2,
        explanation: '[[Bringen Sie bitte Ihren Ausweis mit]]: بطاقة الهوية.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-49',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Das kaputte Fahrrad',
    title: 'الدراجة المعطّلة',
    lines: [
      DialogueLine(
        'Mechaniker',
        'Hallo! Was ist mit deinem Fahrrad?',
        'مرحباً! ما مشكلة دراجتك؟',
      ),
      DialogueLine(
        'Ronja',
        'Das Licht geht nicht mehr. Und die Bremse ist zu laut.',
        'الضوء لم يعد يعمل. والفرامل صاخبة جداً.',
      ),
      DialogueLine(
        'Mechaniker',
        'Das Licht mache ich sofort. Die Bremse dauert länger.',
        'الضوء أصلحه حالاً. الفرامل تحتاج وقتاً أطول.',
      ),
      DialogueLine(
        'Ronja',
        'Wann kann ich das Fahrrad abholen?',
        'متى أستطيع أن آخذ الدراجة؟',
      ),
      DialogueLine(
        'Mechaniker',
        'Übermorgen, am Nachmittag. Es kostet fünfunddreißig Euro.',
        'بعد غد، بعد الظهر. الثمن خمسة وثلاثون يورو.',
      ),
      DialogueLine(
        'Ronja',
        'In Ordnung. Dann gehe ich heute zu Fuß zur Schule.',
        'حسناً. إذن أذهب اليوم مشياً إلى المدرسة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist kaputt?',
        options: ['Das Rad vorne.', 'Das Licht.', 'Die Tasche.'],
        answer: 1,
        explanation:
            '[[Das Licht geht nicht mehr]]: هنا [[geht nicht]] تعني لا يعمل.',
      ),
      ListeningQuestion(
        'Wann ist das Fahrrad fertig?',
        options: ['Heute.', 'Morgen.', 'Übermorgen.'],
        answer: 2,
        explanation: '[[übermorgen]] تعني بعد غد، أي بعد يومين.',
      ),
      ListeningQuestion(
        'Wie kommt Ronja heute zur Schule?',
        options: ['Zu Fuß.', 'Mit dem Bus.', 'Mit dem Fahrrad.'],
        answer: 0,
        explanation: '[[Dann gehe ich heute zu Fuß zur Schule]]: مشياً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-50',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Im Rathaus',
    title: 'في البلدية',
    lines: [
      DialogueLine(
        'Durchsage',
        'Guten Morgen, liebe Bürgerinnen und Bürger.',
        'صباح الخير أيها المواطنون والمواطنات.',
      ),
      DialogueLine(
        'Durchsage',
        'Unser Computersystem funktioniert heute nicht.',
        'نظام الحاسوب عندنا لا يعمل اليوم.',
      ),
      DialogueLine(
        'Durchsage',
        'Sie können heute keinen neuen Pass bekommen.',
        'لا تستطيعون اليوم الحصول على جواز سفر جديد.',
      ),
      DialogueLine(
        'Durchsage',
        'Formulare finden Sie auf dem Tisch in Zimmer drei.',
        'الاستمارات على الطاولة في الغرفة الثالثة.',
      ),
      DialogueLine(
        'Durchsage',
        'Bitte kommen Sie am Montag ab neun Uhr wieder. Vielen Dank!',
        'عودوا من فضلكم يوم الاثنين ابتداءً من التاسعة. شكراً جزيلاً!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Heute kann man einen neuen Pass bekommen.',
        correct: false,
        explanation: '[[Sie können heute keinen neuen Pass bekommen]]: [[keinen]] تنفي، والسبب عطل الحاسوب.',
      ),
      ListeningQuestion.trueFalse(
        'Die Formulare liegen in Zimmer drei.',
        correct: true,
        explanation:
            '[[auf dem Tisch in Zimmer drei]]: على الطاولة في الغرفة 3.',
      ),
      ListeningQuestion.trueFalse(
        'Die Leute sollen am Montag noch einmal kommen.',
        correct: true,
        explanation: '[[wieder]] و[[noch einmal]] بمعنى مرّة أخرى: [[kommen Sie am Montag ab neun Uhr wieder]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-51',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Das Sofa zu verkaufen',
    title: 'أريكة للبيع',
    lines: [
      DialogueLine(
        'Herr Jansen',
        'Guten Abend, hier spricht Jansen. Sie haben nach dem Sofa gefragt.',
        'مساء الخير، معك يانسن. سألتَ عن الأريكة.',
      ),
      DialogueLine(
        'Herr Jansen',
        'Ja, es ist noch da. Es ist zwei Jahre alt und grau.',
        'نعم، ما زالت موجودة. عمرها سنتان ولونها رمادي.',
      ),
      DialogueLine(
        'Herr Jansen',
        'Neu war es sehr teuer, jetzt kostet es nur achtzig Euro.',
        'كانت جديدةً غالية جداً، والآن ثمنها ثمانون يورو فقط.',
      ),
      DialogueLine(
        'Herr Jansen',
        'Sie müssen es aber selbst abholen, ich habe kein Auto.',
        'لكن عليك أن تأخذها بنفسك، فليس عندي سيارة.',
      ),
      DialogueLine(
        'Herr Jansen',
        'Rufen Sie mich bitte morgen Vormittag an.',
        'اتصل بي من فضلك غداً صباحاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welche Farbe hat das Sofa?',
        options: ['Grün.', 'Grau.', 'Blau.'],
        answer: 1,
        explanation: '[[Es ist zwei Jahre alt und grau]]: [[grau]] رمادي، و[[grün]] أخضر.',
      ),
      ListeningQuestion(
        'Was kostet das Sofa jetzt?',
        options: ['80 Euro.', '18 Euro.', '180 Euro.'],
        answer: 0,
        explanation:
            '[[jetzt kostet es nur achtzig Euro]]. انتبه: [[achtzehn]] هي 18.',
      ),
      ListeningQuestion(
        'Wie bekommt man das Sofa?',
        options: ['Herr Jansen bringt es.', 'Mit der Post.', 'Man holt es ab.'],
        answer: 2,
        explanation:
            '[[Sie müssen es aber selbst abholen]]: [[selbst]] تعني بنفسك.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-52',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Essen für die Gäste',
    title: 'طعام للضيوف',
    lines: [
      DialogueLine(
        'Vater',
        'Heute Abend kommen Onkel Rami und Tante Lisa. Was kochen wir?',
        'يأتي مساء اليوم العم رامي والعمة ليزا. ماذا نطبخ؟',
      ),
      DialogueLine(
        'Tochter',
        'Nudeln mit Tomatensoße?',
        'معكرونة بصلصة الطماطم؟',
      ),
      DialogueLine(
        'Vater',
        'Nein, das hatten wir gestern. Ich mache Hähnchen mit Reis.',
        'لا، هذا أكلناه أمس. سأعمل دجاجاً مع الأرز.',
      ),
      DialogueLine(
        'Tochter',
        'Lecker! Soll ich einkaufen gehen?',
        'لذيذ! هل أذهب للتسوّق؟',
      ),
      DialogueLine(
        'Vater',
        'Reis haben wir. Wir brauchen nur noch Zwiebeln.',
        'الأرز عندنا. نحتاج إلى البصل فقط.',
      ),
      DialogueLine(
        'Tochter',
        'Gut, und ich mache einen Obstsalat.',
        'حسناً، وأنا أعمل سلطة فواكه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was gibt es heute Abend?',
        options: ['Nudeln mit Soße.', 'Hähnchen mit Reis.', 'Fisch mit Reis.'],
        answer: 1,
        explanation: '[[Ich mache Hähnchen mit Reis]]. المعكرونة كانت أمس: [[das hatten wir gestern]].',
      ),
      ListeningQuestion(
        'Was müssen sie noch kaufen?',
        options: ['Reis.', 'Tomaten.', 'Zwiebeln.'],
        answer: 2,
        explanation: '[[Wir brauchen nur noch Zwiebeln]]: الأرز موجود.',
      ),
      ListeningQuestion(
        'Was macht die Tochter?',
        options: ['Einen Obstsalat.', 'Eine Suppe.', 'Einen Kuchen.'],
        answer: 0,
        explanation: '[[ich mache einen Obstsalat]]: سلطة فواكه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-53',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Auf dem Campingplatz',
    title: 'في موقع التخييم',
    lines: [
      DialogueLine(
        'Durchsage',
        'Liebe Camper, guten Morgen!',
        'أيها المخيّمون الأعزاء، صباح الخير!',
      ),
      DialogueLine(
        'Durchsage',
        'Heute Abend kommt ein starkes Gewitter.',
        'مساء اليوم تأتي عاصفة رعدية قوية.',
      ),
      DialogueLine(
        'Durchsage',
        'Bitte stellen Sie Tische und Stühle bis achtzehn Uhr in Ihr Zelt.',
        'ضعوا الطاولات والكراسي من فضلكم داخل خيمتكم قبل السادسة مساءً.',
      ),
      DialogueLine(
        'Durchsage',
        'Schwimmen im See ist ab jetzt verboten.',
        'السباحة في البحيرة ممنوعة من الآن.',
      ),
      DialogueLine(
        'Durchsage',
        'Das Grillfest am See machen wir morgen.',
        'حفلة الشواء عند البحيرة نقيمها غداً.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Am Abend wird das Wetter schlecht.',
        correct: true,
        explanation: '[[Heute Abend kommt ein starkes Gewitter]]: [[das Gewitter]] عاصفة رعدية.',
      ),
      ListeningQuestion.trueFalse(
        'Man darf bis achtzehn Uhr im See schwimmen.',
        correct: false,
        explanation: 'السباحة ممنوعة منذ الآن: [[ab jetzt verboten]]. السادسة هي وقت إدخال الكراسي.',
      ),
      ListeningQuestion.trueFalse(
        'Das Grillfest ist heute Abend.',
        correct: false,
        explanation:
            '[[Das Grillfest am See machen wir morgen]]: غداً، لا اليوم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-54',
    levelCode: 'A1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Grüße aus Hamburg',
    title: 'تحيات من هامبورغ',
    lines: [
      DialogueLine(
        'Opa Karl',
        'Hallo Lilly, hier ist Opa. Ich bin gut in Hamburg angekommen.',
        'مرحباً ليلي، أنا الجدّ. وصلت بخير إلى هامبورغ.',
      ),
      DialogueLine(
        'Opa Karl',
        'Der Zug war voll, aber ich hatte einen Platz am Fenster.',
        'كان القطار ممتلئاً، لكن كان عندي مكان بجانب النافذة.',
      ),
      DialogueLine(
        'Opa Karl',
        'Heute war ich am Hafen und habe große Schiffe gesehen.',
        'اليوم كنت في الميناء ورأيت سفناً كبيرة.',
      ),
      DialogueLine(
        'Opa Karl',
        'Ich habe dir eine kleine Tasse gekauft.',
        'اشتريت لك فنجاناً صغيراً.',
      ),
      DialogueLine(
        'Opa Karl',
        'Am Donnerstag komme ich zurück. Holst du mich am Bahnhof ab?',
        'يوم الخميس أعود. هل تأتين لأخذي من المحطة؟',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie ist Opa gefahren?',
        options: ['Mit dem Auto.', 'Mit dem Zug.', 'Mit dem Schiff.'],
        answer: 1,
        explanation:
            '[[Der Zug war voll]]: سافر بالقطار. السفن رآها فقط في الميناء.',
      ),
      ListeningQuestion(
        'Was hat er für Lilly gekauft?',
        options: ['Eine Tasse.', 'Eine Tasche.', 'Ein kleines Schiff.'],
        answer: 0,
        explanation: '[[Ich habe dir eine kleine Tasse gekauft]]: [[Tasse]] فنجان، و[[Tasche]] حقيبة.',
      ),
      ListeningQuestion(
        'Was soll Lilly am Donnerstag machen?',
        options: ['Nach Hamburg fahren.', 'Opa anrufen.', 'Opa abholen.'],
        answer: 2,
        explanation: '[[Holst du mich am Bahnhof ab?]] الفعل [[abholen]] ينفصل: [[ab]] في الآخر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-55',
    levelCode: 'A1',
    kind: ListeningKind.dialogue,
    plays: 2,
    titleGerman: 'Im Fitnessstudio',
    title: 'في النادي الرياضي',
    lines: [
      DialogueLine(
        'Trainerin',
        'Hallo, möchtest du bei uns Sport machen?',
        'مرحباً، هل تريد أن تمارس الرياضة عندنا؟',
      ),
      DialogueLine(
        'Amir',
        'Ja, vielleicht. Was kostet das im Monat?',
        'نعم، ربما. كم الثمن في الشهر؟',
      ),
      DialogueLine(
        'Trainerin',
        'Normal dreißig Euro. Schüler und Studenten zahlen zwanzig.',
        'عادةً ثلاثون يورو. التلاميذ والطلاب يدفعون عشرين.',
      ),
      DialogueLine(
        'Amir',
        'Gut, ich bin Student. Gibt es auch Kurse?',
        'جيد، أنا طالب. هل توجد دورات أيضاً؟',
      ),
      DialogueLine(
        'Trainerin',
        'Ja, Yoga am Dienstag und Tanzen am Freitag.',
        'نعم، يوغا يوم الثلاثاء ورقص يوم الجمعة.',
      ),
      DialogueLine(
        'Amir',
        'Tanzen kann ich nicht. Aber Yoga probiere ich gern!',
        'لا أجيد الرقص. لكن اليوغا أجرّبها بكل سرور!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie viel bezahlt Amir im Monat?',
        options: ['30 Euro.', '20 Euro.', '13 Euro.'],
        answer: 1,
        explanation: '[[Schüler und Studenten zahlen zwanzig]]، وهو يقول: [[ich bin Student]].',
      ),
      ListeningQuestion(
        'Welchen Kurs möchte er machen?',
        options: ['Tanzen.', 'Schwimmen.', 'Yoga.'],
        answer: 2,
        explanation: '[[Aber Yoga probiere ich gern!]] الرقص لا يجيده.',
      ),
      ListeningQuestion(
        'Wann ist dieser Kurs?',
        options: ['Am Dienstag.', 'Am Donnerstag.', 'Am Freitag.'],
        answer: 0,
        explanation:
            '[[Yoga am Dienstag und Tanzen am Freitag]]: اليوغا يوم الثلاثاء.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a1-56',
    levelCode: 'A1',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Die Reisegruppe',
    title: 'مجموعة الرحلة',
    lines: [
      DialogueLine(
        'Reiseleiterin',
        'Guten Morgen! Heute besuchen wir die Altstadt.',
        'صباح الخير! نزور اليوم المدينة القديمة.',
      ),
      DialogueLine(
        'Reiseleiterin',
        'Der Bus wartet um neun Uhr dreißig vor dem Hotel.',
        'الحافلة تنتظر في التاسعة والنصف أمام الفندق.',
      ),
      DialogueLine(
        'Reiseleiterin',
        'Wir essen zusammen in einem kleinen Restaurant am Fluss.',
        'نأكل معاً في مطعم صغير على النهر.',
      ),
      DialogueLine(
        'Reiseleiterin',
        'Am Nachmittag haben Sie zwei Stunden frei.',
        'بعد الظهر عندكم ساعتان حرّتان.',
      ),
      DialogueLine(
        'Reiseleiterin',
        'Nehmen Sie bequeme Schuhe mit, wir laufen viel!',
        'خذوا معكم أحذية مريحة، فسنمشي كثيراً!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Der Bus wartet vor dem Restaurant.',
        correct: false,
        explanation: '[[vor dem Hotel]]: أمام الفندق، لا أمام المطعم.',
      ),
      ListeningQuestion.trueFalse(
        'Die Gruppe isst zusammen.',
        correct: true,
        explanation: '[[Wir essen zusammen in einem kleinen Restaurant]]: [[zusammen]] تعني معاً.',
      ),
      ListeningQuestion.trueFalse(
        'Am Nachmittag gibt es zwei Stunden kein Programm.',
        correct: true,
        explanation: '[[haben Sie zwei Stunden frei]]: وقت حرّ من دون برنامج.',
      ),
    ],
  ),
];
