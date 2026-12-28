import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// مواضيع B1 متاع كل نهار (وحدة B1 برك): مع الـ12 الأوائل، موضوع لكل نهار
/// من الـ84 متاع المستوى (`docs/daily_content_plan.md`).
const b1DailyConversations = [
  ConversationTopic(
    id: 'conv-b1-job-change',
    titleGerman: 'Den Beruf wechseln',
    title: 'تغيير المهنة',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Miriam',
            'Stimmt es, dass du im Büro aufhören willst?',
            'هل صحيح أنك تريد أن تترك العمل في المكتب؟',
          ),
          DialogueLine(
            'Jonas',
            'Ja, ich überlege seit Monaten, ob ich Krankenpfleger werden soll.',
            'نعم، أفكّر منذ أشهر هل أصبح ممرّضاً.',
          ),
          DialogueLine(
            'Miriam',
            'Das ist ja etwas ganz anderes! Wie bist du darauf gekommen?',
            'هذا شيء مختلف تماماً! كيف خطرت لك الفكرة؟',
          ),
          DialogueLine(
            'Jonas',
            'Als mein Vater im Krankenhaus lag, habe ich gesehen, wie wichtig diese Arbeit ist.',
            'عندما كان أبي في المستشفى رأيت كم هذا العمل مهمّ.',
          ),
          DialogueLine(
            'Miriam',
            'Aber du würdest am Anfang viel weniger verdienen, oder?',
            'لكنك ستكسب في البداية أقل بكثير، أليس كذلك؟',
          ),
          DialogueLine(
            'Jonas',
            'Das stimmt. Trotzdem möchte ich etwas machen, das mir Sinn gibt.',
            'هذا صحيح. ومع ذلك أريد أن أفعل شيئاً له معنى عندي.',
          ),
          DialogueLine(
            'Miriam',
            'Dann solltest du zuerst ein Praktikum machen, bevor du kündigst.',
            'إذن عليك أن تقوم بتدريب أولاً قبل أن تستقيل.',
          ),
          DialogueLine(
            'Jonas',
            'Gute Idee. Ich nehme im Mai zwei Wochen Urlaub und probiere es aus.',
            'فكرة جيدة. آخذ في مايو إجازة أسبوعين وأجرّب.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich bin mit meiner jetzigen Arbeit nicht mehr zufrieden.',
            'لم أعد راضياً عن عملي الحالي.',
          ),
          Phrase(
            'Ich hätte gern mehr Kontakt mit Menschen.',
            'أودّ أن يكون لي تواصل أكثر مع الناس.',
          ),
          Phrase(
            'Obwohl ich gut verdiene, langweile ich mich.',
            'مع أنني أكسب جيداً فأنا أشعر بالملل.',
          ),
          Phrase(
            'Man braucht Mut, um neu anzufangen.',
            'نحتاج إلى شجاعة لنبدأ من جديد.',
          ),
          Phrase(
            'Die Ausbildung dauert insgesamt drei Jahre.',
            'يدوم التكوين ثلاث سنوات في المجموع.',
          ),
          Phrase(
            'Ich möchte vorher mit jemandem sprechen, der den Beruf kennt.',
            'أريد قبل ذلك أن أتحدّث مع شخص يعرف المهنة.',
          ),
          Phrase(
            'Meine Familie unterstützt mich bei dieser Entscheidung.',
            'عائلتي تدعمني في هذا القرار.',
          ),
          Phrase(
            'Ich will es später nicht bereuen.',
            'لا أريد أن أندم فيما بعد.',
          ),
          Phrase(
            'Es ist nie zu spät, etwas Neues zu lernen.',
            'لم يفت الأوان أبداً لتعلّم شيء جديد.',
          ),
          Phrase(
            'Finanziell wird das erste Jahr nicht einfach.',
            'لن تكون السنة الأولى سهلة من الناحية المالية.',
          ),
        ],
        questions: [
          Phrase(
            'Was gefällt Ihnen an Ihrer Arbeit und was nicht?',
            'ما الذي يعجبك في عملك وما الذي لا يعجبك؟',
          ),
          Phrase(
            'Würden Sie für einen besseren Beruf in eine andere Stadt ziehen?',
            'هل تنتقل إلى مدينة أخرى من أجل مهنة أفضل؟',
          ),
          Phrase(
            'Welchen Beruf wollten Sie als Kind lernen?',
            'أي مهنة كنت تريد أن تتعلّم وأنت طفل؟',
          ),
          Phrase(
            'Was ist Ihnen wichtiger: Geld oder Freude an der Arbeit?',
            'ما الأهمّ عندك: المال أم المتعة في العمل؟',
          ),
          Phrase(
            'Kennen Sie jemanden, der den Beruf gewechselt hat?',
            'هل تعرف شخصاً غيّر مهنته؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-home-office',
    titleGerman: 'Im Homeoffice',
    title: 'العمل من البيت',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Petra',
            'Amin, wir sehen dich kaum noch im Büro. Arbeitest du nur noch zu Hause?',
            'أمين، لم نعد نراك في المكتب تقريباً. هل تعمل في البيت فقط؟',
          ),
          DialogueLine(
            'Amin',
            'Drei Tage pro Woche. So spare ich jeden Tag zwei Stunden Fahrt.',
            'ثلاثة أيام في الأسبوع. هكذا أوفّر كل يوم ساعتين من الطريق.',
          ),
          DialogueLine(
            'Petra',
            'Ich könnte das nicht. Mir würden die Gespräche mit den Kollegen fehlen.',
            'أنا لا أستطيع ذلك. سأفتقد الحديث مع الزملاء.',
          ),
          DialogueLine(
            'Amin',
            'Mir fehlen sie auch manchmal. Dafür kann ich mich besser konzentrieren.',
            'أفتقده أحياناً أنا أيضاً. لكنني أستطيع أن أركّز أكثر.',
          ),
          DialogueLine(
            'Petra',
            'Und deine Kinder? Stören sie dich nicht?',
            'وأطفالك؟ ألا يزعجونك؟',
          ),
          DialogueLine(
            'Amin',
            'Vormittags sind sie in der Schule. Nachmittags mache ich die Tür zu.',
            'صباحاً يكونون في المدرسة. وبعد الظهر أغلق الباب.',
          ),
          DialogueLine(
            'Petra',
            'Machst du abends pünktlich Schluss? Das ist zu Hause bestimmt schwierig.',
            'هل تنهي العمل مساءً في الوقت؟ هذا صعب بالتأكيد في البيت.',
          ),
          DialogueLine(
            'Amin',
            'Stimmt, deshalb schalte ich um sechs den Computer aus und gehe spazieren.',
            'صحيح، لذلك أطفئ الحاسوب في السادسة وأخرج لأتمشّى.',
          ),
        ],
        phrases: [
          Phrase(
            'Zu Hause habe ich mehr Ruhe als im Großraumbüro.',
            'في البيت عندي هدوء أكثر من المكتب المشترك الكبير.',
          ),
          Phrase(
            'Wir treffen uns jeden Morgen kurz online.',
            'نلتقي كل صباح مدّة قصيرة على الإنترنت.',
          ),
          Phrase(
            'Ohne feste Zeiten arbeitet man leicht zu viel.',
            'بلا أوقات ثابتة يعمل المرء بسهولة أكثر من اللازم.',
          ),
          Phrase(
            'Mein Rücken tut weh, weil ich am Küchentisch sitze.',
            'يؤلمني ظهري لأنني أجلس إلى طاولة المطبخ.',
          ),
          Phrase(
            'Die Firma hat mir einen zweiten Bildschirm gegeben.',
            'أعطتني الشركة شاشة ثانية.',
          ),
          Phrase(
            'Nicht jeder Beruf lässt sich von zu Hause machen.',
            'لا يمكن القيام بكل مهنة من البيت.',
          ),
          Phrase(
            'Manche Fragen klärt man besser persönlich.',
            'بعض الأسئلة من الأفضل أن تُحلّ وجهاً لوجه.',
          ),
          Phrase(
            'Am liebsten wechsle ich zwischen Büro und Zuhause.',
            'أفضّل أن أتنقّل بين المكتب والبيت.',
          ),
          Phrase(
            'Man muss sich selbst gut organisieren können.',
            'يجب أن يستطيع المرء تنظيم نفسه جيداً.',
          ),
          Phrase(
            'Während der Mittagspause koche ich mir etwas Frisches.',
            'في استراحة الغداء أطبخ لنفسي شيئاً طازجاً.',
          ),
        ],
        questions: [
          Phrase(
            'Haben Sie schon einmal von zu Hause gearbeitet oder gelernt?',
            'هل عملت أو درست من البيت من قبل؟',
          ),
          Phrase(
            'Welche Vorteile und Nachteile sehen Sie dabei?',
            'ما الإيجابيات والسلبيات التي تراها في ذلك؟',
          ),
          Phrase('Wie sieht Ihr Arbeitsplatz aus?', 'كيف يبدو مكان عملك؟'),
          Phrase(
            'Was lenkt Sie zu Hause am meisten ab?',
            'ما الذي يشتّت انتباهك في البيت أكثر؟',
          ),
          Phrase(
            'Sollten alle Firmen Homeoffice erlauben?',
            'هل يجب أن تسمح كل الشركات بالعمل من البيت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-team-conflict',
    titleGerman: 'Streit im Team',
    title: 'خلاف في الفريق',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Chefin',
            'Herr Adler, ich habe gehört, dass es zwischen Ihnen und Herrn Brandt Ärger gibt.',
            'سيد أدلر، سمعت أن هناك مشكلة بينك وبين السيد برانت.',
          ),
          DialogueLine(
            'Herr Adler',
            'Leider ja. Er gibt mir wichtige Informationen immer erst im letzten Moment.',
            'مع الأسف نعم. يعطيني المعلومات المهمّة دائماً في آخر لحظة.',
          ),
          DialogueLine(
            'Chefin',
            'Haben Sie schon in Ruhe mit ihm darüber gesprochen?',
            'هل تحدّثت معه في ذلك بهدوء؟',
          ),
          DialogueLine(
            'Herr Adler',
            'Ich habe es versucht, aber er wurde sofort laut.',
            'حاولت، لكنه رفع صوته فوراً.',
          ),
          DialogueLine(
            'Chefin',
            'Das ist nicht in Ordnung. Wie wäre es mit einem Gespräch zu dritt?',
            'هذا غير مقبول. ما رأيك في حديث بيننا نحن الثلاثة؟',
          ),
          DialogueLine(
            'Herr Adler',
            'Damit wäre ich einverstanden. Ich möchte ja, dass wir wieder gut zusammenarbeiten.',
            'أوافق على ذلك. فأنا أريد أن نعود إلى التعاون الجيد.',
          ),
          DialogueLine(
            'Chefin',
            'Schön. Überlegen Sie sich bitte bis morgen, was genau sich ändern soll.',
            'جيد. فكّر من فضلك حتى الغد في ما يجب أن يتغيّر بالضبط.',
          ),
          DialogueLine(
            'Herr Adler',
            'Das mache ich. Danke, dass Sie sich darum kümmern.',
            'سأفعل. شكراً لأنك تهتمّين بالأمر.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich fühle mich nicht ernst genommen.',
            'أشعر أن لا أحد يأخذني بجدّية.',
          ),
          Phrase(
            'Vielleicht war das nur ein Missverständnis.',
            'ربما كان ذلك سوء فهم فقط.',
          ),
          Phrase('Lassen Sie mich bitte ausreden!', 'دعني أكمل كلامي من فضلك!'),
          Phrase('Ich kann Ihren Ärger gut verstehen.', 'أفهم غضبك جيداً.'),
          Phrase(
            'So kommen wir leider nicht weiter.',
            'هكذا لا نتقدّم مع الأسف.',
          ),
          Phrase(
            'Wir sollten klare Regeln vereinbaren.',
            'علينا أن نتّفق على قواعد واضحة.',
          ),
          Phrase('Jeder macht einmal einen Fehler.', 'كل واحد يخطئ أحياناً.'),
          Phrase(
            'Können wir einen Kompromiss finden?',
            'هل نستطيع أن نجد حلاً وسطاً؟',
          ),
          Phrase(
            'Bitte sprechen Sie in einem anderen Ton mit mir.',
            'تحدّث معي من فضلك بأسلوب آخر.',
          ),
          Phrase(
            'Ich bin froh, dass wir offen geredet haben.',
            'يسعدني أننا تحدّثنا بصراحة.',
          ),
        ],
        questions: [
          Phrase(
            'Wie reagieren Sie, wenn ein Kollege unfreundlich ist?',
            'كيف تتصرّف عندما يكون زميل غير لطيف؟',
          ),
          Phrase(
            'Worüber streiten Menschen bei der Arbeit am häufigsten?',
            'علامَ يتخاصم الناس في العمل أكثر؟',
          ),
          Phrase(
            'Sollte sich der Chef immer in einen Streit einmischen?',
            'هل يجب أن يتدخّل المدير دائماً في الخلاف؟',
          ),
          Phrase(
            'Was macht für Sie ein gutes Team aus?',
            'ما الذي يجعل الفريق جيداً في رأيك؟',
          ),
          Phrase(
            'Fällt es Ihnen leicht, Kritik zu akzeptieren?',
            'هل يسهل عليك أن تتقبّل النقد؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-pay-rise',
    titleGerman: 'Mehr Gehalt',
    title: 'راتب أعلى',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Frau Krüger',
            'Sie wollten mich sprechen, Leyla. Worum geht es?',
            'أردت أن تتحدّثي معي يا ليلى. ما الموضوع؟',
          ),
          DialogueLine(
            'Leyla',
            'Ich arbeite jetzt seit zwei Jahren hier und möchte über mein Gehalt sprechen.',
            'أعمل هنا منذ سنتين وأريد أن أتحدّث عن راتبي.',
          ),
          DialogueLine(
            'Frau Krüger',
            'Gut. Warum denken Sie, dass Sie mehr verdienen sollten?',
            'حسناً. لماذا تعتقدين أن عليك أن تكسبي أكثر؟',
          ),
          DialogueLine(
            'Leyla',
            'Seit dem Sommer betreue ich auch die Kunden in Österreich und bilde eine neue Kollegin aus.',
            'منذ الصيف أهتمّ أيضاً بالزبائن في النمسا وأدرّب زميلة جديدة.',
          ),
          DialogueLine(
            'Frau Krüger',
            'Das stimmt, und Sie machen das sehr gut. An welche Summe haben Sie gedacht?',
            'هذا صحيح، وأنت تقومين بذلك جيداً جداً. بأي مبلغ فكّرت؟',
          ),
          DialogueLine(
            'Leyla',
            'An zweihundert Euro mehr im Monat.',
            'بمئتي يورو أكثر في الشهر.',
          ),
          DialogueLine(
            'Frau Krüger',
            'Das kann ich nicht allein entscheiden. Ich könnte Ihnen aber hundertfünfzig Euro und eine Fortbildung anbieten.',
            'لا أستطيع أن أقرّر ذلك وحدي. لكن يمكنني أن أعرض عليك مئة وخمسين يورو ودورة تكوينية.',
          ),
          DialogueLine(
            'Leyla',
            'Das klingt fair. Bis wann bekomme ich eine Antwort?',
            'يبدو ذلك عادلاً. حتى متى أحصل على جواب؟',
          ),
        ],
        phrases: [
          Phrase(
            'Ich möchte gern einen Termin mit Ihnen vereinbaren.',
            'أودّ أن أحدّد موعداً معك.',
          ),
          Phrase(
            'Meine Aufgaben sind in letzter Zeit mehr geworden.',
            'زادت مهامّي في الفترة الأخيرة.',
          ),
          Phrase(
            'Ich habe das Projekt pünktlich abgeschlossen.',
            'أنهيت المشروع في الوقت المحدّد.',
          ),
          Phrase(
            'In anderen Firmen verdient man dafür mehr.',
            'في شركات أخرى يكسب المرء أكثر مقابل ذلك.',
          ),
          Phrase(
            'Ich übernehme gern noch mehr Verantwortung.',
            'يسعدني أن أتحمّل مسؤولية أكبر.',
          ),
          Phrase(
            'Im Moment hat die Firma leider wenig Geld.',
            'الشركة عندها الآن مال قليل مع الأسف.',
          ),
          Phrase(
            'Wären zusätzliche Urlaubstage eine Alternative für Sie?',
            'هل تكون أيام إجازة إضافية بديلاً مناسباً لك؟',
          ),
          Phrase(
            'Ich brauche ein paar Tage, um darüber nachzudenken.',
            'أحتاج إلى بضعة أيام لأفكّر في ذلك.',
          ),
          Phrase(
            'Vielen Dank für das offene Gespräch.',
            'شكراً جزيلاً على الحديث الصريح.',
          ),
          Phrase(
            'Können wir das schriftlich festhalten?',
            'هل يمكننا أن نثبّت ذلك كتابةً؟',
          ),
        ],
        questions: [
          Phrase(
            'Spricht man in Ihrer Heimat offen über das Gehalt?',
            'هل يتحدّث الناس في بلدك بصراحة عن الراتب؟',
          ),
          Phrase(
            'Wie würden Sie sich auf so ein Gespräch vorbereiten?',
            'كيف تستعدّ لحديث كهذا؟',
          ),
          Phrase(
            'Was ist Ihnen außer dem Geld bei einer Stelle wichtig?',
            'ما المهمّ عندك في الوظيفة غير المال؟',
          ),
          Phrase(
            'Welche Berufe sollten Ihrer Meinung nach besser bezahlt werden?',
            'أي مهن يجب في رأيك أن تكون رواتبها أفضل؟',
          ),
          Phrase(
            'Wären Sie mit mehr Freizeit statt mehr Geld zufrieden?',
            'هل ترضى بوقت فراغ أكثر بدل مال أكثر؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-office-farewell',
    titleGerman: 'Ein Abschied im Büro',
    title: 'وداع في المكتب',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Bernd',
            'Nadia, am Freitag ist Karins letzter Tag. Wir sollten etwas organisieren.',
            'نادية، يوم الجمعة آخر يوم لكارين. علينا أن ننظّم شيئاً.',
          ),
          DialogueLine(
            'Nadia',
            'Unbedingt! Sie war fünfzehn Jahre in der Firma.',
            'بالتأكيد! كانت في الشركة خمس عشرة سنة.',
          ),
          DialogueLine(
            'Bernd',
            'Wie wäre es mit einem kleinen Fest in der Kantine?',
            'ما رأيك في حفلة صغيرة في مطعم الشركة؟',
          ),
          DialogueLine(
            'Nadia',
            'Gern, aber nicht zu laut. Karin steht nicht gern im Mittelpunkt.',
            'نعم، لكن ليس بصخب كبير. كارين لا تحبّ أن تكون محور الاهتمام.',
          ),
          DialogueLine(
            'Bernd',
            'Dann machen wir es ruhig: Kaffee, Kuchen und eine kurze Rede.',
            'إذن نجعله هادئاً: قهوة وكعك وكلمة قصيرة.',
          ),
          DialogueLine(
            'Nadia',
            'Ich könnte ein Album mit Fotos der letzten Jahre machen.',
            'يمكنني أن أصنع ألبوماً فيه صور السنوات الأخيرة.',
          ),
          DialogueLine(
            'Bernd',
            'Super! Und jeder schreibt einen persönlichen Satz hinein.',
            'رائع! وكل واحد يكتب فيه جملة شخصية.',
          ),
          DialogueLine(
            'Nadia',
            'Ich lege es morgen in die Küche, damit sie es nicht sieht.',
            'أضعه غداً في المطبخ حتى لا تراه.',
          ),
        ],
        phrases: [
          Phrase('Wir werden dich sehr vermissen.', 'سنفتقدك كثيراً.'),
          Phrase(
            'Es hat Spaß gemacht, mit dir zu arbeiten.',
            'كان العمل معك ممتعاً.',
          ),
          Phrase(
            'Ich wünsche dir alles Gute für die Zukunft.',
            'أتمنى لك كل الخير في المستقبل.',
          ),
          Phrase('Lass uns in Kontakt bleiben!', 'لنبقَ على اتصال!'),
          Phrase(
            'Sie fängt bei einer anderen Firma an.',
            'ستبدأ عند شركة أخرى.',
          ),
          Phrase(
            'Wer sammelt das Geld für das Geschenk ein?',
            'من يجمع المال للهدية؟',
          ),
          Phrase(
            'Der Chef hält eine Rede, aber hoffentlich keine lange.',
            'المدير يلقي كلمة، ونرجو ألا تكون طويلة.',
          ),
          Phrase(
            'Niemand darf ihr etwas davon erzählen.',
            'لا يجوز لأحد أن يخبرها بذلك.',
          ),
          Phrase(
            'Wegen der Kollegen fällt mir der Abschied schwer.',
            'بسبب الزملاء يصعب عليّ الوداع.',
          ),
          Phrase(
            'Ihr Nachfolger beginnt schon am Montag.',
            'من يأخذ مكانها يبدأ يوم الاثنين.',
          ),
        ],
        questions: [
          Phrase(
            'Wie verabschiedet man Kollegen in Ihrer Heimat?',
            'كيف يودّع الناس زملاءهم في بلدك؟',
          ),
          Phrase(
            'Welches Geschenk würde Ihnen zum Abschied gefallen?',
            'أي هدية وداع تعجبك؟',
          ),
          Phrase(
            'Haben Sie noch Kontakt zu früheren Kollegen?',
            'هل ما زلت على اتصال بزملاء سابقين؟',
          ),
          Phrase(
            'Können Kollegen auch gute Freunde sein?',
            'هل يمكن أن يكون الزملاء أصدقاء جيدين أيضاً؟',
          ),
          Phrase(
            'Von wem mussten Sie sich schon einmal schwer verabschieden?',
            'ممَّن كان الوداع صعباً عليك ذات مرّة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-training-course',
    titleGerman: 'Eine Fortbildung',
    title: 'دورة تكوينية',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Beraterin',
            'Guten Tag! Was für eine Fortbildung suchen Sie?',
            'طاب يومك! أي نوع من الدورات تبحث عنه؟',
          ),
          DialogueLine(
            'Kemal',
            'Etwas mit Computern. In meinem Beruf wird das immer wichtiger.',
            'شيئاً في الحاسوب. في مهنتي يصبح ذلك أهمّ دائماً.',
          ),
          DialogueLine(
            'Beraterin',
            'Welche Vorkenntnisse haben Sie denn?',
            'ما المعارف التي عندك من قبل؟',
          ),
          DialogueLine(
            'Kemal',
            'Ich kann Briefe schreiben und Tabellen benutzen, aber keine eigenen erstellen.',
            'أستطيع أن أكتب رسائل وأستعمل جداول، لكن لا أستطيع أن أصمّمها.',
          ),
          DialogueLine(
            'Beraterin',
            'Dann passt unser Grundkurs. Er findet zwölfmal abends statt.',
            'إذن دورتنا الأساسية مناسبة. تُقام اثنتي عشرة مرّة مساءً.',
          ),
          DialogueLine(
            'Kemal',
            'Bekomme ich am Ende ein Zertifikat?',
            'هل أحصل في النهاية على شهادة؟',
          ),
          DialogueLine(
            'Beraterin',
            'Ja, wenn Sie an mindestens zehn Abenden teilgenommen haben.',
            'نعم، إذا شاركت في عشر أمسيات على الأقل.',
          ),
          DialogueLine(
            'Kemal',
            'Sehr gut. Ich frage meinen Chef, ob die Firma die Kosten übernimmt.',
            'ممتاز. سأسأل مديري هل تدفع الشركة التكاليف.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich möchte mich beruflich weiterentwickeln.',
            'أريد أن أتطوّر في مهنتي.',
          ),
          Phrase(
            'Der Kurs ist auch für Anfänger geeignet.',
            'الدورة مناسبة للمبتدئين أيضاً.',
          ),
          Phrase(
            'Gibt es den Kurs auch am Wochenende?',
            'هل توجد الدورة في عطلة نهاية الأسبوع أيضاً؟',
          ),
          Phrase(
            'Man kann in drei Raten bezahlen.',
            'يمكن الدفع على ثلاثة أقساط.',
          ),
          Phrase(
            'Es sind nur noch wenige Plätze frei.',
            'لم يبقَ إلا أماكن قليلة.',
          ),
          Phrase(
            'Mit diesem Abschluss habe ich bessere Chancen.',
            'بهذه الشهادة تكون فرصي أفضل.',
          ),
          Phrase(
            'Neben der Arbeit zu lernen ist anstrengend.',
            'الدراسة إلى جانب العمل متعبة.',
          ),
          Phrase(
            'Die Unterlagen bekommen Sie am ersten Abend.',
            'تحصل على الأوراق في الأمسية الأولى.',
          ),
          Phrase(
            'Bitte melden Sie sich bis Ende des Monats an.',
            'سجّل من فضلك حتى نهاية الشهر.',
          ),
          Phrase(
            'Ich habe schon lange keine Schule mehr besucht.',
            'لم أدخل مدرسة منذ زمن طويل.',
          ),
        ],
        questions: [
          Phrase(
            'Welchen Kurs würden Sie gern besuchen?',
            'أي دورة تودّ أن تحضر؟',
          ),
          Phrase(
            'Lernen Sie lieber allein oder in einer Gruppe?',
            'هل تفضّل أن تتعلّم وحدك أم في مجموعة؟',
          ),
          Phrase(
            'Was halten Sie von Kursen im Internet?',
            'ما رأيك في الدورات على الإنترنت؟',
          ),
          Phrase(
            'Wer sollte eine Fortbildung bezahlen: die Firma oder man selbst?',
            'من يجب أن يدفع ثمن الدورة: الشركة أم المرء نفسه؟',
          ),
          Phrase(
            'Was haben Sie zuletzt Neues gelernt?',
            'ما آخر شيء جديد تعلّمته؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-shift-work',
    titleGerman: 'Im Schichtdienst',
    title: 'العمل بالورديات',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Schwester',
            'Tarek, du siehst total erschöpft aus. Hattest du wieder Nachtschicht?',
            'طارق، تبدو مرهقاً تماماً. هل عملت الليل مرّة أخرى؟',
          ),
          DialogueLine(
            'Tarek',
            'Ja, die fünfte hintereinander. Tagsüber kann ich kaum schlafen.',
            'نعم، الخامسة على التوالي. وفي النهار لا أستطيع أن أنام تقريباً.',
          ),
          DialogueLine(
            'Schwester',
            'Warum machst du das eigentlich noch?',
            'لماذا ما زلت تفعل ذلك في الحقيقة؟',
          ),
          DialogueLine(
            'Tarek',
            'Weil ich nachts mehr verdiene und die Kollegen sehr nett sind.',
            'لأنني أكسب أكثر في الليل والزملاء لطفاء جداً.',
          ),
          DialogueLine(
            'Schwester',
            'Aber deine Gesundheit ist doch wichtiger als das Geld!',
            'لكن صحّتك أهمّ من المال!',
          ),
          DialogueLine(
            'Tarek',
            'Du hast recht. Ich könnte den Chef bitten, mich öfter früh einzuteilen.',
            'أنت على حقّ. يمكنني أن أطلب من المدير أن يضعني في الصباح أكثر.',
          ),
          DialogueLine(
            'Schwester',
            'Mach das! Und häng dunkle Vorhänge in dein Schlafzimmer.',
            'افعل ذلك! وعلّق ستائر داكنة في غرفة نومك.',
          ),
          DialogueLine(
            'Tarek',
            'Daran habe ich noch gar nicht gedacht. Danke, Schwesterherz!',
            'لم أفكّر في ذلك من قبل. شكراً يا أختي العزيزة!',
          ),
        ],
        phrases: [
          Phrase(
            'Diese Woche habe ich Frühschicht.',
            'هذا الأسبوع عندي وردية الصباح.',
          ),
          Phrase(
            'Wenn andere aufstehen, gehe ich ins Bett.',
            'عندما يستيقظ الآخرون أذهب أنا إلى الفراش.',
          ),
          Phrase(
            'Kannst du am Sonntag die Schicht mit mir tauschen?',
            'هل تستطيع أن تبدّل معي الوردية يوم الأحد؟',
          ),
          Phrase(
            'Der Dienstplan kommt immer sehr spät.',
            'جدول العمل يصل دائماً متأخّراً جداً.',
          ),
          Phrase(
            'Am Wochenende bekommt man einen Zuschlag.',
            'في عطلة نهاية الأسبوع نحصل على زيادة.',
          ),
          Phrase(
            'Meine Freunde sehe ich dadurch nur selten.',
            'لذلك لا أرى أصدقائي إلا نادراً.',
          ),
          Phrase(
            'Nachts ist es im Betrieb ruhiger.',
            'في الليل يكون المكان أهدأ في العمل.',
          ),
          Phrase(
            'Auch in der Nacht müssen Kranke betreut werden.',
            'يجب الاعتناء بالمرضى في الليل أيضاً.',
          ),
          Phrase(
            'Nach drei Nachtdiensten habe ich zwei Tage frei.',
            'بعد ثلاث ليالٍ من العمل عندي يومان إجازة.',
          ),
          Phrase(
            'Auf Dauer ist das nicht gesund.',
            'هذا غير صحّي على المدى الطويل.',
          ),
        ],
        questions: [
          Phrase(
            'Könnten Sie sich vorstellen, nachts zu arbeiten?',
            'هل تتخيّل أن تعمل في الليل؟',
          ),
          Phrase(
            'In welchen Berufen muss auch am Wochenende gearbeitet werden?',
            'في أي مهن يجب العمل في عطلة نهاية الأسبوع أيضاً؟',
          ),
          Phrase(
            'Zu welcher Tageszeit sind Sie am fittesten?',
            'في أي وقت من اليوم تكون في أحسن حال؟',
          ),
          Phrase(
            'Wie erholen Sie sich nach einem anstrengenden Tag?',
            'كيف ترتاح بعد يوم متعب؟',
          ),
          Phrase(
            'Sollten Geschäfte rund um die Uhr geöffnet sein?',
            'هل يجب أن تكون المحلات مفتوحة ليلاً ونهاراً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-trial-day',
    titleGerman: 'Der Probetag',
    title: 'يوم التجربة في العمل',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Meister',
            'Herzlich willkommen, Ilyas! Hast du gut hergefunden?',
            'أهلاً بك يا إلياس! هل وجدت المكان بسهولة؟',
          ),
          DialogueLine(
            'Ilyas',
            'Ja, danke. Ich war sogar eine halbe Stunde zu früh da.',
            'نعم، شكراً. بل وصلت قبل الوقت بنصف ساعة.',
          ),
          DialogueLine(
            'Meister',
            'Das gefällt mir. Hast du schon einmal mit Holz gearbeitet?',
            'هذا يعجبني. هل عملت بالخشب من قبل؟',
          ),
          DialogueLine(
            'Ilyas',
            'Zu Hause habe ich mit meinem Onkel Regale gebaut.',
            'في البيت صنعت رفوفاً مع عمّي.',
          ),
          DialogueLine(
            'Meister',
            'Sehr gut. An dieser Maschine darfst du aber nur arbeiten, wenn ich dabei bin.',
            'جيد جداً. لكن لا يُسمح لك أن تعمل على هذه الآلة إلا إذا كنت معك.',
          ),
          DialogueLine(
            'Ilyas',
            'Verstanden. Muss ich eine Schutzbrille tragen?',
            'مفهوم. هل يجب أن أضع نظارات واقية؟',
          ),
          DialogueLine(
            'Meister',
            'Immer! Und am Nachmittag baust du selbst eine kleine Kiste.',
            'دائماً! وبعد الظهر تصنع بنفسك صندوقاً صغيراً.',
          ),
          DialogueLine(
            'Ilyas',
            'Darauf freue ich mich. Ich hoffe, dass sie gerade wird!',
            'أنتظر ذلك بفرح. أرجو أن يكون مستقيماً!',
          ),
        ],
        phrases: [
          Phrase(
            'Zeigen Sie mir bitte noch einmal, wie das geht?',
            'هل تريني مرّة أخرى كيف يتمّ ذلك من فضلك؟',
          ),
          Phrase('Was soll ich als Nächstes tun?', 'ماذا أفعل بعد ذلك؟'),
          Phrase(
            'Ich bin handwerklich ziemlich geschickt.',
            'أنا ماهر إلى حدّ ما في الأعمال اليدوية.',
          ),
          Phrase(
            'Darf ich mir ein paar Notizen machen?',
            'هل يمكنني أن أسجّل بعض الملاحظات؟',
          ),
          Phrase(
            'Die Kollegen haben mich freundlich aufgenommen.',
            'استقبلني الزملاء بلطف.',
          ),
          Phrase(
            'Der Probetag wird leider nicht bezahlt.',
            'يوم التجربة بلا أجر مع الأسف.',
          ),
          Phrase(
            'Pünktlichkeit ist uns besonders wichtig.',
            'الالتزام بالوقت مهمّ جداً عندنا.',
          ),
          Phrase(
            'Am Ende des Tages sprechen wir darüber, wie es war.',
            'في آخر اليوم نتحدّث عن كيف كان.',
          ),
          Phrase(
            'Ich kann mir gut vorstellen, hier zu arbeiten.',
            'أتخيّل نفسي أعمل هنا بسهولة.',
          ),
          Phrase(
            'Wir melden uns nächste Woche bei dir.',
            'نتصل بك الأسبوع القادم.',
          ),
        ],
        questions: [
          Phrase(
            'Hatten Sie schon einmal einen Probetag?',
            'هل جرّبت يوم عمل تجريبياً من قبل؟',
          ),
          Phrase(
            'Worauf achten Sie am ersten Tag in einer neuen Firma?',
            'إلامَ تنتبه في اليوم الأول في شركة جديدة؟',
          ),
          Phrase(
            'Arbeiten Sie lieber mit den Händen oder mit dem Kopf?',
            'هل تفضّل العمل باليدين أم بالعقل؟',
          ),
          Phrase(
            'Welches Handwerk ist in Ihrer Heimat besonders bekannt?',
            'أي حرفة مشهورة جداً في بلدك؟',
          ),
          Phrase(
            'Warum gibt es heute so wenige junge Handwerker?',
            'لماذا يوجد اليوم عدد قليل من الحرفيين الشباب؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-recognise-diploma',
    titleGerman: 'Das ausländische Zeugnis',
    title: 'الشهادة الأجنبية',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Sachbearbeiter',
            'Guten Tag, Sie möchten Ihren Abschluss anerkennen lassen?',
            'طاب يومك، تريدين معادلة شهادتك؟',
          ),
          DialogueLine(
            'Hanan',
            'Ja. Ich bin Ingenieurin und habe in Tunis studiert.',
            'نعم. أنا مهندسة ودرست في تونس.',
          ),
          DialogueLine(
            'Sachbearbeiter',
            'Haben Sie Ihre Zeugnisse schon übersetzen lassen?',
            'هل ترجمت شهاداتك؟',
          ),
          DialogueLine(
            'Hanan',
            'Nur das Diplom, die Liste der Fächer noch nicht.',
            'الدبلوم فقط، أما قائمة المواد فلا.',
          ),
          DialogueLine(
            'Sachbearbeiter',
            'Die brauchen wir auch. Die Übersetzung muss offiziell sein.',
            'نحتاج إليها أيضاً. ويجب أن تكون الترجمة رسمية.',
          ),
          DialogueLine(
            'Hanan',
            'Und wie lange dauert es, bis ich eine Antwort bekomme?',
            'وكم يستغرق حتى أحصل على جواب؟',
          ),
          DialogueLine(
            'Sachbearbeiter',
            'Ungefähr drei Monate, sobald alle Unterlagen vollständig sind.',
            'ثلاثة أشهر تقريباً عندما تكتمل كل الأوراق.',
          ),
          DialogueLine(
            'Hanan',
            'Dann kümmere ich mich gleich morgen um die Übersetzung.',
            'إذن أهتمّ بالترجمة غداً مباشرة.',
          ),
        ],
        phrases: [
          Phrase(
            'Mein Studium hat fünf Jahre gedauert.',
            'دامت دراستي خمس سنوات.',
          ),
          Phrase(
            'Welche Dokumente muss ich einreichen?',
            'أي وثائق يجب أن أقدّم؟',
          ),
          Phrase(
            'Reicht eine Kopie oder brauchen Sie das Original?',
            'هل تكفي نسخة أم تحتاجون إلى الأصل؟',
          ),
          Phrase(
            'Mein Abschluss wurde nur teilweise anerkannt.',
            'تمّت معادلة شهادتي جزئياً فقط.',
          ),
          Phrase(
            'Mir fehlt noch ein Praktikum von sechs Monaten.',
            'ما زال ينقصني تدريب مدّته ستة أشهر.',
          ),
          Phrase(
            'Für manche Berufe braucht man ein Sprachzertifikat.',
            'تحتاج بعض المهن إلى شهادة لغة.',
          ),
          Phrase(
            'Die Gebühr kann von der Arbeitsagentur übernommen werden.',
            'يمكن أن يدفع مكتب العمل الرسوم.',
          ),
          Phrase(
            'Ich möchte nicht noch einmal von vorn anfangen.',
            'لا أريد أن أبدأ من الصفر مرّة أخرى.',
          ),
          Phrase('Der Bescheid kommt mit der Post.', 'يصل القرار بالبريد.'),
          Phrase(
            'In der Zwischenzeit können Sie sich schon bewerben.',
            'في هذه الأثناء تستطيعين أن تقدّمي طلبات عمل.',
          ),
        ],
        questions: [
          Phrase('Welchen Abschluss haben Sie?', 'أي شهادة عندك؟'),
          Phrase(
            'War es schwierig, Ihre Zeugnisse anerkennen zu lassen?',
            'هل كان من الصعب معادلة شهاداتك؟',
          ),
          Phrase(
            'Wie unterscheidet sich das Studium in Ihrer Heimat von dem in Deutschland?',
            'فيمَ تختلف الدراسة في بلدك عن الدراسة في ألمانيا؟',
          ),
          Phrase(
            'Was zählt für Arbeitgeber mehr: Zeugnisse oder Erfahrung?',
            'ما الأهمّ عند أصحاب العمل: الشهادات أم الخبرة؟',
          ),
          Phrase(
            'Bei welchem Amt mussten Sie zuletzt lange warten?',
            'في أي إدارة انتظرت طويلاً آخر مرّة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-leaving-flat',
    titleGerman: 'Die Wohnung kündigen',
    title: 'إنهاء عقد السكن',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Vermieterin',
            'Guten Tag, Herr Sabri. Sie wollen also ausziehen?',
            'طاب يومك يا سيد صبري. إذن تريد أن تنتقل؟',
          ),
          DialogueLine(
            'Herr Sabri',
            'Ja, ich habe in Leipzig eine neue Stelle gefunden.',
            'نعم، وجدت عملاً جديداً في لايبتسيغ.',
          ),
          DialogueLine(
            'Vermieterin',
            'Sie wissen, dass die Kündigungsfrist drei Monate beträgt?',
            'هل تعرف أن مدّة الإخطار ثلاثة أشهر؟',
          ),
          DialogueLine(
            'Herr Sabri',
            'Das weiß ich. Könnte ich früher raus, wenn ich einen Nachmieter finde?',
            'أعرف ذلك. هل يمكن أن أخرج قبل ذلك إذا وجدت مستأجراً مكاني؟',
          ),
          DialogueLine(
            'Vermieterin',
            'Grundsätzlich ja, aber ich möchte die Person vorher kennenlernen.',
            'من حيث المبدأ نعم، لكنني أريد أن أتعرّف على الشخص قبل ذلك.',
          ),
          DialogueLine(
            'Herr Sabri',
            'Natürlich. Muss ich die Wände streichen, bevor ich ausziehe?',
            'طبعاً. هل يجب أن أطلي الجدران قبل أن أخرج؟',
          ),
          DialogueLine(
            'Vermieterin',
            'Nur das Kinderzimmer, weil es grün ist. Der Rest ist in Ordnung.',
            'غرفة الأطفال فقط لأنها خضراء. الباقي جيد.',
          ),
          DialogueLine(
            'Herr Sabri',
            'Einverstanden. Dann schicke ich Ihnen die Kündigung per Einschreiben.',
            'موافق. إذن أرسل إليك إنهاء العقد برسالة مسجّلة.',
          ),
        ],
        phrases: [
          Phrase(
            'Hiermit kündige ich meinen Mietvertrag.',
            'بهذا أنهي عقد الإيجار.',
          ),
          Phrase(
            'Wann bekomme ich meine Kaution zurück?',
            'متى أستعيد مبلغ الضمان؟',
          ),
          Phrase(
            'Wir machen bei der Übergabe ein Protokoll.',
            'عند التسليم نكتب محضراً.',
          ),
          Phrase(
            'Den Kratzer im Boden gab es schon vorher.',
            'الخدش في الأرضية كان موجوداً من قبل.',
          ),
          Phrase(
            'Alle Schlüssel müssen zurückgegeben werden.',
            'يجب إعادة كل المفاتيح.',
          ),
          Phrase(
            'Die Einbauküche würde ich gern verkaufen.',
            'أودّ أن أبيع المطبخ المجهّز.',
          ),
          Phrase(
            'Der Vertrag endet am letzten Tag des Monats.',
            'ينتهي العقد في آخر يوم من الشهر.',
          ),
          Phrase(
            'Können morgen drei Interessenten vorbeikommen?',
            'هل يستطيع ثلاثة مهتمّين أن يأتوا غداً؟',
          ),
          Phrase(
            'Ich hinterlasse die Wohnung sauber und leer.',
            'أترك الشقة نظيفة وفارغة.',
          ),
          Phrase(
            'Bitte bestätigen Sie mir das schriftlich.',
            'أكّد لي ذلك كتابةً من فضلك.',
          ),
        ],
        questions: [
          Phrase(
            'Wie oft sind Sie in Ihrem Leben schon umgezogen?',
            'كم مرّة انتقلت في حياتك؟',
          ),
          Phrase(
            'Aus welchen Gründen würden Sie Ihre Wohnung aufgeben?',
            'لأي أسباب تترك شقتك؟',
          ),
          Phrase(
            'Was sollte in einem Mietvertrag stehen?',
            'ماذا يجب أن يُكتب في عقد الإيجار؟',
          ),
          Phrase(
            'Hatten Sie schon einmal Probleme mit einem Vermieter?',
            'هل واجهت مشاكل مع صاحب بيت من قبل؟',
          ),
          Phrase(
            'Mieten oder kaufen: Was ist in Ihrer Heimat üblich?',
            'الإيجار أم الشراء: ما المعتاد في بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-mould',
    titleGerman: 'Schimmel in der Wohnung',
    title: 'عفن في الشقة',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Hausverwaltung',
            'Hausverwaltung Seidel, guten Tag. Was kann ich für Sie tun?',
            'إدارة العمارات زايدل، طاب يومك. ماذا أستطيع أن أفعل لك؟',
          ),
          DialogueLine(
            'Rania',
            'In meinem Schlafzimmer ist die Wand hinter dem Schrank ganz schwarz.',
            'في غرفة نومي أصبح الجدار خلف الخزانة أسود تماماً.',
          ),
          DialogueLine(
            'Hausverwaltung',
            'Das klingt nach Schimmel. Seit wann haben Sie das bemerkt?',
            'يبدو ذلك عفناً. منذ متى لاحظته؟',
          ),
          DialogueLine(
            'Rania',
            'Seit zwei Wochen, und seitdem huste ich jede Nacht.',
            'منذ أسبوعين، ومنذ ذلك الوقت أسعل كل ليلة.',
          ),
          DialogueLine(
            'Hausverwaltung',
            'Lüften Sie regelmäßig? Oft liegt es daran.',
            'هل تهوّين الغرفة بانتظام؟ غالباً ما يكون هذا هو السبب.',
          ),
          DialogueLine(
            'Rania',
            'Dreimal am Tag! Ich glaube, dass Wasser durch die Wand kommt.',
            'ثلاث مرّات في اليوم! أظنّ أن الماء يأتي عبر الجدار.',
          ),
          DialogueLine(
            'Hausverwaltung',
            'Dann schicke ich morgen jemanden, der sich das ansieht.',
            'إذن أرسل غداً شخصاً ينظر في الأمر.',
          ),
          DialogueLine(
            'Rania',
            'Danke. Ich habe auch Fotos gemacht und schicke sie Ihnen sofort.',
            'شكراً. صوّرت ذلك أيضاً وأرسل الصور إليك حالاً.',
          ),
        ],
        phrases: [
          Phrase('Die Wand fühlt sich feucht an.', 'ملمس الجدار رطب.'),
          Phrase('Der Schaden wird jeden Tag größer.', 'الضرر يكبر كل يوم.'),
          Phrase(
            'Solange nichts repariert wird, zahle ich weniger Miete.',
            'ما دام لا شيء يُصلَّح أدفع إيجاراً أقل.',
          ),
          Phrase(
            'Rücken Sie den Schrank ein Stück von der Wand weg.',
            'أبعدي الخزانة قليلاً عن الجدار.',
          ),
          Phrase(
            'In dem Zimmer riecht es unangenehm.',
            'في الغرفة رائحة كريهة.',
          ),
          Phrase(
            'Wer bezahlt die beschädigten Möbel?',
            'من يدفع ثمن الأثاث المتضرّر؟',
          ),
          Phrase(
            'Im Winter sollte man auch das Schlafzimmer heizen.',
            'في الشتاء يجب تدفئة غرفة النوم أيضاً.',
          ),
          Phrase(
            'Mein Arzt sagt, dass das für die Kinder gefährlich ist.',
            'يقول طبيبي إن ذلك خطر على الأطفال.',
          ),
          Phrase(
            'Ich habe Ihnen schon zweimal geschrieben.',
            'كتبت لكم مرّتين.',
          ),
          Phrase(
            'Bitte kümmern Sie sich so schnell wie möglich darum.',
            'اهتمّوا بالأمر في أسرع وقت من فضلكم.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Probleme gab es schon in Ihrer Wohnung?',
            'أي مشاكل حدثت في شقتك من قبل؟',
          ),
          Phrase(
            'Wen rufen Sie an, wenn zu Hause etwas kaputtgeht?',
            'بمن تتصل عندما يتعطّل شيء في البيت؟',
          ),
          Phrase(
            'Wie oft lüften Sie im Winter?',
            'كم مرّة تهوّي البيت في الشتاء؟',
          ),
          Phrase(
            'Was tun Sie, wenn der Vermieter nicht reagiert?',
            'ماذا تفعل إذا لم يردّ صاحب البيت؟',
          ),
          Phrase(
            'Können Sie kleine Reparaturen selbst machen?',
            'هل تستطيع أن تقوم بتصليحات صغيرة بنفسك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-energy-costs',
    titleGerman: 'Hohe Nebenkosten',
    title: 'تكاليف السكن المرتفعة',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Nachbarin',
            'Omar, hast du die Abrechnung für die Heizung schon bekommen?',
            'عمر، هل وصلتك فاتورة التدفئة؟',
          ),
          DialogueLine(
            'Omar',
            'Ja, leider! Ich soll dreihundert Euro nachzahlen.',
            'نعم مع الأسف! عليّ أن أدفع ثلاثمئة يورو إضافية.',
          ),
          DialogueLine(
            'Nachbarin',
            'So viel? Hast du die Zahlen kontrolliert?',
            'كل هذا؟ هل تأكّدت من الأرقام؟',
          ),
          DialogueLine(
            'Omar',
            'Noch nicht. Ich verstehe diese lange Liste überhaupt nicht.',
            'ليس بعد. لا أفهم هذه القائمة الطويلة أبداً.',
          ),
          DialogueLine(
            'Nachbarin',
            'Zeig mal her! Hier steht, dass für fünf Personen gerechnet wurde.',
            'أرِني! مكتوب هنا أن الحساب كان لخمسة أشخاص.',
          ),
          DialogueLine(
            'Omar',
            'Aber wir sind doch nur zu dritt!',
            'لكننا ثلاثة فقط!',
          ),
          DialogueLine(
            'Nachbarin',
            'Dann ist die Rechnung falsch. Du kannst innerhalb eines Jahres Widerspruch einlegen.',
            'إذن الفاتورة خاطئة. تستطيع أن تعترض خلال سنة.',
          ),
          DialogueLine(
            'Omar',
            'Vielen Dank! Ohne dich hätte ich einfach bezahlt.',
            'شكراً جزيلاً! من دونك كنت سأدفع ببساطة.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Preise für Strom sind stark gestiegen.',
            'ارتفعت أسعار الكهرباء كثيراً.',
          ),
          Phrase(
            'Ich drehe die Heizung herunter, wenn ich weggehe.',
            'أخفض التدفئة عندما أخرج.',
          ),
          Phrase(
            'Alte Geräte verbrauchen besonders viel Strom.',
            'الأجهزة القديمة تستهلك كهرباء كثيرة جداً.',
          ),
          Phrase(
            'Ich vergleiche die Preise verschiedener Anbieter.',
            'أقارن أسعار شركات مختلفة.',
          ),
          Phrase(
            'Die Müllabfuhr ist in den Nebenkosten enthalten.',
            'جمع القمامة داخل في التكاليف الإضافية.',
          ),
          Phrase(
            'Bei der Verbraucherzentrale wird man gut beraten.',
            'في مركز حماية المستهلك يحصل المرء على نصائح جيدة.',
          ),
          Phrase(
            'Kann ich den Betrag in Raten zahlen?',
            'هل أستطيع أن أدفع المبلغ على أقساط؟',
          ),
          Phrase(
            'Wir haben weniger verbraucht als letztes Jahr.',
            'استهلكنا أقل من العام الماضي.',
          ),
          Phrase(
            'Unsere Fenster sind alt und nicht dicht.',
            'نوافذنا قديمة وتُدخل الهواء.',
          ),
          Phrase(
            'Die Vorauszahlung wird ab Januar erhöht.',
            'سيرتفع المبلغ الشهري المسبق ابتداءً من يناير.',
          ),
        ],
        questions: [
          Phrase(
            'Wie sparen Sie zu Hause Energie?',
            'كيف توفّر الطاقة في البيت؟',
          ),
          Phrase(
            'Welche Rechnung hat Sie zuletzt geärgert?',
            'أي فاتورة أزعجتك آخر مرّة؟',
          ),
          Phrase(
            'Verstehen Sie offizielle Briefe auf Deutsch gut?',
            'هل تفهم الرسائل الرسمية بالألمانية جيداً؟',
          ),
          Phrase(
            'Wie warm ist es im Winter in Ihrer Wohnung?',
            'كم تكون درجة الحرارة في شقتك في الشتاء؟',
          ),
          Phrase(
            'Wofür geben Sie im Monat am meisten Geld aus?',
            'علامَ تنفق أكثر مال في الشهر؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-shared-flat',
    titleGerman: 'Leben in der WG',
    title: 'الحياة في سكن مشترك',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Franzi',
            'Bilal, wir müssen über die Küche reden. So geht es nicht weiter.',
            'بلال، يجب أن نتحدّث عن المطبخ. لا يمكن أن يستمرّ الأمر هكذا.',
          ),
          DialogueLine(
            'Bilal',
            'Ich weiß, mein Geschirr stand drei Tage da. Es tut mir leid.',
            'أعرف، بقيت صحوني هناك ثلاثة أيام. أنا آسف.',
          ),
          DialogueLine(
            'Franzi',
            'Drei Tage? Es war eine ganze Woche!',
            'ثلاثة أيام؟ بل أسبوع كامل!',
          ),
          DialogueLine(
            'Bilal',
            'Ich hatte so viel für die Uni zu tun, dass ich es vergessen habe.',
            'كان عندي عمل كثير للجامعة حتى نسيت ذلك.',
          ),
          DialogueLine(
            'Franzi',
            'Das verstehe ich, aber ich will nicht immer für alle putzen.',
            'أفهم ذلك، لكنني لا أريد أن أنظّف دائماً للجميع.',
          ),
          DialogueLine(
            'Bilal',
            'Wie wäre es, wenn wir einen Putzplan machen?',
            'ما رأيك أن نضع خطة للتنظيف؟',
          ),
          DialogueLine(
            'Franzi',
            'Den hatten wir schon. Niemand hat sich daran gehalten.',
            'كانت عندنا خطة. لم يلتزم بها أحد.',
          ),
          DialogueLine(
            'Bilal',
            'Dann zahlt eben jeder fünf Euro, der seinen Dienst vergisst!',
            'إذن كل من ينسى دوره يدفع خمسة يورو!',
          ),
        ],
        phrases: [
          Phrase(
            'In einer WG muss man Rücksicht nehmen.',
            'في السكن المشترك يجب مراعاة الآخرين.',
          ),
          Phrase(
            'Wir teilen uns die Kosten für Lebensmittel.',
            'نتقاسم تكاليف المواد الغذائية.',
          ),
          Phrase(
            'Jeder hat sein eigenes Fach im Kühlschrank.',
            'لكل واحد رفّ خاصّ في الثلاجة.',
          ),
          Phrase(
            'Bitte klopf an, bevor du hereinkommst.',
            'اطرق الباب من فضلك قبل أن تدخل.',
          ),
          Phrase(
            'Morgens ist das Bad immer besetzt.',
            'الحمّام مشغول دائماً في الصباح.',
          ),
          Phrase(
            'Es ist schön, dass abends jemand da ist.',
            'جميل أن يكون أحد موجوداً في المساء.',
          ),
          Phrase(
            'Wer hat meinen Joghurt gegessen?',
            'من أكل الزبادي الذي كان لي؟',
          ),
          Phrase(
            'Wir suchen ab April eine neue Mitbewohnerin.',
            'نبحث عن شريكة سكن جديدة ابتداءً من أبريل.',
          ),
          Phrase(
            'Allein könnte ich mir so eine Wohnung nicht leisten.',
            'وحدي لا أستطيع أن أدفع ثمن شقة كهذه.',
          ),
          Phrase(
            'Probleme besprechen wir sofort am Küchentisch.',
            'نتحدّث عن المشاكل فوراً على طاولة المطبخ.',
          ),
        ],
        questions: [
          Phrase(
            'Haben Sie schon einmal mit Freunden zusammengewohnt?',
            'هل سكنت مع أصدقاء من قبل؟',
          ),
          Phrase(
            'Welche Regeln braucht eine WG unbedingt?',
            'أي قواعد يحتاج إليها السكن المشترك حتماً؟',
          ),
          Phrase(
            'Mit was für einem Menschen könnten Sie nicht zusammenwohnen?',
            'مع أي نوع من الناس لا تستطيع أن تسكن؟',
          ),
          Phrase(
            'Was würden Sie mit Ihren Mitbewohnern teilen und was nicht?',
            'ماذا تتقاسم مع شركاء السكن وماذا لا؟',
          ),
          Phrase(
            'Ist eine WG auch für ältere Leute eine gute Idee?',
            'هل السكن المشترك فكرة جيدة لكبار السن أيضاً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-house-rules',
    titleGerman: 'Die Hausordnung',
    title: 'نظام العمارة',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Hausmeister',
            'Entschuldigung, gehört Ihnen das Fahrrad im Treppenhaus?',
            'عفواً، هل الدراجة التي في الدرج لك؟',
          ),
          DialogueLine(
            'Farah',
            'Ja, das ist meins. Darf es dort nicht stehen?',
            'نعم، هي لي. هل لا يُسمح أن تكون هناك؟',
          ),
          DialogueLine(
            'Hausmeister',
            'Leider nein. Wenn es brennt, müssen alle schnell hinaus können.',
            'مع الأسف لا. إذا شبّ حريق يجب أن يستطيع الجميع الخروج بسرعة.',
          ),
          DialogueLine(
            'Farah',
            'Daran habe ich nicht gedacht. Wo kann ich es abstellen?',
            'لم أفكّر في ذلك. أين يمكنني أن أضعها؟',
          ),
          DialogueLine(
            'Hausmeister',
            'Im Hof gibt es einen Fahrradkeller. Den Schlüssel bekommen Sie von mir.',
            'في الفناء يوجد قبو للدراجات. أعطيك المفتاح أنا.',
          ),
          DialogueLine(
            'Farah',
            'Danke! Gibt es noch andere Regeln, die ich kennen sollte?',
            'شكراً! هل توجد قواعد أخرى يجب أن أعرفها؟',
          ),
          DialogueLine(
            'Hausmeister',
            'Zwischen dreizehn und fünfzehn Uhr soll es ruhig sein, und nach zweiundzwanzig Uhr auch.',
            'بين الواحدة والثالثة يجب أن يكون الهدوء، وبعد العاشرة مساءً أيضاً.',
          ),
          DialogueLine(
            'Farah',
            'Dann übe ich lieber vormittags Trompete.',
            'إذن من الأفضل أن أتدرّب على البوق صباحاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Hausordnung hängt neben dem Eingang.',
            'نظام العمارة معلّق بجانب المدخل.',
          ),
          Phrase(
            'Bitte schließen Sie abends die Haustür ab.',
            'أغلقي باب العمارة بالمفتاح مساءً من فضلك.',
          ),
          Phrase(
            'Grillen auf dem Balkon ist hier verboten.',
            'الشواء على الشرفة ممنوع هنا.',
          ),
          Phrase(
            'Wer ist diese Woche mit der Treppe dran?',
            'على من الدور في تنظيف الدرج هذا الأسبوع؟',
          ),
          Phrase(
            'Der Waschkeller ist sonntags geschlossen.',
            'غرفة الغسيل مغلقة أيام الأحد.',
          ),
          Phrase(
            'Schuhe dürfen nicht vor der Tür stehen.',
            'لا يُسمح بترك الأحذية أمام الباب.',
          ),
          Phrase(
            'Für Haustiere braucht man eine Erlaubnis.',
            'تحتاج الحيوانات المنزلية إلى إذن.',
          ),
          Phrase(
            'Ich habe das ehrlich nicht gewusst.',
            'بصراحة لم أكن أعرف ذلك.',
          ),
          Phrase(
            'Manche Regeln finde ich übertrieben.',
            'بعض القواعد مبالغ فيها في رأيي.',
          ),
          Phrase(
            'Wir sagen den Nachbarn vor einer Feier Bescheid.',
            'نُخبر الجيران قبل الاحتفال.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Regeln gelten in Ihrem Haus?',
            'أي قواعد سارية في عمارتك؟',
          ),
          Phrase(
            'Welche deutsche Regel hat Sie am meisten überrascht?',
            'أي قاعدة ألمانية فاجأتك أكثر؟',
          ),
          Phrase(
            'Was machen Sie, wenn sich ein Nachbar nicht an die Regeln hält?',
            'ماذا تفعل إذا لم يلتزم جار بالقواعد؟',
          ),
          Phrase(
            'Braucht ein Haus mit vielen Leuten feste Ruhezeiten?',
            'هل تحتاج عمارة فيها ناس كثيرون إلى أوقات هدوء ثابتة؟',
          ),
          Phrase(
            'Welche Regel würden Sie gern abschaffen?',
            'أي قاعدة تودّ أن تلغيها؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-craftsman-offer',
    titleGerman: 'Das Angebot vom Maler',
    title: 'عرض الدهّان',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Maler',
            'So, ich habe alles ausgemessen. Welche Räume sollen gestrichen werden?',
            'حسناً، قست كل شيء. أي غرف يجب أن تُطلى؟',
          ),
          DialogueLine(
            'Frau Nasser',
            'Das Wohnzimmer und der Flur. Die Decke ist auch nicht mehr weiß.',
            'غرفة الجلوس والممرّ. والسقف أيضاً لم يعد أبيض.',
          ),
          DialogueLine(
            'Maler',
            'Mit der Decke würde das neunhundert Euro kosten.',
            'مع السقف يكلّف ذلك تسعمئة يورو.',
          ),
          DialogueLine(
            'Frau Nasser',
            'Das ist mehr, als ich gedacht habe. Ist die Farbe schon dabei?',
            'هذا أكثر مما ظننت. هل الدهان داخل في الثمن؟',
          ),
          DialogueLine(
            'Maler',
            'Ja, Material und Arbeit. Wenn Sie die Möbel selbst wegräumen, wird es hundert Euro billiger.',
            'نعم، المواد والعمل. وإذا أبعدت الأثاث بنفسك يصبح أرخص بمئة يورو.',
          ),
          DialogueLine(
            'Frau Nasser',
            'Das schaffen wir. Wie lange brauchen Sie dafür?',
            'نستطيع ذلك. كم من الوقت تحتاج؟',
          ),
          DialogueLine(
            'Maler',
            'Zwei Tage. Ich könnte in der letzten Oktoberwoche anfangen.',
            'يومين. يمكنني أن أبدأ في الأسبوع الأخير من أكتوبر.',
          ),
          DialogueLine(
            'Frau Nasser',
            'Schicken Sie mir das Angebot bitte schriftlich? Dann entscheide ich mich bis Freitag.',
            'هل ترسل إليّ العرض كتابةً من فضلك؟ عندها أقرّر حتى الجمعة.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich hole noch ein zweites Angebot ein.',
            'سآخذ عرضاً ثانياً أيضاً.',
          ),
          Phrase(
            'Ist das ein fester Preis oder nur eine Schätzung?',
            'هل هذا ثمن ثابت أم تقدير فقط؟',
          ),
          Phrase(
            'Die Anfahrt wird extra berechnet.',
            'يُحسب ثمن التنقّل على حدة.',
          ),
          Phrase(
            'Die Farbe braucht einen Tag, bis sie trocken ist.',
            'يحتاج الدهان إلى يوم حتى يجفّ.',
          ),
          Phrase(
            'Decken Sie bitte den Boden gut ab.',
            'غطِّ الأرضية جيداً من فضلك.',
          ),
          Phrase('Ich hätte lieber ein helles Grau.', 'أفضّل رمادياً فاتحاً.'),
          Phrase(
            'Man sollte nie ohne Rechnung bezahlen.',
            'لا يجب الدفع أبداً بلا فاتورة.',
          ),
          Phrase(
            'Der Handwerker wurde mir von einer Freundin empfohlen.',
            'صديقة لي نصحتني بهذا الحرفي.',
          ),
          Phrase(
            'Mit dem Ergebnis bin ich sehr zufrieden.',
            'أنا راضية جداً عن النتيجة.',
          ),
          Phrase(
            'An dieser Stelle müssen Sie noch einmal drübergehen.',
            'يجب أن تعيد الطلاء في هذا المكان.',
          ),
        ],
        questions: [
          Phrase(
            'Was lassen Sie von Handwerkern machen und was machen Sie selbst?',
            'ماذا تترك للحرفيين وماذا تفعل بنفسك؟',
          ),
          Phrase(
            'Wie finden Sie einen guten Handwerker?',
            'كيف تجد حرفياً جيداً؟',
          ),
          Phrase(
            'Welche Farben gefallen Ihnen in einer Wohnung?',
            'أي ألوان تعجبك في الشقة؟',
          ),
          Phrase(
            'Haben Sie schon einmal eine Wohnung renoviert?',
            'هل جدّدت شقة من قبل؟',
          ),
          Phrase(
            'Was würden Sie an Ihrer Wohnung gern ändern?',
            'ماذا تودّ أن تغيّر في شقتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-insurance',
    titleGerman: 'Welche Versicherung?',
    title: 'أي تأمين؟',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Beraterin',
            'Sie sind neu in Deutschland und fragen sich, welche Versicherungen Sie brauchen?',
            'أنت جديد في ألمانيا وتسأل نفسك أي تأمين تحتاج إليه؟',
          ),
          DialogueLine(
            'Yassin',
            'Genau. Ein Kollege hat gesagt, dass eine Haftpflicht wichtig ist.',
            'بالضبط. قال لي زميل إن تأمين المسؤولية مهمّ.',
          ),
          DialogueLine(
            'Beraterin',
            'Da hat er recht. Sie zahlt, wenn Sie aus Versehen etwas kaputt machen.',
            'هو على حقّ. فهو يدفع إذا كسرت شيئاً من غير قصد.',
          ),
          DialogueLine(
            'Yassin',
            'Auch wenn mein Sohn mit dem Ball ein Fenster trifft?',
            'حتى إذا أصاب ابني نافذة بالكرة؟',
          ),
          DialogueLine(
            'Beraterin',
            'Ja, Kinder sind mitversichert, wenn Sie den Familientarif nehmen.',
            'نعم، الأطفال مؤمَّنون أيضاً إذا أخذت تعرفة العائلة.',
          ),
          DialogueLine(
            'Yassin',
            'Und was würde das im Jahr kosten?',
            'وكم يكلّف ذلك في السنة؟',
          ),
          DialogueLine(
            'Beraterin',
            'Etwa siebzig Euro. Lesen Sie den Vertrag bitte in Ruhe, bevor Sie unterschreiben.',
            'سبعين يورو تقريباً. اقرأ العقد بهدوء من فضلك قبل أن توقّع.',
          ),
          DialogueLine(
            'Yassin',
            'Das mache ich. Ich unterschreibe nie etwas, was ich nicht verstehe.',
            'سأفعل. لا أوقّع أبداً على شيء لا أفهمه.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Krankenversicherung ist in Deutschland Pflicht.',
            'التأمين الصحي إجباري في ألمانيا.',
          ),
          Phrase('Ich möchte einen Schaden melden.', 'أريد أن أبلّغ عن ضرر.'),
          Phrase(
            'Was genau ist in dem Vertrag versichert?',
            'ما الذي يشمله التأمين بالضبط في العقد؟',
          ),
          Phrase(
            'Der Beitrag wird monatlich abgebucht.',
            'يُسحب الاشتراك كل شهر.',
          ),
          Phrase(
            'Mein Fahrrad war leider nicht versichert.',
            'دراجتي مع الأسف لم تكن مؤمَّنة.',
          ),
          Phrase(
            'Man muss nicht jede Versicherung haben.',
            'ليس من الضروري أن يكون للمرء كل تأمين.',
          ),
          Phrase(
            'Der Vertrag verlängert sich automatisch um ein Jahr.',
            'يتجدّد العقد تلقائياً لمدّة سنة.',
          ),
          Phrase(
            'Im Notfall übernimmt sie auch die Kosten im Ausland.',
            'في الحالة الطارئة يدفع التكاليف في الخارج أيضاً.',
          ),
          Phrase(
            'Ich vergleiche lieber mehrere Angebote.',
            'أفضّل أن أقارن عدّة عروض.',
          ),
          Phrase(
            'Der Vertreter wollte mir sofort etwas verkaufen.',
            'أراد المندوب أن يبيعني شيئاً على الفور.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Versicherungen haben Sie und warum?',
            'أي تأمينات عندك ولماذا؟',
          ),
          Phrase(
            'Ist in Ihrer Heimat jeder krankenversichert?',
            'هل كل الناس في بلدك عندهم تأمين صحي؟',
          ),
          Phrase(
            'Haben Sie schon einmal aus Versehen etwas Teures kaputt gemacht?',
            'هل كسرت من غير قصد شيئاً غالياً ذات مرّة؟',
          ),
          Phrase(
            'Wen fragen Sie, wenn Sie einen Vertrag nicht verstehen?',
            'من تسأل إذا لم تفهم عقداً؟',
          ),
          Phrase(
            'Gibt es Ihrer Meinung nach zu viele Versicherungen?',
            'هل توجد في رأيك تأمينات أكثر من اللازم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-cancel-contract',
    titleGerman: 'Den Handyvertrag kündigen',
    title: 'إلغاء عقد الهاتف',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Kundenservice',
            'Guten Tag, Sie möchten Ihren Vertrag kündigen? Darf ich fragen, warum?',
            'طاب يومك، تريدين إلغاء عقدك؟ هل يمكنني أن أسأل لماذا؟',
          ),
          DialogueLine(
            'Lina',
            'Das Internet ist viel zu langsam, obwohl ich vierzig Euro bezahle.',
            'الإنترنت بطيء جداً مع أنني أدفع أربعين يورو.',
          ),
          DialogueLine(
            'Kundenservice',
            'Das tut mir leid. Ich könnte Ihnen einen schnelleren Tarif für dreißig Euro anbieten.',
            'آسف لذلك. يمكنني أن أعرض عليك تعرفة أسرع بثلاثين يورو.',
          ),
          DialogueLine(
            'Lina',
            'Warum haben Sie mir das nicht früher angeboten?',
            'لماذا لم تعرضوا عليّ ذلك من قبل؟',
          ),
          DialogueLine(
            'Kundenservice',
            'Das Angebot gibt es erst seit dieser Woche.',
            'العرض موجود منذ هذا الأسبوع فقط.',
          ),
          DialogueLine(
            'Lina',
            'Müsste ich mich dann wieder zwei Jahre binden?',
            'هل يجب عندها أن ألتزم سنتين من جديد؟',
          ),
          DialogueLine(
            'Kundenservice',
            'Leider ja. Dafür bekämen Sie aber auch ein neues Gerät.',
            'مع الأسف نعم. لكنك تحصلين مقابل ذلك على جهاز جديد.',
          ),
          DialogueLine(
            'Lina',
            'Nein, danke. Schicken Sie mir bitte einfach eine Bestätigung der Kündigung.',
            'لا، شكراً. أرسل إليّ من فضلك تأكيداً للإلغاء.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich hänge schon seit zwanzig Minuten in der Warteschleife.',
            'أنتظر على الخط منذ عشرين دقيقة.',
          ),
          Phrase(
            'Können Sie mich mit der richtigen Abteilung verbinden?',
            'هل تستطيع أن توصلني بالقسم المناسب؟',
          ),
          Phrase(
            'Zu welchem Datum kann ich kündigen?',
            'في أي تاريخ أستطيع أن ألغي العقد؟',
          ),
          Phrase(
            'Meine alte Nummer möchte ich behalten.',
            'أريد أن أحتفظ برقمي القديم.',
          ),
          Phrase(
            'Das steht nirgends in meinem Vertrag.',
            'هذا غير مكتوب في عقدي أبداً.',
          ),
          Phrase(
            'Sie haben mir zu viel berechnet.',
            'حسبتم عليّ أكثر من اللازم.',
          ),
          Phrase(
            'Ich habe die Kündigung rechtzeitig abgeschickt.',
            'أرسلت الإلغاء في الوقت المناسب.',
          ),
          Phrase(
            'Ein Vertrag ohne feste Laufzeit wäre mir lieber.',
            'أفضّل عقداً بلا مدّة ثابتة.',
          ),
          Phrase(
            'Am Telefon lasse ich mich nicht überreden.',
            'لا أسمح لأحد بأن يقنعني بالهاتف.',
          ),
          Phrase(
            'Könnten Sie das bitte noch einmal langsam erklären?',
            'هل تستطيع أن تشرح ذلك مرّة أخرى ببطء من فضلك؟',
          ),
        ],
        questions: [
          Phrase(
            'Welche Erfahrungen haben Sie mit Kundenservice am Telefon gemacht?',
            'ما تجاربك مع خدمة الزبائن على الهاتف؟',
          ),
          Phrase('Welche Verträge haben Sie im Moment?', 'أي عقود عندك الآن؟'),
          Phrase(
            'Haben Sie schon einmal vergessen, etwas rechtzeitig zu kündigen?',
            'هل نسيت ذات مرّة أن تلغي شيئاً في الوقت المناسب؟',
          ),
          Phrase(
            'Worauf achten Sie, bevor Sie einen Vertrag unterschreiben?',
            'إلامَ تنتبه قبل أن توقّع عقداً؟',
          ),
          Phrase(
            'Schreiben Sie lieber eine E-Mail oder rufen Sie lieber an?',
            'هل تفضّل أن تكتب رسالة إلكترونية أم أن تتصل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-missing-parcel',
    titleGerman: 'Wo ist mein Paket?',
    title: 'أين طردي؟',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Mitarbeiterin',
            'Paketdienst Flink, guten Tag. Wie kann ich Ihnen helfen?',
            'خدمة الطرود «فلينك»، طاب يومك. كيف أساعدك؟',
          ),
          DialogueLine(
            'Salim',
            'Mein Paket sollte vor einer Woche geliefert werden, aber es ist immer noch nicht da.',
            'كان يجب أن يُسلَّم طردي قبل أسبوع، لكنه لم يصل بعد.',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Geben Sie mir bitte die Sendungsnummer.',
            'أعطني رقم الإرسالية من فضلك.',
          ),
          DialogueLine(
            'Salim',
            'Moment, ich lese sie vor: vier, null, sieben, sieben, zwei.',
            'لحظة، أقرؤه عليك: أربعة، صفر، سبعة، سبعة، اثنان.',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Hier steht, dass es am Montag bei einem Nachbarn abgegeben wurde.',
            'مكتوب هنا أنه سُلّم يوم الاثنين إلى أحد الجيران.',
          ),
          DialogueLine(
            'Salim',
            'Davon weiß ich nichts. Ich habe auch keinen Zettel gefunden.',
            'لا أعرف شيئاً عن ذلك. ولم أجد ورقة أيضاً.',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Der Nachbar heißt Winkler. Wohnt er bei Ihnen im Haus?',
            'اسم الجار فينكلر. هل يسكن في عمارتك؟',
          ),
          DialogueLine(
            'Salim',
            'Nein, gegenüber! Dann klingle ich gleich einmal bei ihm.',
            'لا، في الجهة المقابلة! إذن أطرق بابه حالاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Laut Internet wurde das Paket schon zugestellt.',
            'حسب الإنترنت سُلّم الطرد.',
          ),
          Phrase(
            'Der Bote hat nicht einmal geklingelt.',
            'عامل التوصيل لم يطرق الباب حتى.',
          ),
          Phrase(
            'Der Karton war beschädigt, als er ankam.',
            'كان الصندوق متضرّراً عندما وصل.',
          ),
          Phrase(
            'Ich möchte einen Nachforschungsauftrag stellen.',
            'أريد أن أطلب البحث عن الطرد.',
          ),
          Phrase(
            'Man kann einen anderen Liefertag wählen.',
            'يمكن اختيار يوم تسليم آخر.',
          ),
          Phrase(
            'Legen Sie es bitte in die Garage, falls ich nicht da bin.',
            'ضعه من فضلك في المرآب إذا لم أكن موجوداً.',
          ),
          Phrase(
            'Ich nehme oft Pakete für die ganze Straße an.',
            'أستلم كثيراً طروداً لكل الشارع.',
          ),
          Phrase(
            'Wer haftet, wenn die Sendung verloren geht?',
            'من المسؤول إذا ضاعت الإرسالية؟',
          ),
          Phrase(
            'Die Rücksendung ist für Sie kostenlos.',
            'إعادة الطرد مجانية لك.',
          ),
          Phrase(
            'Mir wurde das falsche Modell geschickt.',
            'أُرسل إليّ النموذج الخطأ.',
          ),
        ],
        questions: [
          Phrase(
            'Wie oft bestellen Sie etwas im Internet?',
            'كم مرّة تطلب شيئاً على الإنترنت؟',
          ),
          Phrase(
            'Was machen Sie, wenn eine Bestellung nicht ankommt?',
            'ماذا تفعل إذا لم يصل طلبك؟',
          ),
          Phrase(
            'Nehmen Ihre Nachbarn Pakete für Sie an?',
            'هل يستلم جيرانك الطرود لك؟',
          ),
          Phrase(
            'Was denken Sie über die Arbeitsbedingungen der Paketboten?',
            'ما رأيك في ظروف عمل موزّعي الطرود؟',
          ),
          Phrase(
            'Welche Dinge würden Sie nie im Internet bestellen?',
            'أي أشياء لا تطلبها أبداً على الإنترنت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-product-complaint',
    titleGerman: 'Eine Reklamation',
    title: 'شكوى من منتج',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Verkäufer',
            'Guten Tag, was kann ich für Sie tun? Gibt es ein Problem?',
            'طاب يومك، كيف أخدمك؟ هل هناك مشكلة؟',
          ),
          DialogueLine(
            'Frau Bauer',
            'Allerdings. Diese Kaffeemaschine habe ich hier gekauft, und sie wird nicht mehr heiß.',
            'نعم. اشتريت هذه الماكينة هنا ولم تعد تسخّن.',
          ),
          DialogueLine(
            'Verkäufer',
            'Wann haben Sie sie denn gekauft?',
            'متى اشتريتها؟',
          ),
          DialogueLine(
            'Frau Bauer',
            'Vor sieben Wochen. Hier sind die Quittung und die Verpackung.',
            'قبل سبعة أسابيع. هذا الوصل وهذه العلبة.',
          ),
          DialogueLine(
            'Verkäufer',
            'Wir könnten sie einschicken. Das dauert ungefähr einen Monat.',
            'يمكننا أن نرسلها للتصليح. يستغرق ذلك شهراً تقريباً.',
          ),
          DialogueLine(
            'Frau Bauer',
            'Einen Monat ohne Kaffee? Das ist mir zu lang. Ich hätte gern ein neues Gerät.',
            'شهر بلا قهوة؟ هذا طويل عليّ. أريد جهازاً جديداً.',
          ),
          DialogueLine(
            'Verkäufer',
            'Dieses Modell ist ausverkauft, aber ich kann Ihnen das Geld zurückgeben.',
            'هذا النموذج نفد، لكنني أستطيع أن أعيد إليك المال.',
          ),
          DialogueLine(
            'Frau Bauer',
            'Damit bin ich einverstanden. Vielen Dank für Ihre Hilfe.',
            'أوافق على ذلك. شكراً جزيلاً على مساعدتك.',
          ),
        ],
        phrases: [
          Phrase(
            'Das Gerät funktioniert seit gestern nicht mehr.',
            'الجهاز لا يعمل منذ أمس.',
          ),
          Phrase('Ich habe nichts falsch gemacht.', 'لم أخطئ في شيء.'),
          Phrase(
            'Laut Gesetz habe ich ein Recht auf Reparatur.',
            'حسب القانون لي حقّ في التصليح.',
          ),
          Phrase(
            'Könnte ich bitte den Geschäftsführer sprechen?',
            'هل يمكنني أن أتحدّث مع المدير من فضلك؟',
          ),
          Phrase(
            'Ohne Kassenzettel wird es leider schwierig.',
            'بلا وصل الشراء يصبح الأمر صعباً مع الأسف.',
          ),
          Phrase('Einen Gutschein möchte ich nicht.', 'لا أريد قسيمة شراء.'),
          Phrase(
            'Reduzierte Ware ist vom Umtausch ausgeschlossen.',
            'البضاعة المخفّضة لا تُستبدل.',
          ),
          Phrase(
            'In der Anleitung steht nichts davon.',
            'لا شيء عن ذلك في دليل الاستعمال.',
          ),
          Phrase(
            'Für diesen Preis ist die Qualität zu schlecht.',
            'الجودة لا تناسب الثمن.',
          ),
          Phrase('Ich erwarte eine schnelle Lösung.', 'أنتظر حلاً سريعاً.'),
        ],
        questions: [
          Phrase(
            'Wann haben Sie zuletzt etwas reklamiert?',
            'متى اشتكيت من منتج آخر مرّة؟',
          ),
          Phrase(
            'Bleiben Sie ruhig, wenn ein Verkäufer unfreundlich ist?',
            'هل تبقى هادئاً عندما يكون البائع غير لطيف؟',
          ),
          Phrase('Heben Sie Kassenzettel auf?', 'هل تحتفظ بوصولات الشراء؟'),
          Phrase(
            'Reparieren oder neu kaufen: Was machen Sie meistens?',
            'التصليح أم الشراء من جديد: ماذا تفعل غالباً؟',
          ),
          Phrase(
            'Warum gehen Geräte heute schneller kaputt als früher?',
            'لماذا تتعطّل الأجهزة اليوم أسرع من الماضي؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-fake-shop',
    titleGerman: 'Betrug im Internet',
    title: 'احتيال على الإنترنت',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Polizistin',
            'Sie möchten also eine Anzeige machen. Was genau ist passiert?',
            'إذن تريد أن تقدّم شكوى. ماذا حدث بالضبط؟',
          ),
          DialogueLine(
            'Hatem',
            'Ich habe im Internet Kopfhörer bestellt und sofort bezahlt. Sie sind nie angekommen.',
            'طلبت سمّاعات على الإنترنت ودفعت فوراً. ولم تصل أبداً.',
          ),
          DialogueLine(
            'Polizistin',
            'Haben Sie versucht, den Händler zu erreichen?',
            'هل حاولت أن تتصل بالبائع؟',
          ),
          DialogueLine(
            'Hatem',
            'Ja, aber die Seite gibt es nicht mehr, und die Telefonnummer war falsch.',
            'نعم، لكن الموقع لم يعد موجوداً ورقم الهاتف كان خطأ.',
          ),
          DialogueLine(
            'Polizistin',
            'Das ist typisch. Kam Ihnen beim Kauf nichts komisch vor?',
            'هذا معتاد. ألم يبدُ لك شيء غريباً عند الشراء؟',
          ),
          DialogueLine(
            'Hatem',
            'Doch, der Preis. Sie waren halb so teuer wie überall sonst.',
            'بلى، الثمن. كانت بنصف الثمن في كل مكان آخر.',
          ),
          DialogueLine(
            'Polizistin',
            'Sprechen Sie sofort mit Ihrer Bank. Vielleicht kann die Zahlung gestoppt werden.',
            'تحدّث حالاً مع بنكك. ربما يمكن إيقاف الدفع.',
          ),
          DialogueLine(
            'Hatem',
            'Mache ich. Hoffentlich bekomme ich wenigstens einen Teil zurück.',
            'سأفعل. أرجو أن أستعيد جزءاً على الأقل.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich bin auf eine falsche Seite hereingefallen.',
            'وقعت ضحية موقع مزيّف.',
          ),
          Phrase(
            'Öffne nie Anhänge von unbekannten Personen.',
            'لا تفتح أبداً مرفقات من أشخاص مجهولين.',
          ),
          Phrase(
            'Mein Passwort wurde gestohlen.',
            'سُرقت كلمة السرّ التي عندي.',
          ),
          Phrase('Lass deine Karte sofort sperren!', 'أوقف بطاقتك فوراً!'),
          Phrase(
            'Die Bank fragt nie am Telefon nach dem Passwort.',
            'البنك لا يسأل أبداً بالهاتف عن كلمة السرّ.',
          ),
          Phrase(
            'Auf der Seite fehlte das Impressum.',
            'لم تكن على الموقع معلومات عن صاحبه.',
          ),
          Phrase(
            'Man sollte die Bewertungen genau lesen.',
            'يجب قراءة التقييمات بدقّة.',
          ),
          Phrase(
            'Ein sehr niedriger Preis ist ein Warnzeichen.',
            'الثمن المنخفض جداً علامة تحذير.',
          ),
          Phrase(
            'Am sichersten ist es, auf Rechnung zu kaufen.',
            'الأسلم أن تشتري بالفاتورة وتدفع بعد الاستلام.',
          ),
          Phrase('So etwas kann jedem passieren.', 'هذا يمكن أن يحدث لأي شخص.'),
        ],
        questions: [
          Phrase(
            'Wie erkennen Sie eine falsche Internetseite?',
            'كيف تكتشف موقعاً مزيّفاً؟',
          ),
          Phrase(
            'Haben Sie schon einmal eine verdächtige Nachricht bekommen?',
            'هل وصلتك رسالة مشبوهة من قبل؟',
          ),
          Phrase('Wie schützen Sie Ihre Passwörter?', 'كيف تحمي كلمات السرّ؟'),
          Phrase(
            'Wie bezahlen Sie am liebsten im Internet?',
            'كيف تفضّل أن تدفع على الإنترنت؟',
          ),
          Phrase(
            'Warum fallen besonders ältere Leute auf Betrüger herein?',
            'لماذا يقع كبار السن خصوصاً ضحايا للمحتالين؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-kids-screens',
    titleGerman: 'Kinder und Bildschirme',
    title: 'الأطفال والشاشات',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Mutter',
            'Rachid, wie lange darf deine Tochter am Tag am Tablet sein?',
            'رشيد، كم من الوقت يُسمح لابنتك على اللوح في اليوم؟',
          ),
          DialogueLine(
            'Rachid',
            'Eine Stunde, aber erst wenn die Hausaufgaben fertig sind.',
            'ساعة، لكن بعد أن تنتهي الواجبات.',
          ),
          DialogueLine(
            'Mutter',
            'Bei uns gibt es unter der Woche gar kein Tablet.',
            'عندنا لا لوح أبداً خلال الأسبوع.',
          ),
          DialogueLine(
            'Rachid',
            'Ist das nicht ein bisschen streng? In der Schule arbeiten sie doch auch damit.',
            'أليس هذا صارماً قليلاً؟ في المدرسة يعملون به أيضاً.',
          ),
          DialogueLine(
            'Mutter',
            'Vielleicht. Aber mein Sohn wurde richtig wütend, wenn ich es ausgemacht habe.',
            'ربما. لكن ابني كان يغضب حقاً عندما أطفئه.',
          ),
          DialogueLine(
            'Rachid',
            'Das kenne ich. Seitdem wir eine Uhr stellen, gibt es weniger Streit.',
            'أعرف ذلك. منذ أن بدأنا نضبط ساعة صار الخلاف أقل.',
          ),
          DialogueLine(
            'Mutter',
            'Die Idee ist gut. Und nutzt ihr selbst abends kein Handy?',
            'الفكرة جيدة. وأنتم، ألا تستعملون الهاتف مساءً؟',
          ),
          DialogueLine(
            'Rachid',
            'Erwischt! Eigentlich müssten wir ein besseres Vorbild sein.',
            'كشفتني! في الحقيقة يجب أن نكون قدوة أفضل.',
          ),
        ],
        phrases: [
          Phrase('Kinder ahmen ihre Eltern nach.', 'الأطفال يقلّدون والديهم.'),
          Phrase(
            'Beim Essen bleibt das Handy in der Tasche.',
            'عند الأكل يبقى الهاتف في الجيب.',
          ),
          Phrase('Nicht alle Spiele sind schlecht.', 'ليست كل الألعاب سيئة.'),
          Phrase('Viele Apps machen süchtig.', 'تطبيقات كثيرة تسبّب الإدمان.'),
          Phrase(
            'Sie sollte mehr an der frischen Luft spielen.',
            'عليها أن تلعب أكثر في الهواء الطلق.',
          ),
          Phrase(
            'Wir schauen uns die Videos gemeinsam an.',
            'نشاهد المقاطع معاً.',
          ),
          Phrase(
            'In seinem Alter hatte ich noch kein Telefon.',
            'في سنّه لم يكن عندي هاتف.',
          ),
          Phrase('Verbote allein helfen nicht.', 'المنع وحده لا ينفع.'),
          Phrase(
            'Vor dem Schlafen sind Bildschirme keine gute Idee.',
            'الشاشات قبل النوم ليست فكرة جيدة.',
          ),
          Phrase(
            'Alle in ihrer Klasse haben schon ein eigenes Gerät.',
            'كل من في صفّها عندهم جهاز خاصّ.',
          ),
        ],
        questions: [
          Phrase(
            'Ab welchem Alter sollte ein Kind ein eigenes Handy haben?',
            'من أي سنّ يجب أن يكون للطفل هاتف خاصّ؟',
          ),
          Phrase(
            'Wie viele Stunden verbringen Sie selbst täglich am Bildschirm?',
            'كم ساعة تقضي أنت يومياً أمام الشاشة؟',
          ),
          Phrase(
            'Womit haben Sie als Kind gespielt?',
            'بماذا كنت تلعب وأنت طفل؟',
          ),
          Phrase(
            'Sollten Handys in der Schule verboten sein?',
            'هل يجب منع الهواتف في المدرسة؟',
          ),
          Phrase(
            'Was können Kinder am Computer Gutes lernen?',
            'ماذا يمكن أن يتعلّم الأطفال من مفيد على الحاسوب؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-social-media',
    titleGerman: 'Soziale Medien',
    title: 'وسائل التواصل الاجتماعي',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Vera',
            'Ich habe gestern alle meine Konten gelöscht.',
            'حذفت أمس كل حساباتي.',
          ),
          DialogueLine(
            'Idris',
            'Wirklich? Warum denn das?',
            'حقاً؟ ولماذا ذلك؟',
          ),
          DialogueLine(
            'Vera',
            'Weil ich jeden Abend zwei Stunden lang fremde Leben angeschaut habe.',
            'لأنني كنت كل مساء أنظر ساعتين إلى حياة الآخرين.',
          ),
          DialogueLine(
            'Idris',
            'Ich brauche es, um mit meiner Familie in Marokko in Kontakt zu bleiben.',
            'أنا أحتاج إليها لأبقى على اتصال بعائلتي في المغرب.',
          ),
          DialogueLine(
            'Vera',
            'Dafür reicht doch das Telefon, oder?',
            'لذلك يكفي الهاتف، أليس كذلك؟',
          ),
          DialogueLine(
            'Idris',
            'Nicht ganz. So sehe ich Fotos von Festen, bei denen ich nicht dabei sein kann.',
            'ليس تماماً. هكذا أرى صور احتفالات لا أستطيع أن أحضرها.',
          ),
          DialogueLine(
            'Vera',
            'Das verstehe ich. Mich hat vor allem gestört, dass alles perfekt aussehen muss.',
            'أفهم ذلك. ما أزعجني خصوصاً أن كل شيء يجب أن يبدو كاملاً.',
          ),
          DialogueLine(
            'Idris',
            'Da hast du recht. Im echten Leben ist kein Frühstück so schön!',
            'أنت على حقّ. في الحياة الحقيقية لا يوجد فطور بهذا الجمال!',
          ),
        ],
        phrases: [
          Phrase(
            'Man vergleicht sich ständig mit anderen.',
            'يقارن المرء نفسه بالآخرين باستمرار.',
          ),
          Phrase(
            'Ich poste keine Bilder von meinen Kindern.',
            'لا أنشر صور أطفالي.',
          ),
          Phrase(
            'Nicht alles, was dort steht, ist wahr.',
            'ليس كل ما يُكتب هناك صحيحاً.',
          ),
          Phrase(
            'Über das Netz habe ich alte Schulfreunde wiedergefunden.',
            'عن طريق الشبكة وجدت أصدقاء المدرسة من جديد.',
          ),
          Phrase('Viele Kommentare sind verletzend.', 'تعليقات كثيرة جارحة.'),
          Phrase(
            'Die Werbung passt genau zu meinen Interessen.',
            'الإعلانات تناسب اهتماماتي بالضبط.',
          ),
          Phrase(
            'Meine Daten möchte ich nicht jedem geben.',
            'لا أريد أن أعطي بياناتي لأي شخص.',
          ),
          Phrase(
            'Ich habe die Benachrichtigungen ausgeschaltet.',
            'أوقفت الإشعارات.',
          ),
          Phrase(
            'Kleine Läden erreichen dort neue Kunden.',
            'المحلات الصغيرة تصل هناك إلى زبائن جدد.',
          ),
          Phrase(
            'Ohne geht es mir besser als vorher.',
            'حالي من دونها أفضل من السابق.',
          ),
        ],
        questions: [
          Phrase(
            'Welche sozialen Netzwerke benutzen Sie und wofür?',
            'أي شبكات اجتماعية تستعمل ولماذا؟',
          ),
          Phrase(
            'Könnten Sie einen Monat lang darauf verzichten?',
            'هل تستطيع أن تستغني عنها شهراً؟',
          ),
          Phrase(
            'Was würden Sie niemals öffentlich zeigen?',
            'ماذا لا تعرضه أبداً أمام الجميع؟',
          ),
          Phrase(
            'Machen soziale Medien die Menschen einsamer?',
            'هل تجعل وسائل التواصل الناس أكثر وحدة؟',
          ),
          Phrase(
            'Woran merkt man, dass eine Nachricht falsch ist?',
            'كيف نلاحظ أن خبراً ما كاذب؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-following-news',
    titleGerman: 'Nachrichten verfolgen',
    title: 'متابعة الأخبار',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Gerd',
            'Samia, hast du heute schon Zeitung gelesen?',
            'سامية، هل قرأت الجريدة اليوم؟',
          ),
          DialogueLine(
            'Samia',
            'Zeitung? Ich lese alles auf dem Handy, während ich im Bus sitze.',
            'الجريدة؟ أقرأ كل شيء على الهاتف وأنا في الحافلة.',
          ),
          DialogueLine(
            'Gerd',
            'Ich brauche Papier. Außerdem trinke ich dabei gemütlich meinen Kaffee.',
            'أنا أحتاج إلى الورق. وأشرب معها قهوتي براحة.',
          ),
          DialogueLine(
            'Samia',
            'Das klingt schön, aber gedruckte Nachrichten sind doch von gestern!',
            'يبدو ذلك جميلاً، لكن الأخبار المطبوعة أخبار الأمس!',
          ),
          DialogueLine(
            'Gerd',
            'Dafür sind die Artikel länger und werden besser erklärt.',
            'لكن المقالات أطول وشرحها أفضل.',
          ),
          DialogueLine(
            'Samia',
            'Da ist etwas dran. Im Internet lese ich oft nur die Überschriften.',
            'في ذلك شيء من الصواب. على الإنترنت أقرأ العناوين فقط في الأغلب.',
          ),
          DialogueLine(
            'Gerd',
            'Und verstehst du die deutschen Nachrichten gut?',
            'وهل تفهمين الأخبار الألمانية جيداً؟',
          ),
          DialogueLine(
            'Samia',
            'Im Radio sprechen sie zu schnell. Aber es gibt eine Sendung in einfacher Sprache.',
            'في الراديو يتكلّمون بسرعة كبيرة. لكن هناك برنامج بلغة سهلة.',
          ),
        ],
        phrases: [
          Phrase(
            'Schlechte Nachrichten machen mich traurig.',
            'الأخبار السيئة تحزنني.',
          ),
          Phrase('Ich habe eine Zeitung abonniert.', 'أنا مشترك في جريدة.'),
          Phrase(
            'Man sollte mehrere Quellen vergleichen.',
            'يجب مقارنة عدّة مصادر.',
          ),
          Phrase(
            'Abends sehe ich mir die Tagesthemen an.',
            'مساءً أشاهد أخبار اليوم.',
          ),
          Phrase(
            'Über meine Heimat wird hier kaum berichtet.',
            'لا تُذكر أخبار بلدي هنا تقريباً.',
          ),
          Phrase(
            'Der Artikel war sehr interessant geschrieben.',
            'كان المقال مكتوباً بطريقة شيّقة جداً.',
          ),
          Phrase(
            'Diese Meldung hat sich als falsch herausgestellt.',
            'تبيّن أن هذا الخبر كاذب.',
          ),
          Phrase(
            'Mich interessieren vor allem Berichte aus der Region.',
            'تهمّني خصوصاً أخبار المنطقة.',
          ),
          Phrase(
            'Ich möchte wissen, was in der Welt geschieht.',
            'أريد أن أعرف ما يحدث في العالم.',
          ),
          Phrase(
            'Beim Lesen lerne ich viele neue Wörter.',
            'أتعلّم من القراءة كلمات جديدة كثيرة.',
          ),
        ],
        questions: [
          Phrase(
            'Woher bekommen Sie Ihre Informationen?',
            'من أين تحصل على معلوماتك؟',
          ),
          Phrase(
            'Welche Themen interessieren Sie in den Nachrichten am wenigsten?',
            'أي مواضيع في الأخبار تهمّك أقل؟',
          ),
          Phrase(
            'Glauben Sie alles, was in der Zeitung steht?',
            'هل تصدّق كل ما يُكتب في الجريدة؟',
          ),
          Phrase(
            'Welche Nachricht hat Sie in letzter Zeit gefreut?',
            'أي خبر أفرحك في الفترة الأخيرة؟',
          ),
          Phrase(
            'Wird es in zwanzig Jahren noch gedruckte Zeitungen geben?',
            'هل ستبقى الجرائد المطبوعة بعد عشرين سنة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-neighbourhood-club',
    titleGerman: 'Ein Verein im Stadtteil',
    title: 'جمعية في الحيّ',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Vorsitzende',
            'Schön, dass du zu unserem Treffen gekommen bist! Woher kennst du uns?',
            'جميل أنك أتيت إلى لقائنا! من أين تعرفنا؟',
          ),
          DialogueLine(
            'Nabil',
            'Ich habe euer Plakat im Supermarkt gesehen und war neugierig.',
            'رأيت ملصقكم في السوبرماركت وأصابني الفضول.',
          ),
          DialogueLine(
            'Vorsitzende',
            'Prima! Wir organisieren Feste, Ausflüge und eine Hausaufgabenhilfe.',
            'ممتاز! ننظّم احتفالات ورحلات ومساعدة في الواجبات.',
          ),
          DialogueLine(
            'Nabil',
            'Bei den Hausaufgaben könnte ich helfen. Ich war früher Mathelehrer.',
            'أستطيع أن أساعد في الواجبات. كنت سابقاً معلّم رياضيات.',
          ),
          DialogueLine(
            'Vorsitzende',
            'Dich schickt der Himmel! Wir suchen seit Wochen jemanden.',
            'جئت في وقتك! نبحث منذ أسابيع عن أحد.',
          ),
          DialogueLine(
            'Nabil',
            'Wie viel Zeit müsste ich dafür haben?',
            'كم من الوقت يجب أن يكون عندي لذلك؟',
          ),
          DialogueLine(
            'Vorsitzende',
            'Zwei Stunden am Mittwochnachmittag. Du musst auch nicht jede Woche kommen.',
            'ساعتين بعد ظهر الأربعاء. وليس من الضروري أن تأتي كل أسبوع.',
          ),
          DialogueLine(
            'Nabil',
            'Das passt mir gut. So lerne ich auch endlich Leute aus der Nachbarschaft kennen.',
            'هذا يناسبني. وهكذا أتعرّف أخيراً على أناس من الحيّ.',
          ),
        ],
        phrases: [
          Phrase(
            'Als Mitglied zahlt man zwanzig Euro im Jahr.',
            'يدفع العضو عشرين يورو في السنة.',
          ),
          Phrase(
            'Wir treffen uns jeden ersten Montag im Monat.',
            'نلتقي كل أول اثنين من الشهر.',
          ),
          Phrase(
            'Gemeinsam kann man viel erreichen.',
            'معاً يمكن تحقيق الكثير.',
          ),
          Phrase(
            'Beim Sommerfest werden noch Helfer gebraucht.',
            'يحتاج احتفال الصيف إلى مساعدين.',
          ),
          Phrase(
            'Ich möchte der Gesellschaft etwas zurückgeben.',
            'أريد أن أردّ شيئاً للمجتمع.',
          ),
          Phrase(
            'Durch den Verein habe ich viele Freunde gefunden.',
            'وجدت أصدقاء كثيرين عن طريق الجمعية.',
          ),
          Phrase(
            'Unser Verein lebt von Spenden.',
            'جمعيتنا تعيش من التبرّعات.',
          ),
          Phrase(
            'Jeder kann seine Ideen einbringen.',
            'كل واحد يستطيع أن يقدّم أفكاره.',
          ),
          Phrase(
            'Heute stimmen wir über das neue Programm ab.',
            'اليوم نصوّت على البرنامج الجديد.',
          ),
          Phrase(
            'Hast du Lust, einfach einmal zuzuschauen?',
            'هل ترغب أن تأتي وتشاهد فقط؟',
          ),
        ],
        questions: [
          Phrase('Sind Sie Mitglied in einem Verein?', 'هل أنت عضو في جمعية؟'),
          Phrase(
            'Was könnten Sie anderen Menschen beibringen?',
            'ماذا تستطيع أن تعلّم الآخرين؟',
          ),
          Phrase(
            'Welcher Verein fehlt in Ihrer Stadt?',
            'أي جمعية تنقص في مدينتك؟',
          ),
          Phrase(
            'Warum arbeiten Menschen ohne Bezahlung?',
            'لماذا يعمل الناس بلا أجر؟',
          ),
          Phrase(
            'Wie gut kennen Sie die Leute in Ihrem Viertel?',
            'كم تعرف الناس في حيّك جيداً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-climate-daily',
    titleGerman: 'Klima schützen im Alltag',
    title: 'حماية المناخ في الحياة اليومية',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Theo',
            'Ich trenne Müll und fahre Rad, aber ob das wirklich etwas bringt?',
            'أفرز النفايات وأركب الدراجة، لكن هل ينفع ذلك حقاً؟',
          ),
          DialogueLine(
            'Sana',
            'Wenn Millionen Menschen das machen, bringt es sehr viel.',
            'إذا فعل ذلك ملايين الناس فإنه ينفع كثيراً.',
          ),
          DialogueLine(
            'Theo',
            'Die großen Firmen müssten aber viel mehr tun als wir.',
            'لكن على الشركات الكبيرة أن تفعل أكثر بكثير منّا.',
          ),
          DialogueLine(
            'Sana',
            'Beides ist nötig. Ich kaufe zum Beispiel nur noch Obst aus der Region.',
            'الأمران ضروريان. أنا مثلاً لم أعد أشتري إلا فواكه من المنطقة.',
          ),
          DialogueLine(
            'Theo',
            'Auch im Winter? Da gibt es doch fast nur Äpfel.',
            'في الشتاء أيضاً؟ لا يوجد حينها إلا التفاح تقريباً.',
          ),
          DialogueLine(
            'Sana',
            'Ich mag Äpfel! Und im Sommer koche ich Marmelade für den Winter.',
            'أحبّ التفاح! وفي الصيف أطبخ المربّى للشتاء.',
          ),
          DialogueLine(
            'Theo',
            'Du hast mich überzeugt. Womit könnte ich anfangen?',
            'أقنعتِني. بماذا يمكنني أن أبدأ؟',
          ),
          DialogueLine(
            'Sana',
            'Mit deinem nächsten Urlaub: Nimm den Zug statt das Flugzeug!',
            'بإجازتك القادمة: خذ القطار بدل الطائرة!',
          ),
        ],
        phrases: [
          Phrase(
            'Das Klima hat sich in den letzten Jahren verändert.',
            'تغيّر المناخ في السنوات الأخيرة.',
          ),
          Phrase(
            'Ich möchte weniger Plastik verbrauchen.',
            'أريد أن أستهلك بلاستيكاً أقل.',
          ),
          Phrase(
            'Die Sommer werden immer heißer und trockener.',
            'يصبح الصيف أكثر حرارة وجفافاً دائماً.',
          ),
          Phrase(
            'Zum Einkaufen nehme ich einen Stoffbeutel mit.',
            'آخذ معي كيساً من القماش للتسوّق.',
          ),
          Phrase(
            'Umweltfreundliche Produkte sind oft teurer.',
            'المنتجات الصديقة للبيئة أغلى في الأغلب.',
          ),
          Phrase(
            'Wir haben Solarzellen auf dem Dach.',
            'عندنا ألواح شمسية على السطح.',
          ),
          Phrase(
            'Jeder Einzelne kann etwas tun.',
            'كل فرد يستطيع أن يفعل شيئاً.',
          ),
          Phrase(
            'Die Politik reagiert meiner Meinung nach zu langsam.',
            'السياسة تتصرّف ببطء شديد في رأيي.',
          ),
          Phrase(
            'Kurze Strecken gehe ich grundsätzlich zu Fuß.',
            'المسافات القصيرة أمشيها دائماً على الأقدام.',
          ),
          Phrase(
            'Man sollte Geräte ganz ausschalten.',
            'يجب إطفاء الأجهزة تماماً.',
          ),
        ],
        questions: [
          Phrase(
            'Was tun Sie persönlich für die Umwelt?',
            'ماذا تفعل أنت شخصياً من أجل البيئة؟',
          ),
          Phrase(
            'Wie hat sich das Wetter in Ihrer Heimat verändert?',
            'كيف تغيّر الطقس في بلدك؟',
          ),
          Phrase(
            'Auf welche Gewohnheit könnten Sie nicht verzichten?',
            'أي عادة لا تستطيع أن تتخلّى عنها؟',
          ),
          Phrase(
            'Sollten Flugreisen teurer werden?',
            'هل يجب أن يصبح السفر بالطائرة أغلى؟',
          ),
          Phrase(
            'Wer hat mehr Verantwortung: die Politik oder die Bürger?',
            'من مسؤوليته أكبر: السياسة أم المواطنون؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-second-hand',
    titleGerman: 'Kleidung aus zweiter Hand',
    title: 'ملابس مستعملة',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Ines',
            'Schau mal, der Laden hat neue Sachen im Fenster! Gehen wir rein?',
            'انظري، في واجهة المحل أشياء جديدة! هل ندخل؟',
          ),
          DialogueLine(
            'Marwa',
            'Neue Sachen? Das ist doch alles schon getragen.',
            'أشياء جديدة؟ كلّها ملبوسة من قبل.',
          ),
          DialogueLine(
            'Ines',
            'Ja und? Diese Jacke hier war ein Schnäppchen: zwanzig Euro statt hundertfünfzig.',
            'وماذا في ذلك؟ هذه السترة كانت صفقة رابحة: عشرون يورو بدل مئة وخمسين.',
          ),
          DialogueLine(
            'Marwa',
            'Die ist von dort? Die sieht ja aus wie neu!',
            'هي من هناك؟ تبدو كأنها جديدة!',
          ),
          DialogueLine(
            'Ines',
            'Siehst du! Außerdem wird für ein T-Shirt unglaublich viel Wasser gebraucht.',
            'أرأيت! وفوق ذلك يحتاج قميص واحد إلى ماء كثير لا يُصدَّق.',
          ),
          DialogueLine(
            'Marwa',
            'Das habe ich nicht gewusst. Aber was ist mit Schuhen?',
            'لم أكن أعرف ذلك. لكن ماذا عن الأحذية؟',
          ),
          DialogueLine(
            'Ines',
            'Schuhe kaufe ich auch lieber neu. Bei Mänteln und Kleidern findet man tolle Einzelstücke.',
            'الأحذية أفضّل أنا أيضاً أن أشتريها جديدة. أما المعاطف والفساتين فنجد منها قطعاً رائعة وفريدة.',
          ),
          DialogueLine(
            'Marwa',
            'Na gut, zehn Minuten. Ich suche sowieso ein Kleid für eine Feier.',
            'حسناً، عشر دقائق. أنا أبحث أصلاً عن فستان لحفلة.',
          ),
        ],
        phrases: [
          Phrase(
            'Der Reißverschluss klemmt ein bisschen.',
            'السحّاب يعلق قليلاً.',
          ),
          Phrase(
            'Das Kleid lässt sich leicht ändern.',
            'يمكن تعديل الفستان بسهولة.',
          ),
          Phrase(
            'Ich verkaufe Sachen, die mir nicht mehr passen.',
            'أبيع الأشياء التي لم تعد على مقاسي.',
          ),
          Phrase(
            'Mode wechselt heute viel zu schnell.',
            'الموضة تتغيّر اليوم بسرعة كبيرة جداً.',
          ),
          Phrase(
            'Gebraucht heißt nicht schlecht.',
            'المستعمل لا يعني أنه سيئ.',
          ),
          Phrase(
            'In meinem Schrank hängt vieles, was ich nie anziehe.',
            'في خزانتي أشياء كثيرة لا ألبسها أبداً.',
          ),
          Phrase(
            'Wir haben unter Freundinnen Kleider getauscht.',
            'تبادلنا الفساتين بيننا نحن الصديقات.',
          ),
          Phrase(
            'Der Stoff fühlt sich angenehm weich an.',
            'ملمس القماش ناعم ومريح.',
          ),
          Phrase(
            'Was unter zehn Euro kostet, hält meistens nicht lange.',
            'ما يكلّف أقل من عشرة يورو لا يدوم طويلاً في الأغلب.',
          ),
          Phrase('Ich lege Wert auf gute Qualität.', 'أهتمّ بالجودة الجيدة.'),
        ],
        questions: [
          Phrase(
            'Würden Sie gebrauchte Kleidung tragen?',
            'هل تلبس ملابس مستعملة؟',
          ),
          Phrase(
            'Was machen Sie mit Kleidung, die Sie nicht mehr brauchen?',
            'ماذا تفعل بالملابس التي لم تعد تحتاج إليها؟',
          ),
          Phrase('Wie wichtig ist Ihnen Mode?', 'كم الموضة مهمّة عندك؟'),
          Phrase(
            'Welche Dinge kann man gut gebraucht kaufen?',
            'أي أشياء يمكن شراؤها مستعملة بلا مشكلة؟',
          ),
          Phrase(
            'Woran erkennen Sie gute Qualität?',
            'كيف تعرف الجودة الجيدة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-saving-food',
    titleGerman: 'Lebensmittel retten',
    title: 'إنقاذ الطعام من الرمي',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Rolf',
            'Dieser Joghurt ist seit gestern abgelaufen. Ich werfe ihn weg.',
            'انتهت مدّة هذا الزبادي أمس. سأرميه.',
          ),
          DialogueLine(
            'Dina',
            'Halt! Der ist bestimmt noch gut. Riech doch erst einmal daran.',
            'توقّف! ما زال جيداً بالتأكيد. شمّه أولاً.',
          ),
          DialogueLine(
            'Rolf',
            'Aber auf dem Deckel steht doch das Datum!',
            'لكن التاريخ مكتوب على الغطاء!',
          ),
          DialogueLine(
            'Dina',
            'Das heißt nur, dass er bis dahin auf jeden Fall gut ist. Danach ist er nicht automatisch schlecht.',
            'هذا يعني فقط أنه جيد حتماً حتى ذلك اليوم. وبعده لا يفسد تلقائياً.',
          ),
          DialogueLine(
            'Rolf',
            'Stimmt, er riecht ganz normal. Und was machen wir mit dem harten Brot?',
            'صحيح، رائحته عادية تماماً. وماذا نفعل بالخبز القاسي؟',
          ),
          DialogueLine(
            'Dina',
            'Daraus mache ich Suppe mit Ei. Das Rezept ist von meiner Großmutter.',
            'أصنع منه حساءً مع البيض. الوصفة من جدّتي.',
          ),
          DialogueLine(
            'Rolf',
            'Bei uns wurde früher auch nichts weggeworfen.',
            'عندنا أيضاً لم يكن يُرمى شيء في الماضي.',
          ),
          DialogueLine(
            'Dina',
            'Dann machen wir es heute genauso. Schneid du bitte das Gemüse klein!',
            'إذن نفعل اليوم مثل ذلك. قطّع أنت الخضار من فضلك!',
          ),
        ],
        phrases: [
          Phrase(
            'Ich plane den Einkauf für die ganze Woche.',
            'أخطّط للتسوّق للأسبوع كلّه.',
          ),
          Phrase('Reste friere ich ein.', 'ما يتبقّى أجمّده.'),
          Phrase(
            'Hungrig kauft man immer zu viel.',
            'عندما نجوع نشتري دائماً أكثر من اللازم.',
          ),
          Phrase(
            'Abends verkauft der Bäcker alles zum halben Preis.',
            'مساءً يبيع الخبّاز كل شيء بنصف الثمن.',
          ),
          Phrase(
            'Krummes Gemüse schmeckt genauso gut.',
            'الخضار المعوجّة طعمها جيد مثل غيرها.',
          ),
          Phrase(
            'Milch hält sich im Kühlschrank länger, als man denkt.',
            'يبقى الحليب في الثلاجة أطول مما نظنّ.',
          ),
          Phrase(
            'Aus alten Bananen kann man einen leckeren Kuchen backen.',
            'من الموز القديم يمكن خبز كعكة لذيذة.',
          ),
          Phrase(
            'Der Verein verteilt übrig gebliebenes Essen.',
            'توزّع الجمعية الطعام المتبقّي.',
          ),
          Phrase(
            'Mit einer App findet man günstige Reste von Restaurants.',
            'عن طريق تطبيق نجد ما تبقّى من طعام المطاعم بثمن رخيص.',
          ),
          Phrase(
            'Nimm dir lieber zweimal eine kleine Portion.',
            'من الأفضل أن تأخذ حصّة صغيرة مرّتين.',
          ),
        ],
        questions: [
          Phrase(
            'Was machen Sie mit Essen, das übrig bleibt?',
            'ماذا تفعل بالطعام الذي يتبقّى؟',
          ),
          Phrase(
            'Welche Lebensmittel werfen Sie am häufigsten weg?',
            'أي مواد غذائية ترميها أكثر؟',
          ),
          Phrase(
            'Schreiben Sie vor dem Einkauf eine Liste?',
            'هل تكتب قائمة قبل التسوّق؟',
          ),
          Phrase(
            'Welches Gericht kocht man bei Ihnen aus Resten?',
            'أي طبق يُطبخ عندكم مما تبقّى؟',
          ),
          Phrase(
            'Sollten Supermärkte altes Essen verschenken müssen?',
            'هل يجب أن تُلزَم المتاجر بإهداء الطعام القديم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-meatless',
    titleGerman: 'Ohne Fleisch leben',
    title: 'العيش بلا لحم',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Onkel',
            'Selma, das Steak ist fertig! Gib mir deinen Teller.',
            'سلمى، شريحة اللحم جاهزة! أعطيني صحنك.',
          ),
          DialogueLine(
            'Selma',
            'Danke, Onkel Heinz, aber ich esse seit März kein Fleisch mehr.',
            'شكراً يا عمّي هاينتس، لكنني لا آكل اللحم منذ مارس.',
          ),
          DialogueLine(
            'Onkel',
            'Was? Früher hast du doch immer zwei Würste gegessen!',
            'ماذا؟ في الماضي كنت تأكلين دائماً نقانقتين!',
          ),
          DialogueLine(
            'Selma',
            'Ich habe einen Film über Tierhaltung gesehen, der mich sehr nachdenklich gemacht hat.',
            'شاهدت فيلماً عن تربية الحيوانات جعلني أفكّر كثيراً.',
          ),
          DialogueLine(
            'Onkel',
            'Bekommst du denn genug Kraft, wenn du nur Salat isst?',
            'وهل تحصلين على قوّة كافية إذا أكلت السلطة فقط؟',
          ),
          DialogueLine(
            'Selma',
            'Ich esse doch nicht nur Salat! Linsen, Nüsse, Käse und Eier machen auch satt.',
            'أنا لا آكل السلطة فقط! العدس والمكسّرات والجبن والبيض تُشبع أيضاً.',
          ),
          DialogueLine(
            'Onkel',
            'Und was lege ich dir jetzt auf den Grill?',
            'وماذا أضع لك الآن على الشواية؟',
          ),
          DialogueLine(
            'Selma',
            'Paprika und diesen Käse hier. Probier ihn, er schmeckt sogar dir!',
            'فلفلاً وهذا الجبن. جرّبه، سيعجبك أنت أيضاً!',
          ),
        ],
        phrases: [
          Phrase(
            'Seit einem Jahr lebe ich vegetarisch.',
            'منذ سنة وأنا نباتي في طعامي.',
          ),
          Phrase(
            'Fisch esse ich noch, Fleisch nicht mehr.',
            'ما زلت آكل السمك، أما اللحم فلا.',
          ),
          Phrase('Ist in der Soße Fleisch enthalten?', 'هل في الصلصة لحم؟'),
          Phrase(
            'Aus gesundheitlichen Gründen esse ich weniger Wurst.',
            'لأسباب صحّية آكل نقانق أقل.',
          ),
          Phrase(
            'Jeder soll selbst entscheiden, was er isst.',
            'على كل واحد أن يقرّر بنفسه ماذا يأكل.',
          ),
          Phrase(
            'Gutes Fleisch vom Bauern kostet mehr.',
            'اللحم الجيد من المزارع أغلى.',
          ),
          Phrase(
            'Auf der Karte stehen vier Gerichte ohne Fleisch.',
            'في القائمة أربعة أطباق بلا لحم.',
          ),
          Phrase('Tofu muss man richtig würzen.', 'يجب تتبيل التوفو جيداً.'),
          Phrase(
            'Meine Familie fand das anfangs komisch.',
            'وجدت عائلتي ذلك غريباً في البداية.',
          ),
          Phrase(
            'Einmal pro Woche kochen wir ohne Tierprodukte.',
            'مرّة في الأسبوع نطبخ بلا منتجات حيوانية.',
          ),
        ],
        questions: [
          Phrase('Wie oft essen Sie Fleisch?', 'كم مرّة تأكل اللحم؟'),
          Phrase(
            'Welche Gerichte ohne Fleisch gibt es in Ihrer Heimat?',
            'أي أطباق بلا لحم توجد في بلدك؟',
          ),
          Phrase(
            'Was kochen Sie für Gäste, die vegetarisch leben?',
            'ماذا تطبخ لضيوف نباتيين؟',
          ),
          Phrase(
            'Aus welchen Gründen essen manche Menschen kein Fleisch?',
            'لأي أسباب لا يأكل بعض الناس اللحم؟',
          ),
          Phrase(
            'Auf welches Lebensmittel könnten Sie nie verzichten?',
            'أي طعام لا تستطيع أبداً أن تستغني عنه؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-car-sharing',
    titleGerman: 'Ein Auto teilen',
    title: 'مشاركة سيارة',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Helga',
            'Anis, dein Auto steht seit zwei Wochen am selben Platz. Brauchst du es überhaupt?',
            'أنيس، سيارتك في المكان نفسه منذ أسبوعين. هل تحتاج إليها أصلاً؟',
          ),
          DialogueLine(
            'Anis',
            'Eigentlich nur für den Großeinkauf und wenn ich meine Eltern besuche.',
            'في الحقيقة للتسوّق الكبير فقط وعندما أزور والديّ.',
          ),
          DialogueLine(
            'Helga',
            'Mir geht es genauso. Wir könnten doch eins zusammen benutzen!',
            'أنا مثلك. يمكننا أن نستعمل سيارة واحدة معاً!',
          ),
          DialogueLine(
            'Anis',
            'Interessant. Aber wie regeln wir, wer wann fährt?',
            'فكرة مثيرة. لكن كيف ننظّم من يقود ومتى؟',
          ),
          DialogueLine(
            'Helga',
            'Mit einem Kalender im Internet. Wer zuerst einträgt, bekommt das Auto.',
            'بتقويم على الإنترنت. من يسجّل أولاً يأخذ السيارة.',
          ),
          DialogueLine(
            'Anis',
            'Und Versicherung und Benzin teilen wir uns?',
            'والتأمين والبنزين نتقاسمهما؟',
          ),
          DialogueLine(
            'Helga',
            'Die Versicherung zur Hälfte, das Benzin nach Kilometern.',
            'التأمين بالنصف، والبنزين حسب الكيلومترات.',
          ),
          DialogueLine(
            'Anis',
            'Das klingt vernünftig. Probieren wir es drei Monate aus, bevor ich meins verkaufe.',
            'يبدو ذلك معقولاً. لنجرّب ثلاثة أشهر قبل أن أبيع سيارتي.',
          ),
        ],
        phrases: [
          Phrase(
            'Ein eigenes Auto kostet viel, auch wenn es nur steht.',
            'السيارة الخاصة تكلّف كثيراً حتى لو لم تتحرّك.',
          ),
          Phrase(
            'Man kann den Wagen mit dem Handy öffnen.',
            'يمكن فتح السيارة بالهاتف.',
          ),
          Phrase(
            'Der Tank muss mindestens halb voll sein.',
            'يجب أن يكون الخزان نصف ممتلئ على الأقل.',
          ),
          Phrase(
            'Nach der Fahrt bringe ich ihn zurück zur Station.',
            'بعد الرحلة أعيدها إلى المحطة.',
          ),
          Phrase(
            'Wer fährt am Dienstag Richtung Süden?',
            'من يسافر يوم الثلاثاء نحو الجنوب؟',
          ),
          Phrase(
            'Ich habe noch zwei Plätze frei.',
            'ما زال عندي مكانان فارغان.',
          ),
          Phrase(
            'Auf dem Land geht es ohne eigenes Auto kaum.',
            'في الريف لا يمكن العيش بلا سيارة خاصة تقريباً.',
          ),
          Phrase(
            'Im Stadtzentrum findet man selten einen Parkplatz.',
            'في وسط المدينة نادراً ما نجد موقفاً.',
          ),
          Phrase(
            'Für den Kratzer muss derjenige zahlen, der gefahren ist.',
            'ثمن الخدش يدفعه من كان يقود.',
          ),
          Phrase(
            'Geteilte Fahrten sind außerdem lustiger.',
            'الرحلات المشتركة أمتع أيضاً.',
          ),
        ],
        questions: [
          Phrase('Wofür brauchen Sie ein Auto?', 'لماذا تحتاج إلى سيارة؟'),
          Phrase(
            'Würden Sie Ihr Auto einem Nachbarn leihen?',
            'هل تعير سيارتك لجار؟',
          ),
          Phrase(
            'Welche Dinge könnten Nachbarn noch teilen?',
            'أي أشياء أخرى يمكن أن يتقاسمها الجيران؟',
          ),
          Phrase(
            'Sind Sie schon einmal bei fremden Leuten mitgefahren?',
            'هل ركبت مع غرباء في سيارتهم من قبل؟',
          ),
          Phrase(
            'Wird es in Zukunft weniger Autos geben?',
            'هل سيكون عدد السيارات أقل في المستقبل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-small-accident',
    titleGerman: 'Ein kleiner Unfall',
    title: 'حادث صغير',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Fahrerin',
            'Sagen Sie mal, haben Sie mich denn nicht gesehen?',
            'قل لي، ألم ترَني؟',
          ),
          DialogueLine(
            'Karim',
            'Es tut mir furchtbar leid! Sind Sie verletzt?',
            'أنا آسف جداً! هل أُصبت؟',
          ),
          DialogueLine(
            'Fahrerin',
            'Nein, zum Glück nicht. Aber schauen Sie sich mein Auto an!',
            'لا، لحسن الحظ. لكن انظر إلى سيارتي!',
          ),
          DialogueLine(
            'Karim',
            'Ich wollte ausparken und habe in die falsche Richtung geschaut.',
            'أردت أن أخرج من الموقف ونظرت إلى الاتجاه الخطأ.',
          ),
          DialogueLine(
            'Fahrerin',
            'Sollen wir die Polizei rufen?',
            'هل نتصل بالشرطة؟',
          ),
          DialogueLine(
            'Karim',
            'Wenn Sie möchten, gern. Ich gebe aber zu, dass es meine Schuld war.',
            'إذا أردت فلا مانع. لكنني أعترف أنه كان خطئي.',
          ),
          DialogueLine(
            'Fahrerin',
            'Dann reicht es, wenn wir Fotos machen und die Daten austauschen.',
            'إذن يكفي أن نصوّر ونتبادل البيانات.',
          ),
          DialogueLine(
            'Karim',
            'Hier sind mein Name und meine Versicherungsnummer. Ich melde den Schaden noch heute.',
            'هذا اسمي ورقم التأمين. سأبلّغ عن الضرر اليوم.',
          ),
        ],
        phrases: [
          Phrase(
            'Der andere hat mir die Vorfahrt genommen.',
            'الآخر لم يعطني حقّ الأولوية.',
          ),
          Phrase(
            'Plötzlich hat der Wagen vor mir gebremst.',
            'فجأة كبحت السيارة التي أمامي.',
          ),
          Phrase('Verletzt wurde niemand.', 'لم يُصب أحد.'),
          Phrase(
            'Stellen Sie bitte das Warndreieck auf.',
            'ضع مثلّث التحذير من فضلك.',
          ),
          Phrase(
            'Gibt es einen Zeugen, der alles gesehen hat?',
            'هل يوجد شاهد رأى كل شيء؟',
          ),
          Phrase('Der linke Spiegel ist abgebrochen.', 'انكسرت المرآة اليسرى.'),
          Phrase('Ich stehe noch unter Schock.', 'ما زلت تحت الصدمة.'),
          Phrase(
            'Die Straße war nass und glatt.',
            'كان الطريق مبلّلاً وزلقاً.',
          ),
          Phrase(
            'Rufen Sie einen Krankenwagen, schnell!',
            'اتصلوا بسيارة إسعاف، بسرعة!',
          ),
          Phrase(
            'Den Schaden bezahlt meine Versicherung.',
            'تأميني يدفع ثمن الضرر.',
          ),
        ],
        questions: [
          Phrase(
            'Haben Sie schon einmal einen Unfall gesehen?',
            'هل رأيت حادثاً من قبل؟',
          ),
          Phrase(
            'Was muss man nach einem Unfall zuerst tun?',
            'ماذا يجب أن يفعل المرء أولاً بعد الحادث؟',
          ),
          Phrase(
            'Bleiben Sie in schwierigen Situationen ruhig?',
            'هل تبقى هادئاً في المواقف الصعبة؟',
          ),
          Phrase(
            'Welche Verkehrsregeln sind in Ihrer Heimat anders?',
            'أي قواعد مرور مختلفة في بلدك؟',
          ),
          Phrase(
            'Warum passieren so viele Unfälle in der Stadt?',
            'لماذا تقع حوادث كثيرة في المدينة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-traffic-check',
    titleGerman: 'Eine Verkehrskontrolle',
    title: 'تفتيش مروري',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Polizist',
            'Guten Abend, allgemeine Verkehrskontrolle. Führerschein und Papiere bitte.',
            'مساء الخير، تفتيش مروري عام. رخصة القيادة والأوراق من فضلك.',
          ),
          DialogueLine(
            'Frau Haddad',
            'Einen Moment, sie sind in meiner Handtasche. Habe ich etwas falsch gemacht?',
            'لحظة، هي في حقيبتي. هل أخطأت في شيء؟',
          ),
          DialogueLine(
            'Polizist',
            'Wissen Sie, wie schnell man hier fahren darf?',
            'هل تعرفين السرعة المسموح بها هنا؟',
          ),
          DialogueLine(
            'Frau Haddad',
            'Fünfzig, soviel ich weiß.',
            'خمسون على حدّ علمي.',
          ),
          DialogueLine(
            'Polizist',
            'Seit gestern nur noch dreißig, wegen der Schule. Sie sind achtundvierzig gefahren.',
            'منذ أمس ثلاثون فقط بسبب المدرسة. كنت تقودين بسرعة ثمانية وأربعين.',
          ),
          DialogueLine(
            'Frau Haddad',
            'Das neue Schild habe ich wirklich nicht bemerkt.',
            'لم ألاحظ اللوحة الجديدة حقاً.',
          ),
          DialogueLine(
            'Polizist',
            'Das glaube ich Ihnen, trotzdem müssen Sie eine Strafe von siebzig Euro bezahlen.',
            'أصدّقك، ومع ذلك عليك أن تدفعي غرامة سبعين يورو.',
          ),
          DialogueLine(
            'Frau Haddad',
            'Ich verstehe. In Zukunft passe ich hier besser auf.',
            'أفهم. في المستقبل سأنتبه هنا أكثر.',
          ),
        ],
        phrases: [
          Phrase(
            'Bitte steigen Sie kurz aus.',
            'انزلي قليلاً من السيارة من فضلك.',
          ),
          Phrase(
            'Ihr rechtes Licht vorne ist defekt.',
            'ضوؤك الأمامي الأيمن معطّل.',
          ),
          Phrase('Haben Sie Alkohol getrunken?', 'هل شربت الكحول؟'),
          Phrase('Den Bescheid bekommen Sie per Post.', 'يصلك القرار بالبريد.'),
          Phrase(
            'Am Steuer darf man nicht telefonieren.',
            'لا يجوز استعمال الهاتف أثناء القيادة.',
          ),
          Phrase(
            'Ich habe meine Papiere zu Hause liegen lassen.',
            'تركت أوراقي في البيت.',
          ),
          Phrase(
            'Alle müssen angeschnallt sein.',
            'يجب أن يضع الجميع حزام الأمان.',
          ),
          Phrase('Hier darf man nicht überholen.', 'لا يُسمح بالتجاوز هنا.'),
          Phrase(
            'Das wird leider teuer für mich.',
            'سيكلّفني ذلك كثيراً مع الأسف.',
          ),
          Phrase('Vielen Dank und gute Fahrt!', 'شكراً جزيلاً ورحلة سعيدة!'),
        ],
        questions: [
          Phrase(
            'Sind Sie schon einmal von der Polizei angehalten worden?',
            'هل أوقفتك الشرطة من قبل؟',
          ),
          Phrase(
            'Sind die Strafen für zu schnelles Fahren hoch genug?',
            'هل الغرامات على السرعة الزائدة عالية بما يكفي؟',
          ),
          Phrase(
            'Wie sicher fühlen Sie sich im Straßenverkehr?',
            'كم تشعر بالأمان في حركة المرور؟',
          ),
          Phrase(
            'Was halten Sie von Tempo dreißig in der ganzen Stadt?',
            'ما رأيك في سرعة ثلاثين في المدينة كلّها؟',
          ),
          Phrase(
            'Was ärgert Sie an anderen Autofahrern?',
            'ما الذي يزعجك في السائقين الآخرين؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-car-free-centre',
    titleGerman: 'Eine Innenstadt ohne Autos',
    title: 'وسط مدينة بلا سيارات',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Ladenbesitzer',
            'Haben Sie gehört? Ab Mai dürfen keine Autos mehr ins Zentrum!',
            'هل سمعت؟ ابتداءً من مايو يُمنع دخول السيارات إلى الوسط!',
          ),
          DialogueLine(
            'Mona',
            'Ja, und ich finde das großartig. Endlich kann man dort in Ruhe spazieren gehen.',
            'نعم، وأجد ذلك رائعاً. أخيراً يمكن التنزّه هناك بهدوء.',
          ),
          DialogueLine(
            'Ladenbesitzer',
            'Und wie sollen meine Kunden einen Fernseher nach Hause tragen?',
            'وكيف يحمل زبائني تلفازاً إلى البيت؟',
          ),
          DialogueLine(
            'Mona',
            'Große Sachen könnten Sie doch liefern. In anderen Städten klappt das gut.',
            'الأشياء الكبيرة يمكنك أن توصلها. ذلك ينجح في مدن أخرى.',
          ),
          DialogueLine(
            'Ladenbesitzer',
            'Das kostet mich aber Geld. Ich habe Angst, dass die Leute ins Einkaufszentrum fahren.',
            'لكن ذلك يكلّفني مالاً. أخاف أن يذهب الناس إلى المركز التجاري.',
          ),
          DialogueLine(
            'Mona',
            'Ich sehe das anders. Wenn es schöner ist, bleiben die Menschen länger und kaufen mehr.',
            'أنا أرى الأمر بشكل آخر. إذا كان المكان أجمل بقي الناس أطول واشتروا أكثر.',
          ),
          DialogueLine(
            'Ladenbesitzer',
            'Hoffentlich haben Sie recht. Die Busse müssten dann aber öfter fahren.',
            'أرجو أن تكوني على حقّ. لكن يجب عندها أن تسير الحافلات أكثر.',
          ),
          DialogueLine(
            'Mona',
            'Darin sind wir uns einig. Sagen Sie das doch beim Bürgertreffen!',
            'في هذا نحن متّفقان. قل ذلك في لقاء المواطنين!',
          ),
        ],
        phrases: [
          Phrase(
            'Ich bin für weniger Verkehr in der Stadt.',
            'أنا مع حركة مرور أقل في المدينة.',
          ),
          Phrase(
            'Dagegen spricht, dass viele Leute schlecht laufen können.',
            'ما يعارض ذلك أن كثيراً من الناس يمشون بصعوبة.',
          ),
          Phrase(
            'Einerseits ist es ruhiger, andererseits wird alles komplizierter.',
            'من جهة يصبح المكان أهدأ، ومن جهة أخرى يصبح كل شيء أصعب.',
          ),
          Phrase('Die Luft wäre viel sauberer.', 'سيكون الهواء أنظف بكثير.'),
          Phrase(
            'Auf den alten Parkplätzen könnte man Bäume pflanzen.',
            'في المواقف القديمة يمكن غرس أشجار.',
          ),
          Phrase(
            'Dieses Argument überzeugt mich nicht.',
            'هذه الحجّة لا تقنعني.',
          ),
          Phrase(
            'Man sollte zuerst die Anwohner fragen.',
            'يجب سؤال السكّان أولاً.',
          ),
          Phrase(
            'Lieferwagen dürfen bis elf Uhr hinein.',
            'يُسمح لسيارات التوصيل بالدخول حتى الحادية عشرة.',
          ),
          Phrase(
            'Der Platz ist wieder voller Leben.',
            'عادت الحياة إلى الساحة.',
          ),
          Phrase(
            'Das müsste man wenigstens einmal ausprobieren.',
            'يجب أن نجرّب ذلك مرّة على الأقل.',
          ),
        ],
        questions: [
          Phrase(
            'Sind Sie für oder gegen ein Zentrum ohne Autos? Warum?',
            'هل أنت مع وسط مدينة بلا سيارات أم ضدّه؟ ولماذا؟',
          ),
          Phrase(
            'Wie kommen die Menschen in Ihrer Stadt zur Arbeit?',
            'كيف يذهب الناس إلى العمل في مدينتك؟',
          ),
          Phrase('Wo gehen Sie am liebsten spazieren?', 'أين تفضّل أن تتنزّه؟'),
          Phrase(
            'Was würden Sie als Bürgermeister zuerst ändern?',
            'ماذا تغيّر أولاً لو كنت رئيس بلدية؟',
          ),
          Phrase(
            'Kaufen Sie lieber im Zentrum oder im Einkaufszentrum ein?',
            'هل تفضّل التسوّق في وسط المدينة أم في المركز التجاري؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-night-train',
    titleGerman: 'Mit dem Nachtzug',
    title: 'بالقطار الليلي',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Schaffner',
            'Guten Abend, Ihre Fahrkarte bitte. Sie fahren bis Wien?',
            'مساء الخير، تذكرتك من فضلك. هل تسافر حتى فيينا؟',
          ),
          DialogueLine(
            'Sofiane',
            'Ja, genau. In welchem Wagen ist denn mein Bett?',
            'نعم، بالضبط. في أي عربة سريري؟',
          ),
          DialogueLine(
            'Schaffner',
            'Wagen siebzehn, Platz einunddreißig, das ist oben.',
            'العربة سبع عشرة، المكان واحد وثلاثون، وهو في الأعلى.',
          ),
          DialogueLine(
            'Sofiane',
            'Oben? Ich hatte extra unten gebucht, weil mein Knie wehtut.',
            'في الأعلى؟ حجزت خصّيصاً في الأسفل لأن ركبتي تؤلمني.',
          ),
          DialogueLine(
            'Schaffner',
            'Ich frage den jungen Mann im selben Abteil. Er tauscht sicher mit Ihnen.',
            'سأسأل الشاب في المقصورة نفسها. سيبدّل معك بالتأكيد.',
          ),
          DialogueLine(
            'Sofiane',
            'Das wäre sehr nett. Wecken Sie mich, bevor wir ankommen?',
            'سيكون ذلك لطيفاً جداً. هل توقظني قبل أن نصل؟',
          ),
          DialogueLine(
            'Schaffner',
            'Natürlich, eine Stunde vorher, mit Kaffee und Brötchen.',
            'طبعاً، قبل ساعة، مع قهوة وخبز صغير.',
          ),
          DialogueLine(
            'Sofiane',
            'Wunderbar! So reist man wirklich angenehmer als im Flugzeug.',
            'رائع! السفر هكذا أريح حقاً من الطائرة.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich reserviere ein Bett im Schlafwagen.',
            'أحجز سريراً في عربة النوم.',
          ),
          Phrase(
            'Man spart sich eine Übernachtung im Hotel.',
            'نوفّر بذلك ليلة في الفندق.',
          ),
          Phrase(
            'Wegen einer Baustelle hält der Zug sehr lange.',
            'بسبب أشغال يتوقّف القطار طويلاً جداً.',
          ),
          Phrase(
            'Kann man das Abteil von innen abschließen?',
            'هل يمكن إقفال المقصورة من الداخل؟',
          ),
          Phrase(
            'Ein Mann hat die ganze Nacht geschnarcht.',
            'رجل كان يشخر طوال الليل.',
          ),
          Phrase(
            'Als ich aufwachte, sah ich die Berge.',
            'عندما استيقظت رأيت الجبال.',
          ),
          Phrase(
            'Der Speisewagen schließt um dreiundzwanzig Uhr.',
            'عربة الطعام تغلق في الحادية عشرة ليلاً.',
          ),
          Phrase(
            'An der Grenze werden manchmal die Pässe kontrolliert.',
            'عند الحدود تُفحص الجوازات أحياناً.',
          ),
          Phrase('Bahnfahren entspannt mich.', 'السفر بالقطار يريحني.'),
          Phrase(
            'Mein Koffer passt nicht unter das Bett.',
            'حقيبتي لا تدخل تحت السرير.',
          ),
        ],
        questions: [
          Phrase(
            'Können Sie im Zug gut schlafen?',
            'هل تستطيع أن تنام جيداً في القطار؟',
          ),
          Phrase('Was war Ihre längste Reise?', 'ما أطول رحلة قمت بها؟'),
          Phrase(
            'Fliegen Sie lieber oder fahren Sie lieber mit der Bahn?',
            'هل تفضّل الطائرة أم القطار؟',
          ),
          Phrase(
            'Was nehmen Sie auf eine lange Fahrt mit?',
            'ماذا تأخذ معك في رحلة طويلة؟',
          ),
          Phrase(
            'Mit wem sind Sie auf einer Reise schon einmal ins Gespräch gekommen?',
            'مع من تحدّثت ذات مرّة في رحلة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-hotel-trouble',
    titleGerman: 'Ärger im Hotel',
    title: 'مشاكل في الفندق',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Rezeptionistin',
            'Guten Abend, Herr Mansour. Ist mit Ihrem Zimmer alles in Ordnung?',
            'مساء الخير يا سيد منصور. هل كل شيء جيد في غرفتك؟',
          ),
          DialogueLine(
            'Herr Mansour',
            'Leider überhaupt nicht. Im Prospekt stand „Meerblick“, und ich sehe nur eine Mauer.',
            'لا أبداً مع الأسف. كان مكتوباً في الدليل «إطلالة على البحر»، ولا أرى إلا جداراً.',
          ),
          DialogueLine(
            'Rezeptionistin',
            'Oh, da ist uns ein Fehler passiert. Das tut mir leid.',
            'أوه، حدث خطأ من جهتنا. أنا آسفة.',
          ),
          DialogueLine(
            'Herr Mansour',
            'Außerdem ist die Klimaanlage so laut, dass man nicht schlafen kann.',
            'وفوق ذلك المكيّف صاخب حتى لا يستطيع المرء أن ينام.',
          ),
          DialogueLine(
            'Rezeptionistin',
            'Heute sind wir ausgebucht. Morgen könnte ich Ihnen ein Zimmer im vierten Stock geben.',
            'نحن اليوم ممتلئون. غداً يمكنني أن أعطيك غرفة في الطابق الرابع.',
          ),
          DialogueLine(
            'Herr Mansour',
            'Mit Blick aufs Meer?',
            'مع إطلالة على البحر؟',
          ),
          DialogueLine(
            'Rezeptionistin',
            'Mit Balkon und Meerblick! Und für heute Nacht berechnen wir Ihnen nichts.',
            'مع شرفة وإطلالة على البحر! وهذه الليلة لا نحسبها عليك.',
          ),
          DialogueLine(
            'Herr Mansour',
            'Das ist ein faires Angebot. Haben Sie vielleicht Ohrstöpsel für mich?',
            'هذا عرض عادل. هل عندك ربما سدّادات للأذن؟',
          ),
        ],
        phrases: [
          Phrase(
            'Das Zimmer wurde heute nicht geputzt.',
            'لم تُنظَّف الغرفة اليوم.',
          ),
          Phrase(
            'Der Pool war während unseres Aufenthalts gesperrt.',
            'كان المسبح مغلقاً مدّة إقامتنا.',
          ),
          Phrase(
            'Statt eines Doppelbetts gab es zwei Einzelbetten.',
            'بدل سرير مزدوج كان هناك سريران منفردان.',
          ),
          Phrase(
            'Ich verlange einen Teil des Geldes zurück.',
            'أطالب بإعادة جزء من المال.',
          ),
          Phrase(
            'Neben dem Hotel wurde den ganzen Tag gebaut.',
            'كان هناك بناء بجانب الفندق طوال اليوم.',
          ),
          Phrase(
            'Aus der Dusche kommt nur kaltes Wasser.',
            'لا يخرج من الدشّ إلا ماء بارد.',
          ),
          Phrase(
            'Das Personal war trotz allem sehr freundlich.',
            'كان العاملون لطفاء جداً مع كل ذلك.',
          ),
          Phrase(
            'Ich werde eine ehrliche Bewertung schreiben.',
            'سأكتب تقييماً صادقاً.',
          ),
          Phrase(
            'Unsere Erwartungen wurden leider enttäuscht.',
            'خابت توقّعاتنا مع الأسف.',
          ),
          Phrase(
            'Sehen Sie sich die Fotos an, die ich gemacht habe.',
            'انظري إلى الصور التي التقطتها.',
          ),
        ],
        questions: [
          Phrase(
            'Welche schlechten Erfahrungen haben Sie im Urlaub gemacht?',
            'أي تجارب سيئة عشتها في الإجازة؟',
          ),
          Phrase(
            'Was muss ein gutes Hotel unbedingt haben?',
            'ماذا يجب أن يكون في فندق جيد حتماً؟',
          ),
          Phrase(
            'Lesen Sie Bewertungen, bevor Sie buchen?',
            'هل تقرأ التقييمات قبل أن تحجز؟',
          ),
          Phrase(
            'Beschweren Sie sich sofort oder schweigen Sie lieber?',
            'هل تشتكي فوراً أم تفضّل السكوت؟',
          ),
          Phrase(
            'Hotel, Ferienwohnung oder Zelt: Was passt zu Ihnen?',
            'فندق أم شقة عطلات أم خيمة: ما الذي يناسبك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-hut-hike',
    titleGerman: 'Eine Wanderung planen',
    title: 'التخطيط لجولة في الجبال',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Uwe',
            'Jamila, hast du Lust, im Juli mit mir auf eine Berghütte zu wandern?',
            'جميلة، هل ترغبين في يوليو أن تمشي معي إلى كوخ في الجبال؟',
          ),
          DialogueLine(
            'Jamila',
            'Lust schon, aber ich war noch nie länger als drei Stunden unterwegs.',
            'الرغبة موجودة، لكنني لم أمشِ أبداً أكثر من ثلاث ساعات.',
          ),
          DialogueLine(
            'Uwe',
            'Es sind fünf Stunden nach oben. Wir machen genug Pausen.',
            'الصعود خمس ساعات. وسنأخذ استراحات كافية.',
          ),
          DialogueLine(
            'Jamila',
            'Und was passiert, wenn ein Gewitter kommt?',
            'وماذا يحدث إذا جاءت عاصفة رعدية؟',
          ),
          DialogueLine(
            'Uwe',
            'Deshalb gehen wir schon um sechs los. Gewitter gibt es meistens erst nachmittags.',
            'لذلك ننطلق في السادسة. العواصف تأتي في الأغلب بعد الظهر.',
          ),
          DialogueLine(
            'Jamila',
            'Gut. Was sollte ich einpacken?',
            'حسناً. ماذا آخذ معي؟',
          ),
          DialogueLine(
            'Uwe',
            'Feste Schuhe, eine Regenjacke, zwei Liter Wasser und Sonnencreme. Das Bett reserviere ich.',
            'حذاءً متيناً وسترة مطر ولترين من الماء وواقياً من الشمس. وأنا أحجز السرير.',
          ),
          DialogueLine(
            'Jamila',
            'Dann trainiere ich ab morgen auf der Treppe statt im Aufzug!',
            'إذن أتدرّب من الغد على الدرج بدل المصعد!',
          ),
        ],
        phrases: [
          Phrase('Der Weg ist gut markiert.', 'الطريق عليه علامات واضحة.'),
          Phrase(
            'Oben hat man eine herrliche Aussicht.',
            'من الأعلى منظر رائع.',
          ),
          Phrase(
            'Ich habe Blasen an beiden Füßen.',
            'عندي فقاعات في قدميّ الاثنتين.',
          ),
          Phrase(
            'Wir haben uns unterwegs verlaufen.',
            'ضللنا الطريق في أثناء المشي.',
          ),
          Phrase('Gehen Sie niemals allein los!', 'لا تنطلقوا أبداً وحدكم!'),
          Phrase(
            'In der Hütte gibt es kein warmes Wasser.',
            'لا ماء ساخناً في الكوخ.',
          ),
          Phrase('Können wir kurz stehen bleiben?', 'هل نستطيع أن نقف قليلاً؟'),
          Phrase(
            'Der Abstieg ist für die Knie schlimmer.',
            'النزول أسوأ على الركبتين.',
          ),
          Phrase(
            'Vorher sollte man den Wetterbericht hören.',
            'يجب سماع نشرة الطقس قبل ذلك.',
          ),
          Phrase(
            'Nehmt euren Müll bitte wieder mit ins Tal.',
            'خذوا نفاياتكم معكم إلى الوادي من فضلكم.',
          ),
        ],
        questions: [
          Phrase(
            'Wandern Sie gern? Wo zum Beispiel?',
            'هل تحبّ المشي في الطبيعة؟ أين مثلاً؟',
          ),
          Phrase('Lieber Berge oder lieber Meer?', 'الجبال أم البحر؟'),
          Phrase(
            'Was war Ihr schönster Moment in der Natur?',
            'ما أجمل لحظة عشتها في الطبيعة؟',
          ),
          Phrase(
            'Wie bereiten Sie sich auf eine lange Tour vor?',
            'كيف تستعدّ لجولة طويلة؟',
          ),
          Phrase(
            'Welche Gegend in Ihrer Heimat sollte man zu Fuß entdecken?',
            'أي منطقة في بلدك يجب اكتشافها مشياً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-travelling-alone',
    titleGerman: 'Allein reisen',
    title: 'السفر وحيداً',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Vater',
            'Du willst drei Wochen ganz allein durch Portugal reisen?',
            'تريدين أن تسافري وحدك ثلاثة أسابيع في البرتغال؟',
          ),
          DialogueLine(
            'Yara',
            'Ja, Papa. Ich bin dreiundzwanzig und habe alles gut geplant.',
            'نعم يا أبي. عمري ثلاث وعشرون سنة وخطّطت لكل شيء جيداً.',
          ),
          DialogueLine(
            'Vater',
            'Warum fährt deine Freundin Klara nicht mit?',
            'لماذا لا تسافر صديقتك كلارا معك؟',
          ),
          DialogueLine(
            'Yara',
            'Sie will am Strand liegen, und ich möchte jeden Tag etwas anderes sehen.',
            'هي تريد أن تستلقي على الشاطئ، وأنا أريد أن أرى كل يوم شيئاً آخر.',
          ),
          DialogueLine(
            'Vater',
            'Und wenn dir etwas passiert? Du sprichst doch kein Portugiesisch.',
            'وإذا حدث لك شيء؟ أنت لا تتكلّمين البرتغالية.',
          ),
          DialogueLine(
            'Yara',
            'Ich übernachte in Jugendherbergen, dort findet man schnell Anschluss.',
            'أبيت في بيوت الشباب، وهناك يتعرّف المرء على الناس بسرعة.',
          ),
          DialogueLine(
            'Vater',
            'Dann versprich mir, dass du dich jeden Abend meldest.',
            'إذن عديني أن تتصلي كل مساء.',
          ),
          DialogueLine(
            'Yara',
            'Alle zwei Tage, einverstanden? Und du bekommst die schönsten Fotos!',
            'كل يومين، موافق؟ وستصلك أجمل الصور!',
          ),
        ],
        phrases: [
          Phrase(
            'Allein entscheide ich frei, was ich mache.',
            'وحدي أقرّر بحرّية ماذا أفعل.',
          ),
          Phrase(
            'Unterwegs wird man selbstständiger.',
            'في السفر يصبح المرء أكثر اعتماداً على نفسه.',
          ),
          Phrase(
            'Abends beim Essen fühle ich mich manchmal einsam.',
            'عند العشاء أشعر أحياناً بالوحدة.',
          ),
          Phrase(
            'Die Kopie meines Passes habe ich getrennt eingepackt.',
            'وضعت نسخة جوازي في مكان آخر.',
          ),
          Phrase('Vertrau auf dein Gefühl!', 'ثق بإحساسك!'),
          Phrase(
            'Nachts nehme ich lieber ein Taxi.',
            'في الليل أفضّل أن آخذ سيارة أجرة.',
          ),
          Phrase(
            'Zu zweit teilt man die schönen Erlebnisse.',
            'مع رفيق نتقاسم اللحظات الجميلة.',
          ),
          Phrase('Mir ist das Portemonnaie gestohlen worden.', 'سُرقت محفظتي.'),
          Phrase(
            'Eine feste Route brauche ich nicht.',
            'لا أحتاج إلى طريق ثابت.',
          ),
          Phrase(
            'Seit dieser Reise bin ich viel mutiger.',
            'منذ هذه الرحلة أصبحت أكثر شجاعة.',
          ),
        ],
        questions: [
          Phrase(
            'Sind Sie schon einmal allein verreist?',
            'هل سافرت وحدك من قبل؟',
          ),
          Phrase('Mit wem reisen Sie am liebsten?', 'مع من تفضّل أن تسافر؟'),
          Phrase(
            'Was machen Sie, wenn Sie unterwegs Hilfe brauchen?',
            'ماذا تفعل إذا احتجت إلى مساعدة في السفر؟',
          ),
          Phrase(
            'Machen sich Ihre Eltern Sorgen um Sie?',
            'هل يقلق والداك عليك؟',
          ),
          Phrase(
            'Welches Land würden Sie gern allein entdecken?',
            'أي بلد تودّ أن تكتشفه وحدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-study-abroad',
    titleGerman: 'Ein Semester im Ausland',
    title: 'فصل دراسي في الخارج',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Betreuer',
            'Guten Tag, Amina. Sie interessieren sich für ein Semester im Ausland?',
            'طاب يومك يا أمينة. هل أنت مهتمّة بفصل دراسي في الخارج؟',
          ),
          DialogueLine(
            'Amina',
            'Ja, am liebsten in Dänemark oder in den Niederlanden.',
            'نعم، وأفضّل الدنمارك أو هولندا.',
          ),
          DialogueLine(
            'Betreuer',
            'Wie gut ist Ihr Englisch? Die Kurse finden dort nicht auf Deutsch statt.',
            'كم مستواك في الإنجليزية؟ الدروس هناك ليست بالألمانية.',
          ),
          DialogueLine(
            'Amina',
            'Gut, denke ich. Ich habe letztes Jahr eine Prüfung bestanden.',
            'جيد كما أظنّ. نجحت العام الماضي في امتحان.',
          ),
          DialogueLine(
            'Betreuer',
            'Prima. Dann müssten Sie bis Februar einen Antrag und einen Brief einreichen.',
            'ممتاز. إذن عليك أن تقدّمي حتى فبراير طلباً ورسالة.',
          ),
          DialogueLine(
            'Amina',
            'Was soll in dem Brief stehen?',
            'ماذا يجب أن يُكتب في الرسالة؟',
          ),
          DialogueLine(
            'Betreuer',
            'Warum Sie genau dorthin wollen und was Sie dort lernen möchten.',
            'لماذا تريدين هذا المكان بالذات وماذا تريدين أن تتعلّمي هناك.',
          ),
          DialogueLine(
            'Amina',
            'Und gibt es finanzielle Hilfe? Das Leben dort ist teuer.',
            'وهل توجد مساعدة مالية؟ الحياة هناك غالية.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich habe mich um ein Stipendium beworben.',
            'قدّمت طلباً للحصول على منحة.',
          ),
          Phrase(
            'Die Prüfungen werden hier anerkannt.',
            'تُعترف هنا بالامتحانات.',
          ),
          Phrase(
            'Zuerst habe ich kein Wort verstanden.',
            'في البداية لم أفهم أي كلمة.',
          ),
          Phrase('Ich wohne bei einer Gastfamilie.', 'أسكن عند عائلة مضيفة.'),
          Phrase(
            'Man lernt nicht nur für das Studium, sondern fürs Leben.',
            'لا نتعلّم للدراسة فقط بل للحياة.',
          ),
          Phrase(
            'Mein Zimmer im Wohnheim ist winzig.',
            'غرفتي في سكن الطلاب صغيرة جداً.',
          ),
          Phrase(
            'Die Frist endet nächste Woche.',
            'تنتهي المهلة الأسبوع القادم.',
          ),
          Phrase(
            'Ich habe Studenten aus aller Welt kennengelernt.',
            'تعرّفت على طلاب من كل العالم.',
          ),
          Phrase(
            'Nach meiner Rückkehr war alles anders.',
            'بعد عودتي كان كل شيء مختلفاً.',
          ),
          Phrase(
            'Diese Zeit möchte ich nicht missen.',
            'لا أريد أن أكون قد خسرت هذه الفترة.',
          ),
        ],
        questions: [
          Phrase(
            'Wo würden Sie gern ein halbes Jahr leben?',
            'أين تودّ أن تعيش نصف سنة؟',
          ),
          Phrase(
            'Was lernt man im Ausland, was man zu Hause nicht lernt?',
            'ماذا نتعلّم في الخارج ولا نتعلّمه في بلدنا؟',
          ),
          Phrase(
            'Wovor hätten Sie in einem fremden Land Angst?',
            'ممَّ تخاف في بلد غريب؟',
          ),
          Phrase(
            'Wie finden Sie an einem neuen Ort schnell Freunde?',
            'كيف تجد أصدقاء بسرعة في مكان جديد؟',
          ),
          Phrase(
            'Sollte jeder Student eine Zeit lang im Ausland leben?',
            'هل يجب أن يعيش كل طالب مدّة في الخارج؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-holiday-flat',
    titleGerman: 'Eine Ferienwohnung mieten',
    title: 'استئجار شقة عطلات',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Vermieterin',
            'Ferienwohnung Seeblick, Petersen, guten Tag!',
            'شقة العطلات «زيبليك»، بيترسن، طاب يومك!',
          ),
          DialogueLine(
            'Herr Amrani',
            'Guten Tag, ich habe Ihre Anzeige gesehen. Ist die Wohnung Anfang August noch frei?',
            'طاب يومك، رأيت إعلانك. هل الشقة ما زالت فارغة في أول أغسطس؟',
          ),
          DialogueLine(
            'Vermieterin',
            'Ab dem vierten, ja. Zu wievielt sind Sie denn?',
            'ابتداءً من الرابع، نعم. كم عددكم؟',
          ),
          DialogueLine(
            'Herr Amrani',
            'Zwei Erwachsene, zwei Kinder und ein kleiner Hund. Wäre das möglich?',
            'كبيران وطفلان وكلب صغير. هل يمكن ذلك؟',
          ),
          DialogueLine(
            'Vermieterin',
            'Der Hund ist kein Problem, solange er nicht auf den Betten schläft.',
            'الكلب ليس مشكلة ما دام لا ينام على الأسرّة.',
          ),
          DialogueLine(
            'Herr Amrani',
            'Das tut er nicht. Ist im Preis alles inbegriffen?',
            'لا يفعل ذلك. هل كل شيء داخل في الثمن؟',
          ),
          DialogueLine(
            'Vermieterin',
            'Handtücher und Bettwäsche ja, die Endreinigung kostet fünfzig Euro extra.',
            'المناشف وأغطية السرير نعم، أما التنظيف الأخير فيكلّف خمسين يورو إضافية.',
          ),
          DialogueLine(
            'Herr Amrani',
            'In Ordnung. Ich würde gern für zehn Tage buchen.',
            'حسناً. أودّ أن أحجز لعشرة أيام.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Unterkunft liegt direkt am See.',
            'المكان على البحيرة مباشرة.',
          ),
          Phrase(
            'Wie weit ist es bis zum nächsten Laden?',
            'كم يبعد أقرب محل؟',
          ),
          Phrase(
            'Den Schlüssel finden Sie in einem Kasten neben der Tür.',
            'تجد المفتاح في صندوق بجانب الباب.',
          ),
          Phrase(
            'Bei Absage verlieren Sie die Anzahlung.',
            'عند الإلغاء تخسر الدفعة المسبقة.',
          ),
          Phrase(
            'Wir frühstücken jeden Morgen auf der Terrasse.',
            'نفطر كل صباح على الشرفة.',
          ),
          Phrase(
            'Selbst kochen ist im Urlaub billiger.',
            'الطبخ بأنفسنا أرخص في الإجازة.',
          ),
          Phrase(
            'Die Fotos stimmten nicht mit der Wirklichkeit überein.',
            'لم تكن الصور مطابقة للواقع.',
          ),
          Phrase(
            'Bis wann müssen wir am letzten Tag abreisen?',
            'حتى متى يجب أن نغادر في اليوم الأخير؟',
          ),
          Phrase(
            'Vor der Tür kann man kostenlos parken.',
            'يمكن الوقوف مجاناً أمام الباب.',
          ),
          Phrase(
            'In der Hauptsaison ist alles doppelt so teuer.',
            'في الموسم الرئيسي كل شيء بضعف الثمن.',
          ),
        ],
        questions: [
          Phrase(
            'Was ist Ihnen bei einer Unterkunft am wichtigsten?',
            'ما الأهمّ عندك في مكان الإقامة؟',
          ),
          Phrase(
            'Kochen Sie im Urlaub oder gehen Sie essen?',
            'هل تطبخ في الإجازة أم تأكل في المطعم؟',
          ),
          Phrase(
            'Würden Sie Ihre eigene Wohnung an Urlauber vermieten?',
            'هل تؤجّر شقتك لمصطافين؟',
          ),
          Phrase(
            'Wie lange im Voraus planen Sie Ihren Urlaub?',
            'قبل كم من الوقت تخطّط لإجازتك؟',
          ),
          Phrase(
            'Welchen Urlaubsort können Sie empfehlen?',
            'أي مكان للعطلة تنصح به؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-customs',
    titleGerman: 'Andere Länder, andere Sitten',
    title: 'لكل بلد عاداته',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Sabine',
            'Kenan, was hat dich in Deutschland am Anfang am meisten überrascht?',
            'كنان، ما الذي فاجأك أكثر في ألمانيا في البداية؟',
          ),
          DialogueLine(
            'Kenan',
            'Dass man vor jedem Besuch einen Termin ausmacht, sogar mit Freunden.',
            'أن الناس يحدّدون موعداً قبل كل زيارة، حتى مع الأصدقاء.',
          ),
          DialogueLine(
            'Sabine',
            'Kommt man bei euch einfach so vorbei?',
            'هل يأتي الناس عندكم هكذا بلا موعد؟',
          ),
          DialogueLine(
            'Kenan',
            'Natürlich! Und der Gast bekommt sofort Tee und etwas zu essen.',
            'طبعاً! ويحصل الضيف فوراً على الشاي وشيء من الطعام.',
          ),
          DialogueLine(
            'Sabine',
            'Das ist gastfreundlich. Darf man es auch ablehnen?',
            'هذا كرم ضيافة. هل يجوز رفضه؟',
          ),
          DialogueLine(
            'Kenan',
            'Einmal schon, aber beim dritten Mal sollte man annehmen.',
            'مرّة نعم، لكن في المرّة الثالثة يجب القبول.',
          ),
          DialogueLine(
            'Sabine',
            'Gut zu wissen! Ich hätte beim ersten Mal ehrlich Nein gesagt.',
            'من الجيد أن أعرف ذلك! كنت سأقول لا بصراحة من المرّة الأولى.',
          ),
          DialogueLine(
            'Kenan',
            'Das ist es ja: Deutsche sagen direkt, was sie denken. Daran habe ich mich gewöhnt.',
            'هذا هو الأمر: الألمان يقولون مباشرة ما يفكّرون فيه. وقد تعوّدت على ذلك.',
          ),
        ],
        phrases: [
          Phrase(
            'In meiner Kultur zieht man die Schuhe aus.',
            'في ثقافتي نخلع الأحذية.',
          ),
          Phrase(
            'Bei der Begrüßung gibt man sich hier die Hand.',
            'عند التحية هنا نتصافح باليد.',
          ),
          Phrase(
            'Ich wollte niemanden beleidigen.',
            'لم أكن أريد أن أهين أحداً.',
          ),
          Phrase(
            'Pünktlich heißt hier: fünf Minuten früher.',
            'الالتزام بالوقت هنا يعني: قبل خمس دقائق.',
          ),
          Phrase(
            'Man sollte nicht alle in eine Schublade stecken.',
            'لا يجب أن نضع الجميع في قالب واحد.',
          ),
          Phrase(
            'Sonntags sind alle Geschäfte geschlossen, das war neu für mich.',
            'كل المحلات مغلقة أيام الأحد، وكان ذلك جديداً عليّ.',
          ),
          Phrase(
            'Über Geld spricht man hier nicht gern.',
            'لا يحبّ الناس هنا أن يتحدّثوا عن المال.',
          ),
          Phrase(
            'Von jeder Kultur kann man etwas lernen.',
            'من كل ثقافة يمكن أن نتعلّم شيئاً.',
          ),
          Phrase(
            'Meine Kinder feiern jetzt die Feste beider Länder.',
            'أولادي يحتفلون الآن بأعياد البلدين.',
          ),
          Phrase(
            'Anfangs habe ich mich fremd gefühlt.',
            'في البداية شعرت بالغربة.',
          ),
        ],
        questions: [
          Phrase(
            'Was finden Sie an den Deutschen ungewöhnlich?',
            'ما الذي تجده غير معتاد عند الألمان؟',
          ),
          Phrase(
            'Wie begrüßt man sich in Ihrer Heimat?',
            'كيف يحيّي الناس بعضهم في بلدك؟',
          ),
          Phrase(
            'Was sollte ein Gast bei Ihnen auf keinen Fall tun?',
            'ماذا يجب ألا يفعله الضيف عندكم أبداً؟',
          ),
          Phrase(
            'Welche Tradition möchten Sie Ihren Kindern weitergeben?',
            'أي تقليد تريد أن تنقله إلى أولادك؟',
          ),
          Phrase(
            'Haben Sie durch Ihre Kultur schon einmal ein Missverständnis erlebt?',
            'هل عشت سوء فهم بسبب ثقافتك من قبل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-homesick',
    titleGerman: 'Heimweh',
    title: 'الحنين إلى الوطن',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Kollegin',
            'Dalia, du bist heute so still. Ist etwas passiert?',
            'داليا، أنت هادئة جداً اليوم. هل حدث شيء؟',
          ),
          DialogueLine(
            'Dalia',
            'Meine kleine Schwester hat heute geheiratet, und ich war nicht dabei.',
            'أختي الصغيرة تزوّجت اليوم ولم أكن هناك.',
          ),
          DialogueLine(
            'Kollegin',
            'Oh, das muss sehr wehtun. Konntest du keinen Flug bekommen?',
            'أوه، لا بدّ أن هذا مؤلم جداً. ألم تستطيعي أن تجدي رحلة؟',
          ),
          DialogueLine(
            'Dalia',
            'Doch, aber wegen der Prüfung musste ich hierbleiben.',
            'بلى، لكن بسبب الامتحان كان عليّ أن أبقى هنا.',
          ),
          DialogueLine(
            'Kollegin',
            'Möchtest du ein bisschen davon erzählen? Ich habe Zeit.',
            'هل تريدين أن تحكي قليلاً عن ذلك؟ عندي وقت.',
          ),
          DialogueLine(
            'Dalia',
            'Sie haben mich angerufen, und alle haben gelacht und getanzt. Danach habe ich geweint.',
            'اتصلوا بي وكان الجميع يضحكون ويرقصون. وبعد ذلك بكيت.',
          ),
          DialogueLine(
            'Kollegin',
            'Das ist ganz normal. Komm heute Abend zu uns, dann bist du nicht allein.',
            'هذا طبيعي تماماً. تعالي إلينا هذا المساء فلا تكوني وحدك.',
          ),
          DialogueLine(
            'Dalia',
            'Danke, das tut gut. Ich bringe Süßes mit, wie bei einer echten Hochzeit!',
            'شكراً، هذا يريحني. سأحضر حلويات كما في عرس حقيقي!',
          ),
        ],
        phrases: [
          Phrase('Mir fehlt vor allem meine Mutter.', 'أفتقد أمي خصوصاً.'),
          Phrase(
            'An Feiertagen ist es am schlimmsten.',
            'في الأعياد يكون الأمر أصعب.',
          ),
          Phrase(
            'Der Geruch von frischem Brot erinnert mich an zu Hause.',
            'رائحة الخبز الطازج تذكّرني بالبيت.',
          ),
          Phrase('Mit der Zeit wird es leichter.', 'مع الوقت يصبح الأمر أسهل.'),
          Phrase(
            'Wenn ich traurig bin, höre ich Lieder aus meiner Heimat.',
            'عندما أكون حزينة أسمع أغاني من بلدي.',
          ),
          Phrase(
            'Inzwischen fühle ich mich hier zu Hause.',
            'صرت أشعر هنا كأنني في بيتي.',
          ),
          Phrase('Ich gehöre zu zwei Ländern.', 'أنا أنتمي إلى بلدين.'),
          Phrase(
            'Sprich mit jemandem, dem du vertraust.',
            'تحدّث مع شخص تثق به.',
          ),
          Phrase(
            'Ich zähle die Tage bis zu meinem nächsten Besuch.',
            'أعدّ الأيام حتى زيارتي القادمة.',
          ),
          Phrase(
            'Niemand muss das allein schaffen.',
            'لا أحد يجب أن يواجه ذلك وحده.',
          ),
        ],
        questions: [
          Phrase(
            'Was vermissen Sie am meisten, wenn Sie weit weg sind?',
            'ماذا تفتقد أكثر عندما تكون بعيداً؟',
          ),
          Phrase(
            'Was hilft Ihnen, wenn Sie traurig sind?',
            'ما الذي يساعدك عندما تكون حزيناً؟',
          ),
          Phrase(
            'Was bedeutet für Sie das Wort Heimat?',
            'ماذا تعني لك كلمة «الوطن»؟',
          ),
          Phrase(
            'Wie halten Sie Kontakt zu Menschen, die weit weg wohnen?',
            'كيف تبقى على اتصال بمن يسكنون بعيداً؟',
          ),
          Phrase(
            'Welcher Geruch erinnert Sie an Ihre Kindheit?',
            'أي رائحة تذكّرك بطفولتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-two-languages',
    titleGerman: 'Mit zwei Sprachen aufwachsen',
    title: 'النشأة بلغتين',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Erzieherin',
            'Ihr Sohn spricht mit den anderen Kindern noch sehr wenig. Welche Sprache sprechen Sie zu Hause?',
            'ابنك ما زال يتكلّم قليلاً جداً مع الأطفال الآخرين. أي لغة تتكلّمون في البيت؟',
          ),
          DialogueLine(
            'Nour',
            'Ich spreche Arabisch mit ihm und mein Mann Deutsch.',
            'أنا أتكلّم معه العربية وزوجي الألمانية.',
          ),
          DialogueLine(
            'Erzieherin',
            'Das ist gut so. Bleiben Sie unbedingt dabei!',
            'هذا جيد. استمرّا على ذلك حتماً!',
          ),
          DialogueLine(
            'Nour',
            'Wirklich? Meine Schwiegermutter meint, dass ihn zwei Sprachen verwirren.',
            'حقاً؟ حماتي ترى أن لغتين تربكانه.',
          ),
          DialogueLine(
            'Erzieherin',
            'Nein, manche Kinder fangen nur etwas später an zu sprechen.',
            'لا، بعض الأطفال يبدؤون الكلام متأخّرين قليلاً فقط.',
          ),
          DialogueLine(
            'Nour',
            'Manchmal mischt er beide Sprachen in einem Satz.',
            'أحياناً يخلط اللغتين في جملة واحدة.',
          ),
          DialogueLine(
            'Erzieherin',
            'Das geht vorbei. Lesen Sie ihm in beiden Sprachen vor, das hilft sehr.',
            'هذا يزول. اقرآ له باللغتين، فذلك يساعد كثيراً.',
          ),
          DialogueLine(
            'Nour',
            'Jetzt bin ich beruhigt. Dürfte ich einmal ein arabisches Lied mit der Gruppe singen?',
            'الآن اطمأننت. هل يمكنني أن أغنّي مرّة أغنية عربية مع المجموعة؟',
          ),
        ],
        phrases: [
          Phrase(
            'Mit meinem Vater rede ich nur in unserer Muttersprache.',
            'مع أبي لا أتكلّم إلا بلغتنا الأمّ.',
          ),
          Phrase(
            'Sie versteht alles, antwortet aber auf Deutsch.',
            'تفهم كل شيء، لكنها تجيب بالألمانية.',
          ),
          Phrase(
            'Kinder lernen Sprachen spielend.',
            'يتعلّم الأطفال اللغات باللعب.',
          ),
          Phrase(
            'In welcher Sprache träumst du eigentlich?',
            'بأي لغة تحلم في الحقيقة؟',
          ),
          Phrase(
            'Mir fällt das deutsche Wort gerade nicht ein.',
            'لا أتذكّر الكلمة الألمانية الآن.',
          ),
          Phrase(
            'Samstags besucht er die arabische Schule.',
            'أيام السبت يذهب إلى المدرسة العربية.',
          ),
          Phrase(
            'Schreiben kann ich in dieser Sprache leider nicht.',
            'لا أستطيع أن أكتب بهذه اللغة مع الأسف.',
          ),
          Phrase(
            'Mehrere Sprachen zu können ist ein Schatz.',
            'معرفة عدّة لغات كنز.',
          ),
          Phrase(
            'Zwischen den Geschwistern wird nur Deutsch gesprochen.',
            'بين الإخوة لا تُستعمل إلا الألمانية.',
          ),
          Phrase(
            'Man sollte ein Kind nie zum Sprechen zwingen.',
            'لا يجب أبداً إجبار طفل على الكلام.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Sprachen werden in Ihrer Familie gesprochen?',
            'أي لغات تُستعمل في عائلتك؟',
          ),
          Phrase(
            'In welcher Sprache zählen oder schimpfen Sie?',
            'بأي لغة تعدّ أو تغضب؟',
          ),
          Phrase(
            'Ab wann sollten Kinder eine Fremdsprache lernen?',
            'متى يجب أن يبدأ الأطفال تعلّم لغة أجنبية؟',
          ),
          Phrase(
            'Welche Sprache klingt für Sie am schönsten?',
            'أي لغة لها أجمل صوت في رأيك؟',
          ),
          Phrase(
            'Was geht verloren, wenn man seine Muttersprache vergisst?',
            'ماذا يضيع عندما ينسى المرء لغته الأمّ؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-dialects',
    titleGerman: 'Dialekte verstehen',
    title: 'فهم اللهجات',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Bäuerin',
            'Grüß Gott! Magst eine Brezn und eine Halbe?',
            'أهلاً! هل تريد كعكة مملّحة وكأساً كبيراً؟',
          ),
          DialogueLine(
            'Malik',
            'Entschuldigung, ich habe Sie nicht verstanden. Was ist eine Halbe?',
            'عفواً، لم أفهمك. ما معنى «هالبه»؟',
          ),
          DialogueLine(
            'Bäuerin',
            'Ein halber Liter Bier. Woanders in Deutschland sagt man das nicht.',
            'نصف لتر من البيرة. في مناطق أخرى من ألمانيا لا يقولون ذلك.',
          ),
          DialogueLine(
            'Malik',
            'Ach so! Im Deutschkurs haben wir das nicht gelernt. Ich nehme lieber ein Wasser.',
            'آه فهمت! لم نتعلّم ذلك في دورة الألمانية. أفضّل الماء.',
          ),
          DialogueLine(
            'Bäuerin',
            'Gern. Verstehst du denn die Leute im Dorf?',
            'تفضّل. وهل تفهم الناس في القرية؟',
          ),
          DialogueLine(
            'Malik',
            'Die Jungen schon, aber wenn die Alten schnell reden, verstehe ich nur die Hälfte.',
            'الشباب نعم، لكن عندما يتكلّم الكبار بسرعة لا أفهم إلا النصف.',
          ),
          DialogueLine(
            'Bäuerin',
            'Das geht den Leuten aus Hamburg genauso!',
            'يحدث ذلك لأهل هامبورغ أيضاً!',
          ),
          DialogueLine(
            'Malik',
            'Das beruhigt mich. Bringen Sie mir jede Woche ein neues Wort bei?',
            'هذا يطمئنني. هل تعلّمينني كل أسبوع كلمة جديدة؟',
          ),
        ],
        phrases: [
          Phrase(
            'In jeder Region redet man anders.',
            'في كل منطقة يتكلّم الناس بشكل مختلف.',
          ),
          Phrase(
            'Können Sie bitte Hochdeutsch sprechen?',
            'هل تستطيعين أن تتكلّمي الألمانية الفصحى من فضلك؟',
          ),
          Phrase(
            'Man hört sofort, woher er kommt.',
            'يُعرف فوراً من كلامه من أين أتى.',
          ),
          Phrase(
            'Dieser Ausdruck steht in keinem Wörterbuch.',
            'هذا التعبير لا يوجد في أي قاموس.',
          ),
          Phrase('Mein Akzent stört niemanden.', 'لهجتي لا تزعج أحداً.'),
          Phrase(
            'Im Norden sagt man den ganzen Tag „Moin“.',
            'في الشمال يقولون «موين» طوال اليوم.',
          ),
          Phrase(
            'Für mich klingt das fast wie eine andere Sprache.',
            'يبدو لي ذلك تقريباً كلغة أخرى.',
          ),
          Phrase(
            'Im Fernsehen wird deutlicher gesprochen.',
            'في التلفاز يكون الكلام أوضح.',
          ),
          Phrase(
            'Meine Oma sprach nur Dialekt mit uns.',
            'كانت جدّتي تتكلّم معنا باللهجة فقط.',
          ),
          Phrase(
            'Je länger ich hier lebe, desto mehr verstehe ich.',
            'كلّما عشت هنا أطول فهمت أكثر.',
          ),
        ],
        questions: [
          Phrase(
            'Gibt es in Ihrer Sprache viele Dialekte?',
            'هل توجد لهجات كثيرة في لغتك؟',
          ),
          Phrase(
            'Welches deutsche Wort mögen Sie besonders?',
            'أي كلمة ألمانية تحبّها كثيراً؟',
          ),
          Phrase(
            'Was tun Sie, wenn Sie jemanden nicht verstehen?',
            'ماذا تفعل إذا لم تفهم أحداً؟',
          ),
          Phrase(
            'Sollten Kinder in der Schule Dialekt sprechen dürfen?',
            'هل يجب أن يُسمح للأطفال بالكلام باللهجة في المدرسة؟',
          ),
          Phrase(
            'Haben Sie Ihren Akzent schon einmal verstecken wollen?',
            'هل أردت ذات مرّة أن تخفي لهجتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-exam-prep',
    titleGerman: 'Vor der Prüfung',
    title: 'قبل الامتحان',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Lehrerin',
            'In zwei Wochen ist Ihre Prüfung, Hassan. Wie fühlen Sie sich?',
            'امتحانك بعد أسبوعين يا حسن. كيف تشعر؟',
          ),
          DialogueLine(
            'Hassan',
            'Beim Lesen sicher, aber vor dem Sprechen habe ich Respekt.',
            'في القراءة أنا مطمئن، لكن الكلام يقلقني.',
          ),
          DialogueLine(
            'Lehrerin',
            'Was genau macht Ihnen Sorgen?',
            'ما الذي يقلقك بالضبط؟',
          ),
          DialogueLine(
            'Hassan',
            'Dass mir plötzlich die Wörter fehlen und ich nichts mehr sagen kann.',
            'أن تنقصني الكلمات فجأة ولا أستطيع أن أقول شيئاً.',
          ),
          DialogueLine(
            'Lehrerin',
            'Dann beschreiben Sie das Wort einfach. Niemand erwartet perfektes Deutsch.',
            'حينها اشرح الكلمة ببساطة. لا أحد ينتظر ألمانية كاملة.',
          ),
          DialogueLine(
            'Hassan',
            'Darf ich in der Vorbereitungszeit Notizen machen?',
            'هل يجوز أن أكتب ملاحظات في وقت التحضير؟',
          ),
          DialogueLine(
            'Lehrerin',
            'Ja, aber nur Stichwörter. Wer ganze Sätze abliest, bekommt weniger Punkte.',
            'نعم، لكن كلمات أساسية فقط. من يقرأ جملاً كاملة يحصل على نقاط أقل.',
          ),
          DialogueLine(
            'Hassan',
            'Könnten wir das Gespräch nächste Woche noch einmal üben?',
            'هل يمكننا أن نتدرّب على المحادثة مرّة أخرى الأسبوع القادم؟',
          ),
        ],
        phrases: [
          Phrase(
            'Ich wiederhole jeden Tag dreißig Wörter.',
            'أراجع كل يوم ثلاثين كلمة.',
          ),
          Phrase(
            'Zuerst lese ich die Aufgabe in Ruhe durch.',
            'أولاً أقرأ السؤال بهدوء.',
          ),
          Phrase(
            'Die Zeit war beim Schreiben knapp.',
            'كان الوقت ضيّقاً في الكتابة.',
          ),
          Phrase(
            'Beim ersten Versuch bin ich durchgefallen.',
            'رسبت في المحاولة الأولى.',
          ),
          Phrase(
            'Jeden Teil kann man einzeln wiederholen.',
            'يمكن إعادة كل جزء وحده.',
          ),
          Phrase(
            'Am Abend davor lerne ich nichts mehr.',
            'في المساء الذي قبله لا أدرس شيئاً.',
          ),
          Phrase('Vergiss deinen Ausweis nicht!', 'لا تنسَ بطاقة هويتك!'),
          Phrase(
            'Meine Partnerin in der Prüfung war sehr nett.',
            'كانت شريكتي في الامتحان لطيفة جداً.',
          ),
          Phrase(
            'Das Ergebnis erfahre ich in vier Wochen.',
            'أعرف النتيجة بعد أربعة أسابيع.',
          ),
          Phrase('Ich habe mit einer Zwei bestanden!', 'نجحت بدرجة جيد!'),
        ],
        questions: [
          Phrase(
            'Welcher Teil einer Sprachprüfung ist für Sie am schwersten?',
            'أي جزء من امتحان اللغة هو الأصعب عندك؟',
          ),
          Phrase('Wie lernen Sie neue Wörter?', 'كيف تتعلّم كلمات جديدة؟'),
          Phrase(
            'Wofür brauchen Sie ein Zertifikat?',
            'لماذا تحتاج إلى شهادة؟',
          ),
          Phrase(
            'Welchen Tipp würden Sie anderen Lernenden geben?',
            'أي نصيحة تعطيها لمتعلّمين آخرين؟',
          ),
          Phrase(
            'Zeigen Prüfungen wirklich, was jemand kann?',
            'هل تبيّن الامتحانات حقاً ما يستطيعه المرء؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-giving-talk',
    titleGerman: 'Eine Präsentation halten',
    title: 'تقديم عرض',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Teilnehmerin',
            'Vielen Dank für deinen Vortrag, Walid! Das Thema hat mir gut gefallen.',
            'شكراً جزيلاً على عرضك يا وليد! أعجبني الموضوع كثيراً.',
          ),
          DialogueLine(
            'Walid',
            'Danke! War ich nicht zu schnell?',
            'شكراً! ألم أكن سريعاً أكثر من اللازم؟',
          ),
          DialogueLine(
            'Teilnehmerin',
            'Am Anfang ein wenig, danach konnte ich dir gut folgen.',
            'في البداية قليلاً، وبعد ذلك استطعت أن أتابعك جيداً.',
          ),
          DialogueLine(
            'Walid',
            'Ich war so nervös, dass meine Hände gezittert haben.',
            'كنت متوتّراً حتى ارتجفت يداي.',
          ),
          DialogueLine(
            'Teilnehmerin',
            'Das hat man nicht gemerkt. Besonders interessant fand ich das Beispiel aus deiner Heimat.',
            'لم يُلاحَظ ذلك. وأعجبني خصوصاً المثال من بلدك.',
          ),
          DialogueLine(
            'Walid',
            'Das freut mich. Hast du noch eine Frage dazu?',
            'يسعدني ذلك. هل عندك سؤال آخر عنه؟',
          ),
          DialogueLine(
            'Teilnehmerin',
            'Ja: Würdest du selbst einen ganzen Monat ohne Geld leben wollen?',
            'نعم: هل تريد أنت أن تعيش شهراً كاملاً بلا مال؟',
          ),
          DialogueLine(
            'Walid',
            'Einen Monat nicht, aber eine Woche würde ich gern ausprobieren.',
            'شهراً لا، لكنني أودّ أن أجرّب أسبوعاً.',
          ),
        ],
        phrases: [
          Phrase(
            'In meinem Vortrag geht es um das Thema Wohnen.',
            'عرضي عن موضوع السكن.',
          ),
          Phrase(
            'Zuerst möchte ich von meinen Erfahrungen erzählen.',
            'أريد أولاً أن أحكي عن تجاربي.',
          ),
          Phrase(
            'Danach spreche ich über Vor- und Nachteile.',
            'بعد ذلك أتحدّث عن الإيجابيات والسلبيات.',
          ),
          Phrase(
            'Ein großer Vorteil ist die Freiheit.',
            'من الإيجابيات الكبيرة الحرّية.',
          ),
          Phrase(
            'Zum Schluss sage ich Ihnen meine Meinung.',
            'في الختام أقول لكم رأيي.',
          ),
          Phrase('Vielen Dank fürs Zuhören!', 'شكراً جزيلاً على الاستماع!'),
          Phrase('Haben Sie noch Fragen?', 'هل عندكم أسئلة أخرى؟'),
          Phrase(
            'Auf dieser Folie sehen Sie eine Statistik.',
            'في هذه الشريحة ترون إحصائية.',
          ),
          Phrase(
            'Bitte schau die Zuhörer an, nicht den Zettel.',
            'انظر إلى المستمعين من فضلك لا إلى الورقة.',
          ),
          Phrase(
            'Entschuldigung, ich habe den Faden verloren.',
            'عفواً، ضاعت مني الفكرة.',
          ),
        ],
        questions: [
          Phrase(
            'Sprechen Sie gern vor vielen Leuten?',
            'هل تحبّ الكلام أمام ناس كثيرين؟',
          ),
          Phrase(
            'Über welches Thema könnten Sie sofort zehn Minuten reden?',
            'عن أي موضوع تستطيع أن تتكلّم حالاً عشر دقائق؟',
          ),
          Phrase('Was machen Sie gegen Nervosität?', 'ماذا تفعل ضدّ التوتّر؟'),
          Phrase(
            'Was macht einen Vortrag langweilig?',
            'ما الذي يجعل العرض مملاً؟',
          ),
          Phrase(
            'Wie gibt man Kritik, ohne jemanden zu verletzen?',
            'كيف ننتقد من غير أن نجرح أحداً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-family-rules',
    titleGerman: 'Regeln für Jugendliche',
    title: 'قواعد للمراهقين',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Sohn',
            'Mama, darf ich am Samstag bis Mitternacht auf die Party?',
            'ماما، هل يُسمح لي يوم السبت بالبقاء في الحفلة حتى منتصف الليل؟',
          ),
          DialogueLine(
            'Frau Rahimi',
            'Du kennst die Regel: Mit fünfzehn bist du um zehn zu Hause.',
            'تعرف القاعدة: في الخامسة عشرة تكون في البيت في العاشرة.',
          ),
          DialogueLine(
            'Sohn',
            'Aber alle anderen dürfen länger! Das ist total ungerecht.',
            'لكن كل الآخرين يُسمح لهم بأكثر! هذا ظلم حقاً.',
          ),
          DialogueLine(
            'Frau Rahimi',
            'Wer sind denn alle? Und wie kommst du so spät nach Hause?',
            'ومن هم الكل؟ وكيف تعود إلى البيت في وقت متأخّر هكذا؟',
          ),
          DialogueLine(
            'Sohn',
            'Der Vater von Emil holt uns ab. Du kannst ihn gern anrufen.',
            'والد إيميل يأخذنا. تستطيعين أن تتصلي به.',
          ),
          DialogueLine(
            'Frau Rahimi',
            'Das mache ich auch. Sagen wir elf Uhr, wenn du bis dahin dein Zimmer aufräumst.',
            'وسأفعل ذلك. لنقل الحادية عشرة إذا رتّبت غرفتك قبل ذلك.',
          ),
          DialogueLine(
            'Sohn',
            'Halb zwölf? Ich räume auch die Küche auf!',
            'الحادية عشرة والنصف؟ وسأرتّب المطبخ أيضاً!',
          ),
          DialogueLine(
            'Frau Rahimi',
            'Elf Uhr, und dein Handy bleibt an. Das ist mein letztes Wort.',
            'الحادية عشرة، وهاتفك يبقى مفتوحاً. هذه كلمتي الأخيرة.',
          ),
        ],
        phrases: [
          Phrase(
            'Früher waren die Eltern viel strenger.',
            'في الماضي كان الآباء أشدّ بكثير.',
          ),
          Phrase(
            'Ihr behandelt mich wie ein kleines Kind!',
            'تعاملانني كطفل صغير!',
          ),
          Phrase(
            'Vertrauen muss man sich verdienen.',
            'الثقة يجب أن يستحقّها المرء.',
          ),
          Phrase(
            'Solange du hier wohnst, gelten unsere Regeln.',
            'ما دمت تسكن هنا فقواعدنا سارية.',
          ),
          Phrase('Lass uns in Ruhe darüber sprechen.', 'لنتحدّث في ذلك بهدوء.'),
          Phrase(
            'Er diskutiert über jede Kleinigkeit.',
            'يجادل في كل شيء صغير.',
          ),
          Phrase(
            'Ich mache mir eben Sorgen um dich.',
            'أنا قلقة عليك، هذا كل ما في الأمر.',
          ),
          Phrase(
            'In diesem Alter sind Freunde wichtiger als die Familie.',
            'في هذه السنّ الأصدقاء أهمّ من العائلة.',
          ),
          Phrase(
            'Wer zu spät kommt, bleibt am nächsten Wochenende zu Hause.',
            'من يتأخّر يبقى في البيت في العطلة القادمة.',
          ),
          Phrase(
            'Mit Lob erreicht man mehr als mit Strafen.',
            'بالمدح نحقّق أكثر من العقاب.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Regeln gab es in Ihrer Familie, als Sie jung waren?',
            'أي قواعد كانت في عائلتك وأنت صغير؟',
          ),
          Phrase('Waren Ihre Eltern streng?', 'هل كان والداك صارمين؟'),
          Phrase(
            'Was sollte ein Fünfzehnjähriger schon allein entscheiden dürfen?',
            'ماذا يجب أن يُسمح لمن عمره خمس عشرة سنة أن يقرّره وحده؟',
          ),
          Phrase(
            'Worüber streiten Eltern und Jugendliche am meisten?',
            'علامَ يتخاصم الآباء والمراهقون أكثر؟',
          ),
          Phrase('Halten Sie Strafen für sinnvoll?', 'هل ترى أن العقاب مفيد؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-pocket-money',
    titleGerman: 'Taschengeld',
    title: 'مصروف الجيب',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Großvater',
            'Zohra, ich habe Adam zwanzig Euro gegeben. Er wollte ein Spiel kaufen.',
            'زهرة، أعطيت آدم عشرين يورو. أراد أن يشتري لعبة.',
          ),
          DialogueLine(
            'Zohra',
            'Papa, er bekommt doch sein Taschengeld! Er soll lernen zu sparen.',
            'يا أبي، هو يحصل على مصروفه! عليه أن يتعلّم الادّخار.',
          ),
          DialogueLine(
            'Großvater',
            'Fünf Euro in der Woche sind doch nicht viel.',
            'خمسة يورو في الأسبوع ليست كثيرة.',
          ),
          DialogueLine(
            'Zohra',
            'Für einen Zehnjährigen reicht das. Seine Kleidung und das Schulessen bezahlen ja wir.',
            'هذا يكفي من عمره عشر سنوات. فنحن ندفع ثمن ملابسه وطعام المدرسة.',
          ),
          DialogueLine(
            'Großvater',
            'Als ich klein war, musste ich für jede Münze arbeiten.',
            'عندما كنت صغيراً كان عليّ أن أعمل من أجل كل قطعة نقد.',
          ),
          DialogueLine(
            'Zohra',
            'Siehst du! Und deshalb kannst du heute gut mit Geld umgehen.',
            'أرأيت! ولذلك تعرف اليوم كيف تتصرّف في المال.',
          ),
          DialogueLine(
            'Großvater',
            'Du hast ja recht. Soll ich das Geld zurücknehmen?',
            'أنت على حقّ. هل أسترجع المال؟',
          ),
          DialogueLine(
            'Zohra',
            'Nein, aber er könnte dir dafür im Garten helfen.',
            'لا، لكنه يستطيع أن يساعدك في الحديقة مقابل ذلك.',
          ),
        ],
        phrases: [
          Phrase(
            'Am Monatsende ist sein Geld immer weg.',
            'في آخر الشهر يكون ماله قد انتهى دائماً.',
          ),
          Phrase(
            'Sie spart auf ein neues Skateboard.',
            'تدّخر من أجل لوح تزلّج جديد.',
          ),
          Phrase(
            'Für gute Noten gibt es bei uns kein Geld.',
            'عندنا لا مال مقابل الدرجات الجيدة.',
          ),
          Phrase(
            'Kinder müssen auch Fehler machen dürfen.',
            'يجب أن يُسمح للأطفال بالخطأ أيضاً.',
          ),
          Phrase(
            'Mit zwölf bekam ich mein erstes Konto.',
            'في الثانية عشرة حصلت على أول حساب.',
          ),
          Phrase(
            'Er hat sein ganzes Geld für Süßigkeiten ausgegeben.',
            'أنفق كل ماله على الحلويات.',
          ),
          Phrase('Den Rest legen wir zur Seite.', 'الباقي نضعه جانباً.'),
          Phrase(
            'Meine Tochter verdient sich etwas mit Babysitten dazu.',
            'ابنتي تكسب شيئاً إضافياً من رعاية الأطفال.',
          ),
          Phrase(
            'Wir geben jedem Kind gleich viel.',
            'نعطي كل طفل المبلغ نفسه.',
          ),
          Phrase(
            'Geld allein macht nicht glücklich.',
            'المال وحده لا يصنع السعادة.',
          ),
        ],
        questions: [
          Phrase(
            'Haben Sie als Kind Taschengeld bekommen?',
            'هل كنت تحصل على مصروف وأنت طفل؟',
          ),
          Phrase(
            'Wofür haben Sie Ihr erstes eigenes Geld ausgegeben?',
            'علامَ أنفقت أول مال لك؟',
          ),
          Phrase(
            'Sollten Kinder zu Hause für Hilfe bezahlt werden?',
            'هل يجب أن يُدفع للأطفال مقابل المساعدة في البيت؟',
          ),
          Phrase(
            'Sparen Sie gerade auf etwas Bestimmtes?',
            'هل تدّخر الآن من أجل شيء معيّن؟',
          ),
          Phrase(
            'Was sollten Kinder in der Schule über Geld lernen?',
            'ماذا يجب أن يتعلّم الأطفال في المدرسة عن المال؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-nursery-place',
    titleGerman: 'Ein Platz in der Kita',
    title: 'مكان في الروضة',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Leiterin',
            'Guten Tag, Herr Diab. Sie suchen einen Platz für Ihre Tochter?',
            'طاب يومك يا سيد دياب. تبحث عن مكان لابنتك؟',
          ),
          DialogueLine(
            'Herr Diab',
            'Ja, dringend. Meine Frau fängt im September wieder an zu arbeiten.',
            'نعم، الأمر مستعجل. زوجتي تعود إلى العمل في سبتمبر.',
          ),
          DialogueLine(
            'Leiterin',
            'Wir haben leider eine lange Warteliste. Wie alt ist die Kleine?',
            'عندنا قائمة انتظار طويلة مع الأسف. كم عمر الصغيرة؟',
          ),
          DialogueLine(
            'Herr Diab',
            'Sie wird im August zwei. Wir haben uns schon vor einem Jahr angemeldet.',
            'تبلغ سنتين في أغسطس. وقد سجّلنا قبل سنة.',
          ),
          DialogueLine(
            'Leiterin',
            'Stimmt, hier steht Ihr Name. Bräuchten Sie einen Ganztagsplatz?',
            'صحيح، اسمك مكتوب هنا. هل تحتاجون إلى مكان لليوم كلّه؟',
          ),
          DialogueLine(
            'Herr Diab',
            'Bis fünfzehn Uhr wäre genug. Ich kann sie dann abholen.',
            'حتى الثالثة يكفي. أستطيع أن آخذها حينها.',
          ),
          DialogueLine(
            'Leiterin',
            'Das macht es einfacher. Vormittags wird vielleicht ein Platz frei.',
            'هذا يسهّل الأمر. ربما يفرغ مكان في الصباح.',
          ),
          DialogueLine(
            'Herr Diab',
            'Das wäre wunderbar! Wann könnten Sie uns Bescheid geben?',
            'سيكون ذلك رائعاً! متى تستطيعين أن تخبرينا؟',
          ),
        ],
        phrases: [
          Phrase(
            'In den ersten Tagen bleibe ich mit in der Gruppe.',
            'في الأيام الأولى أبقى معها في المجموعة.',
          ),
          Phrase(
            'Beim Abschied weint er jedes Mal.',
            'يبكي كل مرّة عند الوداع.',
          ),
          Phrase(
            'Wie viele Kinder betreut eine Erzieherin?',
            'كم طفلاً ترعى المربّية الواحدة؟',
          ),
          Phrase(
            'Mittags schlafen die Kleinen zwei Stunden.',
            'ظهراً ينام الصغار ساعتين.',
          ),
          Phrase(
            'Wechselkleidung liegt in ihrem Fach.',
            'ملابس التغيير في رفّها.',
          ),
          Phrase('Wer darf Ihr Kind abholen?', 'من يُسمح له بأن يأخذ طفلك؟'),
          Phrase(
            'Mit Fieber muss sie zu Hause bleiben.',
            'إذا كانت عندها حرارة يجب أن تبقى في البيت.',
          ),
          Phrase(
            'Die Gebühren richten sich nach dem Einkommen.',
            'الرسوم حسب الدخل.',
          ),
          Phrase(
            'Dort hat er schnell Deutsch gelernt.',
            'تعلّم الألمانية هناك بسرعة.',
          ),
          Phrase(
            'Meine Eltern passen freitags auf ihn auf.',
            'والداي يعتنيان به أيام الجمعة.',
          ),
        ],
        questions: [
          Phrase(
            'Wer betreut in Ihrer Heimat kleine Kinder?',
            'من يرعى الأطفال الصغار في بلدك؟',
          ),
          Phrase(
            'Ab welchem Alter sollten Kinder in die Kita gehen?',
            'من أي سنّ يجب أن يذهب الأطفال إلى الروضة؟',
          ),
          Phrase(
            'Sollten Kitas für alle kostenlos sein?',
            'هل يجب أن تكون الروضة مجانية للجميع؟',
          ),
          Phrase(
            'Wie teilen sich Eltern bei Ihnen die Arbeit mit den Kindern?',
            'كيف يتقاسم الوالدان عندكم رعاية الأطفال؟',
          ),
          Phrase(
            'Woran erinnern Sie sich aus Ihrer Zeit im Kindergarten?',
            'ماذا تتذكّر من أيام الروضة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-school-choice',
    titleGerman: 'Welche Schule passt?',
    title: 'أي مدرسة تناسب؟',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Lehrer',
            'Frau Osman, Ihr Sohn kommt im Sommer auf eine neue Schule. Haben Sie schon eine Idee?',
            'سيدة عثمان، ابنك ينتقل في الصيف إلى مدرسة جديدة. هل عندك فكرة؟',
          ),
          DialogueLine(
            'Frau Osman',
            'Ehrlich gesagt verstehe ich das deutsche Schulsystem nicht ganz.',
            'بصراحة لا أفهم نظام المدارس الألماني تماماً.',
          ),
          DialogueLine(
            'Lehrer',
            'Das geht vielen so. Nach der vierten Klasse gibt es verschiedene Schulen.',
            'يحدث ذلك لكثيرين. بعد الصفّ الرابع توجد مدارس مختلفة.',
          ),
          DialogueLine(
            'Frau Osman',
            'Und wenn er sich später anders entscheidet?',
            'وإذا غيّر رأيه فيما بعد؟',
          ),
          DialogueLine(
            'Lehrer',
            'Man kann später wechseln. Auf der Gesamtschule bleiben alle Möglichkeiten offen.',
            'يمكن التغيير فيما بعد. وفي المدرسة الشاملة تبقى كل الإمكانيات مفتوحة.',
          ),
          DialogueLine(
            'Frau Osman',
            'Das klingt gut. Er ist stark in Mathe, aber beim Schreiben braucht er noch Zeit.',
            'يبدو ذلك جيداً. هو قويّ في الرياضيات، لكنه يحتاج إلى وقت في الكتابة.',
          ),
          DialogueLine(
            'Lehrer',
            'Genau deshalb würde ich sie Ihnen empfehlen. Besuchen Sie doch den Tag der offenen Tür!',
            'لهذا بالذات أنصحك بها. زوري المدرسة في يوم الأبواب المفتوحة!',
          ),
          DialogueLine(
            'Frau Osman',
            'Gern, und mein Sohn kommt mit. Er soll schließlich mitentscheiden.',
            'بكل سرور، وابني يأتي معي. فعليه أن يشارك في القرار.',
          ),
        ],
        phrases: [
          Phrase(
            'Er geht jeden Morgen gern zur Schule.',
            'يذهب إلى المدرسة كل صباح بسرور.',
          ),
          Phrase(
            'Nach der zehnten Klasse kann man eine Lehre beginnen.',
            'بعد الصفّ العاشر يمكن بدء تكوين مهني.',
          ),
          Phrase('Ihre Noten sind besser geworden.', 'تحسّنت درجاتها.'),
          Phrase(
            'In dieser Klasse sind einunddreißig Schüler.',
            'في هذا الصفّ واحد وثلاثون تلميذاً.',
          ),
          Phrase(
            'Mit dem Abitur darf man studieren.',
            'بشهادة الثانوية يُسمح بالدراسة الجامعية.',
          ),
          Phrase(
            'Jedes Kind lernt in seinem eigenen Tempo.',
            'كل طفل يتعلّم بسرعته الخاصة.',
          ),
          Phrase(
            'Nachmittags bekommt er kostenlos Nachhilfe.',
            'بعد الظهر يحصل على دروس دعم مجانية.',
          ),
          Phrase(
            'Der Schulweg sollte nicht zu lang sein.',
            'يجب ألا يكون الطريق إلى المدرسة طويلاً جداً.',
          ),
          Phrase(
            'Sie wird von den Lehrern gut unterstützt.',
            'يدعمها المعلّمون جيداً.',
          ),
          Phrase(
            'Druck macht Kinder nur krank.',
            'الضغط لا يفعل إلا أن يُمرض الأطفال.',
          ),
        ],
        questions: [
          Phrase('Welche Schulen haben Sie besucht?', 'أي مدارس درست فيها؟'),
          Phrase(
            'Wie lange lernen in Ihrer Heimat alle Kinder zusammen?',
            'كم سنة يدرس كل الأطفال معاً في بلدك؟',
          ),
          Phrase(
            'Was macht einen guten Lehrer aus?',
            'ما الذي يجعل المعلّم جيداً؟',
          ),
          Phrase(
            'Sollte es in der Schule Noten geben?',
            'هل يجب أن تكون هناك درجات في المدرسة؟',
          ),
          Phrase(
            'Welches Schulfach hat Ihnen im Leben am meisten geholfen?',
            'أي مادة مدرسية أفادتك أكثر في حياتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-grandma-help',
    titleGerman: 'Oma braucht Hilfe',
    title: 'الجدّة تحتاج إلى مساعدة',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Schwester',
            'Fares, Oma ist gestern wieder in der Küche gestürzt.',
            'فارس، سقطت جدّتنا أمس مرّة أخرى في المطبخ.',
          ),
          DialogueLine(
            'Fares',
            'Schon wieder? Ist sie verletzt?',
            'مرّة أخرى؟ هل أُصيبت؟',
          ),
          DialogueLine(
            'Schwester',
            'Nur ein blauer Arm. Aber sie kann nicht länger allein wohnen.',
            'ذراعها زرقاء فقط. لكنها لا تستطيع أن تسكن وحدها بعد الآن.',
          ),
          DialogueLine(
            'Fares',
            'In ein Heim möchte sie auf keinen Fall. Das hat sie oft gesagt.',
            'لا تريد أبداً أن تذهب إلى دار المسنّين. قالت ذلك كثيراً.',
          ),
          DialogueLine(
            'Schwester',
            'Ich weiß. Deshalb habe ich an einen Pflegedienst gedacht, der zweimal täglich kommt.',
            'أعرف. لذلك فكّرت في خدمة رعاية تأتي مرّتين في اليوم.',
          ),
          DialogueLine(
            'Fares',
            'Und abends könnten wir uns abwechseln. Ich übernehme Montag bis Mittwoch.',
            'ومساءً يمكننا أن نتناوب. أنا آخذ من الاثنين إلى الأربعاء.',
          ),
          DialogueLine(
            'Schwester',
            'Danke, das hilft sehr. Jemand müsste auch die Teppiche wegnehmen, damit sie nicht stolpert.',
            'شكراً، هذا يساعد كثيراً. ويجب أن يبعد أحد السجّاد حتى لا تتعثّر.',
          ),
          DialogueLine(
            'Fares',
            'Das mache ich am Wochenende. Aber zuerst fragen wir sie selbst!',
            'سأفعل ذلك في عطلة نهاية الأسبوع. لكن نسألها هي أولاً!',
          ),
        ],
        phrases: [
          Phrase(
            'Mein Großvater wird von einer Pflegerin betreut.',
            'ترعى جدّي ممرّضة.',
          ),
          Phrase(
            'Er vergisst in letzter Zeit vieles.',
            'ينسى أشياء كثيرة في الفترة الأخيرة.',
          ),
          Phrase(
            'Ich begleite sie zu allen Untersuchungen.',
            'أرافقها إلى كل الفحوص.',
          ),
          Phrase(
            'Die Pflegekasse bezahlt einen Teil der Kosten.',
            'يدفع تأمين الرعاية جزءاً من التكاليف.',
          ),
          Phrase('Sie freut sich über jeden Besuch.', 'تفرح بكل زيارة.'),
          Phrase(
            'Im Alter braucht man manchmal Unterstützung.',
            'في الكبر يحتاج المرء أحياناً إلى دعم.',
          ),
          Phrase(
            'Er will niemandem zur Last fallen.',
            'لا يريد أن يكون عبئاً على أحد.',
          ),
          Phrase(
            'Wir haben im Bad Griffe anbringen lassen.',
            'ركّبنا مقابض في الحمّام.',
          ),
          Phrase('Pflege kostet viel Kraft.', 'الرعاية تتطلّب جهداً كبيراً.'),
          Phrase('Von ihr habe ich das Kochen gelernt.', 'تعلّمت منها الطبخ.'),
        ],
        questions: [
          Phrase(
            'Wer kümmert sich in Ihrer Heimat um alte Menschen?',
            'من يهتمّ بكبار السن في بلدك؟',
          ),
          Phrase(
            'Wie möchten Sie leben, wenn Sie achtzig sind?',
            'كيف تريد أن تعيش عندما تبلغ الثمانين؟',
          ),
          Phrase(
            'Was halten Sie von Altersheimen?',
            'ما رأيك في دور المسنّين؟',
          ),
          Phrase(
            'Was haben Sie von Ihren Großeltern gelernt?',
            'ماذا تعلّمت من جدّيك؟',
          ),
          Phrase(
            'Könnten Sie sich vorstellen, als Pflegekraft zu arbeiten?',
            'هل تتخيّل أن تعمل في رعاية المسنّين؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-planning-wedding',
    titleGerman: 'Eine Hochzeit vorbereiten',
    title: 'التحضير لعرس',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Lisa',
            'Adil, wir müssen endlich entscheiden, wie viele Gäste kommen.',
            'عادل، يجب أن نقرّر أخيراً كم ضيفاً سيأتي.',
          ),
          DialogueLine(
            'Adil',
            'Meine Familie allein sind hundertzwanzig Personen.',
            'عائلتي وحدها مئة وعشرون شخصاً.',
          ),
          DialogueLine(
            'Lisa',
            'Hundertzwanzig? Ich hatte an ein kleines Fest mit vierzig Leuten gedacht!',
            'مئة وعشرون؟ كنت أفكّر في احتفال صغير بأربعين شخصاً!',
          ),
          DialogueLine(
            'Adil',
            'Wenn ich meine Cousins nicht einlade, sind sie jahrelang beleidigt.',
            'إذا لم أدعُ أبناء عمّي بقوا غاضبين سنوات.',
          ),
          DialogueLine(
            'Lisa',
            'Dann feiern wir eben zweimal: klein im Standesamt und groß im Sommer.',
            'إذن نحتفل مرّتين: احتفال صغير في مكتب الزواج وكبير في الصيف.',
          ),
          DialogueLine(
            'Adil',
            'Das ist die beste Idee des Tages! Und die Musik?',
            'هذه أفضل فكرة اليوم! والموسيقى؟',
          ),
          DialogueLine(
            'Lisa',
            'Bis elf eine Band, danach deine Lieder. Aber das Kleid suche ich allein aus.',
            'حتى الحادية عشرة فرقة موسيقية، وبعدها أغانيك. لكن الفستان أختاره وحدي.',
          ),
          DialogueLine(
            'Adil',
            'Einverstanden. Dafür kümmere ich mich um das Essen.',
            'موافق. وأنا أهتمّ بالطعام مقابل ذلك.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Trauung findet im Rathaus statt.',
            'يتمّ عقد الزواج في البلدية.',
          ),
          Phrase(
            'Für den Saal müssen wir jetzt schon eine Anzahlung leisten.',
            'يجب أن ندفع الآن دفعة مسبقة للقاعة.',
          ),
          Phrase(
            'Statt Geschenken wünschen wir uns Geld für die Reise.',
            'بدل الهدايا نتمنى مالاً للرحلة.',
          ),
          Phrase('Wer sitzt neben wem?', 'من يجلس بجانب من؟'),
          Phrase(
            'Meine beste Freundin ist Trauzeugin.',
            'صديقتي المقرّبة شاهدة على الزواج.',
          ),
          Phrase(
            'Alle Einladungen sind schon verschickt worden.',
            'أُرسلت كل الدعوات.',
          ),
          Phrase('Bei der Rede musste ich weinen.', 'بكيت عند الكلمة.'),
          Phrase(
            'Traditionell tanzt zuerst das Brautpaar.',
            'حسب التقاليد يرقص العروسان أولاً.',
          ),
          Phrase(
            'Wir möchten uns nicht verschulden.',
            'لا نريد أن نقع في الديون.',
          ),
          Phrase(
            'Es muss nicht alles perfekt sein.',
            'ليس من الضروري أن يكون كل شيء كاملاً.',
          ),
        ],
        questions: [
          Phrase(
            'Wie feiert man bei Ihnen eine Hochzeit?',
            'كيف يُحتفل بالعرس عندكم؟',
          ),
          Phrase(
            'Lieber ein großes oder ein kleines Fest?',
            'هل تفضّل احتفالاً كبيراً أم صغيراً؟',
          ),
          Phrase(
            'Wie viel Geld sollte man für eine Hochzeit ausgeben?',
            'كم من المال يجب أن يُنفق على العرس؟',
          ),
          Phrase(
            'Muss man heute noch heiraten, um glücklich zu sein?',
            'هل ما زال الزواج ضرورياً اليوم للسعادة؟',
          ),
          Phrase(
            'Welches Fest werden Sie nie vergessen?',
            'أي احتفال لن تنساه أبداً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-true-friends',
    titleGerman: 'Was ist Freundschaft?',
    title: 'ما الصداقة؟',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Oliver',
            'Imane, wie viele gute Freunde hast du eigentlich?',
            'إيمان، كم صديقاً مقرّباً عندك في الحقيقة؟',
          ),
          DialogueLine(
            'Imane',
            'Zwei. Mit der einen bin ich seit der ersten Klasse befreundet.',
            'اثنان. إحداهما صديقتي منذ الصفّ الأول.',
          ),
          DialogueLine(
            'Oliver',
            'So lange! Habt ihr euch nie aus den Augen verloren?',
            'كل هذه المدّة! ألم تنقطعا عن بعضكما أبداً؟',
          ),
          DialogueLine(
            'Imane',
            'Doch, als sie nach Kanada zog. Aber nach fünf Jahren war alles wie früher.',
            'بلى، عندما انتقلت إلى كندا. لكن بعد خمس سنوات كان كل شيء كما كان.',
          ),
          DialogueLine(
            'Oliver',
            'Mein bester Freund sagt mir immer die Wahrheit, auch wenn sie wehtut.',
            'صديقي المقرّب يقول لي الحقيقة دائماً حتى لو كانت مؤلمة.',
          ),
          DialogueLine(
            'Imane',
            'Das ist mir auch wichtig. Und dass jemand ein Geheimnis behalten kann.',
            'هذا مهمّ عندي أيضاً. وأن يستطيع الشخص أن يحفظ السرّ.',
          ),
          DialogueLine(
            'Oliver',
            'Findest du es schwer, hier neue Freunde zu finden?',
            'هل تجدين صعوبة في إيجاد أصدقاء جدد هنا؟',
          ),
          DialogueLine(
            'Imane',
            'Es dauert länger. Aber wer einmal mein Freund ist, bleibt es auch.',
            'يستغرق ذلك وقتاً أطول. لكن من صار صديقي بقي صديقي.',
          ),
        ],
        phrases: [
          Phrase(
            'Auf ihn kann ich mich immer verlassen.',
            'أستطيع أن أعتمد عليه دائماً.',
          ),
          Phrase('Wir haben den gleichen Humor.', 'نضحك على الأشياء نفسها.'),
          Phrase(
            'Bekannte habe ich viele, Freunde nur wenige.',
            'المعارف عندي كثيرون، أما الأصدقاء فقليلون.',
          ),
          Phrase(
            'In schweren Zeiten merkt man, wer zu einem hält.',
            'في الأوقات الصعبة يُعرف من يقف معك.',
          ),
          Phrase(
            'Wir können auch zusammen schweigen.',
            'نستطيع أن نسكت معاً أيضاً.',
          ),
          Phrase(
            'Sie kennt mich besser als ich mich selbst.',
            'تعرفني أكثر مما أعرف نفسي.',
          ),
          Phrase(
            'Freundschaften muss man pflegen.',
            'الصداقة تحتاج إلى عناية.',
          ),
          Phrase('Zwischen uns gab es nie Neid.', 'لم يكن بيننا حسد أبداً.'),
          Phrase(
            'Er war da, als ich ihn brauchte.',
            'كان موجوداً عندما احتجت إليه.',
          ),
          Phrase('Alter spielt dabei keine Rolle.', 'العمر لا دور له في ذلك.'),
        ],
        questions: [
          Phrase(
            'Was unterscheidet einen Freund von einem Bekannten?',
            'ما الفرق بين الصديق وأحد المعارف؟',
          ),
          Phrase(
            'Wie haben Sie Ihren besten Freund oder Ihre beste Freundin kennengelernt?',
            'كيف تعرّفت على أقرب صديق أو صديقة عندك؟',
          ),
          Phrase(
            'Was könnten Sie einem Freund nicht verzeihen?',
            'ماذا لا تستطيع أن تسامح صديقاً عليه؟',
          ),
          Phrase(
            'Kann eine Freundschaft auch nur online bestehen?',
            'هل يمكن أن تكون الصداقة على الإنترنت فقط؟',
          ),
          Phrase(
            'Was tun Sie, damit eine Freundschaft lange hält?',
            'ماذا تفعل حتى تدوم الصداقة طويلاً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-friend-quarrel',
    titleGerman: 'Streit unter Freundinnen',
    title: 'خصام بين صديقتين',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Carla',
            'Ich habe gestern eine Stunde vor dem Kino gestanden, Meriem. Allein!',
            'وقفت أمس ساعة أمام السينما يا مريم. وحدي!',
          ),
          DialogueLine(
            'Meriem',
            'Oh nein, das war gestern? Ich dachte, wir hätten uns für heute verabredet!',
            'لا، كان ذلك أمس؟ ظننت أن موعدنا اليوم!',
          ),
          DialogueLine(
            'Carla',
            'Das ist schon das dritte Mal. Bin ich dir überhaupt wichtig?',
            'هذه المرّة الثالثة. هل أنا مهمّة عندك أصلاً؟',
          ),
          DialogueLine(
            'Meriem',
            'Natürlich! Ich habe im Moment so viel im Kopf, dass ich alles durcheinanderbringe.',
            'طبعاً! عندي الآن أشياء كثيرة في رأسي حتى أخلط كل شيء.',
          ),
          DialogueLine(
            'Carla',
            'Warum erzählst du mir das nicht? Du sagst immer nur, dass alles gut ist.',
            'لماذا لا تحكين لي ذلك؟ تقولين دائماً إن كل شيء جيد.',
          ),
          DialogueLine(
            'Meriem',
            'Weil ich dich nicht mit meinen Problemen belasten wollte.',
            'لأنني لم أكن أريد أن أثقل عليك بمشاكلي.',
          ),
          DialogueLine(
            'Carla',
            'Aber dafür bin ich doch da! Komm, wir gehen einen Tee trinken.',
            'لكنني هنا من أجل ذلك! تعالي نشرب الشاي.',
          ),
          DialogueLine(
            'Meriem',
            'Du bist nicht mehr böse? Der Tee geht auf mich, und der nächste Film auch!',
            'لم تعودي غاضبة؟ الشاي على حسابي، والفيلم القادم أيضاً!',
          ),
        ],
        phrases: [
          Phrase('Ich bin enttäuscht von dir.', 'خيّبت أملي.'),
          Phrase('Es war nicht so gemeint.', 'لم أقصد ذلك.'),
          Phrase(
            'Lass uns das vergessen und neu anfangen.',
            'لننسَ ذلك ونبدأ من جديد.',
          ),
          Phrase(
            'Seit unserem Streit sprechen wir nicht mehr miteinander.',
            'منذ خصامنا لا نتكلّم مع بعضنا.',
          ),
          Phrase(
            'Ich gebe zu, dass ich übertrieben habe.',
            'أعترف أنني بالغت.',
          ),
          Phrase(
            'Du hättest mir wenigstens schreiben können.',
            'كان يمكنك على الأقل أن تكتب لي.',
          ),
          Phrase(
            'Sie hat hinter meinem Rücken über mich geredet.',
            'تكلّمت عنّي من وراء ظهري.',
          ),
          Phrase('Wer macht den ersten Schritt?', 'من يقوم بالخطوة الأولى؟'),
          Phrase('Ich nehme deine Entschuldigung an.', 'أقبل اعتذارك.'),
          Phrase(
            'Danach war unsere Freundschaft stärker als vorher.',
            'بعد ذلك صارت صداقتنا أقوى من السابق.',
          ),
        ],
        questions: [
          Phrase(
            'Worüber haben Sie sich zuletzt mit einem Freund gestritten?',
            'علامَ تخاصمت آخر مرّة مع صديق؟',
          ),
          Phrase(
            'Können Sie sich leicht entschuldigen?',
            'هل يسهل عليك الاعتذار؟',
          ),
          Phrase(
            'Wie lange bleiben Sie böse auf jemanden?',
            'كم من الوقت تبقى غاضباً من أحد؟',
          ),
          Phrase(
            'Sollte man über alles offen sprechen?',
            'هل يجب التحدّث عن كل شيء بصراحة؟',
          ),
          Phrase(
            'Was machen Sie, wenn zwei Ihrer Freunde Streit haben?',
            'ماذا تفعل عندما يتخاصم اثنان من أصدقائك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-meeting-online',
    titleGerman: 'Kennenlernen im Internet',
    title: 'التعارف على الإنترنت',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Tante',
            'Rami, deine Freundin ist wirklich reizend. Wo habt ihr euch denn kennengelernt?',
            'رامي، صديقتك لطيفة حقاً. أين تعرّفتما على بعضكما؟',
          ),
          DialogueLine(
            'Rami',
            'Über eine App. Wir haben drei Wochen lang geschrieben, bevor wir uns trafen.',
            'عن طريق تطبيق. تراسلنا ثلاثة أسابيع قبل أن نلتقي.',
          ),
          DialogueLine(
            'Tante',
            'Im Internet? Hattest du keine Angst, dass das Foto nicht echt ist?',
            'على الإنترنت؟ ألم تخف أن تكون الصورة غير حقيقية؟',
          ),
          DialogueLine(
            'Rami',
            'Doch, ein bisschen. Deshalb haben wir vorher per Video telefoniert.',
            'بلى، قليلاً. لذلك تكلّمنا قبل ذلك بالفيديو.',
          ),
          DialogueLine(
            'Tante',
            'Klug von dir! Und wie war das erste Treffen?',
            'تصرّف ذكي! وكيف كان اللقاء الأول؟',
          ),
          DialogueLine(
            'Rami',
            'Ich habe vor Aufregung meinen Kaffee umgekippt, genau auf ihre weiße Hose!',
            'من التوتّر أوقعت قهوتي على بنطلونها الأبيض تماماً!',
          ),
          DialogueLine(
            'Tante',
            'Und sie ist trotzdem geblieben? Dann ist sie die Richtige!',
            'ومع ذلك بقيت؟ إذن هي المناسبة!',
          ),
          DialogueLine(
            'Rami',
            'Das glaube ich auch. Im Frühling ziehen wir zusammen.',
            'أظنّ ذلك أيضاً. في الربيع سنسكن معاً.',
          ),
        ],
        phrases: [
          Phrase(
            'In ihrem Profil stand, dass sie gern klettert.',
            'كُتب في صفحتها أنها تحبّ التسلّق.',
          ),
          Phrase(
            'Trefft euch beim ersten Mal an einem öffentlichen Ort.',
            'التقيا في المرّة الأولى في مكان عام.',
          ),
          Phrase(
            'Wir haben uns auf den ersten Blick verstanden.',
            'تفاهمنا من أول نظرة.',
          ),
          Phrase(
            'Er hat sich nach dem Treffen nie wieder gemeldet.',
            'لم يتصل بعد اللقاء أبداً.',
          ),
          Phrase(
            'Viele Leute machen sich im Netz jünger, als sie sind.',
            'كثيرون يجعلون أنفسهم أصغر سنّاً على الشبكة.',
          ),
          Phrase(
            'Auf der Arbeit lernt man auch jemanden kennen.',
            'في العمل أيضاً يمكن التعرّف على أحد.',
          ),
          Phrase(
            'Schick niemals Geld an Unbekannte!',
            'لا ترسل أبداً مالاً إلى مجهولين!',
          ),
          Phrase(
            'Ich suche keine Beziehung, sondern neue Freunde.',
            'لا أبحث عن علاقة بل عن أصدقاء جدد.',
          ),
          Phrase('Unsere Hobbys passen gut zusammen.', 'هواياتنا متقاربة.'),
          Phrase(
            'Sein erster Eindruck war besser als sein zweiter.',
            'الانطباع الأول عنه كان أفضل من الثاني.',
          ),
        ],
        questions: [
          Phrase(
            'Wo lernt man heute am besten neue Leute kennen?',
            'أين يمكن اليوم التعرّف على الناس بأفضل طريقة؟',
          ),
          Phrase(
            'Was halten Sie von Apps, mit denen man einen Partner sucht?',
            'ما رأيك في تطبيقات البحث عن شريك؟',
          ),
          Phrase(
            'Wie haben sich Ihre Eltern kennengelernt?',
            'كيف تعرّف والداك على بعضهما؟',
          ),
          Phrase('Ist der erste Eindruck wichtig?', 'هل الانطباع الأول مهمّ؟'),
          Phrase(
            'Welche Informationen sollte man im Internet nicht über sich geben?',
            'أي معلومات يجب ألا يعطيها المرء عن نفسه على الإنترنت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-living-alone',
    titleGerman: 'Allein wohnen',
    title: 'السكن وحيداً',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Kollege',
            'Na, Soraya, wie ist es in der eigenen Wohnung?',
            'إذن يا ثريا، كيف الحال في شقتك الخاصة؟',
          ),
          DialogueLine(
            'Soraya',
            'Herrlich! Ich kann um Mitternacht kochen, und niemand beschwert sich.',
            'رائع! أستطيع أن أطبخ في منتصف الليل ولا يشتكي أحد.',
          ),
          DialogueLine(
            'Kollege',
            'Ich wohne auch allein, aber sonntags ist es mir manchmal zu still.',
            'أنا أيضاً أسكن وحدي، لكن أيام الأحد تكون أحياناً هادئة أكثر من اللازم.',
          ),
          DialogueLine(
            'Soraya',
            'Dann lasse ich das Radio laufen oder rufe meine Schwestern an.',
            'حينها أترك الراديو يعمل أو أتصل بأخواتي.',
          ),
          DialogueLine(
            'Kollege',
            'Hattest du am Anfang Angst, nachts allein zu sein?',
            'هل كنت تخافين في البداية أن تكوني وحدك ليلاً؟',
          ),
          DialogueLine(
            'Soraya',
            'In der ersten Nacht habe ich jedes Geräusch gehört. Inzwischen schlafe ich wie ein Stein.',
            'في الليلة الأولى سمعت كل صوت. أما الآن فأنام نوماً عميقاً.',
          ),
          DialogueLine(
            'Kollege',
            'Und wer repariert etwas, wenn es kaputtgeht?',
            'ومن يصلّح شيئاً إذا تعطّل؟',
          ),
          DialogueLine(
            'Soraya',
            'Ich selbst! Gestern habe ich zum ersten Mal ein Regal an die Wand geschraubt.',
            'أنا بنفسي! أمس ثبّت رفّاً على الجدار لأول مرّة.',
          ),
        ],
        phrases: [
          Phrase('Endlich habe ich meine Ruhe.', 'أخيراً عندي هدوئي.'),
          Phrase(
            'Für eine Person zu kochen macht wenig Spaß.',
            'الطبخ لشخص واحد غير ممتع كثيراً.',
          ),
          Phrase(
            'Alle Kosten muss ich selbst tragen.',
            'عليّ أن أتحمّل كل التكاليف وحدي.',
          ),
          Phrase(
            'Eine Nachbarin hat meinen Ersatzschlüssel.',
            'عند إحدى الجارات مفتاحي الاحتياطي.',
          ),
          Phrase(
            'Man wird mit der Zeit ordentlicher.',
            'يصبح المرء مع الوقت أكثر ترتيباً.',
          ),
          Phrase(
            'Ich habe mir die Wohnung genau so eingerichtet, wie ich wollte.',
            'رتّبت الشقة كما أردت تماماً.',
          ),
          Phrase(
            'Wenn ich krank bin, bringt mir niemand Tee.',
            'عندما أمرض لا يحضر لي أحد الشاي.',
          ),
          Phrase(
            'Allein sein heißt nicht einsam sein.',
            'أن تكون وحدك لا يعني أنك تشعر بالوحدة.',
          ),
          Phrase(
            'Mindestens einmal pro Woche lade ich jemanden ein.',
            'أدعو شخصاً مرّة في الأسبوع على الأقل.',
          ),
          Phrase(
            'Zu meinen Eltern will ich nicht zurückziehen.',
            'لا أريد أن أعود إلى السكن عند والديّ.',
          ),
        ],
        questions: [
          Phrase(
            'Haben Sie schon einmal allein gewohnt? Wie war das?',
            'هل سكنت وحدك من قبل؟ كيف كان ذلك؟',
          ),
          Phrase(
            'In welchem Alter ziehen junge Leute in Ihrer Heimat aus?',
            'في أي سنّ يترك الشباب بيت العائلة في بلدك؟',
          ),
          Phrase(
            'Was muss man können, um allein zu leben?',
            'ماذا يجب أن يعرف المرء ليعيش وحده؟',
          ),
          Phrase(
            'Was machen Sie an einem ruhigen Sonntag?',
            'ماذا تفعل في يوم أحد هادئ؟',
          ),
          Phrase(
            'Warum leben heute so viele Menschen allein?',
            'لماذا يعيش اليوم ناس كثيرون وحدهم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-less-stress',
    titleGerman: 'Stress abbauen',
    title: 'التخفيف من التوتّر',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Ärztin',
            'Herr Farouk, körperlich sind Sie gesund. Wie sieht denn Ihr Alltag aus?',
            'سيد فاروق، أنت سليم جسدياً. كيف يبدو يومك العادي؟',
          ),
          DialogueLine(
            'Herr Farouk',
            'Ich stehe um fünf auf, arbeite bis sechs und lerne dann noch für einen Kurs.',
            'أستيقظ في الخامسة وأعمل حتى السادسة مساءً ثم أدرس لدورة.',
          ),
          DialogueLine(
            'Ärztin',
            'Und wann ruhen Sie sich aus?',
            'ومتى تستريح؟',
          ),
          DialogueLine(
            'Herr Farouk',
            'Eigentlich nie. Sobald ich sitze, denke ich an alles, was ich noch tun muss.',
            'في الحقيقة أبداً. ما إن أجلس حتى أفكّر في كل ما عليّ أن أفعله.',
          ),
          DialogueLine(
            'Ärztin',
            'Ihr Kopfweh kommt wahrscheinlich daher. Sie sollten jeden Tag eine feste Pause einplanen.',
            'صداعك يأتي من ذلك على الأرجح. عليك أن تخطّط كل يوم لاستراحة ثابتة.',
          ),
          DialogueLine(
            'Herr Farouk',
            'Könnten Sie mir nicht einfach Tabletten verschreiben?',
            'ألا تستطيعين أن تصفي لي أقراصاً ببساطة؟',
          ),
          DialogueLine(
            'Ärztin',
            'Tabletten lösen das Problem nicht. Was hat Ihnen früher Spaß gemacht?',
            'الأقراص لا تحلّ المشكلة. ماذا كان يمتعك في الماضي؟',
          ),
          DialogueLine(
            'Herr Farouk',
            'Schwimmen! Gut, ich gehe ab jetzt jeden Donnerstag, egal, was passiert.',
            'السباحة! حسناً، من الآن أذهب كل خميس مهما حدث.',
          ),
        ],
        phrases: [
          Phrase('Ich stehe ständig unter Druck.', 'أنا تحت ضغط دائم.'),
          Phrase(
            'Abends kann ich nicht abschalten.',
            'لا أستطيع أن أنسى العمل في المساء.',
          ),
          Phrase('Atme dreimal tief ein und aus.', 'تنفّس بعمق ثلاث مرّات.'),
          Phrase(
            'Man muss auch einmal Nein sagen.',
            'يجب أن يقول المرء «لا» أحياناً.',
          ),
          Phrase('Ein Spaziergang wirkt Wunder.', 'المشي له أثر عجيب.'),
          Phrase('Ich schreibe auf, was mich beschäftigt.', 'أكتب ما يشغلني.'),
          Phrase(
            'Vor Prüfungen habe ich immer Bauchschmerzen.',
            'قبل الامتحانات يؤلمني بطني دائماً.',
          ),
          Phrase(
            'Yoga ist nichts für mich, ich gehe lieber boxen.',
            'اليوغا لا تناسبني، أفضّل الملاكمة.',
          ),
          Phrase(
            'Nicht alles muss heute fertig werden.',
            'ليس من الضروري أن ينتهي كل شيء اليوم.',
          ),
          Phrase(
            'Seit dem Urlaub bin ich viel gelassener.',
            'منذ الإجازة أصبحت أكثر هدوءاً.',
          ),
        ],
        questions: [
          Phrase(
            'Was stresst Sie im Alltag am meisten?',
            'ما الذي يوتّرك أكثر في حياتك اليومية؟',
          ),
          Phrase(
            'Wie entspannen Sie sich nach der Arbeit?',
            'كيف تسترخي بعد العمل؟',
          ),
          Phrase(
            'Woran merken Sie, dass Sie eine Pause brauchen?',
            'كيف تلاحظ أنك تحتاج إلى استراحة؟',
          ),
          Phrase('Gibt es auch guten Stress?', 'هل يوجد توتّر مفيد أيضاً؟'),
          Phrase(
            'Was würden Sie mit einem freien Tag ohne Pläne machen?',
            'ماذا تفعل بيوم فارغ بلا خطط؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-bad-sleep',
    titleGerman: 'Schlecht schlafen',
    title: 'النوم السيئ',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Apothekerin',
            'Guten Tag, was führt Sie zu mir?',
            'طاب يومك، ما الذي جاء بك إليّ؟',
          ),
          DialogueLine(
            'Frau Lahbib',
            'Ich liege jede Nacht stundenlang wach. Haben Sie etwas gegen Schlafprobleme?',
            'أبقى مستيقظة كل ليلة ساعات طويلة. هل عندك شيء ضدّ مشاكل النوم؟',
          ),
          DialogueLine(
            'Apothekerin',
            'Trinken Sie viel Kaffee?',
            'هل تشربين قهوة كثيرة؟',
          ),
          DialogueLine(
            'Frau Lahbib',
            'Vier oder fünf Tassen, die letzte um sieben Uhr abends.',
            'أربعة أو خمسة فناجين، آخرها في السابعة مساءً.',
          ),
          DialogueLine(
            'Apothekerin',
            'Dann würde ich zuerst damit anfangen: kein Kaffee nach vierzehn Uhr.',
            'إذن أبدأ بهذا أولاً: لا قهوة بعد الثانية بعد الظهر.',
          ),
          DialogueLine(
            'Frau Lahbib',
            'Und wenn das nicht reicht?',
            'وإذا لم يكفِ ذلك؟',
          ),
          DialogueLine(
            'Apothekerin',
            'Ich kann Ihnen Tropfen aus Pflanzen geben. Nach zwei Wochen sollten Sie aber zum Arzt gehen.',
            'أستطيع أن أعطيك قطرات من النباتات. لكن بعد أسبوعين عليك أن تذهبي إلى الطبيب.',
          ),
          DialogueLine(
            'Frau Lahbib',
            'Danke. Vielleicht lasse ich auch das Handy abends aus dem Schlafzimmer.',
            'شكراً. وربما أترك الهاتف مساءً خارج غرفة النوم.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich wache jede Nacht um drei Uhr auf.',
            'أستيقظ كل ليلة في الثالثة.',
          ),
          Phrase('Tagsüber bin ich ständig müde.', 'أشعر بالتعب طوال النهار.'),
          Phrase(
            'Das Zimmer sollte kühl und dunkel sein.',
            'يجب أن تكون الغرفة باردة ومظلمة.',
          ),
          Phrase(
            'Gestern bin ich beim Film eingeschlafen.',
            'نمت أمس في أثناء الفيلم.',
          ),
          Phrase(
            'Ich hatte einen schrecklichen Albtraum.',
            'رأيت كابوساً مخيفاً.',
          ),
          Phrase(
            'Warme Milch mit Honig hilft manchen Leuten.',
            'الحليب الدافئ مع العسل يساعد بعض الناس.',
          ),
          Phrase(
            'Am Wochenende hole ich den Schlaf nach.',
            'أعوّض النوم في عطلة نهاية الأسبوع.',
          ),
          Phrase(
            'Stell den Wecker weit weg vom Bett!',
            'ضع المنبّه بعيداً عن السرير!',
          ),
          Phrase(
            'Mein Mann schnarcht furchtbar laut.',
            'زوجي يشخر بصوت عالٍ جداً.',
          ),
          Phrase(
            'Wer regelmäßig ins Bett geht, schläft besser.',
            'من يذهب إلى الفراش بانتظام ينام أفضل.',
          ),
        ],
        questions: [
          Phrase(
            'Wie viele Stunden Schlaf brauchen Sie?',
            'كم ساعة نوم تحتاج؟',
          ),
          Phrase(
            'Was tun Sie, wenn Sie nicht einschlafen können?',
            'ماذا تفعل إذا لم تستطع أن تنام؟',
          ),
          Phrase('Schlafen Sie mittags manchmal?', 'هل تنام ظهراً أحياناً؟'),
          Phrase(
            'Welchen Traum haben Sie nie vergessen?',
            'أي حلم لم تنسَه أبداً؟',
          ),
          Phrase(
            'Hilft Ihnen Musik beim Einschlafen?',
            'هل تساعدك الموسيقى على النوم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-in-hospital',
    titleGerman: 'Im Krankenhaus',
    title: 'في المستشفى',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Krankenschwester',
            'Guten Morgen, Herr Selim. Wie haben Sie die Nacht nach der Operation verbracht?',
            'صباح الخير يا سيد سليم. كيف قضيت الليلة بعد العملية؟',
          ),
          DialogueLine(
            'Herr Selim',
            'Nicht so gut. Mein Bein tut weh, wenn ich mich drehe.',
            'ليست جيدة. ساقي تؤلمني عندما ألتفت.',
          ),
          DialogueLine(
            'Krankenschwester',
            'Das ist am ersten Tag normal. Ich gebe Ihnen gleich etwas gegen die Schmerzen.',
            'هذا عادي في اليوم الأول. سأعطيك حالاً شيئاً ضدّ الألم.',
          ),
          DialogueLine(
            'Herr Selim',
            'Danke. Wann darf ich denn aufstehen?',
            'شكراً. متى يُسمح لي أن أقوم؟',
          ),
          DialogueLine(
            'Krankenschwester',
            'Heute Nachmittag kommt ein Therapeut und übt mit Ihnen. Bitte nicht allein!',
            'بعد ظهر اليوم يأتي معالج ويتدرّب معك. لا تقم وحدك من فضلك!',
          ),
          DialogueLine(
            'Herr Selim',
            'Verstanden. Meine Kinder möchten mich besuchen. Wie lange ist das erlaubt?',
            'مفهوم. أولادي يريدون أن يزوروني. حتى متى يُسمح بذلك؟',
          ),
          DialogueLine(
            'Krankenschwester',
            'Von vierzehn bis neunzehn Uhr. Und wenn etwas ist, drücken Sie einfach diesen Knopf.',
            'من الثانية إلى السابعة. وإذا حدث شيء اضغط هذا الزرّ ببساطة.',
          ),
          DialogueLine(
            'Herr Selim',
            'Sie sind sehr nett. Gibt es zum Frühstück auch schwarzen Tee?',
            'أنت لطيفة جداً. هل يوجد مع الفطور شاي أسود أيضاً؟',
          ),
        ],
        phrases: [
          Phrase(
            'Ich wurde gestern am Knie operiert.',
            'أُجريت لي أمس عملية في الركبة.',
          ),
          Phrase(
            'Vor der Untersuchung dürfen Sie nichts essen.',
            'لا يُسمح لك بالأكل قبل الفحص.',
          ),
          Phrase(
            'Der Verband wird jeden Tag gewechselt.',
            'تُبدَّل الضمادة كل يوم.',
          ),
          Phrase('Mir ist ein bisschen schwindlig.', 'أشعر بدوار خفيف.'),
          Phrase(
            'Bitte unterschreiben Sie hier vor dem Eingriff.',
            'وقّع هنا من فضلك قبل العملية.',
          ),
          Phrase(
            'Mein Bettnachbar redet den ganzen Tag.',
            'جاري في الغرفة يتكلّم طوال اليوم.',
          ),
          Phrase('Wann werde ich entlassen?', 'متى أخرج من المستشفى؟'),
          Phrase(
            'Der Chefarzt kommt um neun zur Visite.',
            'يأتي رئيس الأطباء في التاسعة لزيارة المرضى.',
          ),
          Phrase(
            'Ich habe eine Krankschreibung für zwei Wochen bekommen.',
            'حصلت على إجازة مرضية لأسبوعين.',
          ),
          Phrase(
            'Gute Besserung, und schonen Sie sich!',
            'أتمنى لك الشفاء، ولا تُتعب نفسك!',
          ),
        ],
        questions: [
          Phrase(
            'Waren Sie schon einmal im Krankenhaus?',
            'هل كنت في المستشفى من قبل؟',
          ),
          Phrase(
            'Was bringt man einem Kranken bei Ihnen mit?',
            'ماذا يُحضر الناس للمريض عندكم؟',
          ),
          Phrase(
            'Was würden Sie in Ihre Kliniktasche packen?',
            'ماذا تضع في حقيبتك للمستشفى؟',
          ),
          Phrase('Haben Sie Vertrauen zu Ärzten?', 'هل تثق بالأطباء؟'),
          Phrase(
            'Was ist im Gesundheitssystem Ihrer Heimat anders als hier?',
            'ما المختلف في النظام الصحي في بلدك عن هنا؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-physiotherapy',
    titleGerman: 'Bei der Physiotherapie',
    title: 'عند العلاج الطبيعي',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Therapeut',
            'Guten Tag, Frau Benali. Wo genau haben Sie Schmerzen?',
            'طاب يومك يا سيدة بن علي. أين تشعرين بالألم بالضبط؟',
          ),
          DialogueLine(
            'Frau Benali',
            'Unten im Rücken, vor allem wenn ich lange am Schreibtisch sitze.',
            'في أسفل الظهر، وخصوصاً عندما أجلس طويلاً إلى المكتب.',
          ),
          DialogueLine(
            'Therapeut',
            'Legen Sie sich bitte auf den Rücken und ziehen Sie ein Knie zur Brust.',
            'استلقي على ظهرك من فضلك واسحبي ركبة نحو صدرك.',
          ),
          DialogueLine(
            'Frau Benali',
            'So? Aua, links zieht es stärker als rechts!',
            'هكذا؟ آي، الشدّ في اليسار أقوى من اليمين!',
          ),
          DialogueLine(
            'Therapeut',
            'Das habe ich mir gedacht. Halten Sie zehn Sekunden und lassen Sie dann langsam los.',
            'هذا ما توقّعته. اثبتي عشر ثوانٍ ثم اتركيها ببطء.',
          ),
          DialogueLine(
            'Frau Benali',
            'Wie oft soll ich das zu Hause machen?',
            'كم مرّة يجب أن أفعل ذلك في البيت؟',
          ),
          DialogueLine(
            'Therapeut',
            'Zweimal täglich fünf Minuten. Wichtig ist, dass Sie es regelmäßig machen.',
            'مرّتين في اليوم خمس دقائق. المهمّ أن تفعلي ذلك بانتظام.',
          ),
          DialogueLine(
            'Frau Benali',
            'Ich hänge mir einen Zettel an den Spiegel, damit ich es nicht vergesse.',
            'سأعلّق ورقة على المرآة حتى لا أنسى.',
          ),
        ],
        phrases: [
          Phrase(
            'Strecken Sie den Arm langsam nach oben.',
            'ارفعي ذراعك ببطء إلى الأعلى.',
          ),
          Phrase('Stehen Sie jede Stunde einmal auf.', 'قومي مرّة كل ساعة.'),
          Phrase(
            'Der Arzt hat mir sechs Behandlungen verschrieben.',
            'وصف لي الطبيب ست جلسات علاج.',
          ),
          Phrase('Tragen Sie nichts Schweres!', 'لا تحملي شيئاً ثقيلاً!'),
          Phrase(
            'Nach der Massage fühle ich mich wie neu.',
            'أشعر بعد التدليك كأنني جديدة.',
          ),
          Phrase(
            'Meine Schultern sind total verspannt.',
            'كتفاي متشنّجان تماماً.',
          ),
          Phrase('Hören Sie auf, wenn es wehtut.', 'توقّفي إذا شعرت بالألم.'),
          Phrase(
            'Muskeln brauchen Zeit, um stärker zu werden.',
            'تحتاج العضلات إلى وقت لتصبح أقوى.',
          ),
          Phrase(
            'Bringen Sie bitte ein großes Handtuch mit.',
            'أحضري منشفة كبيرة من فضلك.',
          ),
          Phrase(
            'Schon nach drei Wochen ging es mir besser.',
            'بعد ثلاثة أسابيع فقط تحسّنت حالي.',
          ),
        ],
        questions: [
          Phrase(
            'Wie viele Stunden sitzen Sie am Tag?',
            'كم ساعة تجلس في اليوم؟',
          ),
          Phrase('Was tun Sie für Ihren Rücken?', 'ماذا تفعل من أجل ظهرك؟'),
          Phrase(
            'Können Sie mir eine einfache Übung erklären?',
            'هل تستطيع أن تشرح لي تمريناً سهلاً؟',
          ),
          Phrase(
            'Bewegen Sie sich im Beruf genug?',
            'هل تتحرّك بما يكفي في عملك؟',
          ),
          Phrase(
            'Welches Hausmittel hilft bei Ihnen gegen Schmerzen?',
            'أي علاج منزلي يفيدك ضدّ الألم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-getting-vaccine',
    titleGerman: 'Eine Impfung',
    title: 'تلقيح',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Arzthelferin',
            'Guten Tag! Sie kommen zum Impfen, nicht wahr?',
            'طاب يومك! جئت من أجل التلقيح، أليس كذلك؟',
          ),
          DialogueLine(
            'Bassem',
            'Ja, ich fliege im März nach Indien und weiß nicht, was ich brauche.',
            'نعم، أسافر في مارس إلى الهند ولا أعرف ماذا أحتاج.',
          ),
          DialogueLine(
            'Arzthelferin',
            'Haben Sie Ihren Impfpass dabei?',
            'هل معك دفتر التلقيح؟',
          ),
          DialogueLine(
            'Bassem',
            'Nur den aus meiner Heimat. Können Sie das lesen?',
            'الذي من بلدي فقط. هل تستطيعين قراءته؟',
          ),
          DialogueLine(
            'Arzthelferin',
            'Die Namen der Impfstoffe sind zum Glück international. Eine Spritze fehlt Ihnen noch.',
            'أسماء اللقاحات لحسن الحظ عالمية. تنقصك حقنة واحدة.',
          ),
          DialogueLine(
            'Bassem',
            'Kann ich danach normal arbeiten?',
            'هل أستطيع أن أعمل بعد ذلك بشكل عادي؟',
          ),
          DialogueLine(
            'Arzthelferin',
            'Ja, vielleicht tut der Arm einen Tag lang weh. Machen Sie keinen Sport.',
            'نعم، ربما يؤلمك الذراع يوماً. لا تمارس الرياضة.',
          ),
          DialogueLine(
            'Bassem',
            'Gut, dann bitte in den linken. Und ich schaue lieber weg!',
            'حسناً، إذن في اليسرى من فضلك. وأفضّل أن أنظر بعيداً!',
          ),
        ],
        phrases: [
          Phrase(
            'Gegen Grippe lasse ich mich jeden Herbst impfen.',
            'ألقّح نفسي ضدّ الإنفلونزا كل خريف.',
          ),
          Phrase(
            'Welche Nebenwirkungen kann es geben?',
            'ما الأعراض الجانبية الممكنة؟',
          ),
          Phrase(
            'Für dieses Land wird eine Impfung empfohlen.',
            'يُنصح بتلقيح من أجل هذا البلد.',
          ),
          Phrase(
            'Den zweiten Termin haben Sie in sechs Monaten.',
            'موعدك الثاني بعد ستة أشهر.',
          ),
          Phrase(
            'Bleiben Sie noch fünfzehn Minuten im Wartezimmer.',
            'ابقَ خمس عشرة دقيقة أخرى في غرفة الانتظار.',
          ),
          Phrase(
            'Meine Kasse übernimmt die Reiseimpfung nicht.',
            'تأميني لا يدفع ثمن تلقيح السفر.',
          ),
          Phrase('Sind Sie schwanger oder krank?', 'هل أنت حامل أو مريضة؟'),
          Phrase(
            'Am nächsten Tag hatte ich leichtes Fieber.',
            'في اليوم التالي كانت عندي حرارة خفيفة.',
          ),
          Phrase(
            'Vor Spritzen habe ich seit meiner Kindheit Angst.',
            'أخاف من الحقن منذ طفولتي.',
          ),
          Phrase('Kinder werden kostenlos geimpft.', 'يُلقَّح الأطفال مجاناً.'),
        ],
        questions: [
          Phrase(
            'Informieren Sie sich vor Reisen über Krankheiten?',
            'هل تستعلم عن الأمراض قبل السفر؟',
          ),
          Phrase('Haben Sie Angst vor Spritzen?', 'هل تخاف من الحقن؟'),
          Phrase(
            'Wie schützen Sie sich im Winter vor Erkältungen?',
            'كيف تحمي نفسك من الزكام في الشتاء؟',
          ),
          Phrase(
            'Welche Medikamente nehmen Sie auf Reisen mit?',
            'أي أدوية تأخذها معك في السفر؟',
          ),
          Phrase(
            'Gehen Sie zum Arzt, auch wenn Sie gesund sind?',
            'هل تذهب إلى الطبيب حتى وأنت سليم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-allergy',
    titleGerman: 'Heuschnupfen',
    title: 'حساسية الربيع',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Hautärztin',
            'Seit wann haben Sie diese Beschwerden, Herr Bilal?',
            'منذ متى عندك هذه الأعراض يا سيد بلال؟',
          ),
          DialogueLine(
            'Bilal',
            'Seit drei Jahren, immer von März bis Juni. Meine Augen jucken, und ich niese ständig.',
            'منذ ثلاث سنوات، ودائماً من مارس إلى يونيو. عيناي تحكّانني وأعطس باستمرار.',
          ),
          DialogueLine(
            'Hautärztin',
            'Das klingt nach einer Pollenallergie. Ich würde gern einen Test auf der Haut machen.',
            'يبدو ذلك حساسية من غبار الطلع. أودّ أن أجري اختباراً على الجلد.',
          ),
          DialogueLine(
            'Bilal',
            'Tut das weh? Und wie lange dauert es?',
            'هل هذا مؤلم؟ وكم يستغرق؟',
          ),
          DialogueLine(
            'Hautärztin',
            'Es kribbelt nur ein wenig. Nach zwanzig Minuten sehen wir das Ergebnis.',
            'تحسّ بوخز خفيف فقط. بعد عشرين دقيقة نرى النتيجة.',
          ),
          DialogueLine(
            'Bilal',
            'Der Arm ist an zwei Stellen ganz rot geworden!',
            'احمرّت ذراعي كثيراً في موضعين!',
          ),
          DialogueLine(
            'Hautärztin',
            'Das sind Birke und Gräser. Ich verschreibe Ihnen Tabletten, die nicht müde machen.',
            'هذان البتولا والأعشاب. سأصف لك أقراصاً لا تسبّب النعاس.',
          ),
          DialogueLine(
            'Bilal',
            'Gut, denn ich fahre beruflich Bus. Da darf ich nicht einschlafen!',
            'جيد، لأنني أعمل سائق حافلة. لا يجوز أن أنام أثناء ذلك!',
          ),
        ],
        phrases: [
          Phrase(
            'Gegen Nüsse bin ich allergisch.',
            'عندي حساسية من المكسّرات.',
          ),
          Phrase(
            'Abends wasche ich mir die Pollen aus den Haaren.',
            'أغسل شعري مساءً من غبار الطلع.',
          ),
          Phrase('Meine Nase läuft den ganzen Tag.', 'أنفي يسيل طوال اليوم.'),
          Phrase(
            'Enthält dieses Gericht Milch oder Eier?',
            'هل يحتوي هذا الطبق على حليب أو بيض؟',
          ),
          Phrase(
            'Von Katzenhaaren bekomme ich keine Luft.',
            'شعر القطط يسبّب لي ضيقاً في التنفّس.',
          ),
          Phrase('Bei Regen geht es mir besser.', 'عندما تمطر أشعر بتحسّن.'),
          Phrase(
            'Diese Creme hilft gegen den Juckreiz.',
            'هذا المرهم يساعد ضدّ الحكّة.',
          ),
          Phrase(
            'Ein Notfallmedikament habe ich immer dabei.',
            'أحمل معي دائماً دواء للطوارئ.',
          ),
          Phrase(
            'Lüften Sie morgens nur kurz.',
            'هوِّ الغرفة صباحاً لوقت قصير فقط.',
          ),
          Phrase(
            'Mein Ausschlag ist nach zwei Tagen verschwunden.',
            'اختفى الطفح الجلدي عندي بعد يومين.',
          ),
        ],
        questions: [
          Phrase(
            'Haben Sie oder hat jemand in Ihrer Familie eine Allergie?',
            'هل عندك أو عند أحد في عائلتك حساسية؟',
          ),
          Phrase(
            'Was kann man gegen Heuschnupfen tun?',
            'ماذا يمكن فعله ضدّ حساسية الربيع؟',
          ),
          Phrase(
            'Warum haben heute mehr Menschen Allergien als früher?',
            'لماذا يعاني اليوم عدد أكبر من الناس من الحساسية مقارنة بالماضي؟',
          ),
          Phrase(
            'Worauf achten Sie, wenn Sie für Gäste mit Allergien kochen?',
            'إلامَ تنتبه عندما تطبخ لضيوف عندهم حساسية؟',
          ),
          Phrase(
            'Nehmen Sie schnell Medikamente oder warten Sie erst ab?',
            'هل تتناول الدواء بسرعة أم تنتظر أولاً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-quit-smoking',
    titleGerman: 'Mit dem Rauchen aufhören',
    title: 'الإقلاع عن التدخين',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Henning',
            'Kommst du mit raus, Lotfi? Ich gehe eine rauchen.',
            'هل تخرج معي يا لطفي؟ سأدخّن سيجارة.',
          ),
          DialogueLine(
            'Lotfi',
            'Ich komme mit, aber ohne Zigarette. Ich habe vor drei Wochen aufgehört.',
            'أخرج معك لكن بلا سيجارة. توقّفت منذ ثلاثة أسابيع.',
          ),
          DialogueLine(
            'Henning',
            'Im Ernst? Nach fünfzehn Jahren? Wie hast du das geschafft?',
            'حقاً؟ بعد خمس عشرة سنة؟ كيف نجحت في ذلك؟',
          ),
          DialogueLine(
            'Lotfi',
            'Meine Tochter hat gesagt, dass ich stinke. Das hat gereicht.',
            'قالت ابنتي إن رائحتي كريهة. كان ذلك كافياً.',
          ),
          DialogueLine(
            'Henning',
            'Autsch! Und was machst du, wenn du große Lust auf eine hast?',
            'هذا مؤلم! وماذا تفعل عندما تشتهي سيجارة كثيراً؟',
          ),
          DialogueLine(
            'Lotfi',
            'Ich trinke ein Glas Wasser und warte fünf Minuten. Dann ist es meistens vorbei.',
            'أشرب كأس ماء وأنتظر خمس دقائق. وغالباً ما تزول الرغبة.',
          ),
          DialogueLine(
            'Henning',
            'Ich habe es schon viermal versucht. Beim Kaffee werde ich immer schwach.',
            'حاولت أربع مرّات. أضعف دائماً مع القهوة.',
          ),
          DialogueLine(
            'Lotfi',
            'Dann trink Tee! Wir könnten es zusammen machen. Zu zweit ist es leichter.',
            'إذن اشرب الشاي! يمكننا أن نفعل ذلك معاً. اثنان أسهل من واحد.',
          ),
        ],
        phrases: [
          Phrase(
            'Von dem gesparten Geld kaufe ich mir ein Fahrrad.',
            'سأشتري لنفسي دراجة بالمال الذي وفّرته.',
          ),
          Phrase(
            'Das Essen schmeckt mir wieder besser.',
            'صار طعم الأكل عندي أفضل من جديد.',
          ),
          Phrase(
            'Rauchen ist in Restaurants verboten.',
            'التدخين ممنوع في المطاعم.',
          ),
          Phrase(
            'Nach zwei Tagen war ich furchtbar nervös.',
            'بعد يومين كنت متوتّراً جداً.',
          ),
          Phrase(
            'Eine schlechte Gewohnheit wird man schwer los.',
            'من الصعب التخلّص من عادة سيئة.',
          ),
          Phrase('Der Husten am Morgen ist weg.', 'اختفى السعال الصباحي.'),
          Phrase(
            'Es gibt Kurse, die einem dabei helfen.',
            'توجد دورات تساعد على ذلك.',
          ),
          Phrase(
            'Bitte rauchen Sie nicht neben dem Kinderwagen!',
            'من فضلك لا تدخّن بجانب عربة الطفل!',
          ),
          Phrase(
            'Ein Rückfall ist kein Grund aufzugeben.',
            'العودة مرّة إلى العادة ليست سبباً للاستسلام.',
          ),
          Phrase(
            'Treppen steige ich jetzt ohne Pause.',
            'أصعد الدرج الآن دون توقّف.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Gewohnheit möchten Sie gern ablegen?',
            'أي عادة تودّ أن تتخلّص منها؟',
          ),
          Phrase(
            'Wo darf man in Ihrer Heimat nicht rauchen?',
            'أين يُمنع التدخين في بلدك؟',
          ),
          Phrase(
            'Warum fangen Jugendliche an zu rauchen?',
            'لماذا يبدأ المراهقون بالتدخين؟',
          ),
          Phrase(
            'Sollten Zigaretten teurer werden?',
            'هل يجب أن تصبح السجائر أغلى؟',
          ),
          Phrase(
            'Wer oder was hilft Ihnen, wenn Sie etwas Schwieriges ändern wollen?',
            'من أو ماذا يساعدك عندما تريد تغيير شيء صعب؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-run-training',
    titleGerman: 'Der erste Zehn-Kilometer-Lauf',
    title: 'أول سباق لعشرة كيلومترات',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Trainerin',
            'Willkommen in der Laufgruppe, Ghada! Was ist dein Ziel?',
            'أهلاً بك في مجموعة الجري يا غادة! ما هدفك؟',
          ),
          DialogueLine(
            'Ghada',
            'Ich möchte im September beim Stadtlauf zehn Kilometer schaffen.',
            'أريد أن أجري عشرة كيلومترات في سباق المدينة في سبتمبر.',
          ),
          DialogueLine(
            'Trainerin',
            'Das sind noch vier Monate. Wie weit kommst du im Moment?',
            'بقيت أربعة أشهر. إلى أي مسافة تصلين الآن؟',
          ),
          DialogueLine(
            'Ghada',
            'Nach zwei Kilometern bekomme ich Seitenstechen und muss gehen.',
            'بعد كيلومترين أشعر بألم في جنبي وأضطرّ إلى المشي.',
          ),
          DialogueLine(
            'Trainerin',
            'Du startest wahrscheinlich zu schnell. Lauf so, dass du dich dabei noch unterhalten kannst.',
            'ربما تنطلقين بسرعة زائدة. اجري بحيث تستطيعين التحدّث أثناء الجري.',
          ),
          DialogueLine(
            'Ghada',
            'Und wie oft sollte ich trainieren?',
            'وكم مرّة يجب أن أتدرّب؟',
          ),
          DialogueLine(
            'Trainerin',
            'Dreimal pro Woche reicht. An den anderen Tagen muss sich der Körper erholen.',
            'ثلاث مرّات في الأسبوع تكفي. وفي الأيام الأخرى يجب أن يرتاح الجسم.',
          ),
          DialogueLine(
            'Ghada',
            'Prima, Ruhetage kann ich besonders gut!',
            'رائع، أيام الراحة أتقنها جيداً!',
          ),
        ],
        phrases: [
          Phrase(
            'Vor dem Laufen wärme ich mich auf.',
            'أقوم بالإحماء قبل الجري.',
          ),
          Phrase('Gute Schuhe sind das Wichtigste.', 'الحذاء الجيد هو الأهم.'),
          Phrase(
            'Kurz vor dem Ziel wollte ich aufgeben.',
            'قبل خط النهاية بقليل أردت الاستسلام.',
          ),
          Phrase(
            'Meine Zeit hat sich um fünf Minuten verbessert.',
            'تحسّن وقتي بخمس دقائق.',
          ),
          Phrase(
            'Die Zuschauer haben uns laut angefeuert.',
            'شجّعنا المتفرّجون بصوت عالٍ.',
          ),
          Phrase('Mir tut jeder Muskel weh.', 'كل عضلة عندي تؤلمني.'),
          Phrase(
            'In der Gruppe hält man länger durch.',
            'في المجموعة يصمد المرء مدة أطول.',
          ),
          Phrase(
            'Der Platz ist mir egal, Hauptsache ankommen.',
            'لا يهمّني الترتيب، المهمّ أن أصل.',
          ),
          Phrase(
            'Trotz der Hitze sind alle gestartet.',
            'انطلق الجميع رغم الحرّ.',
          ),
          Phrase(
            'Bei Schmerzen sollte man sofort aufhören.',
            'عند الشعور بالألم يجب التوقّف فوراً.',
          ),
        ],
        questions: [
          Phrase(
            'Welches sportliche Ziel hätten Sie gern?',
            'أي هدف رياضي تودّ أن يكون لك؟',
          ),
          Phrase(
            'Trainieren Sie lieber allein oder in einer Gruppe?',
            'هل تفضّل التدرّب وحدك أم في مجموعة؟',
          ),
          Phrase(
            'Was hilft Ihnen, wenn Sie keine Lust auf Bewegung haben?',
            'ماذا يساعدك عندما لا ترغب في الحركة؟',
          ),
          Phrase(
            'Haben Sie schon einmal an einem Wettkampf teilgenommen?',
            'هل شاركت من قبل في مسابقة رياضية؟',
          ),
          Phrase(
            'Kann zu viel Sport auch schaden?',
            'هل يمكن أن تضرّ الرياضة الكثيرة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-reading-circle',
    titleGerman: 'Der Lesekreis',
    title: 'نادي القراءة',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Buchhändlerin',
            'Karim, wie hat dir der Roman gefallen?',
            'كريم، هل أعجبتك الرواية؟',
          ),
          DialogueLine(
            'Karim',
            'Der Anfang war zäh, aber ab der Mitte konnte ich nicht mehr aufhören.',
            'كانت البداية بطيئة، لكن من منتصفها لم أستطع أن أتوقّف.',
          ),
          DialogueLine(
            'Buchhändlerin',
            'Welche Figur fandest du am interessantesten?',
            'أي شخصية وجدتها الأكثر إثارة للاهتمام؟',
          ),
          DialogueLine(
            'Karim',
            'Den alten Fischer, weil er so wenig sagt und so viel weiß.',
            'الصياد العجوز، لأنه يقول القليل ويعرف الكثير.',
          ),
          DialogueLine(
            'Buchhändlerin',
            'Mich hat das Ende geärgert. Man erfährt nicht, ob der Sohn zurückkommt.',
            'أزعجتني النهاية. لا نعرف إن كان الابن سيعود.',
          ),
          DialogueLine(
            'Karim',
            'Gerade das mochte ich! So kann jeder die Geschichte selbst zu Ende denken.',
            'هذا بالذات ما أحببته! هكذا يستطيع كل واحد أن يتخيّل النهاية بنفسه.',
          ),
          DialogueLine(
            'Buchhändlerin',
            'Ein guter Gedanke. Hast du einen Vorschlag für den nächsten Monat?',
            'فكرة جيدة. هل عندك اقتراح للشهر القادم؟',
          ),
          DialogueLine(
            'Karim',
            'Ja, einen Krimi aus Marokko, der gerade ins Deutsche übersetzt wurde.',
            'نعم، رواية بوليسية من المغرب تُرجمت حديثاً إلى الألمانية.',
          ),
        ],
        phrases: [
          Phrase('Ich lese jeden Abend ein Kapitel.', 'أقرأ كل مساء فصلاً.'),
          Phrase(
            'Die Geschichte spielt in einem Dorf am Meer.',
            'تدور القصة في قرية على البحر.',
          ),
          Phrase(
            'Den Film fand ich schwächer als das Buch.',
            'وجدت الفيلم أضعف من الكتاب.',
          ),
          Phrase(
            'Die Autorin schreibt einfach und klar.',
            'تكتب المؤلّفة ببساطة ووضوح.',
          ),
          Phrase(
            'Beim Lesen vergesse ich alles um mich herum.',
            'أنسى كل ما حولي عندما أقرأ.',
          ),
          Phrase(
            'Kannst du mir den Titel aufschreiben?',
            'هل يمكنك أن تكتب لي العنوان؟',
          ),
          Phrase(
            'Unbekannte Wörter schlage ich nicht immer nach.',
            'لا أبحث دائماً عن الكلمات المجهولة.',
          ),
          Phrase(
            'Dieses Buch hat mich zum Nachdenken gebracht.',
            'جعلني هذا الكتاب أفكّر.',
          ),
          Phrase(
            'Hörbücher höre ich gern beim Bügeln.',
            'أحبّ سماع الكتب الصوتية أثناء الكيّ.',
          ),
          Phrase(
            'Nach fünfzig Seiten habe ich es weggelegt.',
            'بعد خمسين صفحة تركته.',
          ),
        ],
        questions: [
          Phrase(
            'Welches Buch hat Sie besonders beeindruckt?',
            'أي كتاب أثّر فيك كثيراً؟',
          ),
          Phrase(
            'Lesen Sie lieber auf Papier oder am Bildschirm?',
            'هل تفضّل القراءة على الورق أم على الشاشة؟',
          ),
          Phrase(
            'Warum lesen manche Menschen nie ein Buch?',
            'لماذا لا يقرأ بعض الناس كتاباً أبداً؟',
          ),
          Phrase(
            'Welche Geschichte aus Ihrer Kindheit kennen Sie noch?',
            'أي قصة من طفولتك ما زلت تعرفها؟',
          ),
          Phrase(
            'Hilft Lesen beim Deutschlernen? Wie?',
            'هل تساعد القراءة على تعلّم الألمانية؟ كيف؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-theatre',
    titleGerman: 'Ein Abend im Theater',
    title: 'أمسية في المسرح',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Friederike',
            'Na, Sofiane, wie gefällt dir das Stück bis jetzt?',
            'إذن يا سفيان، هل تعجبك المسرحية حتى الآن؟',
          ),
          DialogueLine(
            'Sofiane',
            'Die Schauspieler sind großartig, aber ich verstehe nicht jeden Witz.',
            'الممثّلون رائعون، لكنني لا أفهم كل نكتة.',
          ),
          DialogueLine(
            'Friederike',
            'Keine Sorge, die Hälfte der Leute lacht nur, weil die anderen lachen.',
            'لا تقلق، نصف الناس يضحكون فقط لأن الآخرين يضحكون.',
          ),
          DialogueLine(
            'Sofiane',
            'Warum trägt der König eigentlich einen Bademantel?',
            'لماذا يلبس الملك رداء الحمّام؟',
          ),
          DialogueLine(
            'Friederike',
            'Der Regisseur will wohl zeigen, dass auch er nur ein Mensch ist.',
            'ربما يريد المخرج أن يبيّن أنه هو أيضاً مجرّد إنسان.',
          ),
          DialogueLine(
            'Sofiane',
            'Ach so! Ich dachte schon, ihm wären die Kostüme ausgegangen.',
            'هكذا إذن! ظننت أن الملابس المسرحية انتهت عنده.',
          ),
          DialogueLine(
            'Friederike',
            'Es klingelt schon. Hast du dein Handy ausgeschaltet?',
            'الجرس يرنّ. هل أغلقت هاتفك؟',
          ),
          DialogueLine(
            'Sofiane',
            'Natürlich. Lass uns schnell reingehen, ich will wissen, wer der Mörder ist!',
            'طبعاً. لندخل بسرعة، أريد أن أعرف من القاتل!',
          ),
        ],
        phrases: [
          Phrase(
            'Die Vorstellung beginnt pünktlich um halb acht.',
            'يبدأ العرض في السابعة والنصف تماماً.',
          ),
          Phrase(
            'Studierende bezahlen an der Abendkasse die Hälfte.',
            'يدفع الطلاب نصف الثمن عند شبّاك التذاكر مساءً.',
          ),
          Phrase(
            'Die Hauptrolle spielt eine junge Schauspielerin.',
            'تؤدّي الدور الرئيسي ممثّلة شابة.',
          ),
          Phrase(
            'Am Schluss haben alle lange geklatscht.',
            'في النهاية صفّق الجميع طويلاً.',
          ),
          Phrase(
            'Von diesem Platz sieht man die Bühne schlecht.',
            'لا تُرى الخشبة جيداً من هذا المقعد.',
          ),
          Phrase(
            'Muss man sich fürs Theater schick anziehen?',
            'هل يجب ارتداء ملابس أنيقة للمسرح؟',
          ),
          Phrase(
            'Nach der Pause wurde es richtig spannend.',
            'بعد الاستراحة صارت مشوّقة حقاً.',
          ),
          Phrase(
            'Das Stück wurde vor hundert Jahren geschrieben.',
            'كُتبت المسرحية قبل مئة سنة.',
          ),
          Phrase(
            'Meine Jacke gebe ich an der Garderobe ab.',
            'أودع معطفي عند حجرة الملابس.',
          ),
          Phrase(
            'In der Schule habe ich selbst einmal gespielt.',
            'مثّلت بنفسي مرّة في المدرسة.',
          ),
        ],
        questions: [
          Phrase(
            'Waren Sie schon einmal im Theater? Was haben Sie gesehen?',
            'هل ذهبت إلى المسرح من قبل؟ ماذا شاهدت؟',
          ),
          Phrase(
            'Was ist besser: Kino oder Theater?',
            'ما الأفضل: السينما أم المسرح؟',
          ),
          Phrase(
            'Welche Rolle würden Sie gern einmal spielen?',
            'أي دور تودّ أن تمثّله يوماً؟',
          ),
          Phrase(
            'Sollte der Staat Theater mit Geld unterstützen?',
            'هل يجب أن تدعم الدولة المسارح بالمال؟',
          ),
          Phrase(
            'Was gehört für Sie zu einem perfekten Abend?',
            'كيف تكون الأمسية المثالية عندك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-concert',
    titleGerman: 'Karten für das Konzert',
    title: 'تذاكر الحفلة الموسيقية',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Malte',
            'Rim, schlechte Nachricht: Das Konzert ist seit heute Morgen ausverkauft.',
            'ريم، خبر سيئ: تذاكر الحفلة نفدت منذ هذا الصباح.',
          ),
          DialogueLine(
            'Rim',
            'Nein! Ich warte seit zwei Jahren darauf, dass die Band hier spielt!',
            'لا! أنتظر منذ سنتين أن تعزف الفرقة هنا!',
          ),
          DialogueLine(
            'Malte',
            'Im Internet verkauft jemand zwei Karten, allerdings für zweihundert Euro.',
            'يبيع شخص على الإنترنت تذكرتين، لكن بمئتي يورو.',
          ),
          DialogueLine(
            'Rim',
            'Das ist mehr als das Doppelte. Und wer weiß, ob sie echt sind.',
            'هذا أكثر من الضعف. ومن يدري إن كانت حقيقية.',
          ),
          DialogueLine(
            'Malte',
            'Stimmt. Beim Radio kann man noch Karten gewinnen, wenn man dort anruft.',
            'صحيح. يمكن أيضاً الفوز بتذاكر من الإذاعة عند الاتصال بها.',
          ),
          DialogueLine(
            'Rim',
            'Ich habe noch nie etwas gewonnen, nicht einmal beim Kartenspielen!',
            'لم أربح شيئاً في حياتي، ولا حتى في لعب الورق!',
          ),
          DialogueLine(
            'Malte',
            'Dann rufe ich für dich an. Und falls es nicht klappt, fahren wir im Mai nach Bremen.',
            'إذن أتصل من أجلك. وإذا لم ينجح ذلك نسافر في مايو إلى بريمن.',
          ),
          DialogueLine(
            'Rim',
            'Spielen sie dort auch? Malte, du bist ein Schatz!',
            'هل يعزفون هناك أيضاً؟ مالته، أنت رائع!',
          ),
        ],
        phrases: [
          Phrase(
            'Wir standen direkt vor der Bühne.',
            'وقفنا أمام الخشبة مباشرة.',
          ),
          Phrase(
            'Die Musik war so laut, dass mir die Ohren wehtaten.',
            'كانت الموسيقى عالية حتى آلمتني أذناي.',
          ),
          Phrase(
            'Ihre alten Lieder kenne ich auswendig.',
            'أحفظ أغانيهم القديمة عن ظهر قلب.',
          ),
          Phrase(
            'Das Konzert musste wegen eines Gewitters abgebrochen werden.',
            'اضطرّوا إلى إيقاف الحفلة بسبب عاصفة رعدية.',
          ),
          Phrase(
            'Bekomme ich mein Geld zurück, falls die Band absagt?',
            'هل أستردّ مالي إذا ألغت الفرقة الحفلة؟',
          ),
          Phrase(
            'Taschen werden am Eingang kontrolliert.',
            'تُفتَّش الحقائب عند المدخل.',
          ),
          Phrase(
            'Klassische Musik beruhigt mich.',
            'الموسيقى الكلاسيكية تهدّئني.',
          ),
          Phrase(
            'Sie singt noch schöner als auf der Aufnahme.',
            'تغنّي أجمل حتى من التسجيل.',
          ),
          Phrase(
            'Als Kind wollte ich Geige lernen.',
            'كنت أريد في طفولتي أن أتعلّم الكمان.',
          ),
          Phrase(
            'Zum Schluss gab es drei Zugaben.',
            'في النهاية قدّموا ثلاث أغانٍ إضافية.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Musik hören Sie, wenn Sie gute Laune haben?',
            'أي موسيقى تسمع عندما يكون مزاجك جيداً؟',
          ),
          Phrase(
            'Was war Ihr schönstes Konzert?',
            'ما أجمل حفلة موسيقية حضرتها؟',
          ),
          Phrase(
            'Wie viel würden Sie höchstens für eine Konzertkarte bezahlen?',
            'كم تدفع على الأكثر ثمناً لتذكرة حفلة؟',
          ),
          Phrase(
            'Welches Instrument würden Sie gern spielen?',
            'أي آلة موسيقية تودّ أن تعزف؟',
          ),
          Phrase(
            'Ist Musik aus Ihrer Heimat in Deutschland bekannt?',
            'هل موسيقى بلدك معروفة في ألمانيا؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-photo-course',
    titleGerman: 'Der Fotokurs',
    title: 'دورة التصوير',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Fotograf',
            'So, Nesrine, dann zeig uns mal deine drei besten Bilder.',
            'والآن يا نسرين، أرينا أفضل ثلاث صور عندك.',
          ),
          DialogueLine(
            'Nesrine',
            'Das hier habe ich morgens am Hafen gemacht, als noch Nebel war.',
            'هذه التقطتها صباحاً في الميناء عندما كان الضباب ما زال موجوداً.',
          ),
          DialogueLine(
            'Fotograf',
            'Wunderbares Licht! Siehst du, was am linken Rand stört?',
            'ضوء رائع! هل ترين ما الذي يزعج في الحافة اليسرى؟',
          ),
          DialogueLine(
            'Nesrine',
            'Oh, der Mülleimer! Der ist mir beim Fotografieren gar nicht aufgefallen.',
            'سلّة القمامة! لم ألاحظها أبداً أثناء التصوير.',
          ),
          DialogueLine(
            'Fotograf',
            'Das passiert jedem. Geh einen Schritt nach rechts, dann verschwindet er.',
            'يحدث ذلك للجميع. اخطي خطوة إلى اليمين فتختفي.',
          ),
          DialogueLine(
            'Nesrine',
            'Brauche ich eigentlich eine teure Kamera oder reicht mein Handy?',
            'هل أحتاج إلى كاميرا غالية أم يكفي هاتفي؟',
          ),
          DialogueLine(
            'Fotograf',
            'Das Handy reicht. Ein gutes Auge ist wichtiger als die Technik.',
            'الهاتف يكفي. العين الجيدة أهمّ من التقنية.',
          ),
          DialogueLine(
            'Nesrine',
            'Dann gebe ich das Geld lieber für eine Reise aus, auf der ich fotografieren kann!',
            'إذن أفضّل أن أنفق المال على رحلة أصوّر فيها!',
          ),
        ],
        phrases: [
          Phrase(
            'Menschen fotografiere ich nur, wenn sie einverstanden sind.',
            'لا أصوّر الناس إلا إذا وافقوا.',
          ),
          Phrase(
            'Auf diesem Bild ist alles unscharf.',
            'كل شيء في هذه الصورة غير واضح.',
          ),
          Phrase(
            'Von tausend Bildern behalte ich zehn.',
            'من ألف صورة أحتفظ بعشر.',
          ),
          Phrase(
            'Meine Fotos werden in der Bibliothek ausgestellt.',
            'تُعرض صوري في المكتبة.',
          ),
          Phrase('Halt die Kamera ganz ruhig!', 'أمسكي الكاميرا بثبات تام!'),
          Phrase(
            'Schwarz-weiß wirkt dieses Gesicht stärker.',
            'يبدو هذا الوجه أقوى تأثيراً بالأبيض والأسود.',
          ),
          Phrase(
            'Alte Familienfotos klebe ich in ein Album.',
            'ألصق صور العائلة القديمة في ألبوم.',
          ),
          Phrase(
            'Kurz nach Sonnenaufgang ist das Licht am schönsten.',
            'يكون الضوء أجمل بعد شروق الشمس بقليل.',
          ),
          Phrase(
            'Im Museum darf man ohne Blitz fotografieren.',
            'يُسمح بالتصوير في المتحف دون وميض.',
          ),
          Phrase(
            'Dieses Foto erzählt eine ganze Geschichte.',
            'تحكي هذه الصورة قصة كاملة.',
          ),
        ],
        questions: [
          Phrase('Was fotografieren Sie am liebsten?', 'ماذا تفضّل أن تصوّر؟'),
          Phrase(
            'Welches Foto ist Ihnen besonders wichtig? Warum?',
            'أي صورة مهمّة عندك كثيراً؟ لماذا؟',
          ),
          Phrase(
            'Machen wir heute zu viele Bilder?',
            'هل نلتقط اليوم صوراً أكثر من اللازم؟',
          ),
          Phrase(
            'Darf man Fotos von Freunden ohne Erlaubnis veröffentlichen?',
            'هل يجوز نشر صور الأصدقاء دون إذنهم؟',
          ),
          Phrase(
            'Was würden Sie in einem Kurs gern lernen?',
            'ماذا تودّ أن تتعلّم في دورة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-shelter-dog',
    titleGerman: 'Ein Hund aus dem Tierheim',
    title: 'كلب من مأوى الحيوانات',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Mitarbeiterin',
            'Das ist Balu. Er lebt seit einem halben Jahr bei uns im Tierheim.',
            'هذا بالو. يعيش عندنا في المأوى منذ نصف سنة.',
          ),
          DialogueLine(
            'Hamza',
            'Er schaut so traurig. Warum hat ihn niemand genommen?',
            'نظرته حزينة. لماذا لم يأخذه أحد؟',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Er ist schon neun, und die meisten wollen einen jungen Hund. Haben Sie Erfahrung?',
            'عمره تسع سنوات، وأغلب الناس يريدون كلباً صغيراً. هل عندك خبرة؟',
          ),
          DialogueLine(
            'Hamza',
            'Ja, wir hatten früher auf dem Land zwei Hunde.',
            'نعم، كان عندنا سابقاً كلبان في الريف.',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Und wer kümmert sich um ihn, während Sie arbeiten?',
            'ومن يهتمّ به أثناء عملك؟',
          ),
          DialogueLine(
            'Hamza',
            'Ich arbeite von zu Hause. Außerdem hat mein Vermieter schon schriftlich zugestimmt.',
            'أعمل من البيت. كما أن صاحب الشقة وافق كتابياً.',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Sehr gut. Gehen Sie erst ein paarmal mit ihm spazieren, damit Sie sich kennenlernen.',
            'جيد جداً. تنزّه معه أولاً عدة مرّات حتى تتعرّفا على بعضكما.',
          ),
          DialogueLine(
            'Hamza',
            'Gern! Sehen Sie, er wedelt schon mit dem Schwanz.',
            'بكل سرور! انظري، إنه يهزّ ذيله.',
          ),
        ],
        phrases: [
          Phrase(
            'Ein Haustier bedeutet viel Verantwortung.',
            'الحيوان الأليف مسؤولية كبيرة.',
          ),
          Phrase(
            'Bei jedem Wetter muss ich mit ihm raus.',
            'عليّ أن أخرج معه في كل طقس.',
          ),
          Phrase(
            'Der Tierarzt hat ihn gestern geimpft.',
            'لقّحه الطبيب البيطري أمس.',
          ),
          Phrase(
            'Unsere Katze ist vor drei Tagen weggelaufen.',
            'هربت قطتنا قبل ثلاثة أيام.',
          ),
          Phrase(
            'Für Hunde muss man hier Steuern bezahlen.',
            'هنا يجب دفع ضريبة على الكلاب.',
          ),
          Phrase(
            'Er bellt nur, wenn es klingelt.',
            'لا ينبح إلا عندما يرنّ الجرس.',
          ),
          Phrase('Tiere sind kein Spielzeug.', 'الحيوانات ليست ألعاباً.'),
          Phrase(
            'Wer füttert den Vogel, wenn ihr verreist?',
            'من يطعم الطائر عندما تسافرون؟',
          ),
          Phrase('Sie hat Angst vor großen Hunden.', 'تخاف من الكلاب الكبيرة.'),
          Phrase(
            'Ohne meinen Hund wäre ich oft allein.',
            'لولا كلبي لكنت وحيداً كثيراً.',
          ),
        ],
        questions: [
          Phrase(
            'Hatten Sie als Kind ein Haustier?',
            'هل كان عندك حيوان أليف في طفولتك؟',
          ),
          Phrase(
            'Welches Tier passt am besten zu Ihrem Alltag?',
            'أي حيوان يناسب حياتك اليومية أكثر؟',
          ),
          Phrase(
            'Sollten Hunde in Restaurants erlaubt sein?',
            'هل يجب السماح بالكلاب في المطاعم؟',
          ),
          Phrase(
            'Was denkt man in Ihrer Heimat über Tiere im Haus?',
            'ما رأي الناس في بلدك في الحيوانات داخل البيت؟',
          ),
          Phrase(
            'Warum bringen manche Leute ihr Tier ins Tierheim?',
            'لماذا يأخذ بعض الناس حيوانهم إلى المأوى؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-school-memories',
    titleGerman: 'Erinnerungen an die Schulzeit',
    title: 'ذكريات المدرسة',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Mitschüler',
            'Dina? Ich hätte dich fast nicht erkannt!',
            'دينا؟ كدت لا أعرفك!',
          ),
          DialogueLine(
            'Dina',
            'Und du hast dich überhaupt nicht verändert, nur die Haare sind weniger geworden.',
            'وأنت لم تتغيّر أبداً، شعرك فقط صار أقلّ.',
          ),
          DialogueLine(
            'Mitschüler',
            'Danke für die Ehrlichkeit! Weißt du noch, wie wir den Schulschlüssel versteckt haben?',
            'شكراً على الصراحة! هل تذكرين كيف خبّأنا مفتاح المدرسة؟',
          ),
          DialogueLine(
            'Dina',
            'Natürlich, der Hausmeister hat zwei Stunden gesucht! Er lag in der Kreide.',
            'طبعاً، بحث الحارس ساعتين! كان في علبة الطباشير.',
          ),
          DialogueLine(
            'Mitschüler',
            'Vor der Mathelehrerin hatte ich wirklich Angst.',
            'كنت أخاف حقاً من معلّمة الرياضيات.',
          ),
          DialogueLine(
            'Dina',
            'Ich auch. Aber ohne sie wäre ich nie Ingenieurin geworden.',
            'وأنا أيضاً. لكن لولاها لما صرت مهندسة.',
          ),
          DialogueLine(
            'Mitschüler',
            'Ingenieurin! Dabei hast du früher immer von mir abgeschrieben.',
            'مهندسة! مع أنك كنت دائماً تنقلين منّي.',
          ),
          DialogueLine(
            'Dina',
            'Moment, das war umgekehrt! Frag die anderen, die wissen das noch.',
            'لحظة، كان العكس! اسأل الآخرين، ما زالوا يتذكّرون.',
          ),
        ],
        phrases: [
          Phrase(
            'Unser Schulhof kam mir damals riesig vor.',
            'كانت ساحة مدرستنا تبدو لي ضخمة آنذاك.',
          ),
          Phrase(
            'In Sport war ich immer der Letzte.',
            'كنت دائماً الأخير في الرياضة.',
          ),
          Phrase(
            'Damals gab es noch kein Internet im Unterricht.',
            'لم يكن الإنترنت موجوداً في الدروس آنذاك.',
          ),
          Phrase(
            'Zu einer Lehrerin habe ich noch heute Kontakt.',
            'ما زلت على اتصال بإحدى المعلّمات حتى اليوم.',
          ),
          Phrase(
            'In der Pause tauschten wir unsere Brote.',
            'كنا نتبادل شطائرنا في الاستراحة.',
          ),
          Phrase(
            'Wegen einer Fünf durfte ich nicht ins Kino.',
            'بسبب درجة سيئة مُنعت من الذهاب إلى السينما.',
          ),
          Phrase(
            'Als Kind konnte ich nicht still sitzen.',
            'لم أكن أستطيع الجلوس بهدوء في طفولتي.',
          ),
          Phrase(
            'Wir trugen alle die gleiche Uniform.',
            'كنا جميعاً نلبس الزيّ نفسه.',
          ),
          Phrase(
            'Jeder erinnert sich anders an diese Zeit.',
            'كل واحد يتذكّر تلك الفترة بطريقة مختلفة.',
          ),
          Phrase(
            'Nach der Schule haben wir uns alle verloren.',
            'بعد المدرسة تفرّقنا جميعاً.',
          ),
        ],
        questions: [
          Phrase(
            'Was ist Ihre schönste Erinnerung an die Schule?',
            'ما أجمل ذكرى عندك من المدرسة؟',
          ),
          Phrase(
            'Welcher Lehrer oder welche Lehrerin war für Sie wichtig?',
            'أي معلّم أو معلّمة كان مهمّاً عندك؟',
          ),
          Phrase(
            'Wie sah Ihr Schultag früher aus?',
            'كيف كان يومك المدرسي سابقاً؟',
          ),
          Phrase(
            'Haben Sie noch Kontakt zu Freunden aus der Schule?',
            'هل ما زلت على اتصال بأصدقاء من المدرسة؟',
          ),
          Phrase(
            'Was hätten Sie in der Schule gern gelernt?',
            'ماذا كنت تودّ أن تتعلّم في المدرسة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-joint-gift',
    titleGerman: 'Ein gemeinsames Geschenk',
    title: 'هدية مشتركة',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Bettina',
            'Anas, Julia geht nächste Woche in den Mutterschutz. Wir brauchen ein Geschenk!',
            'أنس، تبدأ يوليا إجازة الأمومة الأسبوع القادم. نحتاج إلى هدية!',
          ),
          DialogueLine(
            'Anas',
            'Stimmt! Wie wäre es mit Babykleidung?',
            'صحيح! ما رأيك في ملابس للطفل؟',
          ),
          DialogueLine(
            'Bettina',
            'Davon bekommt sie bestimmt schon genug. Ich hätte gern etwas Praktisches.',
            'ستحصل على ما يكفي منها بالتأكيد. أفضّل شيئاً عملياً.',
          ),
          DialogueLine(
            'Anas',
            'Dann schenken wir ihr Zeit: Jeder kocht einmal für sie, wenn das Baby da ist.',
            'إذن نهديها وقتاً: كل واحد يطبخ لها مرّة عندما يولد الطفل.',
          ),
          DialogueLine(
            'Bettina',
            'Das ist ja eine schöne Idee! Aber kann Jens überhaupt kochen?',
            'فكرة جميلة حقاً! لكن هل يعرف ينس الطبخ أصلاً؟',
          ),
          DialogueLine(
            'Anas',
            'Er bestellt eben eine Pizza. Ich mache eine Liste, in die sich alle eintragen.',
            'سيطلب بيتزا إذن. سأعدّ قائمة يسجّل فيها الجميع أسماءهم.',
          ),
          DialogueLine(
            'Bettina',
            'Und ich besorge Blumen und eine Karte. Fünf Euro von jedem, einverstanden?',
            'وأنا أحضر أزهاراً وبطاقة. خمسة يورو من كل واحد، موافق؟',
          ),
          DialogueLine(
            'Anas',
            'Einverstanden. Aber kein Wort zu Julia, es soll eine Überraschung sein!',
            'موافق. لكن لا كلمة ليوليا، فهي مفاجأة!',
          ),
        ],
        phrases: [
          Phrase(
            'Hoffentlich hat sie das noch nicht.',
            'أرجو ألا يكون عندها هذا الشيء.',
          ),
          Phrase(
            'Kann man das umtauschen, falls es nicht passt?',
            'هل يمكن استبداله إذا لم يناسب المقاس؟',
          ),
          Phrase(
            'Selbst gemachte Geschenke gefallen mir am besten.',
            'أفضّل الهدايا المصنوعة باليد.',
          ),
          Phrase(
            'Sie hat das Papier vor Freude zerrissen.',
            'مزّقت الورق من الفرحة.',
          ),
          Phrase('Wer sammelt das Geld ein?', 'من يجمع المال؟'),
          Phrase(
            'Ein Gutschein ist mir zu unpersönlich.',
            'القسيمة عندي هدية غير شخصية.',
          ),
          Phrase('Das wäre doch nicht nötig gewesen!', 'لم يكن ذلك ضرورياً!'),
          Phrase(
            'Alle haben auf der Karte unterschrieben.',
            'وقّع الجميع على البطاقة.',
          ),
          Phrase(
            'Schenken macht mehr Freude als bekommen.',
            'العطاء يفرح أكثر من الأخذ.',
          ),
          Phrase(
            'Den Preis habe ich natürlich abgemacht.',
            'نزعت بطاقة السعر طبعاً.',
          ),
        ],
        questions: [
          Phrase(
            'Was war das schönste Geschenk, das Sie bekommen haben?',
            'ما أجمل هدية حصلت عليها؟',
          ),
          Phrase(
            'Zu welchen Anlässen schenkt man in Ihrer Heimat etwas?',
            'في أي مناسبات تُقدَّم الهدايا في بلدك؟',
          ),
          Phrase(
            'Was sagen Sie, wenn Ihnen ein Geschenk nicht gefällt?',
            'ماذا تقول عندما لا تعجبك هدية؟',
          ),
          Phrase(
            'Ist es in Ordnung, Geld zu schenken?',
            'هل من المناسب إهداء المال؟',
          ),
          Phrase(
            'Was würden Sie einer Kollegin zum Abschied schenken?',
            'ماذا تهدي زميلة عند توديعها؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-retirement',
    titleGerman: 'Der Ruhestand',
    title: 'التقاعد',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Hausmeister',
            'Noch zwei Monate, Asma, dann gebe ich meinen Werkzeugkasten ab.',
            'بقي شهران يا أسماء، ثم أسلّم صندوق أدواتي.',
          ),
          DialogueLine(
            'Asma',
            'Ich kann mir die Firma ohne Sie gar nicht vorstellen! Freuen Sie sich?',
            'لا أستطيع أن أتخيّل الشركة دونك! هل أنت سعيد؟',
          ),
          DialogueLine(
            'Hausmeister',
            'Halb und halb. Endlich ausschlafen, aber die Kollegen werden mir fehlen.',
            'نصف ونصف. أخيراً سأنام كما أريد، لكنني سأشتاق إلى الزملاء.',
          ),
          DialogueLine(
            'Asma',
            'Haben Sie schon Pläne für die viele freie Zeit?',
            'هل عندك خطط لكل هذا الوقت الحرّ؟',
          ),
          DialogueLine(
            'Hausmeister',
            'Zuerst baue ich meinen Enkeln ein Baumhaus. Danach will ich Italienisch lernen.',
            'أولاً أبني لأحفادي بيتاً على الشجرة. وبعد ذلك أريد أن أتعلّم الإيطالية.',
          ),
          DialogueLine(
            'Asma',
            'Italienisch? Mit fünfundsechzig? Das finde ich toll!',
            'الإيطالية؟ في الخامسة والستين؟ هذا رائع جداً!',
          ),
          DialogueLine(
            'Hausmeister',
            'Sie haben mir das vorgemacht. Vor drei Jahren konnten Sie kaum Deutsch!',
            'أنتِ كنت المثال أمامي. قبل ثلاث سنوات كنت بالكاد تعرفين الألمانية!',
          ),
          DialogueLine(
            'Asma',
            'Das haben Sie nett gesagt. Aber wer repariert jetzt unsere Kaffeemaschine?',
            'هذا كلام لطيف. لكن من سيصلّح الآن آلة القهوة عندنا؟',
          ),
        ],
        phrases: [
          Phrase(
            'Mit dreiundsechzig könnte sie schon aufhören.',
            'يمكنها أن تتوقّف في الثالثة والستين.',
          ),
          Phrase(
            'Von der Rente allein kann er kaum leben.',
            'لا يكاد يستطيع العيش من التقاعد وحده.',
          ),
          Phrase(
            'Deshalb arbeitet mein Nachbar noch zwei Tage in der Woche.',
            'لذلك ما زال جاري يعمل يومين في الأسبوع.',
          ),
          Phrase('Ihr Wissen wird uns sehr fehlen.', 'سنفتقد معرفتك كثيراً.'),
          Phrase(
            'Man sollte früh genug fürs Alter sparen.',
            'يجب الادّخار لسنّ الشيخوخة في وقت مبكر.',
          ),
          Phrase(
            'Endlich habe ich Zeit für meine Enkelkinder.',
            'أخيراً عندي وقت لأحفادي.',
          ),
          Phrase(
            'Am ersten freien Montag stand ich trotzdem um sechs auf.',
            'في أول يوم اثنين حرّ نهضت مع ذلك في السادسة.',
          ),
          Phrase(
            'Ein Ehrenamt gibt mir das Gefühl, gebraucht zu werden.',
            'يشعرني العمل التطوّعي بأنني مفيد.',
          ),
          Phrase(
            'Meinen Nachfolger lerne ich noch selbst an.',
            'سأدرّب من يخلفني بنفسي.',
          ),
          Phrase(
            'Die Menschen werden immer älter.',
            'يعيش الناس أعماراً أطول فأطول.',
          ),
        ],
        questions: [
          Phrase(
            'In welchem Alter geht man in Ihrer Heimat in Rente?',
            'في أي سنّ يتقاعد الناس في بلدك؟',
          ),
          Phrase(
            'Was möchten Sie später als Rentner machen?',
            'ماذا تريد أن تفعل عندما تتقاعد؟',
          ),
          Phrase(
            'Wäre es gut, bis siebzig zu arbeiten?',
            'هل من الجيد العمل حتى السبعين؟',
          ),
          Phrase(
            'Was können Jüngere von älteren Kollegen lernen?',
            'ماذا يستطيع الأصغر سنّاً أن يتعلّموا من زملائهم الأكبر؟',
          ),
          Phrase(
            'Kann man in jedem Alter noch etwas Neues lernen?',
            'هل يمكن تعلّم شيء جديد في كل سنّ؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-language-tandem',
    titleGerman: 'Das Sprachtandem',
    title: 'تبادل اللغات',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Annika',
            'Hallo Jihad! Schön, dass du auf meine Anzeige geantwortet hast.',
            'مرحباً جهاد! جميل أنك أجبت على إعلاني.',
          ),
          DialogueLine(
            'Jihad',
            'Hallo Annika! Ich habe nicht oft Deutsche getroffen, die Arabisch lernen. Warum gerade Arabisch?',
            'مرحباً أنيكا! لم ألتقِ كثيراً بألمان يتعلّمون العربية. لماذا العربية بالذات؟',
          ),
          DialogueLine(
            'Annika',
            'Meine Schwiegereltern kommen aus Jordanien, und ich möchte endlich mitreden.',
            'أهل زوجي من الأردن، وأريد أخيراً أن أشارك في الحديث.',
          ),
          DialogueLine(
            'Jihad',
            'Dann hast du ja jeden Tag Übung! Wie wollen wir anfangen?',
            'إذن عندك تدريب كل يوم! كيف نبدأ؟',
          ),
          DialogueLine(
            'Annika',
            'Ich schlage vor: eine halbe Stunde Deutsch, eine halbe Stunde Arabisch.',
            'أقترح نصف ساعة بالألمانية ونصف ساعة بالعربية.',
          ),
          DialogueLine(
            'Jihad',
            'Gut. Und bitte verbessere mich, sonst lerne ich nichts.',
            'جيد. وصحّحي لي من فضلك، وإلا لن أتعلّم شيئاً.',
          ),
          DialogueLine(
            'Annika',
            'Mache ich, aber erst am Ende des Satzes. Und du lachst nicht über mein „ch“!',
            'سأفعل، لكن في نهاية الجملة. وأنت لا تضحك من نطقي!',
          ),
          DialogueLine(
            'Jihad',
            'Versprochen! Mein „ü“ ist schließlich auch nicht perfekt.',
            'أعدك! فنطقي أنا أيضاً ليس كاملاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Sag mir ruhig, wenn ich zu schnell spreche.',
            'قل لي بلا تردّد إذا تكلّمت بسرعة.',
          ),
          Phrase(
            'Wie würde ein Deutscher das ausdrücken?',
            'كيف يعبّر ألماني عن ذلك؟',
          ),
          Phrase(
            'Diesen Laut gibt es in meiner Sprache nicht.',
            'هذا الصوت غير موجود في لغتي.',
          ),
          Phrase(
            'Aus Fehlern lerne ich am meisten.',
            'أتعلّم أكثر شيء من الأخطاء.',
          ),
          Phrase(
            'Neue Ausdrücke schreibe ich in ein kleines Heft.',
            'أكتب التعابير الجديدة في دفتر صغير.',
          ),
          Phrase(
            'Man versteht mich inzwischen auch am Telefon.',
            'صار الناس يفهمونني على الهاتف أيضاً.',
          ),
          Phrase(
            'Beide Seiten sollten gleich viel sprechen.',
            'يجب أن يتكلّم الطرفان بالقدر نفسه.',
          ),
          Phrase(
            'Kannst du mir ein Beispiel geben?',
            'هل يمكنك أن تعطيني مثالاً؟',
          ),
          Phrase(
            'Anfangs habe ich mich nicht getraut zu sprechen.',
            'في البداية لم أجرؤ على الكلام.',
          ),
          Phrase(
            'Durch die Sprache lernt man auch die Menschen kennen.',
            'من خلال اللغة يتعرّف المرء على الناس أيضاً.',
          ),
        ],
        questions: [
          Phrase(
            'Wie üben Sie außerhalb des Kurses Deutsch?',
            'كيف تتدرّب على الألمانية خارج الدورة؟',
          ),
          Phrase(
            'Möchten Sie, dass man Ihre Fehler sofort verbessert?',
            'هل تريد أن تُصحَّح أخطاؤك فوراً؟',
          ),
          Phrase(
            'Was ist an Ihrer Muttersprache schwierig?',
            'ما الصعب في لغتك الأم؟',
          ),
          Phrase(
            'Mit wem sprechen Sie am meisten Deutsch?',
            'مع من تتكلّم الألمانية أكثر؟',
          ),
          Phrase(
            'Wo würden Sie einen Tandempartner suchen?',
            'أين تبحث عن شريك لتبادل اللغات؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-b1-future',
    titleGerman: 'Leben in zehn Jahren',
    title: 'الحياة بعد عشر سنوات',
    units: [
      ConversationUnit(
        levelCode: 'B1',
        dialogue: [
          DialogueLine(
            'Philipp',
            'Wafa, stell dir vor, es ist Silvester in zehn Jahren. Wo bist du?',
            'وفاء، تخيّلي أنها ليلة رأس السنة بعد عشر سنوات. أين أنت؟',
          ),
          DialogueLine(
            'Wafa',
            'In meiner eigenen Praxis! Ich werde dann hoffentlich Zahnärztin sein.',
            'في عيادتي الخاصة! أرجو أن أكون طبيبة أسنان حينها.',
          ),
          DialogueLine(
            'Philipp',
            'Dann bekomme ich einen Termin ohne Wartezeit, oder?',
            'إذن أحصل على موعد دون انتظار، أليس كذلك؟',
          ),
          DialogueLine(
            'Wafa',
            'Nur wenn du weniger Schokolade isst! Und du, was hast du vor?',
            'فقط إذا أكلت شوكولاتة أقلّ! وأنت، ماذا تنوي؟',
          ),
          DialogueLine(
            'Philipp',
            'Ich hätte gern einen kleinen Bauernhof mit Ziegen. Meine Eltern halten mich für verrückt.',
            'أودّ أن تكون عندي مزرعة صغيرة فيها ماعز. والداي يظنّان أنني مجنون.',
          ),
          DialogueLine(
            'Wafa',
            'Verrückt ist nur, wer es nie versucht. Und glaubst du, dass wir dann noch selbst Auto fahren?',
            'المجنون هو فقط من لا يحاول أبداً. وهل تظنّ أننا سنقود السيارات بأنفسنا حينها؟',
          ),
          DialogueLine(
            'Philipp',
            'Auf meinem Bauernhof bestimmt! Der Traktor gehört mir.',
            'في مزرعتي بالتأكيد! الجرّار لي.',
          ),
          DialogueLine(
            'Wafa',
            'Dann treffen wir uns in zehn Jahren bei deinen Ziegen. Abgemacht?',
            'إذن نلتقي بعد عشر سنوات عند ماعزك. اتفقنا؟',
          ),
        ],
        phrases: [
          Phrase(
            'Eines Tages werde ich ein Haus am Meer haben.',
            'سيكون لي يوماً بيت على البحر.',
          ),
          Phrase(
            'Niemand weiß, was morgen passiert.',
            'لا أحد يعرف ماذا يحدث غداً.',
          ),
          Phrase(
            'Mein größter Traum ist eine Weltreise.',
            'أكبر حلم عندي رحلة حول العالم.',
          ),
          Phrase(
            'Roboter werden viele Arbeiten übernehmen.',
            'ستتولّى الروبوتات أعمالاً كثيرة.',
          ),
          Phrase(
            'Für dieses Jahr habe ich mir drei Dinge vorgenommen.',
            'نويت القيام بثلاثة أشياء هذا العام.',
          ),
          Phrase(
            'Falls es nicht klappt, habe ich einen zweiten Plan.',
            'إذا لم ينجح الأمر فعندي خطة ثانية.',
          ),
          Phrase(
            'Ich sehe optimistisch in die Zukunft.',
            'أنظر إلى المستقبل بتفاؤل.',
          ),
          Phrase(
            'Große Ziele erreicht man in kleinen Schritten.',
            'تتحقّق الأهداف الكبيرة بخطوات صغيرة.',
          ),
          Phrase(
            'Hauptsache, wir bleiben gesund.',
            'المهمّ أن نبقى بصحّة جيدة.',
          ),
          Phrase(
            'Früher habe ich mir das Leben hier anders vorgestellt.',
            'كنت أتخيّل الحياة هنا بشكل مختلف سابقاً.',
          ),
        ],
        questions: [
          Phrase(
            'Wo sehen Sie sich in zehn Jahren?',
            'أين ترى نفسك بعد عشر سنوات؟',
          ),
          Phrase(
            'Welchen Traum haben Sie sich schon erfüllt?',
            'أي حلم حقّقته من قبل؟',
          ),
          Phrase(
            'Was wird sich im Alltag am meisten verändern?',
            'ما الذي سيتغيّر أكثر في الحياة اليومية؟',
          ),
          Phrase(
            'Planen Sie gern oder lassen Sie alles auf sich zukommen?',
            'هل تحبّ التخطيط أم تترك الأمور تأتي وحدها؟',
          ),
          Phrase(
            'Was würden Sie tun, wenn Geld keine Rolle spielte?',
            'ماذا كنت ستفعل لو لم يكن المال مهمّاً؟',
          ),
        ],
      ),
    ],
  ),
];
