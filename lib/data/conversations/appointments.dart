import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Termine und Verabredungen.
const appointmentsConversation = ConversationTopic(
  id: 'conv-appointments',
  titleGerman: 'Termine und Verabredungen',
  title: 'المواعيد',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine(
          'Laura',
          'Hast du am Samstag Zeit?',
          'هل عندك وقت يوم السبت؟',
        ),
        DialogueLine(
          'Hamza',
          'Am Samstag arbeite ich. Aber am Sonntag habe ich frei.',
          'أعمل يوم السبت. لكنّني في عطلة يوم الأحد.',
        ),
        DialogueLine(
          'Laura',
          'Gut! Gehen wir am Sonntag ins Kino?',
          'حسناً! هل نذهب إلى السينما يوم الأحد؟',
        ),
        DialogueLine(
          'Hamza',
          'Gern! Um wie viel Uhr?',
          'بكل سرور! في أيّ ساعة؟',
        ),
        DialogueLine(
          'Laura',
          'Um halb acht. Treffen wir uns am Bahnhof?',
          'في السابعة والنصف. هل نلتقي عند المحطة؟',
        ),
        DialogueLine('Hamza', 'Ja, bis Sonntag!', 'نعم، إلى يوم الأحد!'),
      ],
      phrases: [
        Phrase('Wie spät ist es?', 'كم الساعة؟'),
        Phrase('Es ist Viertel nach drei.', 'الساعة الثالثة والربع.'),
        Phrase('Heute habe ich keine Zeit.', 'ليس عندي وقت اليوم.'),
        Phrase('Am Montag passt es gut.', 'يوم الاثنين مناسب.'),
        Phrase('Wann treffen wir uns?', 'متى نلتقي؟'),
        Phrase('Ich komme um neun Uhr.', 'سآتي في الساعة التاسعة.'),
        Phrase('Ich habe morgen einen Termin.', 'عندي موعد غداً.'),
        Phrase('Ich komme ein bisschen später.', 'سأتأخّر قليلاً.'),
        Phrase('Rufst du mich an?', 'هل تتّصل بي؟'),
        Phrase('Bis morgen!', 'إلى الغد!'),
      ],
      questions: [
        Phrase(
          'Wann hast du diese Woche Zeit?',
          'متى يكون عندك وقت هذا الأسبوع؟',
        ),
        Phrase('Was machst du am Samstag?', 'ماذا تفعل يوم السبت؟'),
        Phrase('Wann stehst du auf?', 'متى تستيقظ؟'),
        Phrase('Wo treffen wir uns?', 'أين نلتقي؟'),
        Phrase('Wie spät ist es jetzt?', 'كم الساعة الآن؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine(
          'Büro',
          'Bürgeramt, guten Tag. Was kann ich für Sie tun?',
          'مكتب خدمات المواطنين، مرحباً. كيف يمكنني مساعدتك؟',
        ),
        DialogueLine(
          'Frau Salem',
          'Ich habe morgen um neun einen Termin, aber ich kann leider nicht kommen.',
          'عندي موعد غداً في التاسعة، لكنّني لا أستطيع الحضور للأسف.',
        ),
        DialogueLine(
          'Büro',
          'Kein Problem. Möchten Sie den Termin verschieben?',
          'لا مشكلة. هل تريدين تأجيل الموعد؟',
        ),
        DialogueLine(
          'Frau Salem',
          'Ja, bitte. Geht es nächste Woche am Nachmittag?',
          'نعم من فضلك. هل يمكن الأسبوع القادم بعد الظهر؟',
        ),
        DialogueLine(
          'Büro',
          'Am Dienstag um 14:30 Uhr ist noch etwas frei.',
          'يوجد موعد شاغر يوم الثلاثاء في الساعة 14:30.',
        ),
        DialogueLine(
          'Frau Salem',
          'Das passt mir sehr gut. Vielen Dank!',
          'هذا يناسبني جداً. شكراً جزيلاً!',
        ),
      ],
      phrases: [
        Phrase('Ich möchte einen Termin vereinbaren.', 'أريد تحديد موعد.'),
        Phrase(
          'Ich muss den Termin leider absagen.',
          'عليّ للأسف أن ألغي الموعد.',
        ),
        Phrase('Passt es dir am Donnerstag?', 'هل يناسبك يوم الخميس؟'),
        Phrase('Mir ist etwas dazwischengekommen.', 'طرأ لي أمر ما.'),
        Phrase('Ich verspäte mich um zwanzig Minuten.', 'سأتأخّر عشرين دقيقة.'),
        Phrase(
          'Entschuldigung, dass du warten musstest.',
          'آسف لأنّك اضطررت إلى الانتظار.',
        ),
        Phrase('Ich habe den Termin vergessen.', 'نسيت الموعد.'),
        Phrase(
          'Wollen wir nach der Arbeit etwas trinken gehen?',
          'هل نذهب لشرب شيء بعد العمل؟',
        ),
        Phrase('Ich schreibe es in meinen Kalender.', 'سأكتبه في تقويمي.'),
        Phrase('Vormittags bin ich im Kurs.', 'أكون في الدورة قبل الظهر.'),
      ],
      questions: [
        Phrase('Welchen Termin hast du als Nächstes?', 'ما موعدك القادم؟'),
        Phrase('Bist du immer pünktlich?', 'هل أنت دقيق في مواعيدك دائماً؟'),
        Phrase(
          'Was sagst du, wenn du einen Termin absagen musst?',
          'ماذا تقول عندما يجب أن تلغي موعداً؟',
        ),
        Phrase(
          'Hast du schon einmal einen wichtigen Termin vergessen?',
          'هل سبق أن نسيت موعداً مهمّاً؟',
        ),
        Phrase('Wie planst du deine Woche?', 'كيف تخطّط لأسبوعك؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Greta',
          'Wir wollten doch heute das Referat vorbereiten. Wo bist du?',
          'كنّا سنحضّر العرض اليوم. أين أنت؟',
        ),
        DialogueLine(
          'Anis',
          'Oh nein, das habe ich völlig vergessen! Es tut mir wirklich leid.',
          'يا إلهي، نسيت ذلك تماماً! أنا آسف حقاً.',
        ),
        DialogueLine(
          'Greta',
          'Ich warte schon seit einer halben Stunde vor der Bibliothek.',
          'أنتظر أمام المكتبة منذ نصف ساعة.',
        ),
        DialogueLine(
          'Anis',
          'Wenn ich sofort losfahre, bin ich in zwanzig Minuten da.',
          'إذا انطلقت حالاً أصل بعد عشرين دقيقة.',
        ),
        DialogueLine(
          'Greta',
          'Um fünf muss ich aber wieder weg. Sollen wir es lieber auf morgen verschieben?',
          'لكن عليّ أن أغادر في الخامسة. هل من الأفضل أن نؤجّله إلى الغد؟',
        ),
        DialogueLine(
          'Anis',
          'Das wäre mir sogar lieber. Dann haben wir mehr Zeit.',
          'بل هذا أفضل لي. سيكون لدينا وقت أكثر.',
        ),
        DialogueLine(
          'Greta',
          'Einverstanden, morgen um zehn. Aber sei bitte pünktlich!',
          'موافقة، غداً في العاشرة. لكن كن دقيقاً في الموعد من فضلك!',
        ),
        DialogueLine(
          'Anis',
          'Versprochen. Ich bringe als Entschuldigung Kuchen mit.',
          'أعدك. سأحضر معي كعكاً للاعتذار.',
        ),
      ],
      phrases: [
        Phrase(
          'Könnten wir das Treffen um eine Stunde vorverlegen?',
          'هل يمكننا تقديم اللقاء بساعة؟',
        ),
        Phrase(
          'Sagen Sie mir bitte Bescheid, falls sich etwas ändert.',
          'أعلمني من فضلك إذا تغيّر شيء.',
        ),
        Phrase(
          'Ich hätte es fast nicht rechtzeitig geschafft.',
          'كدت لا أصل في الوقت.',
        ),
        Phrase(
          'Nächste Woche bin ich leider völlig ausgebucht.',
          'جدولي ممتلئ تماماً الأسبوع القادم للأسف.',
        ),
        Phrase(
          'Lass uns einen Termin finden, der allen passt.',
          'لنبحث عن موعد يناسب الجميع.',
        ),
        Phrase(
          'Ich bestätige Ihnen den Termin schriftlich.',
          'سأؤكّد لك الموعد كتابياً.',
        ),
        Phrase(
          'Während der Besprechung schalte ich mein Handy aus.',
          'أطفئ هاتفي أثناء الاجتماع.',
        ),
        Phrase(
          'Der Termin wurde kurzfristig abgesagt.',
          'أُلغي الموعد في آخر لحظة.',
        ),
        Phrase(
          'Es macht mir nichts aus, etwas zu warten.',
          'لا يزعجني أن أنتظر قليلاً.',
        ),
        Phrase(
          'Nimm dir nicht zu viel auf einmal vor.',
          'لا تخطّط لأشياء كثيرة دفعة واحدة.',
        ),
      ],
      questions: [
        Phrase(
          'Wie wichtig ist Pünktlichkeit in deinem Land?',
          'ما أهمية الدقّة في المواعيد في بلدك؟',
        ),
        Phrase(
          'Wie reagierst du, wenn jemand dich lange warten lässt?',
          'كيف تتصرّف عندما يجعلك أحد تنتظر طويلاً؟',
        ),
        Phrase(
          'Planst du gern im Voraus oder bist du eher spontan?',
          'هل تحبّ التخطيط مسبقاً أم أنّك عفوي؟',
        ),
        Phrase(
          'Was hilft dir, deine Termine nicht zu vergessen?',
          'ما الذي يساعدك على عدم نسيان مواعيدك؟',
        ),
        Phrase(
          'Erzähl von einer Verabredung, bei der alles anders kam.',
          'احكِ عن موعد جرى فيه كل شيء على غير المتوقّع.',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Frau Lorenz',
          'Ich versuche seit Tagen, alle Beteiligten an einen Tisch zu bringen.',
          'أحاول منذ أيام أن أجمع كل المعنيين حول طاولة واحدة.',
        ),
        DialogueLine(
          'Herr Nasri',
          'Das ist bei so vielen vollen Kalendern kein leichtes Unterfangen.',
          'ليست مهمّة سهلة مع كل هذه الجداول الممتلئة.',
        ),
        DialogueLine(
          'Frau Lorenz',
          'Wäre es für Sie denkbar, auf den frühen Morgen auszuweichen?',
          'هل يمكنك قبول موعد في الصباح الباكر؟',
        ),
        DialogueLine(
          'Herr Nasri',
          'Nur ungern, denn vor neun bringe ich meine Kinder zur Schule.',
          'لا أفضّل ذلك، لأنّني أوصل أطفالي إلى المدرسة قبل التاسعة.',
        ),
        DialogueLine(
          'Frau Lorenz',
          'Verständlich. Dann bliebe nur noch die Möglichkeit, das Treffen online abzuhalten.',
          'مفهوم. لا يبقى إذن إلا عقد الاجتماع عبر الإنترنت.',
        ),
        DialogueLine(
          'Herr Nasri',
          'Dagegen spricht nichts. So spart sich jeder die Anreise.',
          'لا مانع من ذلك. هكذا يوفّر كل واحد عناء التنقّل.',
        ),
        DialogueLine(
          'Frau Lorenz',
          'Ich verschicke noch heute eine Einladung samt Tagesordnung.',
          'سأرسل اليوم دعوة مع جدول الأعمال.',
        ),
        DialogueLine(
          'Herr Nasri',
          'Hervorragend. Sollte mir etwas dazwischenkommen, melde ich mich umgehend.',
          'ممتاز. إذا طرأ لي أمر ما فسأعلمك فوراً.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich komme auf Ihr Schreiben vom 3. Mai zurück.',
          'أعود إلى رسالتك المؤرّخة في 3 مايو.',
        ),
        Phrase(
          'Aus terminlichen Gründen muss ich leider absagen.',
          'أعتذر عن عدم الحضور لأسباب تتعلّق بالمواعيد.',
        ),
        Phrase(
          'Hätten Sie Verständnis dafür, wenn wir später anfangen?',
          'هل تتفهّم أن نبدأ في وقت لاحق؟',
        ),
        Phrase(
          'Der Zeitplan ist äußerst knapp bemessen.',
          'الجدول الزمني ضيّق للغاية.',
        ),
        Phrase(
          'Ich möchte Ihre Zeit nicht unnötig in Anspruch nehmen.',
          'لا أريد أن آخذ من وقتك دون داعٍ.',
        ),
        Phrase(
          'Ständige Erreichbarkeit setzt viele Menschen unter Druck.',
          'كون المرء متاحاً باستمرار يضغط على كثير من الناس.',
        ),
        Phrase(
          'Wir einigten uns auf einen Termin Mitte Juni.',
          'اتّفقنا على موعد في منتصف يونيو.',
        ),
        Phrase(
          'Ich schiebe unangenehme Aufgaben gern vor mir her.',
          'أميل إلى تأجيل المهامّ المزعجة.',
        ),
        Phrase(
          'Pünktlichkeit gilt als Zeichen von Respekt.',
          'تُعدّ الدقّة في المواعيد علامة احترام.',
        ),
        Phrase(
          'Man muss auch lernen, Nein zu sagen.',
          'يجب أن نتعلّم أيضاً أن نقول لا.',
        ),
      ],
      questions: [
        Phrase(
          'Warum wird Pünktlichkeit in verschiedenen Kulturen unterschiedlich bewertet?',
          'لماذا تختلف نظرة الثقافات إلى الدقّة في المواعيد؟',
        ),
        Phrase('Wie gehst du mit Zeitdruck um?', 'كيف تتعامل مع ضيق الوقت؟'),
        Phrase(
          'Ersetzen Online-Treffen das persönliche Gespräch?',
          'هل تعوّض اللقاءات عبر الإنترنت الحديث المباشر؟',
        ),
        Phrase(
          'Was spricht dafür und was dagegen, immer erreichbar zu sein?',
          'ما إيجابيات أن تكون متاحاً دائماً وما سلبياته؟',
        ),
        Phrase(
          'Warum schieben viele Menschen wichtige Aufgaben auf?',
          'لماذا يؤجّل كثير من الناس المهامّ المهمّة؟',
        ),
      ],
    ),
  ],
);
