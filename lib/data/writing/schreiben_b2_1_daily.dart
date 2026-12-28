import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';

/// بقية مهام B2 (الجزء 1): مهمّة لكل نهار، والأجزاء تتداول.
const schreibenB2Part1Daily = [
  WritingUnit(
    id: 'schreiben-b2-1-04',
    titleGerman: 'Bargeld abschaffen',
    title: 'إلغاء النقود الورقية',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Bargeld abschaffen“.',
      'تكتب مشاركة في منتدى عن موضوع «إلغاء النقود الورقية».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum viele Menschen lieber mit Karte zahlen.',
        'اذكر أسباباً تجعل كثيراً من الناس يفضّلون الدفع بالبطاقة.',
      ),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
      Phrase(
        'Nennen Sie Vorteile dieser anderen Möglichkeiten.',
        'اذكر مزايا هذه الإمكانات الأخرى.',
      ),
    ],
    model: [
      'Immer mehr Cafés nehmen keine Münzen und Scheine mehr an. Ist das ein Fortschritt?',
      'Ich bin gegen eine Abschaffung des Bargelds. Solange nicht jeder ein Konto oder ein Smartphone besitzt, würde man manche Menschen einfach ausschließen, vor allem ältere.',
      'Natürlich verstehe ich, warum so viele lieber mit Karte zahlen. Es geht schneller, man muss kein Kleingeld suchen, und wer seinen Geldbeutel verliert, kann die Karte sofort sperren lassen. Außerdem behält man auf dem Kontoauszug den Überblick.',
      'Statt Bargeld zu verbieten, könnte man jedoch beides anbieten. Jedes Geschäft müsste mindestens eine Kasse für Barzahlung haben, während an den übrigen nur Karten akzeptiert werden.',
      'Diese Lösung hätte mehrere Vorteile: Niemand wird gezwungen, seine Daten preiszugeben, und bei einem Stromausfall könnte man trotzdem Brot kaufen. Auch Kinder lernen mit echten Münzen leichter, was Geld wert ist.',
      'Aus diesen Gründen spreche ich mich für die freie Wahl aus. Wie zahlt ihr am liebsten?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Statt alles zu verbieten, sollte man beides anbieten.',
        distractors: [
          'Statt alles verbieten, sollte man beides anbieten.',
          'Statt alles zu verbieten, man sollte beides anbieten.',
          'Statt dass alles zu verbieten, sollte man beides anbieten.',
        ],
        optionsAreGerman: true,
        explanation: '[[anstatt]] و[[statt]] مع [[zu]] والمصدر عندما يكون الفاعل نفسه: [[statt alles zu verbieten]].',
      ),
    ],
    message: 'Viele Kunden zahlen mit dem Handy, ___ es bequem ist. Ältere Menschen ___ bevorzugen oft Scheine. Deshalb sollte jedes Geschäft beide Möglichkeiten ___.',
    gaps: [
      WritingGap(
        answer: 'weil',
        distractors: ['deshalb', 'trotz'],
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil es bequem ist]].',
      ),
      WritingGap(
        answer: 'hingegen',
        distractors: ['sondern', 'weder'],
        explanation: '[[hingegen]] و[[dagegen]] لمقارنة طرفين مختلفين، داخل جملة رئيسية: [[ältere Menschen hingegen]].',
      ),
      WritingGap(
        answer: 'anbieten',
        distractors: ['anzubieten', 'angeboten'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollte … anbieten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-05',
    titleGerman: 'Schulnoten',
    title: 'العلامات المدرسية',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Schulnoten“.',
      'تكتب مشاركة في منتدى عن موضوع «العلامات المدرسية».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum viele Eltern Noten wichtig finden.',
        'اذكر أسباباً تجعل كثيراً من الآباء يرون العلامات مهمّة.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'An einigen Schulen gibt es in den ersten Jahren keine Noten mehr. Über dieses Modell wird heftig gestritten.',
      'Meiner Ansicht nach sollten Kinder unter zehn Jahren keine Noten bekommen. In diesem Alter lernt man aus Neugier, und genau diese Freude geht durch schlechte Zahlen schnell verloren.',
      'Viele Eltern sehen das anders. Sie möchten wissen, wo ihr Kind im Vergleich zu anderen steht, und fürchten, dass es ohne Druck zu wenig lernt. Außerdem sind Noten leicht zu verstehen.',
      'Allerdings haben Noten einen großen Nachteil: Eine Drei in Deutsch sagt nichts darüber aus, ob ein Kind schlecht liest oder nur zu selten übt. Hinzu kommt die Angst vor Prüfungen.',
      'Eine gute Alternative wären deshalb Gespräche zwischen Lehrkraft, Eltern und Kind. Dort wird beschrieben, was schon gut klappt und woran man noch arbeiten muss. Das kostet zwar Zeit, hilft aber wirklich weiter.',
      'Was meint ihr: Haben euch Noten motiviert oder eher gebremst?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تردّ على حجّة بأسلوب موضوعي؟',
        answer:
            'Zwar sind Noten leicht verständlich, sie erklären jedoch nichts.',
        distractors: [
          'Noten sind verständlich, und deshalb erklären sie nichts.',
          'Noten sind doof, basta.',
          'Nicht nur Noten, sondern erklären sie.',
        ],
        optionsAreGerman: true,
        explanation:
            'الردّ يذكر الحجّة المعاكسة ثم يحدّ منها: [[zwar …, jedoch …]].',
      ),
    ],
    message: 'Kinder lernen besser, ___ sie keine Angst haben. Eine Note zeigt nur das Ergebnis, ___ sie den Weg nicht erklärt. Daher wäre ein Gespräch oft ___ als eine Zahl.',
    gaps: [
      WritingGap(
        answer: 'wenn',
        distractors: ['wann', 'ob'],
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[wenn sie keine Angst haben]].',
      ),
      WritingGap(
        answer: 'wobei',
        distractors: ['trotz', 'um'],
        explanation: 'أداة الربط هذه تفتح جملة فرعية، والفعل المصرّف في آخرها: [[wobei sie den Weg nicht erklärt]].',
      ),
      WritingGap(
        answer: 'hilfreicher',
        distractors: ['hilfreich', 'am hilfreichsten'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[hilfreicher als]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-06',
    titleGerman: 'Hausaufgaben',
    title: 'الواجبات المنزلية',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Hausaufgaben“.',
      'تكتب مشاركة في منتدى عن موضوع «الواجبات المنزلية».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Probleme, die zu Hause entstehen können.',
        'اذكر مشكلات قد تنشأ في البيت.',
      ),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Nach sechs Stunden Unterricht noch einmal zwei Stunden am Schreibtisch: Für viele Schüler ist das normal. Muss das wirklich sein?',
      'Ich finde, dass Hausaufgaben sinnvoll sein können, aber nicht in dieser Menge. Wer abends erschöpft ist, lernt kaum noch etwas.',
      'Ein Vorteil ist sicherlich, dass Kinder lernen, selbstständig zu arbeiten und sich ihre Zeit einzuteilen. Vokabeln oder das Einmaleins muss man außerdem üben, sonst vergisst man sie.',
      'Zu Hause entstehen jedoch oft Konflikte. Manche Eltern können nicht helfen, weil sie arbeiten oder den Stoff selbst nicht verstehen. Andere machen die Aufgaben gleich selbst, was niemandem nützt. So werden die Unterschiede zwischen den Familien immer größer.',
      'Deshalb schlage ich vor, die Aufgaben in der Schule zu erledigen, und zwar in einer betreuten Stunde am Nachmittag. Dort könnten ältere Schüler den jüngeren helfen, und danach wäre wirklich Feierabend.',
      'Alles in allem gilt für mich: lieber wenig und gut als viel und müde.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Je weniger Druck es gibt, desto lieber lernen Kinder.',
        distractors: [
          'Je weniger Druck gibt es, desto lieber lernen Kinder.',
          'Je weniger Druck es gibt, desto lieber Kinder lernen.',
          'Je wenig Druck es gibt, desto gern lernen Kinder.',
        ],
        optionsAreGerman: true,
        explanation: '[[je]] مع المقارنة ثم [[desto]] مع المقارنة: [[je weniger …, desto lieber]].',
      ),
    ],
    message: 'Viele Eltern haben keine Zeit, ihren Kindern ___ helfen. Die Aufgaben sollten daher in der Schule ___ werden. Das wäre ___ für alle gerechter.',
    gaps: [
      WritingGap(
        answer: 'zu',
        distractors: ['um', 'für'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[keine Zeit, … zu helfen]].',
      ),
      WritingGap(
        answer: 'erledigt',
        distractors: ['erledigen', 'erledigend'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollten … erledigt werden]].',
      ),
      WritingGap(
        answer: 'meiner Meinung nach',
        distractors: ['meine Meinung nach', 'nach meine Meinung'],
        explanation: '[[nach]] بعد الكلمة مع [[Dativ]]، ثم الفعل في المكان الثاني: [[meiner Meinung nach]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-07',
    titleGerman: 'Ein autofreies Stadtzentrum',
    title: 'مركز مدينة بلا سيارات',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Ein autofreies Stadtzentrum“.',
      'تكتب مشاركة في منتدى عن موضوع «مركز مدينة بلا سيارات».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Personen, für die das schwierig wäre.',
        'اذكر أشخاصاً يصعب عليهم ذلك.',
      ),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Stellt euch vor, ihr geht durch die Innenstadt und hört nur Stimmen, Schritte und Fahrradklingeln. In manchen Städten ist das bereits Wirklichkeit.',
      'Ich halte autofreie Zentren für eine hervorragende Idee, denn der Platz in der Stadt ist knapp und sollte den Menschen gehören, nicht parkenden Autos.',
      'Die Vorteile liegen auf der Hand: Die Luft wird sauberer, Kinder können sicherer unterwegs sein, und die Cafés stellen mehr Tische nach draußen. Davon profitieren am Ende auch viele Geschäfte.',
      'Für einige Gruppen wäre die Umstellung allerdings schwierig. Ich denke dabei an Menschen mit Behinderung, an Handwerker mit schwerem Werkzeug und an Familien, die außerhalb wohnen und kaum Busverbindungen haben.',
      'Aus diesem Grund müsste man Ausnahmen erlauben und gleichzeitig große Parkplätze am Stadtrand bauen, von denen alle fünf Minuten ein kostenloser Bus fährt.',
      'Wenn beides zusammenkommt, wird meiner Meinung nach kaum jemand die Autos vermissen. Wie ist das bei euch in der Stadt?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تصلح مقدّمة؟',
        answer: 'Immer mehr Städte sperren ihr Zentrum für Autos.',
        distractors: [
          'Deshalb bin ich insgesamt dafür.',
          'Ein weiterer Nachteil ist der Weg zur Arbeit.',
          'Zusammenfassend überwiegen die Vorteile.',
        ],
        optionsAreGerman: true,
        explanation:
            'المقدّمة تعرض الموضوع قبل الحجج: [[Immer mehr Städte …]].',
      ),
    ],
    message: 'In der Innenstadt soll es weniger Verkehr ___. Handwerker, ___ schweres Werkzeug transportieren, brauchen eine Ausnahme. Am Stadtrand könnten Parkplätze gebaut ___.',
    gaps: [
      WritingGap(
        answer: 'geben',
        distractors: ['gegeben', 'gibt'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[soll … geben]].',
      ),
      WritingGap(
        answer: 'die',
        distractors: ['der', 'denen'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[Handwerker, die … transportieren]].',
      ),
      WritingGap(
        answer: 'werden',
        distractors: ['worden', 'wird'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[könnten … gebaut werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-08',
    titleGerman: 'Selbstbedienungskassen',
    title: 'صناديق الدفع الذاتي',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Selbstbedienungskassen“.',
      'تكتب مشاركة في منتدى عن موضوع «صناديق الدفع الذاتي».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum Supermärkte solche Kassen einführen.',
        'اذكر أسباباً تجعل المتاجر تدخل هذه الصناديق.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'In meinem Supermarkt stehen seit Kurzem acht Kassen, an denen man seine Einkäufe selbst scannt. Personal sieht man dort kaum noch.',
      'Ich persönlich benutze sie nur, wenn ich wenig gekauft habe. Bei einem vollen Wagen wird es schnell kompliziert, und irgendwann blinkt ein rotes Licht.',
      'Für die Supermärkte lohnt sich die Technik offensichtlich. Sie finden immer schwerer Personal, sparen Kosten und können länger öffnen. Auch viele junge Kunden freuen sich, weil die Schlange kürzer ist.',
      'Man sollte aber die Nachteile nicht vergessen. Es gehen Arbeitsplätze verloren, und mancher ältere Mensch verliert das einzige Gespräch des Tages. Außerdem machen wir Kunden plötzlich kostenlos die Arbeit, ohne dass die Preise sinken.',
      'Eine andere Möglichkeit haben Geschäfte in den Niederlanden ausprobiert: eine besonders langsame Kasse, an der man sich in Ruhe unterhalten darf.',
      'So etwas wünsche ich mir auch bei uns, und zwar neben den Automaten. Was haltet ihr davon?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Man arbeitet mit, ohne dass die Preise sinken.',
        distractors: [
          'Man arbeitet mit, ohne dass sinken die Preise.',
          'Man arbeitet mit, ohne die Preise sinken.',
          'Man arbeitet mit, ohne dass die Preise zu sinken.',
        ],
        optionsAreGerman: true,
        explanation: 'أداة الربط هذه تفتح جملة فرعية، والفعل المصرّف في آخرها: [[ohne dass die Preise sinken]].',
      ),
    ],
    message: 'Die neuen Kassen sind praktisch, ___ man wenig kauft. Viele Kunden kommen damit gut ___. Trotzdem würde ich ___ Personal vermissen.',
    gaps: [
      WritingGap(
        answer: 'sofern',
        distractors: ['trotz', 'sondern'],
        explanation: '[[sofern]] و[[falls]] للشرط، والفعل في آخر الجملة: [[sofern man wenig kauft]].',
      ),
      WritingGap(
        answer: 'zurecht',
        distractors: ['zurück', 'zusammen'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[sie kommen … zurecht]].',
      ),
      WritingGap(
        answer: 'das',
        distractors: ['dem', 'des'],
        explanation: 'أداة المحايد لا تتغيّر في [[Akkusativ]]: [[das Personal vermissen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-09',
    titleGerman: 'Nachtzug statt Flugzeug',
    title: 'القطار الليلي بدل الطائرة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Nachtzug statt Flugzeug“.',
      'تكتب مشاركة في منتدى عن موضوع «القطار الليلي بدل الطائرة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum Nachtzüge wieder beliebt werden.',
        'اذكر أسباب عودة شعبية القطارات الليلية.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Abends in Hamburg einsteigen und morgens in Wien frühstücken: Nachtzüge sind plötzlich wieder da.',
      'Ich bin ein großer Fan davon. Für Strecken bis tausend Kilometer halte ich sie für die beste Art zu reisen, denn man verliert keinen Tag und spart eine Hotelnacht.',
      'Dass sie wieder beliebter werden, hat verschiedene Gründe. Viele Reisende möchten aus Rücksicht auf das Klima weniger fliegen. Andere haben genug von langen Kontrollen am Flughafen. Und schließlich ist es ein kleines Abenteuer, im Bett durch die Alpen zu fahren.',
      'Leider gibt es auch Nachteile. Die Tickets sind oft teurer als ein Billigflug, und wer einen leichten Schlaf hat, steigt morgens müde aus. Außerdem sind die Plätze Monate vorher ausgebucht.',
      'Damit mehr Menschen umsteigen, müsste Fliegen teurer und die Bahn billiger werden. Mit den Einnahmen könnte man neue Schlafwagen kaufen.',
      'Ich jedenfalls habe für den Sommer schon reserviert. Seid ihr schon einmal im Zug aufgewacht?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Damit mehr Leute umsteigen, müssen die Preise sinken.',
        distractors: [
          'Damit mehr Leute umsteigen, die Preise müssen sinken.',
          'Um mehr Leute umsteigen, müssen die Preise sinken.',
          'Damit steigen mehr Leute um, müssen die Preise sinken.',
        ],
        optionsAreGerman: true,
        explanation: 'الهدف مع فاعل آخر: [[damit]] والفعل المصرّف في الآخر: [[damit mehr Leute umsteigen]].',
      ),
    ],
    message: 'Wer nachts reist, spart ___ Geld für ein Hotel. Die Wagen sind allerdings ___ ausgebucht. Ich würde mir wünschen, dass es mehr Verbindungen ___.',
    gaps: [
      WritingGap(
        answer: 'sich',
        distractors: ['ihn', 'einander'],
        explanation: 'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[wer reist, spart sich]].',
      ),
      WritingGap(
        answer: 'häufig',
        distractors: ['häufige', 'häufiger als'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[sind … ausgebucht]].',
      ),
      WritingGap(
        answer: 'gäbe',
        distractors: ['geben', 'gab'],
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[dass es mehr … gäbe]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-10',
    titleGerman: 'Unbezahlte Praktika',
    title: 'التدريب بلا أجر',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Unbezahlte Praktika“.',
      'تكتب مشاركة في منتدى عن موضوع «التدريب بلا أجر».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum junge Leute trotzdem solche Praktika machen.',
        'اذكر أسباباً تجعل الشباب يقومون بهذا التدريب رغم ذلك.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Schlagen Sie sinnvolle Regeln vor.', 'اقترح قواعد مفيدة.'),
    ],
    model: [
      'Drei Monate Vollzeit, keine Bezahlung, dafür „wertvolle Erfahrungen“: Solche Anzeigen lese ich jede Woche.',
      'Ich halte das für unfair. Wer arbeitet, sollte Geld bekommen, auch wenn er noch lernt.',
      'Trotzdem bewerben sich viele junge Leute. Sie hoffen auf Kontakte und auf ein gutes Zeugnis, denn selbst für Einstiegsstellen wird heute Erfahrung verlangt. In manchen Studiengängen ist ein Praktikum sogar Pflicht.',
      'Die Folgen sind bedenklich. Nur wer Eltern hat, die Miete und Essen bezahlen, kann sich ein solches Praktikum leisten. Alle anderen müssen verzichten, obwohl sie vielleicht talentierter wären. Auf diese Weise verlieren am Ende auch die Firmen gute Leute.',
      'Deshalb brauchen wir klare Regeln: Praktika, die länger als vier Wochen dauern, sollten bezahlt werden. Zusätzlich müsste jeder Praktikant eine feste Ansprechperson haben, damit er nicht nur Kaffee kocht.',
      'Ich selbst habe einmal zwei Monate lang Akten sortiert und dabei wenig gelernt. Habt ihr bessere Erfahrungen gemacht?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تناسب نقاشاً موضوعياً؟',
        answer: 'Diese Praxis benachteiligt Bewerber mit wenig Geld.',
        distractors: [
          'Die Chefs sind doch alle Geizhälse!',
          'Voll unfair, ey, so ein Mist.',
          'Wer das macht, ist selbst schuld und dumm.',
        ],
        optionsAreGerman: true,
        explanation: 'النص الموضوعي يعلّل بهدوء، بلا كلمات عامّية ولا إهانة: [[Diese Praxis benachteiligt …]].',
      ),
    ],
    message: 'Viele Betriebe bieten Praktika an, für ___ sie nichts bezahlen. Wer keine reichen Eltern hat, muss darauf ___. Ein Mindestlohn würde dieses Problem ___.',
    gaps: [
      WritingGap(
        answer: 'die',
        distractors: ['der', 'denen'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[Praktika, für die]].',
      ),
      WritingGap(
        answer: 'verzichten',
        distractors: ['verzichtet', 'zu verzichten'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[muss … verzichten]].',
      ),
      WritingGap(
        answer: 'lösen',
        distractors: ['gelöst', 'zu lösen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[würde … lösen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-11',
    titleGerman: 'Duzen am Arbeitsplatz',
    title: 'رفع الكلفة في العمل',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Duzen am Arbeitsplatz“.',
      'تكتب مشاركة في منتدى عن موضوع «رفع الكلفة في العمل».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Situationen, in denen das „Sie“ besser passt.',
        'اذكر مواقف تكون فيها صيغة المخاطبة الرسمية أنسب.',
      ),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      '„Hallo, ich bin die Petra“, sagte meine neue Chefin am ersten Tag. Ich war so überrascht, dass ich meinen eigenen Namen vergaß.',
      'Inzwischen finde ich es gut, wenn sich Kollegen duzen. In meinem Team fällt es dadurch leichter, Fragen zu stellen oder einen Fehler zuzugeben.',
      'Ein weiterer Vorteil ist, dass sich neue Mitarbeiter schneller dazugehörig fühlen. Gerade in internationalen Firmen, in denen Englisch gesprochen wird, wirkt das „Sie“ manchmal fremd.',
      'Dennoch gibt es Situationen, in denen Abstand hilft. In einem Gespräch über das Gehalt oder bei einem Streit fällt es mit „Sie“ leichter, sachlich zu bleiben. Auch gegenüber Kunden und Patienten halte ich es für respektvoller.',
      'Am besten wäre es daher, wenn jede Abteilung gemeinsam entscheidet und niemand dazu gedrängt wird. Wer lieber gesiezt werden möchte, sollte das ohne Erklärung sagen dürfen.',
      'Entscheidend ist ohnehin nicht das Wort, sondern der Ton. Wie macht ihr das bei der Arbeit?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wichtig ist nicht das Wort, sondern der Ton.',
        distractors: [
          'Wichtig ist nicht das Wort, aber der Ton.',
          'Wichtig ist kein Wort, sondern Ton der.',
          'Wichtig nicht ist das Wort, sondern der Ton.',
        ],
        optionsAreGerman: true,
        explanation: '[[nicht … sondern]] تصحّح المعلومة: [[nicht das Wort, sondern der Ton]].',
      ),
    ],
    message: 'In vielen Firmen ist es üblich, ___ zu duzen. Mir fällt es dadurch leichter, um Hilfe zu ___. Bei Konflikten kann ein wenig Abstand ___ nützlich sein.',
    gaps: [
      WritingGap(
        answer: 'sich',
        distractors: ['sie', 'ihn'],
        explanation: 'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[es ist üblich, sich zu duzen]].',
      ),
      WritingGap(
        answer: 'bitten',
        distractors: ['fragen', 'sagen'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[um Hilfe bitten]].',
      ),
      WritingGap(
        answer: 'dagegen',
        distractors: ['sondern', 'weil'],
        explanation: '[[hingegen]] و[[dagegen]] لمقارنة طرفين مختلفين، داخل جملة رئيسية: [[Abstand kann dagegen …]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-12',
    titleGerman: 'Mit Freunden alt werden',
    title: 'الشيخوخة مع الأصدقاء',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Mit Freunden alt werden“.',
      'تكتب مشاركة في منتدى عن موضوع «الشيخوخة مع الأصدقاء».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum immer mehr ältere Menschen so wohnen möchten.',
        'اذكر أسباباً تجعل عدداً متزايداً من كبار السنّ يريدون هذا السكن.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Eine Wohngemeinschaft verbindet man meistens mit Studenten und schmutzigem Geschirr. Doch auch Siebzigjährige ziehen heute zusammen.',
      'Mir gefällt diese Idee sehr. Ich könnte mir gut vorstellen, später mit drei oder vier Freunden in einem Haus zu leben, statt allein vor dem Fernseher zu sitzen.',
      'Für viele ältere Menschen ist vor allem die Einsamkeit ein Grund. Die Kinder wohnen oft weit weg, der Partner ist vielleicht gestorben. In einer Gemeinschaft ist immer jemand da, man teilt sich die Kosten und kann einander im Alltag unterstützen.',
      'Leicht ist das Zusammenleben allerdings nicht. Wer vierzig Jahre lang seine Gewohnheiten hatte, möchte sie ungern aufgeben. Außerdem stellt sich die Frage, was passiert, wenn jemand viel Pflege braucht.',
      'Darum sollte man früh genug darüber sprechen und alles schriftlich festhalten. Hilfreich wären auch Beratungsstellen, die beim Umbau und bei Verträgen helfen.',
      'Könntet ihr euch so ein Leben vorstellen?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich könnte mir vorstellen, mit Freunden zu wohnen.',
        distractors: [
          'Ich könnte mich vorstellen, mit Freunden zu wohnen.',
          'Ich könnte mir vorstellen, mit Freunden wohnen.',
          'Ich könnte mir vorstellen, mit Freunde zu wohnen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[sich vorstellen, … zu wohnen]].',
      ),
    ],
    message: 'Im Alter möchte ich nicht allein leben, ___ mit Freunden. So kann man ___ gegenseitig helfen. Vorher sollte man aber klären, ___ die Kosten übernimmt.',
    gaps: [
      WritingGap(
        answer: 'sondern',
        distractors: ['aber', 'denn'],
        explanation: '[[nicht … sondern]] تصحّح المعلومة: [[nicht allein, sondern mit Freunden]].',
      ),
      WritingGap(
        answer: 'sich',
        distractors: ['ihnen', 'einen'],
        explanation: 'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[man kann sich … helfen]].',
      ),
      WritingGap(
        answer: 'wer',
        distractors: ['wen', 'wem'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[klären, wer … übernimmt]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-13',
    titleGerman: 'Elternzeit für Väter',
    title: 'إجازة الأبوّة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Elternzeit für Väter“.',
      'تكتب مشاركة في منتدى عن موضوع «إجازة الأبوّة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum viele Väter nur kurz zu Hause bleiben.',
        'اذكر أسباباً تجعل كثيراً من الآباء يبقون في البيت مدّة قصيرة فقط.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Mein Schwager ist nach der Geburt seiner Tochter sieben Monate zu Hause geblieben. Seine Kollegen haben ihn ausgelacht, heute beneiden sie ihn.',
      'Ich bin der Meinung, dass sich beide Eltern die erste Zeit teilen sollten. Ein Kind braucht nicht nur eine Bezugsperson.',
      'Viele Väter nehmen aber nur zwei Monate frei. Meistens verdienen sie mehr als die Mutter, sodass der Familie viel Geld fehlen würde. Manche haben zudem Angst, dass ihr Chef sie für wenig ehrgeizig hält.',
      'Die Folgen spüren vor allem die Frauen: Sie arbeiten jahrelang in Teilzeit, machen seltener Karriere und bekommen später weniger Rente. Den Vätern wiederum fehlen gemeinsame Erinnerungen, die man nicht nachholen kann.',
      'Eine Lösung wäre, dass ein Teil der Elternzeit verfällt, wenn ihn nur ein Elternteil nutzt. In Schweden funktioniert das seit Langem.',
      'Wichtig ist außerdem, dass Vorgesetzte mit gutem Beispiel vorangehen. Wie wird das in eurer Heimat gehandhabt?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعرض مثالاً؟',
        answer: 'In Schweden etwa bleiben viele Väter monatelang zu Hause.',
        distractors: [
          'Daraus folgt, dass Väter arbeiten müssen.',
          'Ich bin ganz anderer Ansicht als du.',
          'Abschließend möchte ich danken.',
        ],
        optionsAreGerman: true,
        explanation: 'المثال يوضّح الفكرة بحالة محدّدة: [[in Schweden etwa]].',
      ),
    ],
    message: 'Viele Väter fürchten, ___ ihre Karriere darunter leidet. Ein höheres Elterngeld ___ ihnen diese Sorge nehmen. Am Ende profitieren sowohl die Kinder ___ die Eltern.',
    gaps: [
      WritingGap(
        answer: 'dass',
        distractors: ['das', 'ob'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[fürchten, dass …]].',
      ),
      WritingGap(
        answer: 'könnte',
        distractors: ['konnte', 'gekonnt'],
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[könnte … nehmen]].',
      ),
      WritingGap(
        answer: 'als auch',
        distractors: ['oder', 'sondern'],
        explanation: 'أداة الربط من جزأين، ولكل جزء أول جزؤه الثاني: [[sowohl … als auch]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-14',
    titleGerman: 'Ein Tag ohne Handy',
    title: 'يوم بلا هاتف',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Ein Tag ohne Handy“.',
      'تكتب مشاركة في منتدى عن موضوع «يوم بلا هاتف».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum das vielen Menschen schwerfällt.',
        'اذكر أسباباً تجعل ذلك صعباً على كثير من الناس.',
      ),
      Phrase('Berichten Sie von eigenen Erfahrungen.', 'احكِ عن تجاربك.'),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Laut einer Umfrage schauen wir über achtzigmal am Tag auf unser Handy. Würden wir einen einzigen Tag ohne aushalten?',
      'Ich bin überzeugt, dass uns regelmäßige Pausen guttun. Wer ständig erreichbar ist, kommt nie richtig zur Ruhe.',
      'Schwer fällt es uns vor allem, weil das Gerät so vieles gleichzeitig ist: Wecker, Kalender, Stadtplan und Fotoapparat. Dazu kommt die Sorge, eine wichtige Nachricht zu verpassen. Die Apps sind außerdem so gemacht, dass man möglichst lange bleibt.',
      'Im letzten Monat habe ich es selbst versucht. Am Vormittag war ich nervös und griff ständig in die leere Tasche. Nachmittags habe ich dann ein halbes Buch gelesen und mich beim Bäcker mit Fremden unterhalten. Verpasst habe ich nur zwei Werbeanrufe.',
      'Ganz verzichten muss man natürlich nicht. Ich schlage vor, das Handy sonntags bis 18 Uhr in eine Schublade zu legen und Freunden vorher Bescheid zu sagen.',
      'Wer macht mit und berichtet hier?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mir fällt es schwer, das Handy auszuschalten.',
        distractors: [
          'Mir fällt es schwer, das Handy zu ausschalten.',
          'Ich falle es schwer, das Handy auszuschalten.',
          'Mir fällt es schwer, das Handy ausschalten.',
        ],
        optionsAreGerman: true,
        explanation:
            'مع الفعل المنفصل تأتي [[zu]] بين الجزأين: [[auszuschalten]].',
      ),
    ],
    message: 'Am Anfang war ich nervös, ___ mir das Gerät fehlte. Nach ein paar Stunden habe ich mich daran ___. Jetzt lege ich es jeden Sonntag in ___ Schublade.',
    gaps: [
      WritingGap(
        answer: 'da',
        distractors: ['dann', 'damit'],
        explanation: 'أداة الربط هذه تفتح جملة فرعية، والفعل المصرّف في آخرها: [[da mir das Gerät fehlte]].',
      ),
      WritingGap(
        answer: 'gewöhnt',
        distractors: ['gewohnt', 'gewöhnlich'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ich habe mich … gewöhnt]].',
      ),
      WritingGap(
        answer: 'die',
        distractors: ['der', 'den'],
        explanation: 'مع المكان ([[wo?]]) يأتي [[Dativ]]، ومع الاتجاه ([[wohin?]]) يأتي [[Akkusativ]]: [[in die Schublade legen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-15',
    titleGerman: 'Billige Mode',
    title: 'الموضة الرخيصة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Billige Mode“.',
      'تكتب مشاركة في منتدى عن موضوع «الموضة الرخيصة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum so viel billige Kleidung gekauft wird.',
        'اذكر أسباب شراء هذا القدر من الملابس الرخيصة.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Ein T-Shirt für drei Euro kostet weniger als ein Stück Kuchen. Da stimmt doch etwas nicht!',
      'Ich finde, wir kaufen viel zu viel Kleidung und denken zu wenig darüber nach, wer sie genäht hat.',
      'Verständlich ist es trotzdem. Nicht jeder kann sich teure Marken leisten, und Kinder wachsen schnell. Außerdem zeigen uns soziale Medien jede Woche einen neuen Trend, sodass die Hose vom Frühling im Herbst schon alt wirkt.',
      'Die Folgen tragen andere: Näherinnen arbeiten für sehr wenig Geld, Flüsse werden durch Farben verschmutzt, und bei uns landen Tonnen kaum getragener Kleidung im Müll.',
      'Dabei gibt es genug Alternativen. Man kann gebrauchte Sachen kaufen, mit Freundinnen tauschen oder einen Pullover flicken lassen. Meine beste Jacke habe ich für zwölf Euro auf dem Flohmarkt gefunden.',
      'Es geht nicht darum, nie wieder etwas Neues zu kaufen. Aber vor jedem Kauf könnten wir uns fragen: Werde ich das dreißigmal tragen? Wie haltet ihr das?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تناسب نقاشاً موضوعياً؟',
        answer: 'Der niedrige Preis hat für andere Menschen hohe Kosten.',
        distractors: [
          'Wer billig kauft, ist ein schlechter Mensch.',
          'Ist mir doch egal, Hauptsache günstig.',
          'Diese Läden sind echt das Letzte.',
        ],
        optionsAreGerman: true,
        explanation: 'النص الموضوعي يعلّل بهدوء، بلا كلمات عامّية ولا إهانة: [[Der niedrige Preis hat …]].',
      ),
    ],
    message: 'Kleidung wird oft nur wenige Male ___. Danach landet sie im Müll, ___ der Umwelt schadet. Besser wäre es, gute Stücke ___ zu lassen.',
    gaps: [
      WritingGap(
        answer: 'getragen',
        distractors: ['tragen', 'trug'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[wird … getragen]].',
      ),
      WritingGap(
        answer: 'was',
        distractors: ['das', 'welche'],
        explanation: 'الضمير [[was]] يعود على الجملة السابقة كلها: [[im Müll, was … schadet]].',
      ),
      WritingGap(
        answer: 'reparieren',
        distractors: ['repariert', 'zu reparieren'],
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[reparieren lassen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-16',
    titleGerman: 'E-Scooter in der Stadt',
    title: 'الدرّاجات الكهربائية الصغيرة في المدينة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „E-Scooter in der Stadt“.',
      'تكتب مشاركة في منتدى عن موضوع «الدرّاجات الكهربائية الصغيرة في المدينة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Probleme, die dadurch entstehen.',
        'اذكر المشكلات الناتجة عن ذلك.',
      ),
      Phrase('Schlagen Sie sinnvolle Regeln vor.', 'اقترح قواعد مفيدة.'),
    ],
    model: [
      'Sie liegen auf Gehwegen, in Büschen und manchmal sogar im Fluss: An E-Scootern scheiden sich die Geister.',
      'Ich habe nichts gegen die Roller, wohl aber gegen die Art, wie sie benutzt werden. Mit etwas mehr Ordnung könnten sie nützlich sein.',
      'Für kurze Strecken, etwa von der Haltestelle nach Hause, sind sie nämlich praktisch. Man steht nicht im Stau, macht kaum Lärm und braucht keinen Parkplatz.',
      'Leider werden sie oft mitten auf dem Weg abgestellt. Für blinde Menschen oder Eltern mit Kinderwagen ist das gefährlich. Hinzu kommen viele Unfälle, weil manche zu zweit oder nach dem Feiern fahren. Und umweltfreundlich sind Geräte, die nach einem Jahr kaputt sind, sicher nicht.',
      'Meiner Meinung nach sollten die Roller nur auf festen Plätzen zurückgegeben werden dürfen. Wer sie woanders stehen lässt, müsste weiterzahlen. Ein Helm sollte außerdem Pflicht sein.',
      'Unter diesen Bedingungen würde ich sie behalten. Seid ihr auch dieser Ansicht?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wer den Roller falsch abstellt, muss weiterzahlen.',
        distractors: [
          'Wer den Roller falsch abstellt, der weiterzahlen muss.',
          'Wer stellt den Roller falsch ab, muss weiterzahlen.',
          'Wer den Roller falsch abstellt, muss zu weiterzahlen.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[wer …, muss]].',
      ),
    ],
    message: 'Die Roller dürfen nicht mehr überall ___ werden. ___ sie den Weg blockieren, muss der Fahrer eine Strafe zahlen. Das ist besonders für blinde Menschen ___ Bedeutung.',
    gaps: [
      WritingGap(
        answer: 'abgestellt',
        distractors: ['abstellen', 'abzustellen'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[dürfen … abgestellt werden]].',
      ),
      WritingGap(
        answer: 'Falls',
        distractors: ['Obwohl', 'Damit'],
        explanation: '[[sofern]] و[[falls]] للشرط، والفعل في آخر الجملة: [[falls sie … blockieren]].',
      ),
      WritingGap(
        answer: 'von',
        distractors: ['mit', 'zu'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[von Bedeutung sein]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-17',
    titleGerman: 'Geschäfte am Sonntag öffnen',
    title: 'فتح المتاجر يوم الأحد',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Geschäfte am Sonntag öffnen“.',
      'تكتب مشاركة في منتدى عن موضوع «فتح المتاجر يوم الأحد».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum sich manche Kunden das wünschen.',
        'اذكر أسباباً تجعل بعض الزبائن يتمنّون ذلك.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Sonntag, elf Uhr, keine Milch im Haus: Wer in Deutschland lebt, kennt dieses Problem. Sollten die Läden deshalb immer öffnen?',
      'Nein, finde ich. Ein gemeinsamer freier Tag ist etwas Besonderes, und wir würden ihn erst vermissen, wenn er weg wäre.',
      'Natürlich kann ich verstehen, dass sich manche etwas anderes wünschen. Wer die ganze Woche lang arbeitet, hat nur am Wochenende Zeit und möchte samstags nicht in der Schlange stehen. Touristen wundern sich ebenfalls über leere Einkaufsstraßen.',
      'Den Preis dafür würden aber die Verkäuferinnen und Verkäufer bezahlen. Viele von ihnen haben Familie und verdienen ohnehin wenig. Kleine Geschäfte könnten sich das zusätzliche Personal zudem kaum leisten.',
      'Als Kompromiss schlage ich vor, vier oder fünf Sonntage im Jahr zu erlauben. Für Notfälle gibt es außerdem Bahnhöfe, Tankstellen und nette Nachbarn.',
      'Bei denen habe ich übrigens auch meine Milch bekommen. Und wie seht ihr das?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تردّ على حجّة بأسلوب موضوعي؟',
        answer: 'Das mag bequem sein, belastet jedoch das Personal.',
        distractors: [
          'Das ist bequem, also belastet es das Personal nicht.',
          'Bequem ist bequem, fertig.',
          'Außerdem ist es auch bequem für alle.',
        ],
        optionsAreGerman: true,
        explanation: 'الردّ يذكر الحجّة المعاكسة ثم يحدّ منها: [[das mag … sein, … jedoch]].',
      ),
    ],
    message: 'Der Sonntag ist für viele Familien der einzige Tag, ___ alle frei haben. Das Personal müsste ___ auf diese Zeit verzichten. Ein paar Ausnahmen im Jahr halte ich ___ für vertretbar.',
    gaps: [
      WritingGap(
        answer: 'an dem',
        distractors: ['in dem', 'auf den'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[der Tag, an dem]].',
      ),
      WritingGap(
        answer: 'sonst',
        distractors: ['ob', 'bevor'],
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[das Personal müsste sonst]].',
      ),
      WritingGap(
        answer: 'jedoch',
        distractors: ['sondern', 'obwohl'],
        explanation: 'الردّ يذكر الحجّة المعاكسة ثم يحدّ منها: [[halte ich jedoch für]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-18',
    titleGerman: 'Haustiere im Büro',
    title: 'الحيوانات الأليفة في المكتب',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Haustiere im Büro“.',
      'تكتب مشاركة في منتدى عن موضوع «الحيوانات الأليفة في المكتب».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Gründe, warum einige Kollegen dagegen sein könnten.',
        'اذكر أسباباً قد تجعل بعض الزملاء يعارضون ذلك.',
      ),
      Phrase('Schlagen Sie sinnvolle Regeln vor.', 'اقترح قواعد مفيدة.'),
    ],
    model: [
      'In der Firma meiner Schwester arbeitet Balu mit. Er ist fünf Jahre alt, hat vier Beine und kann keine Tabellen lesen.',
      'Ich bin dafür, Hunde im Büro grundsätzlich zu erlauben, solange alle im Team einverstanden sind.',
      'Studien zeigen, dass die Anwesenheit von Tieren Stress reduziert. Außerdem macht jeder, der mit dem Hund hinausgeht, automatisch eine gesunde Pause. Und Kollegen, die sonst kaum miteinander reden, treffen sich plötzlich am Hundekorb.',
      'Trotzdem muss man Rücksicht nehmen. Manche reagieren allergisch, andere hatten als Kind ein schlechtes Erlebnis und fürchten sich. Auch bei wichtigen Telefonaten kann lautes Bellen ziemlich stören.',
      'Sinnvoll finde ich deshalb feste Regeln: höchstens ein Hund pro Raum, ein ruhiger Platz und eine Probewoche. Beschwert sich jemand, muss der Hund zu Hause bleiben, und zwar ohne Diskussion.',
      'Unter diesen Voraussetzungen überwiegen für mich die Vorteile. Gibt es in eurer Firma auch solche tierischen Kollegen?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Beschwert sich jemand, muss der Hund zu Hause bleiben.',
        distractors: [
          'Beschwert jemand sich, der Hund muss zu Hause bleiben.',
          'Jemand beschwert sich, muss der Hund zu Hause bleiben.',
          'Wenn beschwert sich jemand, muss der Hund zu Hause bleiben.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط بلا [[wenn]]: الفعل في أول الجملة: [[beschwert sich jemand, muss …]].',
      ),
    ],
    message: 'Hunde sollten nur erlaubt sein, wenn alle damit ___ sind. Wer allergisch ___, darf nicht darunter leiden. Eine Probezeit könnte helfen, Konflikte ___ vermeiden.',
    gaps: [
      WritingGap(
        answer: 'einverstanden',
        distractors: ['verstanden', 'verständlich'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[damit einverstanden sein]].',
      ),
      WritingGap(
        answer: 'reagiert',
        distractors: ['reagieren', 'reagiere'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[wer allergisch reagiert]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['um', 'für'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[helfen, … zu vermeiden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-19',
    titleGerman: 'Brauchen wir noch Zoos?',
    title: 'الحيوانات في حديقة الحيوان',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Brauchen wir noch Zoos?“.',
      'تكتب مشاركة في منتدى عن موضوع «الحيوانات في حديقة الحيوان».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum Familien gern in den Zoo gehen.',
        'اذكر أسباباً تجعل العائلات تحبّ زيارة حديقة الحيوان.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Als Kind stand ich stundenlang vor dem Eisbären. Heute frage ich mich, wie es ihm dabei ging.',
      'Ich sehe Zoos inzwischen kritisch, möchte sie aber nicht alle schließen. Es kommt darauf an, wie die Tiere dort leben.',
      'Für Familien ist der Besuch attraktiv, weil Kinder dort Tiere hören und riechen können, die sie sonst nur aus Büchern kennen. Wer einmal einem Elefanten begegnet ist, interessiert sich vielleicht auch später für Naturschutz.',
      'Auf der anderen Seite leiden viele Tiere unter der Enge. Ein Tiger, der in Freiheit viele Kilometer am Tag läuft, geht im Gehege immer denselben Weg. Daran können auch die schönsten Bäume nichts ändern.',
      'Als Alternative bieten sich große Parks an, in denen nur Arten aus unserer Region leben, etwa Wölfe oder Luchse. Man braucht dort Geduld und ein Fernglas, erlebt dafür aber echtes Verhalten.',
      'Den Eisbären würde ich lieber in einem guten Film sehen. Was denkt ihr?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Es kommt darauf an, wie die Tiere leben.',
        distractors: [
          'Es kommt darauf an, wie leben die Tiere.',
          'Es kommt an, wie die Tiere leben.',
          'Es kommt darüber an, wie die Tiere leben.',
        ],
        optionsAreGerman: true,
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[es kommt darauf an]].',
      ),
    ],
    message: 'Manche Tiere leiden ___ der Enge im Gehege. In großen Parks haben sie mehr Platz, ___ sie sich natürlicher verhalten. Besucher brauchen dort allerdings ___ Geduld.',
    gaps: [
      WritingGap(
        answer: 'unter',
        distractors: ['an', 'über'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[leiden unter]].',
      ),
      WritingGap(
        answer: 'sodass',
        distractors: ['trotzdem', 'um'],
        explanation: '[[sodass]] تذكر النتيجة، والفعل في آخر الجملة: [[sodass sie sich … verhalten]].',
      ),
      WritingGap(
        answer: 'mehr',
        distractors: ['viele', 'mehrere'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[mehr Geduld]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-20',
    titleGerman: 'Private Feuerwerke',
    title: 'الألعاب النارية ليلة رأس السنة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Private Feuerwerke“.',
      'تكتب مشاركة في منتدى عن موضوع «الألعاب النارية ليلة رأس السنة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum viele Menschen daran festhalten.',
        'اذكر أسباباً تجعل كثيراً من الناس يتمسّكون بها.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Jedes Jahr um Mitternacht verwandelt sich meine Straße in ein Gewitter. Soll man private Feuerwerke verbieten?',
      'Ich bin mittlerweile dafür, obwohl ich als Jugendlicher selbst begeistert Raketen gezündet habe.',
      'Dass viele daran festhalten, kann ich nachvollziehen. Es ist eine alte Tradition, die alle Generationen verbindet, und für Kinder gehört das bunte Licht einfach dazu. Außerdem verdient eine ganze Branche ihr Geld damit.',
      'Doch die Folgen sind beträchtlich. In der Notaufnahme werden in dieser Nacht unzählige Verletzte behandelt, Tiere geraten in Panik, und am nächsten Morgen liegen Berge von Müll auf den Gehwegen. Nicht zuletzt leiden Menschen, die einen Krieg erlebt haben, unter dem Lärm.',
      'Eine schöne Möglichkeit wäre ein gemeinsames Feuerwerk, das die Stadt organisiert, oder eine Lichtshow ohne Lärm. So bliebe die Tradition erhalten, und die Ärzte hätten eine ruhigere Nacht.',
      'Mich interessiert, wie man bei euch das neue Jahr begrüßt.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich bin dafür, obwohl ich Raketen schön finde.',
        distractors: [
          'Ich bin dafür, obwohl ich finde Raketen schön.',
          'Ich bin dafür, trotz ich Raketen schön finde.',
          'Ich bin dafür, obwohl schön finde ich Raketen.',
        ],
        optionsAreGerman: true,
        explanation: '[[obwohl]] تعبّر عن عكس المتوقّع والفعل في آخر الجملة: [[obwohl ich … finde]].',
      ),
    ],
    message: 'Durch das Feuerwerk werden jedes Jahr viele Menschen ___. Tiere fürchten sich ___ dem Lärm. Eine Lichtshow ___ eine gute Alternative.',
    gaps: [
      WritingGap(
        answer: 'verletzt',
        distractors: ['verletzen', 'verletzend'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[werden … verletzt]].',
      ),
      WritingGap(
        answer: 'vor',
        distractors: ['von', 'über'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich fürchten vor]].',
      ),
      WritingGap(
        answer: 'wäre',
        distractors: ['würde', 'hätte'],
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[wäre eine gute Alternative]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-21',
    titleGerman: 'Essen vom Lieferdienst',
    title: 'الطعام من خدمة التوصيل',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Essen vom Lieferdienst“.',
      'تكتب مشاركة في منتدى عن موضوع «الطعام من خدمة التوصيل».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum so viele Menschen Essen bestellen.',
        'اذكر أسباباً تجعل كثيراً من الناس يطلبون الطعام.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Zwei Klicks, dreißig Minuten warten, essen: Noch nie war es so einfach, nicht zu kochen.',
      'Ab und zu bestelle ich selbst gern etwas. Jeden Tag möchte ich das aber nicht, denn es ist teuer und auf Dauer langweilig.',
      'Dass Lieferdienste so erfolgreich sind, überrascht mich nicht. Viele kommen erst spät von der Arbeit und haben keine Kraft mehr, einzukaufen und zu kochen. Andere wohnen allein und finden, dass sich der Aufwand für eine Person nicht lohnt.',
      'Weniger schön ist, was dahintersteckt. Die Fahrer verdienen oft schlecht und stehen unter Zeitdruck, auch bei Schnee und Regen. Zudem bleibt nach jedem Essen ein Haufen Verpackung zurück.',
      'Ich koche deshalb sonntags größere Mengen und friere sie ein. Das spart Geld, und ich weiß genau, was auf dem Teller liegt. Mit Nachbarn kann man sich dabei sogar abwechseln.',
      'Wer trotzdem bestellt, sollte wenigstens ein ordentliches Trinkgeld geben. Oder was meint ihr?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعرض مثالاً؟',
        answer: 'Sonntags koche ich beispielsweise für drei Tage.',
        distractors: [
          'Insgesamt halte ich davon wenig.',
          'Ich widerspreche dir in allem.',
          'Dagegen lässt sich nichts sagen.',
        ],
        optionsAreGerman: true,
        explanation: 'المثال يوضّح الفكرة بحالة محدّدة: [[beispielsweise]].',
      ),
    ],
    message: 'Viele haben nach der Arbeit keine Kraft mehr ___ Kochen. Ein Lieferdienst scheint dann die einfachste Lösung zu ___. Auf Dauer kostet das jedoch ___ viel Geld.',
    gaps: [
      WritingGap(
        answer: 'zum',
        distractors: ['zur', 'beim'],
        explanation: '[[zu + dem = zum]] مع المذكّر والمحايد: [[keine Kraft zum Kochen]].',
      ),
      WritingGap(
        answer: 'sein',
        distractors: ['ist', 'gewesen'],
        explanation:
            'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[scheint … zu sein]].',
      ),
      WritingGap(
        answer: 'ziemlich',
        distractors: ['ziemliche', 'ziemlicher'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[ziemlich viel Geld]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-22',
    titleGerman: 'Kochen als Schulfach',
    title: 'الطبخ مادّة مدرسية',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Kochen als Schulfach“.',
      'تكتب مشاركة في منتدى عن موضوع «الطبخ مادّة مدرسية».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Schwierigkeiten für die Schulen.',
        'اذكر صعوبات تواجه المدارس.',
      ),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Mein kleiner Bruder kann Gleichungen lösen, aber kein Ei kochen. Vielleicht sollte die Schule daran etwas ändern.',
      'Ich würde mich über ein Fach „Kochen und Ernährung“ sehr freuen. Schließlich essen wir unser Leben lang, während wir manche Formel nie wieder brauchen.',
      'Die Vorteile sind klar: Kinder lernen, woher Lebensmittel kommen, wie man günstig einkauft und warum zu viel Zucker schadet. Außerdem arbeitet man beim Kochen im Team, und auch schwächere Schüler haben einmal ein Erfolgserlebnis.',
      'Einfach wäre die Umsetzung jedoch nicht. Viele Schulen haben weder eine passende Küche noch ausgebildete Lehrkräfte. Dazu kommt, dass der Stundenplan bereits voll ist und die Zutaten bezahlt werden müssen.',
      'Man könnte deshalb klein anfangen, zum Beispiel mit einer Projektwoche pro Jahr. Restaurants aus der Umgebung könnten ihre Küche öffnen, und Großeltern bringen ihre Rezepte mit.',
      'Mein Bruder hätte bestimmt Spaß daran. Und wir hätten endlich ein Frühstück, das nicht verbrannt ist.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Viele Schulen haben weder Küchen noch Personal.',
        distractors: [
          'Viele Schulen haben weder Küchen oder Personal.',
          'Viele Schulen haben entweder Küchen noch Personal.',
          'Viele Schulen haben nicht weder Küchen noch Personal.',
        ],
        optionsAreGerman: true,
        explanation:
            'أداة الربط من جزأين، ولكل جزء أول جزؤه الثاني: [[weder … noch]].',
      ),
    ],
    message: 'Kinder sollten wissen, ___ ihr Essen kommt. In einer Projektwoche könnten sie es ___ zubereiten. Die Kosten ___ von der Stadt übernommen werden.',
    gaps: [
      WritingGap(
        answer: 'woher',
        distractors: ['wohin', 'wovor'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wissen, woher … kommt]].',
      ),
      WritingGap(
        answer: 'selbst',
        distractors: ['sich', 'selber sich'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[selbst zubereiten]].',
      ),
      WritingGap(
        answer: 'müssten',
        distractors: ['müssen zu', 'mussten'],
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[müssten … übernommen werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-23',
    titleGerman: 'Tattoos im Beruf',
    title: 'الوشم في العمل',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Tattoos im Beruf“.',
      'تكتب مشاركة في منتدى عن موضوع «الوشم في العمل».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum manche Arbeitgeber sie ablehnen.',
        'اذكر أسباباً تجعل بعض أصحاب العمل يرفضونه.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Schlagen Sie sinnvolle Regeln vor.', 'اقترح قواعد مفيدة.'),
    ],
    model: [
      'Darf ein Bankberater eine Schlange auf dem Unterarm haben? In meinem Freundeskreis haben wir darüber einen ganzen Abend gestritten.',
      'Ich finde, dass die Haut eines Menschen Privatsache ist. Ob jemand gut arbeitet, erkennt man an den Ergebnissen und nicht an einem Bild auf dem Arm.',
      'Manche Chefs lehnen sichtbare Tattoos trotzdem ab. Sie befürchten, dass ältere Kunden misstrauisch reagieren könnten, oder möchten, dass alle Mitarbeiter ähnlich auftreten. In einigen Berufen, etwa bei der Polizei, spielt auch Neutralität eine Rolle.',
      'Zu strenge Verbote haben allerdings Folgen: Gute Bewerber werden weggeschickt, obwohl überall Personal fehlt. Außerdem fühlen sich Angestellte, die sich ständig verstecken müssen, nicht wohl.',
      'Vernünftig wäre meines Erachtens eine einfache Regel: Erlaubt ist alles, was niemanden beleidigt. Gewalt oder Hass haben dagegen an keinem Arbeitsplatz etwas zu suchen.',
      'Der Bankberater mit der Schlange hat mir übrigens sehr geholfen. Würdet ihr euch von ihm beraten lassen?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تناسب نقاشاً موضوعياً؟',
        answer: 'Ein Tattoo sagt nichts über die Leistung aus.',
        distractors: [
          'Wer Tattoos hat, ist bestimmt kriminell.',
          'Ist doch wurscht, wie einer aussieht!',
          'Solche Chefs haben keine Ahnung vom Leben.',
        ],
        optionsAreGerman: true,
        explanation: 'النص الموضوعي يعلّل بهدوء، بلا كلمات عامّية ولا إهانة: [[sagt nichts … aus]].',
      ),
    ],
    message: 'Ob jemand geeignet ist, hängt nicht von seinem Aussehen ___. Manche Kunden reagieren zwar überrascht, gewöhnen sich ___ schnell daran. Beleidigende Bilder ___ natürlich nicht erlaubt sein.',
    gaps: [
      WritingGap(
        answer: 'ab',
        distractors: ['an', 'auf'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[es hängt … ab]].',
      ),
      WritingGap(
        answer: 'aber',
        distractors: ['sondern', 'oder'],
        explanation:
            'أداة الربط من جزأين، ولكل جزء أول جزؤه الثاني: [[zwar …, aber]].',
      ),
      WritingGap(
        answer: 'sollten',
        distractors: ['sollen zu', 'gesollt'],
        explanation: 'النصيحة بـ[[Konjunktiv II]]: [[sollte / könnte / würde]]: [[sollten nicht erlaubt sein]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-24',
    titleGerman: 'Arzttermine per Video',
    title: 'مواعيد الطبيب بالفيديو',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Arzttermine per Video“.',
      'تكتب مشاركة في منتدى عن موضوع «مواعيد الطبيب بالفيديو».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Situationen, in denen man persönlich zum Arzt gehen sollte.',
        'اذكر مواقف ينبغي فيها الذهاب إلى الطبيب شخصياً.',
      ),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Vor zwei Wochen hatte ich Halsschmerzen und saß abends mit Tee vor dem Computer, um mit einer Ärztin zu sprechen. Nach sechs Minuten war alles erledigt.',
      'Mich hat diese Art der Sprechstunde überzeugt. Für einfache Fragen oder ein neues Rezept halte ich sie sogar für ideal.',
      'Besonders auf dem Land, wo Praxen schließen, sparen sich Patienten lange Fahrten. Man sitzt nicht stundenlang im Wartezimmer und steckt auch niemanden an. Berufstätige müssen sich zudem nicht extra freinehmen.',
      'Es gibt jedoch Grenzen. Bei starken Schmerzen, nach einem Unfall oder wenn etwas abgetastet werden muss, reicht ein Bildschirm nicht aus. Auch über eine schwere Krankheit möchte ich nicht per Video informiert werden.',
      'Damit wirklich alle etwas davon haben, sollte es in Apotheken kleine Räume mit der nötigen Technik geben. Dort könnte jemand älteren Menschen helfen.',
      'Insgesamt sehe ich die Videosprechstunde als gute Ergänzung, nicht als Ersatz. Habt ihr sie schon ausprobiert?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Man spart Zeit, indem man zu Hause bleibt.',
        distractors: [
          'Man spart Zeit, indem man bleibt zu Hause.',
          'Man spart Zeit, indem zu Hause bleiben.',
          'Man spart Zeit, in dem Haus man bleibt.',
        ],
        optionsAreGerman: true,
        explanation: '[[indem]] تشرح الطريقة، والفعل في آخر الجملة: [[indem man … bleibt]].',
      ),
    ],
    message: 'Bei einem Unfall ___ man sofort ins Krankenhaus fahren. Für ein Rezept genügt ___ ein Gespräch per Video. Ältere Menschen brauchen dabei vielleicht jemanden, der ___ hilft.',
    gaps: [
      WritingGap(
        answer: 'sollte',
        distractors: ['soll zu', 'gesollt'],
        explanation: 'النصيحة بـ[[Konjunktiv II]]: [[sollte / könnte / würde]]: [[man sollte … fahren]].',
      ),
      WritingGap(
        answer: 'hingegen',
        distractors: ['sondern', 'sodass'],
        explanation: '[[hingegen]] و[[dagegen]] لمقارنة طرفين مختلفين، داخل جملة رئيسية: [[für ein Rezept … hingegen]].',
      ),
      WritingGap(
        answer: 'ihnen',
        distractors: ['sie', 'ihr'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[jemand hilft ihnen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-25',
    titleGerman: 'Essen aus der Region',
    title: 'طعام من المنطقة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Essen aus der Region“.',
      'تكتب مشاركة في منتدى عن موضوع «طعام من المنطقة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Schwierigkeiten beim Einkaufen.',
        'اذكر صعوبات عند التسوّق.',
      ),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Erdbeeren im Dezember, Äpfel aus Neuseeland: Im Supermarkt gibt es keine Jahreszeiten mehr. Brauchen wir das wirklich?',
      'Meiner Überzeugung nach sollten wir viel häufiger Produkte aus der Umgebung kaufen, auch wenn die Auswahl dadurch kleiner wird.',
      'Dafür spricht einiges. Obst, das nicht tagelang im Lkw liegt, schmeckt besser und enthält mehr Vitamine. Gleichzeitig unterstützt man Bauern, die man sogar persönlich kennenlernen kann, und vermeidet unnötige Transporte.',
      'In der Praxis ist es allerdings nicht immer leicht. Regionale Ware kostet oft mehr, und auf manchen Verpackungen steht zwar „von hier“, gemeint ist aber nur die Fabrik. Außerdem gibt es im Winter hauptsächlich Kohl.',
      'Wer keinen Markt in der Nähe hat, kann sich zum Beispiel jede Woche eine Gemüsekiste liefern lassen. In meinem Haus teilen sich drei Familien eine, und wir tauschen dabei Rezepte.',
      'Seitdem weiß ich, dass man aus Kohl sogar Chips machen kann. Was kocht ihr im Winter?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wir lassen uns jede Woche eine Kiste liefern.',
        distractors: [
          'Wir lassen uns jede Woche eine Kiste zu liefern.',
          'Wir lassen uns jede Woche eine Kiste geliefert.',
          'Wir lassen jede Woche uns liefern eine Kiste.',
        ],
        optionsAreGerman: true,
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[wir lassen uns … liefern]].',
      ),
    ],
    message: 'Regionales Obst ist frischer, ___ es keinen langen Weg hinter sich hat. Manche Aufschriften sind jedoch irreführend und sollten besser ___ werden. Im Winter ist ___ Auswahl natürlich kleiner.',
    gaps: [
      WritingGap(
        answer: 'da',
        distractors: ['damit', 'dass'],
        explanation: 'أداة الربط هذه تفتح جملة فرعية، والفعل المصرّف في آخرها: [[da es … hat]].',
      ),
      WritingGap(
        answer: 'kontrolliert',
        distractors: ['kontrollieren', 'kontrollierend'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollten … kontrolliert werden]].',
      ),
      WritingGap(
        answer: 'die',
        distractors: ['der', 'den'],
        explanation: 'الفاعل في [[Nominativ]]: [[die Auswahl ist]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-26',
    titleGerman: 'Kinderbilder im Netz',
    title: 'صور الأطفال على الإنترنت',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Kinderbilder im Netz“.',
      'تكتب مشاركة في منتدى عن موضوع «صور الأطفال على الإنترنت».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum Eltern solche Bilder veröffentlichen.',
        'اذكر أسباباً تجعل الآباء ينشرون هذه الصور.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Schlagen Sie sinnvolle Regeln vor.', 'اقترح قواعد مفيدة.'),
    ],
    model: [
      'Meine Cousine postet jeden Tag ein Foto ihres Sohnes. Er ist zwei und hat bereits mehr Fans als ich.',
      'Ich sehe das mit Sorge. Kleine Kinder können nicht entscheiden, ob sie im Internet zu sehen sein möchten, und deshalb müssten Erwachsene besonders vorsichtig sein.',
      'Böse gemeint ist es sicher nicht. Eltern sind stolz und möchten Verwandte, die weit weg wohnen, am Alltag teilhaben lassen. Andere suchen Kontakt zu Familien in derselben Situation oder freuen sich einfach über nette Kommentare.',
      'Was einmal online steht, lässt sich allerdings kaum noch löschen. Jahre später könnten Mitschüler ein peinliches Badewannenbild finden. Fremde können Fotos außerdem kopieren und für etwas ganz anderes benutzen.',
      'Darum schlage ich vor, Gesichter nie zu zeigen, keine Namen zu nennen und Bilder nur in kleinen Gruppen zu teilen. Ältere Kinder sollte man grundsätzlich fragen.',
      'Meiner Cousine habe ich ein Fotoalbum geschenkt, aus Papier. Wie handhabt ihr das in der Familie?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Solche Bilder lassen sich kaum noch löschen.',
        distractors: [
          'Solche Bilder lassen sich kaum noch zu löschen.',
          'Solche Bilder lassen kaum noch gelöscht.',
          'Solche Bilder lassen sich kaum noch gelöscht werden.',
        ],
        optionsAreGerman: true,
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[lassen sich … löschen]].',
      ),
    ],
    message: 'Viele Eltern denken nicht darüber ___, wer die Fotos sehen kann. Ein Bild verbreitet sich ___ wenigen Stunden. Deshalb sollte man vorher die Kinder um Erlaubnis ___.',
    gaps: [
      WritingGap(
        answer: 'nach',
        distractors: ['vor', 'ab'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[sie denken … nach]].',
      ),
      WritingGap(
        answer: 'innerhalb von',
        distractors: ['während von', 'seit von'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[innerhalb von wenigen Stunden]].',
      ),
      WritingGap(
        answer: 'bitten',
        distractors: ['bieten', 'beten'],
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[um Erlaubnis bitten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-27',
    titleGerman: 'Ein Schuljahr im Ausland',
    title: 'سنة دراسية في الخارج',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Ein Schuljahr im Ausland“.',
      'تكتب مشاركة في منتدى عن موضوع «سنة دراسية في الخارج».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Gründe, warum viele Jugendliche darauf verzichten.',
        'اذكر أسباباً تجعل كثيراً من الشباب يتخلّون عن ذلك.',
      ),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Mit sechzehn allein nach Kanada: Meine Eltern haben damals schlecht geschlafen, ich dagegen hervorragend.',
      'Ich kann ein Jahr im Ausland wirklich empfehlen. Es war anstrengend, aber ich bin selbstständiger zurückgekommen, als ich losgeflogen war.',
      'Der größte Vorteil ist natürlich die Sprache, denn man lernt sie im Alltag viel schneller als im Unterricht. Darüber hinaus sieht man die eigene Heimat mit anderen Augen und findet manchmal Freunde fürs Leben.',
      'Trotzdem entscheiden sich viele dagegen. Ein solcher Aufenthalt kostet schnell mehr als zehntausend Euro, und nicht jede Familie bekommt Unterstützung. Manche haben auch Heimweh oder befürchten, in der Schule den Anschluss zu verlieren.',
      'Für sie gibt es kürzere Angebote: ein Austausch von drei Wochen, ein Sommerkurs oder eine Brieffreundschaft per Video. Man kann auch selbst einen Gast aufnehmen und so die Welt nach Hause holen.',
      'Wichtig ist nur, dass man neugierig bleibt. Wart ihr schon einmal länger weg?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich kam selbstständiger zurück, als ich losgefahren war.',
        distractors: [
          'Ich kam selbstständiger zurück, wie ich losgefahren war.',
          'Ich kam selbstständiger zurück, als ich war losgefahren.',
          'Ich zurückkam selbstständiger, als ich losgefahren war.',
        ],
        optionsAreGerman: true,
        explanation: 'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[selbstständiger …, als]].',
      ),
    ],
    message: 'Wer im Ausland lebt, lernt die Sprache fast ___ selbst. Viele Familien können sich das leider nicht ___. Ein kurzer Austausch ist ___ zumindest ein guter Anfang.',
    gaps: [
      WritingGap(
        answer: 'von',
        distractors: ['aus', 'bei'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[von selbst]].',
      ),
      WritingGap(
        answer: 'leisten',
        distractors: ['lernen', 'leiten'],
        explanation: 'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[sie können sich das leisten]].',
      ),
      WritingGap(
        answer: 'dann',
        distractors: ['denn', 'wann'],
        explanation: '[[dann]] تعني في ذلك الوقت، و[[wann]] للسؤال: [[ist dann … ein Anfang]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-28',
    titleGerman: 'Oma und Opa als Babysitter',
    title: 'الأجداد جليسو أطفال',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Oma und Opa als Babysitter“.',
      'تكتب مشاركة في منتدى عن موضوع «الأجداد جليسو أطفال».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Probleme, die dabei entstehen können.',
        'اذكر مشكلات قد تنشأ من ذلك.',
      ),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Ohne meine Schwiegereltern könnte ich nicht arbeiten. Sie holen unsere Zwillinge dreimal pro Woche vom Kindergarten ab.',
      'Grundsätzlich halte ich das für eine wunderbare Lösung, solange beide Seiten es freiwillig machen. Selbstverständlich ist diese Hilfe nämlich nicht.',
      'Alle können davon profitieren: Die Kinder hören Geschichten von früher, die Großeltern bleiben in Bewegung, und wir sparen die Kosten für eine Tagesmutter. Zudem vertraut man niemandem so sehr wie der eigenen Familie.',
      'Schwierig wird es, wenn die Vorstellungen auseinandergehen. Bei Oma gibt es Schokolade vor dem Essen, bei uns nicht. Manche Großeltern sind auch erschöpft, trauen sich aber nicht, etwas zu sagen.',
      'Deshalb sprechen wir einmal im Monat offen darüber, was gut läuft und was nicht. Außerdem haben die beiden feste freie Tage und machen Urlaub, wann sie wollen.',
      'Zum Dank kochen wir sonntags für sie, und Schokolade gibt es dann ganz offiziell. Wer hilft euch mit den Kindern?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Sie sind müde, trauen sich aber nicht, das zu sagen.',
        distractors: [
          'Sie sind müde, trauen aber sich nicht das sagen.',
          'Sie sind müde, trauen sich aber nicht, das sagen.',
          'Sie sind müde, trauen ihnen aber nicht, das zu sagen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[sich trauen, … zu sagen]].',
      ),
    ],
    message: 'Großeltern haben oft mehr Geduld ___ Eltern. Dennoch sollte man sie nicht ___ selbstverständlich ansehen. Ein offenes Gespräch hilft, ___ zu vermeiden.',
    gaps: [
      WritingGap(
        answer: 'als',
        distractors: ['wie', 'denn als'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[mehr Geduld als]].',
      ),
      WritingGap(
        answer: 'als',
        distractors: ['wie', 'für'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[ansehen als]].',
      ),
      WritingGap(
        answer: 'Streit',
        distractors: ['streiten', 'gestritten'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[Streit vermeiden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-29',
    titleGerman: 'Lernen mit kurzen Videos',
    title: 'التعلّم بمقاطع قصيرة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Lernen mit kurzen Videos“.',
      'تكتب مشاركة في منتدى عن موضوع «التعلّم بمقاطع قصيرة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Schwächen dieser Methode.',
        'اذكر نقاط ضعف هذه الطريقة.',
      ),
      Phrase('Schlagen Sie sinnvolle Regeln vor.', 'اقترح قواعد مفيدة.'),
    ],
    model: [
      'Den Dativ habe ich nicht in der Schule verstanden, sondern in einem Video von vierzig Sekunden, in dem eine Katze auf dem Tisch saß.',
      'Ich nutze solche Clips fast täglich. Als Ergänzung zum Unterricht finde ich sie großartig, als einziges Mittel allerdings nicht.',
      'Ihr Vorteil ist, dass man sie überall ansehen und beliebig oft wiederholen kann. Viele sind witzig gemacht, wodurch man sich die Regeln leichter merkt. Und wer sich im Kurs nicht traut nachzufragen, schaut sie eben zu Hause noch einmal.',
      'Eine Schwäche sehe ich darin, dass alles sehr vereinfacht wird. Nach zehn Filmen glaubt man, man könne die Sprache, dabei hat man keinen einzigen Satz selbst gesprochen. Außerdem führt jedes Video zum nächsten, und plötzlich ist es Mitternacht.',
      'Ich habe mir deshalb Regeln gegeben: höchstens drei Videos, danach fünf eigene Sätze schreiben und das Handy weglegen.',
      'So bleibt am Ende tatsächlich etwas hängen. Welche Kanäle könnt ihr empfehlen?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das Video ist witzig, wodurch ich mir die Regel merke.',
        distractors: [
          'Das Video ist witzig, wodurch ich merke mir die Regel.',
          'Das Video ist witzig, deshalb ich mir die Regel merke.',
          'Das Video ist witzig, wodurch mir ich die Regel merke.',
        ],
        optionsAreGerman: true,
        explanation: 'أداة الربط هذه تفتح جملة فرعية، والفعل المصرّف في آخرها: [[wodurch ich mir … merke]].',
      ),
    ],
    message: 'Ein Video ersetzt keinen Unterricht, kann ihn aber gut ___. Wichtig ist, dass man selbst aktiv ___. Wer nur zuschaut, vergisst das meiste ___ kurzer Zeit.',
    gaps: [
      WritingGap(
        answer: 'ergänzen',
        distractors: ['ergänzt', 'zu ergänzen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[kann … ergänzen]].',
      ),
      WritingGap(
        answer: 'wird',
        distractors: ['werden', 'würde sein'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass man … aktiv wird]].',
      ),
      WritingGap(
        answer: 'nach',
        distractors: ['seit', 'bis'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[nach kurzer Zeit]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-30',
    titleGerman: 'Reparieren statt wegwerfen',
    title: 'الإصلاح بدل الرمي',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Reparieren statt wegwerfen“.',
      'تكتب مشاركة في منتدى عن موضوع «الإصلاح بدل الرمي».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum viele Menschen Geräte nicht reparieren lassen.',
        'اذكر أسباباً تجعل كثيراً من الناس لا يصلحون أجهزتهم.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      '„Ein neuer ist billiger“, sagte der Verkäufer, als ich mit meinem kaputten Wasserkocher vor ihm stand. Diesen Satz kann ich nicht mehr hören!',
      'Ich bin dafür, Dinge so lange wie möglich zu benutzen, auch wenn das manchmal mühsam ist.',
      'Dass viele es nicht tun, hat nachvollziehbare Ursachen. Ersatzteile sind schwer zu bekommen, Werkstätten gibt es kaum noch, und oft sind Geräte so verklebt, dass man sie gar nicht öffnen kann. Zudem kostet eine Stunde Arbeit mehr als ein neues Produkt aus der Fabrik.',
      'Dabei würde sich eine Reparatur lohnen: Man vermeidet Müll, spart Rohstoffe und versteht am Ende sogar, wie das Ding funktioniert.',
      'Hersteller sollten deshalb verpflichtet werden, Ersatzteile zehn Jahre lang anzubieten. Schön finde ich auch die Treffen, bei denen Freiwillige am Samstag gemeinsam schrauben.',
      'Dort läuft mein Wasserkocher wieder, für zwei Euro und ein Stück Kuchen. Was habt ihr zuletzt gerettet?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ersatzteile sind oft schwer zu bekommen.',
        distractors: [
          'Ersatzteile sind oft schwer bekommen.',
          'Ersatzteile haben oft schwer zu bekommen.',
          'Ersatzteile sind oft schwer zu bekommen werden.',
        ],
        optionsAreGerman: true,
        explanation: '[[sein + zu + Infinitiv]] بمعنى يجب أو يمكن: [[sind … zu bekommen]].',
      ),
    ],
    message: 'Viele Geräte gehen kurz nach Ablauf der Garantie ___. Der Hersteller sollte ___ verpflichtet werden, Ersatzteile anzubieten. So würde weniger Müll ___.',
    gaps: [
      WritingGap(
        answer: 'kaputt',
        distractors: ['kaputte', 'kaputtes'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[sie gehen kaputt]].',
      ),
      WritingGap(
        answer: 'dazu',
        distractors: ['dafür', 'davon'],
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[verpflichten zu: dazu]].',
      ),
      WritingGap(
        answer: 'entstehen',
        distractors: ['entstanden', 'zu entstehen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[würde … entstehen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-31',
    titleGerman: 'Musik bei der Arbeit',
    title: 'الموسيقى أثناء العمل',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Musik bei der Arbeit“.',
      'تكتب مشاركة في منتدى عن موضوع «الموسيقى أثناء العمل».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Tätigkeiten, bei denen Musik eher stört.',
        'اذكر أعمالاً تزعج فيها الموسيقى.',
      ),
      Phrase('Schlagen Sie sinnvolle Regeln vor.', 'اقترح قواعد مفيدة.'),
    ],
    model: [
      'In unserer Werkstatt läuft den ganzen Tag das Radio. Mein Kollege singt mit, leider immer einen halben Ton zu tief.',
      'Im Prinzip finde ich Musik bei der Arbeit gut, denn ohne sie würden manche Stunden gar nicht vergehen.',
      'Bei Aufgaben, die sich ständig wiederholen, hebt ein guter Rhythmus die Stimmung und macht sogar schneller. Mit Kopfhörern kann man sich außerdem in einem lauten Raum besser abgrenzen.',
      'Sobald ich aber einen Text schreiben oder rechnen muss, brauche ich Stille. Besonders Lieder mit deutschem Text lenken mich ab, weil ich automatisch mithöre. Auch am Telefon oder im Umgang mit Maschinen kann Musik zum Problem werden, da man Warnsignale überhört.',
      'Bewährt hat sich bei uns Folgendes: Vormittags bleibt das Radio aus, nachmittags darf jeden Tag ein anderer den Sender wählen, und Kopfhörer sind nur an sicheren Plätzen erlaubt.',
      'Nur das Singen lässt sich leider nicht regeln. Was hört ihr am liebsten bei der Arbeit?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Sobald ich schreiben muss, brauche ich Ruhe.',
        distractors: [
          'Sobald ich muss schreiben, brauche ich Ruhe.',
          'Sobald ich schreiben muss, ich brauche Ruhe.',
          'Sobald ich schreiben müssen, brauche ich Ruhe.',
        ],
        optionsAreGerman: true,
        explanation: 'أداة الربط هذه تفتح جملة فرعية، والفعل المصرّف في آخرها: [[sobald ich schreiben muss]].',
      ),
    ],
    message: 'Manche Lieder lenken mich so sehr ___, dass ich Fehler mache. Bei einfachen Aufgaben stört ___ die Musik dagegen nicht. Wer Ruhe braucht, sollte das offen sagen ___.',
    gaps: [
      WritingGap(
        answer: 'ab',
        distractors: ['an', 'aus'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[sie lenken mich ab]].',
      ),
      WritingGap(
        answer: 'mich',
        distractors: ['mir', 'ich'],
        explanation:
            'ضمير المفعول به في [[Akkusativ]]: [[die Musik stört mich]].',
      ),
      WritingGap(
        answer: 'dürfen',
        distractors: ['gedurft', 'zu dürfen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollte … sagen dürfen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-32',
    titleGerman: 'Fremdsprachen im Kindergarten',
    title: 'اللغات الأجنبية في الروضة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Fremdsprachen im Kindergarten“.',
      'تكتب مشاركة في منتدى عن موضوع «اللغات الأجنبية في الروضة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum viele Eltern das wünschen.',
        'اذكر أسباباً تجعل كثيراً من الآباء يرغبون في ذلك.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      '„Good morning, Frau Schulze!“, ruft der dreijährige Sohn meiner Nachbarn jeden Morgen. Er spricht ihren Hund an.',
      'Ich finde es schön, wenn Kinder früh andere Sprachen hören, allerdings nur, solange es spielerisch bleibt und niemand Vokabeln abfragt.',
      'Viele Eltern hoffen, ihren Kindern damit bessere Chancen im Beruf zu geben. Sie haben gelesen, dass das Gehirn in diesem Alter besonders aufnahmefähig ist und die Aussprache fast von allein gelingt. Manche bereuen zudem, selbst zu spät angefangen zu haben.',
      'Übertreiben darf man es jedoch nicht. Wenn nach dem Englischkurs noch Klavier und Schwimmen folgen, bleibt keine Zeit zum Spielen. Und wer zu Hause schon zwei Sprachen spricht, ist vielleicht überfordert.',
      'Statt teurer Kurse könnte man Eltern aus verschiedenen Ländern einladen, die Lieder singen oder vorlesen. Das kostet nichts und macht neugierig.',
      'Der Hund der Nachbarin versteht übrigens inzwischen beide Sprachen. In welchem Alter habt ihr angefangen?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Manche bereuen, zu spät angefangen zu haben.',
        distractors: [
          'Manche bereuen, zu spät angefangen haben.',
          'Manche bereuen, zu spät haben angefangen.',
          'Manche bereuen, zu spät zu angefangen haben.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[bereuen, … angefangen zu haben]].',
      ),
    ],
    message: 'Kinder lernen eine Sprache am besten, ___ sie dabei spielen. Druck führt nur dazu, dass sie die Lust ___. Auch Lieder ___ Büchern können viel bewirken.',
    gaps: [
      WritingGap(
        answer: 'während',
        distractors: ['trotz', 'sodass'],
        explanation: '[[während]] لحدثين في الوقت نفسه، والفعل في آخر الجملة: [[während sie … spielen]].',
      ),
      WritingGap(
        answer: 'verlieren',
        distractors: ['verloren', 'zu verlieren'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass sie … verlieren]].',
      ),
      WritingGap(
        answer: 'neben',
        distractors: ['ohne', 'für'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[neben Büchern]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-33',
    titleGerman: 'Werbung für Kinder',
    title: 'الإعلانات الموجّهة للأطفال',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Werbung für Kinder“.',
      'تكتب مشاركة في منتدى عن موضوع «الإعلانات الموجّهة للأطفال».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum Firmen sich an Kinder wenden.',
        'اذكر أسباباً تجعل الشركات تتوجّه إلى الأطفال.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Schlagen Sie sinnvolle Regeln vor.', 'اقترح قواعد مفيدة.'),
    ],
    model: [
      'Meine Nichte kann noch nicht lesen, erkennt aber zwölf Marken am Logo. Das hat mich, ehrlich gesagt, erschreckt.',
      'Ich bin der Auffassung, dass Werbung für Kinder unter zwölf stark begrenzt werden sollte. Sie können oft noch nicht unterscheiden, was Spiel ist und was verkauft werden soll.',
      'Für die Firmen sind sie natürlich interessant. Kinder haben zwar wenig eigenes Geld, beeinflussen aber die Einkäufe der ganzen Familie. Wer als Fünfjähriger eine Marke liebt, bleibt ihr womöglich ein Leben lang treu.',
      'Zu Hause führt das zu Streit an der Supermarktkasse. Hinzu kommt, dass hauptsächlich für Süßes und Fettiges geworben wird, was der Gesundheit schadet. Und Kinder, deren Eltern sparen müssen, fühlen sich ausgeschlossen.',
      'Man könnte Werbung in Kindersendungen ganz verbieten und in Spielen deutlich kennzeichnen. Außerdem sollten Schulen erklären, mit welchen Tricks gearbeitet wird.',
      'Meine Nichte malt jetzt übrigens eigene Logos. Soll der Staat eurer Meinung nach eingreifen?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Es wird vor allem für Süßigkeiten geworben.',
        distractors: [
          'Es wird vor allem für Süßigkeiten werben.',
          'Es werden vor allem für Süßigkeiten geworben.',
          'Es ist vor allem für Süßigkeiten werben.',
        ],
        optionsAreGerman: true,
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[es wird … geworben]].',
      ),
    ],
    message: 'Kinder, ___ Eltern wenig verdienen, leiden besonders darunter. Eine klare Kennzeichnung würde es leichter ___, Werbung zu erkennen. Auch in der Schule müsste darüber ___ werden.',
    gaps: [
      WritingGap(
        answer: 'deren',
        distractors: ['denen', 'dessen'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[Kinder, deren Eltern]].',
      ),
      WritingGap(
        answer: 'machen',
        distractors: ['tun', 'geben'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[es leichter machen]].',
      ),
      WritingGap(
        answer: 'gesprochen',
        distractors: ['sprechen', 'besprochen'],
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[darüber gesprochen werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-34',
    titleGerman: 'Ein Jahr Pause nach der Schule',
    title: 'سنة استراحة بعد المدرسة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Ein Jahr Pause nach der Schule“.',
      'تكتب مشاركة في منتدى عن موضوع «سنة استراحة بعد المدرسة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum sich viele Schulabgänger das wünschen.',
        'اذكر أسباباً تجعل كثيراً من الخرّيجين يتمنّون ذلك.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Zwölf Jahre lang hat man auf den Abschluss gewartet, und dann fragt jeder: „Und was jetzt?“ Muss man das sofort wissen?',
      'Meines Erachtens nicht. Ein Jahr Abstand kann sehr sinnvoll sein, vorausgesetzt, man verbringt es nicht nur auf dem Sofa.',
      'Viele junge Menschen wissen mit achtzehn noch nicht, welcher Beruf zu ihnen passt. Sie wollen reisen, Geld verdienen oder einfach einmal nichts lernen müssen. Nach den Prüfungen sind sie außerdem erschöpft.',
      'Ein Nachteil ist, dass man leicht aus dem Rhythmus kommt. Manche Freunde von mir haben danach nur schwer wieder mit dem Lernen begonnen. Und wer von den Eltern finanziert wird, sollte auch an deren Situation denken.',
      'Eine gute Möglichkeit ist ein freiwilliges soziales Jahr, bei dem man ein Taschengeld bekommt und einen Beruf von innen kennenlernt. Kürzere Praktika sind ebenfalls hilfreich.',
      'Ich habe in dieser Zeit in einer Tischlerei gearbeitet. Jetzt weiß ich zumindest, dass ich nicht Tischler werde. Wie war es bei euch?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das ist sinnvoll, vorausgesetzt, man hat einen Plan.',
        distractors: [
          'Das ist sinnvoll, vorausgesetzt, man einen Plan hat.',
          'Das ist sinnvoll, voraussetzen, man hat einen Plan.',
          'Das ist sinnvoll, vorausgesetzt man haben einen Plan.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[vorausgesetzt, man hat …]].',
      ),
    ],
    message: 'Viele Jugendliche sind sich nicht sicher, ___ Beruf zu ihnen passt. Ein Praktikum kann ihnen die Entscheidung ___. Wer ein Jahr aussetzt, sollte sich vorher gut ___.',
    gaps: [
      WritingGap(
        answer: 'welcher',
        distractors: ['welchen', 'welches'],
        explanation:
            '[[welch-]] تأخذ نهاية أداة الاسم: [[welcher Beruf passt]].',
      ),
      WritingGap(
        answer: 'erleichtern',
        distractors: ['leichter', 'erleichtert'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[kann … erleichtern]].',
      ),
      WritingGap(
        answer: 'informieren',
        distractors: ['informiert', 'zu informieren'],
        explanation: 'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[sich informieren]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-35',
    titleGerman: 'Zum Arbeiten ins Ausland',
    title: 'العمل في الخارج',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Zum Arbeiten ins Ausland“.',
      'تكتب مشاركة في منتدى عن موضوع «العمل في الخارج».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum Menschen diesen Schritt wagen.',
        'اذكر أسباباً تجعل الناس يقدمون على هذه الخطوة.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Als ich mit zwei Koffern in Leipzig ankam, kannte ich genau drei Sätze und eine einzige Person. Das war vor vier Jahren.',
      'Ich habe es nie bereut, würde aber niemandem raten, völlig unvorbereitet loszufahren.',
      'Die Gründe sind ganz unterschiedlich. Viele hoffen auf ein besseres Gehalt oder finden in ihrer Heimat trotz guter Ausbildung keine Stelle. Andere folgen der Liebe oder möchten einfach wissen, ob sie es schaffen.',
      'Man bezahlt allerdings auch einen Preis. Die Familie fehlt einem gerade an Feiertagen, Zeugnisse müssen mühsam anerkannt werden, und am Anfang fühlt man sich in Gesprächen wie ein Kind. Bis ich einen Witz verstanden habe, waren alle schon beim nächsten.',
      'Helfen würden Patenschaften, bei denen Kollegen den Neuen im ersten Jahr zur Seite stehen. Sprachkurse sollten außerdem während der Arbeitszeit stattfinden.',
      'Heute bin ich selbst Pate, und meine Witze versteht auch niemand. Wer von euch hat den Schritt gewagt?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich fuhr los, ohne die Sprache zu können.',
        distractors: [
          'Ich fuhr los, ohne die Sprache können.',
          'Ich fuhr los, ohne zu die Sprache können.',
          'Ich fuhr los, ohne dass die Sprache zu können.',
        ],
        optionsAreGerman: true,
        explanation: '[[ohne … zu]] و[[statt … zu]] مع المصدر عندما يكون الفاعل نفسه: [[ohne … zu können]].',
      ),
    ],
    message: 'Wer im Ausland arbeiten möchte, muss sein Zeugnis anerkennen ___. Ohne gute Kollegen hätte ich den Anfang nicht ___. Mittlerweile fühle ich ___ hier zu Hause.',
    gaps: [
      WritingGap(
        answer: 'lassen',
        distractors: ['gelassen', 'zu lassen'],
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[anerkennen lassen]].',
      ),
      WritingGap(
        answer: 'geschafft',
        distractors: ['schaffen', 'schaffte'],
        explanation: 'ما لم يحدث في الماضي: [[hätte / wäre]] مع [[Partizip II]]: [[ich hätte … geschafft]].',
      ),
      WritingGap(
        answer: 'mich',
        distractors: ['mir', 'sich'],
        explanation:
            'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[ich fühle mich]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-36',
    titleGerman: 'Sport in der Arbeitszeit',
    title: 'الرياضة في وقت العمل',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Sport in der Arbeitszeit“.',
      'تكتب مشاركة في منتدى عن موضوع «الرياضة في وقت العمل».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum Firmen solche Angebote machen.',
        'اذكر أسباباً تجعل الشركات تقدّم هذه العروض.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Dienstags um elf steht unsere Buchhaltung auf einem Bein. Die Firma bezahlt seit Januar eine Yogalehrerin.',
      'Zuerst fand ich das lächerlich, inzwischen bin ich begeistert. Nach zwanzig Minuten Bewegung kann ich mich deutlich besser konzentrieren.',
      'Für die Unternehmen lohnt es sich ebenfalls. Angestellte, die sich bewegen, sind seltener krank und haben weniger Rückenschmerzen. Außerdem macht ein solches Angebot eine Firma für Bewerber attraktiver, was angesichts des Personalmangels wichtig ist.',
      'Es gibt jedoch auch eine Schattenseite: Manche fühlen sich unter Druck gesetzt und möchten sich nicht vor den Kollegen auf die Matte legen. Wer im Schichtdienst arbeitet, kann oft gar nicht teilnehmen, und das ist ungerecht.',
      'Andere Möglichkeiten wären ein Zuschuss zum Fahrrad, eine längere Mittagspause oder einfach Besprechungen im Gehen. Dabei bleibt es jedem selbst überlassen, was er macht.',
      'Ich bleibe beim Yoga, auch wenn ich regelmäßig umfalle. Was bietet euer Arbeitgeber an?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تصلح مقدّمة؟',
        answer: 'Immer mehr Firmen kümmern sich um die Gesundheit ihrer Angestellten.',
        distractors: [
          'Hinzu kommt, dass Yoga entspannt.',
          'Alles in allem bin ich deshalb dafür.',
          'Dagegen spricht außerdem der Preis.',
        ],
        optionsAreGerman: true,
        explanation:
            'المقدّمة تعرض الموضوع قبل الحجج: [[Immer mehr Firmen …]].',
      ),
    ],
    message: 'Wer sich regelmäßig ___, ist seltener krank. Niemand sollte jedoch zur Teilnahme ___ werden. Es bleibt jedem selbst ___, ob er mitmacht.',
    gaps: [
      WritingGap(
        answer: 'bewegt',
        distractors: ['bewegen', 'bewegte sich'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[wer sich … bewegt]].',
      ),
      WritingGap(
        answer: 'gezwungen',
        distractors: ['zwingen', 'zwingend'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollte … gezwungen werden]].',
      ),
      WritingGap(
        answer: 'überlassen',
        distractors: ['überlasst', 'zu überlassen'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[es bleibt jedem überlassen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-37',
    titleGerman: 'Kinder im Restaurant',
    title: 'الأطفال في المطعم',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Kinder im Restaurant“.',
      'تكتب مشاركة في منتدى عن موضوع «الأطفال في المطعم».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum manche Lokale keine Kinder zulassen.',
        'اذكر أسباباً تجعل بعض المطاعم لا تسمح بالأطفال.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      '„Hunde willkommen, Kinder ab zwölf.“ Dieses Schild an einem Restaurant hat in meiner Stadt für viel Ärger gesorgt.',
      'Ich finde ein solches Verbot falsch, obwohl ich selbst keine Kinder habe. Wer Menschen wegen ihres Alters ausschließt, macht es sich zu einfach.',
      'Natürlich gibt es Gründe dafür. Manche Gäste zahlen viel Geld für einen ruhigen Abend und ärgern sich, wenn jemand zwischen den Tischen Fangen spielt. Für das Personal, das heiße Teller trägt, kann das auch gefährlich werden.',
      'Doch welche Folgen hat ein Verbot? Familien bleiben zu Hause, und Kinder lernen nie, wie man sich im Restaurant benimmt. Außerdem fühlen sich vor allem Mütter unerwünscht.',
      'Besser wäre eine Spielecke, ein paar Buntstifte oder ein früher Familienabend, zum Beispiel sonntags bis 19 Uhr. In Italien habe ich erlebt, dass der Kellner mit den Kleinen Pizza backt.',
      'Am lautesten war dort übrigens ein Tisch mit Erwachsenen. Wie denkt ihr darüber?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تردّ على حجّة بأسلوب موضوعي؟',
        answer: 'Ich verstehe den Wunsch nach Ruhe, halte ein Verbot aber für übertrieben.',
        distractors: [
          'Ich verstehe den Wunsch nach Ruhe und bin deshalb gegen Ruhe.',
          'Wer Ruhe will, soll halt zu Hause bleiben!',
          'Ruhe ist wichtig, weil das Verbot übertrieben ist.',
        ],
        optionsAreGerman: true,
        explanation: 'الردّ يذكر الحجّة المعاكسة ثم يحدّ منها: [[ich verstehe …, halte … aber]].',
      ),
    ],
    message: 'Manche Gäste fühlen sich von Kindern ___. Ein Verbot löst das Problem aber nicht, ___ es verschiebt es nur. Mit einer Spielecke wäre allen besser ___.',
    gaps: [
      WritingGap(
        answer: 'gestört',
        distractors: ['stören', 'störend'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[sie fühlen sich gestört]].',
      ),
      WritingGap(
        answer: 'sondern',
        distractors: ['aber', 'obwohl'],
        explanation:
            '[[nicht … sondern]] تصحّح المعلومة: [[nicht …, sondern]].',
      ),
      WritingGap(
        answer: 'geholfen',
        distractors: ['helfen', 'hilft'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[allen wäre geholfen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-38',
    titleGerman: 'Bibliotheken von heute',
    title: 'المكتبات اليوم',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Bibliotheken von heute“.',
      'تكتب مشاركة في منتدى عن موضوع «المكتبات اليوم».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum manche Menschen sie für überflüssig halten.',
        'اذكر أسباباً تجعل بعض الناس يرونها غير ضرورية.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      '„Wozu noch Bibliotheken? Steht doch alles im Internet!“, meinte neulich ein Politiker meiner Stadt. Ich musste tief durchatmen.',
      'Für mich gehören Bibliotheken zu den wichtigsten Orten überhaupt. Es sind fast die einzigen Räume, in denen man sich aufhalten darf, ohne etwas zu kaufen.',
      'Zugegeben, viele Menschen lesen heute auf dem Bildschirm und finden Informationen schneller mit einer Suchmaschine. Außerdem kosten Gebäude und Personal die Städte viel Geld, das an anderer Stelle fehlt.',
      'Aber was bekommt man dafür! Studierende finden Ruhe, Kinder lauschen Geschichten, und wer keinen Drucker hat, kann dort seine Bewerbung ausdrucken. Ich selbst habe in der Leseecke mein erstes Gespräch auf Deutsch geführt.',
      'Statt sie zu schließen, sollte man sie länger öffnen und mehr anbieten, etwa Werkzeug zum Ausleihen, Sprachcafés oder Konzerte.',
      'Der Politiker war übrigens noch nie drin. Ich habe ihm einen Ausweis geschenkt. Wann wart ihr das letzte Mal dort?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Dort darf man sitzen, ohne etwas zu kaufen.',
        distractors: [
          'Dort darf man sitzen, ohne etwas kaufen.',
          'Dort darf man sitzen, ohne zu etwas kaufen.',
          'Dort darf man zu sitzen, ohne etwas zu kaufen.',
        ],
        optionsAreGerman: true,
        explanation: '[[ohne … zu]] و[[statt … zu]] مع المصدر عندما يكون الفاعل نفسه: [[ohne etwas zu kaufen]].',
      ),
    ],
    message: 'Eine Bibliothek ist mehr ___ ein Raum voller Bücher. Viele Menschen nutzen sie, um in Ruhe zu ___. Umso trauriger wäre es, wenn sie geschlossen ___.',
    gaps: [
      WritingGap(
        answer: 'als',
        distractors: ['wie', 'denn wie'],
        explanation: 'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[mehr als]].',
      ),
      WritingGap(
        answer: 'arbeiten',
        distractors: ['arbeitet', 'gearbeitet'],
        explanation: 'الهدف مع الفاعل نفسه: [[um … zu]] ثم المصدر في الآخر: [[um … zu arbeiten]].',
      ),
      WritingGap(
        answer: 'würde',
        distractors: ['werde', 'worden'],
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[wenn sie geschlossen würde]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-39',
    titleGerman: 'Gärten für alle',
    title: 'حدائق للجميع',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Gärten für alle“.',
      'تكتب مشاركة في منتدى عن موضوع «حدائق للجميع».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Schwierigkeiten, die auftreten können.',
        'اذكر صعوبات قد تظهر.',
      ),
      Phrase('Schlagen Sie sinnvolle Regeln vor.', 'اقترح قواعد مفيدة.'),
    ],
    model: [
      'Zwischen zwei Hochhäusern in meinem Viertel wachsen seit letztem Jahr Tomaten. Vorher lag dort nur Müll.',
      'Solche Gemeinschaftsgärten sollte es meiner Ansicht nach in jeder Straße geben, denn sie verändern mehr als nur den Boden.',
      'Zunächst einmal kommen Menschen ins Gespräch, die sich sonst nie begegnen würden. Bei uns zeigt eine Dame aus Vietnam dem Hausmeister, wie man Koriander zieht. Außerdem lernen Stadtkinder, dass Karotten nicht im Supermarkt wachsen, und im Sommer wird es dort weniger heiß.',
      'Schwierig wird es, wenn nur wenige die Arbeit machen, aber alle ernten wollen. Auch über Wasser, Schlüssel und Musik wird manchmal gestritten.',
      'Daher haben wir drei Regeln aufgeschrieben: Wer erntet, gießt auch. Jeder übernimmt einmal im Monat einen Dienst. Und über Probleme wird am Tisch gesprochen, nicht im Gruppenchat.',
      'Seitdem funktioniert es erstaunlich gut, nur die Schnecken halten sich an gar nichts. Gibt es bei euch auch so einen Garten?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Vorher lag dort Müll, jetzt wachsen Tomaten.',
        distractors: [
          'Vorher dort lag Müll, jetzt wachsen Tomaten.',
          'Vorher lag dort Müll, jetzt Tomaten wachsen.',
          'Vorher legte dort Müll, jetzt wächst Tomaten.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[vorher lag …, jetzt wachsen]].',
      ),
    ],
    message: 'Im Garten treffen sich Menschen, die sonst kaum miteinander reden ___. Wer ernten möchte, ___ auch gießen. Über Konflikte sollte man möglichst früh ___.',
    gaps: [
      WritingGap(
        answer: 'würden',
        distractors: ['werden würden', 'geworden'],
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[sie würden kaum reden]].',
      ),
      WritingGap(
        answer: 'muss',
        distractors: ['müssen', 'musst'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[wer …, muss]].',
      ),
      WritingGap(
        answer: 'sprechen',
        distractors: ['besprechen', 'gesprochen'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[über … sprechen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-40',
    titleGerman: 'Trinkgeld geben',
    title: 'إعطاء الإكرامية',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Trinkgeld geben“.',
      'تكتب مشاركة في منتدى عن موضوع «إعطاء الإكرامية».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum viele Gäste Trinkgeld geben.',
        'اذكر أسباباً تجعل كثيراً من الزبائن يعطون إكرامية.',
      ),
      Phrase('Nennen Sie Nachteile.', 'اذكر عيوباً.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Zehn Prozent, aufrunden oder gar nichts? Als ich nach Deutschland kam, hat mich kaum etwas so verunsichert wie der Moment des Bezahlens.',
      'Heute gebe ich gern Trinkgeld, finde das System dahinter aber problematisch. Ein Lohn sollte nicht davon abhängen, ob jemand gute Laune hat.',
      'Die meisten Gäste möchten sich für freundlichen Service bedanken oder wissen, dass Kellner wenig verdienen. Manche geben es auch nur, weil sie sonst als geizig gelten würden.',
      'Ungerecht ist, dass der Koch, der den ganzen Abend geschwitzt hat, oft leer ausgeht. Auch in vielen anderen Berufen gibt es nichts, zum Beispiel in der Pflege oder an der Supermarktkasse, obwohl dort genauso hart gearbeitet wird.',
      'Man könnte stattdessen die Preise leicht erhöhen und dafür anständige Löhne zahlen. Eine zweite Möglichkeit wäre eine gemeinsame Kasse, die am Monatsende unter allen geteilt wird.',
      'Bis dahin runde ich weiter auf und bedanke mich beim Koch persönlich. Wie viel gebt ihr?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Lohn sollte nicht davon abhängen, wie jemand lächelt.',
        distractors: [
          'Der Lohn sollte nicht davon abhängen, wie lächelt jemand.',
          'Der Lohn sollte nicht abhängen davon, jemand wie lächelt.',
          'Der Lohn sollte nicht damit abhängen, wie jemand lächelt.',
        ],
        optionsAreGerman: true,
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[davon abhängen, wie …]].',
      ),
    ],
    message: 'Viele Gäste geben Trinkgeld, ___ sich zu bedanken. Der Koch bekommt davon ___ nichts. Gerechter ___ es, die Löhne zu erhöhen.',
    gaps: [
      WritingGap(
        answer: 'um',
        distractors: ['für', 'damit'],
        explanation: 'الهدف مع الفاعل نفسه: [[um … zu]] ثم المصدر في الآخر: [[um sich zu bedanken]].',
      ),
      WritingGap(
        answer: 'allerdings',
        distractors: ['sondern', 'obwohl'],
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[der Koch bekommt allerdings]].',
      ),
      WritingGap(
        answer: 'wäre',
        distractors: ['würde', 'hätte'],
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[gerechter wäre es]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-41',
    titleGerman: 'Fernbeziehungen',
    title: 'العلاقات عن بعد',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Fernbeziehungen“.',
      'تكتب مشاركة في منتدى عن موضوع «العلاقات عن بعد».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Probleme, mit denen solche Paare leben müssen.',
        'اذكر مشكلات يعيش معها هؤلاء الأزواج.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Mein Freund arbeitet in Wien, ich studiere in Bremen. Dazwischen liegen tausend Kilometer und ein sehr teures Bahnticket.',
      'Trotzdem glaube ich, dass eine Fernbeziehung funktionieren kann, wenn beide wissen, wofür sie es tun.',
      'Einfach ist es allerdings nicht. Gerade an schlechten Tagen hilft eine Stimme aus dem Telefon wenig. Die gemeinsamen Wochenenden sind außerdem so voller Erwartungen, dass man sich manchmal aus Nervosität streitet. Und natürlich gehen viel Geld und Zeit für die Fahrten verloren.',
      'Dafür gibt es auch angenehme Seiten: Unter der Woche habe ich Zeit für Freunde und mein Studium, und wir reden viel bewusster miteinander als manche Paare, die jeden Abend nebeneinander auf dem Sofa sitzen.',
      'Geholfen haben uns feste Rituale. Mittwochs kochen wir beide dasselbe Gericht und essen vor der Kamera. Wichtig ist auch ein Datum, an dem die Entfernung endet.',
      'Bei uns ist das der nächste September. Drückt uns die Daumen! Wer kennt das auch?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wichtig ist ein Tag, an dem die Trennung endet.',
        distractors: [
          'Wichtig ist ein Tag, in dem die Trennung endet.',
          'Wichtig ist ein Tag, an den die Trennung endet.',
          'Wichtig ist ein Tag, an dem endet die Trennung.',
        ],
        optionsAreGerman: true,
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[ein Tag, an dem]].',
      ),
    ],
    message: 'Die Wochenenden sind so kurz, ___ man jede Minute nutzen möchte. Dabei kommt ___ manchmal zu Streit. Feste Rituale helfen uns, die Zeit dazwischen zu ___.',
    gaps: [
      WritingGap(
        answer: 'dass',
        distractors: ['damit', 'weil'],
        explanation:
            '[[sodass]] تذكر النتيجة، والفعل في آخر الجملة: [[so kurz, dass]].',
      ),
      WritingGap(
        answer: 'es',
        distractors: ['das', 'er'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[es kommt zu Streit]].',
      ),
      WritingGap(
        answer: 'überstehen',
        distractors: ['überstanden', 'übersteht'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[helfen, … zu überstehen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-42',
    titleGerman: 'Gebrauchte Kleidung',
    title: 'الملابس المستعملة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Gebrauchte Kleidung“.',
      'تكتب مشاركة في منتدى عن موضوع «الملابس المستعملة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Gründe, warum manche Menschen keine gebrauchten Sachen tragen.',
        'اذكر أسباباً تجعل بعض الناس لا يلبسون أشياء مستعملة.',
      ),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Mein schönster Mantel hat schon einmal jemand anderem gehört. In der Tasche steckte noch eine Kinokarte von 1998.',
      'Ich kaufe seit Jahren fast nur gebraucht und möchte es nicht mehr anders. Jedes Stück hat eine Geschichte, und ich sehe nicht aus wie alle anderen.',
      'Hinzu kommen ganz praktische Vorteile: Gute Qualität wird bezahlbar, und für einen gebrauchten Pullover muss kein neuer Tropfen Wasser verbraucht werden. Außerdem unterstützen viele Läden mit dem Gewinn soziale Projekte.',
      'Manche Bekannte schütteln trotzdem den Kopf. Sie ekeln sich vor getragener Kleidung oder verbinden sie mit Armut. Andere haben keine Geduld, stundenlang nach der richtigen Größe zu suchen.',
      'Für sie gibt es Alternativen, zum Beispiel festliche Kleider zu leihen oder mit Freundinnen einen Tauschabend zu veranstalten. Dabei weiß man wenigstens, woher die Sachen kommen.',
      'Den Film von 1998 habe ich mir übrigens angesehen. Er war furchtbar. Was war euer bester Fund?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mein Mantel hat früher jemand anderem gehört.',
        distractors: [
          'Mein Mantel hat früher jemand anderen gehört.',
          'Mein Mantel hat früher zu jemand anderer gehört.',
          'Mein Mantel ist früher jemand anderem gehört.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[jemand anderem gehören]].',
      ),
    ],
    message: 'Gebrauchte Kleidung ist günstig und ___ gleichzeitig die Umwelt. Manche Leute ekeln ___ allerdings davor. Ein Tauschabend mit Freunden ___ für sie eine gute Lösung.',
    gaps: [
      WritingGap(
        answer: 'schont',
        distractors: ['schonen', 'schön'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[sie schont die Umwelt]].',
      ),
      WritingGap(
        answer: 'sich',
        distractors: ['ihnen', 'uns'],
        explanation:
            'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[sie ekeln sich]].',
      ),
      WritingGap(
        answer: 'wäre',
        distractors: ['wären', 'würde'],
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[wäre … eine Lösung]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-43',
    titleGerman: 'Leben ohne eigenes Auto',
    title: 'الحياة بلا سيارة خاصة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Leben ohne eigenes Auto“.',
      'تكتب مشاركة في منتدى عن موضوع «الحياة بلا سيارة خاصة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Situationen, in denen ein Auto fehlt.',
        'اذكر مواقف تحتاج فيها إلى سيارة.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Vor einem Jahr habe ich mein Auto verkauft. Meine Eltern haben gefragt, ob ich Geldprobleme habe.',
      'Ich hatte keine, im Gegenteil: Ohne Auto geht es mir finanziell sogar besser, und vermissen tue ich es selten.',
      'Selten heißt allerdings nicht nie. Als ich mein neues Regal abholen wollte, stand ich ratlos vor dem Möbelhaus. Auch nachts oder bei Besuchen auf dem Dorf, wo der letzte Bus um halb sieben fährt, wäre ein Wagen praktisch.',
      'Dem steht aber vieles gegenüber: keine Versicherung, keine Parkplatzsuche, kein Ärger mit der Werkstatt. Durch das Radfahren bin ich fitter geworden, und in der Bahn komme ich endlich zum Lesen.',
      'Wer nicht ganz verzichten möchte, kann sich mit Nachbarn ein Auto teilen oder eines stundenweise mieten. Für große Einkäufe leihe ich mir ein Lastenrad, das die Stadt kostenlos anbietet.',
      'Das Regal kam übrigens per Straßenbahn nach Hause. Alle haben mitgeholfen. Könntet ihr verzichten?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Auf ein eigenes Auto kann ich gut verzichten.',
        distractors: [
          'Ein eigenes Auto kann ich gut verzichten.',
          'Auf ein eigenes Auto ich kann gut verzichten.',
          'Auf ein eigenes Auto kann ich gut zu verzichten.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[verzichten auf]].',
      ),
    ],
    message: 'Seit ich kein Auto mehr habe, gebe ich viel ___ Geld aus. Schwere Dinge lasse ich mir ___. Nur auf dem Land ist man ohne Wagen ziemlich ___.',
    gaps: [
      WritingGap(
        answer: 'weniger',
        distractors: ['wenige', 'am wenigsten'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[viel weniger Geld]].',
      ),
      WritingGap(
        answer: 'liefern',
        distractors: ['geliefert', 'zu liefern'],
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[ich lasse mir … liefern]].',
      ),
      WritingGap(
        answer: 'aufgeschmissen',
        distractors: ['aufgeschlossen', 'aufgeräumt'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[ohne Hilfe aufgeschmissen sein]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-44',
    titleGerman: 'Ehrlichkeit bei Bewertungen',
    title: 'الصدق في التقييمات',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Ehrlichkeit bei Bewertungen“.',
      'تكتب مشاركة في منتدى عن موضوع «الصدق في التقييمات».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum viele Menschen Bewertungen vertrauen.',
        'اذكر أسباباً تجعل كثيراً من الناس يثقون بالتقييمات.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Schlagen Sie sinnvolle Regeln vor.', 'اقترح قواعد مفيدة.'),
    ],
    model: [
      '„Bestes Hotel der Welt!!!“, stand im Internet. Unser Zimmer hatte kein Fenster, dafür eine Tapete mit Fensterbild.',
      'Seitdem glaube ich Bewertungen nur noch die Hälfte. Ganz ohne sie möchte ich trotzdem nicht einkaufen.',
      'Dass wir ihnen vertrauen, ist verständlich. Man kann eine Ware im Netz nicht anfassen, und die Meinung anderer Käufer wirkt ehrlicher als Werbung. Außerdem spart es Zeit, wenn hundert Leute schon getestet haben.',
      'Leider wird das ausgenutzt. Manche Firmen kaufen Lob oder schreiben schlechte Texte über die Konkurrenz. Die Folge ist, dass ehrliche kleine Betriebe Kunden verlieren und wir am Ende niemandem mehr glauben.',
      'Sinnvoll wäre, dass nur bewerten darf, wer das Produkt nachweislich gekauft hat. Wer Bewertungen fälscht, müsste eine hohe Strafe zahlen. Ich selbst lese immer zuerst die mittleren Noten, denn dort stehen die genauesten Beschreibungen.',
      'Dem Hotel habe ich drei Sterne gegeben, wegen der schönen Tapete. Worauf achtet ihr?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Nur wer etwas gekauft hat, sollte es bewerten dürfen.',
        distractors: [
          'Nur wer etwas gekauft hat, sollte es dürfen bewerten.',
          'Nur wer hat etwas gekauft, sollte es bewerten dürfen.',
          'Nur wer etwas gekauft hat, es sollte bewerten dürfen.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[wer …, sollte es bewerten dürfen]].',
      ),
    ],
    message: 'Bewertungen helfen uns, wenn wir uns nicht entscheiden ___. Man sollte allerdings nicht ___ glauben, was dort steht. Gefälschte Texte erkennt man oft ___, dass sie übertrieben klingen.',
    gaps: [
      WritingGap(
        answer: 'können',
        distractors: ['zu können', 'gekonnt'],
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[wenn wir uns nicht entscheiden können]].',
      ),
      WritingGap(
        answer: 'alles',
        distractors: ['allen', 'alle'],
        explanation:
            'ضمير المفعول به في [[Akkusativ]]: [[alles glauben, was]].',
      ),
      WritingGap(
        answer: 'daran',
        distractors: ['darauf', 'darüber'],
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[erkennen an: daran]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-45',
    titleGerman: 'Leben auf kleiner Fläche',
    title: 'العيش في مساحة صغيرة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Leben auf kleiner Fläche“.',
      'تكتب مشاركة في منتدى عن موضوع «العيش في مساحة صغيرة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Menschen, für die das nicht geeignet ist.',
        'اذكر أشخاصاً لا يناسبهم ذلك.',
      ),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Achtzehn Quadratmeter, eine Leiter zum Bett und ein Tisch, der aus der Wand kommt: So wohnt meine Freundin Merle seit drei Jahren, und zwar mit Katze.',
      'Ich finde solche kleinen Häuser faszinierend und könnte mir vorstellen, einige Jahre so zu leben.',
      'Der größte Vorteil liegt im Preis, denn Miete und Heizung kosten nur einen Bruchteil. Außerdem kauft man automatisch weniger, weil schlicht kein Platz da ist. Merle sagt, sie brauche zum Putzen genau sieben Minuten.',
      'Für alle eignet sich diese Wohnform jedoch nicht. Familien mit mehreren Kindern hätten nach einer Woche Regen vermutlich genug voneinander. Auch für ältere Menschen, die keine Leiter steigen können, ist sie ungeeignet.',
      'Die Städte könnten helfen, indem sie Grundstücke für kleine Häuser anbieten, mit gemeinsamer Waschküche und einem Raum für Gäste.',
      'Dann hätte ich dort auch einen Schlafplatz. Bisher schlafe ich bei Merle nämlich unter dem Tisch. Wäre das etwas für euch?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Für Familien ist diese Wohnform kaum geeignet.',
        distractors: [
          'Für Familien diese Wohnform ist kaum geeignet.',
          'Für Familien ist diese Wohnform kaum eignen.',
          'Für Familien eignet diese Wohnform kaum sich.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[für Familien ist …]].',
      ),
    ],
    message: 'In einem kleinen Haus muss man genau ___, was man wirklich braucht. Das Aufräumen ist zwar schnell erledigt, ___ mit Gästen wird es eng. Mir persönlich ___ ein Garten wichtiger als ein großes Wohnzimmer.',
    gaps: [
      WritingGap(
        answer: 'überlegen',
        distractors: ['überlegt', 'zu überlegen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[muss … überlegen]].',
      ),
      WritingGap(
        answer: 'aber',
        distractors: ['sondern', 'oder'],
        explanation:
            'أداة الربط من جزأين، ولكل جزء أول جزؤه الثاني: [[zwar …, aber]].',
      ),
      WritingGap(
        answer: 'wäre',
        distractors: ['würde', 'hätte'],
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[mir wäre … wichtiger]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-46',
    titleGerman: 'Handys am Esstisch',
    title: 'الهواتف على مائدة الطعام',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Handys am Esstisch“.',
      'تكتب مشاركة في منتدى عن موضوع «الهواتف على مائدة الطعام».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum viele ihr Gerät nicht weglegen.',
        'اذكر أسباباً تجعل كثيرين لا يضعون هاتفهم جانباً.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Schlagen Sie sinnvolle Regeln vor.', 'اقترح قواعد مفيدة.'),
    ],
    model: [
      'Neulich saß im Restaurant eine Familie neben mir. Vier Personen, vier Bildschirme, kein einziges Wort. Nur die Suppe dampfte.',
      'So möchte ich nicht essen. Meiner Meinung nach gehört das Handy während der Mahlzeit in eine andere Ecke, und das gilt für Erwachsene erst recht.',
      'Die Gründe für dieses Verhalten kenne ich leider von mir selbst: Man will nur schnell etwas nachsehen, wartet auf eine Nachricht von der Arbeit oder überbrückt eine Gesprächspause. Aus einer Minute werden dann zehn.',
      'Das bleibt nicht ohne Folgen. Kinder, deren Eltern ständig auf das Display schauen, fühlen sich unwichtig. Außerdem isst man mehr, wenn man abgelenkt ist, und merkt gar nicht, wie gut es schmeckt.',
      'Bei uns steht deshalb ein Brotkorb im Flur, in den alle ihre Geräte legen. Wer zuerst danach greift, spült ab.',
      'Ich habe diese Woche schon dreimal gespült. Welche Regeln gelten bei euch?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعرض مثالاً؟',
        answer: 'Aus einer Minute werden so zum Beispiel schnell zehn.',
        distractors: [
          'Folglich sollte man es ganz verbieten.',
          'Man muss zusammenfassend sagen, dass …',
          'Einerseits gefällt mir das Essen.',
        ],
        optionsAreGerman: true,
        explanation: 'المثال يوضّح الفكرة بحالة محدّدة: [[zum Beispiel]].',
      ),
    ],
    message: 'Viele greifen zum Handy, ___ eine Pause im Gespräch entsteht. Dadurch hört man einander kaum noch ___. Ein fester Platz für die Geräte könnte Abhilfe ___.',
    gaps: [
      WritingGap(
        answer: 'sobald',
        distractors: ['obwohl', 'damit'],
        explanation: 'أداة الربط هذه تفتح جملة فرعية، والفعل المصرّف في آخرها: [[sobald eine Pause … entsteht]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['auf', 'mit'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[man hört einander zu]].',
      ),
      WritingGap(
        answer: 'schaffen',
        distractors: ['geschaffen', 'zu schaffen'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[Abhilfe schaffen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-47',
    titleGerman: 'Nachbarschaftshilfe per App',
    title: 'مساعدة الجيران عبر تطبيق',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Nachbarschaftshilfe per App“.',
      'تكتب مشاركة في منتدى عن موضوع «مساعدة الجيران عبر تطبيق».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      '„Suche jemanden, der meine Schildkröte füttert“, las ich gestern in unserer Nachbarschafts-App. Eine Stunde später hatte sie drei Paten.',
      'Ich nutze die App gern, denn in einem Haus mit sechzig Wohnungen kennt man sonst niemanden.',
      'Praktisch ist vor allem, dass Hilfe schnell und kostenlos organisiert wird. Man leiht sich eine Bohrmaschine, findet einen verlorenen Schlüssel wieder oder verschenkt zu viel gekochte Suppe. Neu Zugezogene lernen auf diese Weise leichter Leute kennen.',
      'Ganz ungefährlich ist das freilich nicht. Wer öffentlich schreibt, dass er zwei Wochen verreist ist, lädt vielleicht auch Einbrecher ein. Außerdem werden manchmal Gerüchte über andere Nachbarn verbreitet, und ältere Menschen ohne Smartphone bleiben außen vor.',
      'Eine schöne Ergänzung wäre deshalb ein einfaches Brett im Hausflur, auf dem jeder mit Zetteln suchen und anbieten kann. Auch ein Hoffest im Jahr wirkt Wunder.',
      'Die Schildkröte heißt übrigens Rakete. Ich bin dienstags dran. Wie helft ihr euch im Haus?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich suche jemanden, der meine Blumen gießt.',
        distractors: [
          'Ich suche jemand, wer meine Blumen gießt.',
          'Ich suche jemanden, der gießt meine Blumen.',
          'Ich suche jemanden, den meine Blumen gießt.',
        ],
        optionsAreGerman: true,
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[jemanden, der … gießt]].',
      ),
    ],
    message: 'In der App kann man sich gegenseitig um Hilfe ___. Persönliche Angaben sollte man jedoch nicht für alle sichtbar ___. Wer kein Smartphone besitzt, darf nicht ausgeschlossen ___.',
    gaps: [
      WritingGap(
        answer: 'bitten',
        distractors: ['bieten', 'baten'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[um Hilfe bitten]].',
      ),
      WritingGap(
        answer: 'machen',
        distractors: ['tun', 'gemacht'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[sichtbar machen]].',
      ),
      WritingGap(
        answer: 'werden',
        distractors: ['worden', 'wird'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[darf … ausgeschlossen werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-48',
    titleGerman: 'Prüfungen am Computer',
    title: 'الامتحانات على الحاسوب',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Prüfungen am Computer“.',
      'تكتب مشاركة في منتدى عن موضوع «الامتحانات على الحاسوب».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Nennen Sie Nachteile für bestimmte Personen.',
        'اذكر عيوباً لبعض الأشخاص.',
      ),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Bei meiner letzten Sprachprüfung saß ich vor einem Bildschirm und hörte vierzig Tastaturen gleichzeitig. Es klang wie ein Hagelsturm.',
      'Trotz des Lärms finde ich digitale Prüfungen besser als solche auf Papier. Ich schreibe schneller und kann Sätze verschieben, ohne alles durchzustreichen.',
      'Auch für die Prüfer ist es angenehm, wenn sie keine unleserliche Handschrift entziffern müssen. Die Ergebnisse kommen früher, und niemand schleppt Kisten voller Papier durch das Land.',
      'Benachteiligt sind allerdings alle, die selten tippen. Eine ältere Dame neben mir suchte für jedes Wort die Buchstaben, obwohl ihr Deutsch viel besser war als meines. Und stürzt das System ab, bricht Panik aus.',
      'Aus diesem Grund sollte man bei der Anmeldung zwischen Papier und Computer wählen dürfen. Außerdem müssten alle vorher kostenlos üben können, und zwar mit demselben Programm.',
      'Die Dame hat trotzdem bestanden, mit besserer Note als ich. Was wäre euch lieber?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Stürzt das System ab, bricht Panik aus.',
        distractors: [
          'Stürzt das System ab, Panik bricht aus.',
          'Das System stürzt ab, ausbricht Panik.',
          'Wenn stürzt das System ab, bricht Panik aus.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط بلا [[wenn]]: الفعل في أول الجملة: [[stürzt … ab, bricht … aus]].',
      ),
    ],
    message: 'Am Computer kann man Fehler leicht ___. Wer nur langsam tippt, ist ___ im Nachteil. Vor der Prüfung sollte jeder die Möglichkeit haben, das Programm ___ testen.',
    gaps: [
      WritingGap(
        answer: 'korrigieren',
        distractors: ['korrigiert', 'zu korrigieren'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[kann … korrigieren]].',
      ),
      WritingGap(
        answer: 'jedoch',
        distractors: ['sondern', 'zumal'],
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[wer …, ist jedoch]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['um', 'für'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[die Möglichkeit haben, … zu testen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b2-1-49',
    titleGerman: 'Alte Bräuche bewahren',
    title: 'الحفاظ على التقاليد القديمة',
    situation: Phrase(
      'Sie schreiben einen Forumsbeitrag zum Thema „Alte Bräuche bewahren“.',
      'تكتب مشاركة في منتدى عن موضوع «الحفاظ على التقاليد القديمة».',
    ),
    points: [
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
      Phrase(
        'Nennen Sie Gründe, warum manche Bräuche verschwinden.',
        'اذكر أسباب اختفاء بعض التقاليد.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Mein Großvater konnte aus Weidenzweigen Körbe flechten. Mein Vater konnte es fast. Ich kann eine Tüte öffnen.',
      'Mich macht das ein wenig traurig, denn ich glaube, dass uns Bräuche zeigen, woher wir kommen. Alles bewahren muss man deshalb aber nicht.',
      'Viele Traditionen sterben aus, weil sie im Alltag keinen Nutzen mehr haben oder zu viel Zeit kosten. Junge Leute ziehen außerdem in die Stadt, und in den Dörfern bleibt niemand, der das Fest organisiert.',
      'Verschwindet ein Brauch, geht mehr verloren als ein Datum im Kalender. Es fehlen auch die Lieder, die Rezepte und vor allem der Anlass, sich zu treffen.',
      'Retten könnte man manches, indem Schulen alte Handwerker einladen oder indem man Bräuche verändert. In unserem Ort dürfen beim Umzug seit Kurzem auch Mädchen trommeln, und plötzlich machen doppelt so viele mit.',
      'Im Herbst lerne ich Körbe flechten. Mein Großvater ist 91 und sehr streng. Welchen Brauch würdet ihr gern behalten?',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Verschwindet ein Brauch, geht viel Wissen verloren.',
        distractors: [
          'Verschwindet ein Brauch, viel Wissen geht verloren.',
          'Ein Brauch verschwindet, wenn geht viel Wissen verloren.',
          'Falls verschwindet ein Brauch, geht viel Wissen verloren.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط بلا [[wenn]]: الفعل في أول الجملة: [[verschwindet ein Brauch, geht …]].',
      ),
    ],
    message: 'Manche Traditionen passen nicht mehr ___ unserem Leben. Trotzdem sollte man sie nicht einfach ___. Oft genügt es, sie ein wenig zu ___.',
    gaps: [
      WritingGap(
        answer: 'zu',
        distractors: ['mit', 'für'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[passen zu]].',
      ),
      WritingGap(
        answer: 'vergessen',
        distractors: ['vergisst', 'zu vergessen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollte … vergessen]].',
      ),
      WritingGap(
        answer: 'verändern',
        distractors: ['verändert', 'verändernd'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[es genügt, … zu verändern]].',
      ),
    ],
  ),
];
