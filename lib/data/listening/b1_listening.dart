import '../../models/conversation.dart';
import '../../models/listening.dart';

/// تمارين الاستماع في B1: واحد لكل نهار في هدف المستوى.
const b1Listening = <ListeningUnit>[
  ListeningUnit(
    id: 'hoeren-b1-01',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Der Termin in der Hautarztpraxis',
    title: 'الموعد عند طبيب الجلد',
    lines: [
      DialogueLine(
        'Praxis Dr. Lohmann',
        'Guten Tag, Frau Haddad, hier spricht Petersen von der Hautarztpraxis Doktor Lohmann.',
        'مرحباً سيدة حداد، معك بيترسن من عيادة طبيب الجلد الدكتور لومان.',
      ),
      DialogueLine(
        'Praxis Dr. Lohmann',
        'Leider müssen wir Ihren Termin am Mittwoch absagen, weil Herr Doktor Lohmann an einer Fortbildung teilnimmt.',
        'للأسف علينا أن نلغي موعدك يوم الأربعاء، لأن الدكتور لومان يشارك في دورة تدريبية.',
      ),
      DialogueLine(
        'Praxis Dr. Lohmann',
        'Ich könnte Ihnen stattdessen den Freitag um acht Uhr fünfzehn oder den Montag danach um sechzehn Uhr anbieten.',
        'أستطيع أن أعرض عليك بدلاً منه الجمعة في الثامنة والربع، أو الاثنين الذي بعده في الرابعة بعد الظهر.',
      ),
      DialogueLine(
        'Praxis Dr. Lohmann',
        'Bitte rufen Sie uns bis morgen Mittag zurück, damit wir den Platz für Sie freihalten können.',
        'اتصلي بنا من فضلك حتى ظهر الغد، حتى نستطيع أن نحجز لك المكان.',
      ),
      DialogueLine(
        'Praxis Dr. Lohmann',
        'Und noch etwas: Benutzen Sie am Tag der Untersuchung bitte keine Creme, sonst kann der Arzt die Haut nicht richtig beurteilen.',
        'وشيء آخر: لا تستعملي أي كريم يوم الفحص من فضلك، وإلا فلن يستطيع الطبيب أن يقيّم الجلد جيداً.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Praxis sagt den Termin ab, weil der Arzt krank ist.',
        correct: false,
        explanation: 'السبب هو [[an einer Fortbildung teilnimmt]]: دورة تدريبية، وليس مرضاً.',
      ),
      ListeningQuestion(
        'Welchen neuen Termin schlägt die Praxis vor?',
        options: ['Mittwochnachmittag.', 'Freitagmorgen.', 'Montagmorgen.'],
        answer: 1,
        explanation: '[[den Freitag um acht Uhr fünfzehn]]. موعد الاثنين في [[sechzehn Uhr]]، أي بعد الظهر.',
      ),
      ListeningQuestion.trueFalse(
        'Frau Haddad soll in der Praxis anrufen.',
        correct: true,
        explanation: '[[rufen Sie uns bis morgen Mittag zurück]]: [[zurückrufen]] يعني أن تتصل هي بالعيادة.',
      ),
      ListeningQuestion(
        'Worauf soll sie am Tag der Untersuchung verzichten?',
        options: ['Auf Medikamente.', 'Auf das Frühstück.', 'Auf Creme.'],
        answer: 2,
        explanation:
            '[[bitte keine Creme]]، لأن الطبيب يريد أن يرى الجلد كما هو.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-02',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Führung durch das Schokoladenmuseum',
    title: 'جولة في متحف الشوكولاتة',
    lines: [
      DialogueLine(
        'Museumsführerin',
        'Herzlich willkommen im Schokoladenmuseum! Mein Name ist Verena Kolb, und ich begleite Sie in der nächsten Stunde durch unser Haus.',
        'أهلاً بكم في متحف الشوكولاتة! اسمي فيرينا كولب، وسأرافقكم في الساعة القادمة في متحفنا.',
      ),
      DialogueLine(
        'Museumsführerin',
        'Das Gebäude war nicht immer ein Museum. Bis 1975 wurde hier tatsächlich Schokolade produziert, danach stand die Fabrik zwanzig Jahre leer.',
        'لم يكن المبنى متحفاً دائماً. حتى سنة 1975 كانت الشوكولاتة تُصنع هنا فعلاً، ثم بقي المصنع فارغاً عشرين سنة.',
      ),
      DialogueLine(
        'Museumsführerin',
        'Wir beginnen im Erdgeschoss. Dort sehen Sie alte Maschinen, die noch funktionieren. Bitte fassen Sie nichts an, denn manche Teile werden sehr heiß.',
        'نبدأ في الطابق الأرضي. ترون هناك آلات قديمة ما زالت تعمل. لا تلمسوا شيئاً من فضلكم، لأن بعض الأجزاء تصبح ساخنة جداً.',
      ),
      DialogueLine(
        'Museumsführerin',
        'Im ersten Stock geht es um die Geschichte des Kakaos. Wussten Sie, dass die Bohnen früher als Geld benutzt wurden?',
        'في الطابق الأول نتحدّث عن تاريخ الكاكاو. هل كنتم تعرفون أن حبوبه كانت تُستعمل قديماً نقوداً؟',
      ),
      DialogueLine(
        'Museumsführerin',
        'Danach kommt der Teil, auf den sich die meisten freuen: In unserer Werkstatt stellen Sie Ihre eigene Tafel her, mit Nüssen oder Früchten.',
        'بعدها يأتي الجزء الذي يفرح به أغلب الزوار: في ورشتنا تصنعون لوح الشوكولاتة الخاص بكم، بالمكسّرات أو الفواكه.',
      ),
      DialogueLine(
        'Museumsführerin',
        'Die Schokolade muss allerdings eine halbe Stunde kalt werden. In dieser Zeit können Sie sich in Ruhe unser Café ansehen.',
        'لكن يجب أن تبرد الشوكولاتة نصف ساعة. في هذا الوقت يمكنكم أن تشاهدوا مقهانا بهدوء.',
      ),
      DialogueLine(
        'Museumsführerin',
        'Fotografieren ist überall erlaubt, nur bitte ohne Blitz. So, wenn es keine Fragen gibt, folgen Sie mir bitte!',
        'التصوير مسموح في كل مكان، لكن بلا فلاش من فضلكم. إذن، إذا لم تكن هناك أسئلة فاتبعوني!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was war das Gebäude früher?',
        options: ['Eine Fabrik.', 'Ein Café.', 'Eine Schule.'],
        answer: 0,
        explanation: '[[wurde hier tatsächlich Schokolade produziert]]، و[[stand die Fabrik zwanzig Jahre leer]].',
      ),
      ListeningQuestion(
        'Warum soll man die Maschinen nicht berühren?',
        options: [
          'Weil sie kaputt sind.',
          'Weil sie sehr alt sind.',
          'Weil sie heiß werden können.',
        ],
        answer: 2,
        explanation: '[[manche Teile werden sehr heiß]]. هي قديمة فعلاً، لكنها ليست السبب، و[[noch funktionieren]].',
      ),
      ListeningQuestion(
        'Was erfährt man über Kakaobohnen?',
        options: [
          'Man hat sie als Medizin genommen.',
          'Man hat damit bezahlt.',
          'Man hat sie verschenkt.',
        ],
        answer: 1,
        explanation: '[[als Geld benutzt wurden]]: كان الناس يدفعون بها.',
      ),
      ListeningQuestion(
        'Was machen die Besucher in der Werkstatt?',
        options: [
          'Sie probieren alte Sorten.',
          'Sie sehen einen Film.',
          'Sie machen selbst Schokolade.',
        ],
        answer: 2,
        explanation:
            '[[stellen Sie Ihre eigene Tafel her]]: [[herstellen]] يعني صنع.',
      ),
      ListeningQuestion(
        'Was gilt für Fotos?',
        options: [
          'Sie sind verboten.',
          'Sie sind ohne Blitz erlaubt.',
          'Sie kosten extra.',
        ],
        answer: 1,
        explanation: '[[Fotografieren ist überall erlaubt, nur bitte ohne Blitz]]: التصوير مسموح، لكن بلا فلاش.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-03',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Wer hilft beim Umzug?',
    title: 'من يساعد في الانتقال؟',
    lines: [
      DialogueLine(
        'Sven',
        'Hallo Amira! Du siehst müde aus. Hast du schlecht geschlafen?',
        'مرحباً أميرة! تبدين متعبة. هل نمت نوماً سيئاً؟',
      ),
      DialogueLine(
        'Amira',
        'Nein, ich habe bis Mitternacht Kisten gepackt. Am Samstag ziehe ich doch in die neue Wohnung!',
        'لا، كنت أعبّئ الصناديق حتى منتصف الليل. سأنتقل يوم السبت إلى الشقة الجديدة!',
      ),
      DialogueLine(
        'Sven',
        'Stimmt, das hatte ich ganz vergessen. Hast du schon jemanden, der dir hilft?',
        'صحيح، كنت قد نسيت ذلك تماماً. هل لديك من يساعدك؟',
      ),
      DialogueLine(
        'Amira',
        'Mein Bruder wollte kommen, aber er hat sich gestern beim Fußball den Fuß verletzt.',
        'أراد أخي أن يأتي، لكنه أصيب أمس في قدمه وهو يلعب كرة القدم.',
      ),
      DialogueLine(
        'Sven',
        'Das tut mir leid. Dann komme ich, ich muss nur um fünf wieder zu Hause sein. Hast du einen Transporter gemietet?',
        'يؤسفني ذلك. إذن آتي أنا، لكن يجب أن أعود إلى البيت في الخامسة. هل استأجرت شاحنة صغيرة؟',
      ),
      DialogueLine(
        'Amira',
        'Ja, für den ganzen Tag. Aber ehrlich gesagt habe ich Angst, so ein großes Auto zu fahren.',
        'نعم، ليوم كامل. لكني بصراحة أخاف أن أقود سيارة كبيرة هكذا.',
      ),
      DialogueLine(
        'Sven',
        'Das übernehme ich gern. Während meines Studiums habe ich jahrelang Möbel ausgeliefert.',
        'أتولّى ذلك بسرور. أثناء دراستي كنت أوصل الأثاث سنوات طويلة.',
      ),
      DialogueLine(
        'Amira',
        'Du bist ein Schatz! Zum Dank koche ich nächste Woche für dich, sobald die Küche steht.',
        'أنت رائع! وشكراً لك سأطبخ لك الأسبوع القادم، حالما يكون المطبخ جاهزاً.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Amira hat gestern Abend lange gearbeitet, um den Umzug vorzubereiten.',
        correct: true,
        explanation:
            '[[ich habe bis Mitternacht Kisten gepackt]]: كانت تحضّر الانتقال.',
      ),
      ListeningQuestion.trueFalse(
        'Amiras Bruder kann nicht helfen, weil er Fußball spielt.',
        correct: false,
        explanation: 'لا يستطيع لأنه أصيب: [[er hat sich gestern beim Fußball den Fuß verletzt]].',
      ),
      ListeningQuestion.trueFalse(
        'Sven hat am Samstag bis zum Abend Zeit.',
        correct: false,
        explanation: 'عليه أن يعود في الخامسة: [[ich muss nur um fünf wieder zu Hause sein]].',
      ),
      ListeningQuestion.trueFalse(
        'Sven hat Erfahrung mit großen Autos.',
        correct: true,
        explanation: '[[habe ich jahrelang Möbel ausgeliefert]]: توصيل الأثاث يكون بشاحنة.',
      ),
      ListeningQuestion.trueFalse(
        'Amira lädt Sven am Samstag zum Essen ein.',
        correct: false,
        explanation:
            'الدعوة للأسبوع القادم: [[koche ich nächste Woche für dich]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-04',
    levelCode: 'B1',
    kind: ListeningKind.announcement,
    plays: 2,
    titleGerman: 'Halt auf freier Strecke',
    title: 'توقّف القطار في الطريق',
    lines: [
      DialogueLine(
        'Zugbegleiterin',
        'Sehr geehrte Fahrgäste, wie Sie sicher bemerkt haben, stehen wir seit einigen Minuten auf freier Strecke.',
        'أيها الركّاب الكرام، لاحظتم بالتأكيد أننا متوقّفون منذ بضع دقائق بين محطّتين.',
      ),
      DialogueLine(
        'Zugbegleiterin',
        'Der Grund dafür ist ein Baum, der beim Sturm auf die Gleise gefallen ist. Die Feuerwehr ist bereits unterwegs.',
        'السبب شجرة سقطت على السكّة أثناء العاصفة. رجال الإطفاء في الطريق.',
      ),
      DialogueLine(
        'Zugbegleiterin',
        'Wir rechnen mit einer Verspätung von etwa vierzig Minuten. Ihren Anschluss in Kassel werden Sie deshalb leider nicht erreichen.',
        'نتوقّع تأخيراً بنحو أربعين دقيقة. لذلك لن تلحقوا للأسف بقطاركم التالي في كاسل.',
      ),
      DialogueLine(
        'Zugbegleiterin',
        'Unsere Mitarbeiter gehen gleich durch die Wagen und informieren Sie über andere Verbindungen.',
        'سيمرّ موظّفونا بعد قليل في العربات ويخبرونكم بالرحلات الأخرى.',
      ),
      DialogueLine(
        'Zugbegleiterin',
        'Im Bordrestaurant bekommen Sie in der Zwischenzeit kostenlos Wasser und Kaffee. Bitte öffnen Sie auf keinen Fall die Türen!',
        'في هذه الأثناء تحصلون في مطعم القطار على ماء وقهوة مجاناً. لا تفتحوا الأبواب بأي حال من فضلكم!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum hält der Zug?',
        options: [
          'Etwas liegt auf den Schienen.',
          'Eine Tür ist defekt.',
          'Die Lok hat ein technisches Problem.',
        ],
        answer: 0,
        explanation: '[[ein Baum, der beim Sturm auf die Gleise gefallen ist]]: [[Gleise]] هي السكّة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Fahrgäste kommen trotzdem pünktlich zu ihrem nächsten Zug.',
        correct: false,
        explanation: '[[Ihren Anschluss in Kassel werden Sie deshalb leider nicht erreichen]]: لن يلحقوا بالقطار التالي بسبب التأخير.',
      ),
      ListeningQuestion(
        'Wer informiert über andere Züge?',
        options: [
          'Die Feuerwehr.',
          'Eine Internetseite.',
          'Das Personal im Zug.',
        ],
        answer: 2,
        explanation: '[[Unsere Mitarbeiter gehen gleich durch die Wagen]]: موظّفو القطار يمرّون في العربات.',
      ),
      ListeningQuestion.trueFalse(
        'Für Wasser und Kaffee muss man nichts bezahlen.',
        correct: true,
        explanation:
            '[[kostenlos Wasser und Kaffee]]: [[kostenlos]] يعني مجاناً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-05',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Schuluniformen',
    title: 'نقاش: الزيّ المدرسي',
    lines: [
      DialogueLine(
        'Frau Seidel',
        'Danke für die Einladung. Ich bin Monika Seidel und leite seit neun Jahren eine Gesamtschule. Bei uns tragen die Kinder seit Herbst einheitliche Pullover.',
        'شكراً على الدعوة. أنا مونيكا زايدل وأدير منذ تسع سنوات مدرسة شاملة. منذ الخريف يلبس الأطفال عندنا كنزات موحّدة.',
      ),
      DialogueLine(
        'Herr Yilmaz',
        'Und ich bin Kemal Yilmaz, Vater von zwei Töchtern. Ich war von dieser Idee am Anfang gar nicht begeistert.',
        'وأنا كمال يلماز، أب لابنتين. لم تعجبني هذه الفكرة في البداية أبداً.',
      ),
      DialogueLine(
        'Frau Seidel',
        'Früher wurden Kinder ausgelacht, weil sie keine teuren Marken hatten. Das kommt bei uns heute kaum noch vor.',
        'كان الأطفال سابقاً يتعرّضون للسخرية لأنهم لا يملكون ماركات غالية. لا يكاد ذلك يحدث عندنا اليوم.',
      ),
      DialogueLine(
        'Herr Yilmaz',
        'Aber dann vergleichen sie eben ihre Handys oder Schuhe! Der Streit verschwindet nicht, er sucht sich nur ein neues Thema.',
        'لكنهم يقارنون عندها هواتفهم أو أحذيتهم! الخلاف لا يختفي، بل يجد موضوعاً جديداً فقط.',
      ),
      DialogueLine(
        'Frau Seidel',
        'Das mag sein. Trotzdem beobachten unsere Lehrkräfte, dass sich die Klassen stärker als Gemeinschaft fühlen.',
        'ربما. مع ذلك يلاحظ معلّمونا أن الصفوف تشعر أكثر بأنها جماعة واحدة.',
      ),
      DialogueLine(
        'Herr Yilmaz',
        'Meine ältere Tochter sagt, dass sie sich in dem Pullover nicht wie sie selbst fühlt. Kleidung ist für Jugendliche eben auch ein Ausdruck der Persönlichkeit.',
        'تقول ابنتي الكبرى إنها لا تشعر بأنها هي نفسها في هذه الكنزة. الملابس للمراهقين تعبير عن الشخصية أيضاً.',
      ),
      DialogueLine(
        'Frau Seidel',
        'Deshalb dürfen die älteren Schüler bei uns die Farbe selbst wählen. Und wer den Pullover nicht bezahlen kann, bekommt ihn vom Förderverein.',
        'لذلك يُسمح للطلاب الأكبر عندنا بأن يختاروا اللون بأنفسهم. ومن لا يستطيع أن يدفع ثمن الكنزة يحصل عليها من جمعية دعم المدرسة.',
      ),
      DialogueLine(
        'Herr Yilmaz',
        'Das finde ich fair. Und ich gebe zu: Morgens geht es bei uns zu Hause jetzt viel schneller, weil niemand mehr vor dem Schrank steht und überlegt.',
        'أجد ذلك عادلاً. وأعترف: في الصباح صار كل شيء أسرع بكثير في بيتنا، لأن أحداً لم يعد يقف أمام الخزانة ويفكّر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Kinder finden immer etwas, worüber sie streiten.“',
        options: ['Frau Seidel', 'Herr Yilmaz', 'Beide'],
        answer: 1,
        explanation: 'السيد يلماز: [[Der Streit verschwindet nicht, er sucht sich nur ein neues Thema]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Die Pullover stärken das Gefühl, zusammenzugehören.“',
        options: ['Frau Seidel', 'Herr Yilmaz', 'Beide'],
        answer: 0,
        explanation: 'السيدة زايدل: [[dass sich die Klassen stärker als Gemeinschaft fühlen]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Mit Kleidung zeigen Jugendliche, wer sie sind.“',
        options: ['Frau Seidel', 'Herr Yilmaz', 'Beide'],
        answer: 1,
        explanation: 'السيد يلماز: [[ein Ausdruck der Persönlichkeit]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Die einheitliche Kleidung hat auch Vorteile.“',
        options: ['Frau Seidel', 'Herr Yilmaz', 'Beide'],
        answer: 2,
        explanation: 'هي تتحدّث عن الجماعة، وهو يعترف: [[Morgens geht es bei uns zu Hause jetzt viel schneller]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Familien mit wenig Geld bekommen Hilfe.“',
        options: ['Frau Seidel', 'Herr Yilmaz', 'Beide'],
        answer: 0,
        explanation: 'السيدة زايدل: [[wer den Pullover nicht bezahlen kann, bekommt ihn vom Förderverein]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-06',
    levelCode: 'B1',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Veranstaltungstipps fürs Wochenende',
    title: 'نصائح لفعاليات نهاية الأسبوع',
    lines: [
      DialogueLine(
        'Radio Elbwelle',
        'Und nun die Veranstaltungstipps von Radio Elbwelle für alle, die am Wochenende noch nichts vorhaben.',
        'والآن نصائح راديو «إلبفيله» للفعاليات، لكل من ليس لديه خطة بعد لنهاية الأسبوع.',
      ),
      DialogueLine(
        'Radio Elbwelle',
        'Am Samstag öffnet der Botanische Garten ausnahmsweise bis Mitternacht. Zwischen den Bäumen spielen kleine Musikgruppen, und der Eintritt kostet nur die Hälfte.',
        'يوم السبت تفتح الحديقة النباتية استثناءً حتى منتصف الليل. تعزف بين الأشجار فرق موسيقية صغيرة، وسعر الدخول النصف فقط.',
      ),
      DialogueLine(
        'Radio Elbwelle',
        'Wer lieber selbst aktiv wird, ist am Sonntag beim Stadtlauf richtig. Anmelden kann man sich noch bis eine Stunde vor dem Start.',
        'ومن يفضّل أن يتحرّك بنفسه، فمكانه يوم الأحد في سباق المدينة. يمكن التسجيل حتى ساعة قبل الانطلاق.',
      ),
      DialogueLine(
        'Radio Elbwelle',
        'Achtung: Das Straßenfest in der Lindenallee fällt wegen des angekündigten Gewitters aus und wird im Juni nachgeholt.',
        'انتبهوا: حفل الشارع في «ليندن ألي» يُلغى بسبب العاصفة الرعدية المتوقّعة، ويُقام في يونيو بدلاً من ذلك.',
      ),
      DialogueLine(
        'Radio Elbwelle',
        'Und noch ein Geschenk: Die ersten drei Anrufer bekommen je zwei Karten für das Kindertheater!',
        'وهدية أيضاً: أوّل ثلاثة متّصلين يحصل كل منهم على تذكرتين لمسرح الأطفال!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Der Botanische Garten ist jeden Samstag bis Mitternacht geöffnet.',
        correct: false,
        explanation: '[[öffnet der Botanische Garten ausnahmsweise bis Mitternacht]]: [[ausnahmsweise]] يعني استثناءً، هذه المرّة فقط.',
      ),
      ListeningQuestion(
        'Bis wann kann man sich für den Lauf anmelden?',
        options: [
          'Bis Samstagabend.',
          'Bis kurz vor dem Start am Sonntag.',
          'Die Anmeldung ist schon vorbei.',
        ],
        answer: 1,
        explanation: '[[noch bis eine Stunde vor dem Start]]: التسجيل ممكن يوم الأحد نفسه، حتى ساعة قبل السباق.',
      ),
      ListeningQuestion.trueFalse(
        'Das Straßenfest findet später statt.',
        correct: true,
        explanation: '[[fällt wegen des angekündigten Gewitters aus und wird im Juni nachgeholt]]: [[nachholen]] يعني أن يُقام في وقت لاحق.',
      ),
      ListeningQuestion(
        'Was können die Hörer gewinnen?',
        options: [
          'Theaterkarten.',
          'Konzertkarten.',
          'Einen Platz beim Stadtlauf.',
        ],
        answer: 0,
        explanation:
            '[[je zwei Karten für das Kindertheater]]: التذاكر لمسرح الأطفال.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-07',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Vortrag: Richtig schlafen',
    title: 'محاضرة: النوم الجيد',
    lines: [
      DialogueLine(
        'Schlafforscherin',
        'Guten Abend, meine Damen und Herren. Ich freue mich, dass trotz des schönen Wetters so viele zu meinem Vortrag über gesunden Schlaf gekommen sind.',
        'مساء الخير سيداتي وسادتي. يسعدني أن هذا العدد الكبير حضر محاضرتي عن النوم الصحي رغم الطقس الجميل.',
      ),
      DialogueLine(
        'Schlafforscherin',
        'Viele Menschen glauben, dass jeder acht Stunden braucht. Das stimmt nicht. Manche sind nach sechs Stunden fit, andere erst nach neun.',
        'يعتقد كثير من الناس أن كل شخص يحتاج إلى ثماني ساعات. هذا غير صحيح. بعضهم نشيط بعد ستّ ساعات، وآخرون بعد تسع فقط.',
      ),
      DialogueLine(
        'Schlafforscherin',
        'Wichtiger als die Zahl der Stunden ist der Rhythmus. Wer jeden Tag ungefähr zur gleichen Zeit aufsteht, schläft abends leichter ein.',
        'الإيقاع أهمّ من عدد الساعات. من يستيقظ كل يوم في الوقت نفسه تقريباً ينام في المساء بسهولة أكبر.',
      ),
      DialogueLine(
        'Schlafforscherin',
        'Ein häufiger Fehler ist, im Bett zu bleiben, obwohl man wach ist. Stehen Sie nach zwanzig Minuten lieber auf und lesen Sie etwas Langweiliges.',
        'من الأخطاء الشائعة أن يبقى الإنسان في الفراش مع أنه مستيقظ. الأفضل أن تنهضوا بعد عشرين دقيقة وتقرؤوا شيئاً مملاً.',
      ),
      DialogueLine(
        'Schlafforscherin',
        'Auch das Zimmer spielt eine Rolle. Sechzehn bis achtzehn Grad sind ideal, und Bildschirme haben dort nichts zu suchen.',
        'وللغرفة دور أيضاً. من ستّ عشرة إلى ثماني عشرة درجة هي المثالية، ولا مكان للشاشات هناك.',
      ),
      DialogueLine(
        'Schlafforscherin',
        'Und was ist mit dem Mittagsschlaf? Er ist gesund, solange er nicht länger als eine halbe Stunde dauert.',
        'وماذا عن القيلولة؟ هي صحية ما دامت لا تطول أكثر من نصف ساعة.',
      ),
      DialogueLine(
        'Schlafforscherin',
        'Wenn Sie aber länger als einen Monat schlecht schlafen, sprechen Sie bitte mit Ihrem Arzt, bevor Sie Tabletten nehmen.',
        'لكن إذا نمتم نوماً سيئاً أكثر من شهر، فتحدّثوا من فضلكم مع طبيبكم قبل أن تتناولوا أقراصاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt die Forscherin über die Schlafdauer?',
        options: [
          'Acht Stunden sind für alle richtig.',
          'Sie ist von Mensch zu Mensch verschieden.',
          'Weniger als neun Stunden sind ungesund.',
        ],
        answer: 1,
        explanation: '[[Manche sind nach sechs Stunden fit, andere erst nach neun]]: الحاجة إلى النوم تختلف من شخص إلى آخر.',
      ),
      ListeningQuestion(
        'Was hilft beim Einschlafen?',
        options: [
          'Regelmäßig zur gleichen Zeit aufstehen.',
          'Am Wochenende länger schlafen.',
          'Vor dem Schlafen etwas essen.',
        ],
        answer: 0,
        explanation: '[[Wer jeden Tag ungefähr zur gleichen Zeit aufsteht, schläft abends leichter ein]]: الاستيقاظ في وقت ثابت يساعد على النوم.',
      ),
      ListeningQuestion(
        'Was soll man tun, wenn man nachts wach liegt?',
        options: [
          'Ruhig liegen bleiben.',
          'Fernsehen.',
          'Aufstehen und etwas lesen.',
        ],
        answer: 2,
        explanation: '[[Stehen Sie nach zwanzig Minuten lieber auf]]. البقاء في الفراش هو [[ein häufiger Fehler]].',
      ),
      ListeningQuestion(
        'Wie sollte das Schlafzimmer sein?',
        options: [
          'Warm und dunkel.',
          'Eher kühl und ohne Bildschirme.',
          'Groß und hell.',
        ],
        answer: 1,
        explanation: '[[Sechzehn bis achtzehn Grad sind ideal, und Bildschirme haben dort nichts zu suchen]]: هذه الحرارة أقرب إلى البرودة، والشاشات غير مرغوبة.',
      ),
      ListeningQuestion(
        'Wann sollte man zum Arzt gehen?',
        options: [
          'Vor jedem Mittagsschlaf.',
          'Nach einer schlechten Nacht.',
          'Wenn die Probleme mehrere Wochen dauern.',
        ],
        answer: 2,
        explanation: '[[länger als einen Monat schlecht schlafen]]: أي أكثر من أربعة أسابيع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-08',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der verlorene Rucksack',
    title: 'حقيبة الظهر الضائعة',
    lines: [
      DialogueLine(
        'Leonie',
        'Tarek, du glaubst nicht, was mir heute Morgen in der Straßenbahn passiert ist!',
        'طارق، لن تصدّق ما حدث لي هذا الصباح في الترام!',
      ),
      DialogueLine(
        'Tarek',
        'Erzähl! Bist du wieder in die falsche Richtung gefahren?',
        'احكي! هل ركبت مرّة أخرى في الاتجاه الخطأ؟',
      ),
      DialogueLine(
        'Leonie',
        'Schlimmer. Ich habe telefoniert, bin ausgestiegen, und mein Rucksack ist ohne mich weitergefahren. Mit Laptop!',
        'أسوأ. كنت أتكلّم بالهاتف ونزلت، وأكملت حقيبتي الطريق بدوني. وفيها الحاسوب!',
      ),
      DialogueLine(
        'Tarek',
        'Oh nein! Hast du sofort beim Fundbüro angerufen?',
        'يا إلهي! هل اتصلت فوراً بمكتب المفقودات؟',
      ),
      DialogueLine(
        'Leonie',
        'Das macht erst um zehn auf. Also bin ich mit dem Fahrrad bis zur Endstation gefahren, so schnell ich konnte.',
        'لا يفتح إلا في العاشرة. لذلك ذهبت بالدراجة إلى آخر محطة، بأسرع ما أستطيع.',
      ),
      DialogueLine('Tarek', 'Und, war er noch da?', 'وهل كانت ما تزال هناك؟'),
      DialogueLine(
        'Leonie',
        'Ja! Der Fahrer hatte ihn schon gefunden und saß damit auf einer Bank. Er hat nicht einmal Geld angenommen.',
        'نعم! كان السائق قد وجدها وكان جالساً معها على مقعد. حتى إنه لم يقبل مالاً.',
      ),
      DialogueLine(
        'Tarek',
        'Was für ein Glück! Mir hat man vor zwei Jahren im selben Zug die Jacke gestohlen, und ich habe sie nie wiedergesehen.',
        'يا له من حظ! سُرقت سترتي قبل سنتين في الخط نفسه، ولم أرها بعد ذلك أبداً.',
      ),
      DialogueLine(
        'Leonie',
        'Morgen bringe ich dem Fahrer einen Kuchen vorbei. Und beim Aussteigen telefoniere ich nie wieder!',
        'غداً آخذ للسائق كعكة. ولن أتكلّم بالهاتف أبداً وأنا أنزل!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Leonie ist heute in die falsche Richtung gefahren.',
        correct: false,
        explanation: 'هذا سؤال طارق فقط. هي تقول [[Schlimmer]]: نسيت حقيبتها.',
      ),
      ListeningQuestion.trueFalse(
        'Das Fundbüro war am Morgen noch geschlossen.',
        correct: true,
        explanation:
            '[[Das macht erst um zehn auf]]: قبل العاشرة كان المكتب مغلقاً.',
      ),
      ListeningQuestion.trueFalse(
        'Leonie ist mit dem Rad zur letzten Haltestelle gefahren.',
        correct: true,
        explanation: '[[mit dem Fahrrad bis zur Endstation gefahren]]: [[Endstation]] هي آخر محطة في الخط.',
      ),
      ListeningQuestion.trueFalse(
        'Leonie hat dem Fahrer Geld gegeben.',
        correct: false,
        explanation:
            '[[Er hat nicht einmal Geld angenommen]]: رفض السائق المال.',
      ),
      ListeningQuestion.trueFalse(
        'Tarek hat seine Jacke später zurückbekommen.',
        correct: false,
        explanation: '[[ich habe sie nie wiedergesehen]]: لم يجد السترة أبداً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-09',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Die Autowerkstatt ruft an',
    title: 'اتصال من ورشة السيارات',
    lines: [
      DialogueLine(
        'Autohaus Brückner',
        'Guten Tag, Herr Mansouri, Weigel vom Autohaus Brückner. Es geht um Ihren Wagen, den Sie gestern bei uns abgegeben haben.',
        'مرحباً سيد منصوري، معك فايغل من شركة «بروكنر» للسيارات. الأمر يتعلّق بسيارتك التي تركتها عندنا أمس.',
      ),
      DialogueLine(
        'Autohaus Brückner',
        'Den Ölwechsel haben wir schon gemacht. Dabei haben wir allerdings festgestellt, dass die vorderen Bremsen fast abgenutzt sind.',
        'غيّرنا الزيت. لكننا لاحظنا أثناء ذلك أن الفرامل الأمامية تكاد تكون مستهلكة.',
      ),
      DialogueLine(
        'Autohaus Brückner',
        'So sollten Sie auf keinen Fall lange weiterfahren. Die Reparatur würde ungefähr dreihundertzwanzig Euro kosten.',
        'لا يجب أن تواصل القيادة هكذا طويلاً بأي حال. سيكلّف الإصلاح نحو ثلاثمئة وعشرين يورو.',
      ),
      DialogueLine(
        'Autohaus Brückner',
        'Wenn Sie heute noch zustimmen, ist das Auto morgen Abend fertig. Ohne Ihre Erlaubnis fangen wir natürlich nicht an.',
        'إذا وافقت اليوم تكون السيارة جاهزة مساء الغد. وبلا إذنك لن نبدأ طبعاً.',
      ),
      DialogueLine(
        'Autohaus Brückner',
        'Bis dahin könnten wir Ihnen gegen eine kleine Gebühr einen Ersatzwagen geben. Sie erreichen mich bis achtzehn Uhr unter dieser Nummer.',
        'حتى ذلك الوقت نستطيع أن نعطيك سيارة بديلة مقابل مبلغ صغير. تجدني على هذا الرقم حتى السادسة مساءً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was hat die Werkstatt entdeckt?',
        options: [
          'Das Auto verliert Öl.',
          'Ein Reifen ist kaputt.',
          'Die Bremsen sind in schlechtem Zustand.',
        ],
        answer: 2,
        explanation: '[[dass die vorderen Bremsen fast abgenutzt sind]]: [[abgenutzt]] يعني مستهلكة من كثرة الاستعمال.',
      ),
      ListeningQuestion.trueFalse(
        'Die Werkstatt hat die Bremsen schon repariert.',
        correct: false,
        explanation: '[[Ohne Ihre Erlaubnis fangen wir natürlich nicht an]]: ينتظرون موافقته قبل أن يبدؤوا.',
      ),
      ListeningQuestion(
        'Wann könnte Herr Mansouri das Auto abholen?',
        options: ['Heute Abend.', 'Morgen Abend.', 'Übermorgen.'],
        answer: 1,
        explanation: '[[ist das Auto morgen Abend fertig]]، إذا وافق اليوم.',
      ),
      ListeningQuestion.trueFalse(
        'Der Ersatzwagen ist kostenlos.',
        correct: false,
        explanation: '[[gegen eine kleine Gebühr]]: [[Gebühr]] مبلغ يُدفع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-10',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Tempolimit auf der Autobahn',
    title: 'نقاش: تحديد السرعة على الطريق السريع',
    lines: [
      DialogueLine(
        'Frau Albers',
        'Ich arbeite seit zwölf Jahren als Notärztin, und mein Name ist Silke Albers. Für mich ist die Sache klar: Wir brauchen auf allen Autobahnen ein Limit.',
        'أعمل منذ اثنتي عشرة سنة طبيبة إسعاف، واسمي زيلكه ألبرس. الأمر واضح عندي: نحتاج إلى حدّ للسرعة على كل الطرق السريعة.',
      ),
      DialogueLine(
        'Herr Reuter',
        'Guten Abend, Jens Reuter. Ich fahre als Vertreter sechzigtausend Kilometer im Jahr und halte ein allgemeines Verbot für falsch.',
        'مساء الخير، أنا ينس رويتر. أقود كمندوب مبيعات ستين ألف كيلومتر في السنة، وأرى أن المنع العام خطأ.',
      ),
      DialogueLine(
        'Frau Albers',
        'Bei zweihundert Stundenkilometern hat ein Mensch kaum Zeit zu reagieren. Ich habe die Folgen solcher Unfälle zu oft gesehen.',
        'بسرعة مئتي كيلومتر في الساعة لا يكاد الإنسان يملك وقتاً ليتصرّف. رأيت نتائج هذه الحوادث كثيراً جداً.',
      ),
      DialogueLine(
        'Herr Reuter',
        'Die meisten schweren Unfälle passieren aber auf Landstraßen und nicht auf der Autobahn. Dort müsste man zuerst etwas tun.',
        'لكن أغلب الحوادث الخطيرة تقع على الطرق الريفية وليس على الطريق السريع. هناك يجب أن نفعل شيئاً أوّلاً.',
      ),
      DialogueLine(
        'Frau Albers',
        'Außerdem verbraucht ein Auto bei hohem Tempo viel mehr Benzin. Ein Limit wäre eine billige Maßnahme für das Klima.',
        'ثم إن السيارة تستهلك وقوداً أكثر بكثير بالسرعة العالية. سيكون الحدّ إجراءً رخيصاً لحماية المناخ.',
      ),
      DialogueLine(
        'Herr Reuter',
        'Beim Klima gebe ich Ihnen recht, deshalb bin ich gerade auf ein Elektroauto umgestiegen. Aber nachts, wenn die Straße leer ist, möchte ich selbst entscheiden.',
        'في موضوع المناخ أنت على حق، لذلك انتقلت مؤخّراً إلى سيارة كهربائية. لكن في الليل، عندما يكون الطريق فارغاً، أريد أن أقرّر بنفسي.',
      ),
      DialogueLine(
        'Frau Albers',
        'In allen Nachbarländern gibt es eine Grenze, und niemand beschwert sich darüber.',
        'في كل البلدان المجاورة يوجد حدّ، ولا أحد يشتكي منه.',
      ),
      DialogueLine(
        'Herr Reuter',
        'Ich würde eher moderne Schilder aufstellen, die das Tempo an den Verkehr anpassen. Bei Regen achtzig, bei freier Strecke eben mehr.',
        'أفضّل أن نضع لوحات حديثة تناسب السرعة مع حركة المرور. ثمانون عند المطر، وأكثر عندما يكون الطريق خالياً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Auf anderen Straßen ist es gefährlicher.“',
        options: ['Frau Albers', 'Herr Reuter', 'Beide'],
        answer: 1,
        explanation: 'السيد رويتر: [[Die meisten schweren Unfälle passieren aber auf Landstraßen]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Bei hohem Tempo reagiert man zu langsam.“',
        options: ['Frau Albers', 'Herr Reuter', 'Beide'],
        answer: 0,
        explanation: 'السيدة ألبرس: [[hat ein Mensch kaum Zeit zu reagieren]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Der Klimaschutz ist ein wichtiges Argument.“',
        options: ['Frau Albers', 'Herr Reuter', 'Beide'],
        answer: 2,
        explanation: 'هي تقول [[eine billige Maßnahme für das Klima]]، وهو يوافق: [[Beim Klima gebe ich Ihnen recht]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Das Ausland zeigt, dass ein Limit funktioniert.“',
        options: ['Frau Albers', 'Herr Reuter', 'Beide'],
        answer: 0,
        explanation: 'السيدة ألبرس: [[In allen Nachbarländern gibt es eine Grenze, und niemand beschwert sich darüber]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Die Geschwindigkeit sollte vom Verkehr abhängen.“',
        options: ['Frau Albers', 'Herr Reuter', 'Beide'],
        answer: 1,
        explanation:
            'السيد رويتر يريد لوحات [[die das Tempo an den Verkehr anpassen]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-11',
    levelCode: 'B1',
    kind: ListeningKind.announcement,
    plays: 2,
    titleGerman: 'Letzter Aufruf für Flug 482',
    title: 'النداء الأخير للرحلة 482',
    lines: [
      DialogueLine(
        'Flughafen',
        'Achtung, eine wichtige Information für alle Passagiere nach Lissabon!',
        'انتباه، معلومة مهمّة لكل المسافرين إلى لشبونة!',
      ),
      DialogueLine(
        'Flughafen',
        'Ihr Flug startet heute nicht von Ausgang B zwölf, sondern von C drei. Der Weg dorthin dauert zu Fuß etwa zehn Minuten.',
        'لن تقلع رحلتكم اليوم من البوابة B12، بل من C3. الطريق إليها سيراً على الأقدام يستغرق نحو عشر دقائق.',
      ),
      DialogueLine(
        'Flughafen',
        'Familien mit kleinen Kindern und Personen, die Hilfe benötigen, dürfen zuerst einsteigen.',
        'يُسمح للعائلات التي معها أطفال صغار وللأشخاص الذين يحتاجون إلى مساعدة بالصعود أوّلاً.',
      ),
      DialogueLine(
        'Flughafen',
        'Da die Maschine vollständig ausgebucht ist, bitten wir Sie, größere Taschen kostenlos am Schalter abzugeben.',
        'بما أن الطائرة محجوزة بالكامل، نرجو منكم أن تسلّموا الحقائب الكبيرة مجاناً عند المكتب.',
      ),
      DialogueLine(
        'Flughafen',
        'Der Ausgang schließt um zehn Uhr fünfunddreißig. Danach ist kein Einstieg mehr möglich, auch nicht mit gültiger Bordkarte.',
        'تُغلق البوابة في العاشرة وخمس وثلاثين دقيقة. بعدها لا يمكن الصعود، ولو كانت بطاقة الصعود صالحة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was hat sich geändert?',
        options: ['Die Abflugzeit.', 'Der Ausgang.', 'Das Reiseziel.'],
        answer: 1,
        explanation: '[[nicht von Ausgang B zwölf, sondern von C drei]]: البوابة فقط هي التي تغيّرت.',
      ),
      ListeningQuestion.trueFalse(
        'Wer mit kleinen Kindern reist, steigt vor den anderen ein.',
        correct: true,
        explanation:
            '[[dürfen zuerst einsteigen]]: هذا للعائلات ولمن يحتاج إلى مساعدة.',
      ),
      ListeningQuestion(
        'Warum soll man große Taschen abgeben?',
        options: [
          'Weil das Flugzeug voll ist.',
          'Weil sie zu schwer sind.',
          'Weil sie kontrolliert werden.',
        ],
        answer: 0,
        explanation: '[[Da die Maschine vollständig ausgebucht ist]]: [[Maschine]] هنا هي الطائرة، و[[ausgebucht]] تعني أن كل المقاعد محجوزة.',
      ),
      ListeningQuestion.trueFalse(
        'Mit einer Bordkarte kann man auch später noch einsteigen.',
        correct: false,
        explanation:
            '[[auch nicht mit gültiger Bordkarte]]: بعد الإغلاق لا يصعد أحد.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-12',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Vortrag: Bienen mitten in der Stadt',
    title: 'محاضرة: النحل في وسط المدينة',
    lines: [
      DialogueLine(
        'Imker Falk',
        'Schönen guten Tag! Ich heiße Robert Falk und halte seit fünfzehn Jahren Bienen, und zwar auf dem Dach eines Kaufhauses.',
        'نهاركم سعيد! اسمي روبرت فالك، وأربّي النحل منذ خمس عشرة سنة، وذلك على سطح متجر كبير.',
      ),
      DialogueLine(
        'Imker Falk',
        'Die meisten Leute wundern sich darüber. Dabei finden Bienen in der Stadt oft mehr Nahrung als auf dem Land, wo es riesige Felder mit nur einer Pflanze gibt.',
        'يستغرب أغلب الناس ذلك. مع أن النحل يجد في المدينة كثيراً ما غذاءً أكثر من الريف، حيث توجد حقول شاسعة فيها نبات واحد فقط.',
      ),
      DialogueLine(
        'Imker Falk',
        'In Parks und auf Balkonen blüht dagegen vom Frühling bis zum Herbst immer etwas anderes.',
        'أمّا في الحدائق وعلى الشرفات فيُزهر دائماً شيء مختلف من الربيع إلى الخريف.',
      ),
      DialogueLine(
        'Imker Falk',
        'Ein Volk hat im Sommer bis zu fünfzigtausend Tiere. Trotzdem wurde bei uns noch nie ein Kunde gestochen, denn die Bienen fliegen weit über den Köpfen.',
        'في الخلية صيفاً ما يصل إلى خمسين ألف نحلة. مع ذلك لم يُلسع أي زبون عندنا أبداً، لأن النحل يطير عالياً فوق الرؤوس.',
      ),
      DialogueLine(
        'Imker Falk',
        'Mein Honig wird jedes Jahr untersucht. Er ist überraschend sauber, weil die Tiere den Schmutz der Luft herausfiltern.',
        'يُفحص عسلي كل سنة. وهو نظيف على نحو مفاجئ، لأن النحل يصفّي أوساخ الهواء.',
      ),
      DialogueLine(
        'Imker Falk',
        'Wenn Sie helfen möchten, müssen Sie kein Imker werden. Pflanzen Sie einfach Kräuter auf den Balkon und lassen Sie ein paar davon blühen.',
        'إذا أردتم أن تساعدوا فلا يجب أن تصبحوا مربّي نحل. ازرعوا ببساطة أعشاباً على الشرفة واتركوا بعضها يُزهر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wo leben die Bienen von Herrn Falk?',
        options: [
          'In einem Park.',
          'Auf einem Bauernhof.',
          'Oben auf einem Geschäft.',
        ],
        answer: 2,
        explanation:
            '[[auf dem Dach eines Kaufhauses]]: [[Kaufhaus]] متجر كبير.',
      ),
      ListeningQuestion(
        'Warum geht es Bienen in der Stadt gut?',
        options: [
          'Weil dort viele verschiedene Pflanzen blühen.',
          'Weil es dort wärmer ist.',
          'Weil die Menschen sie füttern.',
        ],
        answer: 0,
        explanation: '[[blüht dagegen vom Frühling bis zum Herbst immer etwas anderes]]: في الريف نبات واحد في الحقول الكبيرة.',
      ),
      ListeningQuestion(
        'Welche Erfahrung hat das Kaufhaus gemacht?',
        options: [
          'Einige Kunden hatten Angst.',
          'Es gab nie Probleme mit Stichen.',
          'Die Bienen flogen in die Räume.',
        ],
        answer: 1,
        explanation: '[[wurde bei uns noch nie ein Kunde gestochen]]: النحل يطير عالياً فوق الزبائن.',
      ),
      ListeningQuestion(
        'Was sagt er über den Honig?',
        options: [
          'Er ist teurer als anderer.',
          'Er schmeckt nach Kräutern.',
          'Er enthält wenig Schmutz.',
        ],
        answer: 2,
        explanation: '[[Er ist überraschend sauber]]: يُفحص العسل كل سنة.',
      ),
      ListeningQuestion(
        'Was empfiehlt er den Zuhörern?',
        options: [
          'Selbst Bienen zu kaufen.',
          'Kräuter wachsen zu lassen.',
          'Mehr Honig zu essen.',
        ],
        answer: 1,
        explanation: '[[Pflanzen Sie einfach Kräuter auf den Balkon]]: هكذا يجد النحل غذاءً، ولا يحتاج أحد إلى تربية النحل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-13',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Ein Wochenende in Wien',
    title: 'عطلة نهاية أسبوع في فيينا',
    lines: [
      DialogueLine(
        'Clara',
        'Na, Youssef, wie war euer Wochenende in Wien? Ihr wart doch mit dem Nachtzug unterwegs, oder?',
        'كيف كانت عطلتكم في فيينا يا يوسف؟ سافرتم بالقطار الليلي، أليس كذلك؟',
      ),
      DialogueLine(
        'Youssef',
        'Hin ja, aber zurück sind wir geflogen. Im Zug konnte ich kein Auge zumachen, weil der Mann über mir so laut geschnarcht hat.',
        'ذهاباً نعم، لكننا رجعنا بالطائرة. لم أستطع أن أنام لحظة في القطار، لأن الرجل الذي فوقي كان يشخر بصوت عالٍ جداً.',
      ),
      DialogueLine(
        'Clara',
        'Oje! Und das Hotel? Du hattest doch etwas ganz Zentrales gefunden.',
        'يا للأسف! والفندق؟ كنت قد وجدت شيئاً في الوسط تماماً.',
      ),
      DialogueLine(
        'Youssef',
        'Das war klein, aber sauber, und das Frühstück war fantastisch. Nur der Aufzug war außer Betrieb, und wir wohnten im fünften Stock!',
        'كان صغيراً لكنه نظيف، والفطور رائع. المصعد فقط كان معطّلاً، وكنّا نسكن في الطابق الخامس!',
      ),
      DialogueLine(
        'Clara',
        'Dann habt ihr euch den Kuchen ja verdient. Wart ihr auch in der Oper?',
        'إذن استحققتم الكعك. هل ذهبتم إلى الأوبرا أيضاً؟',
      ),
      DialogueLine(
        'Youssef',
        'Eigentlich wollten wir, aber die Karten waren uns zu teuer. Stattdessen haben wir uns ein kostenloses Konzert im Park angehört. Das war fast noch schöner.',
        'كنّا نريد ذلك في الأصل، لكن التذاكر كانت غالية علينا. بدلاً من ذلك استمعنا إلى حفلة مجانية في الحديقة. وكان ذلك أجمل تقريباً.',
      ),
      DialogueLine(
        'Clara',
        'Klingt herrlich. Würdest du noch einmal hinfahren?',
        'يبدو ذلك رائعاً. هل تسافر إليها مرّة أخرى؟',
      ),
      DialogueLine(
        'Youssef',
        'Sofort! Aber das nächste Mal nehme ich mir eine ganze Woche Zeit, denn wir haben höchstens die Hälfte gesehen.',
        'فوراً! لكني في المرّة القادمة آخذ أسبوعاً كاملاً، لأننا لم نر إلا النصف على الأكثر.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Youssef ist mit dem Nachtzug nach Hause gefahren.',
        correct: false,
        explanation:
            '[[zurück sind wir geflogen]]: القطار الليلي كان في الذهاب فقط.',
      ),
      ListeningQuestion.trueFalse(
        'Youssef konnte im Zug nicht schlafen.',
        correct: true,
        explanation: '[[Im Zug konnte ich kein Auge zumachen]]: [[kein Auge zumachen]] يعني ألا ينام الإنسان أبداً.',
      ),
      ListeningQuestion.trueFalse(
        'Im Hotel musste man die Treppe benutzen.',
        correct: true,
        explanation: '[[der Aufzug war außer Betrieb]]: المصعد معطّل، إذن بقي الدرج فقط.',
      ),
      ListeningQuestion.trueFalse(
        'In der Oper hat es ihnen gut gefallen.',
        correct: false,
        explanation: '[[die Karten waren uns zu teuer]]: لم يذهبوا إلى الأوبرا، بل إلى حفلة في الحديقة.',
      ),
      ListeningQuestion.trueFalse(
        'Youssef möchte wieder nach Wien reisen.',
        correct: true,
        explanation: '[[das nächste Mal nehme ich mir eine ganze Woche Zeit]]: وعن سؤال كلارا أجاب [[Sofort!]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-14',
    levelCode: 'B1',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Die Verkehrslage am Morgen',
    title: 'حالة المرور في الصباح',
    lines: [
      DialogueLine(
        'Antenne Mittelland',
        'Sieben Uhr dreißig auf Antenne Mittelland, und hier kommt die Verkehrslage.',
        'السابعة والنصف على «أنتنه ميتللاند»، وإليكم حالة المرور.',
      ),
      DialogueLine(
        'Antenne Mittelland',
        'Auf der A sieben Richtung Süden gibt es sechs Kilometer Stau, da ein Lastwagen Orangen verloren hat. Die rechte Spur ist gesperrt.',
        'على الطريق السريع A7 نحو الجنوب ازدحام طوله ستة كيلومترات، لأن شاحنة سقط منها برتقال. المسار الأيمن مغلق.',
      ),
      DialogueLine(
        'Antenne Mittelland',
        'Wer nach Göttingen will, fährt am besten schon in Northeim ab und nimmt die Landstraße.',
        'من يريد الذهاب إلى غوتنغن، فالأفضل أن يخرج من الطريق في نورتهايم ويأخذ الطريق الريفي.',
      ),
      DialogueLine(
        'Antenne Mittelland',
        'In der Innenstadt fahren die Busse heute wieder normal, der Streik ist seit Mitternacht vorbei.',
        'في وسط المدينة تسير الحافلات اليوم من جديد كالعادة، فقد انتهى الإضراب منذ منتصف الليل.',
      ),
      DialogueLine(
        'Antenne Mittelland',
        'Und Vorsicht rund um die Grundschulen: Heute ist der erste Schultag, und viele Kinder sind zum ersten Mal allein unterwegs!',
        'وانتبهوا حول المدارس الابتدائية: اليوم أوّل يوم دراسي، وأطفال كثيرون في الطريق وحدهم لأول مرّة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum gibt es einen Stau?',
        options: [
          'Wegen einer Baustelle.',
          'Wegen eines Unfalls mit einem Bus.',
          'Weil Obst auf der Straße liegt.',
        ],
        answer: 2,
        explanation: '[[da ein Lastwagen Orangen verloren hat]]: البرتقال فاكهة، وهو على الطريق.',
      ),
      ListeningQuestion.trueFalse(
        'Autofahrer nach Göttingen sollen die Autobahn früher verlassen.',
        correct: true,
        explanation: '[[fährt am besten schon in Northeim ab]]: [[abfahren]] هنا يعني الخروج من الطريق السريع.',
      ),
      ListeningQuestion.trueFalse(
        'Die Busfahrer streiken heute noch.',
        correct: false,
        explanation: '[[der Streik ist seit Mitternacht vorbei]]: الحافلات تسير كالعادة.',
      ),
      ListeningQuestion(
        'Warum soll man heute besonders aufpassen?',
        options: [
          'Weil viele Schulkinder auf dem Weg sind.',
          'Weil die Straßen glatt sind.',
          'Weil eine Schule brennt.',
        ],
        answer: 0,
        explanation: '[[Heute ist der erste Schultag]]: أطفال كثيرون يذهبون وحدهم لأول مرّة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-15',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Arbeiten im Homeoffice',
    title: 'نقاش: العمل من البيت',
    lines: [
      DialogueLine(
        'Frau Winkler',
        'Ich heiße Petra Winkler und führe eine kleine Softwarefirma. Seit einem Jahr verlange ich wieder drei Tage Anwesenheit im Büro.',
        'اسمي بيترا فينكلر وأدير شركة برمجيات صغيرة. منذ سنة أطلب من جديد الحضور إلى المكتب ثلاثة أيام.',
      ),
      DialogueLine(
        'Herr Osman',
        'Guten Tag, Idris Osman. Ich bin Übersetzer und arbeite seit vier Jahren fast nur zu Hause. Zurück ins Büro möchte ich nicht mehr.',
        'مرحباً، أنا إدريس عثمان. أعمل مترجماً، ومنذ أربع سنوات أعمل في البيت تقريباً فقط. لا أريد أن أعود إلى المكتب.',
      ),
      DialogueLine(
        'Frau Winkler',
        'Neue Mitarbeiter lernen viel langsamer, wenn sie niemanden schnell etwas fragen können.',
        'يتعلّم الموظّفون الجدد ببطء أكبر بكثير إذا لم يستطيعوا أن يسألوا أحداً بسرعة.',
      ),
      DialogueLine(
        'Herr Osman',
        'Das gilt vielleicht für Anfänger. Ich konzentriere mich zu Hause besser, weil nicht dauernd ein Telefon klingelt.',
        'ربما يصحّ ذلك مع المبتدئين. أنا أركّز في البيت أفضل، لأن الهاتف لا يرنّ باستمرار.',
      ),
      DialogueLine(
        'Frau Winkler',
        'Die besten Ideen entstehen bei uns allerdings in der Kaffeeküche und nicht vor dem Bildschirm.',
        'لكن أفضل الأفكار تنشأ عندنا في مطبخ القهوة، وليس أمام الشاشة.',
      ),
      DialogueLine(
        'Herr Osman',
        'Dafür spare ich jeden Tag neunzig Minuten Fahrt. In dieser Zeit bringe ich meinen Sohn in den Kindergarten.',
        'في المقابل أوفّر كل يوم تسعين دقيقة من الطريق. في هذا الوقت آخذ ابني إلى الروضة.',
      ),
      DialogueLine(
        'Frau Winkler',
        'Natürlich, Eltern hilft das sehr, deshalb erlaube ich ja zwei Tage. Man muss aber aufpassen, dass man abends wirklich Schluss macht.',
        'طبعاً، هذا يساعد الآباء والأمهات كثيراً، لذلك أسمح بيومين. لكن يجب الانتباه إلى التوقّف فعلاً في المساء.',
      ),
      DialogueLine(
        'Herr Osman',
        'Das stimmt leider. Am Anfang habe ich oft bis zehn Uhr nachts gearbeitet. Jetzt mache ich um fünf den Computer aus, egal was kommt.',
        'هذا صحيح للأسف. في البداية عملت كثيراً حتى العاشرة ليلاً. الآن أطفئ الحاسوب في الخامسة، مهما حدث.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Im Büro wird man öfter gestört.“',
        options: ['Frau Winkler', 'Herr Osman', 'Beide'],
        answer: 1,
        explanation: '[[weil nicht dauernd ein Telefon klingelt]]: السيد عثمان يركّز في البيت أفضل.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Wer neu ist, braucht den Kontakt zu Kollegen.“',
        options: ['Frau Winkler', 'Herr Osman', 'Beide'],
        answer: 0,
        explanation: '[[Neue Mitarbeiter lernen viel langsamer]]: السيدة فينكلر تتحدّث عن الموظّفين الجدد الذين لا يجدون من يسألونه.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Zu Hause arbeitet man leicht zu lange.“',
        options: ['Frau Winkler', 'Herr Osman', 'Beide'],
        answer: 2,
        explanation: '[[dass man abends wirklich Schluss macht]]: السيدة فينكلر تحذّر من ذلك، والسيد عثمان يؤكّده: [[oft bis zehn Uhr nachts gearbeitet]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Für Familien ist Homeoffice praktisch.“',
        options: ['Frau Winkler', 'Herr Osman', 'Beide'],
        answer: 2,
        explanation: '[[Eltern hilft das sehr]]: هي تقول هذا، وهو يأخذ ابنه إلى الروضة في وقت الطريق.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Beim Kaffee kommen die guten Einfälle.“',
        options: ['Frau Winkler', 'Herr Osman', 'Beide'],
        answer: 0,
        explanation: '[[Die besten Ideen entstehen bei uns allerdings in der Kaffeeküche]]: [[Einfall]] يعني فكرة، والمتكلّمة هي السيدة فينكلر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-16',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Der Heizungsableser kommt',
    title: 'قراءة عدّاد التدفئة',
    lines: [
      DialogueLine(
        'Hausverwaltung',
        'Guten Tag, hier ist die Hausverwaltung Krämer mit einer Nachricht für alle Mieter der Rosenstraße vierzehn.',
        'مرحباً، هنا إدارة العقارات «كريمر» برسالة لكل المستأجرين في شارع «روزن» رقم أربعة عشر.',
      ),
      DialogueLine(
        'Hausverwaltung',
        'Am kommenden Dienstag werden zwischen acht und zwölf Uhr die Heizkörper abgelesen. Bitte sorgen Sie dafür, dass jemand zu Hause ist.',
        'يوم الثلاثاء القادم تُقرأ عدّادات التدفئة بين الثامنة والثانية عشرة. نرجو أن يكون أحد في البيت.',
      ),
      DialogueLine(
        'Hausverwaltung',
        'Sollten Sie verhindert sein, können Sie den Schlüssel gern bei einem Nachbarn lassen oder uns ein Foto der Zahlen schicken.',
        'إذا لم تستطيعوا الحضور، يمكنكم أن تتركوا المفتاح عند أحد الجيران، أو أن ترسلوا إلينا صورة للأرقام.',
      ),
      DialogueLine(
        'Hausverwaltung',
        'Stellen Sie bitte vorher Möbel zur Seite, die vor der Heizung stehen, sonst dauert alles viel länger.',
        'أبعدوا قبل ذلك من فضلكم الأثاث الذي أمام المدفأة، وإلا فسيستغرق كل شيء وقتاً أطول بكثير.',
      ),
      DialogueLine(
        'Hausverwaltung',
        'Wer den Termin ohne Nachricht verpasst, muss einen zweiten Besuch selbst bezahlen. Vielen Dank für Ihr Verständnis!',
        'من يفوّت الموعد بلا إخبار فعليه أن يدفع هو تكاليف الزيارة الثانية. شكراً جزيلاً لتفهّمكم!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Der Termin ist am Vormittag.',
        correct: true,
        explanation:
            '[[zwischen acht und zwölf Uhr]]: هذا الوقت كلّه قبل الظهر.',
      ),
      ListeningQuestion(
        'Was kann man machen, wenn man nicht da ist?',
        options: [
          'Den Termin auf Mittwoch verlegen.',
          'Ein Foto der Zahlen schicken.',
          'Den Schlüssel in den Briefkasten werfen.',
        ],
        answer: 1,
        explanation: '[[uns ein Foto der Zahlen schicken]]: أو يترك المفتاح عند أحد الجيران، وليس في صندوق البريد.',
      ),
      ListeningQuestion.trueFalse(
        'Die Möbel sollen vor der Heizung stehen bleiben.',
        correct: false,
        explanation: '[[Stellen Sie bitte vorher Möbel zur Seite]]: يجب إبعادها حتى يصل الموظّف إلى المدفأة.',
      ),
      ListeningQuestion(
        'Was passiert, wenn man den Termin einfach vergisst?',
        options: [
          'Die Heizung wird ausgeschaltet.',
          'Nichts, der Mann kommt wieder.',
          'Der nächste Besuch kostet Geld.',
        ],
        answer: 2,
        explanation: '[[muss einen zweiten Besuch selbst bezahlen]]: هذا لمن لم يخبرهم مسبقاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-17',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Rundfahrt durch den Hafen',
    title: 'جولة بحرية في الميناء',
    lines: [
      DialogueLine(
        'Kapitän',
        'Moin und willkommen an Bord! Ich bin Kapitän Harms, und wir fahren jetzt eine gute Stunde durch einen der größten Häfen Europas.',
        'مرحباً بكم على متن السفينة! أنا القبطان هارمس، وسنبحر الآن أكثر من ساعة بقليل في أحد أكبر موانئ أوروبا.',
      ),
      DialogueLine(
        'Kapitän',
        'Ein Hinweis zur Sicherheit: Bleiben Sie bitte sitzen, wenn wir unter Brücken durchfahren. Bei Hochwasser ist da oben nämlich nicht viel Platz.',
        'ملاحظة للسلامة: ابقوا جالسين من فضلكم عندما نمرّ تحت الجسور. فعند ارتفاع الماء لا يبقى مكان كبير في الأعلى.',
      ),
      DialogueLine(
        'Kapitän',
        'Links sehen Sie die alten Lagerhäuser. Früher lagen dort Kaffee, Tee und Teppiche, heute sind es Büros und sehr teure Wohnungen.',
        'على اليسار ترون المخازن القديمة. كان فيها قديماً قهوة وشاي وسجّاد، واليوم فيها مكاتب وشقق غالية جداً.',
      ),
      DialogueLine(
        'Kapitän',
        'Das Containerschiff vor uns kommt aus Shanghai. Es ist länger als drei Fußballfelder, aber an Bord arbeiten nur zweiundzwanzig Menschen.',
        'سفينة الحاويات التي أمامنا قادمة من شنغهاي. هي أطول من ثلاثة ملاعب كرة قدم، لكن لا يعمل عليها إلا اثنان وعشرون شخصاً.',
      ),
      DialogueLine(
        'Kapitän',
        'Als ich vor dreißig Jahren anfing, dauerte es eine Woche, so ein Schiff zu entladen. Heute schaffen die Kräne das in anderthalb Tagen.',
        'عندما بدأت العمل قبل ثلاثين سنة كان تفريغ سفينة كهذه يستغرق أسبوعاً. اليوم تنجز الرافعات ذلك في يوم ونصف.',
      ),
      DialogueLine(
        'Kapitän',
        'Wir halten gleich kurz am Fischmarkt. Wer dort aussteigen will, kann mit derselben Fahrkarte später wieder zusteigen.',
        'سنتوقّف بعد قليل عند سوق السمك. من يريد أن ينزل هناك يستطيع أن يصعد لاحقاً بالتذكرة نفسها.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was soll man unter den Brücken tun?',
        options: [
          'Nicht aufstehen.',
          'Nicht fotografieren.',
          'Ins Innere des Schiffes gehen.',
        ],
        answer: 0,
        explanation:
            '[[Bleiben Sie bitte sitzen]]: لأن المكان ضيّق عندما يرتفع الماء.',
      ),
      ListeningQuestion(
        'Was befindet sich heute in den Lagerhäusern?',
        options: ['Kaffee und Tee.', 'Ein Museum.', 'Wohnungen und Büros.'],
        answer: 2,
        explanation: '[[heute sind es Büros und sehr teure Wohnungen]]: القهوة والشاي كانا هناك قديماً ([[früher]]).',
      ),
      ListeningQuestion(
        'Was ist an dem Schiff aus Shanghai erstaunlich?',
        options: [
          'Es fährt ohne Menschen.',
          'Es ist riesig, hat aber wenig Personal.',
          'Es ist sehr alt.',
        ],
        answer: 1,
        explanation: '[[an Bord arbeiten nur zweiundzwanzig Menschen]]: مع أن السفينة أطول من ثلاثة ملاعب.',
      ),
      ListeningQuestion(
        'Was hat sich in den letzten dreißig Jahren verändert?',
        options: [
          'Es kommen weniger Schiffe.',
          'Die Schiffe sind langsamer.',
          'Das Entladen geht viel schneller.',
        ],
        answer: 2,
        explanation: '[[Heute schaffen die Kräne das in anderthalb Tagen]]: قبل ثلاثين سنة كان يستغرق أسبوعاً.',
      ),
      ListeningQuestion(
        'Was gilt am Fischmarkt?',
        options: [
          'Man darf die Fahrt dort unterbrechen.',
          'Man muss dort umsteigen.',
          'Man braucht eine neue Karte.',
        ],
        answer: 0,
        explanation: '[[kann mit derselben Fahrkarte später wieder zusteigen]]: [[zusteigen]] يعني الصعود في الطريق.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-18',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Vor dem Vorstellungsgespräch',
    title: 'قبل مقابلة العمل',
    lines: [
      DialogueLine(
        'Rania',
        'Oliver, du arbeitest doch in der Personalabteilung. Darf ich dich etwas fragen? Morgen habe ich ein Vorstellungsgespräch.',
        'أوليفر، أنت تعمل في قسم الموظّفين. هل أستطيع أن أسألك شيئاً؟ لديّ غداً مقابلة عمل.',
      ),
      DialogueLine(
        'Oliver',
        'Gratuliere! Ist das die Stelle in der Apotheke, von der du mir erzählt hast?',
        'مبروك! هل هو العمل في الصيدلية الذي حدّثتني عنه؟',
      ),
      DialogueLine(
        'Rania',
        'Nein, dort habe ich eine Absage bekommen. Es ist ein Labor am Stadtrand, und die Aufgaben gefallen mir sogar besser.',
        'لا، جاءني من هناك رفض. إنه مختبر على طرف المدينة، والمهام تعجبني أكثر.',
      ),
      DialogueLine(
        'Oliver',
        'Umso besser! Lies dir auf jeden Fall die Internetseite der Firma genau durch. Danach wird fast immer gefragt.',
        'هذا أفضل! اقرئي بالتأكيد موقع الشركة بدقّة. فهم يسألون عن ذلك دائماً تقريباً.',
      ),
      DialogueLine(
        'Rania',
        'Das habe ich schon gemacht. Mehr Sorgen macht mir die Frage nach dem Gehalt. Was soll ich da antworten?',
        'فعلت ذلك. يقلقني أكثر السؤال عن الراتب. بماذا أجيب؟',
      ),
      DialogueLine(
        'Oliver',
        'Nenne ruhig eine konkrete Zahl, aber informiere dich vorher, was in dieser Branche üblich ist. Und entschuldige dich nicht dafür!',
        'اذكري بثقة رقماً محدّداً، لكن اعرفي قبل ذلك ما المعتاد في هذا المجال. ولا تعتذري عنه!',
      ),
      DialogueLine(
        'Rania',
        'Gut. Und ist ein Hosenanzug zu elegant für ein Labor?',
        'حسناً. وهل البدلة أنيقة أكثر من اللازم لمختبر؟',
      ),
      DialogueLine(
        'Oliver',
        'Etwas zu schick ist besser als zu locker. Hauptsache, du fühlst dich darin wohl. Ruf mich an, sobald du fertig bist!',
        'الأناقة الزائدة قليلاً أفضل من اللباس العادي جداً. المهمّ أن تكوني مرتاحة فيها. اتصلي بي حالما تنتهين!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Rania hat ein Gespräch in einer Apotheke.',
        correct: false,
        explanation: '[[dort habe ich eine Absage bekommen]]: المقابلة في مختبر، والصيدلية رفضتها.',
      ),
      ListeningQuestion.trueFalse(
        'Oliver kennt sich mit Bewerbungen aus.',
        correct: true,
        explanation: '[[du arbeitest doch in der Personalabteilung]]: هذا القسم يختار الموظّفين.',
      ),
      ListeningQuestion.trueFalse(
        'Rania hat sich schon über die Firma informiert.',
        correct: true,
        explanation:
            '[[Das habe ich schon gemacht]]: تتحدّث عن قراءة موقع الشركة.',
      ),
      ListeningQuestion.trueFalse(
        'Oliver rät ihr, beim Gehalt keine Zahl zu sagen.',
        correct: false,
        explanation: '[[Nenne ruhig eine konkrete Zahl]]: ينصحها بالعكس.',
      ),
      ListeningQuestion.trueFalse(
        'Oliver findet elegante Kleidung in Ordnung.',
        correct: true,
        explanation: '[[Etwas zu schick ist besser als zu locker]]: [[schick]] يعني أنيقاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-19',
    levelCode: 'B1',
    kind: ListeningKind.announcement,
    plays: 2,
    titleGerman: 'Die Bibliothek schließt gleich',
    title: 'المكتبة تُغلق بعد قليل',
    lines: [
      DialogueLine(
        'Stadtbibliothek',
        'Liebe Besucherinnen und Besucher, unsere Bibliothek schließt in einer Viertelstunde.',
        'زوارنا الكرام، ستُغلق مكتبتنا بعد ربع ساعة.',
      ),
      DialogueLine(
        'Stadtbibliothek',
        'Wenn Sie noch Bücher ausleihen möchten, benutzen Sie bitte die Automaten neben dem Eingang. Die Theke ist bereits geschlossen.',
        'إذا أردتم استعارة كتب، فاستعملوا من فضلكم الأجهزة التي بجانب المدخل. مكتب الاستقبال مغلق الآن.',
      ),
      DialogueLine(
        'Stadtbibliothek',
        'Denken Sie auch an Ihre Sachen in den Schließfächern, denn diese werden jeden Abend geleert.',
        'تذكّروا أيضاً أغراضكم في الخزائن، لأنها تُفرغ كل مساء.',
      ),
      DialogueLine(
        'Stadtbibliothek',
        'Ab nächster Woche haben wir übrigens längere Öffnungszeiten: Donnerstags sind wir dann bis zweiundzwanzig Uhr für Sie da.',
        'بالمناسبة، ابتداءً من الأسبوع القادم تطول أوقات العمل عندنا: سنكون في خدمتكم كل خميس حتى العاشرة ليلاً.',
      ),
      DialogueLine(
        'Stadtbibliothek',
        'Für unseren Leseabend mit einer jungen Autorin am Monatsende gibt es noch freie Plätze. Sie können sich online anmelden.',
        'ما زالت هناك أماكن في أمسية القراءة مع كاتبة شابّة في آخر الشهر. يمكنكم أن تسجّلوا عبر الإنترنت.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Man kann jetzt keine Bücher mehr ausleihen.',
        correct: false,
        explanation: '[[benutzen Sie bitte die Automaten neben dem Eingang]]: المكتب مغلق، لكن الأجهزة تعمل.',
      ),
      ListeningQuestion(
        'Was passiert abends mit den Schließfächern?',
        options: [
          'Sie werden repariert.',
          'Sie werden leer gemacht.',
          'Sie werden verkauft.',
        ],
        answer: 1,
        explanation: '[[diese werden jeden Abend geleert]]: [[leeren]] من [[leer]]: يُفرغ.',
      ),
      ListeningQuestion(
        'Was ist ab nächster Woche neu?',
        options: [
          'Man kann sonntags kommen.',
          'Der Ausweis wird teurer.',
          'Donnerstags ist länger geöffnet.',
        ],
        answer: 2,
        explanation: '[[Donnerstags sind wir dann bis zweiundzwanzig Uhr für Sie da]]: هذا وقت أطول من المعتاد.',
      ),
      ListeningQuestion.trueFalse(
        'Für die Lesung kann man sich noch anmelden.',
        correct: true,
        explanation: '[[gibt es noch freie Plätze]]: والتسجيل عبر الإنترنت.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-20',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Handys im Konzert',
    title: 'نقاش: الهواتف في الحفلات',
    lines: [
      DialogueLine(
        'Frau Brandt',
        'Mein Name ist Lena Brandt, ich bin Sängerin. Bei meinen Konzerten müssen alle ihr Telefon am Eingang abgeben.',
        'اسمي لينا برانت، وأنا مغنّية. في حفلاتي على الجميع أن يسلّموا هواتفهم عند المدخل.',
      ),
      DialogueLine(
        'Herr Nowak',
        'Piotr Nowak, ich gehe jeden Monat auf zwei Konzerte. So eine Regel empfinde ich als Bevormundung. Ich bin doch kein Kind mehr!',
        'بيوتر نوفاك، أذهب كل شهر إلى حفلتين. أشعر أن هذه القاعدة وصاية عليّ. لم أعد طفلاً!',
      ),
      DialogueLine(
        'Frau Brandt',
        'Von der Bühne sehe ich sonst nur kleine Lichter statt Gesichter. Das macht es schwer, mit dem Publikum in Kontakt zu kommen.',
        'من المسرح لا أرى عندها إلا أضواء صغيرة بدل الوجوه. وهذا يصعّب التواصل مع الجمهور.',
      ),
      DialogueLine(
        'Herr Nowak',
        'Dass ständiges Filmen nervt, sehe ich auch so. Wenn jemand vor mir das Handy hochhält, ärgere ich mich.',
        'أرى أنا أيضاً أن التصوير المستمرّ مزعج. أنزعج عندما يرفع أحد أمامي هاتفه.',
      ),
      DialogueLine(
        'Frau Brandt',
        'Außerdem landen neue Lieder im Internet, bevor sie überhaupt fertig sind. Für uns Künstler ist das ein echtes Problem.',
        'ثم إن الأغاني الجديدة تصل إلى الإنترنت قبل أن تكتمل أصلاً. هذه مشكلة حقيقية لنا نحن الفنانين.',
      ),
      DialogueLine(
        'Herr Nowak',
        'Aber ein kurzes Video ist für mich eine schöne Erinnerung. Meine Freunde sind dadurch schon auf viele Bands aufmerksam geworden.',
        'لكن مقطعاً قصيراً ذكرى جميلة عندي. وقد عرف أصدقائي فرقاً كثيرة بهذه الطريقة.',
      ),
      DialogueLine(
        'Frau Brandt',
        'Nach dem Abend erzählen mir viele, dass sie die Musik zum ersten Mal seit Jahren wirklich gehört haben.',
        'بعد الأمسية يحكي لي كثيرون أنهم سمعوا الموسيقى حقاً لأول مرّة منذ سنوات.',
      ),
      DialogueLine(
        'Herr Nowak',
        'Und was ist, wenn zu Hause mit den Kindern etwas passiert? Ich muss erreichbar sein. Man könnte doch einfach nur das erste Lied zum Filmen freigeben.',
        'وماذا لو حدث شيء للأطفال في البيت؟ يجب أن يستطيع الناس الاتصال بي. يمكن ببساطة أن يُسمح بتصوير الأغنية الأولى فقط.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Viele Handys im Publikum stören.“',
        options: ['Frau Brandt', 'Herr Nowak', 'Beide'],
        answer: 2,
        explanation: '[[Dass ständiges Filmen nervt, sehe ich auch so]]: كلاهما يجد ذلك مزعجاً، مع أن السيد نوفاك ضدّ المنع.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Durch Videos lernen andere neue Musik kennen.“',
        options: ['Frau Brandt', 'Herr Nowak', 'Beide'],
        answer: 1,
        explanation: '[[Meine Freunde sind dadurch schon auf viele Bands aufmerksam geworden]]: السيد نوفاك يدافع عن المقاطع القصيرة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Ohne Handy erlebt man das Konzert intensiver.“',
        options: ['Frau Brandt', 'Herr Nowak', 'Beide'],
        answer: 0,
        explanation: '[[dass sie die Musik zum ersten Mal seit Jahren wirklich gehört haben]]: السيدة برانت تنقل كلام جمهورها.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Ich möchte im Notfall angerufen werden können.“',
        options: ['Frau Brandt', 'Herr Nowak', 'Beide'],
        answer: 1,
        explanation:
            '[[Ich muss erreichbar sein]]: السيد نوفاك يفكّر في أطفاله.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Unfertige Lieder sollten nicht öffentlich werden.“',
        options: ['Frau Brandt', 'Herr Nowak', 'Beide'],
        answer: 0,
        explanation: '[[bevor sie überhaupt fertig sind]]: السيدة برانت فنانة، وهذه مشكلة عندها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-21',
    levelCode: 'B1',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Der Küchentipp: Brot von gestern',
    title: 'نصيحة المطبخ: خبز الأمس',
    lines: [
      DialogueLine(
        'Radio Morgenrot',
        'In unserem Küchentipp geht es heute um etwas, das in fast jedem Haushalt weggeworfen wird: altes Brot.',
        'نصيحة المطبخ اليوم عن شيء يُرمى في كل بيت تقريباً: الخبز القديم.',
      ),
      DialogueLine(
        'Radio Morgenrot',
        'Schneiden Sie es in Scheiben und legen Sie diese kurz in Milch, die Sie vorher mit zwei Eiern vermischt haben.',
        'قطّعوه شرائح، وضعوها قليلاً في حليب خلطتموه قبل ذلك ببيضتين.',
      ),
      DialogueLine(
        'Radio Morgenrot',
        'Dann braten Sie alles bei mittlerer Hitze in etwas Butter, bis es goldbraun ist.',
        'ثم اقلوا كل شيء على نار متوسّطة في قليل من الزبدة حتى يصبح ذهبي اللون.',
      ),
      DialogueLine(
        'Radio Morgenrot',
        'Mit Zucker und Apfelmus wird daraus ein Nachtisch, mit Käse und Kräutern ein schnelles Abendessen.',
        'مع السكّر وهريس التفاح يصبح حلوى، ومع الجبن والأعشاب عشاءً سريعاً.',
      ),
      DialogueLine(
        'Radio Morgenrot',
        'Aber Achtung: Sobald Sie Schimmel entdecken, gehört das ganze Brot in den Müll. Nur die Stelle wegzuschneiden reicht nicht!',
        'لكن انتبهوا: إذا اكتشفتم عفناً فمكان الخبز كلّه في القمامة. لا يكفي أن تقطعوا ذلك الجزء فقط!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Worum geht es im Tipp?',
        options: [
          'Wie man selbst Brot backt.',
          'Wie man altes Brot verwendet.',
          'Wie Brot länger frisch bleibt.',
        ],
        answer: 1,
        explanation: '[[etwas, das in fast jedem Haushalt weggeworfen wird: altes Brot]]: الوصفة تستعمله بدل رميه.',
      ),
      ListeningQuestion.trueFalse(
        'Das Brot wird in der Pfanne zubereitet.',
        correct: true,
        explanation: '[[braten Sie alles bei mittlerer Hitze in etwas Butter]]: [[braten]] يكون في المقلاة.',
      ),
      ListeningQuestion.trueFalse(
        'Das Gericht schmeckt nur süß.',
        correct: false,
        explanation: '[[mit Käse und Kräutern ein schnelles Abendessen]]: يمكن أن يكون مالحاً أيضاً.',
      ),
      ListeningQuestion(
        'Was soll man bei Schimmel tun?',
        options: [
          'Die Stelle wegschneiden.',
          'Das Brot lange braten.',
          'Das ganze Brot wegwerfen.',
        ],
        answer: 2,
        explanation:
            '[[gehört das ganze Brot in den Müll]]: قطع الجزء العفن لا يكفي.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-22',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Infoabend: Ein Jahr freiwillig helfen',
    title: 'أمسية معلومات: سنة من التطوّع',
    lines: [
      DialogueLine(
        'Projektleiterin',
        'Guten Abend! Schön, dass ihr da seid. Ich bin Nadja und betreue bei uns die jungen Leute, die ein freiwilliges soziales Jahr machen.',
        'مساء الخير! جميل أنكم هنا. أنا ناديا، وأرافق عندنا الشباب الذين يقومون بسنة خدمة اجتماعية تطوّعية.',
      ),
      DialogueLine(
        'Projektleiterin',
        'Mitmachen kann jeder zwischen sechzehn und sechsundzwanzig. Ein Schulabschluss ist nicht nötig, wichtig ist nur, dass ihr gern mit Menschen arbeitet.',
        'يستطيع أن يشارك كل من عمره بين السادسة عشرة والسادسة والعشرين. لا حاجة إلى شهادة مدرسية، المهمّ فقط أن تحبّوا العمل مع الناس.',
      ),
      DialogueLine(
        'Projektleiterin',
        'Ihr helft zum Beispiel in einem Krankenhaus, in einer Kita oder in einem Altenheim. Den Ort dürft ihr euch wünschen, garantieren können wir ihn aber nicht.',
        'تساعدون مثلاً في مستشفى أو روضة أو دار للمسنّين. يمكنكم أن تتمنّوا المكان، لكننا لا نستطيع أن نضمنه.',
      ),
      DialogueLine(
        'Projektleiterin',
        'Reich wird man dabei nicht: Ihr bekommt rund vierhundert Euro Taschengeld im Monat, dazu ein kostenloses Ticket für Bus und Bahn.',
        'لن يصبح الإنسان غنياً بذلك: تحصلون على نحو أربعمئة يورو مصروفاً في الشهر، ومعها تذكرة مجانية للحافلات والقطارات.',
      ),
      DialogueLine(
        'Projektleiterin',
        'Außerdem gibt es fünfundzwanzig Seminartage. Da trefft ihr die anderen Freiwilligen, und viele Freundschaften halten bis heute.',
        'هناك أيضاً خمسة وعشرون يوماً تدريبياً. تلتقون فيها ببقية المتطوّعين، وصداقات كثيرة ما زالت مستمرّة حتى اليوم.',
      ),
      DialogueLine(
        'Projektleiterin',
        'Ich habe das selbst vor zehn Jahren gemacht. Eigentlich wollte ich danach Jura studieren, aber dann bin ich Krankenschwester geworden!',
        'قمت بذلك أنا نفسي قبل عشر سنوات. كنت أريد في الأصل أن أدرس الحقوق بعدها، لكني صرت ممرّضة!',
      ),
      DialogueLine(
        'Projektleiterin',
        'Die Bewerbung läuft bis Ende März. Vorne liegen Formulare, ihr könnt sie aber auch im Internet ausfüllen.',
        'التقديم مفتوح حتى نهاية مارس. توجد استمارات في الأمام، ويمكنكم أيضاً أن تملؤوها على الإنترنت.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer darf teilnehmen?',
        options: [
          'Junge Leute auch ohne Abschluss.',
          'Nur Studenten.',
          'Alle, die schon Berufserfahrung haben.',
        ],
        answer: 0,
        explanation: '[[Ein Schulabschluss ist nicht nötig]]: العمر هو الشرط: من 16 إلى 26.',
      ),
      ListeningQuestion(
        'Was sagt Nadja über den Einsatzort?',
        options: [
          'Man kann ihn frei wählen.',
          'Man kann einen Wunsch nennen.',
          'Er wechselt jeden Monat.',
        ],
        answer: 1,
        explanation: '[[Den Ort dürft ihr euch wünschen, garantieren können wir ihn aber nicht]]: التمنّي ممكن، لكن بلا ضمان.',
      ),
      ListeningQuestion(
        'Was bekommen die Freiwilligen?',
        options: [
          'Eine kostenlose Wohnung.',
          'Ein normales Gehalt.',
          'Etwas Geld und eine Fahrkarte.',
        ],
        answer: 2,
        explanation: '[[rund vierhundert Euro Taschengeld im Monat … kostenloses Ticket für Bus und Bahn]]: هذا مصروف وليس راتباً.',
      ),
      ListeningQuestion(
        'Was war bei Nadja nach dem Jahr anders als geplant?',
        options: [
          'Sie hat einen anderen Beruf gewählt.',
          'Sie hat ein zweites Jahr gemacht.',
          'Sie ist ins Ausland gegangen.',
        ],
        answer: 0,
        explanation: '[[dann bin ich Krankenschwester geworden]]: كانت تريد أن تدرس الحقوق ([[Jura]]).',
      ),
      ListeningQuestion(
        'Bis wann kann man sich bewerben?',
        options: ['Bis Ende Februar.', 'Bis Mitte März.', 'Bis Ende März.'],
        answer: 2,
        explanation: '[[Die Bewerbung läuft bis Ende März]]: والاستمارة على الورق أو على الإنترنت.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-23',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Wer putzt das Bad?',
    title: 'من ينظّف الحمّام؟',
    lines: [
      DialogueLine(
        'Merle',
        'Karim, wir müssen reden. Laut Plan warst du letzte Woche mit dem Bad dran, aber passiert ist nichts.',
        'كريم، يجب أن نتحدّث. حسب الجدول كان دورك الأسبوع الماضي في الحمّام، لكن لم يحدث شيء.',
      ),
      DialogueLine(
        'Karim',
        'Ich weiß, und es ist mir peinlich. Ich hatte zwei Prüfungen und habe kaum geschlafen.',
        'أعرف، وأنا محرج من ذلك. كان لديّ امتحانان ولم أكد أنام.',
      ),
      DialogueLine(
        'Merle',
        'Das verstehe ich ja. Aber dann sag doch einfach Bescheid! Wir hätten tauschen können.',
        'أفهم ذلك. لكن أخبرني عندها ببساطة! كان يمكننا أن نتبادل الأدوار.',
      ),
      DialogueLine(
        'Karim',
        'Du hast recht. Ich mache es heute noch, und zusätzlich übernehme ich diese Woche die Küche. Einverstanden?',
        'أنت على حق. سأفعل ذلك اليوم، وأتولّى أيضاً المطبخ هذا الأسبوع. موافقة؟',
      ),
      DialogueLine(
        'Merle',
        'Das klingt fair. Und was machen wir mit Finn? Der hat seinen Teil seit einem Monat nicht erledigt.',
        'يبدو ذلك عادلاً. وماذا نفعل مع فين؟ لم يقم بدوره منذ شهر.',
      ),
      DialogueLine(
        'Karim',
        'Vielleicht passt der Plan einfach nicht mehr zu uns. Was hältst du von einer Putzhilfe? Zu dritt wären das für jeden nur zwanzig Euro.',
        'ربما لم يعد الجدول يناسبنا. ما رأيك في عاملة تنظيف؟ نحن ثلاثة، فيدفع كل واحد عشرين يورو فقط.',
      ),
      DialogueLine(
        'Merle',
        'Ehrlich gesagt gebe ich mein Geld lieber für andere Dinge aus. Lass uns zuerst alle zusammen darüber sprechen.',
        'بصراحة أفضّل أن أنفق مالي على أشياء أخرى. لنتحدّث عن ذلك أوّلاً نحن الثلاثة.',
      ),
      DialogueLine(
        'Karim',
        'Gut, dann heute Abend beim Essen. Ich koche, dann hat Finn keine Ausrede!',
        'حسناً، إذن الليلة أثناء العشاء. سأطبخ أنا، فلا يبقى لفين عذر!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Karim hat vergessen, dass er an der Reihe war.',
        correct: false,
        explanation: '[[Ich weiß, und es ist mir peinlich]]: كان يعرف، لكن كانت لديه امتحانات.',
      ),
      ListeningQuestion.trueFalse(
        'Merle ärgert sich, weil Karim nichts gesagt hat.',
        correct: true,
        explanation: '[[dann sag doch einfach Bescheid]]: [[Bescheid sagen]] يعني أن يُخبر الإنسان غيره.',
      ),
      ListeningQuestion.trueFalse(
        'Karim putzt diese Woche nicht nur das Bad.',
        correct: true,
        explanation: '[[zusätzlich übernehme ich diese Woche die Küche]]: [[zusätzlich]] يعني بالإضافة إلى ذلك.',
      ),
      ListeningQuestion.trueFalse(
        'Merle ist von der Idee mit der Putzhilfe begeistert.',
        correct: false,
        explanation: '[[gebe ich mein Geld lieber für andere Dinge aus]]: لا تريد أن تدفع مالاً لذلك.',
      ),
      ListeningQuestion.trueFalse(
        'Die drei sprechen am Abend beim Essen miteinander.',
        correct: true,
        explanation:
            '[[dann heute Abend beim Essen]]: كريم يطبخ وفين يكون حاضراً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-24',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Die Fahrschule verschiebt die Stunde',
    title: 'مدرسة القيادة تؤجّل الدرس',
    lines: [
      DialogueLine(
        'Fahrlehrerin',
        'Hallo Bilal, hier ist Kerstin von der Fahrschule. Ich stehe gerade im Stau und schaffe es nicht bis drei zu dir.',
        'مرحباً بلال، أنا كيرستين من مدرسة القيادة. أنا الآن في الازدحام ولن أصل إليك في الثالثة.',
      ),
      DialogueLine(
        'Fahrlehrerin',
        'Wollen wir die Stunde um eine Stunde nach hinten schieben? Dann üben wir gleich das Fahren im Dunkeln, das fehlt dir sowieso noch.',
        'هل نؤخّر الدرس ساعة؟ عندها نتدرّب مباشرة على القيادة في الظلام، فهذا ما زال ينقصك على كل حال.',
      ),
      DialogueLine(
        'Fahrlehrerin',
        'Übrigens habe ich gute Nachrichten: In der theoretischen Prüfung hattest du nur einen Fehler. Glückwunsch!',
        'بالمناسبة، لديّ أخبار جيدة: أخطأت مرّة واحدة فقط في الامتحان النظري. مبروك!',
      ),
      DialogueLine(
        'Fahrlehrerin',
        'Vergiss heute bitte deine Brille nicht, letztes Mal mussten wir ihretwegen umdrehen.',
        'لا تنس نظارتك اليوم من فضلك، ففي المرّة الماضية اضطررنا إلى الرجوع بسببها.',
      ),
      DialogueLine(
        'Fahrlehrerin',
        'Schreib mir kurz, ob dir vier Uhr passt. Wenn nicht, finden wir am Donnerstag einen neuen Termin.',
        'اكتب لي بسرعة هل تناسبك الرابعة. وإذا لم تناسبك نجد موعداً جديداً يوم الخميس.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum kommt Kerstin später?',
        options: [
          'Ihr Auto ist kaputt.',
          'Sie steckt im Verkehr fest.',
          'Sie hat noch eine Prüfung.',
        ],
        answer: 1,
        explanation:
            '[[Ich stehe gerade im Stau]]: [[Stau]] هو ازدحام السيارات.',
      ),
      ListeningQuestion.trueFalse(
        'Bilal soll heute bei Dunkelheit fahren üben.',
        correct: true,
        explanation: '[[Dann üben wir gleich das Fahren im Dunkeln]]: لأن الدرس يصبح متأخّراً.',
      ),
      ListeningQuestion.trueFalse(
        'Bilal hat die theoretische Prüfung nicht geschafft.',
        correct: false,
        explanation:
            '[[hattest du nur einen Fehler]]: وتقول له [[Glückwunsch!]].',
      ),
      ListeningQuestion(
        'Was soll Bilal mitbringen?',
        options: [
          'Seine Brille.',
          'Seinen Ausweis.',
          'Das Geld für die Stunde.',
        ],
        answer: 0,
        explanation: '[[Vergiss heute bitte deine Brille nicht]]: في المرّة الماضية نسيها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-25',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Klassenfahrt ins Ausland',
    title: 'نقاش: رحلة مدرسية إلى الخارج',
    lines: [
      DialogueLine(
        'Frau Lindner',
        'Guten Abend, ich bin Eva Lindner und unterrichte Englisch. Ich fahre mit meiner zehnten Klasse jedes Jahr nach Irland.',
        'مساء الخير، أنا إيفا ليندنر وأدرّس الإنجليزية. أسافر كل سنة مع صفّي العاشر إلى أيرلندا.',
      ),
      DialogueLine(
        'Herr Farahani',
        'Und mein Name ist Dariush Farahani. Ich habe drei Kinder, und so eine Fahrt kostet uns jedes Mal fast sechshundert Euro.',
        'واسمي داريوش فراهاني. لديّ ثلاثة أطفال، وتكلّفنا رحلة كهذه كل مرّة نحو ستمئة يورو.',
      ),
      DialogueLine(
        'Frau Lindner',
        'In einer Woche in einer Gastfamilie lernen die Jugendlichen mehr als in drei Monaten Unterricht.',
        'في أسبوع عند عائلة مضيفة يتعلّم الشباب أكثر مما يتعلّمون في ثلاثة أشهر من الدروس.',
      ),
      DialogueLine(
        'Herr Farahani',
        'Das glaube ich Ihnen sofort. Aber mein Sohn hat letztes Jahr behauptet, er sei krank, damit wir nicht zahlen müssen. Das hat mir wehgetan.',
        'أصدّقك فوراً. لكن ابني ادّعى في السنة الماضية أنه مريض حتى لا ندفع. آلمني ذلك.',
      ),
      DialogueLine(
        'Frau Lindner',
        'Das ist traurig, denn es gibt Geld vom Amt. Leider wissen viele Eltern nichts davon oder schämen sich zu fragen.',
        'هذا محزن، فهناك مال من الدائرة الحكومية. للأسف لا يعرف آباء كثيرون ذلك، أو يخجلون من السؤال.',
      ),
      DialogueLine(
        'Herr Farahani',
        'Man könnte doch auch in Deutschland bleiben. Ein Zeltlager am See stärkt die Klasse genauso, und zwar für ein Drittel des Preises.',
        'يمكن أيضاً أن يبقوا في ألمانيا. مخيّم عند البحيرة يقوّي الصف بالقدر نفسه، وبثلث الثمن.',
      ),
      DialogueLine(
        'Frau Lindner',
        'Für jüngere Klassen finde ich das ideal. Mit sechzehn sollte man aber einmal erleben, wie es ist, im Ausland zurechtzukommen.',
        'أجد ذلك مثالياً للصفوف الأصغر. لكن في السادسة عشرة ينبغي أن يعيش الإنسان مرّة تجربة تدبير أموره في الخارج.',
      ),
      DialogueLine(
        'Herr Farahani',
        'Dann informieren Sie die Familien bitte ein ganzes Jahr vorher! So kann man jeden Monat etwas zurücklegen.',
        'إذن أخبروا العائلات من فضلكم قبل سنة كاملة! هكذا يمكن توفير شيء كل شهر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Im Ausland lernt man die Sprache schneller.“',
        options: ['Frau Lindner', 'Herr Farahani', 'Beide'],
        answer: 2,
        explanation: '[[mehr als in drei Monaten Unterricht]]: هي تقول ذلك، وهو يوافق: [[Das glaube ich Ihnen sofort]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Eine Reise im eigenen Land tut der Klasse auch gut.“',
        options: ['Frau Lindner', 'Herr Farahani', 'Beide'],
        answer: 2,
        explanation: '[[Ein Zeltlager am See stärkt die Klasse genauso]]: هذا اقتراحه، وهي تجده للصغار [[ideal]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Kinder verschweigen manchmal, dass das Geld fehlt.“',
        options: ['Frau Lindner', 'Herr Farahani', 'Beide'],
        answer: 1,
        explanation: '[[hat letztes Jahr behauptet, er sei krank]]: السيد فراهاني يحكي عن ابنه.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Manche Eltern trauen sich nicht, um Hilfe zu bitten.“',
        options: ['Frau Lindner', 'Herr Farahani', 'Beide'],
        answer: 0,
        explanation: '[[schämen sich zu fragen]]: السيدة ليندنر تتحدّث عن المال من الدائرة الحكومية.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Die Schule sollte die Kosten früh ankündigen.“',
        options: ['Frau Lindner', 'Herr Farahani', 'Beide'],
        answer: 1,
        explanation: '[[informieren Sie die Familien bitte ein ganzes Jahr vorher]]: السيد فراهاني يريد أن يوفّر المال شهرياً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-26',
    levelCode: 'B1',
    kind: ListeningKind.announcement,
    plays: 2,
    titleGerman: 'Durchsage im Freibad',
    title: 'إعلان في المسبح المفتوح',
    lines: [
      DialogueLine(
        'Bademeister',
        'Liebe Badegäste, bitte verlassen Sie jetzt alle das Wasser! In wenigen Minuten erreicht uns ein Gewitter.',
        'زوار المسبح الكرام، اخرجوا جميعاً من الماء الآن من فضلكم! ستصل إلينا عاصفة رعدية بعد دقائق قليلة.',
      ),
      DialogueLine(
        'Bademeister',
        'Stellen Sie sich nicht unter die Bäume, sondern kommen Sie in das Hauptgebäude oder in die Umkleiden.',
        'لا تقفوا تحت الأشجار، بل تعالوا إلى المبنى الرئيسي أو غرف تغيير الملابس.',
      ),
      DialogueLine(
        'Bademeister',
        'Falls es länger als eine Stunde dauert, schließen wir heute früher. In diesem Fall ist Ihre Karte morgen noch einmal gültig.',
        'إذا استمرّ الأمر أكثر من ساعة فسنغلق اليوم مبكراً. وفي هذه الحالة تبقى تذكرتكم صالحة غداً مرّة أخرى.',
      ),
      DialogueLine(
        'Bademeister',
        'Außerdem suchen wir die Eltern eines kleinen Jungen mit gelber Badehose. Er heißt Emil und wartet bei uns am Kiosk.',
        'ونبحث أيضاً عن والدي طفل صغير يلبس سروال سباحة أصفر. اسمه إيميل وينتظر عندنا عند الكشك.',
      ),
      DialogueLine(
        'Bademeister',
        'Es geht ihm gut, er isst gerade sein zweites Eis!',
        'هو بخير، ويأكل الآن المثلّجات الثانية!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum sollen alle aus dem Wasser kommen?',
        options: [
          'Das Wasser ist schmutzig.',
          'Das Bad schließt immer um diese Zeit.',
          'Es kommt ein Gewitter.',
        ],
        answer: 2,
        explanation: '[[In wenigen Minuten erreicht uns ein Gewitter]]: البقاء في الماء خطير عند البرق.',
      ),
      ListeningQuestion.trueFalse(
        'Unter den Bäumen ist man sicher.',
        correct: false,
        explanation: '[[Stellen Sie sich nicht unter die Bäume]]: المكان الآمن هو المبنى.',
      ),
      ListeningQuestion.trueFalse(
        'Wenn das Bad früher schließt, darf man morgen wiederkommen, ohne zu zahlen.',
        correct: true,
        explanation: '[[ist Ihre Karte morgen noch einmal gültig]]: [[gültig]] يعني صالحة.',
      ),
      ListeningQuestion(
        'Was erfährt man über Emil?',
        options: [
          'Er wartet auf seine Eltern.',
          'Er hat sich verletzt.',
          'Er möchte wieder schwimmen.',
        ],
        answer: 0,
        explanation: '[[Er heißt Emil und wartet bei uns am Kiosk]]: لا يعرف أين والداه، لكنه بخير.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-27',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Die Geschichte des Fahrrads',
    title: 'تاريخ الدراجة',
    lines: [
      DialogueLine(
        'Museumsleiter',
        'Meine Damen und Herren, wir feiern heute die Eröffnung unserer Ausstellung über das Fahrrad, und dazu möchte ich Ihnen kurz etwas erzählen.',
        'سيداتي وسادتي، نحتفل اليوم بافتتاح معرضنا عن الدراجة، وأودّ أن أحكي لكم بهذه المناسبة شيئاً قصيراً.',
      ),
      DialogueLine(
        'Museumsleiter',
        'Alles begann 1817 in Mannheim. Karl Drais baute eine Laufmaschine aus Holz, die noch gar keine Pedale hatte. Man schob sich mit den Füßen vorwärts.',
        'بدأ كل شيء سنة 1817 في مانهايم. صنع كارل درايس آلة للجري من الخشب لم تكن لها دوّاسات بعد. كان الإنسان يدفع نفسه بقدميه.',
      ),
      DialogueLine(
        'Museumsleiter',
        'Später kamen die Hochräder. Sie waren schnell, aber gefährlich: Wer bremste, flog leicht über den Lenker.',
        'بعدها جاءت الدراجات ذات العجلة العالية. كانت سريعة لكنها خطيرة: من يفرمل يطير بسهولة فوق المقود.',
      ),
      DialogueLine(
        'Museumsleiter',
        'Erst um 1890 sah das Rad so aus wie heute, mit zwei gleich großen Reifen und einer Kette. Nun wurde es auch bezahlbar.',
        'لم تصبح الدراجة بشكلها اليوم إلا نحو 1890، بعجلتين متساويتين وسلسلة. وعندها صار الناس قادرين على شرائها.',
      ),
      DialogueLine(
        'Museumsleiter',
        'Für Frauen bedeutete das eine kleine Revolution. Sie konnten plötzlich allein ausfahren, und sogar die Mode änderte sich, denn lange Kleider waren unpraktisch.',
        'وكان ذلك ثورة صغيرة للنساء. صرن فجأة قادرات على الخروج وحدهن، وحتى الموضة تغيّرت، لأن الفساتين الطويلة لم تكن عملية.',
      ),
      DialogueLine(
        'Museumsleiter',
        'Mein persönlicher Liebling steht gleich hier rechts: ein Postrad von 1932, mit dem bis vor kurzem noch jemand zur Arbeit gefahren ist!',
        'والمفضّلة عندي تقف هنا على اليمين: دراجة بريد من سنة 1932، كان أحدهم يذهب بها إلى العمل حتى وقت قريب!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was fehlte der ersten Laufmaschine?',
        options: ['Die Pedale.', 'Die Räder.', 'Der Sitz.'],
        answer: 0,
        explanation: '[[die noch gar keine Pedale hatte]]: كانت تُدفع بالقدمين على الأرض.',
      ),
      ListeningQuestion(
        'Welches Problem hatten die Hochräder?',
        options: [
          'Sie waren zu langsam.',
          'Sie waren sehr teuer.',
          'Man stürzte leicht.',
        ],
        answer: 2,
        explanation: '[[flog leicht über den Lenker]]: أي يسقط الراكب إلى الأمام عندما يفرمل.',
      ),
      ListeningQuestion(
        'Was geschah um 1890?',
        options: [
          'Das Rad bekam seine heutige Form.',
          'Das Rad wurde verboten.',
          'Karl Drais eröffnete eine Fabrik.',
        ],
        answer: 0,
        explanation: '[[Erst um 1890 sah das Rad so aus wie heute]]: بعجلتين متساويتين وسلسلة.',
      ),
      ListeningQuestion(
        'Was änderte sich für die Frauen?',
        options: [
          'Sie durften in der Fabrik arbeiten.',
          'Sie wurden unabhängiger.',
          'Sie trugen längere Kleider.',
        ],
        answer: 1,
        explanation: '[[Sie konnten plötzlich allein ausfahren]]: لم تعد المرأة تحتاج إلى من يرافقها.',
      ),
      ListeningQuestion(
        'Was ist das Besondere an dem Postrad?',
        options: [
          'Es ist das älteste Rad der Welt.',
          'Es gehörte Karl Drais.',
          'Es wurde sehr lange benutzt.',
        ],
        answer: 2,
        explanation: '[[mit dem bis vor kurzem noch jemand zur Arbeit gefahren ist]]: مع أنها من سنة 1932.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-28',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Ein Geschenk zur Hochzeit',
    title: 'هدية زفاف',
    lines: [
      DialogueLine(
        'Farida',
        'Moritz, in zwei Wochen heiraten Lisa und Tom, und wir haben immer noch kein Geschenk!',
        'موريتس، بعد أسبوعين يتزوّج ليزا وتوم، وما زلنا بلا هدية!',
      ),
      DialogueLine(
        'Moritz',
        'Ganz ruhig. In der Einladung stand doch, dass sie sich Geld für ihre Reise nach Japan wünschen.',
        'اهدئي. كان مكتوباً في الدعوة أنهما يتمنّيان مالاً لرحلتهما إلى اليابان.',
      ),
      DialogueLine(
        'Farida',
        'Aber einfach einen Umschlag abzugeben, finde ich langweilig. Es sollte etwas Persönliches sein.',
        'لكني أجد تسليم ظرف فقط مملاً. ينبغي أن يكون شيئاً شخصياً.',
      ),
      DialogueLine(
        'Moritz',
        'Wir könnten das Geld falten, zum Beispiel zu kleinen Kranichen. Davon gibt es im Netz genug Anleitungen.',
        'يمكننا أن نطوي النقود، مثلاً على شكل طيور كركي صغيرة. توجد على الإنترنت شروح كافية لذلك.',
      ),
      DialogueLine(
        'Farida',
        'Süß! Und dazu ein Glas mit Zetteln: Jeder aus dem Freundeskreis schreibt einen Tipp für eine glückliche Ehe auf.',
        'جميل! ومعها مرطبان فيه أوراق: يكتب كل واحد من الأصدقاء نصيحة لزواج سعيد.',
      ),
      DialogueLine(
        'Moritz',
        'Das gefällt mir. Allerdings bin ich nicht verheiratet. Was soll ausgerechnet ich da schreiben?',
        'يعجبني ذلك. لكني لست متزوّجاً. فماذا أكتب أنا بالذات؟',
      ),
      DialogueLine(
        'Farida',
        'Schreib doch, dass man nie hungrig streiten soll. Das sagst du mir schließlich auch ständig!',
        'اكتب أن الإنسان لا يجب أبداً أن يتخاصم وهو جائع. فأنت تقول لي ذلك دائماً!',
      ),
      DialogueLine(
        'Moritz',
        'Stimmt! Gut, ich sammle bis Freitag die Zettel ein, und du kümmerst dich um das schöne Glas.',
        'صحيح! حسناً، أجمع الأوراق حتى يوم الجمعة، وأنت تهتمّين بالمرطبان الجميل.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Lisa und Tom wollen nach der Hochzeit verreisen.',
        correct: true,
        explanation: '[[Geld für ihre Reise nach Japan]]: كان ذلك في الدعوة.',
      ),
      ListeningQuestion.trueFalse(
        'Farida möchte das Geld einfach in einen Umschlag stecken.',
        correct: false,
        explanation: '[[Aber einfach einen Umschlag abzugeben, finde ich langweilig]]: تريد هدية شخصية.',
      ),
      ListeningQuestion.trueFalse(
        'Moritz kennt eine Idee, wie man Geld schön verschenken kann.',
        correct: true,
        explanation: '[[Wir könnten das Geld falten]]: يطويه على شكل طيور.',
      ),
      ListeningQuestion.trueFalse(
        'Moritz ist selbst verheiratet.',
        correct: false,
        explanation:
            '[[Allerdings bin ich nicht verheiratet]]: لذلك لا يعرف ماذا يكتب.',
      ),
      ListeningQuestion.trueFalse(
        'Farida besorgt das Glas.',
        correct: true,
        explanation:
            '[[du kümmerst dich um das schöne Glas]]: وموريتس يجمع الأوراق.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-29',
    levelCode: 'B1',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Unwetterwarnung',
    title: 'تحذير من عاصفة',
    lines: [
      DialogueLine(
        'Bergland-Radio',
        'Hier ist Bergland-Radio mit einer wichtigen Warnung des Wetterdienstes.',
        'هنا راديو «بيرغلاند» مع تحذير مهمّ من مصلحة الأرصاد الجوية.',
      ),
      DialogueLine(
        'Bergland-Radio',
        'Ab siebzehn Uhr ziehen heftige Gewitter von Westen über das ganze Land. Stellenweise fällt in einer Stunde so viel Regen wie sonst im ganzen Monat.',
        'ابتداءً من الخامسة مساءً تعبر عواصف رعدية شديدة من الغرب البلاد كلها. في بعض الأماكن يهطل في ساعة واحدة من المطر ما يهطل عادة في شهر كامل.',
      ),
      DialogueLine(
        'Bergland-Radio',
        'Halten Sie Fenster und Türen geschlossen und holen Sie Gartenmöbel ins Haus.',
        'أبقوا النوافذ والأبواب مغلقة، وأدخلوا أثاث الحديقة إلى البيت.',
      ),
      DialogueLine(
        'Bergland-Radio',
        'Besonders in Tälern können Bäche sehr schnell steigen. Betreten Sie daher auf keinen Fall Keller oder Unterführungen!',
        'خاصة في الأودية قد يرتفع ماء الجداول بسرعة كبيرة. لذلك لا تدخلوا الأقبية ولا الأنفاق بأي حال!',
      ),
      DialogueLine(
        'Bergland-Radio',
        'Rufen Sie die Feuerwehr nur im echten Notfall an, damit die Leitungen frei bleiben. Gegen Mitternacht soll sich die Lage beruhigen.',
        'لا تتّصلوا برجال الإطفاء إلا في حالة طارئة حقيقية، حتى تبقى الخطوط حرّة. من المتوقّع أن يهدأ الوضع نحو منتصف الليل.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Das Gewitter kommt nur in die Berge.',
        correct: false,
        explanation: '[[über das ganze Land]]: كل المناطق معنيّة.',
      ),
      ListeningQuestion(
        'Was sollen die Leute mit den Gartenmöbeln machen?',
        options: ['Sie zudecken.', 'Sie ins Haus bringen.', 'Sie festbinden.'],
        answer: 1,
        explanation: '[[holen Sie Gartenmöbel ins Haus]]: حتى لا تحملها الريح.',
      ),
      ListeningQuestion(
        'Wohin soll man nicht gehen?',
        options: ['Auf den Balkon.', 'In den Garten.', 'In den Keller.'],
        answer: 2,
        explanation: '[[Betreten Sie daher auf keinen Fall Keller oder Unterführungen]]: قد يدخلها الماء بسرعة.',
      ),
      ListeningQuestion.trueFalse(
        'In der Nacht wird es wahrscheinlich ruhiger.',
        correct: true,
        explanation: '[[Gegen Mitternacht soll sich die Lage beruhigen]]: [[soll]] هنا تعني أن هذا متوقّع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-30',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Fitnessstudio oder Wald?',
    title: 'نقاش: نادٍ رياضي أم غابة؟',
    lines: [
      DialogueLine(
        'Frau Moreno',
        'Ich bin Carla Moreno, Trainerin in einem Fitnessstudio. Zu mir kommen Menschen zwischen fünfzehn und neunzig.',
        'أنا كارلا مورينو، مدرّبة في نادٍ رياضي. يأتي إليّ ناس بين الخامسة عشرة والتسعين.',
      ),
      DialogueLine(
        'Herr Thiele',
        'Guten Tag, Uwe Thiele. Ich leite eine Laufgruppe, die sich bei jedem Wetter im Stadtwald trifft, und das völlig kostenlos.',
        'مرحباً، أنا أوفه تيله. أقود مجموعة جري تلتقي في غابة المدينة مهما كان الطقس، ومجاناً تماماً.',
      ),
      DialogueLine(
        'Frau Moreno',
        'Der Vorteil bei uns: Jemand passt auf, dass man die Übungen richtig macht. Allein gewöhnt man sich schnell etwas Falsches an.',
        'الميزة عندنا أن هناك من ينتبه إلى أن التمارين تُؤدّى جيداً. وحده يتعوّد الإنسان بسرعة على شيء خاطئ.',
      ),
      DialogueLine(
        'Herr Thiele',
        'Und trotzdem bezahlen Tausende jeden Monat für ein Studio, in das sie seit Januar nicht mehr gegangen sind!',
        'ومع ذلك يدفع الآلاف كل شهر لنادٍ لم يذهبوا إليه منذ يناير!',
      ),
      DialogueLine(
        'Frau Moreno',
        'Da muss ich lachen, denn das stimmt. Deshalb kann man bei uns jeden Monat kündigen.',
        'هذا يضحكني، لأنه صحيح. لذلك يمكن عندنا إلغاء الاشتراك كل شهر.',
      ),
      DialogueLine(
        'Herr Thiele',
        'In der Natur atmet man frische Luft und vergisst den Alltag. Das schafft kein Laufband der Welt.',
        'في الطبيعة يتنفّس الإنسان هواءً نقياً وينسى يومه المعتاد. هذا لا يحقّقه أي جهاز جري في العالم.',
      ),
      DialogueLine(
        'Frau Moreno',
        'Im Winter, wenn es um fünf dunkel wird, trauen sich viele Frauen aber nicht allein in den Wald.',
        'لكن في الشتاء، عندما يحلّ الظلام في الخامسة، لا تجرؤ نساء كثيرات على الذهاب وحدهن إلى الغابة.',
      ),
      DialogueLine(
        'Herr Thiele',
        'Genau darum laufen wir ja in der Gruppe. Und wichtig ist am Ende doch nur, dass man sich überhaupt bewegt.',
        'لهذا السبب بالذات نجري في مجموعة. والمهمّ في النهاية فقط أن يتحرّك الإنسان.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Mit einem Trainer macht man weniger Fehler.“',
        options: ['Frau Moreno', 'Herr Thiele', 'Beide'],
        answer: 0,
        explanation: '[[dass man die Übungen richtig macht]]: السيدة مورينو تدافع عن النادي.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Viele zahlen für ein Studio, das sie nicht besuchen.“',
        options: ['Frau Moreno', 'Herr Thiele', 'Beide'],
        answer: 2,
        explanation: '[[Da muss ich lachen, denn das stimmt]]: هو يقول ذلك أوّلاً، وهي توافقه.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Draußen kann man sich besser entspannen.“',
        options: ['Frau Moreno', 'Herr Thiele', 'Beide'],
        answer: 1,
        explanation: '[[In der Natur atmet man frische Luft und vergisst den Alltag]]: السيد تيله يفضّل الغابة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Bei Dunkelheit haben manche Angst im Wald.“',
        options: ['Frau Moreno', 'Herr Thiele', 'Beide'],
        answer: 0,
        explanation: '[[trauen sich viele Frauen aber nicht allein in den Wald]]: [[sich trauen]] يعني أن يجرؤ الإنسان.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Bewegung ist wichtiger als der Ort.“',
        options: ['Frau Moreno', 'Herr Thiele', 'Beide'],
        answer: 1,
        explanation: '[[wichtig ist am Ende doch nur, dass man sich überhaupt bewegt]]: هذه خلاصة السيد تيله.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-31',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Eine gefundene Bankkarte',
    title: 'بطاقة بنكية وُجدت',
    lines: [
      DialogueLine(
        'Sparbank',
        'Guten Tag, Frau Aydin, hier ist die Sparbank am Marktplatz, mein Name ist Hoffmeister.',
        'مرحباً سيدة أيدين، هنا «شباربنك» في ساحة السوق، اسمي هوفمايستر.',
      ),
      DialogueLine(
        'Sparbank',
        'Ein Kunde hat heute Vormittag Ihre Karte im Automaten entdeckt und bei uns abgegeben.',
        'اكتشف أحد الزبائن هذا الصباح بطاقتك في الصرّاف الآلي وسلّمها إلينا.',
      ),
      DialogueLine(
        'Sparbank',
        'Aus Sicherheitsgründen haben wir sie sofort gesperrt. Es ist kein Geld abgehoben worden, das haben wir überprüft.',
        'لأسباب أمنية أوقفناها فوراً. لم يُسحب أي مال، وقد تحقّقنا من ذلك.',
      ),
      DialogueLine(
        'Sparbank',
        'Sie bekommen in etwa fünf Werktagen eine neue Karte per Post. Ihre Geheimzahl bleibt dieselbe.',
        'ستصلك بطاقة جديدة بالبريد بعد نحو خمسة أيام عمل. ويبقى رقمك السرّي كما هو.',
      ),
      DialogueLine(
        'Sparbank',
        'Falls Sie vorher Bargeld brauchen, kommen Sie einfach mit Ihrem Ausweis an den Schalter. Wir haben bis halb fünf geöffnet.',
        'إذا احتجت قبل ذلك إلى نقد، فتعالي ببساطة مع هويتك إلى الشبّاك. نحن نفتح حتى الرابعة والنصف.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wo wurde die Karte gefunden?',
        options: ['Auf dem Marktplatz.', 'Im Geldautomaten.', 'Am Schalter.'],
        answer: 1,
        explanation: '[[Ihre Karte im Automaten entdeckt]]: نسيتها هناك، ووجدها زبون آخر.',
      ),
      ListeningQuestion.trueFalse(
        'Jemand hat mit der Karte Geld geholt.',
        correct: false,
        explanation: '[[Es ist kein Geld abgehoben worden]]: [[Geld abheben]] يعني سحب المال.',
      ),
      ListeningQuestion.trueFalse(
        'Frau Aydin bekommt eine neue Geheimzahl.',
        correct: false,
        explanation:
            '[[Ihre Geheimzahl bleibt dieselbe]]: البطاقة فقط هي الجديدة.',
      ),
      ListeningQuestion(
        'Wie bekommt sie in den nächsten Tagen Geld?',
        options: [
          'Mit der alten Karte.',
          'Per Post.',
          'Persönlich in der Bank.',
        ],
        answer: 2,
        explanation: '[[kommen Sie einfach mit Ihrem Ausweis an den Schalter]]: البطاقة القديمة موقوفة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-32',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Führung hinter den Kulissen im Zoo',
    title: 'جولة خلف الكواليس في حديقة الحيوان',
    lines: [
      DialogueLine(
        'Tierpflegerin',
        'Hallo zusammen! Heute dürft ihr dahin, wo normalerweise nur wir Tierpfleger arbeiten. Ich heiße Wiebke und bin für die Pinguine zuständig.',
        'مرحباً بالجميع! اليوم يُسمح لكم بالدخول إلى حيث لا يعمل عادة إلا نحن مربّي الحيوانات. اسمي فيبكه وأنا مسؤولة عن البطاريق.',
      ),
      DialogueLine(
        'Tierpflegerin',
        'Mein Tag beginnt um sechs in der Futterküche. Jedes Tier hat seinen eigenen Plan, und kranke Tiere bekommen ihre Medizin im Fisch versteckt.',
        'يبدأ يومي في السادسة في مطبخ العلف. لكل حيوان برنامجه الخاص، والحيوانات المريضة تأخذ دواءها مخبّأً في السمك.',
      ),
      DialogueLine(
        'Tierpflegerin',
        'Viele denken, ich würde den ganzen Tag mit Tieren kuscheln. In Wirklichkeit putze ich etwa fünf Stunden täglich!',
        'يظنّ كثيرون أني أعانق الحيوانات طوال اليوم. في الحقيقة أنظّف نحو خمس ساعات يومياً!',
      ),
      DialogueLine(
        'Tierpflegerin',
        'Pinguine sind übrigens sehr treu. Unser Paar Frieda und Oskar brütet seit elf Jahren im selben Nest.',
        'بالمناسبة، البطاريق وفيّة جداً. زوجنا فريدا وأوسكار يحضن البيض منذ إحدى عشرة سنة في العشّ نفسه.',
      ),
      DialogueLine(
        'Tierpflegerin',
        'Wenn ein Junges von den Eltern nicht angenommen wird, ziehen wir es selbst groß. Dann klingelt mein Wecker auch nachts alle drei Stunden.',
        'عندما لا يقبل الوالدان صغيراً نربّيه بأنفسنا. عندها يرنّ منبّهي في الليل أيضاً كل ثلاث ساعات.',
      ),
      DialogueLine(
        'Tierpflegerin',
        'So, jetzt zieht bitte die Gummistiefel an, die an der Wand stehen. Und streichelt die Tiere nicht: Sie beißen schneller, als man denkt.',
        'إذن، البسوا الآن من فضلكم الأحذية المطاطية التي بجانب الحائط. ولا تلمسوا الحيوانات: فهي تعضّ أسرع مما تظنّون.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie bekommen kranke Tiere ihre Medikamente?',
        options: [
          'Mit einer Spritze.',
          'Zusammen mit dem Essen.',
          'Im Wasser.',
        ],
        answer: 1,
        explanation: '[[bekommen ihre Medizin im Fisch versteckt]]: [[versteckt]] يعني مخبّأ: الحيوان لا يلاحظه.',
      ),
      ListeningQuestion(
        'Womit verbringt Wiebke viel Zeit?',
        options: ['Mit Saubermachen.', 'Mit Kuscheln.', 'Mit Büroarbeit.'],
        answer: 0,
        explanation: '[[In Wirklichkeit putze ich etwa fünf Stunden täglich]]: والعناق هو ما يظنّه الناس فقط.',
      ),
      ListeningQuestion(
        'Was sagt sie über Frieda und Oskar?',
        options: [
          'Sie streiten sich oft.',
          'Sie sind elf Jahre alt.',
          'Sie sind schon lange ein Paar.',
        ],
        answer: 2,
        explanation: '[[brütet seit elf Jahren im selben Nest]]: 11 سنة هي مدّة بقائهما معاً، وليست عمرهما.',
      ),
      ListeningQuestion(
        'Wann muss Wiebke nachts aufstehen?',
        options: [
          'Wenn ein Tier ausbricht.',
          'Wenn sie ein Jungtier füttert.',
          'Wenn es sehr kalt ist.',
        ],
        answer: 1,
        explanation: '[[ziehen wir es selbst groß]]: [[großziehen]] يعني التربية، والصغير يأكل كل ثلاث ساعات.',
      ),
      ListeningQuestion(
        'Was sollen die Besucher tun?',
        options: [
          'Andere Schuhe anziehen.',
          'Die Hände waschen.',
          'Die Tiere streicheln.',
        ],
        answer: 0,
        explanation: '[[zieht bitte die Gummistiefel an]]: لمس الحيوانات ممنوع لأنها تعضّ.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-33',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Zu spät zum Gespräch',
    title: 'التأخّر عن الموعد',
    lines: [
      DialogueLine(
        'Ines',
        'Jakob! Und, hast du die Stelle im Reisebüro bekommen?',
        'يعقوب! هل حصلت على العمل في وكالة السفر؟',
      ),
      DialogueLine(
        'Jakob',
        'Ach, frag nicht. Ich bin fünfundzwanzig Minuten zu spät gekommen, weil ich in den falschen Bus gestiegen bin.',
        'آه، لا تسألي. وصلت متأخّراً خمساً وعشرين دقيقة، لأني ركبت الحافلة الخطأ.',
      ),
      DialogueLine(
        'Ines',
        'Und das bei einem Reisebüro! Hast du wenigstens vorher angerufen?',
        'وهذا مع وكالة سفر! هل اتصلت على الأقل قبل ذلك؟',
      ),
      DialogueLine(
        'Jakob',
        'Mein Akku war leer. Ich musste einen Schüler im Bus bitten, mir sein Telefon zu leihen.',
        'كانت بطاريتي فارغة. اضطررت أن أطلب من تلميذ في الحافلة أن يعيرني هاتفه.',
      ),
      DialogueLine(
        'Ines',
        'Und wie hat die Chefin reagiert?',
        'وكيف كان ردّ فعل المديرة؟',
      ),
      DialogueLine(
        'Jakob',
        'Zuerst war sie kühl. Aber als ich ihr die ganze Geschichte erzählt habe, musste sie lachen. Danach lief das Gespräch richtig gut.',
        'في البداية كانت باردة. لكن عندما حكيت لها القصة كلها ضحكت. بعدها سار الحديث جيداً حقاً.',
      ),
      DialogueLine(
        'Ines',
        'Na siehst du! Wann sagt sie dir Bescheid?',
        'أرأيت! متى تخبرك؟',
      ),
      DialogueLine(
        'Jakob',
        'Schon passiert. Ich darf nächste Woche drei Tage zur Probe arbeiten. Und dieses Mal nehme ich das Fahrrad!',
        'حدث ذلك. سأعمل الأسبوع القادم ثلاثة أيام للتجربة. وهذه المرّة آخذ الدراجة!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Jakob war zu spät, weil der Bus eine Panne hatte.',
        correct: false,
        explanation: '[[weil ich in den falschen Bus gestiegen bin]]: الحافلة لم تتعطّل، بل كانت الحافلة الخطأ.',
      ),
      ListeningQuestion.trueFalse(
        'Jakob hat mit einem fremden Handy telefoniert.',
        correct: true,
        explanation: '[[mir sein Telefon zu leihen]]: استعار هاتف تلميذ.',
      ),
      ListeningQuestion.trueFalse(
        'Die Chefin fand seine Geschichte lustig.',
        correct: true,
        explanation: '[[musste sie lachen]]: بعد أن كانت باردة في البداية.',
      ),
      ListeningQuestion.trueFalse(
        'Jakob wartet noch auf eine Antwort.',
        correct: false,
        explanation:
            '[[Schon passiert]]: يعرف الجواب: سيعمل ثلاثة أيام للتجربة.',
      ),
      ListeningQuestion.trueFalse(
        'Zur Probearbeit möchte Jakob mit dem Rad fahren.',
        correct: true,
        explanation: '[[dieses Mal nehme ich das Fahrrad]]: حتى لا يركب الحافلة الخطأ مرّة أخرى.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-34',
    levelCode: 'B1',
    kind: ListeningKind.announcement,
    plays: 2,
    titleGerman: 'Auf der Messe',
    title: 'في المعرض التجاري',
    lines: [
      DialogueLine(
        'Messezentrum',
        'Verehrte Gäste der Messe „Haus und Garten“, wir begrüßen Sie herzlich zum letzten Tag unserer Ausstellung.',
        'ضيوف معرض «البيت والحديقة» الكرام، نرحّب بكم في آخر يوم من معرضنا.',
      ),
      DialogueLine(
        'Messezentrum',
        'Um vierzehn Uhr zeigt Gartenprofi Heike Sommer in Halle drei, wie Sie Obstbäume richtig schneiden.',
        'في الثانية بعد الظهر تعرض خبيرة الحدائق هايكه زومر في القاعة الثالثة كيف تُقلّم أشجار الفاكهة بالطريقة الصحيحة.',
      ),
      DialogueLine(
        'Messezentrum',
        'Der Vortrag über Solaranlagen wurde wegen der großen Nachfrage in den Kongresssaal im ersten Stock verlegt.',
        'نُقلت المحاضرة عن الألواح الشمسية بسبب الإقبال الكبير إلى قاعة المؤتمرات في الطابق الأول.',
      ),
      DialogueLine(
        'Messezentrum',
        'Ab sechzehn Uhr verkaufen viele Aussteller ihre Pflanzen zum halben Preis, damit sie sie nicht wieder mitnehmen müssen.',
        'ابتداءً من الرابعة يبيع كثير من العارضين نباتاتهم بنصف الثمن، حتى لا يضطرّوا إلى أخذها معهم.',
      ),
      DialogueLine(
        'Messezentrum',
        'Kostenlose Busse zum Bahnhof fahren alle zwanzig Minuten vor dem Westeingang ab.',
        'تنطلق حافلات مجانية إلى محطة القطار كل عشرين دقيقة من أمام المدخل الغربي.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Messe dauert noch mehrere Tage.',
        correct: false,
        explanation:
            '[[zum letzten Tag unserer Ausstellung]]: ينتهي المعرض اليوم.',
      ),
      ListeningQuestion(
        'Warum findet ein Vortrag woanders statt?',
        options: [
          'Weil sich so viele dafür interessieren.',
          'Weil Halle drei geschlossen ist.',
          'Weil die Technik nicht funktioniert.',
        ],
        answer: 0,
        explanation: '[[wegen der großen Nachfrage]]: [[Nachfrage]] هنا: عدد كبير يريد الحضور.',
      ),
      ListeningQuestion(
        'Was gibt es am späten Nachmittag?',
        options: ['Ein Konzert.', 'Freien Eintritt.', 'Günstige Pflanzen.'],
        answer: 2,
        explanation:
            '[[ihre Pflanzen zum halben Preis]]: ابتداءً من الرابعة بعد الظهر.',
      ),
      ListeningQuestion.trueFalse(
        'Zum Bahnhof kann man umsonst fahren.',
        correct: true,
        explanation: '[[Kostenlose Busse zum Bahnhof]]: [[umsonst]] و[[kostenlos]] بالمعنى نفسه هنا.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-35',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Allein zur Schule',
    title: 'نقاش: الذهاب إلى المدرسة وحدهم',
    lines: [
      DialogueLine(
        'Frau Kaiser',
        'Hallo, ich bin Ulla Kaiser und arbeite bei der Polizei im Bereich Verkehrserziehung. Ich übe mit Erstklässlern den Schulweg.',
        'مرحباً، أنا أولا كايزر وأعمل في الشرطة في مجال التربية المرورية. أتدرّب مع تلاميذ الصف الأول على طريق المدرسة.',
      ),
      DialogueLine(
        'Herr Benali',
        'Samir Benali. Meine Tochter ist sieben, und ich bringe sie jeden Morgen mit dem Auto bis vor das Tor.',
        'سمير بن علي. عمر ابنتي سبع سنوات، وآخذها كل صباح بالسيارة حتى باب المدرسة.',
      ),
      DialogueLine(
        'Frau Kaiser',
        'Genau dort entsteht die größte Gefahr: Dutzende Autos wenden gleichzeitig, und dazwischen laufen Kinder.',
        'هناك بالضبط ينشأ أكبر خطر: عشرات السيارات تستدير في الوقت نفسه، والأطفال يمشون بينها.',
      ),
      DialogueLine(
        'Herr Benali',
        'Morgens ist es dort tatsächlich chaotisch, das gebe ich zu. Aber auf unserem Weg liegt eine Kreuzung ohne Ampel.',
        'في الصباح تعمّ الفوضى هناك فعلاً، أعترف بذلك. لكن في طريقنا تقاطعاً بلا إشارة ضوئية.',
      ),
      DialogueLine(
        'Frau Kaiser',
        'Kinder, die zu Fuß gehen, sind im Unterricht wacher. Das berichten uns alle Lehrerinnen.',
        'الأطفال الذين يذهبون سيراً يكونون أكثر يقظة في الدرس. هذا ما تنقله إلينا كل المعلّمات.',
      ),
      DialogueLine(
        'Herr Benali',
        'Meine Tochter erzählt mir im Auto von ihren Sorgen. Diese zehn Minuten gehören nur uns beiden, und die möchte ich behalten.',
        'تحكي لي ابنتي في السيارة عن همومها. هذه الدقائق العشر لنا نحن الاثنين فقط، وأريد أن أحتفظ بها.',
      ),
      DialogueLine(
        'Frau Kaiser',
        'Dann gehen Sie doch gemeinsam zu Fuß! Oder Sie gründen mit den Nachbarn eine Gruppe, bei der jeden Tag ein anderer Erwachsener mitläuft.',
        'إذن اذهبا معاً سيراً! أو أسّسوا مع الجيران مجموعة يرافقها كل يوم شخص كبير آخر.',
      ),
      DialogueLine(
        'Herr Benali',
        'So eine Gruppe könnte ich mir gut vorstellen. Und mit neun oder zehn soll sie natürlich ganz ohne Erwachsene gehen.',
        'أستطيع أن أتخيّل مجموعة كهذه. وفي التاسعة أو العاشرة يجب طبعاً أن تذهب بلا كبار تماماً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Vor der Schule ist morgens zu viel Verkehr.“',
        options: ['Frau Kaiser', 'Herr Benali', 'Beide'],
        answer: 2,
        explanation: '[[Morgens ist es dort tatsächlich chaotisch]]: السيدة كايزر ترى فيه خطراً، والسيد بن علي يعترف به.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Bewegung hilft beim Lernen.“',
        options: ['Frau Kaiser', 'Herr Benali', 'Beide'],
        answer: 0,
        explanation: '[[Kinder, die zu Fuß gehen, sind im Unterricht wacher]]: السيدة كايزر تنقل كلام المعلّمات.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Auf der Fahrt kann man gut miteinander reden.“',
        options: ['Frau Kaiser', 'Herr Benali', 'Beide'],
        answer: 1,
        explanation: '[[Meine Tochter erzählt mir im Auto von ihren Sorgen]]: السيد بن علي يحبّ هذه الدقائق.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Mehrere Familien sollten sich abwechseln.“',
        options: ['Frau Kaiser', 'Herr Benali', 'Beide'],
        answer: 0,
        explanation: '[[bei der jeden Tag ein anderer Erwachsener mitläuft]]: هذا اقتراح السيدة كايزر.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Ein Teil des Schulwegs ist gefährlich.“',
        options: ['Frau Kaiser', 'Herr Benali', 'Beide'],
        answer: 1,
        explanation: '[[auf unserem Weg liegt eine Kreuzung ohne Ampel]]: السيد بن علي يخاف على ابنته من هذا التقاطع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-36',
    levelCode: 'B1',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Umfrage: Was macht glücklich?',
    title: 'استطلاع: ما الذي يُسعد؟',
    lines: [
      DialogueLine(
        'Radio Kompass',
        'Was macht die Menschen in unserem Land glücklich? Radio Kompass hat zweitausend Hörer gefragt.',
        'ما الذي يُسعد الناس في بلدنا؟ سأل راديو «كومباس» ألفي مستمع.',
      ),
      DialogueLine(
        'Radio Kompass',
        'Auf dem ersten Platz steht nicht etwa Geld, sondern Gesundheit, gefolgt von guten Freunden.',
        'في المركز الأول ليس المال كما يُظنّ، بل الصحة، ويأتي بعدها الأصدقاء الجيدون.',
      ),
      DialogueLine(
        'Radio Kompass',
        'Überraschend ist, dass sich Menschen über siebzig zufriedener fühlen als Dreißigjährige.',
        'المفاجئ أن من تجاوزوا السبعين يشعرون بالرضا أكثر ممن هم في الثلاثين.',
      ),
      DialogueLine(
        'Radio Kompass',
        'Als Grund nennen die Jüngeren vor allem Zeitdruck: Beruf und kleine Kinder, da bleibt kaum eine ruhige Minute.',
        'ويذكر الأصغر سناً سبباً أساسياً هو ضغط الوقت: العمل والأطفال الصغار، فلا تكاد تبقى دقيقة هادئة.',
      ),
      DialogueLine(
        'Radio Kompass',
        'Und Sie? Rufen Sie uns an und erzählen Sie uns von Ihrem schönsten Moment in dieser Woche! Wir freuen uns auf Ihre Geschichten.',
        'وأنتم؟ اتصلوا بنا واحكوا لنا عن أجمل لحظة عندكم هذا الأسبوع! يسرّنا أن نسمع قصصكم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist den Befragten am wichtigsten?',
        options: ['Gute Freunde.', 'Viel Geld.', 'Die Gesundheit.'],
        answer: 2,
        explanation: '[[nicht etwa Geld, sondern Gesundheit]]: الأصدقاء في المركز الثاني.',
      ),
      ListeningQuestion.trueFalse(
        'Ältere Leute sind unzufriedener als jüngere.',
        correct: false,
        explanation: '[[dass sich Menschen über siebzig zufriedener fühlen als Dreißigjährige]]: العكس هو الصحيح.',
      ),
      ListeningQuestion.trueFalse(
        'Die Jüngeren klagen über zu wenig Zeit.',
        correct: true,
        explanation:
            '[[nennen die Jüngeren vor allem Zeitdruck]]: بسبب العمل والأطفال.',
      ),
      ListeningQuestion(
        'Worum bittet das Radio?',
        options: [
          'Um Anrufe mit schönen Erlebnissen.',
          'Um Musikwünsche.',
          'Um Spenden.',
        ],
        answer: 0,
        explanation: '[[erzählen Sie uns von Ihrem schönsten Moment]]: عن طريق الهاتف: [[Rufen Sie uns an]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-37',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Vortrag: Keine Angst vor Prüfungen',
    title: 'محاضرة: لا خوف من الامتحانات',
    lines: [
      DialogueLine(
        'Lerncoach',
        'Hallo und willkommen! Mein Name ist Philipp Arndt, ich bin Lerncoach, und ich verrate euch gleich ein Geheimnis: Ich bin zweimal durchs Abitur gefallen.',
        'مرحباً وأهلاً بكم! اسمي فيليب أرنت، وأنا مدرّب تعلّم، وسأخبركم الآن بسرّ: رسبت مرّتين في الثانوية العامة.',
      ),
      DialogueLine(
        'Lerncoach',
        'Heute weiß ich warum. Ich habe immer erst drei Tage vorher angefangen und dann die ganze Nacht gelernt.',
        'اليوم أعرف السبب. كنت أبدأ دائماً قبل ثلاثة أيام فقط، ثم أدرس الليل كلّه.',
      ),
      DialogueLine(
        'Lerncoach',
        'Besser sind kleine Portionen: Wer vier Wochen lang täglich dreißig Minuten lernt, behält viel mehr im Kopf.',
        'الأفضل أجزاء صغيرة: من يتعلّم ثلاثين دقيقة كل يوم أربعة أسابيع يحتفظ في ذاكرته بأكثر من ذلك بكثير.',
      ),
      DialogueLine(
        'Lerncoach',
        'Sprecht den Stoff laut aus oder erklärt ihn eurer Oma. Nur was man erklären kann, hat man wirklich verstanden.',
        'قولوا المادّة بصوت عالٍ أو اشرحوها لجدّتكم. لا يكون الإنسان قد فهم حقاً إلا ما يستطيع أن يشرحه.',
      ),
      DialogueLine(
        'Lerncoach',
        'Und am Tag selbst? Ein bisschen Nervosität ist normal und macht sogar schneller im Denken. Erst wenn das Herz rast, atmet ihr langsam aus und zählt dabei bis sechs.',
        'وفي يوم الامتحان نفسه؟ قليل من التوتّر طبيعي، بل يجعل التفكير أسرع. أمّا إذا تسارع القلب فأخرجوا النفس ببطء وعدّوا حتى ستة.',
      ),
      DialogueLine(
        'Lerncoach',
        'Beginnt mit einer Aufgabe, die ihr sicher könnt, auch wenn sie auf der letzten Seite steht. Das gibt Selbstvertrauen!',
        'ابدؤوا بسؤال تعرفونه جيداً، ولو كان في الصفحة الأخيرة. هذا يعطي ثقة بالنفس!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist Philipp früher passiert?',
        options: [
          'Er hat Prüfungen nicht bestanden.',
          'Er kam zu spät zur Prüfung.',
          'Er wurde vor der Prüfung krank.',
        ],
        answer: 0,
        explanation: '[[Ich bin zweimal durchs Abitur gefallen]]: [[durchfallen]] يعني الرسوب.',
      ),
      ListeningQuestion(
        'Wie lernt man seiner Meinung nach am besten?',
        options: [
          'Nachts, wenn es ruhig ist.',
          'Jeden Tag ein wenig.',
          'Nur am Wochenende.',
        ],
        answer: 1,
        explanation: '[[täglich dreißig Minuten]]: أجزاء صغيرة وقتاً أطول، وليس ليلة كاملة.',
      ),
      ListeningQuestion(
        'Warum soll man anderen etwas erklären?',
        options: [
          'Damit die Familie auch etwas lernt.',
          'Um weniger allein zu sein.',
          'Um zu merken, ob man es verstanden hat.',
        ],
        answer: 2,
        explanation: '[[Nur was man erklären kann, hat man wirklich verstanden]]: الشرح امتحان صغير لنفسك.',
      ),
      ListeningQuestion(
        'Was sagt er über Nervosität?',
        options: [
          'Man sollte Tabletten nehmen.',
          'Ein wenig davon ist nützlich.',
          'Sie ist immer schlecht.',
        ],
        answer: 1,
        explanation: '[[macht sogar schneller im Denken]]: أمّا الكثير منه فيساعد عليه التنفّس.',
      ),
      ListeningQuestion(
        'Womit soll man in der Prüfung anfangen?',
        options: [
          'Mit der ersten Seite.',
          'Mit der schwersten Aufgabe.',
          'Mit einer leichten Aufgabe.',
        ],
        answer: 2,
        explanation: '[[Beginnt mit einer Aufgabe, die ihr sicher könnt]]: لأن ذلك يعطي ثقة بالنفس.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-38',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Lärm in der Nacht',
    title: 'ضجّة في الليل',
    lines: [
      DialogueLine(
        'Frau Pohl',
        'Guten Morgen, Herr Saidi. Entschuldigen Sie, dass ich so früh klingle, aber ich habe wieder kaum geschlafen.',
        'صباح الخير سيد سعيدي. اعذرني لأني أدقّ الجرس مبكراً هكذا، لكني لم أكد أنام مرّة أخرى.',
      ),
      DialogueLine(
        'Herr Saidi',
        'Guten Morgen, Frau Pohl. Lag es an uns? Das würde mir wirklich leidtun.',
        'صباح الخير سيدة بول. هل كنّا نحن السبب؟ سيؤسفني ذلك حقاً.',
      ),
      DialogueLine(
        'Frau Pohl',
        'Nach Mitternacht läuft bei Ihnen etwas, das brummt, ungefähr eine Stunde lang. Ist das die Waschmaschine?',
        'بعد منتصف الليل يعمل عندكم شيء يُصدر أزيزاً نحو ساعة. هل هي الغسّالة؟',
      ),
      DialogueLine(
        'Herr Saidi',
        'Nein, die Spülmaschine! Ich komme erst um elf von der Spätschicht, dann essen wir noch, und danach schalte ich sie ein.',
        'لا، غسّالة الصحون! لا أعود من الوردية المسائية إلا في الحادية عشرة، ثم نأكل، وبعدها أشغّلها.',
      ),
      DialogueLine(
        'Frau Pohl',
        'Ach so! Sie steht wahrscheinlich genau an der Wand zu meinem Schlafzimmer.',
        'آه، هكذا! هي على الأرجح بجانب جدار غرفة نومي تماماً.',
      ),
      DialogueLine(
        'Herr Saidi',
        'Dann lasse ich sie ab heute erst am Morgen laufen, wenn die Kinder in der Schule sind. Reicht Ihnen das?',
        'إذن أشغّلها ابتداءً من اليوم في الصباح فقط، عندما يكون الأطفال في المدرسة. هل يكفيك ذلك؟',
      ),
      DialogueLine(
        'Frau Pohl',
        'Das wäre wunderbar. Ich hatte schon Angst, dass Sie böse werden. Mit dem früheren Mieter gab es immer nur Streit.',
        'سيكون ذلك رائعاً. كنت أخاف أن تغضب. مع المستأجر السابق كان هناك خصام دائماً.',
      ),
      DialogueLine(
        'Herr Saidi',
        'Aber nein! Kommen Sie doch am Sonntag auf einen Tee herüber, meine Frau backt etwas mit Datteln.',
        'أبداً! تعالي إلينا يوم الأحد لنشرب الشاي، زوجتي تخبز شيئاً بالتمر.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Frau Pohl hört nachts die Waschmaschine.',
        correct: false,
        explanation: '[[Nein, die Spülmaschine]]: كان سؤالها عن الغسّالة، والجواب: غسّالة الصحون.',
      ),
      ListeningQuestion.trueFalse(
        'Herr Saidi arbeitet am Abend.',
        correct: true,
        explanation: '[[Ich komme erst um elf von der Spätschicht]]: [[Spätschicht]] هي الوردية المسائية.',
      ),
      ListeningQuestion.trueFalse(
        'Herr Saidi findet eine Lösung.',
        correct: true,
        explanation: '[[Dann lasse ich sie ab heute erst am Morgen laufen]]: عندها لا تسمعها جارته في الليل.',
      ),
      ListeningQuestion.trueFalse(
        'Mit dem früheren Nachbarn verstand sich Frau Pohl gut.',
        correct: false,
        explanation: '[[Mit dem früheren Mieter gab es immer nur Streit]]: لذلك كانت خائفة من الكلام.',
      ),
      ListeningQuestion.trueFalse(
        'Herr Saidi lädt seine Nachbarin ein.',
        correct: true,
        explanation: '[[Kommen Sie doch am Sonntag auf einen Tee herüber]]: دعوة ليوم الأحد.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-39',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Der Kurs an der Volkshochschule',
    title: 'الدورة في مركز تعليم الكبار',
    lines: [
      DialogueLine(
        'Volkshochschule',
        'Schönen guten Tag, hier spricht Dagmar Fuchs von der Volkshochschule. Sie haben sich für den Kurs „Nähen für Anfänger“ angemeldet.',
        'نهارك سعيد، معك داغمار فوكس من مركز تعليم الكبار. سجّلت في دورة «الخياطة للمبتدئين».',
      ),
      DialogueLine(
        'Volkshochschule',
        'Leider haben wir erst vier Teilnehmer, und wir brauchen mindestens sieben, damit der Kurs stattfinden kann.',
        'للأسف لدينا أربعة مشاركين فقط، ونحتاج إلى سبعة على الأقل حتى تُقام الدورة.',
      ),
      DialogueLine(
        'Volkshochschule',
        'Wenn Sie jemanden kennen, der auch Lust hätte, sagen Sie es bitte weiter. Für zwei Personen zusammen gibt es zehn Prozent Rabatt.',
        'إذا كنت تعرفين أحداً لديه الرغبة أيضاً فأخبريه من فضلك. لشخصين معاً هناك تخفيض عشرة بالمئة.',
      ),
      DialogueLine(
        'Volkshochschule',
        'Wir entscheiden am Montag. Sollte der Kurs ausfallen, bekommen Sie Ihr Geld natürlich vollständig zurück.',
        'سنقرّر يوم الاثنين. وإذا أُلغيت الدورة فستستعيدين مالك كاملاً طبعاً.',
      ),
      DialogueLine(
        'Volkshochschule',
        'Alternativ ist im Strickkurs am Mittwoch noch ein Platz frei. Melden Sie sich gern, wenn Sie wechseln möchten!',
        'وهناك بديل: ما زال مكان واحد حراً في دورة الحياكة يوم الأربعاء. اتصلي بنا بسرور إذا أردت أن تغيّري!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Der Nähkurs hat zurzeit zu wenige Teilnehmer.',
        correct: true,
        explanation: '[[erst vier Teilnehmer, und wir brauchen mindestens sieben]]: ينقص ثلاثة أشخاص.',
      ),
      ListeningQuestion(
        'Wann bekommt man Rabatt?',
        options: [
          'Wenn man früh bezahlt.',
          'Wenn man zu zweit kommt.',
          'Wenn man zwei Kurse macht.',
        ],
        answer: 1,
        explanation: '[[Für zwei Personen zusammen gibt es zehn Prozent Rabatt]]: [[Rabatt]] يعني تخفيض.',
      ),
      ListeningQuestion(
        'Was passiert, wenn der Kurs ausfällt?',
        options: [
          'Man bekommt das ganze Geld wieder.',
          'Man bekommt einen Gutschein.',
          'Man muss den Strickkurs nehmen.',
        ],
        answer: 0,
        explanation: '[[bekommen Sie Ihr Geld natürlich vollständig zurück]]: [[vollständig]] يعني كاملاً.',
      ),
      ListeningQuestion.trueFalse(
        'Der Strickkurs ist schon voll.',
        correct: false,
        explanation: '[[im Strickkurs am Mittwoch noch ein Platz frei]]: مكان واحد ما زال حراً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-40',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Einkaufen im Internet',
    title: 'نقاش: التسوّق عبر الإنترنت',
    lines: [
      DialogueLine(
        'Frau Riedel',
        'Ich bin Birgit Riedel, mir gehört ein kleines Schuhgeschäft in der Altstadt, das schon mein Großvater geführt hat.',
        'أنا بيرغيت ريدل، أملك متجر أحذية صغيراً في المدينة القديمة كان يديره جدّي.',
      ),
      DialogueLine(
        'Herr Castro',
        'Mein Name ist Diego Castro. Ich lebe auf dem Dorf, und das nächste Kaufhaus ist vierzig Kilometer entfernt. Darum bestelle ich fast alles online.',
        'اسمي دييغو كاسترو. أعيش في قرية، وأقرب متجر كبير على بعد أربعين كيلومتراً. لذلك أطلب كل شيء تقريباً عبر الإنترنت.',
      ),
      DialogueLine(
        'Frau Riedel',
        'Zu mir kommen Leute, probieren zehn Paar an, lassen sich beraten und kaufen sie dann im Netz. Das ärgert mich.',
        'يأتي إليّ ناس، ويجرّبون عشرة أزواج، ويأخذون نصيحتي، ثم يشترونها من الإنترنت. هذا يغضبني.',
      ),
      DialogueLine(
        'Herr Castro',
        'So etwas finde ich auch nicht anständig. Wer Beratung will, sollte sie bezahlen, indem er im Laden kauft.',
        'أنا أيضاً لا أجد ذلك لائقاً. من يريد النصيحة ينبغي أن يدفع ثمنها بأن يشتري من المتجر.',
      ),
      DialogueLine(
        'Frau Riedel',
        'Außerdem wird fast die Hälfte der bestellten Kleidung zurückgeschickt. Was das für die Umwelt bedeutet, können Sie sich vorstellen.',
        'ثم إن نحو نصف الملابس المطلوبة تُعاد. يمكنك أن تتخيّل ما يعنيه ذلك للبيئة.',
      ),
      DialogueLine(
        'Herr Castro',
        'Dafür fährt bei mir ein Lieferwagen für das ganze Dorf, statt dass zwanzig Autos in die Stadt fahren.',
        'في المقابل تأتي عندي سيارة توصيل واحدة للقرية كلها، بدل أن تذهب عشرون سيارة إلى المدينة.',
      ),
      DialogueLine(
        'Frau Riedel',
        'Wenn die kleinen Läden schließen, wird die Innenstadt aber leer und traurig. Das merkt man erst, wenn es zu spät ist.',
        'لكن إذا أغلقت المتاجر الصغيرة أصبح وسط المدينة فارغاً وحزيناً. ولا يلاحظ الناس ذلك إلا بعد فوات الأوان.',
      ),
      DialogueLine(
        'Herr Castro',
        'Vielleicht sollten Sie selbst einen Onlineshop eröffnen. Bei Ihnen würde ich sofort bestellen, wenn Sie mir am Telefon helfen!',
        'ربما ينبغي أن تفتحي أنت متجراً على الإنترنت. سأطلب منك فوراً إذا ساعدتني على الهاتف!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Im Laden beraten lassen und online kaufen ist unfair.“',
        options: ['Frau Riedel', 'Herr Castro', 'Beide'],
        answer: 2,
        explanation: '[[So etwas finde ich auch nicht anständig]]: هي غاضبة من ذلك، وهو يوافقها.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Ohne kleine Geschäfte verliert die Stadt ihr Leben.“',
        options: ['Frau Riedel', 'Herr Castro', 'Beide'],
        answer: 0,
        explanation: '[[wird die Innenstadt aber leer und traurig]]: السيدة ريدل تخاف على المدينة القديمة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Lieferungen können auch Autofahrten sparen.“',
        options: ['Frau Riedel', 'Herr Castro', 'Beide'],
        answer: 1,
        explanation: '[[statt dass zwanzig Autos in die Stadt fahren]]: سيارة توصيل واحدة تكفي القرية.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Es wird zu viel zurückgeschickt.“',
        options: ['Frau Riedel', 'Herr Castro', 'Beide'],
        answer: 0,
        explanation: '[[fast die Hälfte der bestellten Kleidung zurückgeschickt]]: السيدة ريدل تفكّر في البيئة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Auch ein kleines Geschäft könnte im Netz verkaufen.“',
        options: ['Frau Riedel', 'Herr Castro', 'Beide'],
        answer: 1,
        explanation: '[[Vielleicht sollten Sie selbst einen Onlineshop eröffnen]]: هذه نصيحة السيد كاسترو.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-41',
    levelCode: 'B1',
    kind: ListeningKind.announcement,
    plays: 2,
    titleGerman: 'An Bord der Fähre',
    title: 'على متن العبّارة',
    lines: [
      DialogueLine(
        'Bordlautsprecher',
        'Guten Abend, verehrte Gäste, hier spricht Ihre Kapitänin. Wir haben soeben den Hafen verlassen und erreichen Trelleborg morgen früh gegen sechs.',
        'مساء الخير ضيوفنا الكرام، معكم القبطانة. غادرنا الميناء الآن وسنصل إلى تريلبورغ صباح الغد نحو السادسة.',
      ),
      DialogueLine(
        'Bordlautsprecher',
        'In der Nacht nimmt der Wind zu. Wer leicht seekrank wird, bekommt an der Rezeption kostenlos Tabletten.',
        'ستشتدّ الريح في الليل. من يُصاب بسهولة بدوار البحر يحصل على أقراص مجاناً من الاستقبال.',
      ),
      DialogueLine(
        'Bordlautsprecher',
        'Das Autodeck ist während der Fahrt geschlossen. Holen Sie also bitte innerhalb der nächsten zehn Minuten alles, was Sie für die Nacht brauchen.',
        'طابق السيارات مغلق أثناء الرحلة. لذلك خذوا من فضلكم خلال الدقائق العشر القادمة كل ما تحتاجون إليه لليل.',
      ),
      DialogueLine(
        'Bordlautsprecher',
        'Das Restaurant auf Deck sieben hat bis dreiundzwanzig Uhr geöffnet, Frühstück gibt es ab fünf.',
        'المطعم في الطابق السابع مفتوح حتى الحادية عشرة ليلاً، والفطور ابتداءً من الخامسة.',
      ),
      DialogueLine(
        'Bordlautsprecher',
        'Eine halbe Stunde vor der Ankunft wecken wir Sie mit einer Durchsage. Gute Nacht!',
        'سنوقظكم بإعلان قبل الوصول بنصف ساعة. ليلة سعيدة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt die Kapitänin über das Wetter?',
        options: ['Es wird neblig.', 'Es wird windiger.', 'Es bleibt ruhig.'],
        answer: 1,
        explanation:
            '[[In der Nacht nimmt der Wind zu]]: [[zunehmen]] يعني أن يزداد.',
      ),
      ListeningQuestion.trueFalse(
        'Man kann die ganze Nacht zu seinem Auto gehen.',
        correct: false,
        explanation: '[[Das Autodeck ist während der Fahrt geschlossen]]: لديهم عشر دقائق فقط ليأخذوا أغراضهم.',
      ),
      ListeningQuestion(
        'Ab wann kann man frühstücken?',
        options: ['Ab fünf Uhr.', 'Ab halb sechs.', 'Ab sechs Uhr.'],
        answer: 0,
        explanation: '[[Frühstück gibt es ab fünf]]: والوصول نحو السادسة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Gäste werden vor der Ankunft geweckt.',
        correct: true,
        explanation:
            '[[wecken wir Sie mit einer Durchsage]]: قبل الوصول بنصف ساعة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-42',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Der erste Tag in der Firma',
    title: 'اليوم الأول في الشركة',
    lines: [
      DialogueLine(
        'Personalchefin',
        'Herzlich willkommen bei Möbel Hansen! Für Sie alle ist heute der erste Arbeitstag, und ich erkläre Ihnen das Wichtigste.',
        'أهلاً بكم في «أثاث هانزن»! هذا يوم العمل الأول لكم جميعاً، وسأشرح لكم أهمّ الأمور.',
      ),
      DialogueLine(
        'Personalchefin',
        'Zuerst bekommt jeder seinen Firmenausweis. Damit öffnen Sie die Türen und bezahlen auch in der Kantine. Geld nimmt dort niemand an.',
        'أوّلاً يحصل كل واحد على بطاقة الشركة. بها تفتحون الأبواب وتدفعون أيضاً في المطعم. لا أحد يقبل هناك نقوداً.',
      ),
      DialogueLine(
        'Personalchefin',
        'Arbeiten können Sie zwischen sechs und zwanzig Uhr, wann Sie wollen. Von zehn bis fünfzehn Uhr müssen aber alle da sein.',
        'يمكنكم أن تعملوا بين السادسة صباحاً والثامنة مساءً متى أردتم. لكن يجب أن يكون الجميع حاضرين من العاشرة حتى الثالثة.',
      ),
      DialogueLine(
        'Personalchefin',
        'Wer krank ist, ruft bitte vor neun Uhr an. Eine Bescheinigung vom Arzt brauchen wir erst ab dem dritten Tag.',
        'من كان مريضاً فليتّصل من فضلكم قبل التاسعة. لا نحتاج إلى شهادة من الطبيب إلا ابتداءً من اليوم الثالث.',
      ),
      DialogueLine(
        'Personalchefin',
        'Jeder von Ihnen bekommt für drei Monate einen erfahrenen Kollegen an die Seite. Fragen Sie ihn alles, dumme Fragen gibt es nicht.',
        'سيرافق كل واحد منكم زميل صاحب خبرة ثلاثة أشهر. اسألوه عن كل شيء، فلا توجد أسئلة غبية.',
      ),
      DialogueLine(
        'Personalchefin',
        'Zum Schluss etwas Schönes: Möbel bekommen Sie bei uns dreißig Prozent günstiger. Und jetzt zeige ich Ihnen die Werkstatt.',
        'وفي الختام شيء جميل: تحصلون عندنا على الأثاث أرخص بثلاثين بالمئة. والآن أريكم الورشة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie bezahlt man in der Kantine?',
        options: ['Bar.', 'Mit dem Firmenausweis.', 'Das Essen ist umsonst.'],
        answer: 1,
        explanation: '[[Damit öffnen Sie die Türen und bezahlen auch in der Kantine]]: [[damit]] تعود إلى بطاقة الشركة.',
      ),
      ListeningQuestion(
        'Was gilt für die Arbeitszeit?',
        options: [
          'Alle beginnen um sechs.',
          'Man arbeitet bis zwanzig Uhr.',
          'Mittags müssen alle anwesend sein.',
        ],
        answer: 2,
        explanation: '[[Von zehn bis fünfzehn Uhr müssen aber alle da sein]]: خارج هذا الوقت يختار كل واحد ساعاته.',
      ),
      ListeningQuestion(
        'Ab wann braucht man eine Bescheinigung?',
        options: [
          'Wenn man drei Tage krank ist.',
          'Schon am ersten Tag.',
          'Nach einer Woche.',
        ],
        answer: 0,
        explanation:
            '[[erst ab dem dritten Tag]]: في اليوم الأول يكفي الاتصال.',
      ),
      ListeningQuestion(
        'Wer hilft den neuen Mitarbeitern?',
        options: [
          'Die Personalchefin.',
          'Ein Kollege mit Erfahrung.',
          'Eine Internetseite.',
        ],
        answer: 1,
        explanation:
            '[[einen erfahrenen Kollegen an die Seite]]: ثلاثة أشهر كاملة.',
      ),
      ListeningQuestion(
        'Welchen Vorteil haben die Mitarbeiter?',
        options: [
          'Sie bekommen ein Geschenk.',
          'Sie haben freitags frei.',
          'Sie zahlen weniger für Möbel.',
        ],
        answer: 2,
        explanation: '[[dreißig Prozent günstiger]]: هذا تخفيض للموظّفين.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-43',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Camping mit Hindernissen',
    title: 'تخييم مليء بالمفاجآت',
    lines: [
      DialogueLine(
        'Hannes',
        'Sabrina, da bist du ja wieder! Wie war der Campingurlaub an der Ostsee?',
        'سابرينا، ها قد عدت! كيف كانت عطلة التخييم على بحر البلطيق؟',
      ),
      DialogueLine(
        'Sabrina',
        'Die erste Nacht war eine Katastrophe. Ich hatte zu Hause die Stangen für das Zelt vergessen!',
        'الليلة الأولى كانت كارثة. كنت قد نسيت أعمدة الخيمة في البيت!',
      ),
      DialogueLine(
        'Hannes',
        'Nein! Und was habt ihr gemacht?',
        'لا! وماذا فعلتم؟',
      ),
      DialogueLine(
        'Sabrina',
        'Wir haben zu viert im Auto geschlafen. Am nächsten Morgen hat uns eine Familie aus Dänemark ihr Ersatzzelt geliehen.',
        'نمنا نحن الأربعة في السيارة. وفي الصباح التالي أعارتنا عائلة من الدنمارك خيمتها الاحتياطية.',
      ),
      DialogueLine(
        'Hannes',
        'Das ist aber nett. Hattet ihr dann wenigstens gutes Wetter?',
        'هذا لطيف حقاً. وهل كان الطقس جيداً بعدها على الأقل؟',
      ),
      DialogueLine(
        'Sabrina',
        'Ehrlich gesagt hat es fünf von sieben Tagen geregnet. Aber die Kinder fanden das herrlich, sie sind barfuß durch die Pfützen gesprungen.',
        'بصراحة أمطرت خمسة أيام من سبعة. لكن الأطفال وجدوا ذلك رائعاً، وقفزوا حفاة في برك الماء.',
      ),
      DialogueLine(
        'Hannes',
        'Dann war es also gar kein schlechter Urlaub?',
        'إذن لم تكن عطلة سيئة أبداً؟',
      ),
      DialogueLine(
        'Sabrina',
        'Im Gegenteil! Mit den Dänen haben wir jeden Abend Karten gespielt. Nächsten Sommer besuchen wir sie in Aarhus, dann allerdings im Hotel.',
        'بالعكس! لعبنا الورق كل مساء مع الدنماركيين. وفي الصيف القادم نزورهم في آرهوس، لكن في فندق هذه المرّة.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Sabrina hatte einen Teil des Zeltes nicht dabei.',
        correct: true,
        explanation:
            '[[die Stangen für das Zelt vergessen]]: بلا أعمدة لا تقوم الخيمة.',
      ),
      ListeningQuestion.trueFalse(
        'In der ersten Nacht schliefen sie bei einer Familie.',
        correct: false,
        explanation: '[[Wir haben zu viert im Auto geschlafen]]: العائلة الدنماركية ساعدتهم في الصباح التالي.',
      ),
      ListeningQuestion.trueFalse(
        'Das Wetter war meistens schlecht.',
        correct: true,
        explanation: '[[hat es fünf von sieben Tagen geregnet]]: خمسة من سبعة هي أغلب الأيام.',
      ),
      ListeningQuestion.trueFalse(
        'Die Kinder haben sich gelangweilt.',
        correct: false,
        explanation:
            '[[die Kinder fanden das herrlich]]: كانوا يقفزون في الماء.',
      ),
      ListeningQuestion.trueFalse(
        'Nächstes Jahr will Sabrina wieder zelten.',
        correct: false,
        explanation:
            '[[dann allerdings im Hotel]]: ستزور أصدقاءها، لكن بلا خيمة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-44',
    levelCode: 'B1',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Buchtipp der Woche',
    title: 'كتاب الأسبوع',
    lines: [
      DialogueLine(
        'Kulturradio',
        'Unser Buchtipp der Woche heißt „Das Haus ohne Uhren“ und stammt von der jungen Autorin Mina Falkner.',
        'كتاب الأسبوع عندنا عنوانه «البيت بلا ساعات»، وهو للكاتبة الشابّة مينا فالكنر.',
      ),
      DialogueLine(
        'Kulturradio',
        'Erzählt wird von einem pensionierten Uhrmacher, der eines Tages beschließt, nie mehr auf die Zeit zu achten.',
        'تحكي القصة عن ساعاتي متقاعد يقرّر في يوم من الأيام ألا يهتمّ بالوقت بعد ذلك أبداً.',
      ),
      DialogueLine(
        'Kulturradio',
        'Was wie eine Komödie beginnt, wird zu einer ernsten Geschichte über Einsamkeit und Freundschaft.',
        'ما يبدأ كقصة مضحكة يتحوّل إلى حكاية جادّة عن الوحدة والصداقة.',
      ),
      DialogueLine(
        'Kulturradio',
        'Obwohl das Buch über vierhundert Seiten hat, konnte unsere Redakteurin es nicht mehr aus der Hand legen.',
        'مع أن الكتاب فيه أكثر من أربعمئة صفحة، لم تستطع محرّرتنا أن تتركه من يدها.',
      ),
      DialogueLine(
        'Kulturradio',
        'Nur das Ende hat sie ein wenig enttäuscht. Am zwölften Mai liest die Autorin selbst im Literaturhaus, Karten gibt es an der Abendkasse.',
        'النهاية فقط خيّبت أملها قليلاً. في الثاني عشر من مايو تقرأ الكاتبة بنفسها في دار الأدب، والتذاكر تُباع عند المدخل في المساء نفسه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Worum geht es in dem Buch?',
        options: [
          'Um einen Dieb.',
          'Um einen alten Mann.',
          'Um eine junge Autorin.',
        ],
        answer: 1,
        explanation: '[[von einem pensionierten Uhrmacher]]: [[pensioniert]] يعني متقاعداً.',
      ),
      ListeningQuestion.trueFalse(
        'Das Buch ist von Anfang bis Ende lustig.',
        correct: false,
        explanation: '[[wird zu einer ernsten Geschichte]]: البداية فقط مضحكة.',
      ),
      ListeningQuestion(
        'Was sagt die Redakteurin?',
        options: [
          'Das Buch ist zu lang.',
          'Das Ende ist das Beste.',
          'Es war sehr spannend.',
        ],
        answer: 2,
        explanation: '[[konnte unsere Redakteurin es nicht mehr aus der Hand legen]]: أي أنها قرأته بلا توقّف. والنهاية هي التي لم تعجبها.',
      ),
      ListeningQuestion.trueFalse(
        'Man kann die Autorin bald persönlich erleben.',
        correct: true,
        explanation: '[[Am zwölften Mai liest die Autorin selbst im Literaturhaus]]: أمسية قراءة معها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-45',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Zeitung aus Papier?',
    title: 'نقاش: صحيفة من ورق؟',
    lines: [
      DialogueLine(
        'Frau Hartwig',
        'Guten Abend. Gerda Hartwig ist mein Name, ich war vierzig Jahre lang Buchhändlerin, und ohne meine Morgenzeitung geht nichts.',
        'مساء الخير. اسمي غيردا هارتفيغ، كنت بائعة كتب أربعين سنة، ولا يسير شيء بلا صحيفتي الصباحية.',
      ),
      DialogueLine(
        'Herr Celik',
        'Hi, ich bin Emre Celik und studiere Journalismus. Eine gedruckte Zeitung habe ich zuletzt beim Zahnarzt in der Hand gehabt.',
        'أهلاً، أنا إمره شيليك وأدرس الصحافة. آخر مرّة أمسكت فيها صحيفة مطبوعة كانت عند طبيب الأسنان.',
      ),
      DialogueLine(
        'Frau Hartwig',
        'Auf Papier lese ich auch Artikel, die ich gar nicht gesucht habe. So erfahre ich jeden Tag etwas Unerwartetes.',
        'على الورق أقرأ أيضاً مقالات لم أبحث عنها أبداً. هكذا أعرف كل يوم شيئاً غير متوقّع.',
      ),
      DialogueLine(
        'Herr Celik',
        'Da ist etwas dran. Das Internet zeigt mir immer nur, was mich sowieso schon interessiert. Das ist ein echtes Problem.',
        'في هذا شيء من الصحة. الإنترنت لا يعرض عليّ دائماً إلا ما يهمّني أصلاً. هذه مشكلة حقيقية.',
      ),
      DialogueLine(
        'Frau Hartwig',
        'Außerdem kann ich den Text besser behalten, wenn ich ihn nicht auf einem leuchtenden Display lese.',
        'ثم إني أتذكّر النص أفضل عندما لا أقرؤه على شاشة مضيئة.',
      ),
      DialogueLine(
        'Herr Celik',
        'Dafür ist Ihre Zeitung schon alt, wenn sie im Briefkasten liegt. Ich weiß in derselben Minute, was in der Welt passiert.',
        'لكن صحيفتك تكون قديمة عندما تصل إلى صندوق البريد. أمّا أنا فأعرف في الدقيقة نفسها ما يحدث في العالم.',
      ),
      DialogueLine(
        'Frau Hartwig',
        'Schnell heißt aber nicht richtig! Im Netz wird viel behauptet, was niemand geprüft hat.',
        'لكن السرعة لا تعني الصحة! في الإنترنت يُقال الكثير مما لم يتحقّق منه أحد.',
      ),
      DialogueLine(
        'Herr Celik',
        'Deshalb zahle ich jeden Monat für eine seriöse Nachrichtenseite. Guter Journalismus kostet Geld, egal ob auf Papier oder digital.',
        'لذلك أدفع كل شهر مقابل موقع أخبار جادّ. الصحافة الجيدة تكلّف مالاً، سواء على الورق أو رقمياً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „In der Zeitung findet man auch überraschende Themen.“',
        options: ['Frau Hartwig', 'Herr Celik', 'Beide'],
        answer: 2,
        explanation: '[[So erfahre ich jeden Tag etwas Unerwartetes]]: هي تقول ذلك، وهو يوافق: [[Da ist etwas dran]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Nachrichten im Netz sind aktueller.“',
        options: ['Frau Hartwig', 'Herr Celik', 'Beide'],
        answer: 1,
        explanation: '[[Ich weiß in derselben Minute, was in der Welt passiert]]: السيد شيليك يقارن بالصحيفة التي تصل متأخّرة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Was man auf Papier liest, vergisst man nicht so schnell.“',
        options: ['Frau Hartwig', 'Herr Celik', 'Beide'],
        answer: 0,
        explanation: '[[kann ich den Text besser behalten]]: [[behalten]] هنا يعني أن يبقى في الذاكرة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Für gute Informationen sollte man bezahlen.“',
        options: ['Frau Hartwig', 'Herr Celik', 'Beide'],
        answer: 1,
        explanation:
            '[[Guter Journalismus kostet Geld]]: السيد شيليك يدفع كل شهر.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Im Internet stehen viele ungeprüfte Behauptungen.“',
        options: ['Frau Hartwig', 'Herr Celik', 'Beide'],
        answer: 0,
        explanation: '[[was niemand geprüft hat]]: السيدة هارتفيغ لا تثق بكل ما في الإنترنت.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-46',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Nachricht vom Tierarzt',
    title: 'رسالة من الطبيب البيطري',
    lines: [
      DialogueLine(
        'Tierklinik',
        'Hallo Frau Trabelsi, hier ist Doktor Engel aus der Tierklinik. Ihr Kater Simba hat die Operation gut überstanden.',
        'مرحباً سيدة طرابلسي، معك الدكتورة إنغل من عيادة الحيوانات. تجاوز قطّك سيمبا العملية بخير.',
      ),
      DialogueLine(
        'Tierklinik',
        'Wir haben einen kleinen Knopf aus seinem Magen geholt. Kein Wunder, dass er nichts mehr fressen wollte!',
        'أخرجنا من معدته زرّاً صغيراً. لا عجب أنه لم يعد يريد أن يأكل!',
      ),
      DialogueLine(
        'Tierklinik',
        'Er schläft noch und bleibt zur Beobachtung bis morgen bei uns. Abholen können Sie ihn ab elf Uhr.',
        'ما زال نائماً، ويبقى عندنا تحت المراقبة حتى الغد. يمكنك أن تأخذيه ابتداءً من الحادية عشرة.',
      ),
      DialogueLine(
        'Tierklinik',
        'Geben Sie ihm danach eine Woche lang nur weiches Futter, und lassen Sie ihn bitte nicht nach draußen.',
        'أعطيه بعدها أسبوعاً كاملاً طعاماً طرياً فقط، ولا تتركيه يخرج من فضلك.',
      ),
      DialogueLine(
        'Tierklinik',
        'Sollte er sich übergeben, rufen Sie sofort an, auch nachts. Den Knopf habe ich für Sie aufgehoben!',
        'إذا تقيّأ فاتصلي فوراً، حتى في الليل. وقد احتفظت لك بالزرّ!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Simba geht es nach der Operation schlecht.',
        correct: false,
        explanation: '[[hat die Operation gut überstanden]]: [[überstehen]] يعني أن يتجاوز الشيء الصعب بخير.',
      ),
      ListeningQuestion(
        'Warum hat Simba nicht gefressen?',
        options: [
          'Das Futter war schlecht.',
          'Etwas war in seinem Magen.',
          'Er hatte Zahnschmerzen.',
        ],
        answer: 1,
        explanation: '[[einen kleinen Knopf aus seinem Magen geholt]]: كان قد بلع زرّاً.',
      ),
      ListeningQuestion.trueFalse(
        'Frau Trabelsi kann ihren Kater heute abholen.',
        correct: false,
        explanation: '[[bleibt zur Beobachtung bis morgen bei uns]]: غداً ابتداءً من الحادية عشرة.',
      ),
      ListeningQuestion(
        'Was soll sie in der ersten Woche tun?',
        options: [
          'Mit ihm spazieren gehen.',
          'Ihm Tabletten geben.',
          'Ihn in der Wohnung lassen.',
        ],
        answer: 2,
        explanation: '[[lassen Sie ihn bitte nicht nach draußen]]: ويأكل طعاماً طرياً فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-47',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Rundgang durch die alte Burg',
    title: 'جولة في القلعة القديمة',
    lines: [
      DialogueLine(
        'Burgführer',
        'Willkommen auf Burg Falkenstein! Bevor wir hineingehen, werfen Sie bitte einen Blick auf den Turm. Fällt Ihnen etwas auf? Genau, er steht schief!',
        'أهلاً بكم في قلعة فالكنشتاين! قبل أن ندخل، انظروا من فضلكم إلى البرج. هل تلاحظون شيئاً؟ نعم، إنه مائل!',
      ),
      DialogueLine(
        'Burgführer',
        'Schuld daran ist ein Erdbeben aus dem Jahr 1348. Seitdem hat sich der Turm jedoch keinen Zentimeter mehr bewegt.',
        'السبب زلزال وقع سنة 1348. لكن البرج لم يتحرّك منذ ذلك الوقت سنتيمتراً واحداً.',
      ),
      DialogueLine(
        'Burgführer',
        'Im großen Saal wurde nicht nur gefeiert, sondern auch geschlafen. Vierzig Personen lagen nebeneinander auf Stroh, denn nur hier brannte ein Feuer.',
        'في القاعة الكبيرة لم يكونوا يحتفلون فقط، بل ينامون أيضاً. كان أربعون شخصاً يستلقون جنباً إلى جنب على القشّ، لأن النار كانت مشتعلة هنا فقط.',
      ),
      DialogueLine(
        'Burgführer',
        'Dort drüben ist die Küche. Gewürze waren so kostbar, dass die Burgherrin den Schlüssel dafür immer bei sich trug.',
        'هناك المطبخ. كانت التوابل ثمينة جداً حتى إن سيدة القلعة كانت تحمل مفتاحها معها دائماً.',
      ),
      DialogueLine(
        'Burgführer',
        'Es heißt, dass in manchen Nächten ein weißes Pferd über den Hof läuft. Gesehen habe ich es in zwanzig Jahren leider nie.',
        'يُقال إن حصاناً أبيض يركض في الساحة في بعض الليالي. للأسف لم أره أبداً في عشرين سنة.',
      ),
      DialogueLine(
        'Burgführer',
        'Im Burgladen können Sie übrigens Marmelade kaufen, die nach einem Rezept von 1780 gekocht wird. Mit dem Geld wird das Dach repariert.',
        'بالمناسبة، يمكنكم أن تشتروا في متجر القلعة مربّى يُطبخ بوصفة من سنة 1780. وبهذا المال يُصلح السقف.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum steht der Turm schief?',
        options: [
          'Er wurde schlecht gebaut.',
          'Wegen eines Erdbebens.',
          'Wegen eines Krieges.',
        ],
        answer: 1,
        explanation: '[[Schuld daran ist ein Erdbeben]]: [[schuld an]] يعني أن يكون سبب شيء سيئ.',
      ),
      ListeningQuestion(
        'Warum schliefen die Menschen im Saal?',
        options: [
          'Weil es keine Betten gab.',
          'Weil sie die Burg bewachten.',
          'Weil es dort warm war.',
        ],
        answer: 2,
        explanation:
            '[[denn nur hier brannte ein Feuer]]: بقيّة الغرف كانت باردة.',
      ),
      ListeningQuestion(
        'Was erfährt man über Gewürze?',
        options: [
          'Sie waren sehr wertvoll.',
          'Sie wuchsen im Burghof.',
          'Sie wurden verkauft.',
        ],
        answer: 0,
        explanation: '[[Gewürze waren so kostbar]]: [[kostbar]] و[[wertvoll]] يعنيان ثميناً.',
      ),
      ListeningQuestion(
        'Was sagt der Führer über das weiße Pferd?',
        options: [
          'Es lebt im Stall der Burg.',
          'Er hat es oft beobachtet.',
          'Man erzählt sich davon.',
        ],
        answer: 2,
        explanation: '[[Es heißt, dass in manchen Nächten ein weißes Pferd über den Hof läuft]]: [[Es heißt]] هنا: يُقال. هو نفسه لم يره.',
      ),
      ListeningQuestion(
        'Wofür wird das Geld aus dem Laden verwendet?',
        options: [
          'Für ein Fest.',
          'Für die Reparatur des Daches.',
          'Für neue Kochbücher.',
        ],
        answer: 1,
        explanation:
            '[[Mit dem Geld wird das Dach repariert]]: مال بيع المربّى.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-48',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der richtige Sprachkurs',
    title: 'دورة اللغة المناسبة',
    lines: [
      DialogueLine(
        'Bruno',
        'Yasmin, dein Deutsch ist ja unglaublich gut geworden! Wie hast du das gemacht?',
        'ياسمين، تحسّنت ألمانيتك على نحو لا يُصدّق! كيف فعلت ذلك؟',
      ),
      DialogueLine(
        'Yasmin',
        'Danke! Der Abendkurs hat mir weniger gebracht, als ich dachte. Wirklich geholfen hat mir der Chor.',
        'شكراً! الدورة المسائية أفادتني أقلّ مما ظننت. ما ساعدني حقاً هو الجوقة.',
      ),
      DialogueLine(
        'Bruno',
        'Der Chor? Lernt man denn beim Singen eine Sprache?',
        'الجوقة؟ وهل يتعلّم الإنسان لغة بالغناء؟',
      ),
      DialogueLine(
        'Yasmin',
        'Und wie! Man wiederholt jeden Satz zwanzigmal, und danach sitzen wir zusammen und plaudern. Da spricht niemand langsam mit mir.',
        'وأي تعلّم! نكرّر كل جملة عشرين مرّة، وبعدها نجلس معاً ونتحدّث. وهناك لا أحد يتكلّم معي ببطء.',
      ),
      DialogueLine(
        'Bruno',
        'Vielleicht sollte ich das mit Spanisch probieren. In meinem Kurs reden wir nur über Grammatik.',
        'ربما ينبغي أن أجرّب ذلك مع الإسبانية. في دورتي لا نتحدّث إلا عن القواعد.',
      ),
      DialogueLine(
        'Yasmin',
        'Ganz ohne Grammatik geht es aber auch nicht. Ich habe mir jeden Sonntag eine Regel vorgenommen und eigene Sätze dazu geschrieben.',
        'لكن لا يمكن بلا قواعد تماماً أيضاً. كنت أدرس كل يوم أحد قاعدة واحدة وأكتب عنها جملاً من عندي.',
      ),
      DialogueLine(
        'Bruno',
        'So diszipliniert bin ich leider nicht. Aber es gibt in unserer Straße eine spanische Tanzgruppe!',
        'أنا للأسف لست منضبطاً هكذا. لكن في شارعنا فرقة رقص إسبانية!',
      ),
      DialogueLine(
        'Yasmin',
        'Na also! Geh hin, auch wenn du nicht tanzen kannst. Dann musst du erst recht reden!',
        'إذن! اذهب إليها، ولو كنت لا تعرف الرقص. عندها ستضطرّ إلى الكلام أكثر!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Der Abendkurs war für Yasmin die größte Hilfe.',
        correct: false,
        explanation: '[[Wirklich geholfen hat mir der Chor]]: الدورة أفادتها أقلّ مما ظنّت.',
      ),
      ListeningQuestion.trueFalse(
        'Im Chor spricht man mit Yasmin ganz normal.',
        correct: true,
        explanation: '[[Da spricht niemand langsam mit mir]]: يتكلّمون بسرعتهم المعتادة.',
      ),
      ListeningQuestion.trueFalse(
        'In Brunos Kurs lernt man hauptsächlich Regeln.',
        correct: true,
        explanation:
            '[[In meinem Kurs reden wir nur über Grammatik]]: وهذا لا يرضيه.',
      ),
      ListeningQuestion.trueFalse(
        'Yasmin hat die Grammatik nie geübt.',
        correct: false,
        explanation: '[[Ich habe mir jeden Sonntag eine Regel vorgenommen]]: كانت تكتب جملاً عن كل قاعدة.',
      ),
      ListeningQuestion.trueFalse(
        'Bruno könnte in seiner Nähe Spanier kennenlernen.',
        correct: true,
        explanation: '[[es gibt in unserer Straße eine spanische Tanzgruppe]]: في الشارع نفسه الذي يسكن فيه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-49',
    levelCode: 'B1',
    kind: ListeningKind.announcement,
    plays: 2,
    titleGerman: 'Kurz vor der Landung',
    title: 'قبيل الهبوط',
    lines: [
      DialogueLine(
        'Flugkapitän',
        'Meine Damen und Herren, wir haben mit dem Landeanflug auf München begonnen. Bitte schnallen Sie sich an und klappen Sie die Tische hoch.',
        'سيداتي وسادتي، بدأنا الهبوط نحو ميونخ. اربطوا من فضلكم أحزمتكم وارفعوا الطاولات.',
      ),
      DialogueLine(
        'Flugkapitän',
        'Dank des starken Rückenwinds landen wir zwanzig Minuten früher als geplant.',
        'بفضل الريح القوية من الخلف سنهبط قبل الموعد بعشرين دقيقة.',
      ),
      DialogueLine(
        'Flugkapitän',
        'Es kann allerdings sein, dass unser Parkplatz noch besetzt ist. Bleiben Sie dann bitte sitzen, bis die Zeichen erloschen sind.',
        'لكن قد يكون مكان وقوفنا ما زال مشغولاً. ابقوا عندها جالسين من فضلكم حتى تنطفئ الإشارات.',
      ),
      DialogueLine(
        'Flugkapitän',
        'In München sind es minus drei Grad, und es schneit leicht. Hoffentlich haben Sie Ihre Winterjacke nicht im Koffer!',
        'في ميونخ ثلاث درجات تحت الصفر، والثلج يتساقط قليلاً. نرجو ألا تكون سترتكم الشتوية في الحقيبة!',
      ),
      DialogueLine(
        'Flugkapitän',
        'Passagiere, die weiter nach Oslo fliegen, werden direkt am Flugzeug von einem Bus abgeholt.',
        'المسافرون الذين يكملون إلى أوسلو تأخذهم حافلة مباشرة من عند الطائرة.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Das Flugzeug kommt mit Verspätung an.',
        correct: false,
        explanation: '[[zwanzig Minuten früher als geplant]]: الريح ساعدتهم.',
      ),
      ListeningQuestion(
        'Was könnte nach der Landung passieren?',
        options: [
          'Die Koffer fehlen.',
          'Man muss noch etwas warten.',
          'Der Flughafen schließt.',
        ],
        answer: 1,
        explanation: '[[dass unser Parkplatz noch besetzt ist]]: لأنهم يصلون قبل الموعد.',
      ),
      ListeningQuestion.trueFalse(
        'In München ist es sehr kalt.',
        correct: true,
        explanation: '[[minus drei Grad, und es schneit leicht]]: درجة الحرارة تحت الصفر.',
      ),
      ListeningQuestion(
        'Was gilt für die Reisenden nach Oslo?',
        options: [
          'Sie bleiben im Flugzeug.',
          'Sie fliegen erst morgen.',
          'Ein Bus wartet auf sie.',
        ],
        answer: 2,
        explanation: '[[werden direkt am Flugzeug von einem Bus abgeholt]]: حتى يلحقوا بالرحلة التالية.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-50',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Väter in Elternzeit',
    title: 'نقاش: الآباء في إجازة رعاية الطفل',
    lines: [
      DialogueLine(
        'Frau Voss',
        'Mein Name ist Anja Voss, ich leite eine Schreinerei mit elf Angestellten. Als mein bester Mann sieben Monate Elternzeit wollte, war ich zuerst schockiert.',
        'اسمي أنيا فوس، أدير ورشة نجارة فيها أحد عشر موظّفاً. عندما أراد أفضل رجل عندي سبعة أشهر إجازة رعاية طفل، صُدمت في البداية.',
      ),
      DialogueLine(
        'Herr Demir',
        'Und ich bin Can Demir, Krankenpfleger. Ich war nach der Geburt unserer Zwillinge ein ganzes Jahr daheim, und meine Frau ist arbeiten gegangen.',
        'وأنا جان ديمير، ممرّض. بقيت بعد ولادة توأمنا سنة كاملة في البيت، وذهبت زوجتي إلى العمل.',
      ),
      DialogueLine(
        'Frau Voss',
        'Für einen Kleinbetrieb ist das eine echte Belastung. Man findet kaum jemanden, der nur für ein paar Monate einspringt.',
        'هذا عبء حقيقي على شركة صغيرة. لا يكاد الإنسان يجد من يعوّض لبضعة أشهر فقط.',
      ),
      DialogueLine(
        'Herr Demir',
        'Bei Müttern hat man dieses Problem aber schon immer gehabt, und es gab jedes Mal eine Lösung.',
        'لكن هذه المشكلة كانت موجودة دائماً مع الأمهات، ووُجد لها حلّ في كل مرّة.',
      ),
      DialogueLine(
        'Frau Voss',
        'Das stimmt, da habe ich umgedacht. Mein Mitarbeiter kam übrigens viel motivierter zurück. So etwas vergisst man seinem Chef nicht.',
        'هذا صحيح، وقد غيّرت تفكيري في ذلك. وبالمناسبة عاد موظّفي أكثر حماسة بكثير. الإنسان لا ينسى لمديره شيئاً كهذا.',
      ),
      DialogueLine(
        'Herr Demir',
        'Ich habe erst zu Hause begriffen, wie anstrengend Hausarbeit ist. Seitdem teilen meine Frau und ich alles gerecht auf.',
        'لم أفهم كم عمل البيت متعب إلا عندما بقيت فيه. منذ ذلك الوقت نتقاسم أنا وزوجتي كل شيء بالعدل.',
      ),
      DialogueLine(
        'Frau Voss',
        'Finanziell ist es für viele Paare allerdings schwierig, weil der Staat nur einen Teil des Lohns ersetzt.',
        'لكن الأمر صعب مادياً على كثير من الأزواج، لأن الدولة لا تعوّض إلا جزءاً من الأجر.',
      ),
      DialogueLine(
        'Herr Demir',
        'Wir mussten auch sparen, das war hart. Trotzdem: Die ersten Schritte meiner Kinder hätte ich für kein Geld der Welt verpassen wollen.',
        'نحن أيضاً اضطررنا إلى التوفير، وكان ذلك قاسياً. مع ذلك: ما كنت لأفوّت خطوات أطفالي الأولى بمال الدنيا كلّه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Während der Elternzeit fehlt Geld.“',
        options: ['Frau Voss', 'Herr Demir', 'Beide'],
        answer: 2,
        explanation: '[[Wir mussten auch sparen]]: هي تقول إن الدولة لا تعوّض كل الأجر، وهو عاش ذلك.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Es ist schwer, einen Ersatz auf Zeit zu finden.“',
        options: ['Frau Voss', 'Herr Demir', 'Beide'],
        answer: 0,
        explanation: '[[Man findet kaum jemanden, der nur für ein paar Monate einspringt]]: السيدة فوس تتكلّم كصاحبة ورشة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Ich habe die Arbeit im Haushalt unterschätzt.“',
        options: ['Frau Voss', 'Herr Demir', 'Beide'],
        answer: 1,
        explanation: '[[Ich habe erst zu Hause begriffen, wie anstrengend Hausarbeit ist]]: السيد ديمير بقي سنة في البيت.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Wer Elternzeit bekommt, arbeitet danach lieber für die Firma.“',
        options: ['Frau Voss', 'Herr Demir', 'Beide'],
        answer: 0,
        explanation: '[[kam übrigens viel motivierter zurück]]: السيدة فوس تتكلّم عن موظّفها.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Frauen haben schon immer Pausen wegen der Kinder gemacht.“',
        options: ['Frau Voss', 'Herr Demir', 'Beide'],
        answer: 1,
        explanation: '[[Bei Müttern hat man dieses Problem aber schon immer gehabt]]: بهذا يجيب السيد ديمير على اعتراضها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-51',
    levelCode: 'B1',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Quiz am Vormittag',
    title: 'مسابقة الصباح',
    lines: [
      DialogueLine(
        'Radio Fünfeck',
        'Zehn Uhr zwölf, und es ist wieder Zeit für unser Quiz! Zu gewinnen gibt es heute ein Wochenende für zwei Personen im Schwarzwald.',
        'العاشرة واثنتا عشرة دقيقة، وحان من جديد وقت مسابقتنا! الجائزة اليوم عطلة نهاية أسبوع لشخصين في الغابة السوداء.',
      ),
      DialogueLine(
        'Radio Fünfeck',
        'Gesucht wird ein Tier. Es schläft bis zu zwanzig Stunden am Tag, frisst nur Blätter und trinkt fast nie.',
        'نبحث عن حيوان. ينام حتى عشرين ساعة في اليوم، ولا يأكل إلا الأوراق، ولا يكاد يشرب أبداً.',
      ),
      DialogueLine(
        'Radio Fünfeck',
        'Kleiner Tipp: Viele nennen es einen Bären, obwohl es gar keiner ist.',
        'مساعدة صغيرة: يسمّيه كثيرون دبّاً، مع أنه ليس دبّاً أبداً.',
      ),
      DialogueLine(
        'Radio Fünfeck',
        'Rufen Sie nicht an, die Leitungen sind defekt! Schicken Sie uns Ihre Antwort bitte bis elf Uhr per Mail.',
        'لا تتّصلوا، فالخطوط معطّلة! أرسلوا إلينا جوابكم من فضلكم بالبريد الإلكتروني حتى الحادية عشرة.',
      ),
      DialogueLine(
        'Radio Fünfeck',
        'Unter allen richtigen Antworten ziehen wir den Gewinner. Mitarbeiter des Senders und deren Familien dürfen leider nicht mitspielen.',
        'نختار الفائز بالقرعة من بين كل الأجوبة الصحيحة. لا يُسمح للأسف لموظّفي الإذاعة وعائلاتهم بالمشاركة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist der Preis?',
        options: ['Ein Besuch im Zoo.', 'Ein Stofftier.', 'Eine kurze Reise.'],
        answer: 2,
        explanation: '[[ein Wochenende für zwei Personen im Schwarzwald]]: رحلة من يومين لشخصين.',
      ),
      ListeningQuestion.trueFalse(
        'Das gesuchte Tier ist kein Bär.',
        correct: true,
        explanation:
            '[[obwohl es gar keiner ist]]: الاسم الذي يستعمله الناس غير دقيق.',
      ),
      ListeningQuestion(
        'Wie nimmt man teil?',
        options: [
          'Man ruft den Sender an.',
          'Man schreibt eine Mail.',
          'Man geht zum Sender.',
        ],
        answer: 1,
        explanation: '[[Schicken Sie uns Ihre Antwort bitte bis elf Uhr per Mail]]: خطوط الهاتف لا تعمل.',
      ),
      ListeningQuestion.trueFalse(
        'Jeder darf bei dem Spiel mitmachen.',
        correct: false,
        explanation: '[[dürfen leider nicht mitspielen]]: موظّفو الإذاعة وعائلاتهم خارج المسابقة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-52',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Vortrag: Strom sparen im Haushalt',
    title: 'محاضرة: توفير الكهرباء في البيت',
    lines: [
      DialogueLine(
        'Energieberater',
        'Guten Abend! Ich bin Energieberater und heiße Matthias Kern. Ich besuche jedes Jahr rund dreihundert Haushalte, und überall finde ich dieselben Fehler.',
        'مساء الخير! أنا مستشار طاقة واسمي ماتياس كيرن. أزور كل سنة نحو ثلاثمئة بيت، وأجد في كل مكان الأخطاء نفسها.',
      ),
      DialogueLine(
        'Energieberater',
        'Der größte Stromfresser ist oft der alte Kühlschrank im Keller, in dem nur drei Flaschen Limonade stehen. Ziehen Sie den Stecker!',
        'أكبر مستهلك للكهرباء هو غالباً الثلاجة القديمة في القبو، وليس فيها إلا ثلاث زجاجات عصير ليمون. انزعوا القابس!',
      ),
      DialogueLine(
        'Energieberater',
        'Viele Geräte brauchen auch dann Energie, wenn sie scheinbar aus sind. Eine Steckerleiste mit Schalter kostet acht Euro und spart im Jahr achtzig.',
        'تحتاج أجهزة كثيرة إلى طاقة حتى عندما تبدو مطفأة. وصلة كهرباء فيها زرّ إطفاء تكلّف ثمانية يورو وتوفّر ثمانين في السنة.',
      ),
      DialogueLine(
        'Energieberater',
        'Waschen Sie bei dreißig Grad statt bei sechzig. Die Wäsche wird mit modernen Waschmitteln genauso sauber.',
        'اغسلوا بثلاثين درجة بدل ستين. الغسيل ينظف بالقدر نفسه مع مساحيق الغسل الحديثة.',
      ),
      DialogueLine(
        'Energieberater',
        'Beim Kochen hilft ein einfacher Trick: Deckel drauf! Ohne Deckel verbrauchen Sie dreimal so viel.',
        'وفي الطبخ تفيد حيلة بسيطة: ضعوا الغطاء! بلا غطاء تستهلكون ثلاثة أضعاف.',
      ),
      DialogueLine(
        'Energieberater',
        'Eine neue Waschmaschine zu kaufen, lohnt sich dagegen meistens nicht, solange die alte noch läuft. Rechnen Sie das genau aus!',
        'أمّا شراء غسّالة جديدة فلا يستحقّ غالباً ما دامت القديمة تعمل. احسبوا ذلك بدقّة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was findet Herr Kern in vielen Kellern?',
        options: [
          'Einen Kühlschrank, den man kaum braucht.',
          'Eine kaputte Heizung.',
          'Zu viele Lampen.',
        ],
        answer: 0,
        explanation: '[[in dem nur drei Flaschen Limonade stehen]]: ثلاجة تكاد تكون فارغة وتستهلك كهرباء كثيرة.',
      ),
      ListeningQuestion(
        'Wozu dient die Steckerleiste?',
        options: [
          'Um mehr Geräte anzuschließen.',
          'Um Unfälle zu vermeiden.',
          'Um Geräte ganz auszuschalten.',
        ],
        answer: 2,
        explanation: '[[wenn sie scheinbar aus sind]]: تبدو مطفأة لكنها تستهلك، والزرّ يقطع الكهرباء عنها.',
      ),
      ListeningQuestion(
        'Was empfiehlt er beim Waschen?',
        options: [
          'Seltener zu waschen.',
          'Eine niedrige Temperatur.',
          'Mehr Waschmittel.',
        ],
        answer: 1,
        explanation: '[[Waschen Sie bei dreißig Grad statt bei sechzig]]: الغسيل يبقى نظيفاً.',
      ),
      ListeningQuestion(
        'Was sagt er über das Kochen?',
        options: [
          'Mit Deckel spart man viel Energie.',
          'Man sollte seltener warm essen.',
          'Gas ist billiger als Strom.',
        ],
        answer: 0,
        explanation: '[[Ohne Deckel verbrauchen Sie dreimal so viel]]: إذن الغطاء يوفّر كثيراً.',
      ),
      ListeningQuestion(
        'Wann soll man eine neue Waschmaschine kaufen?',
        options: [
          'Alle fünf Jahre.',
          'Sofort.',
          'Erst wenn die alte kaputt ist.',
        ],
        answer: 2,
        explanation: '[[solange die alte noch läuft]]: ما دامت القديمة تعمل فالشراء لا يستحقّ.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-53',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Oma und das Tablet',
    title: 'الجدّة والجهاز اللوحي',
    lines: [
      DialogueLine(
        'Emil',
        'Hatice, du wirkst so fröhlich. Was ist passiert?',
        'خديجة، تبدين فرحة جداً. ماذا حدث؟',
      ),
      DialogueLine(
        'Hatice',
        'Meine Oma hat mir gerade ihre erste Videonachricht geschickt! Sie ist einundachtzig und lebt in Izmir.',
        'أرسلت إليّ جدّتي الآن أوّل رسالة فيديو في حياتها! عمرها إحدى وثمانون سنة وتعيش في إزمير.',
      ),
      DialogueLine(
        'Emil',
        'Respekt! Hat sie sich das selbst beigebracht?',
        'كل الاحترام! هل تعلّمت ذلك وحدها؟',
      ),
      DialogueLine(
        'Hatice',
        'Nein, das war mein kleiner Cousin. Ich hatte es letzten Sommer versucht, aber ich war viel zu ungeduldig, und am Ende haben wir beide geschimpft.',
        'لا، كان ذلك ابن عمّي الصغير. كنت قد حاولت في الصيف الماضي، لكني كنت قليلة الصبر جداً، وفي النهاية غضبنا نحن الاثنتين.',
      ),
      DialogueLine(
        'Emil',
        'Das kenne ich von meinem Vater. Und wie hat dein Cousin das geschafft?',
        'أعرف ذلك من أبي. وكيف نجح ابن عمّك؟',
      ),
      DialogueLine(
        'Hatice',
        'Er hat ihr jeden Tag nur eine einzige Sache gezeigt und alles auf bunte Zettel gemalt. Die hängen jetzt an ihrem Küchenschrank.',
        'كان يريها كل يوم شيئاً واحداً فقط، ورسم كل شيء على أوراق ملوّنة. وهي معلّقة الآن على خزانة مطبخها.',
      ),
      DialogueLine(
        'Emil',
        'Was für ein kluger Junge! Dann könnt ihr euch jetzt öfter sehen.',
        'يا له من ولد ذكي! إذن تستطيعان الآن أن تريا بعضكما أكثر.',
      ),
      DialogueLine(
        'Hatice',
        'Ja, jeden Sonntag. Früher haben wir nur telefoniert, und sie hat mich ständig gefragt, ob ich dünner geworden bin. Jetzt sieht sie es selbst!',
        'نعم، كل يوم أحد. كنّا سابقاً نتكلّم بالهاتف فقط، وكانت تسألني دائماً هل نحفت. الآن ترى ذلك بنفسها!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Hatice hat ihrer Oma das Tablet erfolgreich erklärt.',
        correct: false,
        explanation: '[[ich war viel zu ungeduldig]]: من نجح هو ابن عمّها.',
      ),
      ListeningQuestion.trueFalse(
        'Emil hat mit seinem Vater etwas Ähnliches erlebt.',
        correct: true,
        explanation: '[[Das kenne ich von meinem Vater]]: [[Das kenne ich]] هنا: عشت الشيء نفسه.',
      ),
      ListeningQuestion.trueFalse(
        'Der Cousin hat der Oma alles an einem Tag gezeigt.',
        correct: false,
        explanation: '[[jeden Tag nur eine einzige Sache]]: شيئاً بعد شيء.',
      ),
      ListeningQuestion.trueFalse(
        'Die Oma hat Bilder als Hilfe in der Küche.',
        correct: true,
        explanation:
            '[[alles auf bunte Zettel gemalt]]: والأوراق على خزانة المطبخ.',
      ),
      ListeningQuestion.trueFalse(
        'Früher haben Hatice und ihre Oma nie miteinander gesprochen.',
        correct: false,
        explanation: '[[Früher haben wir nur telefoniert]]: كانتا تتكلّمان، لكن بلا صورة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-54',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Der Paketbote war da',
    title: 'جاء ساعي الطرود',
    lines: [
      DialogueLine(
        'Nachbar',
        'Hi Leila, hier ist Ole von gegenüber. Der Paketbote hat heute Mittag bei mir geklingelt, weil bei dir keiner aufgemacht hat.',
        'أهلاً ليلى، أنا أوله من الشقّة المقابلة. دقّ ساعي الطرود جرسي ظهر اليوم، لأن أحداً لم يفتح عندك.',
      ),
      DialogueLine(
        'Nachbar',
        'Bei mir stehen jetzt zwei Pakete für dich, und eins davon ist riesig. Hast du dir einen Elefanten bestellt?',
        'عندي الآن طردان لك، وأحدهما ضخم. هل طلبت فيلاً؟',
      ),
      DialogueLine(
        'Nachbar',
        'Ich bin bis sieben zu Hause, danach gehe ich zum Training. Allein kannst du das große sowieso nicht tragen.',
        'أنا في البيت حتى السابعة، ثم أذهب إلى التدريب. لا تستطيعين على كل حال أن تحملي الكبير وحدك.',
      ),
      DialogueLine(
        'Nachbar',
        'Melde dich also vorher, dann bringe ich dir beide schnell rüber.',
        'لذلك اتصلي بي قبلها، فأحملهما إليك بسرعة.',
      ),
      DialogueLine(
        'Nachbar',
        'Ach ja, für das kleinere musste ich zwölf Euro Zoll zahlen. Gib mir das Geld einfach irgendwann zurück!',
        'آه نعم، اضطررت أن أدفع للأصغر اثني عشر يورو رسوم جمارك. أعيدي إليّ المال ببساطة في أي وقت!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum hat Ole die Pakete?',
        options: [
          'Er hat sie bestellt.',
          'Leila war nicht zu Hause.',
          'Er arbeitet bei der Post.',
        ],
        answer: 1,
        explanation: '[[weil bei dir keiner aufgemacht hat]]: لذلك دقّ الساعي جرس الجار.',
      ),
      ListeningQuestion.trueFalse(
        'Ole ist den ganzen Abend zu Hause.',
        correct: false,
        explanation:
            '[[danach gehe ich zum Training]]: هو في البيت حتى السابعة فقط.',
      ),
      ListeningQuestion.trueFalse(
        'Ole will Leila beim Tragen helfen.',
        correct: true,
        explanation: '[[dann bringe ich dir beide schnell rüber]]: [[rüber]] تعني إلى الجهة الأخرى، أي إلى شقّتها.',
      ),
      ListeningQuestion(
        'Was hat Ole bezahlt?',
        options: [
          'Eine Gebühr für ein Paket.',
          'Das große Paket.',
          'Ein Trinkgeld.',
        ],
        answer: 0,
        explanation: '[[für das kleinere musste ich zwölf Euro Zoll zahlen]]: [[Zoll]] هي رسوم الجمارك.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-55',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Geschenke zu Weihnachten',
    title: 'نقاش: الهدايا في عيد الميلاد',
    lines: [
      DialogueLine(
        'Frau Engelke',
        'Ich heiße Sonja Engelke, wir sind zu Hause sieben Personen. Letztes Jahr haben wir beschlossen: Zu Weihnachten gibt es keine Geschenke mehr!',
        'اسمي زونيا إنغلكه، ونحن في البيت سبعة أشخاص. قرّرنا في السنة الماضية: لا هدايا بعد الآن في عيد الميلاد!',
      ),
      DialogueLine(
        'Herr Jansen',
        'Das könnte ich nie. Lars Jansen, freut mich. Ich fange schon im August an, kleine Dinge für meine Familie zu sammeln.',
        'لا أستطيع ذلك أبداً. أنا لارس يانسن، تشرّفت. أبدأ في أغسطس بجمع أشياء صغيرة لعائلتي.',
      ),
      DialogueLine(
        'Frau Engelke',
        'Früher bin ich im Dezember nur durch volle Geschäfte gerannt. Jetzt backen wir in dieser Zeit und singen zusammen.',
        'كنت سابقاً أركض في ديسمبر بين المتاجر المزدحمة فقط. الآن نخبز في هذا الوقت ونغنّي معاً.',
      ),
      DialogueLine(
        'Herr Jansen',
        'Den Stress kurz vor dem Fest finde ich auch furchtbar. Deshalb plane ich ja so früh.',
        'أنا أيضاً أجد التوتّر قبل العيد بقليل فظيعاً. لذلك أخطّط مبكراً هكذا.',
      ),
      DialogueLine(
        'Frau Engelke',
        'Und mal ehrlich: Wie viele Kerzen und Socken liegen bei Ihnen unbenutzt im Schrank?',
        'وبصراحة: كم من الشموع والجوارب عندك في الخزانة بلا استعمال؟',
      ),
      DialogueLine(
        'Herr Jansen',
        'Gut, einige! Aber es geht nicht um den Gegenstand. Mein Neffe hat mir letztes Mal ein selbst gemaltes Bild geschenkt, das hängt jetzt in meinem Büro.',
        'حسناً، بعضها! لكن الأمر لا يتعلّق بالشيء نفسه. أهداني ابن أخي في المرّة الماضية صورة رسمها بنفسه، وهي معلّقة الآن في مكتبي.',
      ),
      DialogueLine(
        'Frau Engelke',
        'So etwas Selbstgemachtes ist natürlich etwas anderes. Und Kinder unter zehn bekommen bei uns weiterhin eine Kleinigkeit.',
        'شيء مصنوع باليد هكذا أمر آخر طبعاً. والأطفال دون العاشرة ما زالوا يحصلون عندنا على شيء صغير.',
      ),
      DialogueLine(
        'Herr Jansen',
        'Sehen Sie! Ganz ohne geht es eben doch nicht. Wenn Kinder ein Paket aufmachen, dieses Gesicht möchte ich nicht verpassen.',
        'أرأيت! لا يمكن بلا هدايا تماماً. وجه الأطفال عندما يفتحون علبة لا أريد أن يفوتني.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Kurz vor Weihnachten haben viele zu viel Stress.“',
        options: ['Frau Engelke', 'Herr Jansen', 'Beide'],
        answer: 2,
        explanation: '[[Den Stress kurz vor dem Fest finde ich auch furchtbar]]: كلاهما يريد أن يتجنّبه، كل واحد بطريقته.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Viele Geschenke benutzt man nie.“',
        options: ['Frau Engelke', 'Herr Jansen', 'Beide'],
        answer: 2,
        explanation: '[[liegen bei Ihnen unbenutzt im Schrank]]: هذا سؤالها، وهو يعترف: [[Gut, einige!]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Gemeinsame Zeit ist besser als Einkaufen.“',
        options: ['Frau Engelke', 'Herr Jansen', 'Beide'],
        answer: 0,
        explanation: '[[Jetzt backen wir in dieser Zeit und singen zusammen]]: السيدة إنغلكه لم تعد تركض في المتاجر.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Ich kaufe schon im Sommer ein.“',
        options: ['Frau Engelke', 'Herr Jansen', 'Beide'],
        answer: 1,
        explanation: '[[Ich fange schon im August an]]: السيد يانسن يجمع الهدايا مبكراً.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Ein Geschenk zeigt, dass man an jemanden denkt, der Preis ist egal.“',
        options: ['Frau Engelke', 'Herr Jansen', 'Beide'],
        answer: 1,
        explanation:
            '[[es geht nicht um den Gegenstand]]: مثاله صورة رسمها ابن أخيه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-56',
    levelCode: 'B1',
    kind: ListeningKind.announcement,
    plays: 2,
    titleGerman: 'Käse und Erdbeeren im Angebot',
    title: 'عرض على الجبن والفراولة',
    lines: [
      DialogueLine(
        'Supermarkt',
        'Liebe Kundinnen und Kunden, schön, dass Sie heute bei uns einkaufen! Wir haben etwas Besonderes für Sie.',
        'زبائننا الكرام، جميل أنكم تتسوّقون عندنا اليوم! لدينا شيء خاص لكم.',
      ),
      DialogueLine(
        'Supermarkt',
        'An unserer Käsetheke dürfen Sie bis achtzehn Uhr fünf Sorten aus der Region probieren, und zwar völlig unverbindlich.',
        'عند قسم الأجبان يمكنكم حتى السادسة مساءً أن تذوقوا خمسة أنواع من المنطقة، بلا أي التزام بالشراء.',
      ),
      DialogueLine(
        'Supermarkt',
        'Beim Obst kosten Erdbeeren heute nur neunundneunzig Cent, solange der Vorrat reicht. Pro Person geben wir höchstens vier Schalen ab.',
        'وفي قسم الفواكه لا تكلّف الفراولة اليوم إلا تسعة وتسعين سنتاً حتى تنفد الكمّية. ونبيع لكل شخص أربع علب على الأكثر.',
      ),
      DialogueLine(
        'Supermarkt',
        'Und ein Hinweis zum Pfand: Der Automat am Eingang ist leider defekt. Bringen Sie Ihre leeren Flaschen bitte direkt zur Kasse zwei.',
        'وملاحظة عن الزجاجات المستردّة: الجهاز عند المدخل معطّل للأسف. خذوا زجاجاتكم الفارغة من فضلكم مباشرة إلى الصندوق الثاني.',
      ),
      DialogueLine(
        'Supermarkt',
        'Wir wünschen Ihnen noch einen angenehmen Einkauf!',
        'نتمنّى لكم تسوّقاً ممتعاً!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Wer den Käse probiert, muss ihn auch kaufen.',
        correct: false,
        explanation: '[[und zwar völlig unverbindlich]]: [[unverbindlich]] يعني بلا التزام.',
      ),
      ListeningQuestion(
        'Was gilt für die Erdbeeren?',
        options: [
          'Sie kosten morgen weniger.',
          'Sie kommen aus dem Ausland.',
          'Man bekommt nicht mehr als vier Schalen.',
        ],
        answer: 2,
        explanation: '[[Pro Person geben wir höchstens vier Schalen ab]]: [[höchstens]] يعني على الأكثر.',
      ),
      ListeningQuestion(
        'Wohin bringt man die leeren Flaschen?',
        options: ['Zu einer Kasse.', 'Zum Automaten.', 'Zur Käsetheke.'],
        answer: 0,
        explanation: '[[direkt zur Kasse zwei]]: لأن الجهاز لا يعمل.',
      ),
      ListeningQuestion.trueFalse(
        'Der Pfandautomat funktioniert heute nicht.',
        correct: true,
        explanation: '[[Der Automat am Eingang ist leider defekt]]: [[defekt]] يعني معطّل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-57',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Vortrag: Was der Körper sagt',
    title: 'محاضرة: ماذا يقول الجسم',
    lines: [
      DialogueLine(
        'Trainerin Roth',
        'Guten Morgen! Bevor ich ein einziges Wort gesagt habe, haben Sie sich schon eine Meinung über mich gebildet. Das dauert nämlich weniger als eine Sekunde.',
        'صباح الخير! قبل أن أقول كلمة واحدة كنتم قد كوّنتم رأياً عنّي. فهذا يستغرق أقلّ من ثانية.',
      ),
      DialogueLine(
        'Trainerin Roth',
        'Ich bin Tamara Roth und trainiere mit Menschen, die viel vor Publikum sprechen. Die meisten achten nur auf ihren Text und vergessen ihre Hände.',
        'أنا تمارا روت، وأدرّب ناساً يتكلّمون كثيراً أمام الجمهور. أغلبهم ينتبهون إلى نصّهم فقط وينسون أيديهم.',
      ),
      DialogueLine(
        'Trainerin Roth',
        'Verstecken Sie die Hände nie in den Taschen. Wer sie offen zeigt, wirkt ehrlicher.',
        'لا تخبّئوا أيديكم أبداً في الجيوب. من يُظهرها مفتوحة يبدو أكثر صدقاً.',
      ),
      DialogueLine(
        'Trainerin Roth',
        'Schauen Sie einer Person drei Sekunden in die Augen und dann der nächsten. Starren Sie aber niemanden an, das macht nervös.',
        'انظروا في عيني شخص ثلاث ثوانٍ ثم إلى التالي. لكن لا تحدّقوا في أحد، فهذا يوتّر الناس.',
      ),
      DialogueLine(
        'Trainerin Roth',
        'Vorsicht im Ausland: Der Daumen nach oben ist bei uns freundlich, in manchen Ländern jedoch eine Beleidigung.',
        'انتبهوا في الخارج: الإبهام المرفوع عندنا إشارة ودّية، لكنه في بعض البلدان إهانة.',
      ),
      DialogueLine(
        'Trainerin Roth',
        'So, und jetzt stehen bitte alle auf! Wir üben das gleich zu zweit, denn vom Zuhören allein lernt man es nicht.',
        'والآن قفوا جميعاً من فضلكم! سنتدرّب على ذلك فوراً اثنين اثنين، فالاستماع وحده لا يكفي للتعلّم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt Frau Roth über den ersten Eindruck?',
        options: [
          'Er entsteht sehr schnell.',
          'Er ist meistens falsch.',
          'Er hängt von den Worten ab.',
        ],
        answer: 0,
        explanation: '[[Das dauert nämlich weniger als eine Sekunde]]: قبل أن تُقال أي كلمة.',
      ),
      ListeningQuestion(
        'Welchen Fehler machen viele Redner?',
        options: [
          'Sie sprechen zu leise.',
          'Sie denken nicht an ihre Hände.',
          'Sie lesen alles ab.',
        ],
        answer: 1,
        explanation: '[[achten nur auf ihren Text und vergessen ihre Hände]]: والأيدي تقول الكثير.',
      ),
      ListeningQuestion(
        'Wie soll man das Publikum ansehen?',
        options: [
          'Gar nicht, das macht nervös.',
          'Immer dieselbe Person.',
          'Jede Person nur kurz.',
        ],
        answer: 2,
        explanation: '[[Schauen Sie einer Person drei Sekunden in die Augen und dann der nächsten]]: [[anstarren]] يعني التحديق، وهو يزعج الناس.',
      ),
      ListeningQuestion(
        'Was erklärt sie über den Daumen?',
        options: [
          'Er bedeutet überall dasselbe.',
          'Er kann im Ausland unhöflich sein.',
          'Er ist in Deutschland verboten.',
        ],
        answer: 1,
        explanation: '[[in manchen Ländern jedoch eine Beleidigung]]: [[Beleidigung]] يعني إهانة.',
      ),
      ListeningQuestion(
        'Was passiert als Nächstes?',
        options: ['Eine Übung mit Partner.', 'Eine Pause.', 'Ein Film.'],
        answer: 0,
        explanation:
            '[[Wir üben das gleich zu zweit]]: [[zu zweit]] يعني اثنين اثنين.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-58',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der neue Chef',
    title: 'المدير الجديد',
    lines: [
      DialogueLine(
        'Gesine',
        'Rachid, wie läuft es eigentlich mit eurem neuen Chef? Man hört ja so einiges.',
        'رشيد، كيف تسير الأمور مع مديركم الجديد؟ نسمع أشياء كثيرة.',
      ),
      DialogueLine(
        'Rachid',
        'Glaub nicht alles! Er redet wenig, und deshalb halten ihn viele für arrogant. In Wahrheit ist er nur schüchtern.',
        'لا تصدّقي كل شيء! هو قليل الكلام، ولذلك يظنّه كثيرون متكبّراً. في الحقيقة هو خجول فقط.',
      ),
      DialogueLine(
        'Gesine',
        'Aha. Und stimmt es, dass er die langen Besprechungen abgeschafft hat?',
        'آها. وهل صحيح أنه ألغى الاجتماعات الطويلة؟',
      ),
      DialogueLine(
        'Rachid',
        'Ja, zum Glück! Wir treffen uns nur noch zehn Minuten am Morgen, und zwar im Stehen. Da fasst sich jeder kurz.',
        'نعم، لحسن الحظ! نلتقي الآن عشر دقائق فقط في الصباح، ونحن واقفون. فيختصر كل واحد كلامه.',
      ),
      DialogueLine(
        'Gesine',
        'Das würde ich meiner Abteilung auch gern vorschlagen. Gibt es denn gar nichts, was dich stört?',
        'أودّ أن أقترح ذلك على قسمي أيضاً. ألا يوجد إذن شيء يزعجك؟',
      ),
      DialogueLine(
        'Rachid',
        'Doch. Er schreibt manchmal um elf Uhr nachts noch Mails. Er erwartet zwar keine Antwort, aber ich denke dann trotzdem darüber nach.',
        'بلى. يكتب أحياناً رسائل إلكترونية في الحادية عشرة ليلاً. لا ينتظر جواباً، لكني أفكّر فيها مع ذلك.',
      ),
      DialogueLine(
        'Gesine',
        'Dann sag es ihm doch! Wenn er so nett ist, wird er dich verstehen.',
        'إذن قل له ذلك! إذا كان لطيفاً هكذا فسيفهمك.',
      ),
      DialogueLine(
        'Rachid',
        'Du hast recht. Morgen gehen wir ohnehin zusammen Mittag essen, da spreche ich es an.',
        'أنت على حق. سنتغدّى غداً معاً على كل حال، وعندها أفتح الموضوع.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Rachid hält seinen Chef für arrogant.',
        correct: false,
        explanation: '[[In Wahrheit ist er nur schüchtern]]: آخرون يظنّونه متكبّراً، وليس رشيد.',
      ),
      ListeningQuestion.trueFalse(
        'Die Besprechungen sind kürzer als früher.',
        correct: true,
        explanation: '[[nur noch zehn Minuten am Morgen]]: [[nur noch]] تعني أن المدّة كانت أطول قبل ذلك.',
      ),
      ListeningQuestion.trueFalse(
        'Gesine findet die neue Regel gut.',
        correct: true,
        explanation: '[[Das würde ich meiner Abteilung auch gern vorschlagen]]: تريد القاعدة نفسها عندها.',
      ),
      ListeningQuestion.trueFalse(
        'Rachid muss nachts auf Mails antworten.',
        correct: false,
        explanation:
            '[[Er erwartet zwar keine Antwort]]: لكن الرسائل تشغل تفكيره.',
      ),
      ListeningQuestion.trueFalse(
        'Rachid will das Problem ansprechen.',
        correct: true,
        explanation: '[[da spreche ich es an]]: غداً أثناء الغداء.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-59',
    levelCode: 'B1',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Das Hallenbad bleibt',
    title: 'المسبح المغلق يبقى',
    lines: [
      DialogueLine(
        'Stadtradio',
        'Gute Nachrichten für alle Schwimmer: Das alte Hallenbad in der Nordstadt wird nun doch nicht abgerissen.',
        'أخبار جيدة لكل السبّاحين: المسبح المغلق القديم في شمال المدينة لن يُهدم رغم كل شيء.',
      ),
      DialogueLine(
        'Stadtradio',
        'Das hat der Stadtrat gestern Abend nach fünfstündiger Diskussion entschieden.',
        'هذا ما قرّره مجلس المدينة مساء أمس بعد نقاش استمرّ خمس ساعات.',
      ),
      DialogueLine(
        'Stadtradio',
        'Über neuntausend Bürger hatten dafür unterschrieben, darunter viele Schulen, die sonst keinen Schwimmunterricht mehr anbieten könnten.',
        'كان أكثر من تسعة آلاف مواطن قد وقّعوا من أجل ذلك، وبينهم مدارس كثيرة لن تستطيع بلا المسبح أن تقدّم دروس السباحة.',
      ),
      DialogueLine(
        'Stadtradio',
        'Die Renovierung beginnt im Herbst und kostet sechs Millionen Euro. Während der Bauarbeiten bleibt das Bad anderthalb Jahre geschlossen.',
        'تبدأ أعمال التجديد في الخريف وتكلّف ستة ملايين يورو. وأثناء الأعمال يبقى المسبح مغلقاً سنة ونصفاً.',
      ),
      DialogueLine(
        'Stadtradio',
        'Allerdings steigt danach der Eintrittspreis um einen Euro. Darüber sprechen wir gleich mit der Bürgermeisterin.',
        'لكن سعر الدخول سيرتفع بعدها يورو واحداً. عن ذلك نتحدّث بعد قليل مع رئيسة البلدية.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Das Bad wird abgerissen.',
        correct: false,
        explanation: '[[wird nun doch nicht abgerissen]]: [[doch nicht]] تعني أن القرار الأول تغيّر.',
      ),
      ListeningQuestion(
        'Wer hat sich für das Bad eingesetzt?',
        options: [
          'Nur die Schwimmvereine.',
          'Die Baufirma.',
          'Tausende Bürger und Schulen.',
        ],
        answer: 2,
        explanation: '[[Über neuntausend Bürger hatten dafür unterschrieben]]: وبينهم مدارس كثيرة.',
      ),
      ListeningQuestion.trueFalse(
        'Man kann während der Renovierung weiter schwimmen.',
        correct: false,
        explanation: '[[bleibt das Bad anderthalb Jahre geschlossen]]: [[anderthalb]] يعني واحد ونصف.',
      ),
      ListeningQuestion(
        'Was ändert sich nach der Renovierung?',
        options: ['Die Öffnungszeiten.', 'Der Preis.', 'Der Name des Bades.'],
        answer: 1,
        explanation: '[[steigt danach der Eintrittspreis um einen Euro]]: [[steigen]] يعني أن يرتفع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-60',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Touristen im kleinen Ort',
    title: 'نقاش: السيّاح في بلدة صغيرة',
    lines: [
      DialogueLine(
        'Frau Gruber',
        'Servus, ich bin die Resi Gruber. Ich vermiete vier Zimmer auf unserem Hof, und ohne Gäste hätten wir ihn längst verkaufen müssen.',
        'مرحباً، أنا ريزي غروبر. أؤجّر أربع غرف في مزرعتنا، ولولا الضيوف لاضطررنا إلى بيعها منذ زمن.',
      ),
      DialogueLine(
        'Herr Amrani',
        'Nabil Amrani, ich bin Lehrer hier im Ort. Im August kommen auf einen Einwohner zehn Touristen. Das ist einfach zu viel.',
        'أنا نبيل العمراني، معلّم هنا في البلدة. في أغسطس يكون مقابل كل ساكن عشرة سيّاح. هذا ببساطة كثير جداً.',
      ),
      DialogueLine(
        'Frau Gruber',
        'An manchen Tagen finde ich selbst keinen Parkplatz mehr, das gebe ich zu. Aber die Leute bringen Arbeit für unsere Jugend.',
        'في بعض الأيام لا أجد أنا نفسي موقفاً لسيارتي، أعترف بذلك. لكن الناس يجلبون عملاً لشبابنا.',
      ),
      DialogueLine(
        'Herr Amrani',
        'Arbeit, ja, aber meist nur für drei Monate. Und junge Familien finden keine Wohnung, weil alles an Urlauber vermietet wird.',
        'عمل، نعم، لكن غالباً لثلاثة أشهر فقط. والعائلات الشابّة لا تجد شقّة، لأن كل شيء يُؤجَّر للمصطافين.',
      ),
      DialogueLine(
        'Frau Gruber',
        'Das sind aber die Firmen aus der Stadt, die ganze Häuser kaufen. Wir Bauern haben immer hier gelebt.',
        'لكن هذه شركات المدينة التي تشتري بيوتاً كاملة. أمّا نحن المزارعين فعشنا هنا دائماً.',
      ),
      DialogueLine(
        'Herr Amrani',
        'Einverstanden, Ihr Hof ist nicht das Problem. Ich bin für eine Grenze: Wer eine Wohnung kauft, muss auch darin wohnen.',
        'موافق، مزرعتك ليست المشكلة. أنا مع وضع حدّ: من يشتري شقّة فعليه أن يسكن فيها أيضاً.',
      ),
      DialogueLine(
        'Frau Gruber',
        'Und ich würde mir wünschen, dass die Gäste auch im November kommen. Dann verteilt es sich besser.',
        'وأنا أتمنّى أن يأتي الضيوف في نوفمبر أيضاً. عندها يتوزّع العدد أفضل.',
      ),
      DialogueLine(
        'Herr Amrani',
        'Vor allem sollten sie mit dem Zug anreisen. Meine Schüler atmen im Sommer mehr Abgase ein als Bergluft!',
        'قبل كل شيء ينبغي أن يأتوا بالقطار. تلاميذي يتنفّسون في الصيف عوادم أكثر من هواء الجبل!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Im Sommer ist es im Ort zu voll.“',
        options: ['Frau Gruber', 'Herr Amrani', 'Beide'],
        answer: 2,
        explanation: '[[finde ich selbst keinen Parkplatz mehr]]: هي تعترف بذلك، وهو يشتكي من العدد.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Der Tourismus schafft Arbeitsplätze für junge Leute.“',
        options: ['Frau Gruber', 'Herr Amrani', 'Beide'],
        answer: 0,
        explanation: '[[die Leute bringen Arbeit für unsere Jugend]]: السيد العمراني يعترض: لثلاثة أشهر فقط.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Wohnungen sollten für Menschen da sein, die hier leben.“',
        options: ['Frau Gruber', 'Herr Amrani', 'Beide'],
        answer: 1,
        explanation: '[[Wer eine Wohnung kauft, muss auch darin wohnen]]: هذا هو الحدّ الذي يريده السيد العمراني.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Es wäre gut, wenn Besucher auch im Herbst kämen.“',
        options: ['Frau Gruber', 'Herr Amrani', 'Beide'],
        answer: 0,
        explanation: '[[dass die Gäste auch im November kommen]]: السيدة غروبر تريد توزيعاً أفضل.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Die vielen Autos machen die Luft schlecht.“',
        options: ['Frau Gruber', 'Herr Amrani', 'Beide'],
        answer: 1,
        explanation: '[[Meine Schüler atmen im Sommer mehr Abgase ein als Bergluft]]: لذلك يقترح السيد العمراني القطار.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-61',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Die Tischreservierung',
    title: 'حجز الطاولة',
    lines: [
      DialogueLine(
        'Restaurant Olivenhain',
        'Guten Tag, Frau Winter, hier ist Paolo vom Restaurant Olivenhain. Sie haben für Samstag einen Tisch für zwölf Personen auf der Terrasse bestellt.',
        'مرحباً سيدة فينتر، أنا باولو من مطعم «أوليفنهاين». حجزت ليوم السبت طاولة لاثني عشر شخصاً على الشرفة.',
      ),
      DialogueLine(
        'Restaurant Olivenhain',
        'Leider ist Regen angesagt. Ich würde Ihnen deshalb unseren kleinen Saal reservieren, dort sind Sie ganz unter sich.',
        'للأسف يُتوقّع المطر. لذلك أقترح أن أحجز لكم قاعتنا الصغيرة، فهناك تكونون وحدكم تماماً.',
      ),
      DialogueLine(
        'Restaurant Olivenhain',
        'Der Saal kostet keinen Aufpreis. Sie müssten sich allerdings bis Donnerstag für ein Menü entscheiden, damit wir genug einkaufen.',
        'لا تكلّف القاعة أي مبلغ إضافي. لكن عليكم أن تختاروا قائمة طعام حتى يوم الخميس، حتى نشتري ما يكفي.',
      ),
      DialogueLine(
        'Restaurant Olivenhain',
        'Zwei Ihrer Gäste essen kein Fleisch, habe ich notiert. Gibt es sonst noch Allergien?',
        'سجّلت أن اثنين من ضيوفك لا يأكلان اللحم. هل هناك حساسية أخرى؟',
      ),
      DialogueLine(
        'Restaurant Olivenhain',
        'Die Torte dürfen Sie selbst mitbringen, wir stellen sie gern kalt. Bis Samstag!',
        'يمكنك أن تحضري الكعكة بنفسك، ونضعها بسرور في الثلاجة. إلى اللقاء يوم السبت!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was schlägt Paolo vor?',
        options: [
          'Den Termin zu verschieben.',
          'In einem Raum zu feiern.',
          'Weniger Gäste einzuladen.',
        ],
        answer: 1,
        explanation: '[[Ich würde Ihnen deshalb unseren kleinen Saal reservieren]]: لأن المطر متوقّع والشرفة مكشوفة.',
      ),
      ListeningQuestion.trueFalse(
        'Der Saal ist teurer als die Terrasse.',
        correct: false,
        explanation:
            '[[Der Saal kostet keinen Aufpreis]]: [[Aufpreis]] مبلغ إضافي.',
      ),
      ListeningQuestion(
        'Was muss Frau Winter bis Donnerstag tun?',
        options: [
          'Das Essen auswählen.',
          'Die Rechnung bezahlen.',
          'Die Torte bringen.',
        ],
        answer: 0,
        explanation: '[[bis Donnerstag für ein Menü entscheiden]]: حتى يشتري المطعم ما يكفي.',
      ),
      ListeningQuestion.trueFalse(
        'Sie darf einen eigenen Kuchen mitbringen.',
        correct: true,
        explanation:
            '[[Die Torte dürfen Sie selbst mitbringen]]: والمطعم يحفظها باردة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-62',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Besuch auf dem Biohof',
    title: 'زيارة إلى مزرعة عضوية',
    lines: [
      DialogueLine(
        'Bäuerin',
        'Grüß Gott und willkommen auf dem Lindenhof! Ich bin Theresa und habe den Betrieb vor sechs Jahren von meinen Eltern übernommen.',
        'مرحباً بكم في مزرعة «ليندنهوف»! أنا تيريزا، وتسلّمت المزرعة من والديّ قبل ست سنوات.',
      ),
      DialogueLine(
        'Bäuerin',
        'Damals hatten wir achtzig Kühe, heute sind es nur noch dreißig. Dafür verkaufen wir die Milch direkt und bekommen einen fairen Preis.',
        'كان عندنا وقتها ثمانون بقرة، واليوم ثلاثون فقط. لكننا نبيع الحليب مباشرة ونحصل على سعر عادل.',
      ),
      DialogueLine(
        'Bäuerin',
        'Meine Eltern haben anfangs den Kopf geschüttelt. Inzwischen steht mein Vater selbst jeden Tag im Hofladen und erklärt den Kunden alles.',
        'في البداية هزّ والداي رأسيهما رافضين. أمّا الآن فيقف أبي نفسه كل يوم في متجر المزرعة ويشرح كل شيء للزبائن.',
      ),
      DialogueLine(
        'Bäuerin',
        'Unsere Kälber dürfen drei Monate bei der Mutter bleiben. Das kostet uns Milch, aber die Tiere werden seltener krank.',
        'عجولنا يُسمح لها بأن تبقى ثلاثة أشهر مع أمّها. هذا يكلّفنا حليباً، لكن الحيوانات تمرض أقلّ.',
      ),
      DialogueLine(
        'Bäuerin',
        'Auf den Feldern benutzen wir kein Gift. Gegen Käfer helfen uns die Hühner, die fahren wir in einem Wagen von Feld zu Feld!',
        'لا نستعمل السمّ في الحقول. يساعدنا الدجاج ضدّ الخنافس، وننقله في عربة من حقل إلى حقل!',
      ),
      DialogueLine(
        'Bäuerin',
        'Wer mag, darf nachher beim Melken helfen. Ziehen Sie aber bitte alte Kleidung an, die Kühe sind nicht immer höflich.',
        'من يحبّ يستطيع أن يساعد بعد ذلك في الحلب. لكن البسوا ملابس قديمة من فضلكم، فالأبقار ليست مهذّبة دائماً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist heute anders als vor sechs Jahren?',
        options: [
          'Es gibt mehr Kühe.',
          'Es gibt weniger Kühe.',
          'Es gibt gar keine Milch mehr.',
        ],
        answer: 1,
        explanation: '[[heute sind es nur noch dreißig]]: كانت ثمانين.',
      ),
      ListeningQuestion(
        'Was hält der Vater jetzt von den Änderungen?',
        options: [
          'Er macht gern mit.',
          'Er schüttelt den Kopf.',
          'Er ist weggezogen.',
        ],
        answer: 0,
        explanation: '[[Inzwischen steht mein Vater selbst jeden Tag im Hofladen]]: هزّ الرأس كان في البداية فقط ([[anfangs]]).',
      ),
      ListeningQuestion(
        'Warum bleiben die Kälber bei der Mutter?',
        options: [
          'Weil der Stall zu klein ist.',
          'Weil sie mehr Milch geben soll.',
          'Weil sie gesünder bleiben.',
        ],
        answer: 2,
        explanation: '[[die Tiere werden seltener krank]]: مع أن المزرعة تخسر بذلك حليباً.',
      ),
      ListeningQuestion(
        'Welche Aufgabe haben die Hühner?',
        options: [
          'Sie legen Eier für den Laden.',
          'Sie unterhalten die Besucher.',
          'Sie fressen Käfer auf dem Feld.',
        ],
        answer: 2,
        explanation: '[[Gegen Käfer helfen uns die Hühner]]: بدل السمّ.',
      ),
      ListeningQuestion(
        'Was rät Theresa den Gästen?',
        options: [
          'Keine guten Sachen zu tragen.',
          'Abstand von den Kühen zu halten.',
          'Vorher etwas zu essen.',
        ],
        answer: 0,
        explanation: '[[Ziehen Sie aber bitte alte Kleidung an]]: فقد تتّسخ أثناء الحلب.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-63',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Streit mit der Schwester',
    title: 'خصام مع الأخت',
    lines: [
      DialogueLine(
        'Tilda',
        'Mehdi, hast du kurz Zeit? Ich habe mich gestern furchtbar mit meiner Schwester gestritten.',
        'مهدي، هل لديك وقت قصير؟ تخاصمت أمس مع أختي خصاماً فظيعاً.',
      ),
      DialogueLine(
        'Mehdi',
        'Setz dich. Ging es wieder um das Auto?',
        'اجلسي. هل كان السبب السيارة مرّة أخرى؟',
      ),
      DialogueLine(
        'Tilda',
        'Diesmal nicht. Sie hat unseren Eltern erzählt, dass ich mein Studium abbrechen will, obwohl ich sie gebeten hatte zu schweigen.',
        'هذه المرّة لا. أخبرت والدينا بأني أريد أن أترك دراستي، مع أني كنت قد طلبت منها أن تسكت.',
      ),
      DialogueLine(
        'Mehdi',
        'Das ist wirklich nicht in Ordnung. Hast du sie gefragt, warum sie das getan hat?',
        'هذا ليس مقبولاً حقاً. هل سألتها لماذا فعلت ذلك؟',
      ),
      DialogueLine(
        'Tilda',
        'Sie sagt, sie habe sich Sorgen gemacht. Ich war so wütend, dass ich einfach aufgelegt habe.',
        'تقول إنها كانت قلقة. كنت غاضبة جداً حتى إني أغلقت الهاتف في وجهها.',
      ),
      DialogueLine(
        'Mehdi',
        'Verständlich. Als mein Bruder einmal etwas verraten hat, haben wir ein halbes Jahr nicht miteinander geredet. Das bereue ich bis heute.',
        'أفهم ذلك. عندما كشف أخي مرّة سرّاً لم نتكلّم نصف سنة. ما زلت نادماً على ذلك حتى اليوم.',
      ),
      DialogueLine(
        'Tilda',
        'So weit soll es nicht kommen. Vielleicht schreibe ich ihr einen Brief, am Telefon werde ich gleich wieder laut.',
        'لا أريد أن يصل الأمر إلى هذا الحدّ. ربما أكتب لها رسالة، فعلى الهاتف يرتفع صوتي فوراً.',
      ),
      DialogueLine(
        'Mehdi',
        'Gute Idee. Und was sagen deine Eltern zu deinem Plan?',
        'فكرة جيدة. وماذا يقول والداك عن خطّتك؟',
      ),
      DialogueLine(
        'Tilda',
        'Das ist das Verrückte: Sie finden es gut, wenn ich vorher eine Ausbildung finde!',
        'هذا هو الغريب: يجدان الأمر جيداً إذا وجدت قبل ذلك تدريباً مهنياً!',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Schwester hat ein Geheimnis weitererzählt.',
        correct: true,
        explanation: '[[obwohl ich sie gebeten hatte zu schweigen]]: كان الأمر سرّاً بينهما.',
      ),
      ListeningQuestion.trueFalse(
        'Tilda hat ruhig mit ihrer Schwester gesprochen.',
        correct: false,
        explanation: '[[dass ich einfach aufgelegt habe]]: [[auflegen]] يعني إنهاء المكالمة.',
      ),
      ListeningQuestion.trueFalse(
        'Mehdi hatte einmal lange keinen Kontakt zu seinem Bruder.',
        correct: true,
        explanation: '[[haben wir ein halbes Jahr nicht miteinander geredet]]: وهو نادم على ذلك.',
      ),
      ListeningQuestion.trueFalse(
        'Tilda will ihre Schwester noch heute anrufen.',
        correct: false,
        explanation: '[[Vielleicht schreibe ich ihr einen Brief]]: على الهاتف يرتفع صوتها.',
      ),
      ListeningQuestion.trueFalse(
        'Die Eltern sind gegen Tildas Pläne.',
        correct: false,
        explanation: '[[Sie finden es gut, wenn ich vorher eine Ausbildung finde]]: يوافقان بشرط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-64',
    levelCode: 'B1',
    kind: ListeningKind.announcement,
    plays: 2,
    titleGerman: 'Vor der Vorstellung',
    title: 'قبل العرض',
    lines: [
      DialogueLine(
        'Theater',
        'Verehrtes Publikum, unsere Vorstellung beginnt in fünf Minuten. Bitte nehmen Sie Ihre Plätze ein.',
        'جمهورنا الكريم، يبدأ عرضنا بعد خمس دقائق. اجلسوا من فضلكم في أماكنكم.',
      ),
      DialogueLine(
        'Theater',
        'Wegen einer Erkältung kann Frau Lorenz heute nicht auftreten. Die Hauptrolle übernimmt Selma Aziz, die das Stück erst seit gestern probt.',
        'بسبب نزلة برد لا تستطيع السيدة لورنتس أن تمثّل اليوم. تتولّى الدور الرئيسي سلمى عزيز، التي لم تتدرّب على المسرحية إلا منذ أمس.',
      ),
      DialogueLine(
        'Theater',
        'Sollte sie also einmal ins Textbuch schauen, bitten wir um einen besonders kräftigen Applaus!',
        'فإذا نظرت مرّة في النصّ، نرجو منكم تصفيقاً حارّاً جداً!',
      ),
      DialogueLine(
        'Theater',
        'Die Aufführung dauert zweieinhalb Stunden, eine Pause gibt es nach dem zweiten Akt. Getränke können Sie schon jetzt vorbestellen.',
        'يستمرّ العرض ساعتين ونصفاً، والاستراحة بعد الفصل الثاني. يمكنكم أن تطلبوا المشروبات مسبقاً من الآن.',
      ),
      DialogueLine(
        'Theater',
        'Wer den Saal während des Stücks verlässt, kann leider erst nach der Pause wieder hinein.',
        'من يغادر القاعة أثناء المسرحية لا يستطيع للأسف أن يدخل من جديد إلا بعد الاستراحة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist heute anders als geplant?',
        options: [
          'Das Stück beginnt später.',
          'Es gibt keine Pause.',
          'Eine andere Schauspielerin spielt.',
        ],
        answer: 2,
        explanation: '[[Die Hauptrolle übernimmt Selma Aziz]]: لأن الممثّلة الأخرى مريضة.',
      ),
      ListeningQuestion.trueFalse(
        'Selma Aziz kennt ihre Rolle schon lange.',
        correct: false,
        explanation: '[[die das Stück erst seit gestern probt]]: [[proben]] يعني التدرّب على مسرحية.',
      ),
      ListeningQuestion.trueFalse(
        'Man kann schon vor der Pause Getränke bestellen.',
        correct: true,
        explanation: '[[Getränke können Sie schon jetzt vorbestellen]]: [[vorbestellen]] يعني الطلب مسبقاً.',
      ),
      ListeningQuestion(
        'Was passiert, wenn man während des Stücks hinausgeht?',
        options: [
          'Man muss bis zur Pause draußen warten.',
          'Man darf leise zurückkommen.',
          'Man braucht eine neue Karte.',
        ],
        answer: 0,
        explanation: '[[kann leider erst nach der Pause wieder hinein]]: حتى لا ينزعج الجمهور.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-65',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Arbeiten im Alter',
    title: 'نقاش: العمل في سنّ متقدّمة',
    lines: [
      DialogueLine(
        'Frau Lüders',
        'Hannelore Lüders, guten Abend. Ich bin zweiundsiebzig und stehe noch dreimal pro Woche in meiner Bäckerei. Aufhören? Niemals!',
        'هانيلوره لودرس، مساء الخير. عمري اثنتان وسبعون سنة، وما زلت أقف في مخبزي ثلاث مرّات في الأسبوع. أتوقّف؟ أبداً!',
      ),
      DialogueLine(
        'Herr Mahmoud',
        'Ich heiße Adel Mahmoud, bin Dachdecker und achtundfünfzig. Mein Rücken ist kaputt, ich zähle die Tage bis zur Rente.',
        'اسمي عادل محمود، أعمل في بناء السقوف وعمري ثمان وخمسون. ظهري متعب جداً، وأعدّ الأيام حتى التقاعد.',
      ),
      DialogueLine(
        'Frau Lüders',
        'Bei Ihrer Arbeit verstehe ich das vollkommen. Mir fehlen zu Hause aber die Gespräche mit den Kunden.',
        'مع عملك أفهم ذلك تماماً. لكني في البيت أشتاق إلى الحديث مع الزبائن.',
      ),
      DialogueLine(
        'Herr Mahmoud',
        'Kontakt habe ich im Kleingarten genug. Ich möchte endlich Zeit für meine Enkel haben, denn bei den eigenen Kindern war ich immer auf der Baustelle.',
        'لديّ ما يكفي من الناس في حديقتي الصغيرة. أريد أخيراً وقتاً لأحفادي، ففي طفولة أولادي كنت دائماً في موقع البناء.',
      ),
      DialogueLine(
        'Frau Lüders',
        'Meinen Lehrlingen kann ich Dinge zeigen, die in keinem Buch stehen. Dieses Wissen darf nicht verloren gehen.',
        'أستطيع أن أري المتدرّبين عندي أشياء لا توجد في أي كتاب. هذه المعرفة يجب ألا تضيع.',
      ),
      DialogueLine(
        'Herr Mahmoud',
        'Da bin ich ganz bei Ihnen. Eine Stunde pro Woche junge Leute beraten, das würde ich sofort machen, nur bitte nicht mehr auf dem Dach!',
        'أنا معك تماماً في ذلك. أن أنصح الشباب ساعة في الأسبوع، سأفعل ذلك فوراً، لكن ليس على السقف من فضلك!',
      ),
      DialogueLine(
        'Frau Lüders',
        'Leider arbeiten auch viele Ältere, weil ihre Rente nicht reicht. Das ist eine Schande für ein reiches Land.',
        'للأسف يعمل كثير من المسنّين أيضاً لأن معاشهم لا يكفي. هذا عار على بلد غني.',
      ),
      DialogueLine(
        'Herr Mahmoud',
        'Eben. Meine Nachbarin trägt mit fünfundsiebzig noch Zeitungen aus. Arbeiten sollte man in diesem Alter nur, wenn man Lust hat.',
        'بالضبط. جارتي توزّع الصحف وعمرها خمس وسبعون. في هذه السنّ لا ينبغي أن يعمل الإنسان إلا إذا رغب في ذلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Ich arbeite weiter, weil ich gern unter Menschen bin.“',
        options: ['Frau Lüders', 'Herr Mahmoud', 'Beide'],
        answer: 0,
        explanation: '[[Mir fehlen zu Hause aber die Gespräche mit den Kunden]]: السيدة لودرس تحبّ الحديث مع الناس.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Junge Leute können viel von Älteren lernen.“',
        options: ['Frau Lüders', 'Herr Mahmoud', 'Beide'],
        answer: 2,
        explanation: '[[Dieses Wissen darf nicht verloren gehen]]: السيد محمود يوافق: [[Da bin ich ganz bei Ihnen]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „Früher hatte ich zu wenig Zeit für meine Familie.“',
        options: ['Frau Lüders', 'Herr Mahmoud', 'Beide'],
        answer: 1,
        explanation: '[[bei den eigenen Kindern war ich immer auf der Baustelle]]: السيد محمود يريد أن يعوّض ذلك مع أحفاده.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Manche Rentner müssen arbeiten, weil das Geld fehlt.“',
        options: ['Frau Lüders', 'Herr Mahmoud', 'Beide'],
        answer: 2,
        explanation: '[[weil ihre Rente nicht reicht]]: السيد محمود يعطي مثالاً: جارته توزّع الصحف.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Mein Beruf hat mich krank gemacht.“',
        options: ['Frau Lüders', 'Herr Mahmoud', 'Beide'],
        answer: 1,
        explanation: '[[Mein Rücken ist kaputt]]: السيد محمود يعمل على السقوف منذ زمن طويل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-66',
    levelCode: 'B1',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Versteigerung im Fundbüro',
    title: 'مزاد في مكتب المفقودات',
    lines: [
      DialogueLine(
        'Welle Mitte',
        'Vielleicht wartet Ihr nächstes Fahrrad schon auf Sie! Am Samstag versteigert das städtische Fundbüro wieder alles, was niemand abgeholt hat.',
        'ربما تنتظركم دراجتكم القادمة! يوم السبت يبيع مكتب المفقودات في المدينة بالمزاد من جديد كل ما لم يأخذه أحد.',
      ),
      DialogueLine(
        'Welle Mitte',
        'Angeboten werden über hundert Räder, viele Regenschirme und auch Kurioses, zum Beispiel ein Hochzeitskleid und eine Trompete.',
        'يُعرض أكثر من مئة دراجة ومظلات كثيرة وأشياء غريبة أيضاً، مثل فستان زفاف وبوق.',
      ),
      DialogueLine(
        'Welle Mitte',
        'Die Preise starten bei einem Euro. Bezahlt wird sofort und nur in bar.',
        'تبدأ الأسعار من يورو واحد. والدفع فوراً ونقداً فقط.',
      ),
      DialogueLine(
        'Welle Mitte',
        'Ansehen kann man sich die Sachen schon am Freitagnachmittag. Umtauschen ist später nicht mehr möglich.',
        'يمكن مشاهدة الأشياء منذ بعد ظهر الجمعة. أمّا التبديل لاحقاً فغير ممكن.',
      ),
      DialogueLine(
        'Welle Mitte',
        'Und keine Sorge: Wer seinen verlorenen Schirm wiedererkennt, muss ihn natürlich nicht kaufen!',
        'ولا تقلقوا: من يتعرّف على مظلّته الضائعة لا يحتاج طبعاً إلى أن يشتريها!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was wird verkauft?',
        options: [
          'Neue Fahrräder.',
          'Verlorene Gegenstände.',
          'Kleider von Schauspielern.',
        ],
        answer: 1,
        explanation: '[[alles, was niemand abgeholt hat]]: أشياء بقيت في مكتب المفقودات.',
      ),
      ListeningQuestion.trueFalse(
        'Man kann mit Karte bezahlen.',
        correct: false,
        explanation: '[[nur in bar]]: [[bar]] يعني نقداً.',
      ),
      ListeningQuestion(
        'Was ist am Freitag möglich?',
        options: [
          'Die Sachen anzuschauen.',
          'Die Sachen zu kaufen.',
          'Sachen abzugeben.',
        ],
        answer: 0,
        explanation: '[[Ansehen kann man sich die Sachen schon am Freitagnachmittag]]: والبيع يوم السبت.',
      ),
      ListeningQuestion.trueFalse(
        'Nach dem Kauf darf man nichts zurückgeben.',
        correct: true,
        explanation: '[[Umtauschen ist später nicht mehr möglich]]: لذلك الأفضل مشاهدة الأشياء قبل الشراء.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-67',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Vortrag: Wenn der Stress zu groß wird',
    title: 'محاضرة: عندما يكبر التوتّر',
    lines: [
      DialogueLine(
        'Psychologe',
        'Schönen guten Abend. Mein Name ist Doktor Simon Haller, ich bin Psychologe. Heben Sie bitte die Hand, wenn Sie sich diese Woche gestresst gefühlt haben. Oh, fast alle!',
        'مساء الخير. اسمي الدكتور زيمون هالر، وأنا عالم نفس. ارفعوا أيديكم من فضلكم إذا شعرتم بالتوتّر هذا الأسبوع. أوه، الجميع تقريباً!',
      ),
      DialogueLine(
        'Psychologe',
        'Kurzer Stress ist nichts Schlechtes. Er hat unseren Vorfahren geholfen, vor dem Bären wegzulaufen. Gefährlich wird er erst, wenn er nie aufhört.',
        'التوتّر القصير ليس شيئاً سيئاً. فقد ساعد أجدادنا على الهرب من الدبّ. لا يصبح خطيراً إلا عندما لا يتوقّف أبداً.',
      ),
      DialogueLine(
        'Psychologe',
        'Achten Sie auf Signale: Sie vergessen ständig Namen, haben oft Kopfschmerzen oder lachen kaum noch.',
        'انتبهوا إلى الإشارات: تنسون الأسماء باستمرار، أو تصابون كثيراً بالصداع، أو لا تكادون تضحكون.',
      ),
      DialogueLine(
        'Psychologe',
        'Was hilft? Schreiben Sie am Abend drei Dinge auf, die erledigt sind, und nicht nur, was noch fehlt.',
        'ما الذي يساعد؟ اكتبوا في المساء ثلاثة أشياء أنجزتموها، وليس فقط ما ينقص.',
      ),
      DialogueLine(
        'Psychologe',
        'Lernen Sie außerdem, Nein zu sagen. Ein freundliches Nein ist ehrlicher als ein Ja, das Sie später bereuen.',
        'وتعلّموا أيضاً أن تقولوا «لا». «لا» لطيفة أصدق من «نعم» تندمون عليها لاحقاً.',
      ),
      DialogueLine(
        'Psychologe',
        'Und planen Sie jeden Tag eine Pause ein, in der Sie gar nichts leisten müssen. Schon eine Viertelstunde auf einer Bank wirkt.',
        'وخطّطوا كل يوم لاستراحة لا يجب عليكم فيها أن تنجزوا أي شيء. حتى ربع ساعة على مقعد يفيد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie bewertet er kurzen Stress?',
        options: [
          'Er macht immer krank.',
          'Er ist selten.',
          'Er kann nützlich sein.',
        ],
        answer: 2,
        explanation: '[[Er hat unseren Vorfahren geholfen]]: الخطير هو التوتّر الذي لا يتوقّف.',
      ),
      ListeningQuestion(
        'Was ist ein Zeichen für zu viel Stress?',
        options: [
          'Man schläft gern lange.',
          'Man lacht selten.',
          'Man isst viel Obst.',
        ],
        answer: 1,
        explanation: '[[lachen kaum noch]]: ومعه الصداع ونسيان الأسماء.',
      ),
      ListeningQuestion(
        'Was soll man abends notieren?',
        options: [
          'Was man geschafft hat.',
          'Was man morgen tun muss.',
          'Worüber man sich geärgert hat.',
        ],
        answer: 0,
        explanation: '[[drei Dinge auf, die erledigt sind]]: [[erledigt]] يعني تمّ إنجازه.',
      ),
      ListeningQuestion(
        'Was sagt er über das Neinsagen?',
        options: [
          'Es ist unhöflich.',
          'Man sollte es nur im Beruf tun.',
          'Es ist besser als ein falsches Ja.',
        ],
        answer: 2,
        explanation: '[[Ein freundliches Nein ist ehrlicher als ein Ja, das Sie später bereuen]]: [[bereuen]] يعني أن يندم الإنسان.',
      ),
      ListeningQuestion(
        'Wie sollte die tägliche Pause sein?',
        options: [
          'Ohne Aufgaben.',
          'Mit viel Sport.',
          'Mindestens eine Stunde lang.',
        ],
        answer: 0,
        explanation:
            '[[in der Sie gar nichts leisten müssen]]: وربع ساعة يكفي.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-68',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Ein gebrauchtes Klavier',
    title: 'بيانو مستعمل',
    lines: [
      DialogueLine('Frau Albrecht', 'Albrecht, hallo?', 'ألبرشت، مرحباً؟'),
      DialogueLine(
        'Selim',
        'Guten Tag, mein Name ist Selim Kaya. Ich rufe wegen des Klaviers an, das Sie im Internet verkaufen. Ist es noch zu haben?',
        'مرحباً، اسمي سليم كايا. أتّصل بشأن البيانو الذي تبيعينه على الإنترنت. هل ما زال موجوداً؟',
      ),
      DialogueLine(
        'Frau Albrecht',
        'Ja, ist es. Es gehörte meinem Mann. Er hat jeden Abend darauf gespielt, aber seit seinem Tod steht es nur noch da.',
        'نعم. كان لزوجي. كان يعزف عليه كل مساء، لكنه منذ وفاته واقف هناك بلا استعمال.',
      ),
      DialogueLine(
        'Selim',
        'Das tut mir sehr leid. Ich suche eins für meine Tochter. Sie übt zurzeit auf einem Keyboard mit kaputten Tasten.',
        'يؤسفني ذلك جداً. أبحث عن واحد لابنتي. هي تتدرّب الآن على لوحة مفاتيح موسيقية بعض أزرارها مكسور.',
      ),
      DialogueLine(
        'Frau Albrecht',
        'Ach, wie schön, ein Kind! Es müsste allerdings gestimmt werden, das ist seit drei Jahren nicht gemacht worden.',
        'آه، ما أجمل ذلك، طفلة! لكنه يحتاج إلى ضبط الأوتار، فذلك لم يُفعل منذ ثلاث سنوات.',
      ),
      DialogueLine(
        'Selim',
        'Kein Problem. In der Anzeige stehen neunhundert Euro. Wäre beim Preis noch etwas möglich?',
        'لا مشكلة. السعر في الإعلان تسعمئة يورو. هل يمكن تخفيضه قليلاً؟',
      ),
      DialogueLine(
        'Frau Albrecht',
        'Wissen Sie was? Geben Sie mir sechshundert, wenn Ihre Tochter mir einmal etwas vorspielt.',
        'أتعرف شيئاً؟ أعطني ستمئة، إذا عزفت لي ابنتك مرّة.',
      ),
      DialogueLine(
        'Selim',
        'Das macht sie mit Freude! Dürfen wir es uns am Mittwoch gegen fünf ansehen?',
        'ستفعل ذلك بكل سرور! هل يمكننا أن نشاهده يوم الأربعاء نحو الخامسة؟',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Frau Albrecht spielt selbst jeden Abend Klavier.',
        correct: false,
        explanation: '[[Es gehörte meinem Mann]]: زوجها هو الذي كان يعزف.',
      ),
      ListeningQuestion.trueFalse(
        'Selims Tochter hat schon ein Instrument zum Üben.',
        correct: true,
        explanation: '[[Sie übt zurzeit auf einem Keyboard mit kaputten Tasten]]: لكنه في حالة سيئة.',
      ),
      ListeningQuestion.trueFalse(
        'Das Klavier ist sofort perfekt spielbar.',
        correct: false,
        explanation: '[[Es müsste allerdings gestimmt werden]]: لم تُضبط أوتاره منذ ثلاث سنوات.',
      ),
      ListeningQuestion.trueFalse(
        'Frau Albrecht senkt den Preis.',
        correct: true,
        explanation: '[[Geben Sie mir sechshundert]]: بدل تسعمئة في الإعلان.',
      ),
      ListeningQuestion.trueFalse(
        'Selim will das Klavier vor dem Kauf sehen.',
        correct: true,
        explanation: '[[Dürfen wir es uns am Mittwoch gegen fünf ansehen]]: يأتي مع ابنته.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-69',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Anruf aus der Kita',
    title: 'مكالمة من الروضة',
    lines: [
      DialogueLine(
        'Erzieherin',
        'Hallo Herr Rahmani, hier ist Silvia aus der Kita Sonnenkäfer. Bitte erschrecken Sie nicht, es ist nichts Schlimmes.',
        'مرحباً سيد رحماني، أنا سيلفيا من روضة «زوننكيفر». لا تفزع من فضلك، لم يحدث شيء خطير.',
      ),
      DialogueLine(
        'Erzieherin',
        'Nora hat seit dem Mittagessen leichtes Fieber und möchte nicht spielen. Sie liegt mit ihrem Hasen auf dem Sofa.',
        'لدى نورا منذ الغداء حرارة خفيفة ولا تريد أن تلعب. هي مستلقية مع أرنبها على الأريكة.',
      ),
      DialogueLine(
        'Erzieherin',
        'Ihre Frau habe ich nicht erreicht, wahrscheinlich ist sie im Unterricht. Könnten Sie die Kleine vor drei Uhr abholen?',
        'لم أستطع أن أصل إلى زوجتك، هي على الأرجح في الدرس. هل يمكنك أن تأخذ الصغيرة قبل الثالثة؟',
      ),
      DialogueLine(
        'Erzieherin',
        'Falls Ihr Vater kommt, soll er bitte seinen Ausweis dabeihaben, denn meine neue Kollegin kennt ihn noch nicht.',
        'إذا جاء والدك فليحمل معه هويته من فضلك، لأن زميلتي الجديدة لا تعرفه بعد.',
      ),
      DialogueLine(
        'Erzieherin',
        'Und nach dem Fieber muss Nora noch einen Tag gesund zu Hause bleiben, so sind unsere Regeln.',
        'وبعد زوال الحرارة يجب أن تبقى نورا يوماً آخر في البيت وهي بصحّة جيدة، هذه قواعدنا.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Nora ist schwer krank.',
        correct: false,
        explanation:
            '[[es ist nichts Schlimmes]]: لديها [[leichtes Fieber]] فقط.',
      ),
      ListeningQuestion(
        'Warum ruft Silvia den Vater an?',
        options: [
          'Er arbeitet in der Nähe.',
          'Sie konnte die Mutter nicht erreichen.',
          'Die Mutter ist verreist.',
        ],
        answer: 1,
        explanation:
            '[[Ihre Frau habe ich nicht erreicht]]: الأم على الأرجح في الدرس.',
      ),
      ListeningQuestion(
        'Was braucht der Großvater, wenn er kommt?',
        options: ['Seinen Ausweis.', 'Einen Brief der Eltern.', 'Noras Jacke.'],
        answer: 0,
        explanation: '[[soll er bitte seinen Ausweis dabeihaben]]: الزميلة الجديدة لا تعرفه.',
      ),
      ListeningQuestion.trueFalse(
        'Nora darf am ersten Tag ohne Fieber wieder in die Kita.',
        correct: false,
        explanation: '[[muss Nora noch einen Tag gesund zu Hause bleiben]]: يوم إضافي بعد زوال الحرارة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-70',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Studium oder Ausbildung?',
    title: 'نقاش: دراسة جامعية أم تدريب مهني؟',
    lines: [
      DialogueLine(
        'Frau Stein',
        'Ich bin Miriam Stein und berate an einem Gymnasium Schüler, die bald fertig sind. Neun von zehn wollen studieren, oft ohne zu wissen, was.',
        'أنا ميريام شتاين، وأنصح في مدرسة ثانوية التلاميذ الذين يقتربون من التخرّج. تسعة من عشرة يريدون الدراسة في الجامعة، وكثيراً ما لا يعرفون ماذا.',
      ),
      DialogueLine(
        'Herr Kovac',
        'Tag zusammen, Ivan Kovac, Elektromeister. Ich suche seit einem Jahr vergeblich zwei Lehrlinge!',
        'مرحباً بالجميع، إيفان كوفاتش، معلّم كهرباء. أبحث منذ سنة بلا نتيجة عن متدرّبين اثنين!',
      ),
      DialogueLine(
        'Frau Stein',
        'Viele Eltern denken leider noch immer, dass nur ein Studium etwas wert ist. Dagegen kämpfe ich jeden Tag.',
        'للأسف ما زال كثير من الآباء يعتقدون أن الدراسة الجامعية وحدها لها قيمة. أكافح ضدّ ذلك كل يوم.',
      ),
      DialogueLine(
        'Herr Kovac',
        'Dabei verdient man bei mir vom ersten Tag an eigenes Geld, während Studenten Schulden machen.',
        'مع أن الإنسان يكسب عندي ماله الخاص منذ اليوم الأول، بينما يستدين الطلاب.',
      ),
      DialogueLine(
        'Frau Stein',
        'Langfristig verdienen Akademiker im Durchschnitt allerdings mehr. Das gehört zur Wahrheit dazu.',
        'لكن خرّيجي الجامعات يكسبون على المدى الطويل أكثر في المتوسّط. هذا أيضاً جزء من الحقيقة.',
      ),
      DialogueLine(
        'Herr Kovac',
        'Mag sein, aber ein guter Handwerker wird nie arbeitslos. Kein Computer der Welt repariert eine kaputte Leitung in der Wand.',
        'ربما، لكن الحِرَفي الجيد لا يبقى أبداً بلا عمل. لا يوجد حاسوب في العالم يصلح سلكاً معطّلاً في الجدار.',
      ),
      DialogueLine(
        'Frau Stein',
        'Darum schicke ich alle meine Schüler für zwei Wochen in einen Betrieb. Danach entscheiden sie viel sicherer.',
        'لذلك أرسل كل تلاميذي أسبوعين إلى شركة. بعدها يقرّرون بثقة أكبر بكثير.',
      ),
      DialogueLine(
        'Herr Kovac',
        'Schicken Sie sie zu mir! So ein Praktikum zeigt mehr als jede Broschüre. Und studieren kann man hinterher immer noch.',
        'أرسليهم إليّ! تدريب كهذا يُظهر أكثر من أي كتيّب. والدراسة ممكنة دائماً بعد ذلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Ein Praktikum hilft bei der Entscheidung.“',
        options: ['Frau Stein', 'Herr Kovac', 'Beide'],
        answer: 2,
        explanation: '[[Danach entscheiden sie viel sicherer]]: السيد كوفاتش يوافق: [[So ein Praktikum zeigt mehr als jede Broschüre]].',
      ),
      ListeningQuestion(
        'Wer sagt das? „In meinem Beruf findet man immer Arbeit.“',
        options: ['Frau Stein', 'Herr Kovac', 'Beide'],
        answer: 1,
        explanation: '[[ein guter Handwerker wird nie arbeitslos]]: السيد كوفاتش معلّم كهرباء.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Mit einem Studium verdient man später oft besser.“',
        options: ['Frau Stein', 'Herr Kovac', 'Beide'],
        answer: 0,
        explanation: '[[Langfristig verdienen Akademiker im Durchschnitt allerdings mehr]]: [[Akademiker]] هو من أنهى دراسة جامعية.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Viele Familien haben ein falsches Bild von Berufen ohne Studium.“',
        options: ['Frau Stein', 'Herr Kovac', 'Beide'],
        answer: 0,
        explanation: '[[dass nur ein Studium etwas wert ist]]: السيدة شتاين تكافح ضدّ هذه الفكرة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Es gibt zu wenige junge Leute für mein Handwerk.“',
        options: ['Frau Stein', 'Herr Kovac', 'Beide'],
        answer: 1,
        explanation: '[[Ich suche seit einem Jahr vergeblich zwei Lehrlinge]]: [[vergeblich]] يعني بلا نتيجة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-71',
    levelCode: 'B1',
    kind: ListeningKind.announcement,
    plays: 2,
    titleGerman: 'Im Stadion',
    title: 'في الملعب',
    lines: [
      DialogueLine(
        'Stadionsprecher',
        'Liebe Fußballfreunde, vor dem Anpfiff noch einige Hinweise für Ihre Sicherheit!',
        'أحبّاء كرة القدم، قبل بداية المباراة بعض الملاحظات من أجل سلامتكم!',
      ),
      DialogueLine(
        'Stadionsprecher',
        'Die Treppen und Ausgänge müssen das ganze Spiel über frei bleiben. Bitte setzen Sie sich nicht auf die Stufen.',
        'يجب أن تبقى الأدراج والمخارج خالية طوال المباراة. لا تجلسوا من فضلكم على الدرجات.',
      ),
      DialogueLine(
        'Stadionsprecher',
        'Heute sind über vierzigtausend Zuschauer hier, das Parkhaus ist schon überfüllt. Fahren Sie nach dem Spiel am besten mit der U-Bahn, Ihre Eintrittskarte gilt als Fahrschein.',
        'يوجد اليوم هنا أكثر من أربعين ألف متفرّج، وموقف السيارات مزدحم. الأفضل أن تعودوا بعد المباراة بالمترو، وتذكرة دخولكم صالحة للركوب.',
      ),
      DialogueLine(
        'Stadionsprecher',
        'Um lange Schlangen zu vermeiden, öffnen wir heute auch die Tore im Norden.',
        'حتى نتجنّب الطوابير الطويلة نفتح اليوم أيضاً الأبواب في الشمال.',
      ),
      DialogueLine(
        'Stadionsprecher',
        'Und jetzt begrüßen Sie mit mir den jüngsten Spieler, der je für unseren Verein auf dem Platz stand!',
        'والآن رحّبوا معي بأصغر لاعب نزل إلى الملعب في تاريخ نادينا!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist verboten?',
        options: [
          'Fotos zu machen.',
          'Auf der Treppe zu sitzen.',
          'Während des Spiels zu essen.',
        ],
        answer: 1,
        explanation: '[[setzen Sie sich nicht auf die Stufen]]: [[Stufen]] هي درجات السلّم.',
      ),
      ListeningQuestion.trueFalse(
        'Mit der Eintrittskarte darf man U-Bahn fahren.',
        correct: true,
        explanation: '[[Ihre Eintrittskarte gilt als Fahrschein]]: [[gelten als]] تعني أنها تُستعمل بدل تذكرة الركوب.',
      ),
      ListeningQuestion.trueFalse(
        'Im Parkhaus gibt es noch viele Plätze.',
        correct: false,
        explanation: '[[das Parkhaus ist schon überfüllt]]: لا مكان بعد الآن.',
      ),
      ListeningQuestion(
        'Was erfährt man über einen Spieler?',
        options: [
          'Er hat heute Geburtstag.',
          'Er spielt zum letzten Mal.',
          'Er ist besonders jung.',
        ],
        answer: 2,
        explanation: '[[den jüngsten Spieler, der je für unseren Verein auf dem Platz stand]]: [[jüngste]] هي صيغة التفضيل من [[jung]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-72',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Waldspaziergang mit der Försterin',
    title: 'جولة في الغابة مع حارسة الغابات',
    lines: [
      DialogueLine(
        'Försterin',
        'Guten Morgen im Stadtwald! Ich bin Ronja Behrens, Försterin, und dieser braune Hund hier heißt Muskat. Er tut nichts, er will nur Ihr Brot.',
        'صباح الخير في غابة المدينة! أنا رونيا بيرنس، حارسة غابات، وهذا الكلب البنّي اسمه موسكات. لا يؤذي أحداً، يريد خبزكم فقط.',
      ),
      DialogueLine(
        'Försterin',
        'Vor hundert Jahren hat man hier fast nur Fichten gepflanzt, weil sie schnell wachsen. In den trockenen Sommern sind sie leider zu Tausenden gestorben.',
        'قبل مئة سنة لم يكادوا يزرعون هنا إلا أشجار التنّوب، لأنها تنمو بسرعة. لكنها ماتت للأسف بالآلاف في فصول الصيف الجافة.',
      ),
      DialogueLine(
        'Försterin',
        'Deshalb mischen wir heute viele Baumarten. Wenn eine krank wird, überleben die anderen.',
        'لذلك نخلط اليوم أنواعاً كثيرة من الأشجار. إذا مرض نوع بقيت الأنواع الأخرى حيّة.',
      ),
      DialogueLine(
        'Försterin',
        'Sehen Sie diesen toten Stamm? Viele möchten, dass ich ihn wegräume. Dabei wohnen darin mehr Tiere als in jedem lebenden Baum.',
        'هل ترون هذا الجذع الميت؟ يريد كثيرون أن أزيله. مع أن الحيوانات التي تسكن فيه أكثر مما في أي شجرة حيّة.',
      ),
      DialogueLine(
        'Försterin',
        'Pilze dürfen Sie gern sammeln, aber nur so viele, wie Sie selbst essen. Und lassen Sie die stehen, die Sie nicht kennen!',
        'يمكنكم أن تجمعوا الفطر، لكن بقدر ما تأكلون أنتم فقط. واتركوا ما لا تعرفونه!',
      ),
      DialogueLine(
        'Försterin',
        'Am meisten Sorgen machen mir Zigaretten. Neun von zehn Waldbränden entstehen durch Menschen und nicht durch Blitze.',
        'أكثر ما يقلقني السجائر. تسعة من كل عشرة حرائق في الغابات سببها الإنسان وليس البرق.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum hat man früher Fichten gepflanzt?',
        options: [
          'Weil sie schnell groß werden.',
          'Weil sie wenig Wasser brauchen.',
          'Weil sie schön aussehen.',
        ],
        answer: 0,
        explanation: '[[weil sie schnell wachsen]]: لكنها لم تتحمّل الجفاف.',
      ),
      ListeningQuestion(
        'Was macht die Försterin heute anders?',
        options: [
          'Sie pflanzt gar nichts mehr.',
          'Sie pflanzt nur alte Sorten.',
          'Sie setzt verschiedene Bäume nebeneinander.',
        ],
        answer: 2,
        explanation: '[[Deshalb mischen wir heute viele Baumarten]]: حتى تبقى الغابة إذا مرض نوع واحد.',
      ),
      ListeningQuestion(
        'Warum bleibt der tote Baum liegen?',
        options: [
          'Er ist zu schwer.',
          'Er ist ein Zuhause für Tiere.',
          'Er wird später verkauft.',
        ],
        answer: 1,
        explanation: '[[wohnen darin mehr Tiere als in jedem lebenden Baum]]: لذلك لا تزيله.',
      ),
      ListeningQuestion(
        'Was gilt für Pilze?',
        options: [
          'Man soll nur kleine Mengen mitnehmen.',
          'Man darf sie nicht anfassen.',
          'Man muss sie der Försterin zeigen.',
        ],
        answer: 0,
        explanation: '[[nur so viele, wie Sie selbst essen]]: وما لا يعرفه الإنسان يتركه.',
      ),
      ListeningQuestion(
        'Wodurch entstehen die meisten Waldbrände?',
        options: ['Durch Blitze.', 'Durch trockenes Holz.', 'Durch Menschen.'],
        answer: 2,
        explanation: '[[Neun von zehn Waldbränden entstehen durch Menschen]]: وخاصة بسبب السجائر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-73',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Ein Leben auf dem Land',
    title: 'حياة في الريف',
    lines: [
      DialogueLine(
        'Corinna',
        'Adam, stimmt das Gerücht? Ihr zieht wirklich aufs Dorf?',
        'آدم، هل الإشاعة صحيحة؟ هل تنتقلون فعلاً إلى القرية؟',
      ),
      DialogueLine(
        'Adam',
        'Es stimmt. Wir haben ein altes Bauernhaus gefunden, sechzig Kilometer von hier. Das Dach ist undicht, aber der Garten ist ein Traum.',
        'صحيح. وجدنا بيتاً ريفياً قديماً على بعد ستين كيلومتراً من هنا. السقف يسرّب الماء، لكن الحديقة حلم.',
      ),
      DialogueLine(
        'Corinna',
        'Und deine Arbeit? Du willst doch nicht jeden Tag so weit fahren!',
        'وعملك؟ لا تريد طبعاً أن تقود كل يوم هذه المسافة!',
      ),
      DialogueLine(
        'Adam',
        'Zweimal pro Woche reicht. An den anderen Tagen arbeite ich in der ehemaligen Scheune. Schnelles Internet haben sie im Ort seit letztem Jahr.',
        'مرّتان في الأسبوع تكفيان. وفي الأيام الأخرى أعمل في المخزن القديم. والإنترنت السريع موجود في البلدة منذ السنة الماضية.',
      ),
      DialogueLine(
        'Corinna',
        'Ich würde nach einer Woche verrückt werden. Kein Kino, kein Café, nur Kühe!',
        'سأُجنّ بعد أسبوع. لا سينما ولا مقهى، أبقار فقط!',
      ),
      DialogueLine(
        'Adam',
        'Meine Frau hatte auch Zweifel. Umgestimmt haben sie die Kinder, die dort endlich einen Hund haben dürfen.',
        'زوجتي أيضاً كانت لديها شكوك. من غيّر رأيها هم الأطفال، لأنه سيُسمح لهم هناك أخيراً بكلب.',
      ),
      DialogueLine(
        'Corinna',
        'Und wenn es euch nicht gefällt?',
        'وإذا لم يعجبكم ذلك؟',
      ),
      DialogueLine(
        'Adam',
        'Dann kommen wir zurück. Unsere Stadtwohnung verkaufen wir nicht, wir vermieten sie für zwei Jahre.',
        'عندها نعود. لن نبيع شقّتنا في المدينة، بل نؤجّرها سنتين.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Das neue Haus ist in perfektem Zustand.',
        correct: false,
        explanation:
            '[[Das Dach ist undicht]]: [[undicht]] تعني أن الماء يدخل منه.',
      ),
      ListeningQuestion.trueFalse(
        'Adam muss nicht täglich in die Stadt fahren.',
        correct: true,
        explanation:
            '[[Zweimal pro Woche reicht]]: في بقية الأيام يعمل من البيت.',
      ),
      ListeningQuestion.trueFalse(
        'Corinna würde auch gern auf dem Land leben.',
        correct: false,
        explanation: '[[Ich würde nach einer Woche verrückt werden]]: تحبّ السينما والمقاهي.',
      ),
      ListeningQuestion.trueFalse(
        'Adams Frau war am Anfang nicht sicher.',
        correct: true,
        explanation:
            '[[Meine Frau hatte auch Zweifel]]: [[Zweifel]] هي الشكوك.',
      ),
      ListeningQuestion.trueFalse(
        'Die Familie behält ihre Wohnung in der Stadt.',
        correct: true,
        explanation: '[[Unsere Stadtwohnung verkaufen wir nicht]]: يؤجّرونها فقط، حتى يستطيعوا الرجوع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-74',
    levelCode: 'B1',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Neue Regeln für Elektroroller',
    title: 'قواعد جديدة للسكوتر الكهربائي',
    lines: [
      DialogueLine(
        'Radio Hansestadt',
        'Radio Hansestadt mit den Nachrichten aus der Region. Ab dem ersten Juli gelten in der Altstadt strengere Regeln für Elektroroller.',
        'راديو «هانزه شتات» مع أخبار المنطقة. ابتداءً من أول يوليو تسري في المدينة القديمة قواعد أشدّ على السكوتر الكهربائي.',
      ),
      DialogueLine(
        'Radio Hansestadt',
        'Man darf sie dort nur noch auf markierten Flächen abstellen. Bisher lagen sie oft mitten auf dem Gehweg, was besonders für Blinde gefährlich war.',
        'لن يُسمح بركنها هناك إلا في أماكن محدّدة. حتى الآن كانت كثيراً ما تُترك وسط الرصيف، وكان ذلك خطيراً خاصة على المكفوفين.',
      ),
      DialogueLine(
        'Radio Hansestadt',
        'Wer sich nicht daran hält, zahlt fünfundzwanzig Euro. Zu zweit auf einem Roller zu fahren, bleibt ebenfalls verboten.',
        'ومن لا يلتزم بذلك يدفع خمسة وعشرين يورو. ويبقى ركوب شخصين على سكوتر واحد ممنوعاً أيضاً.',
      ),
      DialogueLine(
        'Radio Hansestadt',
        'Der Verleiher „Flitz“ hat dagegen protestiert und droht, die Stadt zu verlassen.',
        'احتجّت شركة التأجير «فليتس» على ذلك وتهدّد بمغادرة المدينة.',
      ),
      DialogueLine(
        'Radio Hansestadt',
        'Die meisten Anwohner begrüßen die Entscheidung. Eine Umfrage ergab, dass sich drei Viertel über die Roller ärgern.',
        'يرحّب أغلب السكّان بالقرار. وأظهر استطلاع أن ثلاثة أرباعهم منزعجون من السكوتر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist ab Juli neu?',
        options: [
          'Roller sind in der Stadt verboten.',
          'Man braucht einen Führerschein.',
          'Man darf Roller nur an bestimmten Stellen parken.',
        ],
        answer: 2,
        explanation: '[[nur noch auf markierten Flächen abstellen]]: [[abstellen]] هنا يعني ركن السكوتر.',
      ),
      ListeningQuestion.trueFalse(
        'Die Roller waren für manche Fußgänger ein Risiko.',
        correct: true,
        explanation: '[[was besonders für Blinde gefährlich war]]: [[Blinde]] هم المكفوفون.',
      ),
      ListeningQuestion(
        'Wie reagiert die Firma „Flitz“?',
        options: [
          'Sie ist gegen die Regeln.',
          'Sie senkt die Preise.',
          'Sie kauft neue Roller.',
        ],
        answer: 0,
        explanation: '[[hat dagegen protestiert]]: وتهدّد بمغادرة المدينة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Anwohner sind mehrheitlich unzufrieden mit der Entscheidung.',
        correct: false,
        explanation: '[[Die meisten Anwohner begrüßen die Entscheidung]]: [[begrüßen]] هنا يعني أن يجدوا القرار جيداً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-75',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Kochen oder liefern lassen?',
    title: 'نقاش: الطبخ أم طلب الطعام؟',
    lines: [
      DialogueLine(
        'Frau Falk',
        'Schönen Abend, Regina Falk. Ich gebe Kochkurse für Anfänger, und manche Erwachsene können bei mir am ersten Tag kein Ei braten.',
        'مساء جميل، ريغينا فالك. أقدّم دورات طبخ للمبتدئين، وبعض الكبار لا يعرفون عندي في اليوم الأول أن يقلوا بيضة.',
      ),
      DialogueLine(
        'Herr Tran',
        'Hallo, Minh Tran. Ich bin Programmierer, allein lebend, und bestelle an fünf Abenden pro Woche mein Essen per App.',
        'مرحباً، مين تران. أنا مبرمج وأعيش وحدي، وأطلب طعامي بالتطبيق خمسة مساءات في الأسبوع.',
      ),
      DialogueLine(
        'Frau Falk',
        'Fünfmal! Haben Sie einmal ausgerechnet, was das im Monat kostet?',
        'خمس مرّات! هل حسبت مرّة كم يكلّف ذلك في الشهر؟',
      ),
      DialogueLine(
        'Herr Tran',
        'Über vierhundert Euro, das ist verrückt, ich weiß. Aber nach zehn Stunden am Bildschirm habe ich einfach keine Kraft mehr.',
        'أكثر من أربعمئة يورو، هذا جنون، أعرف. لكن بعد عشر ساعات أمام الشاشة لا تبقى لديّ أي قوة.',
      ),
      DialogueLine(
        'Frau Falk',
        'Gerade dann tut es gut, etwas mit den Händen zu machen! Für mich ist Gemüse schneiden die beste Entspannung.',
        'عندها بالذات يفيد أن يعمل الإنسان شيئاً بيديه! تقطيع الخضار عندي أفضل استرخاء.',
      ),
      DialogueLine(
        'Herr Tran',
        'Für mich ist es Arbeit. Außerdem entdecke ich so Gerichte aus aller Welt, die ich nie selbst hinbekommen würde.',
        'هو عندي عمل. ثم إني أكتشف هكذا أطباقاً من العالم كلّه لن أنجح أبداً في إعدادها بنفسي.',
      ),
      DialogueLine(
        'Frau Falk',
        'Aber sehen Sie sich den Müll an! Jedes Essen kommt in drei Plastikschachteln und einer Tüte.',
        'لكن انظر إلى القمامة! كل وجبة تصل في ثلاث علب بلاستيكية وكيس.',
      ),
      DialogueLine(
        'Herr Tran',
        'Das stört mich auch. Mein Restaurant benutzt deshalb jetzt Schalen, die man zurückgibt. Und Ihren Kurs für Anfänger könnte ich mir ja mal ansehen.',
        'هذا يزعجني أيضاً. لذلك يستعمل مطعمي الآن أواني تُعاد. ويمكنني أن ألقي نظرة مرّة على دورتك للمبتدئين.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Bestelltes Essen macht zu viel Abfall.“',
        options: ['Frau Falk', 'Herr Tran', 'Beide'],
        answer: 2,
        explanation: '[[Das stört mich auch]]: كلاهما يتكلّم عن علب البلاستيك.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Nach der Arbeit bin ich zu müde zum Kochen.“',
        options: ['Frau Falk', 'Herr Tran', 'Beide'],
        answer: 1,
        explanation: '[[habe ich einfach keine Kraft mehr]]: السيد تران يعمل عشر ساعات أمام الشاشة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Beim Kochen kann ich mich erholen.“',
        options: ['Frau Falk', 'Herr Tran', 'Beide'],
        answer: 0,
        explanation: '[[Für mich ist Gemüse schneiden die beste Entspannung]]: [[Entspannung]] يعني الاسترخاء.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Durch das Bestellen lerne ich neue Speisen kennen.“',
        options: ['Frau Falk', 'Herr Tran', 'Beide'],
        answer: 1,
        explanation: '[[entdecke ich so Gerichte aus aller Welt]]: هذه ميزة عند السيد تران.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Sich ständig Essen bringen zu lassen ist sehr teuer.“',
        options: ['Frau Falk', 'Herr Tran', 'Beide'],
        answer: 2,
        explanation: '[[was das im Monat kostet]]: هي تسأل عن الثمن، وهو يعترف: [[das ist verrückt, ich weiß]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-76',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Die Chorprobe',
    title: 'تدريب الجوقة',
    lines: [
      DialogueLine(
        'Chorleiterin',
        'Liebe Fatma, hier ist Gudrun vom Chor. Wir haben dich am Montag vermisst! Hoffentlich geht es deiner Stimme wieder besser.',
        'عزيزتي فاطمة، أنا غودرون من الجوقة. اشتقنا إليك يوم الاثنين! نرجو أن يكون صوتك قد تحسّن.',
      ),
      DialogueLine(
        'Chorleiterin',
        'Kurz das Wichtigste: Unser Konzert findet nicht in der Kirche statt, dort ist die Heizung kaputt, sondern in der Aula der Musikschule.',
        'باختصار أهمّ شيء: لن يُقام حفلنا في الكنيسة، فالتدفئة هناك معطّلة، بل في قاعة مدرسة الموسيقى.',
      ),
      DialogueLine(
        'Chorleiterin',
        'Wir treffen uns am Sonntag schon um halb vier zum Einsingen, das Konzert beginnt um fünf.',
        'نلتقي يوم الأحد منذ الثالثة والنصف لتحضير أصواتنا، والحفل يبدأ في الخامسة.',
      ),
      DialogueLine(
        'Chorleiterin',
        'Alle tragen Schwarz und dazu etwas Rotes, zum Beispiel einen Schal. Hast du so etwas? Sonst leihe ich dir meinen.',
        'يلبس الجميع الأسود ومعه شيء أحمر، مثل شال. هل لديك شيء كهذا؟ وإلا أعيرك شالي.',
      ),
      DialogueLine(
        'Chorleiterin',
        'Und noch eine Bitte: Könntest du für das Buffet deine köstlichen gefüllten Weinblätter machen?',
        'وطلب آخر: هل يمكنك أن تحضّري للبوفيه ورق العنب المحشوّ اللذيذ الذي تصنعينه؟',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Fatma war bei der letzten Probe nicht dabei.',
        correct: true,
        explanation: '[[Wir haben dich am Montag vermisst]]: كان صوتها متعباً.',
      ),
      ListeningQuestion(
        'Warum singt der Chor nicht in der Kirche?',
        options: [
          'Die Kirche ist zu klein.',
          'Es ist dort zu kalt.',
          'Dort findet eine Hochzeit statt.',
        ],
        answer: 1,
        explanation: '[[dort ist die Heizung kaputt]]: إذن المكان بارد.',
      ),
      ListeningQuestion(
        'Wann soll Fatma am Sonntag da sein?',
        options: ['Um halb vier.', 'Um vier.', 'Um fünf.'],
        answer: 0,
        explanation:
            '[[schon um halb vier zum Einsingen]]: الخامسة هي بداية الحفل.',
      ),
      ListeningQuestion.trueFalse(
        'Gudrun bittet Fatma, etwas zu essen mitzubringen.',
        correct: true,
        explanation: '[[Könntest du für das Buffet deine köstlichen gefüllten Weinblätter machen]]: طلب مهذّب بصيغة [[könntest]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-77',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Infoabend: Studieren im Ausland',
    title: 'أمسية معلومات: الدراسة في الخارج',
    lines: [
      DialogueLine(
        'Studienberaterin',
        'Guten Abend, liebe Studierende! Ich bin Franka Möller vom Auslandsbüro und war selbst ein Semester in Finnland, mitten im Winter.',
        'مساء الخير أيها الطلاب الأعزاء! أنا فرانكا مولر من مكتب الدراسة في الخارج، وقضيت أنا نفسي فصلاً دراسياً في فنلندا وسط الشتاء.',
      ),
      DialogueLine(
        'Studienberaterin',
        'Unsere Universität hat hundertzwanzig Partner in dreißig Ländern. Dort zahlen Sie keine Studiengebühren, nur Miete und Essen.',
        'لجامعتنا مئة وعشرون شريكاً في ثلاثين بلداً. لا تدفعون هناك رسوماً دراسية، بل الإيجار والطعام فقط.',
      ),
      DialogueLine(
        'Studienberaterin',
        'Fangen Sie früh an! Zwischen der Bewerbung und der Abreise liegen meistens zehn bis zwölf Monate.',
        'ابدؤوا مبكراً! بين التقديم والسفر تمرّ غالباً من عشرة إلى اثني عشر شهراً.',
      ),
      DialogueLine(
        'Studienberaterin',
        'Ein perfektes Zeugnis ist nicht entscheidend. Wir lesen vor allem Ihren Brief, in dem Sie erklären, warum Sie gerade dorthin wollen.',
        'الشهادة الممتازة ليست الأهمّ. نقرأ قبل كل شيء رسالتكم التي تشرحون فيها لماذا تريدون الذهاب إلى هناك بالذات.',
      ),
      DialogueLine(
        'Studienberaterin',
        'Klären Sie vorher schriftlich, welche Kurse bei uns anerkannt werden. Sonst verlieren Sie am Ende ein halbes Jahr.',
        'اتّفقوا قبل ذلك كتابياً على الدروس التي يُعترف بها عندنا. وإلا خسرتم في النهاية نصف سنة.',
      ),
      DialogueLine(
        'Studienberaterin',
        'Und wenn das Heimweh kommt? Bei mir war es in der dritten Woche am schlimmsten. Danach wollte ich gar nicht mehr zurück!',
        'وإذا جاء الحنين إلى البيت؟ كان عندي في الأسبوع الثالث في أسوأ حالاته. وبعدها لم أعد أريد الرجوع أبداً!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was muss man an den Partneruniversitäten nicht bezahlen?',
        options: ['Die Miete.', 'Das Essen.', 'Die Studiengebühren.'],
        answer: 2,
        explanation: '[[Dort zahlen Sie keine Studiengebühren]]: الإيجار والطعام على الطالب.',
      ),
      ListeningQuestion(
        'Wann sollte man sich bewerben?',
        options: [
          'Etwa ein Jahr vor der Reise.',
          'Einen Monat vorher.',
          'Erst nach dem Studium.',
        ],
        answer: 0,
        explanation: '[[Zwischen der Bewerbung und der Abreise liegen meistens zehn bis zwölf Monate]]: لذلك تنصح بالبدء مبكراً.',
      ),
      ListeningQuestion(
        'Was ist bei der Bewerbung am wichtigsten?',
        options: [
          'Sehr gute Noten.',
          'Der persönliche Brief.',
          'Ein Sprachzertifikat.',
        ],
        answer: 1,
        explanation: '[[Wir lesen vor allem Ihren Brief]]: [[vor allem]] يعني قبل كل شيء.',
      ),
      ListeningQuestion(
        'Warum soll man die Kurse vorher klären?',
        options: [
          'Damit man einen Platz bekommt.',
          'Damit sie nichts kosten.',
          'Damit sie zu Hause zählen.',
        ],
        answer: 2,
        explanation: '[[welche Kurse bei uns anerkannt werden]]: [[anerkennen]] يعني الاعتراف بالدروس.',
      ),
      ListeningQuestion(
        'Wie ging es Franka in Finnland?',
        options: [
          'Sie wollte immer nach Hause.',
          'Nach einem schweren Anfang gefiel es ihr.',
          'Sie hatte nie Heimweh.',
        ],
        answer: 1,
        explanation: '[[Danach wollte ich gar nicht mehr zurück]]: الأسبوع الثالث كان الأصعب.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-78',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Das alte Auto',
    title: 'السيارة القديمة',
    lines: [
      DialogueLine(
        'Nils',
        'Dunja, du kennst dich doch mit Autos aus. Meins steht schon wieder in der Werkstatt.',
        'دنيا، أنت تفهمين في السيارات. سيارتي في الورشة مرّة أخرى.',
      ),
      DialogueLine(
        'Dunja',
        'Der blaue Kombi? Der ist doch mindestens fünfzehn Jahre alt! Was hat er denn?',
        'السيارة العائلية الزرقاء؟ عمرها خمس عشرة سنة على الأقل! ما بها؟',
      ),
      DialogueLine(
        'Nils',
        'Achtzehn. Die Kupplung ist hinüber, und das soll tausendzweihundert Euro kosten. Lohnt sich das überhaupt noch?',
        'ثماني عشرة. القابض تالف، ويُفترض أن يكلّف ذلك ألفاً ومئتي يورو. هل ما زال الأمر يستحقّ؟',
      ),
      DialogueLine(
        'Dunja',
        'Ganz ehrlich: nein. Verkauf ihn als Bastlerauto, dafür kriegst du bestimmt noch fünfhundert.',
        'بصراحة تامّة: لا. بعها لمن يحبّ إصلاح السيارات، وستحصل بالتأكيد على خمسمئة مقابلها.',
      ),
      DialogueLine(
        'Nils',
        'Mir fällt das schwer. Mit dem Wagen sind wir bis nach Sizilien gefahren, und meine Tochter hat darin laufen, na ja, stehen gelernt!',
        'يصعب عليّ ذلك. وصلنا بهذه السيارة إلى صقلية، وتعلّمت ابنتي فيها المشي، حسناً، الوقوف!',
      ),
      DialogueLine(
        'Dunja',
        'Die Erinnerungen behältst du doch. Brauchst du denn wirklich jeden Tag ein Auto?',
        'الذكريات تبقى لك. هل تحتاج فعلاً إلى سيارة كل يوم؟',
      ),
      DialogueLine(
        'Nils',
        'Eigentlich nur für den Großeinkauf und wenn wir meine Eltern besuchen.',
        'في الحقيقة فقط للتسوّق الكبير وعندما نزور والديّ.',
      ),
      DialogueLine(
        'Dunja',
        'Dann probier Carsharing aus! An eurer Ecke stehen zwei Wagen, ich benutze sie seit drei Jahren und habe mein eigenes Auto nie vermisst.',
        'إذن جرّب السيارات المشتركة! عند زاوية شارعكم سيارتان، أستعملهما منذ ثلاث سنوات ولم أشتق إلى سيارتي أبداً.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Dunja findet, dass Nils das Auto reparieren lassen soll.',
        correct: false,
        explanation: '[[Ganz ehrlich: nein]]: تنصحه بأن يبيعها.',
      ),
      ListeningQuestion.trueFalse(
        'Nils hängt an seinem alten Auto.',
        correct: true,
        explanation: '[[Mir fällt das schwer]]: بسبب الذكريات: صقلية وابنته.',
      ),
      ListeningQuestion.trueFalse(
        'Nils fährt jeden Tag mit dem Auto zur Arbeit.',
        correct: false,
        explanation: '[[Eigentlich nur für den Großeinkauf]]: ولزيارة والديه.',
      ),
      ListeningQuestion.trueFalse(
        'Dunja besitzt zurzeit kein eigenes Auto.',
        correct: true,
        explanation: '[[habe mein eigenes Auto nie vermisst]]: تستعمل السيارات المشتركة منذ ثلاث سنوات.',
      ),
      ListeningQuestion.trueFalse(
        'In der Nähe von Nils kann man Autos ausleihen.',
        correct: true,
        explanation:
            '[[An eurer Ecke stehen zwei Wagen]]: عند زاوية الشارع تماماً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-79',
    levelCode: 'B1',
    kind: ListeningKind.announcement,
    plays: 2,
    titleGerman: 'Im Naturkundemuseum',
    title: 'في متحف الطبيعة',
    lines: [
      DialogueLine(
        'Museum',
        'Verehrte Museumsgäste, in zehn Minuten beginnt im Lichthof unsere Führung zu den Dinosauriern.',
        'زوار المتحف الكرام، تبدأ بعد عشر دقائق في القاعة الزجاجية جولتنا عند الديناصورات.',
      ),
      DialogueLine(
        'Museum',
        'Sie ist im Eintrittspreis enthalten, die Gruppe ist jedoch auf zwanzig Personen begrenzt. Wer zuerst kommt, ist dabei!',
        'هي مشمولة في سعر الدخول، لكن المجموعة محدودة بعشرين شخصاً. من يأتي أوّلاً يشارك!',
      ),
      DialogueLine(
        'Museum',
        'Der Saal mit den Schmetterlingen bleibt heute leider geschlossen, weil dort eine neue Lüftung eingebaut wird.',
        'تبقى قاعة الفراشات اليوم مغلقة للأسف، لأن جهاز تهوية جديداً يُركّب فيها.',
      ),
      DialogueLine(
        'Museum',
        'Für Kinder haben wir am Informationsstand ein Rätselheft. Wer alle Fragen löst, bekommt einen echten kleinen Haifischzahn geschenkt.',
        'للأطفال لدينا كتيّب ألغاز عند مكتب المعلومات. من يحلّ كل الأسئلة يحصل على سنّ قرش صغير حقيقي هدية.',
      ),
      DialogueLine(
        'Museum',
        'Bitte denken Sie daran, dass Essen und Trinken nur im Museumscafé gestattet sind.',
        'تذكّروا من فضلكم أن الأكل والشرب مسموحان في مقهى المتحف فقط.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Die Führung kostet extra.',
        correct: false,
        explanation: '[[Sie ist im Eintrittspreis enthalten]]: [[enthalten]] يعني مشمول.',
      ),
      ListeningQuestion(
        'Was sollte man tun, wenn man mitgehen will?',
        options: [
          'Eine Karte kaufen.',
          'Früh genug da sein.',
          'Sich online anmelden.',
        ],
        answer: 1,
        explanation:
            '[[Wer zuerst kommt, ist dabei]]: لأن عدد الأماكن عشرون فقط.',
      ),
      ListeningQuestion.trueFalse(
        'Die Schmetterlinge kann man heute nicht sehen.',
        correct: true,
        explanation:
            '[[bleibt heute leider geschlossen]]: بسبب أعمال في القاعة.',
      ),
      ListeningQuestion(
        'Was bekommen Kinder, die alles richtig beantworten?',
        options: [
          'Ein Eis im Café.',
          'Ein Rätselheft.',
          'Den Zahn eines Hais.',
        ],
        answer: 2,
        explanation: '[[einen echten kleinen Haifischzahn]]: كتيّب الألغاز يحصل عليه الجميع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-80',
    levelCode: 'B1',
    kind: ListeningKind.discussion,
    plays: 2,
    titleGerman: 'Diskussion: Hunde im Büro',
    title: 'نقاش: الكلاب في المكتب',
    lines: [
      DialogueLine(
        'Frau Petersen',
        'Tag! Ich heiße Wencke Petersen und komme jeden Tag mit meinem Dackel Bruno in die Werbeagentur. Die Kunden fragen inzwischen zuerst nach ihm.',
        'نهاركم سعيد! اسمي فينكه بيترسن، وآتي كل يوم مع كلبي برونو إلى وكالة الإعلانات. صار الزبائن يسألون عنه أوّلاً.',
      ),
      DialogueLine(
        'Herr Haddad',
        'Guten Tag, Rami Haddad, Buchhalter. In meiner Abteilung gab es zwei Hunde, und ich habe eine Allergie. Das war kein Vergnügen.',
        'مرحباً، رامي حداد، محاسب. كان في قسمي كلبان، ولديّ حساسية. لم يكن ذلك ممتعاً.',
      ),
      DialogueLine(
        'Frau Petersen',
        'Oh, das tut mir leid. Bei Allergien muss der Hund natürlich zu Hause bleiben, da gibt es keine Diskussion.',
        'أوه، يؤسفني ذلك. عند الحساسية يجب طبعاً أن يبقى الكلب في البيت، ولا نقاش في ذلك.',
      ),
      DialogueLine(
        'Herr Haddad',
        'Danke, aber ich musste mich trotzdem monatelang rechtfertigen. Niemand will derjenige sein, der den süßen Hund verbietet.',
        'شكراً، لكني اضطررت مع ذلك إلى تبرير نفسي أشهراً. لا أحد يريد أن يكون هو من يمنع الكلب اللطيف.',
      ),
      DialogueLine(
        'Frau Petersen',
        'Mit Bruno gehe ich mittags raus, und oft kommen Kollegen mit. Ohne ihn würden wir alle am Schreibtisch essen.',
        'أخرج مع برونو ظهراً، وكثيراً ما يأتي زملاء معي. لولاه لأكلنا جميعاً عند المكاتب.',
      ),
      DialogueLine(
        'Herr Haddad',
        'Dass Tiere die Stimmung heben, will ich gar nicht bestreiten. Aber ein Hund, der acht Stunden unter einem Tisch liegt, ist doch nicht glücklich!',
        'لا أنكر أبداً أن الحيوانات تحسّن الجوّ. لكن كلباً يستلقي ثماني ساعات تحت طاولة ليس سعيداً!',
      ),
      DialogueLine(
        'Frau Petersen',
        'Allein in der Wohnung wäre er noch trauriger. Und bei uns gibt es klare Regeln: kein Bellen, keine Küche, keine Besprechungen.',
        'وحده في الشقّة سيكون أحزن. وعندنا قواعد واضحة: لا نباح ولا مطبخ ولا اجتماعات.',
      ),
      DialogueLine(
        'Herr Haddad',
        'Mit solchen Regeln und einem Raum ohne Hunde könnte ich leben. Wichtig ist, dass man vorher alle fragt, und zwar anonym.',
        'مع قواعد كهذه وغرفة بلا كلاب أستطيع أن أقبل بالأمر. المهمّ أن يُسأل الجميع قبل ذلك، وبلا ذكر الأسماء.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Tiere sorgen für gute Laune bei der Arbeit.“',
        options: ['Frau Petersen', 'Herr Haddad', 'Beide'],
        answer: 2,
        explanation: '[[Dass Tiere die Stimmung heben, will ich gar nicht bestreiten]]: السيد حداد لا ينكر ذلك، والسيدة بيترسن تعيشه كل يوم.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Wer gegen Hunde ist, hat es im Team nicht leicht.“',
        options: ['Frau Petersen', 'Herr Haddad', 'Beide'],
        answer: 1,
        explanation: '[[musste mich trotzdem monatelang rechtfertigen]]: السيد حداد عاش ذلك بنفسه.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Dank meines Hundes machen wir richtige Pausen.“',
        options: ['Frau Petersen', 'Herr Haddad', 'Beide'],
        answer: 0,
        explanation: '[[Ohne ihn würden wir alle am Schreibtisch essen]]: السيدة بيترسن تخرج مع كلبها ظهراً.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Klare Regeln sind notwendig.“',
        options: ['Frau Petersen', 'Herr Haddad', 'Beide'],
        answer: 2,
        explanation: '[[Mit solchen Regeln und einem Raum ohne Hunde könnte ich leben]]: هي تذكر القواعد، وهو يقبلها.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Den ganzen Tag im Büro zu liegen ist nicht gut für einen Hund.“',
        options: ['Frau Petersen', 'Herr Haddad', 'Beide'],
        answer: 1,
        explanation:
            '[[ist doch nicht glücklich]]: السيد حداد يفكّر في الكلب نفسه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-81',
    levelCode: 'B1',
    kind: ListeningKind.radio,
    plays: 2,
    titleGerman: 'Die letzte Sendung',
    title: 'البرنامج الأخير',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Guten Abend, meine lieben Nachteulen. Heute hören Sie mich zum letzten Mal, denn nach einunddreißig Jahren verabschiede ich mich vom Radio.',
        'مساء الخير يا أحبّائي الساهرين. تسمعونني اليوم للمرّة الأخيرة، فبعد إحدى وثلاثين سنة أودّع الإذاعة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Meine erste Sendung war übrigens ein Desaster: Ich habe zwanzig Minuten lang geredet, ohne das Mikrofon einzuschalten!',
        'بالمناسبة، كان برنامجي الأول كارثة: تكلّمت عشرين دقيقة بلا أن أشغّل الميكروفون!',
      ),
      DialogueLine(
        'Moderatorin',
        'Am schönsten waren Ihre Anrufe. Zwei Hörer haben sich durch diese Sendung kennengelernt und später geheiratet.',
        'أجمل شيء كان مكالماتكم. تعرّف مستمعان على بعضهما من خلال هذا البرنامج وتزوّجا لاحقاً.',
      ),
      DialogueLine(
        'Moderatorin',
        'Langweilig wird mir nicht: Ich ziehe zu meiner Schwester nach Portugal und lerne endlich surfen.',
        'لن أشعر بالملل: سأنتقل إلى أختي في البرتغال وأتعلّم أخيراً ركوب الأمواج.',
      ),
      DialogueLine(
        'Moderatorin',
        'Ab morgen begrüßt Sie hier mein Kollege Deniz. Seien Sie nett zu ihm! Und jetzt kommt das Lied, mit dem alles angefangen hat.',
        'ابتداءً من الغد يستقبلكم هنا زميلي دينيز. كونوا لطفاء معه! والآن الأغنية التي بدأ بها كل شيء.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was war das Problem bei der ersten Sendung?',
        options: [
          'Niemand hat angerufen.',
          'Sie kam zu spät.',
          'Man konnte sie nicht hören.',
        ],
        answer: 2,
        explanation: '[[ohne das Mikrofon einzuschalten]]: تكلّمت عشرين دقيقة ولم يصل صوتها.',
      ),
      ListeningQuestion.trueFalse(
        'Durch die Sendung ist ein Ehepaar entstanden.',
        correct: true,
        explanation: '[[haben sich durch diese Sendung kennengelernt und später geheiratet]]: كانا من المستمعين.',
      ),
      ListeningQuestion(
        'Was hat die Moderatorin vor?',
        options: [
          'Sie zieht ins Ausland.',
          'Sie schreibt ein Buch.',
          'Sie arbeitet beim Fernsehen.',
        ],
        answer: 0,
        explanation: '[[Ich ziehe zu meiner Schwester nach Portugal]]: وتريد أن تتعلّم ركوب الأمواج.',
      ),
      ListeningQuestion.trueFalse(
        'Die Sendung gibt es ab morgen nicht mehr.',
        correct: false,
        explanation: '[[Ab morgen begrüßt Sie hier mein Kollege Deniz]]: يستمرّ البرنامج مع مذيع آخر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-82',
    levelCode: 'B1',
    kind: ListeningKind.lecture,
    plays: 1,
    titleGerman: 'Vortrag: So funktioniert das Gedächtnis',
    title: 'محاضرة: هكذا تعمل الذاكرة',
    lines: [
      DialogueLine(
        'Hirnforscherin',
        'Guten Tag! Bevor wir anfangen, merken Sie sich bitte drei Wörter: Zitrone, Leiter, Mond. Ich frage Sie später danach.',
        'مرحباً! قبل أن نبدأ، احفظوا من فضلكم ثلاث كلمات: ليمونة، سلّم، قمر. سأسألكم عنها لاحقاً.',
      ),
      DialogueLine(
        'Hirnforscherin',
        'Ich bin Hirnforscherin, heiße Olga Brenner, und ja, auch ich suche jeden Morgen meine Brille. Vergessen ist nämlich völlig normal.',
        'أنا باحثة في الدماغ، اسمي أولغا برينر، ونعم، أنا أيضاً أبحث كل صباح عن نظارتي. فالنسيان طبيعي تماماً.',
      ),
      DialogueLine(
        'Hirnforscherin',
        'Unser Gehirn wirft weg, was es für unwichtig hält. Sonst wären wir nach einer Woche verrückt vor lauter Informationen.',
        'دماغنا يرمي ما يظنّه غير مهمّ. وإلا لصرنا بعد أسبوع مجانين من كثرة المعلومات.',
      ),
      DialogueLine(
        'Hirnforscherin',
        'Behalten wird, was mit einem Gefühl oder einem Bild verbunden ist. Stellen Sie sich also vor, wie eine Zitrone auf der Leiter zum Mond klettert!',
        'ما يبقى هو ما يرتبط بشعور أو صورة. تخيّلوا إذن ليمونة تصعد السلّم إلى القمر!',
      ),
      DialogueLine(
        'Hirnforscherin',
        'Für Sprachen heißt das: Lernen Sie Wörter nie als Liste, sondern in lustigen kleinen Geschichten.',
        'ومعنى ذلك في اللغات: لا تتعلّموا الكلمات أبداً كقائمة، بل في قصص صغيرة مضحكة.',
      ),
      DialogueLine(
        'Hirnforscherin',
        'Und schlafen Sie danach! In der Nacht sortiert das Gehirn, was Sie am Tag gelernt haben. So, wie lauteten die drei Wörter?',
        'وناموا بعد ذلك! في الليل يرتّب الدماغ ما تعلّمتموه في النهار. والآن، ما الكلمات الثلاث؟',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt Frau Brenner über das Vergessen?',
        options: [
          'Es ist ein Zeichen von Krankheit.',
          'Es gehört zum Leben.',
          'Es passiert nur älteren Leuten.',
        ],
        answer: 1,
        explanation: '[[Vergessen ist nämlich völlig normal]]: هي أيضاً تنسى مكان نظارتها.',
      ),
      ListeningQuestion(
        'Was macht das Gehirn mit unwichtigen Dingen?',
        options: [
          'Es behält sie nicht.',
          'Es wiederholt sie nachts.',
          'Es macht daraus Bilder.',
        ],
        answer: 0,
        explanation: '[[Unser Gehirn wirft weg, was es für unwichtig hält]]: [[wegwerfen]] يعني الرمي.',
      ),
      ListeningQuestion(
        'Warum erzählt sie von der Zitrone auf der Leiter?',
        options: [
          'Um das Publikum aufzuwecken.',
          'Um zu zeigen, wie Bilder beim Merken helfen.',
          'Um über Ernährung zu sprechen.',
        ],
        answer: 1,
        explanation: '[[was mit einem Gefühl oder einem Bild verbunden ist]]: الصورة تربط الكلمات الثلاث.',
      ),
      ListeningQuestion(
        'Wie soll man neue Wörter lernen?',
        options: [
          'Mit langen Listen.',
          'Durch lautes Lesen.',
          'In kleinen Geschichten.',
        ],
        answer: 2,
        explanation:
            '[[in lustigen kleinen Geschichten]]: القائمة وحدها لا تكفي.',
      ),
      ListeningQuestion(
        'Warum ist Schlaf wichtig?',
        options: [
          'Weil das Gehirn dann ordnet.',
          'Weil man im Traum spricht.',
          'Weil man danach weniger isst.',
        ],
        answer: 0,
        explanation: '[[In der Nacht sortiert das Gehirn, was Sie am Tag gelernt haben]]: [[sortieren]] و[[ordnen]] يعنيان الترتيب.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-83',
    levelCode: 'B1',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Nach der Deutschprüfung',
    title: 'بعد امتحان الألمانية',
    lines: [
      DialogueLine(
        'Romy',
        'Bachir, da kommst du ja endlich! Und, wie war die Prüfung?',
        'بشير، ها أنت أخيراً! كيف كان الامتحان؟',
      ),
      DialogueLine(
        'Bachir',
        'Frag mich in vier Wochen, dann kommt das Ergebnis. Aber ich habe ein gutes Gefühl, außer beim Schreiben.',
        'اسأليني بعد أربعة أسابيع، عندها تأتي النتيجة. لكن لديّ شعور جيد، إلا في الكتابة.',
      ),
      DialogueLine(
        'Romy',
        'Warum? Das hast du doch so oft geübt.',
        'لماذا؟ تدرّبت عليها كثيراً.',
      ),
      DialogueLine(
        'Bachir',
        'Mir ist die Zeit davongelaufen. Beim letzten Text fehlen bestimmt zwanzig Wörter.',
        'لم يكفني الوقت. تنقص بالتأكيد عشرون كلمة في النص الأخير.',
      ),
      DialogueLine(
        'Romy',
        'Das ist nicht so schlimm, wenn der Rest stimmt. Und das Hören? Davor hattest du doch am meisten Angst.',
        'ليس ذلك سيئاً جداً إذا كان الباقي صحيحاً. والاستماع؟ كنت تخاف منه أكثر شيء.',
      ),
      DialogueLine(
        'Bachir',
        'Das lief überraschend gut! Ich habe drei Monate lang jeden Tag eine Aufgabe gemacht, das hat sich ausgezahlt.',
        'سار على نحو جيد لم أتوقّعه! كنت أحلّ كل يوم تمريناً مدّة ثلاثة أشهر، وأعطى ذلك نتيجته.',
      ),
      DialogueLine(
        'Romy',
        'Ich bin stolz auf dich. Weißt du noch, wie du beim ersten Treffen nur „Hallo“ sagen konntest?',
        'أنا فخورة بك. هل تذكر أنك في أول لقاء لم تكن تستطيع أن تقول إلا «مرحباً»؟',
      ),
      DialogueLine(
        'Bachir',
        'Und heute rede ich zu viel! Komm, ich lade dich auf ein Stück Kuchen ein, egal wie es ausgeht.',
        'واليوم أتكلّم أكثر من اللازم! تعالي، أدعوك إلى قطعة كعك، مهما كانت النتيجة.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Bachir kennt sein Ergebnis schon.',
        correct: false,
        explanation: '[[Frag mich in vier Wochen, dann kommt das Ergebnis]]: عليه أن ينتظر شهراً تقريباً.',
      ),
      ListeningQuestion.trueFalse(
        'Beim Schreiben war Bachir nicht schnell genug.',
        correct: true,
        explanation: '[[Mir ist die Zeit davongelaufen]]: تعني أن الوقت انتهى قبل أن يكمل.',
      ),
      ListeningQuestion.trueFalse(
        'Der Hörteil war für Bachir das Schwierigste.',
        correct: false,
        explanation:
            '[[Das lief überraschend gut]]: كان يخاف منه فقط قبل الامتحان.',
      ),
      ListeningQuestion.trueFalse(
        'Bachir hat regelmäßig geübt.',
        correct: true,
        explanation: '[[drei Monate lang jeden Tag eine Aufgabe]]: [[regelmäßig]] يعني بانتظام.',
      ),
      ListeningQuestion.trueFalse(
        'Er lädt Romy nur ein, wenn er bestanden hat.',
        correct: false,
        explanation: '[[egal wie es ausgeht]]: أي مهما كانت النتيجة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b1-84',
    levelCode: 'B1',
    kind: ListeningKind.message,
    plays: 2,
    titleGerman: 'Pssst, eine Überraschung!',
    title: 'اسكتوا، هناك مفاجأة!',
    lines: [
      DialogueLine(
        'Annabell',
        'Hey Walid, Annabell hier. Lösch diese Nachricht bitte sofort nach dem Hören, Greta darf nichts merken!',
        'أهلاً وليد، أنا أنابيل. احذف هذه الرسالة من فضلك فور سماعها، يجب ألا تلاحظ غريتا شيئاً!',
      ),
      DialogueLine(
        'Annabell',
        'Am Freitag wird sie dreißig, und wir organisieren heimlich ein Fest im Garten ihrer Eltern.',
        'ستبلغ الثلاثين يوم الجمعة، ونحن ننظّم سرّاً حفلاً في حديقة والديها.',
      ),
      DialogueLine(
        'Annabell',
        'Du bist der Einzige, dem sie nie misstraut. Könntest du sie um sechs unter irgendeinem Vorwand abholen? Sag zum Beispiel, dein Rad sei kaputt.',
        'أنت الوحيد الذي لا تشكّ فيه أبداً. هل يمكنك أن تأخذها في السادسة بأي حجّة؟ قل مثلاً إن دراجتك معطّلة.',
      ),
      DialogueLine(
        'Annabell',
        'Die anderen Gäste kommen schon um fünf und parken in der Nebenstraße, damit sie die Autos nicht sieht.',
        'يأتي بقية الضيوف منذ الخامسة ويركنون في الشارع الجانبي، حتى لا ترى السيارات.',
      ),
      DialogueLine(
        'Annabell',
        'Für das Geschenk legen wir zusammen, zehn Euro pro Person reichen. Schreib mir, ob du dabei bist, aber nicht in unsere gemeinsame Gruppe!',
        'نجمع المال معاً للهدية، وتكفي عشرة يورو لكل شخص. اكتب لي هل تشارك، لكن ليس في مجموعتنا المشتركة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum soll Walid die Nachricht löschen?',
        options: [
          'Weil sie falsch ist.',
          'Weil sein Speicher voll ist.',
          'Damit Greta nichts erfährt.',
        ],
        answer: 2,
        explanation: '[[Greta darf nichts merken]]: الحفل مفاجأة لها.',
      ),
      ListeningQuestion(
        'Was soll Walid am Freitag tun?',
        options: [
          'Greta zum Fest bringen.',
          'Das Essen vorbereiten.',
          'Den Garten schmücken.',
        ],
        answer: 0,
        explanation: '[[sie um sechs unter irgendeinem Vorwand abholen]]: [[Vorwand]] حجّة ليست السبب الحقيقي.',
      ),
      ListeningQuestion.trueFalse(
        'Die Gäste sollen direkt vor dem Haus parken.',
        correct: false,
        explanation:
            '[[parken in der Nebenstraße]]: حتى لا ترى غريتا سياراتهم.',
      ),
      ListeningQuestion.trueFalse(
        'Die Freunde kaufen zusammen ein Geschenk.',
        correct: true,
        explanation: '[[Für das Geschenk legen wir zusammen]]: [[zusammenlegen]] هنا يعني جمع المال من الجميع.',
      ),
    ],
  ),
];
