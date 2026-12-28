import '../../models/conversation.dart';
import '../../models/listening.dart';

/// تمارين الاستماع في A2: واحد لكل نهار في هدف المستوى.
const a2Listening = <ListeningUnit>[
  ListeningUnit(
    id: 'hoeren-a2-01',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Das Wetter morgen',
    title: 'الطقس غداً',
    lines: [
      DialogueLine(
        'Radio Sonnenblick',
        'Guten Abend, hier ist Radio Sonnenblick mit dem Wetter für morgen.',
        'مساء الخير، هنا راديو «زوننبليك» مع طقس الغد.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Im Norden regnet es den ganzen Tag, und an der Küste weht ein starker Wind.',
        'في الشمال تمطر طوال اليوم، وعلى الساحل تهبّ ريح قوية.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'In der Mitte ist es am Morgen neblig, aber am Nachmittag kommt die Sonne heraus.',
        'في الوسط يكون ضباب في الصباح، لكن الشمس تظهر بعد الظهر.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Im Süden bleibt es trocken und warm, mit Temperaturen bis vierundzwanzig Grad.',
        'في الجنوب يبقى الجو جافاً ودافئاً بحرارة تصل إلى أربع وعشرين درجة.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Vorsicht in den Bergen: Dort kann es in der Nacht schneien.',
        'انتبهوا في الجبال: هناك قد يتساقط الثلج ليلاً.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Am Wochenende wird das Wetter überall besser.',
        'في عطلة نهاية الأسبوع يتحسّن الطقس في كل مكان.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie wird das Wetter im Norden?',
        options: ['Sonnig.', 'Nass und windig.', 'Trocken.'],
        answer: 1,
        explanation:
            '[[regnet es den ganzen Tag]] مع [[ein starker Wind]]: مطر وريح.',
      ),
      ListeningQuestion(
        'Wann scheint in der Mitte die Sonne?',
        options: ['Am Nachmittag.', 'Am Morgen.', 'Am Abend.'],
        answer: 0,
        explanation:
            '[[am Nachmittag kommt die Sonne heraus]]. الصباح فيه ضباب.',
      ),
      ListeningQuestion(
        'Wo kann es schneien?',
        options: ['An der Küste.', 'Im Süden.', 'In den Bergen.'],
        answer: 2,
        explanation: '[[Vorsicht in den Bergen]]، ثم [[Dort kann es in der Nacht schneien]]: [[dort]] تعود إلى الجبال.',
      ),
      ListeningQuestion(
        'Wie ist das Wetter am Wochenende?',
        options: ['Schlechter.', 'Besser.', 'Gleich.'],
        answer: 1,
        explanation: '[[Am Wochenende wird das Wetter überall besser]]: [[besser]] هي صيغة المقارنة من [[gut]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-02',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Die Woche von Julia',
    title: 'أسبوع يوليا',
    lines: [
      DialogueLine(
        'Ali',
        'Hallo Julia, wollen wir diese Woche mal zusammen essen gehen?',
        'مرحباً يوليا، هل نذهب معاً للأكل هذا الأسبوع؟',
      ),
      DialogueLine(
        'Julia',
        'Gern, aber ich habe viel vor. Am Montag habe ich bis abends Uni.',
        'بكل سرور، لكن عندي أشياء كثيرة. يوم الاثنين عندي جامعة حتى المساء.',
      ),
      DialogueLine('Ali', 'Und am Dienstag?', 'والثلاثاء؟'),
      DialogueLine(
        'Julia',
        'Da muss ich zum Zahnarzt, und danach tut mir sicher alles weh. Am Mittwoch gehe ich mit meiner Schwester schwimmen.',
        'حينها عليّ أن أذهب إلى طبيب الأسنان، وبعدها سيؤلمني كل شيء بالتأكيد. ويوم الأربعاء أذهب للسباحة مع أختي.',
      ),
      DialogueLine('Ali', 'Dann vielleicht am Donnerstag?', 'إذن ربما الخميس؟'),
      DialogueLine(
        'Julia',
        'Am Donnerstag lerne ich für die Prüfung. Sie ist am Freitagmorgen.',
        'يوم الخميس أدرس للامتحان. وهو صباح الجمعة.',
      ),
      DialogueLine(
        'Ali',
        'Und am Samstag? Dann ist doch alles fertig!',
        'والسبت؟ حينها يكون كل شيء قد انتهى!',
      ),
      DialogueLine(
        'Julia',
        'Ja, am Samstag passt es super. Dann feiern wir zusammen!',
        'نعم، السبت مناسب جداً. حينها نحتفل معاً!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was macht Julia am Dienstag?',
        options: [
          'Sie geht schwimmen.',
          'Sie hat Uni.',
          'Sie geht zum Zahnarzt.',
        ],
        answer: 2,
        explanation:
            'سؤال علي عن الثلاثاء، وجوابها: [[Da muss ich zum Zahnarzt]].',
      ),
      ListeningQuestion(
        'Was macht sie am Mittwoch?',
        options: [
          'Sie geht schwimmen.',
          'Sie lernt.',
          'Sie besucht ihre Eltern.',
        ],
        answer: 0,
        explanation: '[[Am Mittwoch gehe ich mit meiner Schwester schwimmen]]، تذهب للسباحة.',
      ),
      ListeningQuestion(
        'Was macht sie am Donnerstag?',
        options: [
          'Sie schreibt eine Prüfung.',
          'Sie lernt.',
          'Sie geht essen.',
        ],
        answer: 1,
        explanation: '[[Am Donnerstag lerne ich für die Prüfung]]. الامتحان نفسه يوم الجمعة.',
      ),
      ListeningQuestion(
        'Wann gehen Ali und Julia essen?',
        options: ['Am Montag.', 'Am Freitag.', 'Am Samstag.'],
        answer: 2,
        explanation:
            '[[am Samstag passt es super]]: [[es passt]] تعني أن الموعد مناسب.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-03',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Der Computerkurs',
    title: 'دورة الحاسوب',
    lines: [
      DialogueLine(
        'Frau Lindner',
        'Guten Tag, Herr Aydin, hier ist Lindner von der Volkshochschule.',
        'طاب يومك يا سيد أيدين، هنا ليندنر من مدرسة تعليم الكبار.',
      ),
      DialogueLine(
        'Frau Lindner',
        'Sie haben sich für den Computerkurs am Dienstagabend angemeldet.',
        'سجّلت في دورة الحاسوب مساء الثلاثاء.',
      ),
      DialogueLine(
        'Frau Lindner',
        'Leider ist dieser Kurs schon voll. Aber wir haben noch Plätze am Samstagvormittag.',
        'مع الأسف هذه الدورة ممتلئة. لكن عندنا أماكن صباح السبت.',
      ),
      DialogueLine(
        'Frau Lindner',
        'Der Kurs dauert dann nicht acht, sondern sechs Wochen und ist deshalb auch billiger.',
        'عندها لا تدوم الدورة ثمانية أسابيع بل ستة، ولذلك هي أرخص أيضاً.',
      ),
      DialogueLine(
        'Frau Lindner',
        'Einen eigenen Computer brauchen Sie nicht, aber bringen Sie bitte etwas zum Schreiben mit.',
        'لا تحتاج إلى حاسوب خاص بك، لكن أحضر من فضلك شيئاً للكتابة.',
      ),
      DialogueLine(
        'Frau Lindner',
        'Sagen Sie uns bitte bis Freitag Bescheid, ob Sie kommen möchten.',
        'أخبرنا من فضلك قبل يوم الجمعة إن كنت تريد أن تأتي.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist das Problem mit dem Kurs am Dienstag?',
        options: [
          'Er ist zu teuer.',
          'Es gibt keine Plätze mehr.',
          'Die Lehrerin ist krank.',
        ],
        answer: 1,
        explanation:
            '[[Leider ist dieser Kurs schon voll]]: [[voll]] تعني لا أماكن.',
      ),
      ListeningQuestion(
        'Wie lange dauert der neue Kurs?',
        options: ['Sechs Wochen.', 'Acht Wochen.', 'Sieben Wochen.'],
        answer: 0,
        explanation: '[[nicht acht, sondern sechs Wochen]]: الصحيح يأتي بعد [[sondern]].',
      ),
      ListeningQuestion(
        'Was soll Herr Aydin mitbringen?',
        options: ['Einen Computer.', 'Geld.', 'Einen Stift.'],
        answer: 2,
        explanation: '[[etwas zum Schreiben]]، أي شيء للكتابة مثل القلم.',
      ),
      ListeningQuestion(
        'Was soll er bis Freitag machen?',
        options: ['Bezahlen.', 'Antworten.', 'Zur Schule kommen.'],
        answer: 1,
        explanation: '[[Bescheid sagen]] تعني أن يخبرهم بقراره.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-04',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Zu spät im Büro',
    title: 'التأخّر عن العمل',
    lines: [
      DialogueLine(
        'Chefin',
        'Guten Morgen, Herr Nemec. Unsere Besprechung hat um neun angefangen.',
        'صباح الخير يا سيد نيميتس. اجتماعنا بدأ في التاسعة.',
      ),
      DialogueLine(
        'Herr Nemec',
        'Es tut mir sehr leid. Mein Zug ist heute ausgefallen.',
        'أنا آسف جداً. قطاري أُلغي اليوم.',
      ),
      DialogueLine(
        'Chefin',
        'Warum haben Sie nicht angerufen?',
        'لماذا لم تتّصل؟',
      ),
      DialogueLine(
        'Herr Nemec',
        'Ich wollte anrufen, aber der Akku von meinem Handy war leer.',
        'أردت أن أتصل، لكن بطارية هاتفي كانت فارغة.',
      ),
      DialogueLine(
        'Chefin',
        'Na gut. Die Kollegen haben schon über den neuen Plan gesprochen. Frau Haller hat alles aufgeschrieben.',
        'حسناً. تحدّث الزملاء بالفعل عن الخطة الجديدة. والسيدة هالر كتبت كل شيء.',
      ),
      DialogueLine(
        'Herr Nemec',
        'Danke, dann lese ich das gleich. Heute Abend bleibe ich eine Stunde länger.',
        'شكراً، سأقرأ ذلك حالاً. ومساء اليوم أبقى ساعة إضافية.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum kommt Herr Nemec zu spät?',
        options: [
          'Er hat lange geschlafen.',
          'Sein Auto ist kaputt.',
          'Sein Zug ist nicht gefahren.',
        ],
        answer: 2,
        explanation: '[[Mein Zug ist heute ausgefallen]]: [[ausfallen]] تعني أُلغي ولم ينطلق.',
      ),
      ListeningQuestion(
        'Warum hat er nicht angerufen?',
        options: [
          'Sein Handy ging nicht.',
          'Er hatte die Nummer nicht.',
          'Er hat es vergessen.',
        ],
        answer: 0,
        explanation: '[[der Akku von meinem Handy war leer]]: البطارية فارغة، فلم يعمل الهاتف.',
      ),
      ListeningQuestion(
        'Wer hat alles aufgeschrieben?',
        options: ['Die Chefin.', 'Frau Haller.', 'Herr Nemec.'],
        answer: 1,
        explanation:
            '[[Frau Haller hat alles aufgeschrieben]]. المديرة تنقل الخبر فقط.',
      ),
      ListeningQuestion(
        'Was macht Herr Nemec heute Abend?',
        options: [
          'Er geht früher.',
          'Er trifft Kollegen.',
          'Er arbeitet länger.',
        ],
        answer: 2,
        explanation: '[[Heute Abend bleibe ich eine Stunde länger]]: [[länger]] مقارنة من [[lang]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-05',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Eine junge Köchin',
    title: 'طبّاخة شابّة',
    lines: [
      DialogueLine(
        'Moderator',
        'Heute ist die Köchin Pia Moser bei uns. Frau Moser, wo haben Sie kochen gelernt?',
        'عندنا اليوم الطبّاخة بيا موزر. سيدة موزر، أين تعلّمت الطبخ؟',
      ),
      DialogueLine(
        'Pia Moser',
        'Bei meiner Großmutter. Mit acht Jahren habe ich mit ihr jeden Sonntag Kuchen gebacken.',
        'عند جدّتي. في الثامنة من عمري كنت أخبز معها الكعك كل يوم أحد.',
      ),
      DialogueLine(
        'Moderator',
        'Und wollten Sie immer Köchin werden?',
        'وهل أردت دائماً أن تصبحي طبّاخة؟',
      ),
      DialogueLine(
        'Pia Moser',
        'Nein, ich wollte zuerst Lehrerin werden. Aber das Studium hat mir nicht gefallen.',
        'لا، أردت في البداية أن أصبح معلّمة. لكن الدراسة لم تعجبني.',
      ),
      DialogueLine(
        'Moderator',
        'Jetzt haben Sie ein eigenes Restaurant.',
        'والآن عندك مطعم خاص بك.',
      ),
      DialogueLine(
        'Pia Moser',
        'Ja, seit zwei Jahren. Es ist klein, nur sechs Tische, aber wir sind jeden Abend voll.',
        'نعم، منذ سنتين. هو صغير، ست طاولات فقط، لكننا ممتلئون كل مساء.',
      ),
      DialogueLine(
        'Moderator',
        'Und was kochen Sie zu Hause?',
        'وماذا تطبخين في البيت؟',
      ),
      DialogueLine(
        'Pia Moser',
        'Zu Hause kocht mein Mann! Am liebsten esse ich seine Kartoffelsuppe.',
        'في البيت يطبخ زوجي! وأحبّ شيء إليّ حساء البطاطا الذي يصنعه.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Pia hat bei ihrer Großmutter kochen gelernt.',
        correct: true,
        explanation: 'جوابها على [[wo]]: [[Bei meiner Großmutter]].',
      ),
      ListeningQuestion.trueFalse(
        'Pia wollte schon immer Köchin werden.',
        correct: false,
        explanation: '[[ich wollte zuerst Lehrerin werden]]: أرادت أولاً أن تصبح معلّمة.',
      ),
      ListeningQuestion.trueFalse(
        'Ihr Restaurant ist sehr groß.',
        correct: false,
        explanation: '[[Es ist klein, nur sechs Tische]]، إذن هو صغير.',
      ),
      ListeningQuestion.trueFalse(
        'Abends kommen viele Gäste.',
        correct: true,
        explanation:
            '[[wir sind jeden Abend voll]]: كل الطاولات محجوزة كل مساء.',
      ),
      ListeningQuestion.trueFalse(
        'Zu Hause kocht Pia selbst.',
        correct: false,
        explanation: '[[Zu Hause kocht mein Mann!]] الزوج هو الذي يطبخ.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-06',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Stau auf der Autobahn',
    title: 'زحام على الطريق السريع',
    lines: [
      DialogueLine(
        'Radio Stadtwelle',
        'Es ist acht Uhr, hier ist die Radio Stadtwelle mit dem Verkehr.',
        'الساعة الثامنة، هنا راديو «شتاتفيله» مع أخبار المرور.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Auf der Autobahn neun in Richtung München gibt es nach einem Unfall sieben Kilometer Stau.',
        'على الطريق السريع رقم تسعة في اتجاه ميونيخ زحام طوله سبعة كيلومترات بعد حادث.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Sie brauchen dort eine halbe Stunde mehr Zeit.',
        'تحتاجون هناك إلى نصف ساعة إضافية.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'In der Innenstadt ist die Bahnhofstraße gesperrt, weil dort ein Baum auf der Straße liegt.',
        'في وسط المدينة شارع المحطة مغلق لأن شجرة سقطت على الطريق.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Fahren Sie heute besser mit der Straßenbahn, sie ist pünktlich.',
        'الأفضل أن تركبوا اليوم الترام، فهو يصل في موعده.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Und nun wünschen wir Ihnen eine gute Fahrt!',
        'والآن نتمنى لكم رحلة سعيدة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum gibt es Stau auf der Autobahn?',
        options: [
          'Es gab einen Unfall.',
          'Es gibt eine Baustelle.',
          'Das Wetter ist schlecht.',
        ],
        answer: 0,
        explanation: '[[nach einem Unfall]]: بعد حادث، و[[nach]] مع [[Dativ]].',
      ),
      ListeningQuestion(
        'Wie viel Zeit braucht man mehr?',
        options: ['Sieben Minuten.', 'Dreißig Minuten.', 'Neunzig Minuten.'],
        answer: 1,
        explanation: '[[eine halbe Stunde mehr Zeit]] = ثلاثون دقيقة. سبعة هو طول الزحام بالكيلومتر.',
      ),
      ListeningQuestion(
        'Was ist in der Bahnhofstraße passiert?',
        options: [
          'Ein Auto ist kaputt.',
          'Es brennt.',
          'Ein Baum ist auf die Straße gefallen.',
        ],
        answer: 2,
        explanation: '[[weil dort ein Baum auf der Straße liegt]]: بعد [[weil]] يأتي الفعل في الآخر.',
      ),
      ListeningQuestion(
        'Was empfiehlt das Radio?',
        options: [
          'Mit der Straßenbahn fahren.',
          'Zu Hause bleiben.',
          'Zu Fuß gehen.',
        ],
        answer: 0,
        explanation: '[[Fahren Sie heute besser mit der Straßenbahn]]: نصيحة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-07',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Urlaub in Wien',
    title: 'إجازة في فيينا',
    lines: [
      DialogueLine(
        'Freundin',
        'Theo, du warst letzte Woche in Wien! Erzähl mal, was hast du gemacht?',
        'ثيو، كنت في فيينا الأسبوع الماضي! احكِ لي ماذا فعلت؟',
      ),
      DialogueLine(
        'Theo',
        'Am Montag bin ich angekommen und habe erst einmal lange geschlafen. Am Dienstag habe ich das große Schloss besichtigt.',
        'يوم الاثنين وصلت ونمت أولاً وقتاً طويلاً. ويوم الثلاثاء زرت القصر الكبير.',
      ),
      DialogueLine(
        'Freundin',
        'Hattest du gutes Wetter?',
        'هل كان الطقس جيداً؟',
      ),
      DialogueLine(
        'Theo',
        'Nicht immer. Am Mittwoch hat es geregnet, da war ich den ganzen Tag im Museum.',
        'ليس دائماً. يوم الأربعاء أمطرت، فكنت طوال اليوم في المتحف.',
      ),
      DialogueLine(
        'Freundin',
        'Und das Konzert? Du wolltest doch in ein Konzert!',
        'والحفلة الموسيقية؟ كنت تريد أن تحضر حفلة!',
      ),
      DialogueLine(
        'Theo',
        'Ja, am Donnerstagabend. Es war wunderbar! Am Freitag habe ich nur noch Geschenke gekauft.',
        'نعم، مساء الخميس. كانت رائعة! ويوم الجمعة اشتريت الهدايا فقط.',
      ),
      DialogueLine(
        'Freundin',
        'Und am Samstag bist du nach Hause geflogen?',
        'ويوم السبت عدت بالطائرة؟',
      ),
      DialogueLine(
        'Theo',
        'Nein, ich bin mit dem Zug gefahren. Das war viel schöner.',
        'لا، سافرت بالقطار. كان ذلك أجمل بكثير.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was hat Theo am Dienstag gemacht?',
        options: [
          'Er war im Museum.',
          'Er hat ein Schloss besichtigt.',
          'Er hat lange geschlafen.',
        ],
        answer: 1,
        explanation: '[[Am Dienstag habe ich das große Schloss besichtigt]]. النوم الطويل كان يوم الاثنين.',
      ),
      ListeningQuestion(
        'Was hat er am Mittwoch gemacht?',
        options: ['Er war im Park.', 'Er hat eingekauft.', 'Er war im Museum.'],
        answer: 2,
        explanation: 'بسبب المطر: [[da war ich den ganzen Tag im Museum]].',
      ),
      ListeningQuestion(
        'Was hat er am Donnerstag gemacht?',
        options: [
          'Er war in einem Konzert.',
          'Er war im Kino.',
          'Er war in einem Restaurant.',
        ],
        answer: 0,
        explanation: 'سؤالها عن الحفلة وجوابه: [[am Donnerstagabend]].',
      ),
      ListeningQuestion(
        'Wie ist er nach Hause gekommen?',
        options: ['Mit dem Flugzeug.', 'Mit dem Zug.', 'Mit dem Auto.'],
        answer: 1,
        explanation:
            'هي تظنّ الطائرة، فيصحّح: [[ich bin mit dem Zug gefahren]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-08',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Nachricht vom Vermieter',
    title: 'رسالة من المؤجِّر',
    lines: [
      DialogueLine(
        'Herr Kuhn',
        'Guten Tag, Frau Ortega, hier spricht Kuhn, Ihr Vermieter.',
        'طاب يومك يا سيدة أورتيغا، معك كون مؤجِّر شقتك.',
      ),
      DialogueLine(
        'Herr Kuhn',
        'Sie haben mir geschrieben, dass Ihre Heizung nicht warm wird.',
        'كتبت لي أن التدفئة عندك لا تسخن.',
      ),
      DialogueLine(
        'Herr Kuhn',
        'Ich habe schon mit der Firma Bergmann telefoniert. Ein Mechaniker kommt morgen zwischen acht und zehn Uhr.',
        'اتصلت بشركة برغمان. سيأتي ميكانيكي غداً بين الثامنة والعاشرة.',
      ),
      DialogueLine(
        'Herr Kuhn',
        'Wenn Sie nicht zu Hause sind, geben Sie den Schlüssel bitte Frau Ziegler im Erdgeschoss.',
        'إذا لم تكوني في البيت، فأعطي المفتاح من فضلك للسيدة تسيغلر في الطابق الأرضي.',
      ),
      DialogueLine(
        'Herr Kuhn',
        'Sie müssen für die Reparatur nichts bezahlen, das mache ich.',
        'لا يجب أن تدفعي شيئاً للتصليح، أنا أتكفّل بذلك.',
      ),
      DialogueLine(
        'Herr Kuhn',
        'Bis dahin können Sie den kleinen Ofen aus dem Keller nehmen.',
        'وحتى ذلك الوقت تستطيعين أن تأخذي المدفأة الصغيرة من القبو.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welches Problem hat Frau Ortega?',
        options: [
          'Das Wasser läuft nicht.',
          'Die Tür geht nicht auf.',
          'In der Wohnung ist es kalt.',
        ],
        answer: 2,
        explanation: '[[dass Ihre Heizung nicht warm wird]]: التدفئة لا تعمل، فالشقة باردة.',
      ),
      ListeningQuestion(
        'Wann kommt der Mechaniker?',
        options: [
          'Heute um zehn Uhr.',
          'Morgen am Vormittag.',
          'Morgen am Nachmittag.',
        ],
        answer: 1,
        explanation: '[[morgen zwischen acht und zehn Uhr]]، أي في الصباح.',
      ),
      ListeningQuestion(
        'Wer bezahlt die Reparatur?',
        options: ['Herr Kuhn.', 'Frau Ortega.', 'Frau Ziegler.'],
        answer: 0,
        explanation: 'المؤجِّر يقول: [[das mache ich]]، وهي لا تدفع شيئاً.',
      ),
      ListeningQuestion(
        'Was steht im Keller?',
        options: ['Ein Fahrrad.', 'Ein kleiner Ofen.', 'Ein Schrank.'],
        answer: 1,
        explanation:
            '[[den kleinen Ofen aus dem Keller]]: [[aus]] مع [[Dativ]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-09',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Ein Kleid für die Hochzeit',
    title: 'فستان للعرس',
    lines: [
      DialogueLine(
        'Verkäuferin',
        'Steht Ihnen sehr gut, das grüne Kleid!',
        'الفستان الأخضر يليق بك كثيراً!',
      ),
      DialogueLine(
        'Frau Benali',
        'Meinen Sie? Es gefällt mir auch, aber es ist ein bisschen zu lang.',
        'هل تظنّين ذلك؟ يعجبني أيضاً، لكنه طويل قليلاً.',
      ),
      DialogueLine(
        'Verkäuferin',
        'Das ist kein Problem. Wir können es kürzer machen. Das kostet fünfzehn Euro extra.',
        'لا مشكلة في ذلك. نستطيع أن نقصّره. وثمن ذلك خمسة عشر يورو إضافية.',
      ),
      DialogueLine(
        'Frau Benali',
        'Wie lange dauert das? Meine Schwester heiratet schon am Samstag.',
        'كم يستغرق ذلك؟ أختي تتزوّج يوم السبت.',
      ),
      DialogueLine(
        'Verkäuferin',
        'Sie können es am Donnerstagnachmittag abholen.',
        'تستطيعين أن تأخذيه بعد ظهر الخميس.',
      ),
      DialogueLine(
        'Frau Benali',
        'Wunderbar. Schuhe brauche ich nicht, ich habe schon welche. Aber zeigen Sie mir bitte noch eine Tasche.',
        'رائع. لا أحتاج إلى حذاء، فعندي واحد. لكن أريني حقيبة أيضاً من فضلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist das Problem mit dem Kleid?',
        options: ['Die Farbe.', 'Die Länge.', 'Der Preis.'],
        answer: 1,
        explanation:
            '[[es ist ein bisschen zu lang]]: المشكلة في الطول. اللون يعجبها.',
      ),
      ListeningQuestion(
        'Warum braucht Frau Benali das Kleid?',
        options: [
          'Sie heiratet.',
          'Sie hat Geburtstag.',
          'Ihre Schwester heiratet.',
        ],
        answer: 2,
        explanation: '[[Meine Schwester heiratet schon am Samstag]]: الأخت هي التي تتزوّج.',
      ),
      ListeningQuestion(
        'Wann ist das Kleid fertig?',
        options: ['Am Donnerstag.', 'Am Freitag.', 'Am Samstag.'],
        answer: 0,
        explanation: '[[am Donnerstagnachmittag abholen]]: بعد ظهر الخميس.',
      ),
      ListeningQuestion(
        'Was möchte sie noch sehen?',
        options: ['Schuhe.', 'Eine Tasche.', 'Einen Hut.'],
        answer: 1,
        explanation: '[[zeigen Sie mir bitte noch eine Tasche]]. الحذاء عندها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-10',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Mit dem Rad zum Meer',
    title: 'بالدراجة إلى البحر',
    lines: [
      DialogueLine(
        'Reporterin',
        'Emre, du bist achtzehn und bist allein mit dem Rad zum Meer gefahren. Wie lang war der Weg?',
        'إمره، عمرك ثمانية عشر عاماً وذهبت وحدك بالدراجة إلى البحر. كم كان طول الطريق؟',
      ),
      DialogueLine(
        'Emre Sahin',
        'Fast sechshundert Kilometer. Ich habe neun Tage gebraucht.',
        'نحو ستمئة كيلومتر. احتجت إلى تسعة أيام.',
      ),
      DialogueLine('Reporterin', 'Wo hast du geschlafen?', 'أين كنت تنام؟'),
      DialogueLine(
        'Emre Sahin',
        'Meistens im Zelt. Nur einmal war ich im Hotel, weil es so stark geregnet hat.',
        'غالباً في الخيمة. مرّة واحدة فقط كنت في فندق لأن المطر كان غزيراً جداً.',
      ),
      DialogueLine(
        'Reporterin',
        'Hatten deine Eltern Angst?',
        'هل كان والداك خائفين؟',
      ),
      DialogueLine(
        'Emre Sahin',
        'Meine Mutter ein bisschen. Ich musste sie jeden Abend anrufen!',
        'أمي قليلاً. كان عليّ أن أتصل بها كل مساء!',
      ),
      DialogueLine('Reporterin', 'Was war am schwersten?', 'ماذا كان الأصعب؟'),
      DialogueLine(
        'Emre Sahin',
        'Der dritte Tag. Mein Rad war kaputt, aber ein Bauer hat mir geholfen. Nächstes Jahr will ich nach Dänemark.',
        'اليوم الثالث. تعطّلت دراجتي، لكن فلاحاً ساعدني. في السنة القادمة أريد الذهاب إلى الدنمارك.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Emre ist mit Freunden gefahren.',
        correct: false,
        explanation:
            'المذيعة تقول: [[allein mit dem Rad]]، و[[allein]] تعني وحده.',
      ),
      ListeningQuestion.trueFalse(
        'Er hat neun Tage gebraucht.',
        correct: true,
        explanation:
            '[[Ich habe neun Tage gebraucht]]: ما احتاج إليه من الوقت.',
      ),
      ListeningQuestion.trueFalse(
        'Er hat jede Nacht im Hotel geschlafen.',
        correct: false,
        explanation:
            '[[Nur einmal war ich im Hotel]]؛ وفي الليالي الأخرى في الخيمة.',
      ),
      ListeningQuestion.trueFalse(
        'Er hat jeden Abend mit seiner Mutter telefoniert.',
        correct: true,
        explanation: '[[Ich musste sie jeden Abend anrufen!]] [[anrufen]] و[[telefonieren]] متقاربان في المعنى.',
      ),
      ListeningQuestion.trueFalse(
        'Ein Bauer hat Emre geholfen.',
        correct: true,
        explanation:
            '[[ein Bauer hat mir geholfen]]: الفعل [[helfen]] مع [[Dativ]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-11',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Straßenfest in der Südstadt',
    title: 'احتفال الشارع في الحي الجنوبي',
    lines: [
      DialogueLine(
        'Radio Stadtwelle',
        'Und jetzt unser Tipp für das Wochenende!',
        'والآن نصيحتنا لعطلة نهاية الأسبوع!',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Am Samstag feiert die Südstadt ihr großes Straßenfest. Es beginnt um vierzehn Uhr mit Musik von einer Kindergruppe.',
        'يوم السبت يحتفل الحي الجنوبي بعيد الشارع الكبير. يبدأ في الثانية بعد الظهر بموسيقى من فرقة أطفال.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Sie können Essen aus zwanzig Ländern probieren.',
        'تستطيعون أن تتذوّقوا طعاماً من عشرين بلداً.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Der Eintritt ist frei, aber bringen Sie bitte eigene Teller mit, denn wir wollen keinen Müll machen.',
        'الدخول مجاني، لكن أحضروا أطباقكم من فضلكم، لأننا لا نريد أن نترك نفايات.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Parkplätze gibt es dort nicht. Nehmen Sie am besten die U-Bahn bis zum Südplatz.',
        'لا مواقف سيارات هناك. الأفضل أن تأخذوا المترو حتى ساحة «زودبلاتس».',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Bei schlechtem Wetter findet das Fest in der Schule statt.',
        'إذا ساء الطقس يُقام الاحتفال في المدرسة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was gibt es am Anfang vom Fest?',
        options: ['Ein Theaterstück.', 'Musik.', 'Einen Tanzkurs.'],
        answer: 1,
        explanation: '[[Es beginnt um vierzehn Uhr mit Musik]]، أي بالموسيقى.',
      ),
      ListeningQuestion(
        'Was sollen die Gäste mitbringen?',
        options: ['Essen.', 'Geld für den Eintritt.', 'Teller.'],
        answer: 2,
        explanation:
            '[[bringen Sie bitte eigene Teller mit]]. الدخول مجاني: [[frei]].',
      ),
      ListeningQuestion(
        'Wie kommt man am besten zum Fest?',
        options: ['Mit der U-Bahn.', 'Mit dem Auto.', 'Mit dem Bus.'],
        answer: 0,
        explanation: '[[Nehmen Sie am besten die U-Bahn]]؛ لا مواقف للسيارات.',
      ),
      ListeningQuestion(
        'Was passiert, wenn es regnet?',
        options: [
          'Es gibt kein Fest.',
          'Das Fest ist am Sonntag.',
          'Das Fest ist in der Schule.',
        ],
        answer: 2,
        explanation: '[[Bei schlechtem Wetter findet das Fest in der Schule statt]]: [[stattfinden]] يُقام.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-12',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Sport in der Woche',
    title: 'الرياضة خلال الأسبوع',
    lines: [
      DialogueLine(
        'Ärztin',
        'Herr Falk, Sie müssen sich mehr bewegen. Machen wir zusammen einen Plan!',
        'سيد فالك، يجب أن تتحرّك أكثر. لنضع معاً خطة!',
      ),
      DialogueLine(
        'Herr Falk',
        'Gut, aber ich hasse Laufen, Frau Doktor.',
        'حسناً، لكنني أكره الركض يا دكتورة.',
      ),
      DialogueLine(
        'Ärztin',
        'Kein Problem. Am Montag fahren Sie mit dem Rad zur Arbeit. Können Sie das?',
        'لا مشكلة. يوم الاثنين تذهب إلى العمل بالدراجة. هل تستطيع ذلك؟',
      ),
      DialogueLine(
        'Herr Falk',
        'Ja, das ist nicht weit. Und am Mittwoch? Da arbeite ich zu Hause.',
        'نعم، المكان ليس بعيداً. والأربعاء؟ حينها أعمل من البيت.',
      ),
      DialogueLine(
        'Ärztin',
        'Dann machen Sie in der Pause zwanzig Minuten Gymnastik. Am Freitag gibt es im Schwimmbad einen Kurs für Anfänger.',
        'إذن تمارس في الاستراحة عشرين دقيقة من الجمباز. ويوم الجمعة توجد في المسبح دورة للمبتدئين.',
      ),
      DialogueLine(
        'Herr Falk',
        'Schwimmen mag ich! Und am Wochenende?',
        'أحبّ السباحة! وفي عطلة نهاية الأسبوع؟',
      ),
      DialogueLine(
        'Ärztin',
        'Am Samstag gehen Sie mit Ihrer Frau tanzen. Und am Sonntag dürfen Sie sich ausruhen!',
        'يوم السبت تذهب للرقص مع زوجتك. ويوم الأحد يمكنك أن تستريح!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was macht Herr Falk am Montag?',
        options: ['Er läuft.', 'Er fährt Rad.', 'Er schwimmt.'],
        answer: 1,
        explanation:
            '[[Am Montag fahren Sie mit dem Rad zur Arbeit]]. الركض يكرهه.',
      ),
      ListeningQuestion(
        'Was macht er am Mittwoch?',
        options: ['Gymnastik.', 'Tanzen.', 'Einen Schwimmkurs.'],
        answer: 0,
        explanation:
            'يعمل من البيت، لذلك [[in der Pause zwanzig Minuten Gymnastik]].',
      ),
      ListeningQuestion(
        'Was macht er am Freitag?',
        options: ['Er fährt Rad.', 'Er tanzt.', 'Er geht schwimmen.'],
        answer: 2,
        explanation: '[[Am Freitag gibt es im Schwimmbad einen Kurs für Anfänger]]، أي السباحة.',
      ),
      ListeningQuestion(
        'An welchem Tag macht er keinen Sport?',
        options: ['Am Samstag.', 'Am Sonntag.', 'Am Dienstag.'],
        answer: 1,
        explanation: '[[am Sonntag dürfen Sie sich ausruhen!]] [[sich ausruhen]] تعني أن يستريح.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-13',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Die Überraschungsparty',
    title: 'حفلة المفاجأة',
    lines: [
      DialogueLine(
        'Katrin',
        'Hallo Nadim, hier ist Katrin. Pass auf, es ist ein Geheimnis!',
        'مرحباً نديم، أنا كاترين. انتبه، هذا سرّ!',
      ),
      DialogueLine(
        'Katrin',
        'Wir machen am Freitag eine Party für Steffi, weil sie die Prüfung geschafft hat.',
        'نقيم يوم الجمعة حفلة لشتيفي لأنها نجحت في الامتحان.',
      ),
      DialogueLine(
        'Katrin',
        'Steffi weiß nichts davon. Sie denkt, dass wir nur ins Kino gehen.',
        'شتيفي لا تعرف شيئاً عن ذلك. تظنّ أننا سنذهب إلى السينما فقط.',
      ),
      DialogueLine(
        'Katrin',
        'Komm bitte schon um halb sieben zu mir, denn Steffi kommt um sieben.',
        'تعالَ إلى بيتي من فضلك في السادسة والنصف، لأن شتيفي تأتي في السابعة.',
      ),
      DialogueLine(
        'Katrin',
        'Um das Essen musst du dich nicht kümmern. Aber kannst du deine Gitarre mitbringen?',
        'لا داعي أن تهتمّ بالطعام. لكن هل تستطيع أن تحضر غيتارك؟',
      ),
      DialogueLine(
        'Katrin',
        'Und bitte ruf mich nicht an, wenn ich mit Steffi zusammen bin!',
        'ومن فضلك لا تتصل بي عندما أكون مع شتيفي!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum gibt es eine Party?',
        options: [
          'Steffi hat Geburtstag.',
          'Steffi zieht um.',
          'Steffi hat eine Prüfung bestanden.',
        ],
        answer: 2,
        explanation: '[[weil sie die Prüfung geschafft hat]]: [[schaffen]] و[[bestehen]] هنا بمعنى النجاح.',
      ),
      ListeningQuestion(
        'Was denkt Steffi?',
        options: [
          'Sie geht ins Kino.',
          'Sie geht ins Restaurant.',
          'Die Party ist am Samstag.',
        ],
        answer: 0,
        explanation:
            '[[Sie denkt, dass wir nur ins Kino gehen]]، فهي لا تعرف بالحفلة.',
      ),
      ListeningQuestion(
        'Wann soll Nadim kommen?',
        options: ['Um 19 Uhr.', 'Um 18.30 Uhr.', 'Um 19.30 Uhr.'],
        answer: 1,
        explanation: '[[um halb sieben]] = السادسة والنصف؛ شتيفي هي التي تأتي في السابعة.',
      ),
      ListeningQuestion(
        'Was soll er mitbringen?',
        options: ['Kuchen.', 'Getränke.', 'Seine Gitarre.'],
        answer: 2,
        explanation: '[[kannst du deine Gitarre mitbringen?]] الطعام ليس عليه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-14',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Die neue Schule',
    title: 'المدرسة الجديدة',
    lines: [
      DialogueLine(
        'Mutter',
        'Na, Finn, wie war dein erster Tag in der neuen Schule?',
        'حسناً يا فين، كيف كان يومك الأول في المدرسة الجديدة؟',
      ),
      DialogueLine(
        'Finn',
        'Ganz gut. Die Lehrerin ist nett, aber sie spricht sehr schnell.',
        'جيد نوعاً ما. المعلّمة لطيفة، لكنها تتكلّم بسرعة كبيرة.',
      ),
      DialogueLine(
        'Mutter',
        'Hast du schon Freunde gefunden?',
        'هل وجدت أصدقاء؟',
      ),
      DialogueLine(
        'Finn',
        'Ich sitze neben Ivo. Er spielt auch Basketball, genau wie ich!',
        'أجلس بجانب إيفو. هو أيضاً يلعب كرة السلة مثلي تماماً!',
      ),
      DialogueLine(
        'Mutter',
        'Schön! Und das Essen in der Mensa?',
        'جميل! والطعام في مطعم المدرسة؟',
      ),
      DialogueLine(
        'Finn',
        'Das war furchtbar. Morgen nehme ich lieber ein Brot mit.',
        'كان سيئاً جداً. غداً أفضّل أن آخذ معي شطيرة.',
      ),
      DialogueLine(
        'Mutter',
        'In Ordnung. Hast du Hausaufgaben?',
        'حسناً. هل عندك واجبات؟',
      ),
      DialogueLine(
        'Finn',
        'Nur Mathe. Die mache ich nach dem Training.',
        'رياضيات فقط. أعملها بعد التدريب.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie findet Finn die Lehrerin?',
        options: ['Langweilig.', 'Streng.', 'Freundlich.'],
        answer: 2,
        explanation: '[[Die Lehrerin ist nett]]: [[nett]] و[[freundlich]] متقاربان، لكنها تتكلّم بسرعة.',
      ),
      ListeningQuestion(
        'Was machen Finn und Ivo beide gern?',
        options: ['Basketball spielen.', 'Mathe lernen.', 'Musik machen.'],
        answer: 0,
        explanation: '[[Er spielt auch Basketball, genau wie ich!]]: [[genau wie]] تعني مثلي تماماً.',
      ),
      ListeningQuestion(
        'Was nimmt Finn morgen mit?',
        options: ['Obst.', 'Ein Brot.', 'Geld für die Mensa.'],
        answer: 1,
        explanation:
            'طعام المدرسة لم يعجبه: [[Morgen nehme ich lieber ein Brot mit]].',
      ),
      ListeningQuestion(
        'Wann macht er die Hausaufgaben?',
        options: ['Sofort.', 'Vor dem Training.', 'Nach dem Training.'],
        answer: 2,
        explanation:
            '[[Die mache ich nach dem Training]]: [[nach]] بعد، و[[vor]] قبل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-15',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Briefträgerin',
    title: 'ساعية البريد',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Brunner, Sie bringen seit zwanzig Jahren die Post. Macht das noch Spaß?',
        'سيدة برونر، تحملين البريد منذ عشرين سنة. هل ما زال ذلك ممتعاً؟',
      ),
      DialogueLine(
        'Heike Brunner',
        'Oh ja! Ich bin den ganzen Tag draußen und kenne alle Leute in der Straße.',
        'نعم طبعاً! أكون طوال اليوم في الخارج وأعرف كل الناس في الشارع.',
      ),
      DialogueLine('Moderator', 'Was hat sich verändert?', 'ما الذي تغيّر؟'),
      DialogueLine(
        'Heike Brunner',
        'Früher gab es viele Briefe, heute sind es fast nur noch Pakete. Die sind natürlich schwerer.',
        'في الماضي كانت هناك رسائل كثيرة، واليوم كلّها تقريباً طرود. وهي أثقل طبعاً.',
      ),
      DialogueLine(
        'Moderator',
        'Haben Sie Angst vor Hunden?',
        'هل تخافين من الكلاب؟',
      ),
      DialogueLine(
        'Heike Brunner',
        'Nein, ich habe selbst zwei! Nur einmal wollte mich einer beißen.',
        'لا، عندي أنا كلبان! مرّة واحدة فقط أراد أحدها أن يعضّني.',
      ),
      DialogueLine(
        'Moderator',
        'Und wann fangen Sie morgens an?',
        'ومتى تبدئين صباحاً؟',
      ),
      DialogueLine(
        'Heike Brunner',
        'Um sechs. Dafür bin ich schon um zwei Uhr zu Hause. Das finde ich toll.',
        'في السادسة. لكنني أكون في البيت منذ الثانية. وهذا رائع في رأيي.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Frau Brunner arbeitet gern als Briefträgerin.',
        correct: true,
        explanation: 'سُئلت: [[Macht das noch Spaß?]] فأجابت: [[Oh ja!]]',
      ),
      ListeningQuestion.trueFalse(
        'Heute gibt es mehr Briefe als früher.',
        correct: false,
        explanation:
            'العكس: [[Früher gab es viele Briefe]]، والآن طرود في الأغلب.',
      ),
      ListeningQuestion.trueFalse(
        'Sie hat zu Hause zwei Hunde.',
        correct: true,
        explanation: '[[ich habe selbst zwei!]] الكلام عن الكلاب.',
      ),
      ListeningQuestion.trueFalse(
        'Ihre Arbeit beginnt um zwei Uhr.',
        correct: false,
        explanation: 'تبدأ [[um sechs]]، والثانية هي وقت العودة إلى البيت.',
      ),
      ListeningQuestion.trueFalse(
        'Sie findet ihre Arbeitszeiten gut.',
        correct: true,
        explanation: '[[Das finde ich toll]]: رأيها في وقت العودة إلى البيت.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-16',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Quiz im Radio',
    title: 'مسابقة في الراديو',
    lines: [
      DialogueLine(
        'Radio Sonnenblick',
        'Guten Morgen! Wollen Sie heute zwei Karten für den Freizeitpark gewinnen?',
        'صباح الخير! هل تريدون اليوم أن تربحوا تذكرتين لمدينة الألعاب؟',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Dann hören Sie genau zu: Um zehn Uhr spielen wir ein altes Lied.',
        'إذن أصغوا جيداً: في العاشرة نذيع أغنية قديمة.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Wer den Namen vom Sänger kennt, schickt uns eine Nachricht. Bitte nicht anrufen!',
        'من يعرف اسم المغنّي يرسل إلينا رسالة. لا تتصلوا من فضلكم!',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Die Karten sind für Samstag und Sonntag, und ein Mittagessen ist auch dabei.',
        'التذكرتان ليومي السبت والأحد، ومعهما وجبة غداء أيضاً.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Den Weg zum Park müssen Sie aber selbst bezahlen.',
        'لكن عليكم أن تدفعوا ثمن الطريق إلى المدينة بأنفسكم.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Wir wünschen Ihnen viel Glück!',
        'نتمنى لكم حظاً سعيداً!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was kann man gewinnen?',
        options: ['Ein Radio.', 'Ein Konzert.', 'Karten für einen Park.'],
        answer: 2,
        explanation: '[[zwei Karten für den Freizeitpark]]: [[gewinnen]] يربح.',
      ),
      ListeningQuestion(
        'Was muss man wissen?',
        options: [
          'Den Namen vom Lied.',
          'Den Namen vom Sänger.',
          'Den Namen vom Park.',
        ],
        answer: 1,
        explanation:
            '[[Wer den Namen vom Sänger kennt]]: اسم المغنّي لا اسم الأغنية.',
      ),
      ListeningQuestion(
        'Wie soll man antworten?',
        options: [
          'Mit einer Nachricht.',
          'Am Telefon.',
          'Mit einer Postkarte.',
        ],
        answer: 0,
        explanation: '[[schickt uns eine Nachricht]]، والاتصال غير مطلوب: [[Bitte nicht anrufen!]]',
      ),
      ListeningQuestion(
        'Was muss man selbst bezahlen?',
        options: ['Das Mittagessen.', 'Den Eintritt.', 'Die Fahrt.'],
        answer: 2,
        explanation: '[[Den Weg zum Park müssen Sie aber selbst bezahlen]]. الغداء مشمول.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-17',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Wer kocht wann?',
    title: 'من يطبخ ومتى؟',
    lines: [
      DialogueLine(
        'Lea',
        'Milan, wir brauchen einen Plan für die Küche. Wer kocht wann?',
        'ميلان، نحتاج إلى خطة للمطبخ. من يطبخ ومتى؟',
      ),
      DialogueLine(
        'Milan',
        'Montags kann ich nicht, da habe ich Chor. Koch du doch am Montag!',
        'لا أستطيع أيام الاثنين، عندي جوقة. اطبخي أنتِ يوم الاثنين!',
      ),
      DialogueLine(
        'Lea',
        'Gut, dann mache ich am Montag eine Suppe. Und du kochst am Dienstag.',
        'حسناً، إذن أعمل حساءً يوم الاثنين. وأنت تطبخ يوم الثلاثاء.',
      ),
      DialogueLine(
        'Milan',
        'Einverstanden, es gibt Fisch. Am Mittwoch kommt meine Mutter, sie bringt das Essen mit.',
        'موافق، سيكون سمكاً. ويوم الأربعاء تأتي أمي، وهي تحضر الطعام معها.',
      ),
      DialogueLine('Lea', 'Super! Und am Donnerstag?', 'ممتاز! والخميس؟'),
      DialogueLine(
        'Milan',
        'Da essen wir einfach die Reste vom Mittwoch.',
        'حينها نأكل ببساطة ما تبقّى من يوم الأربعاء.',
      ),
      DialogueLine(
        'Lea',
        'Und am Freitag gehen wir ins Restaurant, du hast es versprochen!',
        'ويوم الجمعة نذهب إلى المطعم، لقد وعدتني!',
      ),
      DialogueLine(
        'Milan',
        'Stimmt. Ich reserviere gleich einen Tisch.',
        'صحيح. سأحجز طاولة حالاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was passiert am Montag?',
        options: [
          'Milan kocht Fisch.',
          'Lea kocht eine Suppe.',
          'Sie essen Reste.',
        ],
        answer: 1,
        explanation: 'ليا تقول: [[dann mache ich am Montag eine Suppe]]. ميلان عنده جوقة.',
      ),
      ListeningQuestion(
        'Wer bringt am Mittwoch das Essen?',
        options: ['Milans Mutter.', 'Leas Mutter.', 'Ein Restaurant.'],
        answer: 0,
        explanation:
            'ميلان يقول: [[Am Mittwoch kommt meine Mutter]]، فهي أمّه.',
      ),
      ListeningQuestion(
        'Was essen sie am Donnerstag?',
        options: ['Fisch.', 'Suppe.', 'Das Essen vom Mittwoch.'],
        answer: 2,
        explanation: '[[die Reste vom Mittwoch]]: [[der Rest]] ما تبقّى.',
      ),
      ListeningQuestion(
        'Was machen sie am Freitag?',
        options: [
          'Sie kochen zusammen.',
          'Sie gehen essen.',
          'Sie laden Freunde ein.',
        ],
        answer: 1,
        explanation: '[[am Freitag gehen wir ins Restaurant]]: [[essen gehen]] تعني الأكل في مطعم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-18',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Einladung zum Gespräch',
    title: 'دعوة إلى مقابلة',
    lines: [
      DialogueLine(
        'Hotel Alpenblume',
        'Guten Tag, Frau Kowalski, hier ist das Hotel Alpenblume.',
        'طاب يومك يا سيدة كوفالسكي، هنا فندق «ألبنبلومه».',
      ),
      DialogueLine(
        'Hotel Alpenblume',
        'Vielen Dank für Ihre Bewerbung. Ihr Lebenslauf hat uns gut gefallen.',
        'شكراً جزيلاً على طلب العمل. سيرتك الذاتية أعجبتنا.',
      ),
      DialogueLine(
        'Hotel Alpenblume',
        'Wir möchten Sie gern kennenlernen. Können Sie am Dienstag, dem zwölften, um fünfzehn Uhr kommen?',
        'نودّ أن نتعرّف عليك. هل تستطيعين أن تأتي يوم الثلاثاء الثاني عشر في الثالثة بعد الظهر؟',
      ),
      DialogueLine(
        'Hotel Alpenblume',
        'Fragen Sie an der Rezeption bitte nach Frau Winter.',
        'اسألي في الاستقبال من فضلك عن السيدة فينتر.',
      ),
      DialogueLine(
        'Hotel Alpenblume',
        'Bringen Sie Ihre Zeugnisse mit. Ein Foto brauchen wir nicht.',
        'أحضري شهاداتك. لا نحتاج إلى صورة.',
      ),
      DialogueLine(
        'Hotel Alpenblume',
        'Nach dem Gespräch zeigen wir Ihnen gern das ganze Haus.',
        'بعد المقابلة يسرّنا أن نريك الفندق كلّه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was hat Frau Kowalski gemacht?',
        options: [
          'Sie hat sich beworben.',
          'Sie hat ein Zimmer reserviert.',
          'Sie hat im Hotel gewohnt.',
        ],
        answer: 0,
        explanation:
            '[[Vielen Dank für Ihre Bewerbung]]: [[die Bewerbung]] طلب العمل.',
      ),
      ListeningQuestion(
        'Wann ist das Gespräch?',
        options: ['Am zweiten.', 'Am fünfzehnten.', 'Am zwölften.'],
        answer: 2,
        explanation:
            '[[am Dienstag, dem zwölften]]، والساعة هي [[fünfzehn Uhr]].',
      ),
      ListeningQuestion(
        'Was soll sie mitbringen?',
        options: ['Ein Foto.', 'Ihre Zeugnisse.', 'Ihren Pass.'],
        answer: 1,
        explanation: '[[Bringen Sie Ihre Zeugnisse mit]]. أما الصورة فلا: [[brauchen wir nicht]].',
      ),
      ListeningQuestion(
        'Was passiert nach dem Gespräch?',
        options: [
          'Sie sieht das Hotel.',
          'Sie isst im Restaurant.',
          'Sie beginnt mit der Arbeit.',
        ],
        answer: 0,
        explanation: '[[zeigen wir Ihnen gern das ganze Haus]]: [[das Haus]] هنا هو الفندق.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-19',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der Koffer ist weg',
    title: 'الحقيبة اختفت',
    lines: [
      DialogueLine(
        'Mitarbeiter',
        'Guten Abend, was ist passiert?',
        'مساء الخير، ماذا حدث؟',
      ),
      DialogueLine(
        'Frau Santos',
        'Mein Koffer ist nicht angekommen. Ich warte schon seit einer Stunde!',
        'حقيبتي لم تصل. أنتظر منذ ساعة!',
      ),
      DialogueLine(
        'Mitarbeiter',
        'Mit welchem Flug sind Sie gekommen?',
        'بأي رحلة أتيت؟',
      ),
      DialogueLine(
        'Frau Santos',
        'Aus Lissabon. Der Koffer ist groß und dunkelblau und hat ein gelbes Band.',
        'من لشبونة. الحقيبة كبيرة ولونها أزرق داكن وعليها شريط أصفر.',
      ),
      DialogueLine(
        'Mitarbeiter',
        'Ich sehe es im Computer: Er ist noch in Lissabon. Er kommt morgen früh mit dem ersten Flugzeug.',
        'أرى ذلك في الحاسوب: ما زالت في لشبونة. ستأتي غداً صباحاً مع أول طائرة.',
      ),
      DialogueLine(
        'Frau Santos',
        'Und muss ich dann noch einmal herkommen?',
        'وهل يجب أن آتي إلى هنا مرّة أخرى؟',
      ),
      DialogueLine(
        'Mitarbeiter',
        'Nein, wir bringen ihn zu Ihrem Hotel. Hier bekommen Sie eine Zahnbürste und ein T-Shirt für heute Nacht.',
        'لا، نحن نحملها إلى فندقك. وهنا تأخذين فرشاة أسنان وقميصاً لهذه الليلة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie sieht der Koffer aus?',
        options: ['Klein und blau.', 'Groß und gelb.', 'Groß und blau.'],
        answer: 2,
        explanation:
            '[[groß und dunkelblau]]. الأصفر هو الشريط: [[ein gelbes Band]].',
      ),
      ListeningQuestion(
        'Wo ist der Koffer jetzt?',
        options: ['In Lissabon.', 'Im Hotel.', 'Im Flugzeug.'],
        answer: 0,
        explanation:
            '[[Er ist noch in Lissabon]]: [[er]] تعود إلى [[der Koffer]].',
      ),
      ListeningQuestion(
        'Wie bekommt Frau Santos den Koffer?',
        options: [
          'Sie holt ihn am Flughafen.',
          'Er kommt zu ihrem Hotel.',
          'Er kommt mit der Post.',
        ],
        answer: 1,
        explanation:
            '[[wir bringen ihn zu Ihrem Hotel]]، فلا يجب أن تعود إلى المطار.',
      ),
      ListeningQuestion(
        'Was bekommt sie heute?',
        options: ['Geld.', 'Eine Jacke.', 'Eine Zahnbürste.'],
        answer: 2,
        explanation: '[[eine Zahnbürste und ein T-Shirt für heute Nacht]]، أي لهذه الليلة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-20',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Ein Garten für alle',
    title: 'حديقة للجميع',
    lines: [
      DialogueLine(
        'Reporter',
        'Frau Kaya, Sie haben in Ihrem Viertel einen Garten gegründet. Wie war die Idee?',
        'سيدة كايا، أسّست حديقة في حيّك. كيف جاءت الفكرة؟',
      ),
      DialogueLine(
        'Selma Kaya',
        'Neben unserem Haus war ein Platz voller Müll. Das hat mich geärgert.',
        'بجانب بيتنا كان هناك مكان مليء بالنفايات. وهذا أزعجني.',
      ),
      DialogueLine(
        'Reporter',
        'Und dann haben Sie angefangen?',
        'وعندها بدأت؟',
      ),
      DialogueLine(
        'Selma Kaya',
        'Nicht allein. Zehn Nachbarn haben mitgemacht, und die Stadt hat uns die Erde geschenkt.',
        'ليس وحدي. شارك عشرة جيران، والمدينة أهدتنا التراب.',
      ),
      DialogueLine('Reporter', 'Was wächst denn da?', 'وماذا ينمو هناك؟'),
      DialogueLine(
        'Selma Kaya',
        'Tomaten, Kräuter und viele Blumen. Kartoffeln wollten wir auch, aber dafür ist zu wenig Platz.',
        'طماطم وأعشاب وزهور كثيرة. أردنا بطاطا أيضاً، لكن المكان لا يكفي.',
      ),
      DialogueLine(
        'Reporter',
        'Kann man noch mitmachen?',
        'هل ما زالت المشاركة ممكنة؟',
      ),
      DialogueLine(
        'Selma Kaya',
        'Ja, jeder ist willkommen! Wir treffen uns immer samstags um zehn und trinken danach zusammen Tee.',
        'نعم، الجميع مرحّب بهم! نلتقي دائماً أيام السبت في العاشرة ثم نشرب الشاي معاً.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Früher war dort ein schöner Park.',
        correct: false,
        explanation:
            'كان [[ein Platz voller Müll]]، أي مكاناً مليئاً بالنفايات.',
      ),
      ListeningQuestion.trueFalse(
        'Die Nachbarn haben Frau Kaya geholfen.',
        correct: true,
        explanation: '[[Zehn Nachbarn haben mitgemacht]]: [[mitmachen]] يشارك.',
      ),
      ListeningQuestion.trueFalse(
        'Die Erde mussten sie kaufen.',
        correct: false,
        explanation: '[[die Stadt hat uns die Erde geschenkt]]: [[schenken]] يهدي، بلا ثمن.',
      ),
      ListeningQuestion.trueFalse(
        'Im Garten wachsen auch Kartoffeln.',
        correct: false,
        explanation: 'أرادوا ذلك فقط: [[aber dafür ist zu wenig Platz]].',
      ),
      ListeningQuestion.trueFalse(
        'Neue Leute können noch kommen.',
        correct: true,
        explanation: '[[jeder ist willkommen!]] أي شخص يستطيع أن يشارك.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-21',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Hund gefunden',
    title: 'العثور على كلب',
    lines: [
      DialogueLine(
        'Radio Stadtwelle',
        'Liebe Hörerinnen und Hörer, wir brauchen Ihre Hilfe!',
        'مستمعاتنا ومستمعينا الأعزاء، نحتاج إلى مساعدتكم!',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Gestern Abend hat eine Schülerin im Stadtpark einen kleinen Hund gefunden.',
        'مساء أمس وجدت تلميذة كلباً صغيراً في حديقة المدينة.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Er ist weiß und hat ein schwarzes Ohr. Einen Namen hat er leider nicht am Halsband.',
        'لونه أبيض وله أذن سوداء. ومع الأسف لا اسم على طوقه.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Der Hund ist gesund, aber er war sehr hungrig.',
        'الكلب بصحّة جيدة، لكنه كان جائعاً جداً.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Er ist jetzt im Tierheim in der Gartenstraße. Dort kann man ihn von neun bis siebzehn Uhr besuchen.',
        'وهو الآن في مأوى الحيوانات في شارع غارتن. هناك يمكن زيارته من التاسعة إلى الخامسة مساءً.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Ist das Ihr Hund? Dann bringen Sie bitte ein Foto von ihm mit.',
        'هل هذا كلبك؟ إذن أحضر من فضلك صورة له.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer hat den Hund gefunden?',
        options: ['Eine Schülerin.', 'Eine Polizistin.', 'Eine Ärztin.'],
        answer: 0,
        explanation: '[[hat eine Schülerin im Stadtpark einen kleinen Hund gefunden]]، أي تلميذة.',
      ),
      ListeningQuestion(
        'Wie sieht der Hund aus?',
        options: [
          'Schwarz und groß.',
          'Weiß mit einem schwarzen Ohr.',
          'Schwarz mit einem weißen Ohr.',
        ],
        answer: 1,
        explanation:
            '[[Er ist weiß und hat ein schwarzes Ohr]]: الأسود هو الأذن فقط.',
      ),
      ListeningQuestion(
        'Wo ist der Hund jetzt?',
        options: ['Im Stadtpark.', 'Bei der Schülerin.', 'Im Tierheim.'],
        answer: 2,
        explanation:
            '[[Er ist jetzt im Tierheim]]. الحديقة هي مكان العثور عليه.',
      ),
      ListeningQuestion(
        'Was soll man mitbringen?',
        options: ['Futter.', 'Ein Foto.', 'Geld.'],
        answer: 1,
        explanation:
            '[[bringen Sie bitte ein Foto von ihm mit]]، ليثبت أن الكلب له.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-22',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Die Woche im Kindergarten',
    title: 'أسبوع في الروضة',
    lines: [
      DialogueLine(
        'Erzieherin',
        'Herr Omari, ich erzähle Ihnen kurz, was die Kinder diese Woche machen.',
        'سيد عمري، أحكي لك باختصار ماذا يفعل الأطفال هذا الأسبوع.',
      ),
      DialogueLine(
        'Herr Omari',
        'Ja, gern. Ella hat schon vom Schwimmen gesprochen.',
        'نعم، تفضّلي. إيلا تحدّثت عن السباحة.',
      ),
      DialogueLine(
        'Erzieherin',
        'Das ist erst nächste Woche! Am Montag malen wir große Bilder für den Flur.',
        'ذلك في الأسبوع القادم فقط! يوم الاثنين نرسم لوحات كبيرة للممرّ.',
      ),
      DialogueLine(
        'Herr Omari',
        'Und am Dienstag? Braucht sie da etwas?',
        'والثلاثاء؟ هل تحتاج إلى شيء؟',
      ),
      DialogueLine(
        'Erzieherin',
        'Ja, warme Schuhe. Da gehen wir in den Wald. Am Mittwoch kommt ein Musiker und singt mit den Kindern.',
        'نعم، حذاءً دافئاً. حينها نذهب إلى الغابة. ويوم الأربعاء يأتي موسيقي ويغنّي مع الأطفال.',
      ),
      DialogueLine(
        'Herr Omari',
        'Schön! Am Donnerstag kann Ella nicht kommen, sie hat einen Termin beim Arzt.',
        'جميل! يوم الخميس لا تستطيع إيلا أن تأتي، عندها موعد عند الطبيب.',
      ),
      DialogueLine(
        'Erzieherin',
        'Kein Problem. Am Freitag backen wir dann Brot, das findet sie sicher toll.',
        'لا مشكلة. ويوم الجمعة نخبز الخبز، وسيعجبها ذلك بالتأكيد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was machen die Kinder am Dienstag?',
        options: [
          'Sie malen.',
          'Sie gehen schwimmen.',
          'Sie gehen in den Wald.',
        ],
        answer: 2,
        explanation: '[[Da gehen wir in den Wald]]، لذلك تحتاج إلى حذاء دافئ.',
      ),
      ListeningQuestion(
        'Was passiert am Mittwoch?',
        options: [
          'Ein Musiker kommt.',
          'Die Eltern kommen.',
          'Ein Arzt kommt.',
        ],
        answer: 0,
        explanation: '[[Am Mittwoch kommt ein Musiker und singt mit den Kindern]]، أي يأتي موسيقي.',
      ),
      ListeningQuestion(
        'Wo ist Ella am Donnerstag?',
        options: ['Im Kindergarten.', 'Beim Arzt.', 'Im Schwimmbad.'],
        answer: 1,
        explanation:
            '[[sie hat einen Termin beim Arzt]]. السباحة في الأسبوع القادم.',
      ),
      ListeningQuestion(
        'Was machen die Kinder am Freitag?',
        options: ['Sie singen.', 'Sie kochen Suppe.', 'Sie backen.'],
        answer: 2,
        explanation: '[[Am Freitag backen wir dann Brot]]: [[backen]] يخبز.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-23',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Das Auto vom Carsharing',
    title: 'سيارة مشتركة',
    lines: [
      DialogueLine(
        'Dennis',
        'Hallo Mama, hier ist Dennis. Ich bin noch auf dem Weg zu euch.',
        'مرحباً ماما، أنا دينيس. ما زلت في الطريق إليكم.',
      ),
      DialogueLine(
        'Dennis',
        'Ich wollte ein Auto mieten, aber es war keins mehr frei. Deshalb fahre ich mit dem Bus.',
        'أردت أن أستأجر سيارة، لكن لم تبقَ واحدة. لذلك أركب الحافلة.',
      ),
      DialogueLine(
        'Dennis',
        'Der kommt erst um zwanzig Uhr in Neustadt an. Esst bitte schon ohne mich!',
        'ولا تصل إلى نويشتات إلا في الثامنة مساءً. كلوا من فضلكم من دوني!',
      ),
      DialogueLine(
        'Dennis',
        'Kann Papa mich dann an der Haltestelle abholen? Ich habe zwei schwere Taschen.',
        'هل يستطيع بابا أن يأخذني من الموقف؟ معي حقيبتان ثقيلتان.',
      ),
      DialogueLine(
        'Dennis',
        'Und noch etwas: Ich habe meine Winterjacke vergessen. Hast du noch die alte von mir?',
        'وشيء آخر: نسيت سترتي الشتوية. هل ما زالت عندك القديمة؟',
      ),
      DialogueLine(
        'Dennis',
        'Bis später, ich freue mich auf euch!',
        'إلى اللقاء، أنا مشتاق إليكم!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum fährt Dennis mit dem Bus?',
        options: [
          'Der Bus ist schneller.',
          'Es gab kein Auto mehr.',
          'Sein Auto ist kaputt.',
        ],
        answer: 1,
        explanation:
            '[[es war keins mehr frei]]: [[keins]] تعود إلى [[ein Auto]].',
      ),
      ListeningQuestion(
        'Was sollen die Eltern machen?',
        options: [
          'Mit dem Essen warten.',
          'Etwas zu essen kaufen.',
          'Schon essen.',
        ],
        answer: 2,
        explanation: '[[Esst bitte schon ohne mich!]] أي لا ينتظروه.',
      ),
      ListeningQuestion(
        'Was soll der Vater machen?',
        options: [
          'Dennis abholen.',
          'Eine Tasche bringen.',
          'Mit dem Bus fahren.',
        ],
        answer: 0,
        explanation: '[[Kann Papa mich dann an der Haltestelle abholen?]]، لأن الحقائب ثقيلة.',
      ),
      ListeningQuestion(
        'Was hat Dennis vergessen?',
        options: ['Seine Tasche.', 'Seine Jacke.', 'Den Schlüssel.'],
        answer: 1,
        explanation:
            '[[Ich habe meine Winterjacke vergessen]]، أي السترة الشتوية.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-24',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Eine Wohnung zu dritt',
    title: 'شقة لثلاثة',
    lines: [
      DialogueLine(
        'Nora',
        'Hallo, komm rein! Das hier ist das freie Zimmer.',
        'مرحباً، ادخل! هذه هي الغرفة الفارغة.',
      ),
      DialogueLine(
        'Bewerber',
        'Oh, es ist hell! Aber ein bisschen klein. Ist das Bett dabei?',
        'أوه، إنها مضيئة! لكنها صغيرة قليلاً. هل السرير معها؟',
      ),
      DialogueLine(
        'Nora',
        'Das Bett ja, den Schrank nimmt meine Freundin mit.',
        'السرير نعم، أما الخزانة فتأخذها صديقتي معها.',
      ),
      DialogueLine(
        'Bewerber',
        'Verstehe. Und wie ist das mit dem Putzen?',
        'فهمت. وكيف هو الأمر مع التنظيف؟',
      ),
      DialogueLine(
        'Nora',
        'Wir sind drei, und jede Woche putzt eine andere Person. Laute Musik mögen wir nach zehn nicht.',
        'نحن ثلاثة، وكل أسبوع ينظّف شخص آخر. ولا نحبّ الموسيقى الصاخبة بعد العاشرة.',
      ),
      DialogueLine(
        'Bewerber',
        'Das passt, ich stehe früh auf. Ab wann ist das Zimmer frei?',
        'هذا مناسب، أنا أستيقظ مبكّراً. ابتداءً من متى الغرفة فارغة؟',
      ),
      DialogueLine(
        'Nora',
        'Ab dem ersten Oktober. Wir rufen dich morgen an, ja?',
        'ابتداءً من الأول من أكتوبر. نتصل بك غداً، موافق؟',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie ist das Zimmer?',
        options: ['Groß und dunkel.', 'Klein und hell.', 'Groß und hell.'],
        answer: 1,
        explanation:
            '[[es ist hell! Aber ein bisschen klein]]، أي مضيئة وصغيرة.',
      ),
      ListeningQuestion(
        'Was bleibt im Zimmer?',
        options: ['Das Bett.', 'Der Schrank.', 'Der Tisch.'],
        answer: 0,
        explanation:
            '[[Das Bett ja]]، أما الخزانة فتأخذها الصديقة: [[nimmt … mit]].',
      ),
      ListeningQuestion(
        'Wer putzt die Wohnung?',
        options: ['Nora.', 'Eine Putzfrau.', 'Jede Woche eine andere Person.'],
        answer: 2,
        explanation: '[[jede Woche putzt eine andere Person]]: بالتناوب.',
      ),
      ListeningQuestion(
        'Was mögen die Leute in der Wohnung nicht?',
        options: [
          'Früh aufstehen.',
          'Laute Musik am späten Abend.',
          'Besuch am Wochenende.',
        ],
        answer: 1,
        explanation:
            '[[Laute Musik mögen wir nach zehn nicht]]: بعد العاشرة مساءً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-25',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Mit sechzig an die Universität',
    title: 'إلى الجامعة في الستين',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Pfeiffer, Sie sind sechzig und studieren Geschichte. Warum erst jetzt?',
        'سيد بفايفر، عمرك ستون سنة وتدرس التاريخ. لماذا الآن فقط؟',
      ),
      DialogueLine(
        'Georg Pfeiffer',
        'Früher hatte ich keine Zeit. Ich war Busfahrer und hatte drei Kinder.',
        'في الماضي لم يكن عندي وقت. كنت سائق حافلة وعندي ثلاثة أطفال.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wie finden das die jungen Studenten?',
        'ما رأي الطلاب الشباب في ذلك؟',
      ),
      DialogueLine(
        'Georg Pfeiffer',
        'Am Anfang haben sie gedacht, dass ich der Professor bin! Jetzt lernen wir zusammen.',
        'في البداية ظنّوا أنني الأستاذ! والآن ندرس معاً.',
      ),
      DialogueLine('Moderatorin', 'Ist es schwer für Sie?', 'هل هو صعب عليك؟'),
      DialogueLine(
        'Georg Pfeiffer',
        'Die Bücher sind kein Problem, ich lese gern. Aber mit dem Computer brauche ich oft Hilfe.',
        'الكتب ليست مشكلة، فأنا أحبّ القراءة. لكنني أحتاج غالباً إلى مساعدة مع الحاسوب.',
      ),
      DialogueLine(
        'Moderatorin',
        'Und was sagt Ihre Familie?',
        'وماذا تقول عائلتك؟',
      ),
      DialogueLine(
        'Georg Pfeiffer',
        'Meine Kinder sind stolz auf mich. Nur meine Frau möchte lieber mehr reisen!',
        'أولادي فخورون بي. زوجتي فقط تفضّل أن نسافر أكثر!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Herr Pfeiffer war früher Lehrer.',
        correct: false,
        explanation: '[[Ich war Busfahrer]]: كان سائق حافلة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Studenten haben ihn zuerst für den Professor gehalten.',
        correct: true,
        explanation: '[[Am Anfang haben sie gedacht, dass ich der Professor bin!]] في البداية ظنّوه الأستاذ.',
      ),
      ListeningQuestion.trueFalse(
        'Er liest nicht gern.',
        correct: false,
        explanation: '[[ich lese gern]]: يحبّ القراءة، والصعوبة في الحاسوب.',
      ),
      ListeningQuestion.trueFalse(
        'Mit dem Computer braucht er oft Hilfe.',
        correct: true,
        explanation: '[[mit dem Computer brauche ich oft Hilfe]]: [[oft]] تعني كثيراً ما.',
      ),
      ListeningQuestion.trueFalse(
        'Seine Frau möchte mehr reisen.',
        correct: true,
        explanation: '[[meine Frau möchte lieber mehr reisen!]] هذه رغبتها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-26',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Neue Öffnungszeiten',
    title: 'أوقات فتح جديدة',
    lines: [
      DialogueLine(
        'Radio Sonnenblick',
        'Und hier noch eine Meldung aus der Stadt.',
        'وهنا خبر آخر من المدينة.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Das Hallenbad am Fluss war drei Monate geschlossen, weil man das Dach reparieren musste.',
        'المسبح المغلق على النهر كان مقفلاً ثلاثة أشهر لأن السقف كان يحتاج إلى تصليح.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Ab Montag ist es wieder offen, und zwar jeden Tag von sieben bis zweiundzwanzig Uhr.',
        'ابتداءً من الاثنين يُفتح من جديد، كل يوم من السابعة صباحاً إلى العاشرة مساءً.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Der Eintritt kostet jetzt sechs statt fünf Euro.',
        'الدخول الآن بستة يورو بدل خمسة.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Neu ist auch ein Café mit Blick auf das Wasser.',
        'والجديد أيضاً مقهى يطلّ على الماء.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Am ersten Tag dürfen alle Kinder kostenlos schwimmen.',
        'في اليوم الأول يسبح كل الأطفال مجاناً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum war das Hallenbad zu?',
        options: [
          'Das Dach war kaputt.',
          'Es gab kein Wasser.',
          'Es war Sommer.',
        ],
        answer: 0,
        explanation: '[[weil man das Dach reparieren musste]]: تصليح السقف.',
      ),
      ListeningQuestion(
        'Wie lange ist es abends offen?',
        options: [
          'Bis zwanzig Uhr.',
          'Bis zweiundzwanzig Uhr.',
          'Bis zwölf Uhr.',
        ],
        answer: 1,
        explanation:
            '[[von sieben bis zweiundzwanzig Uhr]]: 22 أي العاشرة مساءً.',
      ),
      ListeningQuestion(
        'Was kostet der Eintritt jetzt?',
        options: ['Fünf Euro.', 'Sieben Euro.', 'Sechs Euro.'],
        answer: 2,
        explanation: '[[sechs statt fünf Euro]]: [[statt]] بدل، فالخمسة هي الثمن القديم.',
      ),
      ListeningQuestion(
        'Was ist neu?',
        options: ['Ein Kinderbecken.', 'Ein Café.', 'Ein Parkplatz.'],
        answer: 1,
        explanation:
            '[[Neu ist auch ein Café mit Blick auf das Wasser]]، أي مقهى.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-27',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Besuch aus Kanada',
    title: 'زيارة من كندا',
    lines: [
      DialogueLine(
        'Kollege',
        'Birgit, deine Cousine aus Kanada kommt nächste Woche, oder? Was habt ihr vor?',
        'بيرغيت، ابنة عمّك تأتي من كندا الأسبوع القادم، أليس كذلك؟ ماذا ستفعلان؟',
      ),
      DialogueLine(
        'Birgit',
        'Am Montag hole ich sie am Flughafen ab. Sie ist dann bestimmt müde.',
        'يوم الاثنين آخذها من المطار. ستكون متعبة بالتأكيد.',
      ),
      DialogueLine('Kollege', 'Musst du nicht arbeiten?', 'ألا يجب أن تعملي؟'),
      DialogueLine(
        'Birgit',
        'Doch, am Dienstag schon. Da geht sie allein durch die Stadt. Am Mittwoch habe ich frei, da machen wir eine Fahrt mit dem Schiff.',
        'بلى، يوم الثلاثاء أعمل. حينها تتجوّل وحدها في المدينة. ويوم الأربعاء أنا في إجازة، فنقوم برحلة بالسفينة.',
      ),
      DialogueLine('Kollege', 'Toll! Und dann?', 'رائع! وبعد ذلك؟'),
      DialogueLine(
        'Birgit',
        'Am Donnerstag kocht meine Mutter für die ganze Familie. Und am Freitag fahren wir in die Berge und bleiben dort bis Sonntag.',
        'يوم الخميس تطبخ أمي للعائلة كلّها. ويوم الجمعة نسافر إلى الجبال ونبقى هناك حتى الأحد.',
      ),
      DialogueLine(
        'Kollege',
        'Da brauchst du danach selbst Urlaub!',
        'بعد ذلك ستحتاجين أنتِ نفسك إلى إجازة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was macht die Cousine am Dienstag?',
        options: [
          'Sie schläft lange.',
          'Sie sieht die Stadt an.',
          'Sie besucht die Familie.',
        ],
        answer: 1,
        explanation:
            'بيرغيت تعمل يوم الثلاثاء: [[Da geht sie allein durch die Stadt]].',
      ),
      ListeningQuestion(
        'Was machen sie am Mittwoch?',
        options: [
          'Eine Schifffahrt.',
          'Eine Wanderung.',
          'Ein Essen mit der Familie.',
        ],
        answer: 0,
        explanation:
            '[[da machen wir eine Fahrt mit dem Schiff]]: رحلة بالسفينة.',
      ),
      ListeningQuestion(
        'Wer kocht am Donnerstag?',
        options: ['Birgit.', 'Die Cousine.', 'Birgits Mutter.'],
        answer: 2,
        explanation: '[[Am Donnerstag kocht meine Mutter]]: المتكلّمة بيرغيت، إذن أمّها.',
      ),
      ListeningQuestion(
        'Wo sind sie am Wochenende?',
        options: ['Am Meer.', 'In den Bergen.', 'In der Stadt.'],
        answer: 1,
        explanation:
            'يسافران يوم الجمعة إلى الجبال [[und bleiben dort bis Sonntag]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-28',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Der Zahnarzt sagt ab',
    title: 'طبيب الأسنان يلغي الموعد',
    lines: [
      DialogueLine(
        'Praxis Dr. Hartmann',
        'Guten Tag, Frau Osei, hier ist die Praxis Doktor Hartmann.',
        'طاب يومك يا سيدة أوسي، هنا عيادة الدكتور هارتمان.',
      ),
      DialogueLine(
        'Praxis Dr. Hartmann',
        'Leider müssen wir Ihren Termin am Mittwoch absagen, weil wir an diesem Tag keinen Strom haben.',
        'مع الأسف علينا أن نلغي موعدك يوم الأربعاء لأن الكهرباء ستنقطع عندنا في ذلك اليوم.',
      ),
      DialogueLine(
        'Praxis Dr. Hartmann',
        'Der nächste freie Termin ist erst in drei Wochen.',
        'الموعد الفارغ القادم بعد ثلاثة أسابيع فقط.',
      ),
      DialogueLine(
        'Praxis Dr. Hartmann',
        'Wenn Sie Schmerzen haben, können Sie aber schon morgen ohne Termin kommen.',
        'لكن إذا كان عندك ألم، فتستطيعين أن تأتي غداً بلا موعد.',
      ),
      DialogueLine(
        'Praxis Dr. Hartmann',
        'Dann müssen Sie vielleicht ein bisschen länger warten.',
        'حينها قد تنتظرين مدّة أطول قليلاً.',
      ),
      DialogueLine(
        'Praxis Dr. Hartmann',
        'Schreiben Sie uns bitte eine E-Mail, welcher Tag Ihnen passt.',
        'اكتبي لنا من فضلك رسالة إلكترونية: أي يوم يناسبك؟',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum gibt es am Mittwoch keinen Termin?',
        options: [
          'Der Arzt ist im Urlaub.',
          'Die Praxis zieht um.',
          'Es gibt keinen Strom.',
        ],
        answer: 2,
        explanation: '[[weil wir an diesem Tag keinen Strom haben]]: [[der Strom]] الكهرباء.',
      ),
      ListeningQuestion(
        'Wann ist der nächste freie Termin?',
        options: ['In drei Wochen.', 'Morgen.', 'In drei Tagen.'],
        answer: 0,
        explanation:
            '[[erst in drei Wochen]]: [[erst]] تدلّ على أن الموعد متأخّر.',
      ),
      ListeningQuestion(
        'Was kann Frau Osei bei Schmerzen machen?',
        options: [
          'In eine andere Praxis gehen.',
          'Morgen kommen.',
          'Eine Tablette nehmen.',
        ],
        answer: 1,
        explanation: '[[können Sie aber schon morgen ohne Termin kommen]]، أي تأتي غداً.',
      ),
      ListeningQuestion(
        'Wie soll sie antworten?',
        options: ['Am Telefon.', 'Mit einem Brief.', 'Per E-Mail.'],
        answer: 2,
        explanation: '[[Schreiben Sie uns bitte eine E-Mail]]، أي كتابةً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-29',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Hilfe mit dem Drucker',
    title: 'مساعدة مع الطابعة',
    lines: [
      DialogueLine(
        'Technik',
        'Technik, guten Tag! Was kann ich für Sie tun?',
        'قسم التقنية، طاب يومك! ماذا أستطيع أن أفعل لك؟',
      ),
      DialogueLine(
        'Frau Lorentz',
        'Mein Drucker druckt nicht, und ich brauche den Bericht in zehn Minuten!',
        'طابعتي لا تطبع، وأنا أحتاج إلى التقرير بعد عشر دقائق!',
      ),
      DialogueLine(
        'Technik',
        'Haben Sie das Papier kontrolliert?',
        'هل تأكّدت من الورق؟',
      ),
      DialogueLine(
        'Frau Lorentz',
        'Ja, Papier ist genug da. Aber es blinkt ein rotes Licht.',
        'نعم، الورق كافٍ. لكن ضوءاً أحمر يومض.',
      ),
      DialogueLine(
        'Technik',
        'Dann ist die Farbe leer. Neue Farbe liegt im Schrank neben dem Aufzug.',
        'إذن الحبر فارغ. الحبر الجديد في الخزانة بجانب المصعد.',
      ),
      DialogueLine(
        'Frau Lorentz',
        'Und wenn ich das nicht schaffe?',
        'وإذا لم أنجح في ذلك؟',
      ),
      DialogueLine(
        'Technik',
        'Schicken Sie mir den Bericht, ich drucke ihn hier für Sie aus.',
        'أرسلي إليّ التقرير، أطبعه لك هنا.',
      ),
      DialogueLine(
        'Frau Lorentz',
        'Das ist sehr nett, das machen wir!',
        'هذا لطف كبير منك، لنفعل ذلك!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum funktioniert der Drucker nicht?',
        options: [
          'Es gibt kein Papier.',
          'Es gibt keine Farbe.',
          'Es gibt keinen Strom.',
        ],
        answer: 1,
        explanation: 'الورق كافٍ، والمشكلة: [[die Farbe leer]]. [[die Farbe]] هنا هي الحبر.',
      ),
      ListeningQuestion(
        'Wo ist der Schrank?',
        options: ['Beim Aufzug.', 'Im Keller.', 'Im Büro von Frau Lorentz.'],
        answer: 0,
        explanation: '[[im Schrank neben dem Aufzug]]: [[neben]] بجانب.',
      ),
      ListeningQuestion(
        'Wann braucht Frau Lorentz den Bericht?',
        options: ['Heute Abend.', 'In einer Stunde.', 'In zehn Minuten.'],
        answer: 2,
        explanation: '[[ich brauche den Bericht in zehn Minuten!]] هي مستعجلة.',
      ),
      ListeningQuestion(
        'Was machen sie am Ende?',
        options: [
          'Frau Lorentz wechselt die Farbe.',
          'Der Techniker druckt den Bericht.',
          'Sie kaufen einen neuen Drucker.',
        ],
        answer: 1,
        explanation: 'يقترح: [[ich drucke ihn hier für Sie aus]]، وهي توافق.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-30',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Eine Frau fährt Lkw',
    title: 'امرأة تقود شاحنة',
    lines: [
      DialogueLine(
        'Reporter',
        'Jessica, du fährst einen großen Lkw durch ganz Europa. Wie lange machst du das schon?',
        'جيسيكا، تقودين شاحنة كبيرة عبر أوروبا كلّها. منذ متى تفعلين ذلك؟',
      ),
      DialogueLine(
        'Jessica Roth',
        'Seit fünf Jahren. Mein Vater war auch Fahrer, und ich durfte als Kind oft mitfahren.',
        'منذ خمس سنوات. أبي كان سائقاً أيضاً، وكان يُسمح لي وأنا طفلة أن أرافقه كثيراً.',
      ),
      DialogueLine(
        'Reporter',
        'Was gefällt dir an der Arbeit?',
        'ما الذي يعجبك في العمل؟',
      ),
      DialogueLine(
        'Jessica Roth',
        'Ich bin gern allein, ich höre Musik und sehe jeden Tag etwas Neues.',
        'أحبّ أن أكون وحدي، أسمع الموسيقى وأرى كل يوم شيئاً جديداً.',
      ),
      DialogueLine(
        'Reporter',
        'Und was ist nicht so schön?',
        'وما الذي ليس جميلاً؟',
      ),
      DialogueLine(
        'Jessica Roth',
        'Ich sehe meine Freunde nur am Wochenende. Und das Essen an der Autobahn ist teuer, deshalb koche ich im Lkw.',
        'لا أرى أصدقائي إلا في عطلة نهاية الأسبوع. والطعام على الطريق السريع غالٍ، لذلك أطبخ في الشاحنة.',
      ),
      DialogueLine(
        'Reporter',
        'Willst du das immer machen?',
        'هل تريدين أن تفعلي ذلك دائماً؟',
      ),
      DialogueLine(
        'Jessica Roth',
        'Nein, irgendwann möchte ich selbst junge Fahrerinnen ausbilden.',
        'لا، يوماً ما أريد أن أدرّب بنفسي سائقات شابّات.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Jessicas Vater war auch Lkw-Fahrer.',
        correct: true,
        explanation: '[[Mein Vater war auch Fahrer]]: [[auch]] تعني أيضاً.',
      ),
      ListeningQuestion.trueFalse(
        'Jessica ist nicht gern allein.',
        correct: false,
        explanation: '[[Ich bin gern allein]]: هذا ما يعجبها في العمل.',
      ),
      ListeningQuestion.trueFalse(
        'Sie trifft ihre Freunde jeden Abend.',
        correct: false,
        explanation:
            '[[Ich sehe meine Freunde nur am Wochenende]]: [[nur]] تعني فقط.',
      ),
      ListeningQuestion.trueFalse(
        'Sie kocht im Lkw, weil das Essen an der Autobahn viel kostet.',
        correct: true,
        explanation: '[[deshalb koche ich im Lkw]]: [[deshalb]] لذلك، والسبب ثمن الطعام.',
      ),
      ListeningQuestion.trueFalse(
        'Sie möchte später Fahrerinnen ausbilden.',
        correct: true,
        explanation: '[[möchte ich selbst junge Fahrerinnen ausbilden]]: [[irgendwann]] يوماً ما.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-31',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Buchtipp am Abend',
    title: 'كتاب المساء',
    lines: [
      DialogueLine(
        'Radio Sonnenblick',
        'Guten Abend, jetzt kommt unser Buchtipp der Woche.',
        'مساء الخير، نقدّم الآن كتاب الأسبوع.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Das Buch heißt „Das Haus am Ende der Straße“ und ist von der jungen Autorin Mira Holm.',
        'عنوان الكتاب «البيت في آخر الشارع» وهو للكاتبة الشابّة ميرا هولم.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Es erzählt von zwei Brüdern, die nach zwanzig Jahren in ihr Dorf zurückkommen.',
        'يحكي عن أخوين يعودان إلى قريتهما بعد عشرين سنة.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Das Buch ist spannend, aber auch lustig, und es hat nur hundertfünfzig Seiten.',
        'الكتاب مشوّق ومضحك أيضاً، وفيه مئة وخمسون صفحة فقط.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Es ist leicht geschrieben und passt deshalb gut für Leute, die Deutsch lernen.',
        'لغته سهلة ولذلك يناسب من يتعلّمون الألمانية.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Am Freitag liest die Autorin um neunzehn Uhr in der Stadtbibliothek.',
        'يوم الجمعة تقرأ الكاتبة في السابعة مساءً في مكتبة المدينة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer kommt in das Dorf zurück?',
        options: ['Eine junge Autorin.', 'Zwei Freunde.', 'Zwei Brüder.'],
        answer: 2,
        explanation: '[[von zwei Brüdern, die nach zwanzig Jahren in ihr Dorf zurückkommen]]، أي أخوان.',
      ),
      ListeningQuestion(
        'Wie ist das Buch?',
        options: [
          'Lang und traurig.',
          'Spannend und lustig.',
          'Schwer und langweilig.',
        ],
        answer: 1,
        explanation:
            '[[Das Buch ist spannend, aber auch lustig]]، أي مشوّق ومضحك.',
      ),
      ListeningQuestion(
        'Warum passt es gut für Deutschlerner?',
        options: [
          'Die Sprache ist einfach.',
          'Es hat viele Bilder.',
          'Es ist billig.',
        ],
        answer: 0,
        explanation: '[[Es ist leicht geschrieben]]: [[leicht]] هنا تعني سهل.',
      ),
      ListeningQuestion(
        'Was passiert am Freitag?',
        options: [
          'Das Buch kommt in die Läden.',
          'Es gibt einen Film.',
          'Die Autorin liest vor.',
        ],
        answer: 2,
        explanation: '[[liest die Autorin um neunzehn Uhr in der Stadtbibliothek]]، أي قراءة أمام الجمهور.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-32',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Die Renovierung',
    title: 'تجديد البيت',
    lines: [
      DialogueLine(
        'Handwerker',
        'Guten Tag, Frau Celik. Nächste Woche renovieren wir Ihre Wohnung. Hier ist der Plan.',
        'طاب يومك يا سيدة تشيليك. الأسبوع القادم نجدّد شقتك. هذه هي الخطة.',
      ),
      DialogueLine(
        'Frau Celik',
        'Sehr gut. Womit fangen Sie am Montag an?',
        'ممتاز. بماذا تبدؤون يوم الاثنين؟',
      ),
      DialogueLine(
        'Handwerker',
        'Am Montag bringen wir die alten Möbel in den Keller. Am Dienstag streichen wir das Wohnzimmer.',
        'يوم الاثنين ننقل الأثاث القديم إلى القبو. ويوم الثلاثاء نطلي غرفة الجلوس.',
      ),
      DialogueLine(
        'Frau Celik',
        'Und wann bekomme ich die neue Küche?',
        'ومتى أحصل على المطبخ الجديد؟',
      ),
      DialogueLine(
        'Handwerker',
        'Die kommt am Mittwoch. Am Donnerstag ist ein Feiertag, da arbeiten wir nicht.',
        'يصل يوم الأربعاء. والخميس يوم عطلة، فلا نعمل فيه.',
      ),
      DialogueLine(
        'Frau Celik',
        'Ach ja, stimmt. Dann ist am Freitag das Bad dran?',
        'آه نعم، صحيح. إذن الجمعة دور الحمّام؟',
      ),
      DialogueLine(
        'Handwerker',
        'Genau, da machen wir den neuen Boden. Und am Samstag putzen wir alles.',
        'بالضبط، نضع الأرضية الجديدة. ويوم السبت ننظّف كل شيء.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was machen die Handwerker am Dienstag?',
        options: [
          'Sie bringen die Küche.',
          'Sie streichen das Wohnzimmer.',
          'Sie putzen.',
        ],
        answer: 1,
        explanation: '[[Am Dienstag streichen wir das Wohnzimmer]]: [[streichen]] يطلي بالدهان.',
      ),
      ListeningQuestion(
        'Was kommt am Mittwoch?',
        options: ['Die neue Küche.', 'Neue Möbel.', 'Der neue Boden.'],
        answer: 0,
        explanation:
            '[[Die kommt am Mittwoch]]: [[die]] تعود إلى [[die neue Küche]].',
      ),
      ListeningQuestion(
        'Warum arbeiten sie am Donnerstag nicht?',
        options: [
          'Frau Celik ist nicht da.',
          'Sie haben kein Material.',
          'Es ist ein Feiertag.',
        ],
        answer: 2,
        explanation: '[[Am Donnerstag ist ein Feiertag]]: يوم عطلة رسمية.',
      ),
      ListeningQuestion(
        'Was machen sie am Freitag im Bad?',
        options: [
          'Sie reparieren die Dusche.',
          'Sie machen einen neuen Boden.',
          'Sie streichen die Wände.',
        ],
        answer: 1,
        explanation:
            '[[da machen wir den neuen Boden]]: [[der Boden]] الأرضية.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-33',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Das Buch ist da',
    title: 'وصل الكتاب',
    lines: [
      DialogueLine(
        'Buchhandlung Lesezeit',
        'Guten Tag, Herr Tahiri, hier ist die Buchhandlung Lesezeit.',
        'طاب يومك يا سيد طاهري، هنا مكتبة «ليزه تسايت».',
      ),
      DialogueLine(
        'Buchhandlung Lesezeit',
        'Sie haben bei uns zwei Bücher bestellt. Das Kochbuch ist heute gekommen.',
        'طلبت عندنا كتابين. كتاب الطبخ وصل اليوم.',
      ),
      DialogueLine(
        'Buchhandlung Lesezeit',
        'Das Wörterbuch können wir leider erst nächste Woche liefern, weil es gerade neu gedruckt wird.',
        'أما القاموس فلا نستطيع تسليمه إلا الأسبوع القادم، لأنه يُطبع من جديد الآن.',
      ),
      DialogueLine(
        'Buchhandlung Lesezeit',
        'Möchten Sie das Kochbuch schon abholen, oder sollen wir Ihnen beide Bücher zusammen schicken?',
        'هل تريد أن تأخذ كتاب الطبخ الآن، أم نرسل إليك الكتابين معاً؟',
      ),
      DialogueLine(
        'Buchhandlung Lesezeit',
        'Das Schicken kostet nichts.',
        'والإرسال مجاني.',
      ),
      DialogueLine(
        'Buchhandlung Lesezeit',
        'Sie erreichen uns heute bis neunzehn Uhr. Am Samstag machen wir schon um vierzehn Uhr zu.',
        'تستطيع أن تتصل بنا اليوم حتى السابعة مساءً. ويوم السبت نغلق في الثانية بعد الظهر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welches Buch ist schon da?',
        options: ['Das Wörterbuch.', 'Beide Bücher.', 'Das Kochbuch.'],
        answer: 2,
        explanation:
            '[[Das Kochbuch ist heute gekommen]]. القاموس في الأسبوع القادم.',
      ),
      ListeningQuestion(
        'Warum fehlt das andere Buch?',
        options: [
          'Es ist zu teuer.',
          'Man druckt es gerade neu.',
          'Es ist verkauft.',
        ],
        answer: 1,
        explanation: '[[weil es gerade neu gedruckt wird]]: [[drucken]] يطبع.',
      ),
      ListeningQuestion(
        'Was kostet das Schicken?',
        options: ['Nichts.', 'Zwei Euro.', 'Vier Euro.'],
        answer: 0,
        explanation: '[[Das Schicken kostet nichts]]: مجاني.',
      ),
      ListeningQuestion(
        'Wann schließt die Buchhandlung am Samstag?',
        options: ['Um neunzehn Uhr.', 'Um vierzehn Uhr.', 'Um vier Uhr.'],
        answer: 1,
        explanation: '[[Am Samstag machen wir schon um vierzehn Uhr zu]]. السابعة مساءً هي لليوم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-34',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Beim Nachbarn klingeln',
    title: 'طرق باب الجار',
    lines: [
      DialogueLine(
        'Herr Vogel',
        'Entschuldigung, können Sie die Musik bitte leiser machen?',
        'عفواً، هل تستطيعين أن تخفضي الموسيقى من فضلك؟',
      ),
      DialogueLine(
        'Yasmin',
        'Oh, das tut mir leid! Ich habe nicht gewusst, dass man das unten hört.',
        'أوه، آسفة! لم أكن أعرف أن الصوت يُسمع في الأسفل.',
      ),
      DialogueLine(
        'Herr Vogel',
        'Meine Tochter ist krank und kann nicht schlafen.',
        'ابنتي مريضة ولا تستطيع أن تنام.',
      ),
      DialogueLine(
        'Yasmin',
        'Dann mache ich sie sofort aus. Was hat sie denn?',
        'إذن أطفئها حالاً. ممَّ تشكو؟',
      ),
      DialogueLine(
        'Herr Vogel',
        'Nur eine Erkältung. Ich wollte Honig für ihren Tee kaufen, aber die Läden sind schon zu.',
        'زكام فقط. أردت أن أشتري عسلاً لشايها، لكن المحلات مغلقة.',
      ),
      DialogueLine(
        'Yasmin',
        'Warten Sie, ich habe welchen! Nehmen Sie das ganze Glas mit.',
        'انتظر، عندي منه! خذ العلبة كلّها معك.',
      ),
      DialogueLine(
        'Herr Vogel',
        'Das ist wirklich lieb. Kommen Sie doch am Sonntag zum Kaffee zu uns!',
        'هذا لطيف حقاً. تعالي إلينا يوم الأحد لشرب القهوة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum kommt Herr Vogel zu Yasmin?',
        options: [
          'Er sucht seine Tochter.',
          'Die Musik ist zu laut.',
          'Er möchte Musik hören.',
        ],
        answer: 1,
        explanation: '[[können Sie die Musik bitte leiser machen?]] [[leiser]] أخفض، فالموسيقى صاخبة.',
      ),
      ListeningQuestion(
        'Was hat die Tochter?',
        options: ['Zahnschmerzen.', 'Bauchschmerzen.', 'Eine Erkältung.'],
        answer: 2,
        explanation: '[[Nur eine Erkältung]]: [[die Erkältung]] الزكام.',
      ),
      ListeningQuestion(
        'Was gibt Yasmin dem Nachbarn?',
        options: ['Honig.', 'Tee.', 'Kaffee.'],
        answer: 0,
        explanation: 'كان يبحث عن العسل، فتقول: [[ich habe welchen!]] [[welchen]] تعود إلى [[Honig]].',
      ),
      ListeningQuestion(
        'Was passiert am Sonntag?',
        options: [
          'Yasmin macht eine Party.',
          'Herr Vogel kauft ein.',
          'Sie trinken zusammen Kaffee.',
        ],
        answer: 2,
        explanation: '[[Kommen Sie doch am Sonntag zum Kaffee zu uns!]] دعوة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-35',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Lehrerin auf einer Insel',
    title: 'معلّمة في جزيرة',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Petersen, Ihre Schule ist auf einer kleinen Insel. Wie viele Schüler haben Sie?',
        'سيدة بيترسن، مدرستك في جزيرة صغيرة. كم تلميذاً عندك؟',
      ),
      DialogueLine(
        'Anke Petersen',
        'Genau sieben! Der jüngste ist sechs und die älteste vierzehn Jahre alt.',
        'سبعة بالضبط! أصغرهم في السادسة وأكبرهم في الرابعة عشرة.',
      ),
      DialogueLine(
        'Moderator',
        'Und Sie unterrichten alle Fächer?',
        'وهل تدرّسين كل المواد؟',
      ),
      DialogueLine(
        'Anke Petersen',
        'Fast alle. Nur für Sport kommt einmal in der Woche ein Kollege mit dem Schiff.',
        'كلّها تقريباً. للرياضة فقط يأتي زميل بالسفينة مرّة في الأسبوع.',
      ),
      DialogueLine(
        'Moderator',
        'Was machen Sie, wenn das Wetter schlecht ist?',
        'ماذا تفعلون إذا كان الطقس سيئاً؟',
      ),
      DialogueLine(
        'Anke Petersen',
        'Dann fährt kein Schiff, und wir gehen am Strand spazieren. Das ist auch Sport!',
        'حينها لا تسير السفينة، فنتمشّى على الشاطئ. وهذه رياضة أيضاً!',
      ),
      DialogueLine(
        'Moderator',
        'Möchten Sie nicht lieber in der Stadt arbeiten?',
        'ألا تفضّلين أن تعملي في المدينة؟',
      ),
      DialogueLine(
        'Anke Petersen',
        'Ich habe zehn Jahre in Hamburg gearbeitet. Hier ist es ruhiger, ich will nicht mehr weg.',
        'عملت عشر سنوات في هامبورغ. الجو هنا أهدأ، ولا أريد أن أغادر بعد الآن.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'In der Schule sind sieben Schüler.',
        correct: true,
        explanation: '[[Genau sieben!]] جوابها على [[wie viele]].',
      ),
      ListeningQuestion.trueFalse(
        'Frau Petersen unterrichtet auch Sport.',
        correct: false,
        explanation: '[[Nur für Sport kommt einmal in der Woche ein Kollege]]: زميل يدرّس الرياضة.',
      ),
      ListeningQuestion.trueFalse(
        'Bei schlechtem Wetter fährt das Schiff nicht.',
        correct: true,
        explanation:
            '[[Dann fährt kein Schiff]]: [[dann]] تعود إلى الطقس السيئ.',
      ),
      ListeningQuestion.trueFalse(
        'Sie hat noch nie in einer Stadt gearbeitet.',
        correct: false,
        explanation: '[[Ich habe zehn Jahre in Hamburg gearbeitet]]، وهامبورغ مدينة كبيرة.',
      ),
      ListeningQuestion.trueFalse(
        'Sie möchte auf der Insel bleiben.',
        correct: true,
        explanation: '[[ich will nicht mehr weg]]: لا تريد أن تغادر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-36',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Zugverkehr nach dem Sturm',
    title: 'القطارات بعد العاصفة',
    lines: [
      DialogueLine(
        'Radio Stadtwelle',
        'Nach dem Sturm in der letzten Nacht fahren viele Züge noch nicht.',
        'بعد عاصفة الليلة الماضية لا تسير قطارات كثيرة بعد.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Zwischen Hannover und Bremen gibt es bis heute Mittag gar keine Züge.',
        'بين هانوفر وبريمن لا قطارات أبداً حتى ظهر اليوم.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Dort fahren Busse, aber sie brauchen doppelt so lange.',
        'هناك تسير حافلات، لكنها تحتاج إلى ضعف الوقت.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Wer heute nicht fahren möchte, kann seine Fahrkarte auch morgen benutzen.',
        'من لا يريد أن يسافر اليوم يستطيع أن يستعمل تذكرته غداً أيضاً.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Am Bahnhof bekommen Reisende kostenlos Wasser und warmen Tee.',
        'في المحطة يحصل المسافرون مجاناً على الماء والشاي الساخن.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Mehr Informationen gibt es im Internet und in unseren Nachrichten um elf.',
        'معلومات أكثر على الإنترنت وفي أخبارنا في الحادية عشرة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum fahren viele Züge nicht?',
        options: [
          'Die Fahrer streiken.',
          'Es gab einen Sturm.',
          'Es ist ein Feiertag.',
        ],
        answer: 1,
        explanation:
            '[[Nach dem Sturm in der letzten Nacht]]: [[der Sturm]] العاصفة.',
      ),
      ListeningQuestion(
        'Wie sind die Busse nach Bremen?',
        options: [
          'Langsamer als der Zug.',
          'Schneller als der Zug.',
          'Billiger als der Zug.',
        ],
        answer: 0,
        explanation: '[[sie brauchen doppelt so lange]]: ضعف الوقت، أي أبطأ.',
      ),
      ListeningQuestion(
        'Was kann man mit der Fahrkarte machen?',
        options: ['Sie zurückgeben.', 'Mit dem Taxi fahren.', 'Morgen fahren.'],
        answer: 2,
        explanation: '[[kann seine Fahrkarte auch morgen benutzen]]: [[benutzen]] يستعمل.',
      ),
      ListeningQuestion(
        'Was bekommt man am Bahnhof?',
        options: [
          'Etwas zu essen.',
          'Etwas zu trinken.',
          'Eine neue Fahrkarte.',
        ],
        answer: 1,
        explanation:
            '[[kostenlos Wasser und warmen Tee]]: ماء وشاي، أي مشروبات.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-37',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Eine Woche ohne Handy',
    title: 'أسبوع بلا هاتف',
    lines: [
      DialogueLine(
        'Tim',
        'Lara, ich habe dir zehn Nachrichten geschrieben! Warum hast du nicht geantwortet?',
        'لارا، كتبت لك عشر رسائل! لماذا لم تجيبي؟',
      ),
      DialogueLine(
        'Lara',
        'Ich habe eine Woche ohne Handy gelebt. Das war ein Experiment!',
        'عشت أسبوعاً بلا هاتف. كانت تجربة!',
      ),
      DialogueLine('Tim', 'Echt? Und wie war das?', 'حقاً؟ وكيف كان ذلك؟'),
      DialogueLine(
        'Lara',
        'Am Montag war es schlimm, ich habe den Bus verpasst, weil ich keine Uhr hatte. Am Dienstag habe ich mir dann eine Uhr gekauft.',
        'يوم الاثنين كان سيئاً، فاتتني الحافلة لأنه لم تكن معي ساعة. ويوم الثلاثاء اشتريت لنفسي ساعة.',
      ),
      DialogueLine('Tim', 'Und danach?', 'وبعد ذلك؟'),
      DialogueLine(
        'Lara',
        'Am Mittwoch habe ich ein ganzes Buch gelesen! Und am Donnerstag habe ich meinem Opa einen richtigen Brief geschrieben.',
        'يوم الأربعاء قرأت كتاباً كاملاً! ويوم الخميس كتبت لجدّي رسالة حقيقية.',
      ),
      DialogueLine(
        'Tim',
        'Hast du dich nicht gelangweilt?',
        'ألم تشعري بالملل؟',
      ),
      DialogueLine(
        'Lara',
        'Nein. Am Freitag war ich sogar im Theater. Ich mache das bestimmt noch einmal.',
        'لا. بل كنت يوم الجمعة في المسرح. سأفعل ذلك مرّة أخرى بالتأكيد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist am Montag passiert?',
        options: [
          'Lara hat den Bus verpasst.',
          'Lara hat ihr Handy verloren.',
          'Lara hat verschlafen.',
        ],
        answer: 0,
        explanation: '[[ich habe den Bus verpasst]]: [[verpassen]] أي فاتها. السبب: لا ساعة معها.',
      ),
      ListeningQuestion(
        'Was hat sie am Dienstag gekauft?',
        options: ['Ein Buch.', 'Eine Uhr.', 'Ein Handy.'],
        answer: 1,
        explanation:
            '[[Am Dienstag habe ich mir dann eine Uhr gekauft]]، أي ساعة.',
      ),
      ListeningQuestion(
        'Was hat sie am Donnerstag gemacht?',
        options: [
          'Sie hat ihren Opa besucht.',
          'Sie hat gelesen.',
          'Sie hat einen Brief geschrieben.',
        ],
        answer: 2,
        explanation: '[[meinem Opa einen richtigen Brief geschrieben]]: كتبت إليه ولم تزره.',
      ),
      ListeningQuestion(
        'Wo war sie am Freitag?',
        options: ['Im Kino.', 'Im Theater.', 'In der Bibliothek.'],
        answer: 1,
        explanation:
            '[[Am Freitag war ich sogar im Theater]]: [[sogar]] تعني «بل حتى».',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-38',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Rückruf wegen des Fahrrads',
    title: 'اتصال بخصوص الدراجة',
    lines: [
      DialogueLine(
        'Polizei Mitte',
        'Guten Tag, Herr Ibrahim, hier ist die Polizei Mitte, mein Name ist Schubert.',
        'طاب يومك يا سيد إبراهيم، هنا شرطة الوسط، اسمي شوبرت.',
      ),
      DialogueLine(
        'Polizei Mitte',
        'Vor zwei Wochen haben Sie uns gemeldet, dass man Ihr Fahrrad gestohlen hat.',
        'قبل أسبوعين أبلغتنا أن دراجتك سُرقت.',
      ),
      DialogueLine(
        'Polizei Mitte',
        'Wir haben am Fluss ein grünes Rad gefunden, das vielleicht Ihnen gehört.',
        'وجدنا عند النهر دراجة خضراء ربما هي لك.',
      ),
      DialogueLine(
        'Polizei Mitte',
        'Das Vorderrad ist kaputt, aber sonst ist alles in Ordnung.',
        'العجلة الأمامية معطّلة، لكن كل شيء آخر سليم.',
      ),
      DialogueLine(
        'Polizei Mitte',
        'Kommen Sie bitte vorbei und sehen Sie es sich an. Wir sind immer da, auch in der Nacht.',
        'مُرّ بنا من فضلك وانظر إليها. نحن هنا دائماً، حتى في الليل.',
      ),
      DialogueLine(
        'Polizei Mitte',
        'Bringen Sie, wenn möglich, die Rechnung mit.',
        'أحضر معك الفاتورة إن أمكن.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist vor zwei Wochen passiert?',
        options: [
          'Herr Ibrahim hatte einen Unfall.',
          'Sein Fahrrad war weg.',
          'Er hat ein Fahrrad gekauft.',
        ],
        answer: 1,
        explanation:
            '[[dass man Ihr Fahrrad gestohlen hat]]: [[stehlen]] يسرق.',
      ),
      ListeningQuestion(
        'Was ist an dem Rad kaputt?',
        options: ['Das Licht.', 'Die Bremse.', 'Ein Rad vorne.'],
        answer: 2,
        explanation: '[[Das Vorderrad ist kaputt]]: [[vorder-]] من [[vorne]]، أي في الأمام.',
      ),
      ListeningQuestion(
        'Wann kann er zur Polizei kommen?',
        options: ['Immer.', 'Nur am Vormittag.', 'Nur in der Nacht.'],
        answer: 0,
        explanation: '[[Wir sind immer da, auch in der Nacht]]: في أي وقت.',
      ),
      ListeningQuestion(
        'Was soll er mitbringen?',
        options: ['Den Schlüssel.', 'Die Rechnung.', 'Ein Foto.'],
        answer: 1,
        explanation:
            '[[Bringen Sie, wenn möglich, die Rechnung mit]]، أي الفاتورة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-39',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Gemüse vom Bauernhof',
    title: 'خضار من المزرعة',
    lines: [
      DialogueLine(
        'Bäuerin',
        'Hallo! Möchten Sie unsere Gemüsekiste kennenlernen?',
        'مرحباً! هل تريد أن تتعرّف على صندوق الخضار عندنا؟',
      ),
      DialogueLine('Kunde', 'Gemüsekiste? Was ist das?', 'صندوق خضار؟ ما هذا؟'),
      DialogueLine(
        'Bäuerin',
        'Jeden Donnerstag bringen wir frisches Gemüse direkt zu Ihnen nach Hause.',
        'كل يوم خميس نحمل الخضار الطازجة مباشرة إلى بيتك.',
      ),
      DialogueLine(
        'Kunde',
        'Klingt gut. Kann ich das Gemüse selbst wählen?',
        'يبدو جيداً. هل أستطيع أن أختار الخضار بنفسي؟',
      ),
      DialogueLine(
        'Bäuerin',
        'Nein, wir packen ein, was gerade auf dem Feld wächst. Aber es gibt immer ein Rezept dazu.',
        'لا، نضع ما ينمو في الحقل في ذلك الوقت. لكن توجد دائماً معه وصفة.',
      ),
      DialogueLine('Kunde', 'Und der Preis?', 'والثمن؟'),
      DialogueLine(
        'Bäuerin',
        'Die kleine Kiste kostet zwölf Euro, die große achtzehn.',
        'الصندوق الصغير باثني عشر يورو، والكبير بثمانية عشر.',
      ),
      DialogueLine(
        'Kunde',
        'Wir sind nur zu zweit. Ich probiere die kleine!',
        'نحن اثنان فقط. أجرّب الصغير!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wann kommt die Kiste?',
        options: ['Jeden Dienstag.', 'Jeden Tag.', 'Jeden Donnerstag.'],
        answer: 2,
        explanation:
            '[[Jeden Donnerstag bringen wir frisches Gemüse]]، أي كل خميس.',
      ),
      ListeningQuestion(
        'Wer wählt das Gemüse aus?',
        options: ['Der Kunde.', 'Der Bauernhof.', 'Der Supermarkt.'],
        answer: 1,
        explanation: '[[wir packen ein, was gerade auf dem Feld wächst]]: المزرعة هي التي تختار.',
      ),
      ListeningQuestion(
        'Was ist immer in der Kiste?',
        options: ['Ein Rezept.', 'Obst.', 'Brot.'],
        answer: 0,
        explanation:
            '[[es gibt immer ein Rezept dazu]]: [[das Rezept]] وصفة الطبخ.',
      ),
      ListeningQuestion(
        'Wie viel bezahlt der Kunde?',
        options: ['Achtzehn Euro.', 'Zwölf Euro.', 'Zwei Euro.'],
        answer: 1,
        explanation: 'يختار الصغير: [[Ich probiere die kleine!]] والصغير بـ [[zwölf Euro]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-40',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Vom Hobby zum Beruf',
    title: 'من الهواية إلى المهنة',
    lines: [
      DialogueLine(
        'Reporterin',
        'Noah, du machst Möbel aus altem Holz. Wie hat das angefangen?',
        'نواه، تصنع أثاثاً من خشب قديم. كيف بدأ ذلك؟',
      ),
      DialogueLine(
        'Noah Lindberg',
        'Ich hatte kein Geld für einen Tisch, also habe ich selbst einen gebaut. Er war furchtbar schief!',
        'لم يكن عندي مال لشراء طاولة، فصنعت واحدة بنفسي. كانت مائلة جداً!',
      ),
      DialogueLine('Reporterin', 'Aber du hast weitergemacht.', 'لكنك واصلت.'),
      DialogueLine(
        'Noah Lindberg',
        'Ja, jeden Abend nach der Arbeit. Damals war ich noch Verkäufer in einem Schuhgeschäft.',
        'نعم، كل مساء بعد العمل. في ذلك الوقت كنت بائعاً في محل أحذية.',
      ),
      DialogueLine('Reporterin', 'Und heute?', 'واليوم؟'),
      DialogueLine(
        'Noah Lindberg',
        'Seit einem Jahr lebe ich davon. Ich verdiene weniger als früher, aber ich bin viel glücklicher.',
        'منذ سنة أعيش من هذا العمل. أكسب أقل من السابق، لكنني أسعد بكثير.',
      ),
      DialogueLine(
        'Reporterin',
        'Woher bekommst du das Holz?',
        'من أين تحصل على الخشب؟',
      ),
      DialogueLine(
        'Noah Lindberg',
        'Aus alten Häusern. Viele Leute schenken es mir, weil sie es nicht mehr brauchen.',
        'من بيوت قديمة. كثير من الناس يهدونه إليّ لأنهم لم يعودوا يحتاجون إليه.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Noahs erster Tisch war perfekt.',
        correct: false,
        explanation: '[[Er war furchtbar schief!]] [[schief]] مائل.',
      ),
      ListeningQuestion.trueFalse(
        'Früher hat Noah Schuhe verkauft.',
        correct: true,
        explanation: '[[Damals war ich noch Verkäufer in einem Schuhgeschäft]]، أي بائع أحذية.',
      ),
      ListeningQuestion.trueFalse(
        'Heute verdient er mehr Geld.',
        correct: false,
        explanation: '[[Ich verdiene weniger als früher]]: [[weniger]] أقل.',
      ),
      ListeningQuestion.trueFalse(
        'Er ist jetzt glücklicher als früher.',
        correct: true,
        explanation:
            '[[ich bin viel glücklicher]]: [[viel]] مع المقارنة تعني «بكثير».',
      ),
      ListeningQuestion.trueFalse(
        'Er muss das Holz immer kaufen.',
        correct: false,
        explanation: '[[Viele Leute schenken es mir]]: يحصل عليه هدية.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-41',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Markt am neuen Ort',
    title: 'السوق في مكان جديد',
    lines: [
      DialogueLine(
        'Radio Stadtwelle',
        'Eine kurze Information für alle, die gern auf dem Markt einkaufen.',
        'معلومة قصيرة لكل من يحبّ التسوّق في السوق.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Der Wochenmarkt ist ab dieser Woche nicht mehr vor dem Rathaus, sondern auf dem Parkplatz hinter der Kirche.',
        'السوق الأسبوعي ابتداءً من هذا الأسبوع لم يعد أمام البلدية، بل في موقف السيارات خلف الكنيسة.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Der Grund ist eine große Baustelle, die bis zum Frühling dauert.',
        'السبب ورشة بناء كبيرة تدوم حتى الربيع.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Die Zeiten bleiben gleich: mittwochs und samstags von sieben bis dreizehn Uhr.',
        'الأوقات تبقى كما هي: يومي الأربعاء والسبت من السابعة إلى الواحدة.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Neu ist ein Stand mit Käse aus der Schweiz.',
        'والجديد كشك فيه جبن من سويسرا.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Am Samstag bekommen die ersten fünfzig Besucher eine Tasse Suppe.',
        'يوم السبت يحصل أول خمسين زائراً على فنجان حساء.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wo ist der Markt jetzt?',
        options: ['Hinter der Kirche.', 'Vor dem Rathaus.', 'Am Bahnhof.'],
        answer: 0,
        explanation: '[[nicht mehr vor dem Rathaus, sondern auf dem Parkplatz hinter der Kirche]]: الجديد بعد [[sondern]].',
      ),
      ListeningQuestion(
        'Warum ist der Markt nicht mehr am alten Ort?',
        options: [
          'Der Platz ist zu klein.',
          'Man baut dort.',
          'Es ist dort zu laut.',
        ],
        answer: 1,
        explanation: '[[Der Grund ist eine große Baustelle]]: [[die Baustelle]] ورشة بناء.',
      ),
      ListeningQuestion(
        'Wann ist der Markt?',
        options: ['Jeden Tag.', 'Nur am Samstag.', 'Zweimal pro Woche.'],
        answer: 2,
        explanation: '[[mittwochs und samstags]]: يومان في الأسبوع.',
      ),
      ListeningQuestion(
        'Was gibt es am Samstag für die ersten Besucher?',
        options: ['Käse.', 'Suppe.', 'Kaffee.'],
        answer: 1,
        explanation:
            '[[die ersten fünfzig Besucher eine Tasse Suppe]]، أي حساء.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-42',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Training für das Konzert',
    title: 'التدريب على الحفلة',
    lines: [
      DialogueLine(
        'Dirigentin',
        'So, liebe Leute, am Samstag ist unser Konzert! Hier ist der Plan für die Woche.',
        'حسناً أيها الأعزاء، يوم السبت حفلتنا! هذه خطة الأسبوع.',
      ),
      DialogueLine(
        'Sänger',
        'Üben wir am Montag wie immer?',
        'هل نتدرّب يوم الاثنين كالعادة؟',
      ),
      DialogueLine(
        'Dirigentin',
        'Ja, aber nur die Frauen. Die Männer üben am Dienstag.',
        'نعم، لكن النساء فقط. الرجال يتدرّبون يوم الثلاثاء.',
      ),
      DialogueLine(
        'Sänger',
        'Und wann singen wir alle zusammen?',
        'ومتى نغنّي كلنا معاً؟',
      ),
      DialogueLine(
        'Dirigentin',
        'Am Mittwoch, mit dem Klavier. Am Donnerstag holen wir die neuen Hemden ab. Probiert sie bitte gleich an!',
        'يوم الأربعاء مع البيانو. ويوم الخميس نستلم القمصان الجديدة. جرّبوها حالاً من فضلكم!',
      ),
      DialogueLine('Sänger', 'Und am Freitag?', 'والجمعة؟'),
      DialogueLine(
        'Dirigentin',
        'Am Freitag bitte nicht singen! Ihr sollt euch ausruhen und viel Tee trinken.',
        'يوم الجمعة لا تغنّوا من فضلكم! عليكم أن تستريحوا وتشربوا كثيراً من الشاي.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer übt am Dienstag?',
        options: ['Die Frauen.', 'Alle zusammen.', 'Die Männer.'],
        answer: 2,
        explanation: '[[Die Männer üben am Dienstag]]. النساء يوم الاثنين.',
      ),
      ListeningQuestion(
        'Was passiert am Mittwoch?',
        options: [
          'Alle singen zusammen.',
          'Alle bekommen Hemden.',
          'Alle haben frei.',
        ],
        answer: 0,
        explanation: 'سؤال المغنّي [[wann singen wir alle zusammen?]] وجوابها: [[Am Mittwoch]].',
      ),
      ListeningQuestion(
        'Was machen sie am Donnerstag?',
        options: [
          'Sie üben mit dem Klavier.',
          'Sie holen Kleidung ab.',
          'Sie trinken Tee.',
        ],
        answer: 1,
        explanation:
            '[[Am Donnerstag holen wir die neuen Hemden ab]]: القمصان ملابس.',
      ),
      ListeningQuestion(
        'Was sollen sie am Freitag nicht machen?',
        options: ['Schlafen.', 'Tee trinken.', 'Singen.'],
        answer: 2,
        explanation: '[[Am Freitag bitte nicht singen!]] عليهم أن يستريحوا.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-43',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Änderung beim Umzug',
    title: 'تغيير في نقل البيت',
    lines: [
      DialogueLine(
        'Umzugsfirma Pack',
        'Hallo Frau Sommer, hier ist die Umzugsfirma Pack.',
        'مرحباً سيدة زومر، هنا شركة النقل «باك».',
      ),
      DialogueLine(
        'Umzugsfirma Pack',
        'Unser großer Lastwagen ist leider in der Werkstatt.',
        'شاحنتنا الكبيرة مع الأسف في الورشة.',
      ),
      DialogueLine(
        'Umzugsfirma Pack',
        'Wir kommen deshalb morgen mit zwei kleinen Autos und eine Stunde später, also um neun.',
        'لذلك نأتي غداً بسيارتين صغيرتين وبعد ساعة من الموعد، أي في التاسعة.',
      ),
      DialogueLine(
        'Umzugsfirma Pack',
        'Der Preis bleibt natürlich gleich.',
        'الثمن يبقى كما هو طبعاً.',
      ),
      DialogueLine(
        'Umzugsfirma Pack',
        'Bitte schreiben Sie auf jeden Karton, in welches Zimmer er soll.',
        'اكتبي من فضلك على كل صندوق إلى أي غرفة يذهب.',
      ),
      DialogueLine(
        'Umzugsfirma Pack',
        'Und noch eine Bitte: Halten Sie vor dem Haus einen Parkplatz frei!',
        'وطلب آخر: اتركي موقفاً فارغاً أمام البيت!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welches Problem hat die Firma?',
        options: [
          'Ein Fahrer ist krank.',
          'Der Lastwagen ist kaputt.',
          'Es gibt keine Kartons.',
        ],
        answer: 1,
        explanation: '[[Unser großer Lastwagen ist leider in der Werkstatt]]: هناك تُصلَّح السيارات.',
      ),
      ListeningQuestion(
        'Wann kommt die Firma?',
        options: ['Um acht Uhr.', 'Um zehn Uhr.', 'Um neun Uhr.'],
        answer: 2,
        explanation:
            '[[eine Stunde später, also um neun]]: الموعد القديم كان الثامنة.',
      ),
      ListeningQuestion(
        'Wie viel kostet der Umzug jetzt?',
        options: [
          'Mehr als vorher.',
          'Weniger als vorher.',
          'So viel wie vorher.',
        ],
        answer: 2,
        explanation:
            '[[Der Preis bleibt natürlich gleich]]: [[gleich]] أي نفسه.',
      ),
      ListeningQuestion(
        'Was soll Frau Sommer auf die Kartons schreiben?',
        options: ['Das Zimmer.', 'Ihren Namen.', 'Die Adresse.'],
        answer: 0,
        explanation: '[[in welches Zimmer er soll]]: اسم الغرفة على كل صندوق.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-44',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Ein Geschenk für den Chef',
    title: 'هدية للمدير',
    lines: [
      DialogueLine(
        'Carlos',
        'Ute, Herr Baumann geht nächste Woche in Rente. Was schenken wir ihm?',
        'أوته، السيد باومان يتقاعد الأسبوع القادم. ماذا نهديه؟',
      ),
      DialogueLine('Ute', 'Einen guten Wein vielleicht?', 'نبيذاً جيداً ربما؟'),
      DialogueLine(
        'Carlos',
        'Er trinkt doch keinen Alkohol. Aber er angelt gern!',
        'لكنه لا يشرب الكحول. غير أنه يحبّ صيد السمك!',
      ),
      DialogueLine(
        'Ute',
        'Dann kaufen wir ihm einen bequemen Stuhl zum Angeln. Jeder gibt fünf Euro.',
        'إذن نشتري له كرسياً مريحاً لصيد السمك. كل واحد يدفع خمسة يورو.',
      ),
      DialogueLine(
        'Carlos',
        'Gute Idee! Ich sammle das Geld, und du kaufst den Stuhl?',
        'فكرة جيدة! أنا أجمع المال وأنتِ تشترين الكرسي؟',
      ),
      DialogueLine(
        'Ute',
        'Mache ich. Und wer hält die Rede?',
        'سأفعل. ومن يلقي الكلمة؟',
      ),
      DialogueLine(
        'Carlos',
        'Frau Wolf, sie kennt ihn am längsten.',
        'السيدة فولف، هي تعرفه منذ أطول مدّة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum bekommt Herr Baumann ein Geschenk?',
        options: [
          'Er hat Geburtstag.',
          'Er hört auf zu arbeiten.',
          'Er heiratet.',
        ],
        answer: 1,
        explanation: '[[in Rente]]: يتقاعد، أي يتوقّف عن العمل.',
      ),
      ListeningQuestion(
        'Warum schenken sie keinen Wein?',
        options: [
          'Wein ist zu teuer.',
          'Er hat schon viel Wein.',
          'Er trinkt keinen Alkohol.',
        ],
        answer: 2,
        explanation: '[[Er trinkt doch keinen Alkohol]]: كلمة [[doch]] تذكّر بشيء معروف.',
      ),
      ListeningQuestion(
        'Was macht Carlos?',
        options: [
          'Er sammelt das Geld.',
          'Er kauft den Stuhl.',
          'Er hält die Rede.',
        ],
        answer: 0,
        explanation: 'كارلوس يقول: [[Ich sammle das Geld]]. أوته تشتري الكرسي.',
      ),
      ListeningQuestion(
        'Warum hält Frau Wolf die Rede?',
        options: [
          'Sie ist die Chefin.',
          'Sie spricht sehr gut.',
          'Sie kennt ihn schon lange.',
        ],
        answer: 2,
        explanation:
            '[[sie kennt ihn am längsten]]: صيغة التفضيل من [[lange]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-45',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Der Uhrmacher',
    title: 'صانع الساعات',
    lines: [
      DialogueLine(
        'Reporterin',
        'Herr Zimmermann, heute schauen alle auf das Handy. Wer braucht noch einen Uhrmacher?',
        'سيد تسيمرمان، الكل ينظر اليوم إلى الهاتف. من ما زال يحتاج إلى صانع ساعات؟',
      ),
      DialogueLine(
        'Herr Zimmermann',
        'Mehr Leute, als Sie denken! Viele bringen mir die alte Uhr vom Großvater.',
        'أكثر مما تظنّين! كثيرون يحضرون إليّ ساعة جدّهم القديمة.',
      ),
      DialogueLine(
        'Reporterin',
        'Können Sie jede Uhr reparieren?',
        'هل تستطيع أن تصلّح كل ساعة؟',
      ),
      DialogueLine(
        'Herr Zimmermann',
        'Fast jede. Manchmal suche ich aber wochenlang nach einem kleinen Teil.',
        'كلّها تقريباً. لكنني أبحث أحياناً أسابيع عن قطعة صغيرة.',
      ),
      DialogueLine(
        'Reporterin',
        'Was war Ihre älteste Uhr?',
        'ما أقدم ساعة كانت عندك؟',
      ),
      DialogueLine(
        'Herr Zimmermann',
        'Eine Taschenuhr, zweihundert Jahre alt. Sie geht heute wieder perfekt.',
        'ساعة جيب عمرها مئتا سنة. وهي تعمل اليوم من جديد بلا أي خلل.',
      ),
      DialogueLine(
        'Reporterin',
        'Und wer übernimmt später Ihr Geschäft?',
        'ومن يأخذ محلك فيما بعد؟',
      ),
      DialogueLine(
        'Herr Zimmermann',
        'Meine Enkelin. Sie lernt schon bei mir, und ihre Augen sind viel besser als meine!',
        'حفيدتي. هي تتعلّم عندي الآن، وعيناها أفضل من عينيّ بكثير!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Zu Herrn Zimmermann kommen noch viele Leute.',
        correct: true,
        explanation: '[[Mehr Leute, als Sie denken!]] أي أن الزبائن كثيرون.',
      ),
      ListeningQuestion.trueFalse(
        'Er findet alle Teile sehr schnell.',
        correct: false,
        explanation: '[[Manchmal suche ich aber wochenlang]]: [[wochenlang]] أي أسابيع كاملة.',
      ),
      ListeningQuestion.trueFalse(
        'Die zweihundert Jahre alte Uhr funktioniert wieder.',
        correct: true,
        explanation:
            '[[Sie geht heute wieder perfekt]]: [[gehen]] مع الساعة تعني تعمل.',
      ),
      ListeningQuestion.trueFalse(
        'Seine Enkelin möchte den Beruf nicht lernen.',
        correct: false,
        explanation: '[[Sie lernt schon bei mir]]: بدأت تتعلّم المهنة.',
      ),
      ListeningQuestion.trueFalse(
        'Herr Zimmermann sieht nicht mehr so gut wie seine Enkelin.',
        correct: true,
        explanation: '[[ihre Augen sind viel besser als meine!]] المقارنة بـ [[besser als]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-46',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Straßenbahn ist frei',
    title: 'الترام مجاني',
    lines: [
      DialogueLine(
        'Radio Sonnenblick',
        'Gute Nachricht für alle ohne Auto!',
        'خبر جيد لكل من لا يملك سيارة!',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'An den vier Samstagen im Dezember fahren Straßenbahnen und Busse in unserer Stadt kostenlos.',
        'في أيام السبت الأربعة من ديسمبر الترام والحافلات في مدينتنا مجاناً.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'So möchte die Stadt zeigen, dass man zum Einkaufen kein Auto braucht.',
        'بذلك تريد المدينة أن تبيّن أن التسوّق لا يحتاج إلى سيارة.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Die Linie drei fährt an diesen Tagen sogar bis zwei Uhr nachts.',
        'والخط الثالث يسير في هذه الأيام حتى الثانية ليلاً.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Fahrräder darf man aber nicht mitnehmen, denn die Bahnen werden sicher voll.',
        'لكن لا يُسمح بأخذ الدراجات، لأن الترام سيكون مزدحماً بالتأكيد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wann ist die Fahrt kostenlos?',
        options: ['Im ganzen Dezember.', 'An vier Samstagen.', 'Jeden Abend.'],
        answer: 1,
        explanation: '[[An den vier Samstagen im Dezember]]: هذه الأيام فقط.',
      ),
      ListeningQuestion(
        'Was möchte die Stadt zeigen?',
        options: [
          'Man kann ohne Auto einkaufen.',
          'Autos sind zu teuer.',
          'Die Busse sind neu.',
        ],
        answer: 0,
        explanation:
            '[[dass man zum Einkaufen kein Auto braucht]]، أي بلا سيارة.',
      ),
      ListeningQuestion(
        'Was ist mit der Linie drei?',
        options: [
          'Sie fährt nicht.',
          'Sie fährt nur nachts.',
          'Sie fährt länger.',
        ],
        answer: 2,
        explanation: '[[sogar bis zwei Uhr nachts]]: مدّة أطول من العادة.',
      ),
      ListeningQuestion(
        'Was darf man nicht mitnehmen?',
        options: ['Hunde.', 'Fahrräder.', 'Große Taschen.'],
        answer: 1,
        explanation: '[[Fahrräder darf man aber nicht mitnehmen]]: [[nicht dürfen]] تعني ممنوع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-47',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Die Hochzeitsreise',
    title: 'رحلة العرس',
    lines: [
      DialogueLine(
        'Mutter',
        'Anna, schön, dass du anrufst! Erzähl, wie ist die Reise?',
        'آنا، جميل أنك تتصلين! احكي، كيف الرحلة؟',
      ),
      DialogueLine(
        'Anna',
        'Wunderbar, Mama! Am Montag sind wir erst spät im Hotel angekommen und haben nur noch geschlafen.',
        'رائعة يا ماما! يوم الاثنين وصلنا متأخّرين إلى الفندق ونمنا فقط.',
      ),
      DialogueLine(
        'Mutter',
        'Und wart ihr schon am Strand?',
        'وهل ذهبتما إلى الشاطئ؟',
      ),
      DialogueLine(
        'Anna',
        'Ja, am Dienstag, den ganzen Tag. Jonas hat jetzt einen roten Rücken! Deshalb waren wir am Mittwoch im Museum.',
        'نعم، يوم الثلاثاء طوال اليوم. ظهر يوناس أحمر الآن! لذلك كنا يوم الأربعاء في المتحف.',
      ),
      DialogueLine(
        'Mutter',
        'Der Arme! Und was habt ihr noch vor?',
        'المسكين! وماذا ستفعلان بعد؟',
      ),
      DialogueLine(
        'Anna',
        'Morgen, am Donnerstag, lernen wir tauchen. Und am Freitag fahren wir mit dem Boot zu einer kleinen Insel.',
        'غداً الخميس نتعلّم الغوص. ويوم الجمعة نذهب بالقارب إلى جزيرة صغيرة.',
      ),
      DialogueLine(
        'Mutter',
        'Passt auf euch auf! Und am Samstag seid ihr schon wieder da.',
        'انتبها لنفسيكما! ويوم السبت تعودان.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was haben sie am Montag gemacht?',
        options: [
          'Sie waren am Strand.',
          'Sie sind angekommen.',
          'Sie haben gefeiert.',
        ],
        answer: 1,
        explanation: '[[Am Montag sind wir erst spät im Hotel angekommen]]، أي يوم الوصول.',
      ),
      ListeningQuestion(
        'Warum waren sie am Mittwoch im Museum?',
        options: [
          'Es hat geregnet.',
          'Das Museum war kostenlos.',
          'Jonas hatte zu viel Sonne.',
        ],
        answer: 2,
        explanation: '[[Jonas hat jetzt einen roten Rücken!]] ثم [[Deshalb]]: بسبب الشمس.',
      ),
      ListeningQuestion(
        'Was machen sie am Donnerstag?',
        options: [
          'Sie lernen tauchen.',
          'Sie fahren zur Insel.',
          'Sie fahren nach Hause.',
        ],
        answer: 0,
        explanation:
            '[[am Donnerstag, lernen wir tauchen]]. الجزيرة يوم الجمعة.',
      ),
      ListeningQuestion(
        'Wann kommen sie zurück?',
        options: ['Am Freitag.', 'Am Sonntag.', 'Am Samstag.'],
        answer: 2,
        explanation: '[[am Samstag seid ihr schon wieder da]]: [[da sein]] هنا أي عدتما.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-48',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Die verlorene Katze',
    title: 'القطة الضائعة',
    lines: [
      DialogueLine(
        'Olga',
        'Hallo Frau Neumann, hier spricht Olga aus dem dritten Stock.',
        'مرحباً سيدة نويمان، أنا أولغا من الطابق الثالث.',
      ),
      DialogueLine(
        'Olga',
        'Unsere Katze Mimi ist seit gestern Abend verschwunden.',
        'قطتنا ميمي مختفية منذ مساء أمس.',
      ),
      DialogueLine(
        'Olga',
        'Wahrscheinlich ist sie durch das offene Fenster im Treppenhaus gesprungen.',
        'ربما قفزت من النافذة المفتوحة في الدرج.',
      ),
      DialogueLine(
        'Olga',
        'Könnten Sie bitte in Ihrem Garten und in der Garage nachsehen?',
        'هل تستطيعين من فضلك أن تنظري في حديقتك وفي المرآب؟',
      ),
      DialogueLine(
        'Olga',
        'Mimi hat Angst vor fremden Leuten, also bitte nicht anfassen, sondern gleich mich anrufen.',
        'ميمي تخاف من الغرباء، فلا تلمسيها من فضلك بل اتصلي بي حالاً.',
      ),
      DialogueLine(
        'Olga',
        'Meine Tochter weint den ganzen Tag. Vielen Dank!',
        'ابنتي تبكي طوال اليوم. شكراً جزيلاً!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Seit wann ist die Katze weg?',
        options: [
          'Seit gestern Abend.',
          'Seit heute Morgen.',
          'Seit drei Tagen.',
        ],
        answer: 0,
        explanation: '[[Unsere Katze Mimi ist seit gestern Abend verschwunden]]، أي منذ مساء أمس.',
      ),
      ListeningQuestion(
        'Wie ist Mimi nach draußen gekommen?',
        options: ['Durch die Tür.', 'Mit dem Aufzug.', 'Durch das Fenster.'],
        answer: 2,
        explanation: '[[durch das offene Fenster]]: [[durch]] عبر.',
      ),
      ListeningQuestion(
        'Wo soll Frau Neumann suchen?',
        options: ['Im Keller.', 'Im Garten.', 'Auf dem Dach.'],
        answer: 1,
        explanation:
            '[[in Ihrem Garten und in der Garage]]، أي الحديقة والمرآب.',
      ),
      ListeningQuestion(
        'Was soll sie machen, wenn sie Mimi sieht?',
        options: [
          'Ihr Futter geben.',
          'Sie nach oben bringen.',
          'Olga anrufen.',
        ],
        answer: 2,
        explanation: '[[bitte nicht anfassen, sondern gleich mich anrufen]]: المطلوب بعد [[sondern]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-49',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Die richtige Brille',
    title: 'النظارات المناسبة',
    lines: [
      DialogueLine(
        'Optikerin',
        'So, Herr Marek, der Test ist fertig. Sie brauchen eine Brille, aber nur zum Lesen.',
        'حسناً يا سيد ماريك، انتهى الفحص. تحتاج إلى نظارات، لكن للقراءة فقط.',
      ),
      DialogueLine(
        'Herr Marek',
        'Aha, dann war es also nicht das Licht in meinem Büro!',
        'آها، إذن لم يكن السبب الضوء في مكتبي!',
      ),
      DialogueLine(
        'Optikerin',
        'Nein. Welche gefällt Ihnen? Die runde hier ist sehr modern.',
        'لا. أيّها تعجبك؟ هذه المستديرة عصرية جداً.',
      ),
      DialogueLine(
        'Herr Marek',
        'Hm, damit sehe ich aus wie mein Großvater. Die eckige in Schwarz finde ich besser.',
        'هم، أبدو بها مثل جدّي. المربّعة السوداء أفضل في رأيي.',
      ),
      DialogueLine(
        'Optikerin',
        'Die steht Ihnen wirklich gut! Sie ist auch sehr leicht.',
        'تناسبك حقاً! وهي خفيفة جداً أيضاً.',
      ),
      DialogueLine(
        'Herr Marek',
        'Gut, die nehme ich. Kann ich sie gleich mitnehmen?',
        'حسناً، آخذها. هل أستطيع أن آخذها معي حالاً؟',
      ),
      DialogueLine(
        'Optikerin',
        'Leider nicht, die Gläser machen wir extra für Sie. Das dauert fünf Tage.',
        'مع الأسف لا، نصنع العدستين خصّيصاً لك. يستغرق ذلك خمسة أيام.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wann braucht Herr Marek die Brille?',
        options: ['Beim Lesen.', 'Beim Autofahren.', 'Den ganzen Tag.'],
        answer: 0,
        explanation: '[[aber nur zum Lesen]]: [[zum]] مع الفعل تدلّ على الغرض.',
      ),
      ListeningQuestion(
        'Welche Brille nimmt er?',
        options: ['Eine runde.', 'Eine schwarze.', 'Eine rote.'],
        answer: 1,
        explanation:
            '[[Die eckige in Schwarz finde ich besser]]، والمستديرة لا تعجبه.',
      ),
      ListeningQuestion(
        'Was sagt die Optikerin über die Brille?',
        options: ['Sie ist billig.', 'Sie ist groß.', 'Sie ist leicht.'],
        answer: 2,
        explanation: '[[Sie ist auch sehr leicht]]: [[leicht]] هنا خفيف الوزن.',
      ),
      ListeningQuestion(
        'Wann bekommt er die Brille?',
        options: ['Heute.', 'In fünf Tagen.', 'In fünf Wochen.'],
        answer: 1,
        explanation: '[[Das dauert fünf Tage]]: [[dauern]] يستغرق.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-50',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Zwei Brüder und ein Food-Truck',
    title: 'أخوان وشاحنة طعام',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Amir, du verkaufst mit deinem Bruder Essen aus einem alten Bus. Was gibt es bei euch?',
        'أمير، تبيع مع أخيك الطعام من حافلة قديمة. ماذا يوجد عندكما؟',
      ),
      DialogueLine(
        'Amir',
        'Persische Küche, nach den Rezepten von unserer Mutter. Am beliebtesten ist der Reis mit Kirschen.',
        'الطبخ الفارسي بوصفات أمّنا. والأكثر شعبية هو الأرز بالكرز.',
      ),
      DialogueLine('Moderatorin', 'Wer macht was?', 'من يفعل ماذا؟'),
      DialogueLine(
        'Amir',
        'Mein Bruder kocht. Ich rede gern, also verkaufe ich. Leider kann ich nur Eier kochen!',
        'أخي يطبخ. وأنا أحبّ الكلام، لذلك أبيع. مع الأسف لا أعرف إلا طبخ البيض!',
      ),
      DialogueLine(
        'Moderatorin',
        'Streitet ihr manchmal?',
        'هل تتشاجران أحياناً؟',
      ),
      DialogueLine(
        'Amir',
        'Klar, jeden Tag, aber nie länger als fünf Minuten.',
        'طبعاً، كل يوم، لكن ليس أكثر من خمس دقائق أبداً.',
      ),
      DialogueLine('Moderatorin', 'Wo findet man euch?', 'أين نجدكما؟'),
      DialogueLine(
        'Amir',
        'Mittags vor der Universität. Im Winter machen wir Pause, weil es im Bus zu kalt ist.',
        'ظهراً أمام الجامعة. وفي الشتاء نتوقّف لأن الجو بارد جداً في الحافلة.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Rezepte sind von ihrer Mutter.',
        correct: true,
        explanation:
            '[[nach den Rezepten von unserer Mutter]]: [[nach]] هنا تعني حسب.',
      ),
      ListeningQuestion.trueFalse(
        'Amir kocht sehr gut.',
        correct: false,
        explanation: '[[kann ich nur Eier kochen!]] أخوه هو الطبّاخ.',
      ),
      ListeningQuestion.trueFalse(
        'Die Brüder streiten nie.',
        correct: false,
        explanation: '[[jeden Tag, aber nie länger als fünf Minuten]]: القصير هو مدّة الشجار.',
      ),
      ListeningQuestion.trueFalse(
        'Mittags steht der Bus vor der Universität.',
        correct: true,
        explanation: '[[Mittags vor der Universität]]: جوابه على [[wo]].',
      ),
      ListeningQuestion.trueFalse(
        'Im Winter verkaufen sie besonders viel.',
        correct: false,
        explanation: '[[Im Winter machen wir Pause]]: لا يبيعان في الشتاء.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-51',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Warnung vor falschen Anrufen',
    title: 'تحذير من مكالمات كاذبة',
    lines: [
      DialogueLine(
        'Radio Stadtwelle',
        'Achtung, die Polizei warnt heute vor falschen Anrufen.',
        'انتبهوا، الشرطة تحذّر اليوم من مكالمات كاذبة.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Unbekannte Personen rufen vor allem ältere Leute an und sagen: Wir sind von Ihrer Bank.',
        'أشخاص مجهولون يتصلون خصوصاً بكبار السن ويقولون: نحن من البنك.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Dann fragen sie nach der Geheimzahl von der Karte.',
        'ثم يسألون عن الرقم السرّي للبطاقة.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Eine echte Bank macht das nie!',
        'البنك الحقيقي لا يفعل ذلك أبداً!',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Legen Sie in diesem Fall sofort auf, und rufen Sie die Nummer hundertzehn an.',
        'في هذه الحالة أغلقوا الخط فوراً واتصلوا بالرقم مئة وعشرة.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Sprechen Sie bitte auch mit Ihren Großeltern darüber.',
        'تحدّثوا في ذلك أيضاً مع أجدادكم من فضلكم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wen rufen die Personen meistens an?',
        options: ['Studenten.', 'Firmen.', 'Ältere Leute.'],
        answer: 2,
        explanation:
            '[[rufen vor allem ältere Leute an]]: [[vor allem]] خصوصاً.',
      ),
      ListeningQuestion(
        'Was wollen sie wissen?',
        options: ['Die Adresse.', 'Die Geheimzahl.', 'Das Alter.'],
        answer: 1,
        explanation: '[[fragen sie nach der Geheimzahl von der Karte]]: [[fragen nach]] يسأل عن.',
      ),
      ListeningQuestion(
        'Was soll man zuerst machen?',
        options: [
          'Das Gespräch beenden.',
          'Den Namen aufschreiben.',
          'Zur Bank gehen.',
        ],
        answer: 0,
        explanation:
            '[[Legen Sie in diesem Fall sofort auf]]: [[auflegen]] يغلق الخط.',
      ),
      ListeningQuestion(
        'Mit wem soll man darüber sprechen?',
        options: ['Mit der Bank.', 'Mit den Großeltern.', 'Mit dem Radio.'],
        answer: 1,
        explanation: '[[Sprechen Sie bitte auch mit Ihren Großeltern darüber]]: لأنهم المقصودون.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-52',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Mein neuer Stundenplan',
    title: 'جدول حصصي الجديد',
    lines: [
      DialogueLine(
        'Opa',
        'Na, Finn, wie ist dein neuer Stundenplan?',
        'حسناً يا فين، كيف جدول حصصك الجديد؟',
      ),
      DialogueLine(
        'Finn',
        'Geht so. Montags habe ich gleich zwei Stunden Mathe, ganz früh!',
        'لا بأس. يوم الاثنين عندي حصّتا رياضيات مباشرة، في الصباح الباكر!',
      ),
      DialogueLine(
        'Opa',
        'Oje. Und wann hast du dein Lieblingsfach?',
        'يا إلهي. ومتى مادتك المفضّلة؟',
      ),
      DialogueLine(
        'Finn',
        'Kunst ist am Dienstag. Da darf ich malen, was ich will. Mittwochs habe ich nur vier Stunden und bin schon um zwölf fertig.',
        'الفنّ يوم الثلاثاء. هناك أرسم ما أريد. ويوم الأربعاء عندي أربع حصص فقط وأنتهي في الثانية عشرة.',
      ),
      DialogueLine(
        'Opa',
        'Dann komm doch mittwochs zu mir zum Essen!',
        'إذن تعالَ إليّ يوم الأربعاء لتأكل!',
      ),
      DialogueLine(
        'Finn',
        'Au ja! Donnerstags ist es am schlimmsten, da habe ich bis vier Uhr Schule.',
        'نعم! يوم الخميس هو الأسوأ، عندي مدرسة حتى الرابعة.',
      ),
      DialogueLine('Opa', 'Und freitags?', 'والجمعة؟'),
      DialogueLine(
        'Finn',
        'Da gehen wir schwimmen, das ist super.',
        'حينها نذهب للسباحة، وهذا رائع.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welches Fach hat Finn am Montag?',
        options: ['Mathe.', 'Kunst.', 'Sport.'],
        answer: 0,
        explanation: '[[Montags habe ich gleich zwei Stunden Mathe]]: [[montags]] كل يوم اثنين.',
      ),
      ListeningQuestion(
        'Welches Fach mag er am liebsten?',
        options: ['Mathe.', 'Kunst.', 'Deutsch.'],
        answer: 1,
        explanation: 'الجدّ يسأل عن [[dein Lieblingsfach]]، فيجيب: [[Kunst ist am Dienstag]].',
      ),
      ListeningQuestion(
        'Was macht Finn mittwochs nach der Schule?',
        options: ['Er geht schwimmen.', 'Er malt.', 'Er isst bei Opa.'],
        answer: 2,
        explanation:
            '[[Dann komm doch mittwochs zu mir zum Essen!]] وفين يوافق.',
      ),
      ListeningQuestion(
        'An welchem Tag ist die Schule am längsten?',
        options: ['Am Montag.', 'Am Donnerstag.', 'Am Freitag.'],
        answer: 1,
        explanation: '[[da habe ich bis vier Uhr Schule]]: الكلام عن الخميس.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-53',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Der Sprachkurs beginnt',
    title: 'تبدأ دورة اللغة',
    lines: [
      DialogueLine(
        'Sprachschule Wortwelt',
        'Guten Tag, Herr Dang, hier ist die Sprachschule Wortwelt.',
        'طاب يومك يا سيد دانغ، هنا مدرسة اللغات «وورت فيلت».',
      ),
      DialogueLine(
        'Sprachschule Wortwelt',
        'Ihr Test war sehr gut, deshalb können Sie direkt in den B1-Kurs gehen.',
        'اختبارك كان جيداً جداً، لذلك تستطيع أن تدخل مباشرة دورة B1.',
      ),
      DialogueLine(
        'Sprachschule Wortwelt',
        'Er beginnt am ersten März und ist immer abends von achtzehn bis zwanzig Uhr.',
        'تبدأ في الأول من مارس، ودائماً مساءً من السادسة إلى الثامنة.',
      ),
      DialogueLine(
        'Sprachschule Wortwelt',
        'Das Kursbuch kaufen Sie bitte selbst. Hefte bekommen Sie von uns.',
        'كتاب الدورة تشتريه أنت من فضلك. أما الدفاتر فتأخذها منّا.',
      ),
      DialogueLine(
        'Sprachschule Wortwelt',
        'Der Unterricht ist im zweiten Stock, Raum zwölf.',
        'الدرس في الطابق الثاني، القاعة اثنتا عشرة.',
      ),
      DialogueLine(
        'Sprachschule Wortwelt',
        'Bezahlen können Sie in zwei Teilen: im März und im Mai.',
        'تستطيع أن تدفع على جزأين: في مارس وفي مايو.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum kann Herr Dang in den B1-Kurs gehen?',
        options: [
          'Er hat lange gewartet.',
          'Sein Test war gut.',
          'Der andere Kurs ist voll.',
        ],
        answer: 1,
        explanation:
            '[[Ihr Test war sehr gut, deshalb]] … السبب قبل [[deshalb]].',
      ),
      ListeningQuestion(
        'Wann ist der Kurs?',
        options: ['Am Vormittag.', 'Am Nachmittag.', 'Am Abend.'],
        answer: 2,
        explanation: '[[immer abends von achtzehn bis zwanzig Uhr]]، أي مساءً.',
      ),
      ListeningQuestion(
        'Was muss Herr Dang kaufen?',
        options: ['Das Kursbuch.', 'Hefte.', 'Ein Wörterbuch.'],
        answer: 0,
        explanation:
            '[[Das Kursbuch kaufen Sie bitte selbst]]. الدفاتر من المدرسة.',
      ),
      ListeningQuestion(
        'Wie kann er bezahlen?',
        options: ['Jede Woche.', 'In zwei Teilen.', 'Nur mit Karte.'],
        answer: 1,
        explanation: '[[in zwei Teilen: im März und im Mai]]، أي مرّتين.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-54',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Kaputte Waschmaschine',
    title: 'غسّالة معطّلة',
    lines: [
      DialogueLine(
        'Frau Haas',
        'Guten Tag, ich habe letzten Monat diese Waschmaschine gekauft, und jetzt läuft Wasser raus!',
        'طاب يومك، اشتريت الشهر الماضي هذه الغسّالة، والآن يخرج منها الماء!',
      ),
      DialogueLine(
        'Verkäufer',
        'Das ist ärgerlich. Haben Sie noch Garantie?',
        'هذا مزعج. هل ما زال عندك ضمان؟',
      ),
      DialogueLine(
        'Frau Haas',
        'Ja, zwei Jahre. Hier ist der Kassenbon.',
        'نعم، سنتان. هذا وصل الشراء.',
      ),
      DialogueLine(
        'Verkäufer',
        'Prima, dann ist die Reparatur kostenlos. Der Techniker kann am Freitagvormittag kommen.',
        'ممتاز، إذن التصليح مجاني. الفني يستطيع أن يأتي صباح الجمعة.',
      ),
      DialogueLine(
        'Frau Haas',
        'Da bin ich im Büro. Geht es auch nach siebzehn Uhr?',
        'حينها أكون في المكتب. هل يمكن بعد الخامسة مساءً؟',
      ),
      DialogueLine(
        'Verkäufer',
        'Am Donnerstag um halb sechs wäre noch etwas frei.',
        'يوم الخميس في الخامسة والنصف يوجد موعد فارغ.',
      ),
      DialogueLine(
        'Frau Haas',
        'Perfekt! Und wo wasche ich bis dahin?',
        'ممتاز! وأين أغسل حتى ذلك الوقت؟',
      ),
      DialogueLine(
        'Verkäufer',
        'Gleich um die Ecke ist ein Waschsalon.',
        'توجد مغسلة عامة قريبة جداً، خلف الزاوية.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist das Problem?',
        options: [
          'Die Maschine verliert Wasser.',
          'Die Maschine ist zu laut.',
          'Die Tür geht nicht auf.',
        ],
        answer: 0,
        explanation: '[[jetzt läuft Wasser raus!]] أي يتسرّب منها الماء.',
      ),
      ListeningQuestion(
        'Was kostet die Reparatur?',
        options: ['Die Hälfte.', 'Nichts.', 'Hundert Euro.'],
        answer: 1,
        explanation:
            '[[dann ist die Reparatur kostenlos]]، لأن الضمان ما زال سارياً.',
      ),
      ListeningQuestion(
        'Wann kommt der Techniker?',
        options: [
          'Am Freitagvormittag.',
          'Am Donnerstag um sechs.',
          'Am Donnerstag um halb sechs.',
        ],
        answer: 2,
        explanation:
            '[[Am Donnerstag um halb sechs]]: 17:30. صباح الجمعة لا يناسبها.',
      ),
      ListeningQuestion(
        'Wo kann Frau Haas bis dahin waschen?',
        options: [
          'Bei einer Nachbarin.',
          'Im Geschäft.',
          'In einem Waschsalon.',
        ],
        answer: 2,
        explanation: '[[Gleich um die Ecke ist ein Waschsalon]]: مغسلة عامة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-55',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Laufen mit neunundsiebzig',
    title: 'الجري في التاسعة والسبعين',
    lines: [
      DialogueLine(
        'Reporter',
        'Frau Engel, Sie sind neunundsiebzig und laufen nächste Woche einen Marathon!',
        'سيدة إنغل، عمرك تسع وسبعون سنة وتركضين الأسبوع القادم ماراثوناً!',
      ),
      DialogueLine(
        'Frau Engel',
        'Nur einen halben! Einundzwanzig Kilometer sind genug für mich.',
        'نصف ماراثون فقط! واحد وعشرون كيلومتراً تكفيني.',
      ),
      DialogueLine('Reporter', 'Seit wann laufen Sie?', 'منذ متى تركضين؟'),
      DialogueLine(
        'Frau Engel',
        'Ich habe erst mit sechzig angefangen. Mein Arzt hat gesagt, dass ich mich mehr bewegen soll.',
        'بدأت في الستين فقط. قال لي طبيبي إن عليّ أن أتحرّك أكثر.',
      ),
      DialogueLine('Reporter', 'Laufen Sie allein?', 'هل تركضين وحدك؟'),
      DialogueLine(
        'Frau Engel',
        'Nein, mit drei Freundinnen. Wir reden dabei so viel, dass wir den Weg gar nicht merken.',
        'لا، مع ثلاث صديقات. نتحدّث كثيراً فلا نشعر بالطريق.',
      ),
      DialogueLine(
        'Reporter',
        'Und was essen Sie vor dem Lauf?',
        'وماذا تأكلين قبل الركض؟',
      ),
      DialogueLine(
        'Frau Engel',
        'Nudeln! Und danach ein großes Stück Kuchen, das ist das Beste am ganzen Tag.',
        'المعكرونة! وبعده قطعة كعك كبيرة، وهذا أجمل ما في اليوم كلّه.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Frau Engel läuft einen ganzen Marathon.',
        correct: false,
        explanation: '[[Nur einen halben!]] نصف ماراثون.',
      ),
      ListeningQuestion.trueFalse(
        'Sie hat schon als Kind viel trainiert.',
        correct: false,
        explanation: '[[Ich habe erst mit sechzig angefangen]]: [[mit sechzig]] أي في سنّ الستين.',
      ),
      ListeningQuestion.trueFalse(
        'Der Arzt wollte, dass sie sich mehr bewegt.',
        correct: true,
        explanation: '[[dass ich mich mehr bewegen soll]]: [[sollen]] تنقل نصيحة الطبيب.',
      ),
      ListeningQuestion.trueFalse(
        'Sie läuft immer allein.',
        correct: false,
        explanation: '[[Nein, mit drei Freundinnen]]، أي مع صديقاتها.',
      ),
      ListeningQuestion.trueFalse(
        'Nach dem Lauf isst sie Kuchen.',
        correct: true,
        explanation: '[[danach ein großes Stück Kuchen]]. المعكرونة قبل الركض.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-56',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Gewinner des Fotowettbewerbs',
    title: 'الفائزة في مسابقة الصور',
    lines: [
      DialogueLine(
        'Radio Sonnenblick',
        'Vor einem Monat haben wir Sie um Ihr schönstes Sommerfoto gebeten.',
        'قبل شهر طلبنا منكم أجمل صورة صيفية.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Mehr als achthundert Bilder sind bei uns angekommen, vielen Dank!',
        'وصلت إلينا أكثر من ثمانمئة صورة، شكراً جزيلاً!',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Gewonnen hat Frida Maurer aus Kassel. Ihr Bild zeigt ein Kind, das mit einem Schaf Eis isst.',
        'فازت فريدا ماورر من كاسل. تُظهر صورتها طفلاً يأكل المثلّجات مع خروف.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Sie bekommt eine neue Kamera.',
        'وتحصل على آلة تصوير جديدة.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Die zwanzig besten Fotos hängen bis Ende Oktober im Rathaus, der Eintritt ist frei.',
        'أفضل عشرين صورة معلّقة في البلدية حتى نهاية أكتوبر، والدخول مجاني.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sollten die Hörer schicken?',
        options: ['Ein Rezept.', 'Ein Foto.', 'Ein Lied.'],
        answer: 1,
        explanation: '[[um Ihr schönstes Sommerfoto gebeten]]: [[bitten um]] يطلب شيئاً.',
      ),
      ListeningQuestion(
        'Was sieht man auf dem Bild?',
        options: [
          'Ein Kind und ein Tier.',
          'Ein Kind am Strand.',
          'Eine Familie.',
        ],
        answer: 0,
        explanation:
            '[[ein Kind, das mit einem Schaf Eis isst]]: [[das Schaf]] خروف.',
      ),
      ListeningQuestion(
        'Was bekommt Frida Maurer?',
        options: ['Geld.', 'Eine Reise.', 'Eine Kamera.'],
        answer: 2,
        explanation: '[[Sie bekommt eine neue Kamera]]، أي آلة تصوير.',
      ),
      ListeningQuestion(
        'Wo kann man die Fotos sehen?',
        options: ['Im Museum.', 'Im Internet.', 'Im Rathaus.'],
        answer: 2,
        explanation: '[[hängen bis Ende Oktober im Rathaus]]، والدخول مجاني.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-57',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Praktikum in der Tierarztpraxis',
    title: 'تدريب في عيادة بيطرية',
    lines: [
      DialogueLine(
        'Vater',
        'Und, Emma, wie war deine erste Woche in der Tierarztpraxis?',
        'إذن يا إيما، كيف كان أسبوعك الأول في العيادة البيطرية؟',
      ),
      DialogueLine(
        'Emma',
        'Total spannend! Am Montag habe ich nur das Telefon bedient und Termine notiert.',
        'مشوّق جداً! يوم الاثنين رددت على الهاتف فقط وسجّلت المواعيد.',
      ),
      DialogueLine('Vater', 'Und die Tiere?', 'والحيوانات؟'),
      DialogueLine(
        'Emma',
        'Am Dienstag durfte ich einen Hasen halten, der eine Spritze bekommen hat. Am Mittwoch sind wir aufs Land gefahren, zu einem kranken Pferd.',
        'يوم الثلاثاء سُمح لي أن أمسك أرنباً أخذ حقنة. ويوم الأربعاء ذهبنا إلى الريف، إلى حصان مريض.',
      ),
      DialogueLine('Vater', 'Hattest du keine Angst?', 'ألم تخافي؟'),
      DialogueLine(
        'Emma',
        'Doch, ein bisschen! Am Donnerstag war es ruhig, da habe ich die Käfige sauber gemacht.',
        'بلى، قليلاً! ويوم الخميس كان الجو هادئاً، فنظّفت الأقفاص.',
      ),
      DialogueLine('Vater', 'Und heute, am Freitag?', 'واليوم، الجمعة؟'),
      DialogueLine(
        'Emma',
        'Heute hat eine Katze fünf Babys bekommen! Ich möchte unbedingt Tierärztin werden.',
        'اليوم ولدت قطة خمسة صغار! أريد حتماً أن أصبح طبيبة بيطرية.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was hat Emma am Montag gemacht?',
        options: [
          'Sie hat telefoniert.',
          'Sie hat Käfige geputzt.',
          'Sie hat ein Tier gehalten.',
        ],
        answer: 0,
        explanation: '[[nur das Telefon bedient und Termine notiert]]، أي ردّت على الهاتف.',
      ),
      ListeningQuestion(
        'Welches Tier hat sie am Mittwoch gesehen?',
        options: ['Einen Hasen.', 'Eine Katze.', 'Ein Pferd.'],
        answer: 2,
        explanation: '[[aufs Land gefahren, zu einem kranken Pferd]]، أي حصان.',
      ),
      ListeningQuestion(
        'Wie war der Donnerstag?',
        options: ['Stressig.', 'Ruhig.', 'Traurig.'],
        answer: 1,
        explanation: '[[Am Donnerstag war es ruhig]]، أي هادئ.',
      ),
      ListeningQuestion(
        'Was ist am Freitag passiert?',
        options: [
          'Kleine Katzen sind geboren.',
          'Emma war krank.',
          'Ein Hund ist gekommen.',
        ],
        answer: 0,
        explanation:
            '[[hat eine Katze fünf Babys bekommen!]] [[Babys bekommen]] يلد.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-58',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Der Tisch im Restaurant',
    title: 'الطاولة في المطعم',
    lines: [
      DialogueLine(
        'Restaurant Zum Anker',
        'Guten Abend, Frau Jansen, hier ist das Restaurant Zum Anker.',
        'مساء الخير يا سيدة يانسن، هنا مطعم «تسوم أنكر».',
      ),
      DialogueLine(
        'Restaurant Zum Anker',
        'Sie haben für Samstag einen Tisch auf der Terrasse reserviert, für acht Personen.',
        'حجزت ليوم السبت طاولة على الشرفة لثمانية أشخاص.',
      ),
      DialogueLine(
        'Restaurant Zum Anker',
        'Leider soll es am Samstag regnen. Drinnen haben wir nur noch zwei Tische für je vier Personen.',
        'مع الأسف يُتوقّع أن تمطر يوم السبت. وفي الداخل لم يبقَ إلا طاولتان، كل واحدة لأربعة.',
      ),
      DialogueLine(
        'Restaurant Zum Anker',
        'Sie stehen aber direkt nebeneinander.',
        'لكنهما متجاورتان تماماً.',
      ),
      DialogueLine(
        'Restaurant Zum Anker',
        'Ist das in Ordnung für Sie? Wenn nicht, geht auch der Sonntag, da soll die Sonne scheinen.',
        'هل هذا مناسب لك؟ وإن لم يكن، فيوم الأحد ممكن أيضاً، ويُتوقّع أن تشرق الشمس.',
      ),
      DialogueLine(
        'Restaurant Zum Anker',
        'Bitte sagen Sie uns bis morgen Abend Bescheid.',
        'أخبرينا من فضلك حتى مساء الغد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Für wie viele Personen ist die Reservierung?',
        options: ['Für vier.', 'Für acht.', 'Für zwei.'],
        answer: 1,
        explanation: '[[für acht Personen]]. [[je vier Personen]] أي أربعة على كل طاولة.',
      ),
      ListeningQuestion(
        'Was ist das Problem?',
        options: [
          'Das Restaurant ist geschlossen.',
          'Der Koch ist krank.',
          'Das Wetter.',
        ],
        answer: 2,
        explanation:
            '[[Leider soll es am Samstag regnen]]: [[sollen]] هنا للتوقّعات.',
      ),
      ListeningQuestion(
        'Was schlägt das Restaurant für Samstag vor?',
        options: [
          'Zwei Tische drinnen.',
          'Einen Tisch auf der Terrasse.',
          'Einen großen Tisch drinnen.',
        ],
        answer: 0,
        explanation: '[[Drinnen haben wir nur noch zwei Tische]]: [[drinnen]] في الداخل.',
      ),
      ListeningQuestion(
        'Wann soll Frau Jansen antworten?',
        options: ['Heute.', 'Bis morgen Abend.', 'Am Sonntag.'],
        answer: 1,
        explanation: '[[bis morgen Abend Bescheid]]: [[Bescheid sagen]] يُخبر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-59',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Wer passt auf den Hund auf?',
    title: 'من يعتني بالكلب؟',
    lines: [
      DialogueLine(
        'Lukas',
        'Mina, wir fliegen am Freitag nach Griechenland, aber Bruno kann nicht mit.',
        'مينا، نسافر يوم الجمعة إلى اليونان، لكن برونو لا يستطيع أن يأتي.',
      ),
      DialogueLine(
        'Mina',
        'Der arme Hund! Und eure Eltern?',
        'الكلب المسكين! ووالداكم؟',
      ),
      DialogueLine(
        'Lukas',
        'Mein Vater bekommt von Hunden rote Augen. Könntest du ihn nehmen?',
        'أبي تحمرّ عيناه من الكلاب. هل تستطيعين أن تأخذيه؟',
      ),
      DialogueLine(
        'Mina',
        'Gern, ich arbeite sowieso zu Hause. Wie oft muss er raus?',
        'بكل سرور، أنا أعمل في البيت أصلاً. كم مرّة يجب أن يخرج؟',
      ),
      DialogueLine(
        'Lukas',
        'Dreimal am Tag. Und er frisst nur abends. Schokolade ist für ihn gefährlich!',
        'ثلاث مرّات في اليوم. ولا يأكل إلا مساءً. والشوكولاتة خطيرة عليه!',
      ),
      DialogueLine(
        'Mina',
        'Das weiß ich doch. Schläft er in seinem Korb?',
        'أعرف ذلك. هل ينام في سلّته؟',
      ),
      DialogueLine(
        'Lukas',
        'Ja, meistens. Ich bringe dir am Donnerstag alles vorbei. Du bekommst guten Käse aus Griechenland!',
        'نعم، في الأغلب. أحضر إليك كل شيء يوم الخميس. وستحصلين على جبن جيد من اليونان!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum kann der Vater den Hund nicht nehmen?',
        options: [
          'Er fliegt auch weg.',
          'Er muss arbeiten.',
          'Hunde machen ihn krank.',
        ],
        answer: 2,
        explanation:
            '[[Mein Vater bekommt von Hunden rote Augen]]: عنده حساسية.',
      ),
      ListeningQuestion(
        'Warum hat Mina Zeit für Bruno?',
        options: [
          'Sie hat Urlaub.',
          'Sie arbeitet zu Hause.',
          'Sie hat auch einen Hund.',
        ],
        answer: 1,
        explanation:
            '[[ich arbeite sowieso zu Hause]]: [[sowieso]] على أي حال.',
      ),
      ListeningQuestion(
        'Wann bekommt Bruno sein Futter?',
        options: ['Am Abend.', 'Dreimal am Tag.', 'Am Morgen.'],
        answer: 0,
        explanation: '[[er frisst nur abends]]. ثلاث مرّات هي عدد الخروج.',
      ),
      ListeningQuestion(
        'Wann bringt Lukas den Hund?',
        options: ['Am Freitag.', 'Am Samstag.', 'Am Donnerstag.'],
        answer: 2,
        explanation:
            '[[Ich bringe dir am Donnerstag alles vorbei]]، قبل السفر بيوم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-60',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Ein Kino im Dorf',
    title: 'سينما في القرية',
    lines: [
      DialogueLine(
        'Reporterin',
        'Herr Wagner, in Ihrem Dorf wohnen nur neunhundert Leute, aber es gibt ein Kino. Wie geht das?',
        'سيد فاغنر، في قريتك يسكن تسعمئة شخص فقط، لكن توجد سينما. كيف يمكن ذلك؟',
      ),
      DialogueLine(
        'Herr Wagner',
        'Wir sind ein Verein. Alle helfen ohne Geld, auch ich.',
        'نحن جمعية. الكل يساعد بلا مقابل، وأنا أيضاً.',
      ),
      DialogueLine(
        'Reporterin',
        'Wo zeigen Sie die Filme?',
        'أين تعرضون الأفلام؟',
      ),
      DialogueLine(
        'Herr Wagner',
        'In der alten Feuerwehr. Die Stühle haben wir von einer Schule bekommen.',
        'في مبنى الإطفاء القديم. والكراسي أخذناها من مدرسة.',
      ),
      DialogueLine(
        'Reporterin',
        'Und was kommt am besten an?',
        'وما الذي ينجح أكثر؟',
      ),
      DialogueLine(
        'Herr Wagner',
        'Lustige Filme, ganz klar. Traurige Filme wollen die Leute am Freitagabend nicht sehen.',
        'الأفلام المضحكة بلا شكّ. لا يريد الناس أن يشاهدوا أفلاماً حزينة مساء الجمعة.',
      ),
      DialogueLine(
        'Reporterin',
        'Was wünschen Sie sich noch?',
        'ماذا تتمنى بعد؟',
      ),
      DialogueLine(
        'Herr Wagner',
        'Eine Heizung! Im Januar sitzen alle mit Decken da.',
        'تدفئة! في يناير يجلس الجميع ببطانيات.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Herr Wagner verdient mit dem Kino viel Geld.',
        correct: false,
        explanation:
            '[[Alle helfen ohne Geld, auch ich]]: [[auch ich]] أي هو أيضاً.',
      ),
      ListeningQuestion.trueFalse(
        'Die Stühle kommen aus einer Schule.',
        correct: true,
        explanation:
            '[[Die Stühle haben wir von einer Schule bekommen]]، أي من مدرسة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Leute sehen am liebsten traurige Filme.',
        correct: false,
        explanation: '[[Lustige Filme, ganz klar]]: المضحكة هي المفضّلة.',
      ),
      ListeningQuestion.trueFalse(
        'Im Winter ist es im Kino kalt.',
        correct: true,
        explanation:
            '[[Im Januar sitzen alle mit Decken da]]، لأنه لا توجد تدفئة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-61',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Tipp gegen Müll',
    title: 'نصيحة ضدّ النفايات',
    lines: [
      DialogueLine(
        'Radio Stadtwelle',
        'Jetzt unser Tipp für den Alltag: das Reparaturcafé in der Bachstraße.',
        'والآن نصيحتنا للحياة اليومية: مقهى التصليح في شارع باخ.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Ihr Toaster ist kaputt? Werfen Sie ihn nicht weg!',
        'هل محمصة الخبز عندك معطّلة؟ لا ترمِها!',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Jeden zweiten Sonntag helfen dort Leute, die gern basteln. Sie reparieren mit Ihnen zusammen Lampen, Kleidung und Spielzeug.',
        'كل أحد ثانٍ يساعد هناك أشخاص يحبّون الأعمال اليدوية. يصلّحون معك المصابيح والملابس والألعاب.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Computer nehmen sie leider nicht an.',
        'أما الحواسيب فلا يقبلونها مع الأسف.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Die Hilfe ist kostenlos, aber viele bringen einen Kuchen mit.',
        'المساعدة مجانية، لكن كثيرين يحضرون معهم كعكة.',
      ),
      DialogueLine(
        'Radio Stadtwelle',
        'Kommen Sie früh, ab fünfzehn Uhr ist es immer sehr voll!',
        'تعالوا مبكّرين، فبعد الثالثة يزدحم المكان دائماً!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was kann man in dem Café machen?',
        options: [
          'Alte Sachen verkaufen.',
          'Kaputte Sachen reparieren.',
          'Neue Geräte kaufen.',
        ],
        answer: 1,
        explanation: '[[Sie reparieren mit Ihnen zusammen Lampen, Kleidung und Spielzeug]]، أي التصليح معاً.',
      ),
      ListeningQuestion(
        'Wann ist es offen?',
        options: [
          'Jeden Sonntag.',
          'Alle zwei Wochen.',
          'Jeden Tag ab 15 Uhr.',
        ],
        answer: 1,
        explanation: '[[Jeden zweiten Sonntag]]: مرّة كل أسبوعين.',
      ),
      ListeningQuestion(
        'Was darf man nicht bringen?',
        options: ['Computer.', 'Kleidung.', 'Lampen.'],
        answer: 0,
        explanation:
            '[[Computer nehmen sie leider nicht an]]: [[annehmen]] يقبل.',
      ),
      ListeningQuestion(
        'Was kostet die Hilfe?',
        options: ['Fünfzehn Euro.', 'Einen Kuchen.', 'Nichts.'],
        answer: 2,
        explanation: '[[Die Hilfe ist kostenlos]]. الكعكة ليست واجبة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-62',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Die Prüfungswoche',
    title: 'أسبوع الامتحانات',
    lines: [
      DialogueLine(
        'Leo',
        'Fatima, du siehst müde aus. Lernst du zu viel?',
        'فاطمة، تبدين متعبة. هل تدرسين كثيراً؟',
      ),
      DialogueLine(
        'Fatima',
        'Ich habe nächste Woche drei Prüfungen! Am Montag Biologie, das wird leicht.',
        'عندي ثلاثة امتحانات الأسبوع القادم! يوم الاثنين الأحياء، وسيكون سهلاً.',
      ),
      DialogueLine('Leo', 'Und dann?', 'وبعد ذلك؟'),
      DialogueLine(
        'Fatima',
        'Am Dienstag lerne ich mit Sofia in der Bibliothek. Am Mittwoch ist nämlich Chemie, und davor habe ich Angst.',
        'يوم الثلاثاء أدرس مع صوفيا في المكتبة. لأن الكيمياء يوم الأربعاء، وأنا أخاف منها.',
      ),
      DialogueLine(
        'Leo',
        'Du schaffst das! Was ist am Donnerstag?',
        'ستنجحين! ماذا يوم الخميس؟',
      ),
      DialogueLine(
        'Fatima',
        'Nichts, da schlafe ich bis mittags. Am Freitag ist die mündliche Prüfung in Englisch.',
        'لا شيء، أنام حتى الظهر. ويوم الجمعة الامتحان الشفوي في الإنجليزية.',
      ),
      DialogueLine(
        'Leo',
        'Und am Samstag feiern wir bei mir!',
        'ويوم السبت نحتفل عندي!',
      ),
      DialogueLine(
        'Fatima',
        'Abgemacht! Aber nur, wenn alles gut geht.',
        'اتفقنا! لكن فقط إذا سار كل شيء جيداً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie findet Fatima die Prüfung am Montag?',
        options: ['Leicht.', 'Schwer.', 'Langweilig.'],
        answer: 0,
        explanation: '[[Am Montag Biologie, das wird leicht]]، أي سهل.',
      ),
      ListeningQuestion(
        'Was macht sie am Dienstag?',
        options: [
          'Sie hat eine Prüfung.',
          'Sie lernt mit Sofia.',
          'Sie schläft lange.',
        ],
        answer: 1,
        explanation:
            '[[Am Dienstag lerne ich mit Sofia in der Bibliothek]]، أي تدرس.',
      ),
      ListeningQuestion(
        'Vor welchem Fach hat sie Angst?',
        options: ['Vor Biologie.', 'Vor Englisch.', 'Vor Chemie.'],
        answer: 2,
        explanation: '[[Am Mittwoch ist nämlich Chemie, und davor habe ich Angst]]: [[davor]] تعود إلى الكيمياء.',
      ),
      ListeningQuestion(
        'Was passiert am Freitag?',
        options: [
          'Sie feiern bei Leo.',
          'Fatima muss Englisch sprechen.',
          'Fatima schreibt einen Test.',
        ],
        answer: 1,
        explanation: '[[die mündliche Prüfung in Englisch]]: [[mündlich]] شفوي، أي بالكلام.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-63',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Fundbüro am Bahnhof',
    title: 'مكتب المفقودات في المحطة',
    lines: [
      DialogueLine(
        'Fundbüro',
        'Guten Tag, Herr Weiß, hier ist das Fundbüro am Bahnhof.',
        'طاب يومك يا سيد فايس، هنا مكتب المفقودات في المحطة.',
      ),
      DialogueLine(
        'Fundbüro',
        'Gestern hat uns jemand einen Rucksack gebracht. Darin lag ein Heft mit Ihrer Telefonnummer.',
        'أمس أحضر إلينا شخص حقيبة ظهر. وفيها دفتر عليه رقم هاتفك.',
      ),
      DialogueLine(
        'Fundbüro',
        'Es sind auch ein Laptop und eine Trinkflasche drin, aber leider kein Geldbeutel.',
        'وفيها أيضاً حاسوب محمول وزجاجة ماء، لكن مع الأسف لا محفظة.',
      ),
      DialogueLine(
        'Fundbüro',
        'Sie können alles bis Ende des Monats abholen, danach geht es an die Zentrale in Köln.',
        'تستطيع أن تستلم كل شيء حتى نهاية الشهر، وبعد ذلك يذهب إلى المركز في كولونيا.',
      ),
      DialogueLine(
        'Fundbüro',
        'Das kostet eine Gebühr von sieben Euro.',
        'ورسم ذلك سبعة يورو.',
      ),
      DialogueLine(
        'Fundbüro',
        'Bitte vergessen Sie Ihren Ausweis nicht!',
        'من فضلك لا تنسَ بطاقة هويتك!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie hat man Herrn Weiß gefunden?',
        options: [
          'Sein Ausweis war im Rucksack.',
          'Sein Name stand auf dem Laptop.',
          'Seine Nummer stand in einem Heft.',
        ],
        answer: 2,
        explanation: '[[Darin lag ein Heft mit Ihrer Telefonnummer]]: [[darin]] أي في الحقيبة.',
      ),
      ListeningQuestion(
        'Was ist nicht im Rucksack?',
        options: ['Der Laptop.', 'Der Geldbeutel.', 'Die Flasche.'],
        answer: 1,
        explanation:
            '[[aber leider kein Geldbeutel]]: [[der Geldbeutel]] المحفظة.',
      ),
      ListeningQuestion(
        'Wie lange bleibt der Rucksack am Bahnhof?',
        options: ['Bis Ende des Monats.', 'Sieben Tage.', 'Bis morgen.'],
        answer: 0,
        explanation:
            '[[bis Ende des Monats abholen]]. السبعة هي الرسم باليورو.',
      ),
      ListeningQuestion(
        'Was muss er mitbringen?',
        options: ['Das Heft.', 'Ein Foto.', 'Seinen Ausweis.'],
        answer: 2,
        explanation:
            '[[Bitte vergessen Sie Ihren Ausweis nicht!]] أي يحضر بطاقة هويته.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-64',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Fahrstunde im Regen',
    title: 'درس قيادة تحت المطر',
    lines: [
      DialogueLine(
        'Fahrlehrer',
        'So, Sina, heute fahren wir zum ersten Mal auf der Autobahn. Bist du nervös?',
        'حسناً يا سينا، اليوم نقود لأول مرّة على الطريق السريع. هل أنتِ متوتّرة؟',
      ),
      DialogueLine(
        'Sina',
        'Ja, sehr! Und jetzt regnet es auch noch.',
        'نعم، جداً! والآن تمطر أيضاً.',
      ),
      DialogueLine(
        'Fahrlehrer',
        'Kein Problem. Was machst du bei Regen?',
        'لا مشكلة. ماذا تفعلين عند المطر؟',
      ),
      DialogueLine(
        'Sina',
        'Langsamer fahren und das Licht anmachen.',
        'أقود ببطء أكثر وأشعل الضوء.',
      ),
      DialogueLine(
        'Fahrlehrer',
        'Sehr gut. Und halte mehr Abstand zu dem Auto vor dir.',
        'ممتاز. واتركي مسافة أكبر بينك وبين السيارة التي أمامك.',
      ),
      DialogueLine(
        'Sina',
        'Wann kann ich eigentlich die Prüfung machen?',
        'متى أستطيع أن أجري الامتحان في الحقيقة؟',
      ),
      DialogueLine(
        'Fahrlehrer',
        'Du brauchst noch vier Stunden. Ich denke, in drei Wochen bist du so weit.',
        'ما زلت تحتاجين إلى أربع حصص. أظنّ أنك ستكونين جاهزة بعد ثلاثة أسابيع.',
      ),
      DialogueLine(
        'Sina',
        'Super, dann kann ich im Sommer mit dem Auto in den Urlaub fahren!',
        'رائع، إذن أستطيع أن أسافر في الصيف بالسيارة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist heute neu für Sina?',
        options: [
          'Sie fährt allein.',
          'Sie fährt in der Nacht.',
          'Sie fährt auf der Autobahn.',
        ],
        answer: 2,
        explanation: '[[heute fahren wir zum ersten Mal auf der Autobahn]]: [[zum ersten Mal]] لأول مرّة.',
      ),
      ListeningQuestion(
        'Was soll man bei Regen machen?',
        options: [
          'Eine Pause machen.',
          'Langsamer fahren.',
          'Das Fenster öffnen.',
        ],
        answer: 1,
        explanation: '[[Langsamer fahren und das Licht anmachen]]: [[langsamer]] صيغة المقارنة من [[langsam]].',
      ),
      ListeningQuestion(
        'Wie viele Fahrstunden braucht sie noch?',
        options: ['Drei.', 'Fünf.', 'Vier.'],
        answer: 2,
        explanation:
            '[[Du brauchst noch vier Stunden]]. الثلاثة هي عدد الأسابيع.',
      ),
      ListeningQuestion(
        'Was möchte Sina im Sommer machen?',
        options: [
          'Mit dem Auto verreisen.',
          'Ein Auto kaufen.',
          'Als Fahrerin arbeiten.',
        ],
        answer: 0,
        explanation:
            '[[mit dem Auto in den Urlaub fahren!]] [[verreisen]] يسافر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-65',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Bibliothek der Dinge',
    title: 'مكتبة الأشياء',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Stein, in Ihrer Bibliothek gibt es keine Bücher. Was denn?',
        'سيدة شتاين، لا كتب في مكتبتك. ماذا إذن؟',
      ),
      DialogueLine(
        'Paula Stein',
        'Dinge, die man selten braucht: eine Bohrmaschine, ein Zelt oder eine große Pfanne.',
        'أشياء نادراً ما نحتاج إليها: مثقاب أو خيمة أو مقلاة كبيرة.',
      ),
      DialogueLine(
        'Moderator',
        'Und die kann man leihen?',
        'وهل يمكن استعارتها؟',
      ),
      DialogueLine(
        'Paula Stein',
        'Genau, für eine Woche. Man bezahlt nur drei Euro im Monat.',
        'بالضبط، لمدّة أسبوع. وندفع ثلاثة يورو فقط في الشهر.',
      ),
      DialogueLine(
        'Moderator',
        'Woher kommen die Sachen?',
        'من أين تأتي الأشياء؟',
      ),
      DialogueLine(
        'Paula Stein',
        'Die meisten schenken uns die Leute aus der Stadt. Neu kaufen wir fast nichts.',
        'معظمها يهديه إلينا سكّان المدينة. ولا نشتري جديداً تقريباً.',
      ),
      DialogueLine(
        'Moderator',
        'Und wenn etwas kaputtgeht?',
        'وإذا تعطّل شيء؟',
      ),
      DialogueLine(
        'Paula Stein',
        'Das passiert selten, die Leute passen gut auf. Dann reparieren wir es am Samstag zusammen.',
        'هذا نادر، فالناس ينتبهون جيداً. وحينها نصلّحه معاً يوم السبت.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'In der Bibliothek kann man Bücher leihen.',
        correct: false,
        explanation: '[[in Ihrer Bibliothek gibt es keine Bücher]]: توجد فيها أشياء أخرى.',
      ),
      ListeningQuestion.trueFalse(
        'Man darf die Dinge eine Woche behalten.',
        correct: true,
        explanation: '[[Genau, für eine Woche]]: مدّة الاستعارة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Leute bezahlen drei Euro pro Tag.',
        correct: false,
        explanation: '[[nur drei Euro im Monat]]: في الشهر لا في اليوم.',
      ),
      ListeningQuestion.trueFalse(
        'Viele Sachen sind Geschenke von den Leuten.',
        correct: true,
        explanation: '[[Die meisten schenken uns die Leute aus der Stadt]]: [[die meisten]] معظمها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-66',
    levelCode: 'A2',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Lange Nacht der Museen',
    title: 'ليلة المتاحف الطويلة',
    lines: [
      DialogueLine(
        'Radio Sonnenblick',
        'Haben Sie am Samstagabend schon etwas vor?',
        'هل عندكم شيء مساء السبت؟',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Bei der Langen Nacht der Museen sind dreißig Häuser bis ein Uhr offen.',
        'في ليلة المتاحف الطويلة تبقى ثلاثون داراً مفتوحة حتى الواحدة ليلاً.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Mit nur einer Karte für zwölf Euro können Sie alle besuchen. Studenten zahlen die Hälfte.',
        'ببطاقة واحدة باثني عشر يورو تستطيعون أن تزوروها كلّها. والطلاب يدفعون النصف.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Im Technikmuseum dürfen Kinder selbst einen Roboter bauen.',
        'وفي متحف التقنية يستطيع الأطفال أن يصنعوا روبوتاً بأنفسهم.',
      ),
      DialogueLine(
        'Radio Sonnenblick',
        'Kaufen Sie Ihre Karte am besten im Internet, denn an der Kasse muss man lange warten.',
        'الأفضل أن تشتروا البطاقة على الإنترنت، لأن الانتظار عند الصندوق طويل.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie lange sind die Museen offen?',
        options: [
          'Bis zwölf Uhr nachts.',
          'Bis ein Uhr nachts.',
          'Die ganze Nacht.',
        ],
        answer: 1,
        explanation:
            '[[sind dreißig Häuser bis ein Uhr offen]]. الاثنا عشر هي الثمن.',
      ),
      ListeningQuestion(
        'Wie viel zahlen Studenten?',
        options: ['Sechs Euro.', 'Zwölf Euro.', 'Nichts.'],
        answer: 0,
        explanation: '[[Studenten zahlen die Hälfte]]: نصف اثني عشر هو ستة.',
      ),
      ListeningQuestion(
        'Was können Kinder machen?',
        options: ['Einen Film sehen.', 'Bilder malen.', 'Einen Roboter bauen.'],
        answer: 2,
        explanation:
            '[[dürfen Kinder selbst einen Roboter bauen]]: [[selbst]] بأنفسهم.',
      ),
      ListeningQuestion(
        'Warum soll man die Karte im Internet kaufen?',
        options: [
          'Dort ist sie billiger.',
          'An der Kasse dauert es lange.',
          'Es gibt keine Kasse.',
        ],
        answer: 1,
        explanation:
            '[[denn an der Kasse muss man lange warten]]: [[denn]] تذكر السبب.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-67',
    levelCode: 'A2',
    kind: ListeningKind.week,
    plays: 1,
    titleGerman: 'Gesund durch die Woche',
    title: 'أسبوع صحّي',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Lang, Sie haben für uns einen gesunden Plan für die Woche gemacht. Was essen wir am Montag?',
        'سيد لانغ، أعددت لنا خطة صحّية للأسبوع. ماذا نأكل يوم الاثنين؟',
      ),
      DialogueLine(
        'Koch',
        'Etwas Leichtes nach dem Wochenende: einen großen Salat mit Ei.',
        'شيئاً خفيفاً بعد عطلة نهاية الأسبوع: سلطة كبيرة مع بيض.',
      ),
      DialogueLine('Moderatorin', 'Und am Dienstag?', 'والثلاثاء؟'),
      DialogueLine(
        'Koch',
        'Da gibt es Nudeln mit Gemüse. Kochen Sie gleich doppelt so viel, dann haben Sie am Mittwoch schon ein Mittagessen fürs Büro!',
        'معكرونة بالخضار. اطبخوا الضعف مباشرة، فيكون عندكم يوم الأربعاء غداء للمكتب!',
      ),
      DialogueLine(
        'Moderatorin',
        'Praktisch! Was kommt am Donnerstag auf den Tisch?',
        'عملي! ماذا نضع على الطاولة يوم الخميس؟',
      ),
      DialogueLine(
        'Koch',
        'Eine Linsensuppe, die ist billig und macht lange satt. Am Freitag dann Fisch mit Kartoffeln.',
        'حساء عدس، فهو رخيص ويُشبع مدّة طويلة. ثم يوم الجمعة سمك مع بطاطا.',
      ),
      DialogueLine('Moderatorin', 'Und am Samstag?', 'والسبت؟'),
      DialogueLine(
        'Koch',
        'Da essen Sie, was Sie wollen. Auch Schokolade!',
        'حينها تأكلون ما تريدون. حتى الشوكولاتة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was gibt es am Montag?',
        options: ['Suppe.', 'Salat.', 'Nudeln.'],
        answer: 1,
        explanation: '[[einen großen Salat mit Ei]]: شيء خفيف بعد العطلة.',
      ),
      ListeningQuestion(
        'Was isst man am Mittwoch?',
        options: ['Die Nudeln vom Dienstag.', 'Einen neuen Salat.', 'Fisch.'],
        answer: 0,
        explanation: '[[Kochen Sie gleich doppelt so viel]]: يبقى طعام الثلاثاء للأربعاء.',
      ),
      ListeningQuestion(
        'Was sagt der Koch über die Linsensuppe?',
        options: [
          'Sie ist teuer.',
          'Sie kocht sehr schnell.',
          'Sie kostet wenig.',
        ],
        answer: 2,
        explanation: '[[die ist billig und macht lange satt]]: [[satt]] شبعان.',
      ),
      ListeningQuestion(
        'Was isst man am Samstag?',
        options: ['Nur Obst.', 'Nichts Süßes.', 'Alles, was man möchte.'],
        answer: 2,
        explanation: '[[Da essen Sie, was Sie wollen]]، أي أي شيء.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-68',
    levelCode: 'A2',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Theaterprobe verschoben',
    title: 'تأجيل تدريب المسرح',
    lines: [
      DialogueLine(
        'Benno',
        'Hi Selin, hier ist Benno von der Theatergruppe.',
        'مرحباً سيلين، أنا بينو من فرقة المسرح.',
      ),
      DialogueLine(
        'Benno',
        'Heute Abend können wir nicht proben, weil der Saal für eine Wahl gebraucht wird.',
        'لا نستطيع أن نتدرّب مساء اليوم لأن القاعة محجوزة لانتخابات.',
      ),
      DialogueLine(
        'Benno',
        'Wir treffen uns stattdessen morgen um halb acht bei mir in der Wohnung.',
        'بدلاً من ذلك نلتقي غداً في السابعة والنصف في شقتي.',
      ),
      DialogueLine(
        'Benno',
        'Kannst du deinen Text schon ohne Buch? Wenn nicht, ist das auch nicht schlimm.',
        'هل تحفظين نصّك بلا كتاب؟ وإن لم يكن، فلا بأس.',
      ),
      DialogueLine(
        'Benno',
        'Und bring bitte den roten Hut mit, den wir für die zweite Szene brauchen!',
        'وأحضري من فضلك القبعة الحمراء التي نحتاج إليها في المشهد الثاني!',
      ),
      DialogueLine(
        'Benno',
        'Die anderen wissen schon Bescheid.',
        'الآخرون يعرفون ذلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum gibt es heute keine Probe?',
        options: [
          'Benno ist krank.',
          'Der Saal ist nicht frei.',
          'Es fehlen Leute.',
        ],
        answer: 1,
        explanation: '[[weil der Saal für eine Wahl gebraucht wird]]، أي أن القاعة مشغولة.',
      ),
      ListeningQuestion(
        'Wo ist die Probe morgen?',
        options: ['Bei Benno.', 'Im Theater.', 'Bei Selin.'],
        answer: 0,
        explanation: '[[bei mir in der Wohnung]]: بينو يتكلّم، إذن في شقته.',
      ),
      ListeningQuestion(
        'Wann ist die Probe?',
        options: ['Um acht Uhr.', 'Um halb neun.', 'Um halb acht.'],
        answer: 2,
        explanation: '[[morgen um halb acht]]: 19:30، أي نصف ساعة قبل الثامنة.',
      ),
      ListeningQuestion(
        'Was soll Selin mitbringen?',
        options: ['Das Buch.', 'Einen Hut.', 'Etwas zu essen.'],
        answer: 1,
        explanation: '[[bring bitte den roten Hut mit]]: [[der Hut]] القبعة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-69',
    levelCode: 'A2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der erste Schnee',
    title: 'الثلج الأول',
    lines: [
      DialogueLine(
        'Zainab',
        'Guten Morgen, Herr Fuchs! So viel Schnee habe ich noch nie gesehen!',
        'صباح الخير يا سيد فوكس! لم أرَ في حياتي ثلجاً بهذه الكثرة!',
      ),
      DialogueLine(
        'Herr Fuchs',
        'Schön, oder? Aber leider muss heute jemand den Weg vor dem Haus frei machen.',
        'جميل، أليس كذلك؟ لكن مع الأسف يجب أن ينظّف أحد اليوم الطريق أمام البيت.',
      ),
      DialogueLine(
        'Zainab',
        'Ist das nicht Ihre Aufgabe?',
        'أليست هذه مهمّتك؟',
      ),
      DialogueLine(
        'Herr Fuchs',
        'Nein, jede Woche ist eine andere Wohnung dran. Diese Woche sind Sie es!',
        'لا، كل أسبوع دور شقة أخرى. وهذا الأسبوع دورك!',
      ),
      DialogueLine(
        'Zainab',
        'Oh! Bis wann muss das fertig sein?',
        'أوه! حتى متى يجب أن ينتهي ذلك؟',
      ),
      DialogueLine(
        'Herr Fuchs',
        'Bis sieben Uhr, dann gehen die Kinder zur Schule. Die Schaufel steht im Keller.',
        'حتى السابعة، حينها يذهب الأطفال إلى المدرسة. والمجرفة في القبو.',
      ),
      DialogueLine(
        'Zainab',
        'Gut, ich hole nur schnell meine Handschuhe.',
        'حسناً، أحضر قفّازيّ بسرعة فقط.',
      ),
      DialogueLine(
        'Herr Fuchs',
        'Und danach gibt es bei mir einen heißen Kakao!',
        'وبعد ذلك يوجد عندي كاكاو ساخن!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer muss diese Woche den Weg frei machen?',
        options: ['Herr Fuchs.', 'Die Kinder.', 'Zainab.'],
        answer: 2,
        explanation: '[[Diese Woche sind Sie es!]] يقولها السيد فوكس لزينب.',
      ),
      ListeningQuestion(
        'Warum muss der Weg bis sieben Uhr frei sein?',
        options: [
          'Die Post kommt.',
          'Die Kinder gehen zur Schule.',
          'Zainab muss arbeiten.',
        ],
        answer: 1,
        explanation: '[[Bis sieben Uhr, dann gehen die Kinder zur Schule]]، أي بسبب الأطفال.',
      ),
      ListeningQuestion(
        'Was holt Zainab zuerst?',
        options: ['Ihre Handschuhe.', 'Ihre Jacke.', 'Einen Kakao.'],
        answer: 0,
        explanation: '[[ich hole nur schnell meine Handschuhe]]: [[der Handschuh]] القفّاز.',
      ),
      ListeningQuestion(
        'Was gibt es nach der Arbeit?',
        options: ['Eine Suppe.', 'Einen Tee.', 'Ein heißes Getränk.'],
        answer: 2,
        explanation: '[[einen heißen Kakao!]] الكاكاو مشروب.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-a2-70',
    levelCode: 'A2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Musik im Krankenhaus',
    title: 'موسيقى في المستشفى',
    lines: [
      DialogueLine(
        'Reporterin',
        'Pepe, du bist Clown und besuchst Kinder im Krankenhaus. Was machst du dort?',
        'بيبي، أنت مهرّج وتزور الأطفال في المستشفى. ماذا تفعل هناك؟',
      ),
      DialogueLine(
        'Clown Pepe',
        'Ich spiele Gitarre, und wir singen zusammen. Manchmal singen sogar die Ärzte mit!',
        'أعزف على الغيتار ونغنّي معاً. وأحياناً يغنّي الأطباء معنا أيضاً!',
      ),
      DialogueLine(
        'Reporterin',
        'Muss man dafür etwas lernen?',
        'هل يجب أن يتعلّم المرء شيئاً لذلك؟',
      ),
      DialogueLine(
        'Clown Pepe',
        'Ja, ich habe zwei Jahre lang Kurse besucht. Ein kranker Mensch braucht andere Witze als ein gesunder.',
        'نعم، حضرت دورات مدّة سنتين. فالمريض يحتاج إلى نكت غير نكت السليم.',
      ),
      DialogueLine(
        'Reporterin',
        'Ist es nicht manchmal traurig?',
        'أليس الأمر حزيناً أحياناً؟',
      ),
      DialogueLine(
        'Clown Pepe',
        'Doch. Dann rede ich am Abend mit meiner Kollegin darüber. Wir gehen immer zu zweit.',
        'بلى. حينها أتحدّث مساءً مع زميلتي في ذلك. نحن نذهب دائماً اثنين.',
      ),
      DialogueLine(
        'Reporterin',
        'Und dein schönster Moment?',
        'وأجمل لحظة عندك؟',
      ),
      DialogueLine(
        'Clown Pepe',
        'Ein Mädchen hat drei Wochen nicht gesprochen. Und dann hat es über meine Schuhe gelacht!',
        'كانت هناك بنت لم تتكلّم ثلاثة أسابيع. ثم ضحكت من حذائي!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Ärzte finden die Musik zu laut.',
        correct: false,
        explanation: '[[Manchmal singen sogar die Ärzte mit!]] [[mitsingen]] يغنّي مع الآخرين.',
      ),
      ListeningQuestion.trueFalse(
        'Pepe hat für diese Arbeit Kurse gemacht.',
        correct: true,
        explanation: '[[ich habe zwei Jahre lang Kurse besucht]]: [[besuchen]] مع دورة تعني يحضر.',
      ),
      ListeningQuestion.trueFalse(
        'Er geht immer allein ins Krankenhaus.',
        correct: false,
        explanation: '[[Wir gehen immer zu zweit]]: مع زميلته.',
      ),
      ListeningQuestion.trueFalse(
        'Ein Mädchen hat über seine Schuhe gelacht.',
        correct: true,
        explanation: '[[dann hat es über meine Schuhe gelacht!]] [[lachen über]] يضحك من.',
      ),
    ],
  ),
];
