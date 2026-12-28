import '../../models/reading.dart';

/// نصوص A2 القصيرة (إعلانات، رسائل، لوحات، مواعيد… كيف قراءة امتحان A2): مع
/// الـ20 الأوائل في `a2_readings.dart`، نص لكل نهار من الـ70 متاع المستوى
/// (`docs/daily_content_plan.md`). محتوى أصلي، والأسماء والأماكن خيالية.

const a2Reading21 = ReadingPassage(
  id: 'a2-reading-21',
  levelCode: 'A2',
  afterLessonId: 'a2-01-dative-articles',
  title: 'Geschenke für die Familie',
  titleTranslation: 'هدايا للعائلة',
  text:
      'Karim fliegt am Freitag nach Tunis. '
      'Er möchte der Familie Geschenke geben und geht heute in die Stadt.\n\n'
      'Der Oma kauft er ein Parfüm. '
      'Dem Opa schenkt er Schokolade, denn er isst sie so gern. '
      'Seiner Schwester möchte er eine Kette kaufen, aber sie ist zu teuer. '
      'Er nimmt ein Armband. '
      'Es kostet nur 25 Euro.\n\n'
      'Die Verkäuferin packt alles ein. '
      '„Möchten Sie auch eine Schleife?“ '
      '„Ja, bitte, eine rote!“ '
      'Jetzt hat Karim kein Geld für den Bus. '
      'Kein Problem: Er geht zu Fuß.',
  questions: [
    ReadingChoice(
      question: 'Wem schenkt Karim die Schokolade?',
      options: ['der Oma', 'dem Opa', 'der Schwester'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum kauft er keine Kette?',
      options: [
        'Sie kostet zu viel.',
        'Sie ist nicht schön.',
        'Seine Schwester hat schon eine.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Verkäuferin packt die Geschenke ein.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Karim fährt mit dem Bus nach Hause.',
      answer: false,
    ),
  ],
);

const a2Reading22 = ReadingPassage(
  id: 'a2-reading-22',
  levelCode: 'A2',
  afterLessonId: 'a2-02-dative-pronouns',
  title: 'Was ziehe ich an?',
  titleTranslation: 'ماذا ألبس؟',
  text:
      'Lisa: Hilfe! '
      'Morgen heiratet mein Bruder. '
      'Gefällt dir das grüne Kleid?\n\n'
      'Amira: Es gefällt mir gut, aber es ist zu sportlich. '
      'Hast du kein elegantes Kleid?\n\n'
      'Lisa: Doch, ein schwarzes aus Seide. '
      'Es gehört meiner Mutter.\n\n'
      'Amira: Das ist perfekt! '
      'Und dazu meine Ohrringe. '
      'Ich leihe sie dir gern.\n\n'
      'Lisa: Danke! '
      'Und was zieht dein Mann an?\n\n'
      'Amira: Einen Anzug und eine gestreifte Krawatte. '
      'Sie ist altmodisch, aber sie gefällt ihm.\n\n'
      'Lisa: Dann sehen wir uns morgen um elf!',
  questions: [
    ReadingChoice(
      question: 'Was zieht Lisa morgen an?',
      options: ['das grüne Kleid', 'das schwarze Kleid', 'einen Anzug'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was leiht Amira Lisa?',
      options: ['ein Kleid', 'eine Krawatte', 'Ohrringe'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Das schwarze Kleid ist aus Wolle.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Krawatte gefällt Amiras Mann.',
      answer: true,
    ),
  ],
);

const a2Reading23 = ReadingPassage(
  id: 'a2-reading-23',
  levelCode: 'A2',
  afterLessonId: 'a2-03-dative-verbs',
  title: 'Ein Zettel im Treppenhaus',
  titleTranslation: 'ورقة على الدرج',
  text:
      'Liebe Nachbarn,\n\n'
      'am Samstag habe ich Geburtstag und feiere mit Freunden in meiner Wohnung. '
      'Es ist vielleicht ein bisschen laut. '
      'Das tut mir leid! '
      'Um elf Uhr machen wir die Musik aus.\n\n'
      'Stört Sie der Lärm? '
      'Dann klingeln Sie bitte bei mir oder rufen Sie mich an. '
      'Meine Nummer ist 0151 555 21 08.\n\n'
      'Oder kommen Sie doch auch! '
      'Es gibt Kuchen, Tee und Salat.\n\n'
      'Ich danke Ihnen!\n\n'
      'Ihr Mitbewohner Malik, dritter Stock links',
  questions: [
    ReadingChoice(
      question: 'Warum schreibt Malik?',
      options: [
        'Er sucht eine Wohnung.',
        'Er macht eine Party.',
        'Die Nachbarn sind zu laut.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Es ist zu laut. Was sollen die Nachbarn machen?',
      options: [
        'die Polizei rufen',
        'die Musik ausmachen',
        'bei Malik klingeln',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Um elf Uhr ist die Musik aus.', answer: true),
    ReadingTrueFalse(
      statement: 'Die Nachbarn dürfen nicht zur Party kommen.',
      answer: false,
    ),
  ],
);

const a2Reading24 = ReadingPassage(
  id: 'a2-reading-24',
  levelCode: 'A2',
  afterLessonId: 'a2-04-dative-prepositions',
  title: 'Der Weg zum Schwimmbad',
  titleTranslation: 'الطريق إلى المسبح',
  text:
      'Hallo Ben,\n\n'
      'du möchtest mit mir ins Schwimmbad gehen? '
      'Super! '
      'Es liegt in der Nähe von meiner Wohnung.\n\n'
      'Du kommst mit der U-Bahn bis zum Marktplatz. '
      'Von dort gehst du zu Fuß durch die Fußgängerzone. '
      'Beim Kiosk gehst du links. '
      'Nach fünf Minuten siehst du einen großen Parkplatz. '
      'Das Schwimmbad ist gegenüber der Tankstelle.\n\n'
      'Ich bin um drei Uhr da. '
      'Außer mir kommen noch Sami und Julia. '
      'Bring bitte Wasser mit!\n\n'
      'Bis morgen\n\n'
      'Nour',
  questions: [
    ReadingChoice(
      question: 'Wie kommt Ben zum Marktplatz?',
      options: ['zu Fuß', 'mit dem Rad', 'mit der U-Bahn'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Wo ist das Schwimmbad?',
      options: [
        'beim Marktplatz',
        'gegenüber der Tankstelle',
        'neben dem Kiosk',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Nour kommt allein ins Schwimmbad.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Ben soll Wasser mitbringen.', answer: true),
  ],
);

const a2Reading25 = ReadingPassage(
  id: 'a2-reading-25',
  levelCode: 'A2',
  afterLessonId: 'a2-04-dative-prepositions',
  title: 'Mein Stadtteil',
  titleTranslation: 'حيّي',
  text:
      'Ich heiße Hanna und wohne seit acht Jahren in einem Stadtteil von Dresden. '
      'Hier gefällt es mir sehr.\n\n'
      'Mit dem Rad bin ich in zehn Minuten bei der Arbeit, denn es gibt einen neuen Radweg. '
      'Meine Kinder gehen zu Fuß zur Schule. '
      'Nach der Schule spielen sie auf dem Spielplatz.\n\n'
      'Zum Einkaufen gehe ich ins Einkaufszentrum. '
      'Da gibt es auch eine Reinigung und eine Werkstatt für Fahrräder.\n\n'
      'Nur einen Park haben wir leider nicht. '
      'Am Sonntag fahren wir deshalb aus der Stadt.',
  questions: [
    ReadingChoice(
      question: 'Wie fährt Hanna zur Arbeit?',
      options: ['mit dem Rad', 'mit dem Bus', 'mit dem Auto'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was gibt es im Stadtteil nicht?',
      options: ['einen Spielplatz', 'eine Reinigung', 'einen Park'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Hanna wohnt seit einem Jahr in Dresden.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Kinder gehen zu Fuß zur Schule.',
      answer: true,
    ),
  ],
);

const a2Reading26 = ReadingPassage(
  id: 'a2-reading-26',
  levelCode: 'A2',
  afterLessonId: 'a2-05-accusative-prepositions',
  title: 'Das Spiel am Samstag',
  titleTranslation: 'مباراة السبت',
  text:
      'Am Samstag hat unsere Mannschaft gegen Grün-Weiß Altenau gespielt. '
      '200 Zuschauer sind in die Halle gekommen.\n\n'
      'Ohne unseren Spieler Nico – er ist krank – war das Spiel schwer. '
      'Nach zehn Minuten hatten die anderen schon ein Tor. '
      'Dann hat unser Trainer mit den Spielern gesprochen. '
      'Das hat geholfen! '
      'Am Ende hatten wir drei Tore und Altenau zwei.\n\n'
      '„Das ist ein Sieg für Nico“, sagt der Trainer. '
      'Das nächste Training ist am Dienstag um 18 Uhr. '
      'Neue Spieler sind willkommen!',
  questions: [
    ReadingChoice(
      question: 'Warum hat Nico nicht gespielt?',
      options: [
        'Er war krank.',
        'Er war im Urlaub.',
        'Er hatte kein Training.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie viele Tore hatte unsere Mannschaft am Ende?',
      options: ['zwei', 'drei', 'zehn'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Am Anfang hatte Altenau ein Tor.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Neue Spieler dürfen nicht kommen.',
      answer: false,
    ),
  ],
);

const a2Reading27 = ReadingPassage(
  id: 'a2-reading-27',
  levelCode: 'A2',
  afterLessonId: 'a2-06-two-way-location',
  title: 'Wo ist der Schlüssel?',
  titleTranslation: 'أين المفتاح؟',
  text:
      'Herr Lang sucht seinen Autoschlüssel. '
      'Er liegt nicht auf der Kommode und auch nicht auf dem Schreibtisch.\n\n'
      '„Hängt er vielleicht am Haken?“, fragt seine Frau. '
      'Nein, da hängt nur ihre Jacke. '
      'Herr Lang sieht unter dem Bett und hinter dem Vorhang nach. '
      'Dort findet er zwei Socken und einen Ball, aber keinen Schlüssel.\n\n'
      'Dann kommt sein Sohn Tim. '
      '„Papa, was steckt da in der Tür?“ '
      'Der Schlüssel! '
      'Er steckt seit gestern Abend in der Haustür. '
      'Zum Glück ist das Auto noch da.',
  questions: [
    ReadingChoice(
      question: 'Was hängt am Haken?',
      options: ['eine Jacke', 'ein Schlüssel', 'ein Vorhang'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wer findet den Schlüssel?',
      options: ['Herr Lang', 'Frau Lang', 'Tim'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Herr Lang hat einen Ball gefunden.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Das Auto ist weg.', answer: false),
  ],
);

const a2Reading28 = ReadingPassage(
  id: 'a2-reading-28',
  levelCode: 'A2',
  afterLessonId: 'a2-06-two-way-location',
  title: 'Ein kleines Büro',
  titleTranslation: 'مكتب صغير',
  text:
      'Seit einem Monat arbeite ich zu Hause. '
      'Mein Büro ist im Schlafzimmer, zwischen dem Schrank und dem Fenster.\n\n'
      'An der Wand steht ein kleiner Schreibtisch. '
      'Da stehen mein Computer und eine Lampe. '
      'Über dem Schreibtisch hängt ein Foto von meinen Kindern. '
      'Die Bücher liegen auf dem Boden, denn ich habe kein Regal.\n\n'
      'Es gibt nur ein Problem: Die Steckdose ist hinter dem Bett! '
      'Das Kabel ist zu kurz. '
      'Deshalb sitze ich oft mit dem Laptop in der Küche.',
  questions: [
    ReadingChoice(
      question: 'Wo ist das Büro?',
      options: ['in der Küche', 'im Schlafzimmer', 'im Wohnzimmer'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hängt über dem Schreibtisch?',
      options: ['eine Lampe', 'ein Regal', 'ein Foto'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Die Bücher stehen im Regal.', answer: false),
    ReadingTrueFalse(
      statement: 'Die Steckdose ist hinter dem Bett.',
      answer: true,
    ),
  ],
);

const a2Reading29 = ReadingPassage(
  id: 'a2-reading-29',
  levelCode: 'A2',
  afterLessonId: 'a2-07-two-way-direction',
  title: 'Der Umzug',
  titleTranslation: 'الانتقال',
  text:
      '8.00 Uhr: Die Helfer sind da. '
      'Wir tragen die Kartons in den Transporter.\n\n'
      '10.30 Uhr: Alles ist im Transporter. '
      'Nur das Sofa ist zu groß für die Tür! '
      'Wir müssen es abbauen.\n\n'
      '12.00 Uhr: Wir sind in der neuen Wohnung. '
      'Die Möbel stellen wir zuerst ins Wohnzimmer. '
      'Die Lampe hängen wir über den Tisch.\n\n'
      '15.00 Uhr: Pause! '
      'Mama bringt Suppe und Brot.\n\n'
      '18.00 Uhr: Wir haben kein Licht! '
      'Wo ist die Glühbirne? '
      'Sie liegt in einer Kiste, aber in welcher?\n\n'
      '22.00 Uhr: Wir schlafen auf dem Boden. '
      'Das Bett bauen wir morgen auf.',
  questions: [
    ReadingChoice(
      question: 'Was ist das Problem mit dem Sofa?',
      options: [
        'Es ist kaputt.',
        'Es passt nicht durch die Tür.',
        'Es ist noch im Transporter.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was findet die Familie am Abend nicht?',
      options: ['die Glühbirne', 'die Suppe', 'den Tisch'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Mama bringt etwas zu essen.', answer: true),
    ReadingTrueFalse(statement: 'Die Familie schläft im Bett.', answer: false),
  ],
);

const a2Reading30 = ReadingPassage(
  id: 'a2-reading-30',
  levelCode: 'A2',
  afterLessonId: 'a2-08-time-prepositions',
  title: 'Kurse an der Volkshochschule',
  titleTranslation: 'دورات في المدرسة الشعبية',
  text:
      'Volkshochschule Lindau – das neue Semester beginnt am 15. '
      'September!\n\n'
      'Kochen für Anfänger: vier Abende, immer mittwochs von 18 bis 21 Uhr, 60 Euro.\n\n'
      'Französisch für Fortgeschrittene: vom 16. '
      'September bis zum 9. '
      'Dezember, dienstags um 19 Uhr, 110 Euro.\n\n'
      'Fotografieren: ein Wochenende im Oktober, 45 Euro. '
      'Bitte bringen Sie Ihren Fotoapparat mit!\n\n'
      'Bis zum 1. '
      'September können Sie sich im Büro oder im Internet anmelden. '
      'Studenten bezahlen nur die Hälfte. '
      'In jedem Kurs sind höchstens zwölf Teilnehmer.',
  questions: [
    ReadingChoice(
      question: 'Welcher Kurs dauert nur ein Wochenende?',
      options: ['Kochen', 'Französisch', 'Fotografieren'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Bis wann kann man sich anmelden?',
      options: ['bis zum 1. September', 'bis zum 15. September', 'bis Oktober'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Ein Student bezahlt für den Kochkurs 30 Euro.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Französischkurs ist für Anfänger.',
      answer: false,
    ),
  ],
);

const a2Reading31 = ReadingPassage(
  id: 'a2-reading-31',
  levelCode: 'A2',
  afterLessonId: 'a2-08-time-prepositions',
  title: 'Nach der Prüfung',
  titleTranslation: 'بعد الامتحان',
  text:
      'Hallo Papa,\n\n'
      'ich habe die Prüfung bestanden! '
      'Vor drei Tagen habe ich den Brief bekommen. '
      'Meine Note ist „gut“.\n\n'
      'Seit einem Jahr lerne ich jetzt Deutsch. '
      'Am Anfang war der Unterricht sehr schwer für mich. '
      'Aber unsere Kursleiterin, Frau Weiß, ist toll. '
      'Sie unterrichtet seit zwanzig Jahren.\n\n'
      'Zwei Teilnehmer sind leider durchgefallen. '
      'Sie machen die Prüfung in drei Monaten noch einmal.\n\n'
      'Im Winter mache ich den nächsten Kurs. '
      'Und in den Ferien komme ich zu euch!\n\n'
      'Deine Salma',
  questions: [
    ReadingChoice(
      question: 'Wie lange lernt Salma schon Deutsch?',
      options: ['seit drei Monaten', 'seit einem Jahr', 'seit zwanzig Jahren'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was macht Salma im Winter?',
      options: [
        'Sie macht die Prüfung noch einmal.',
        'Sie besucht einen neuen Kurs.',
        'Sie unterrichtet Deutsch.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Alle Teilnehmer haben die Prüfung bestanden.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Salma findet Frau Weiß sehr gut.',
      answer: true,
    ),
  ],
);

const a2Reading32 = ReadingPassage(
  id: 'a2-reading-32',
  levelCode: 'A2',
  afterLessonId: 'a2-09-perfect-separable',
  title: 'Ein Montag im Büro',
  titleTranslation: 'يوم اثنين في المكتب',
  text:
      'Frau Öztürk hat heute viel gearbeitet. '
      'Um acht Uhr hat sie den Computer eingeschaltet, aber der Bildschirm war schwarz. '
      'Ein Kollege hat ihr geholfen.\n\n'
      'Um neun hat die Besprechung angefangen. '
      'Alle haben über die neuen Kunden gesprochen. '
      'Frau Öztürk hat das Protokoll geschrieben und es an die Abteilung geschickt.\n\n'
      'Mittags hat sie in der Kantine gegessen. '
      'Danach hat sie die Unterlagen ausgedruckt und zur Post gebracht.\n\n'
      'Um 17 Uhr hatte sie Feierabend. '
      'Da hat ihr Chef angerufen: „Können Sie morgen eine Stunde früher kommen?“',
  questions: [
    ReadingChoice(
      question: 'Was war um acht Uhr das Problem?',
      options: ['der Drucker', 'der Bildschirm', 'das Telefon'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hat Frau Öztürk in der Besprechung gemacht?',
      options: [
        'Sie hat das Protokoll geschrieben.',
        'Sie hat telefoniert.',
        'Sie hat Kaffee gemacht.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Sie hat mittags zu Hause gegessen.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Morgen soll sie früher kommen.', answer: true),
  ],
);

const a2Reading33 = ReadingPassage(
  id: 'a2-reading-33',
  levelCode: 'A2',
  afterLessonId: 'a2-09-perfect-separable',
  title: 'Drei Nachrichten vom Chef',
  titleTranslation: 'ثلاث رسائل من المدير',
  text:
      '9.10 Uhr\n\n'
      'Guten Morgen, Herr Said! '
      'Haben Sie die Akte Meier schon bearbeitet? '
      'Ich brauche sie bis elf Uhr.\n\n'
      '10.45 Uhr\n\n'
      'Danke, ich habe die Akte erhalten. '
      'Auf Seite drei haben Sie die Telefonnummer vergessen. '
      'Bitte verbessern Sie das und drucken Sie zwei Kopien aus. '
      'Der Drucker im ersten Stock ist kaputt. '
      'Nehmen Sie den Drucker neben der Kantine.\n\n'
      '15.30 Uhr\n\n'
      'Alles perfekt! '
      'Sie haben diese Woche schon vier Überstunden gemacht. '
      'Gehen Sie heute bitte um 16 Uhr nach Hause. '
      'Schönen Feierabend!',
  questions: [
    ReadingChoice(
      question: 'Was fehlt in der Akte?',
      options: ['eine Telefonnummer', 'eine Adresse', 'eine Kopie'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Welchen Drucker soll Herr Said nehmen?',
      options: [
        'den im ersten Stock',
        'den neben der Kantine',
        'den im Büro vom Chef',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Herr Said soll zwei Kopien machen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Herr Said muss heute bis 18 Uhr arbeiten.',
      answer: false,
    ),
  ],
);

const a2Reading34 = ReadingPassage(
  id: 'a2-reading-34',
  levelCode: 'A2',
  afterLessonId: 'a2-10-perfect-mixed',
  title: 'Ohne Fernsehen',
  titleTranslation: 'بلا تلفاز',
  text:
      'Familie Kaufmann hat etwas probiert: eine Woche ohne Fernsehen und ohne Handy!\n\n'
      '„Am ersten Tag habe ich immer an meine Serie gedacht“, erzählt Mia, 14. '
      '„Das war schwer. '
      'Dann haben wir abends zusammen gekocht und viel diskutiert.“\n\n'
      'Ihr Vater hat jeden Tag eine Zeitschrift gelesen. '
      'Die Mutter hat mit ihrer Schwester in Bern telefoniert – mit dem alten Telefon!\n\n'
      '„Hat es gut funktioniert?“, fragt unsere Journalistin. '
      'Mia lacht: „Ja, aber heute Abend kommt meine Serie. '
      'Da darf mich niemand stören!“',
  questions: [
    ReadingChoice(
      question: 'Was hat die Familie eine Woche nicht gemacht?',
      options: ['ferngesehen', 'gekocht', 'telefoniert'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was hat der Vater gemacht?',
      options: [
        'Er hat eine Serie gesehen.',
        'Er hat gelesen.',
        'Er hat seine Schwester besucht.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Mutter hat mit ihrer Schwester gesprochen.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Mia sieht nie wieder fern.', answer: false),
  ],
);

const a2Reading35 = ReadingPassage(
  id: 'a2-reading-35',
  levelCode: 'A2',
  afterLessonId: 'a2-11-past-modal-verbs',
  title: 'Meine Schulzeit',
  titleTranslation: 'أيام المدرسة',
  text:
      'Großvater Heinz ist 82 und erzählt:\n\n'
      '„In meiner Schulzeit waren wir vierzig Kinder in einer Klasse. '
      'Der Lehrer war sehr streng. '
      'Wir durften im Unterricht nicht sprechen und mussten immer gerade sitzen.\n\n'
      'Nach der Schule musste ich meinem Vater im Garten helfen. '
      'Erst danach durfte ich Fußball spielen. '
      'Ich wollte gern Musik machen, aber meine Eltern hatten kein Geld für eine Gitarre.\n\n'
      'Mit zwölf hatte ich mein erstes Taschengeld: fünfzig Pfennig! '
      'Damit konnte ich ein Eis kaufen. '
      'Das war schön!“',
  questions: [
    ReadingChoice(
      question: 'Was musste Heinz nach der Schule machen?',
      options: ['Hausaufgaben', 'seinem Vater helfen', 'Gitarre spielen'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum hatte er keine Gitarre?',
      options: [
        'Er wollte keine.',
        'Der Lehrer war dagegen.',
        'Seine Eltern hatten kein Geld.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'In der Klasse waren vierzig Kinder.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Kinder durften im Unterricht sprechen.',
      answer: false,
    ),
  ],
);

const a2Reading36 = ReadingPassage(
  id: 'a2-reading-36',
  levelCode: 'A2',
  afterLessonId: 'a2-12-past-narration',
  title: 'Neu in Deutschland',
  titleTranslation: 'جديدة في ألمانيا',
  text:
      'Lina ist vor sechs Jahren nach Deutschland gekommen. '
      'Damals war sie 25.\n\n'
      '„Am Anfang war alles fremd“, sagt sie. '
      '„Ich hatte Heimweh und konnte mit niemandem sprechen. '
      'Es gab so viele Papiere! '
      'Dann habe ich einen Integrationskurs besucht. '
      'Dort habe ich meine Freundin Olga kennengelernt. '
      'Ihre Muttersprache ist Ukrainisch, aber wir sprechen Deutsch zusammen.“\n\n'
      'Heute arbeitet Lina als Bäckerin. '
      'Ihre Tochter wächst mit zwei Sprachen auf. '
      '„Das ist eine große Chance für sie“, meint Lina.',
  questions: [
    ReadingChoice(
      question: 'Wo hat Lina ihre Freundin gefunden?',
      options: ['bei der Arbeit', 'im Integrationskurs', 'im Haus'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welche Sprache sprechen Lina und Olga zusammen?',
      options: ['Deutsch', 'Ukrainisch', 'Arabisch'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Am Anfang war das Leben in Deutschland leicht für Lina.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Linas Tochter spricht zwei Sprachen.',
      answer: true,
    ),
  ],
);

const a2Reading37 = ReadingPassage(
  id: 'a2-reading-37',
  levelCode: 'A2',
  afterLessonId: 'a2-12-past-narration',
  title: 'Andere Länder',
  titleTranslation: 'بلدان أخرى',
  text:
      'Forum „Leben in einer neuen Kultur“\n\n'
      'Tarek: Welche Gewohnheit war für euch am Anfang fremd?\n\n'
      'Mei: Das Mittagessen! '
      'Bei uns essen wir mittags und abends warm. '
      'Hier gab es abends nur Brot und Käse.\n\n'
      'Pedro: Die Zeit. '
      'Meine Kollegen waren immer fünf Minuten früher da. '
      'Ich war fünf Minuten später da und habe mich geschämt.\n\n'
      'Tarek: Bei mir war es der Sonntag. '
      'Alle Geschäfte waren geschlossen! '
      'Ich musste bei der Nachbarin um Milch bitten. '
      'So habe ich sie kennengelernt. '
      'Heute ist sie meine Freundin.',
  questions: [
    ReadingChoice(
      question: 'Was war für Mei fremd?',
      options: ['das kalte Essen am Abend', 'die Uhrzeiten', 'der Sonntag'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was war Pedros Problem?',
      options: [
        'Er hatte keine Milch.',
        'Er war nicht pünktlich.',
        'Er hatte keine Kollegen.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Am Sonntag konnte Tarek nicht einkaufen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Tarek kennt seine Nachbarin nicht.',
      answer: false,
    ),
  ],
);

const a2Reading38 = ReadingPassage(
  id: 'a2-reading-38',
  levelCode: 'A2',
  afterLessonId: 'a2-13-comparative',
  title: 'Stadt oder Land?',
  titleTranslation: 'المدينة أم الريف؟',
  text:
      'Petra: Ich wohne lieber in der Großstadt. '
      'Hier ist es lebendiger als auf dem Land. '
      'Es gibt mehr Kinos, und ich finde leichter Arbeit.\n\n'
      'Uwe: Aber die Luft ist schlechter, und die Wohnungen sind viel teurer! '
      'Bei uns im Dorf bezahle ich weniger und habe einen großen Garten.\n\n'
      'Petra: Und wie kommst du zur Arbeit?\n\n'
      'Uwe: Mit dem Auto. '
      'Ich brauche vierzig Minuten. '
      'Das ist ein Nachteil. '
      'Im Winter ist es noch länger.\n\n'
      'Petra: Ich brauche mit der U-Bahn nur zehn!\n\n'
      'Uwe: Dafür höre ich morgens die Vögel und du nur den Verkehr.',
  questions: [
    ReadingChoice(
      question: 'Was findet Petra in der Großstadt besser?',
      options: [
        'die Luft',
        'Es gibt mehr Kinos.',
        'Die Wohnungen sind billiger.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was ist für Uwe ein Nachteil?',
      options: ['der Weg zur Arbeit', 'der Garten', 'die Miete'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Petra ist schneller bei der Arbeit als Uwe.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Uwe hat keinen Garten.', answer: false),
  ],
);

const a2Reading39 = ReadingPassage(
  id: 'a2-reading-39',
  levelCode: 'A2',
  afterLessonId: 'a2-13-comparative',
  title: 'Zwei Hotels',
  titleTranslation: 'فندقان',
  text:
      'Hotel Sonne: Das Hotel liegt mitten in der Kleinstadt Bergen. '
      'Das Zimmer kostet 65 Euro. '
      'Die Zimmer sind klein, aber sauber. '
      'Zum Bahnhof sind es nur fünf Minuten. '
      'Leider ist es nachts ein bisschen laut.\n\n'
      'Hotel Waldblick: Hier ist es viel ruhiger, denn das Hotel liegt nicht in der Stadt, sondern am Wald. '
      'Die Zimmer sind größer und haben einen Balkon. '
      'Das Frühstück ist besser als im Hotel Sonne. '
      'Ein Zimmer kostet 95 Euro. '
      'Ein Bus fährt jede Stunde in die Stadt.',
  questions: [
    ReadingChoice(
      question: 'Welches Hotel ist günstiger?',
      options: ['Hotel Sonne', 'Hotel Waldblick', 'Beide kosten gleich viel.'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was ist im Hotel Waldblick besser?',
      options: ['die Nähe zum Bahnhof', 'das Frühstück', 'der Preis'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Im Hotel Waldblick ist es ruhiger als im Hotel Sonne.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Vom Hotel Waldblick fährt kein Bus in die Stadt.',
      answer: false,
    ),
  ],
);

const a2Reading40 = ReadingPassage(
  id: 'a2-reading-40',
  levelCode: 'A2',
  afterLessonId: 'a2-14-superlative',
  title: 'Das große Quiz',
  titleTranslation: 'المسابقة الكبيرة',
  text:
      'Wie gut kennen Sie die Welt? '
      'Fünf Fragen und die Antworten:\n\n'
      '1. '
      'Welcher Kontinent ist am größten? '
      'Asien. '
      'Dort wohnen auch die meisten Menschen.\n\n'
      '2. '
      'Welcher Berg ist am höchsten? '
      'Der Mount Everest. '
      'Der Gipfel liegt 8.849 Meter hoch.\n\n'
      '3. '
      'Welcher Ozean ist am tiefsten? '
      'Der Pazifik.\n\n'
      '4. '
      'Wo liegt die größte heiße Wüste der Erde? '
      'In Afrika. '
      'Sie heißt Sahara.\n\n'
      '5. '
      'Welches Land in Europa ist am kleinsten? '
      'Der Vatikan. '
      'Er ist kleiner als ein Quadratkilometer!\n\n'
      'Vier oder fünf richtig? '
      'Bravo! '
      'Null oder eins? '
      'Dann reisen Sie mehr!',
  questions: [
    ReadingChoice(
      question: 'Wo wohnen die meisten Menschen?',
      options: ['in Europa', 'in Afrika', 'in Asien'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was ist der Pazifik?',
      options: ['ein Ozean', 'eine Wüste', 'ein Berg'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Vatikan ist das kleinste Land in Europa.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Die Sahara liegt in Asien.', answer: false),
  ],
);

const a2Reading41 = ReadingPassage(
  id: 'a2-reading-41',
  levelCode: 'A2',
  afterLessonId: 'a2-15-adjective-definite',
  title: 'Wer ist das auf dem Foto?',
  titleTranslation: 'من في الصورة؟',
  text:
      'Schau mal, das ist ein altes Foto von meiner Familie. '
      'Der große Mann mit dem langen Bart ist mein Großvater. '
      'Neben ihm steht meine Großmutter in dem blauen Kleid. '
      'Sie war die beste Köchin im Dorf!\n\n'
      'Das kleine Mädchen mit dem Zopf ist meine Mutter. '
      'Sie war damals sechs. '
      'Und der junge Mann mit den lockigen Haaren? '
      'Das ist Onkel Farid. '
      'Heute hat er eine Glatze und trägt eine dicke Brille.\n\n'
      'Alle sagen, ich sehe ihm ähnlich. '
      'Hoffentlich nicht bei den Haaren!',
  questions: [
    ReadingChoice(
      question: 'Wer hat einen langen Bart?',
      options: ['Onkel Farid', 'der Großvater', 'der Vater'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wer ist das kleine Mädchen?',
      options: ['die Großmutter', 'die Schwester', 'die Mutter'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Onkel Farid hat heute lockige Haare.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Großmutter konnte sehr gut kochen.',
      answer: true,
    ),
  ],
);

const a2Reading42 = ReadingPassage(
  id: 'a2-reading-42',
  levelCode: 'A2',
  afterLessonId: 'a2-15-adjective-definite',
  title: 'Gesucht: Kater Milo',
  titleTranslation: 'مطلوب: القطّ ميلو',
  text:
      'Wer hat unseren Kater gesehen?\n\n'
      'Der kleine Kater heißt Milo und ist zwei Jahre alt. '
      'Er hat graue Haare und eine weiße Nase. '
      'Das linke Ohr ist ein bisschen kürzer als das rechte. '
      'Um den Hals trägt er ein rotes Band.\n\n'
      'Seit dem letzten Sonntag ist er weg. '
      'Vielleicht sitzt er in einem Garten oder in einem Keller. '
      'Bitte sehen Sie dort nach!\n\n'
      'Milo ist lieb, aber er hat Angst vor den großen Hunden.\n\n'
      'Haben Sie ihn gesehen? '
      'Bitte rufen Sie an: 0151 555 38 70. '
      'Die ganze Familie dankt Ihnen!',
  questions: [
    ReadingChoice(
      question: 'Wie sieht Milo aus?',
      options: [
        'weiß mit einer grauen Nase',
        'grau mit einer weißen Nase',
        'rot und weiß',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Seit wann ist Milo weg?',
      options: ['seit Sonntag', 'seit zwei Jahren', 'seit gestern'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Milo mag große Hunde.', answer: false),
    ReadingTrueFalse(statement: 'Das linke Ohr ist kürzer.', answer: true),
  ],
);

const a2Reading43 = ReadingPassage(
  id: 'a2-reading-43',
  levelCode: 'A2',
  afterLessonId: 'a2-16-adjective-indefinite',
  title: 'Mein bester Freund',
  titleTranslation: 'أفضل صديق لي',
  text:
      'Mein bester Freund heißt Elias. '
      'Wir kennen uns seit dem Kindergarten.\n\n'
      'Er ist ein lustiger Mensch und hat immer eine gute Idee. '
      'Bei fremden Leuten ist er aber ein bisschen schüchtern. '
      'Ich bin das Gegenteil: Ich spreche mit allen!\n\n'
      'Elias ist auch sehr geduldig. '
      'Einmal hat er drei Stunden auf mich gewartet, denn ich hatte die falsche Uhrzeit. '
      'Er war nicht böse. '
      'Er hatte ein dickes Buch dabei.\n\n'
      'Nur eine kleine Schwäche hat er: Er ist geizig! '
      'Den Kaffee bezahle immer ich.',
  questions: [
    ReadingChoice(
      question: 'Woher kennen sich die beiden Freunde?',
      options: ['von der Arbeit', 'aus dem Kindergarten', 'aus dem Internet'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was war das Problem bei dem Treffen?',
      options: [
        'Der Freund hatte die falsche Uhrzeit.',
        'Elias war krank.',
        'Elias hatte sein Buch vergessen.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Elias spricht gern mit fremden Leuten.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Elias gibt nicht gern Geld aus.',
      answer: true,
    ),
  ],
);

const a2Reading44 = ReadingPassage(
  id: 'a2-reading-44',
  levelCode: 'A2',
  afterLessonId: 'a2-17-adjective-no-article',
  title: 'Vom Flohmarkt',
  titleTranslation: 'من سوق الأشياء المستعملة',
  text:
      'Gebrauchte Möbel, alte Bücher, schöne Lampen – am ersten Sonntag im Monat ist Flohmarkt in Neustadt.\n\n'
      'Sandra kommt jedes Mal. '
      '„Heute habe ich ein richtiges Schnäppchen gemacht“, sagt sie. '
      '„Zwei Stühle aus gutem Holz für 15 Euro! '
      'Der Händler wollte zuerst 30.“\n\n'
      'Auch Herr Demir ist zufrieden. '
      'Er verkauft Spielzeug und Kleidung in gutem Zustand. '
      '„Meine Kinder sind groß, sie brauchen das nicht mehr. '
      'Bis jetzt habe ich 80 Euro verdient. '
      'Eine Quittung gibt es bei mir aber nicht!“',
  questions: [
    ReadingChoice(
      question: 'Was hat Sandra gekauft?',
      options: ['eine Lampe', 'alte Bücher', 'zwei Stühle'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Wie viel hat sie bezahlt?',
      options: ['15 Euro', '30 Euro', '80 Euro'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Flohmarkt ist jeden Sonntag.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Herr Demir verkauft Sachen von seinen Kindern.',
      answer: true,
    ),
  ],
);

const a2Reading45 = ReadingPassage(
  id: 'a2-reading-45',
  levelCode: 'A2',
  afterLessonId: 'a2-17-adjective-no-article',
  title: 'Die falschen Schuhe',
  titleTranslation: 'الحذاء الخطأ',
  text:
      'Sehr geehrte Damen und Herren,\n\n'
      'am 2. '
      'Mai habe ich in Ihrem Onlineshop schwarze Schuhe in Größe 38 gekauft. '
      'Heute ist die Lieferung gekommen. '
      'In dem Paket waren aber braune Schuhe in Größe 41!\n\n'
      'Ich möchte die Schuhe kostenlos zurückschicken. '
      'Bitte schicken Sie mir die richtigen, denn ich brauche sie bis zum 15. '
      'Mai. '
      'Da habe ich ein wichtiges Fest.\n\n'
      'Meine Bestellung hat die Nummer 7734. '
      'Die Schuhe waren im Angebot, ich habe also zehn Prozent Rabatt bekommen.\n\n'
      'Mit freundlichen Grüßen\n\n'
      'Marta Nowak',
  questions: [
    ReadingChoice(
      question: 'Was ist das Problem?',
      options: [
        'Die Lieferung ist nicht gekommen.',
        'Die Farbe und die Größe sind falsch.',
        'Die Schuhe sind kaputt.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was möchte Marta Nowak?',
      options: ['die richtigen Schuhe', 'ihr Geld', 'einen Rabatt'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Sie braucht die Schuhe am 15. Mai.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Marta trägt Größe 41.', answer: false),
  ],
);

const a2Reading46 = ReadingPassage(
  id: 'a2-reading-46',
  levelCode: 'A2',
  afterLessonId: 'a2-18-weil',
  title: 'Wie geht es dir heute?',
  titleTranslation: 'كيف حالك اليوم؟',
  text:
      'Vier Leute, vier Gefühle:\n\n'
      'Jonas, 19: „Ich bin aufgeregt, weil ich morgen die Führerscheinprüfung habe.“\n\n'
      'Amal, 34: „Ich bin stolz, weil mein Sohn heute zum ersten Mal allein Rad gefahren ist. '
      'Er ist nur einmal gefallen!“\n\n'
      'Herr Voss, 58: „Ich bin sauer. '
      'Mein Zug hatte wieder Verspätung, deshalb habe ich einen Termin verpasst.“\n\n'
      'Kim, 27: „Ich bin gestresst, weil ich so viel Arbeit habe. '
      'Aber heute Abend gehe ich tanzen. '
      'Dann habe ich bestimmt bessere Laune!“',
  questions: [
    ReadingChoice(
      question: 'Warum ist Amal stolz?',
      options: [
        'Ihr Sohn kann Rad fahren.',
        'Sie hat eine Prüfung bestanden.',
        'Sie hat viel Arbeit.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wer hat ein Problem mit dem Zug?',
      options: ['Jonas', 'Herr Voss', 'Kim'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Jonas hat die Prüfung schon gemacht.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Kim geht heute Abend tanzen.', answer: true),
  ],
);

const a2Reading47 = ReadingPassage(
  id: 'a2-reading-47',
  levelCode: 'A2',
  afterLessonId: 'a2-19-dass',
  title: 'Weniger Müll!',
  titleTranslation: 'نفايات أقلّ!',
  text:
      'Wie kann man im Alltag die Umwelt schützen? '
      'Wir haben drei Leute gefragt.\n\n'
      'Frau Sander: „Ich finde, dass wir zu viel Plastik kaufen. '
      'Ich nehme immer eine eigene Tasche mit und kaufe Obst ohne Verpackung.“\n\n'
      'Mehmet: „Ich glaube, dass kleine Dinge helfen. '
      'Ich dusche kürzer und mache das Licht aus. '
      'So spare ich Strom und Geld.“\n\n'
      'Lea: „Meine Eltern sagen, dass Mülltrennung wichtig ist. '
      'Bei uns muss ich den Biomüll nach unten bringen. '
      'Das ist umweltfreundlich, aber es riecht furchtbar!“',
  questions: [
    ReadingChoice(
      question: 'Was macht Frau Sander?',
      options: [
        'Sie duscht kürzer.',
        'Sie kauft Obst ohne Verpackung.',
        'Sie bringt den Biomüll weg.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was sagt Mehmet?',
      options: [
        'Auch kleine Dinge helfen.',
        'Mülltrennung ist unwichtig.',
        'Plastik ist praktisch.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Lea findet, dass der Biomüll schlecht riecht.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Mehmet spart kein Geld.', answer: false),
  ],
);

const a2Reading48 = ReadingPassage(
  id: 'a2-reading-48',
  levelCode: 'A2',
  afterLessonId: 'a2-19-dass',
  title: 'Die Pfandflaschen',
  titleTranslation: 'الزجاجات المسترجَعة',
  text:
      'Hallo Mama,\n\n'
      'heute habe ich etwas Neues gelernt. '
      'Gestern wollte ich zehn leere Flaschen wegwerfen. '
      'Da hat mein Mitbewohner laut „Stopp!“ '
      'gerufen. '
      'Er hat gesagt, dass man Pfandflaschen in den Supermarkt zurückbringen muss.\n\n'
      'Dort steht ein Automat. '
      'Man legt die Flaschen hinein und bekommt einen Zettel. '
      'An der Kasse gibt es dann Geld. '
      'Für zehn Flaschen habe ich 2,50 Euro bekommen!\n\n'
      'Jetzt weiß ich, dass Abfall auch Geld sein kann. '
      'Ich habe mir davon ein Eis gekauft.\n\n'
      'Dein Rafik',
  questions: [
    ReadingChoice(
      question: 'Was wollte Rafik mit den Flaschen machen?',
      options: ['sie wegwerfen', 'sie verkaufen', 'sie waschen'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wo bekommt man das Geld?',
      options: ['am Automaten', 'an der Kasse', 'beim Mitbewohner'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Rafik hat für die Flaschen Geld bekommen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Mit dem Geld hat er Brot gekauft.',
      answer: false,
    ),
  ],
);

const a2Reading49 = ReadingPassage(
  id: 'a2-reading-49',
  levelCode: 'A2',
  afterLessonId: 'a2-20-wenn',
  title: 'Karte weg!',
  titleTranslation: 'ضاعت البطاقة!',
  text:
      'Was müssen Sie tun, wenn Sie Ihre Bankkarte verlieren?\n\n'
      '1. '
      'Rufen Sie sofort Ihre Bank an. '
      'Wenn die Karte weg ist, kann ein Dieb damit bezahlen.\n\n'
      '2. '
      'Sagen Sie Ihren Namen und Ihre IBAN. '
      'Die PIN dürfen Sie niemandem sagen, auch nicht der Bank!\n\n'
      '3. '
      'Gehen Sie zur Polizei, wenn Sie glauben, dass jemand die Karte gestohlen hat.\n\n'
      '4. '
      'Sehen Sie Ihr Konto in den nächsten Tagen genau an.\n\n'
      'Eine neue Karte bekommen Sie nach ungefähr einer Woche. '
      'Sie kostet 10 Euro. '
      'Falls Sie Bargeld brauchen, kommen Sie mit Ihrem Ausweis zu uns.',
  questions: [
    ReadingChoice(
      question: 'Was soll man zuerst machen?',
      options: ['zur Polizei gehen', 'die Bank anrufen', 'eine Woche warten'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was darf man niemandem sagen?',
      options: ['den Namen', 'die IBAN', 'die PIN'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Die neue Karte ist kostenlos.', answer: false),
    ReadingTrueFalse(
      statement: 'Für Bargeld braucht man einen Ausweis.',
      answer: true,
    ),
  ],
);

const a2Reading50 = ReadingPassage(
  id: 'a2-reading-50',
  levelCode: 'A2',
  afterLessonId: 'a2-21-indirect-questions',
  title: 'In der Warteschleife',
  titleTranslation: 'في انتظار الردّ',
  text:
      '„Willkommen beim Kundenservice von Telmax. '
      'Bitte warten Sie!“ '
      'Herr Haas wartet schon seit zwanzig Minuten und hört immer die gleiche Musik.\n\n'
      'Endlich spricht eine Frau mit ihm. '
      'Er möchte wissen, warum seine Rechnung so hoch ist. '
      '„Können Sie mir sagen, ob Sie im Ausland telefoniert haben?“, fragt sie. '
      '„Nein, nie!“ '
      '„Dann weiß ich leider nicht, wer dafür zuständig ist. '
      'Ich leite Sie weiter.“\n\n'
      'Wieder Musik. '
      'Nach zehn Minuten ist die Leitung tot. '
      'Herr Haas schreibt jetzt eine E-Mail.',
  questions: [
    ReadingChoice(
      question: 'Was möchte Herr Haas wissen?',
      options: [
        'wie er im Ausland telefonieren kann',
        'warum er so viel bezahlen muss',
        'wann das Büro öffnet',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was macht Herr Haas am Ende?',
      options: [
        'Er ruft noch einmal an.',
        'Er bezahlt die Rechnung.',
        'Er schreibt eine E-Mail.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die Frau kann ihm sofort helfen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Herr Haas hat nicht im Ausland telefoniert.',
      answer: true,
    ),
  ],
);

const a2Reading51 = ReadingPassage(
  id: 'a2-reading-51',
  levelCode: 'A2',
  afterLessonId: 'a2-21-indirect-questions',
  title: 'Durchsagen am Bahnhof',
  titleTranslation: 'إعلانات في المحطة',
  text:
      '1. '
      'Achtung an Gleis 4! '
      'Der Zug nach Hannover fährt heute von Gleis 9 ab. '
      'Die Abfahrt ist um 14.12 Uhr.\n\n'
      '2. '
      'Ein kleiner Junge sucht seine Eltern. '
      'Er heißt Paul, ist vier Jahre alt und trägt eine gelbe Jacke. '
      'Bitte kommen Sie zur Information in der Halle.\n\n'
      '3. '
      'Wissen Sie nicht, welche Fahrkarte Sie brauchen? '
      'Unsere Kollegen beraten Sie gern. '
      'Sie finden uns neben dem Kiosk.\n\n'
      '4. '
      'Ein Hinweis: Am Wochenende fahren zwischen Hannover und Celle keine Züge. '
      'Es fahren Busse. '
      'Fragen Sie bitte nach, wo die Busse halten.',
  questions: [
    ReadingChoice(
      question: 'Wo fährt der Zug nach Hannover heute ab?',
      options: ['an Gleis 4', 'an Gleis 9', 'an Gleis 14'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was ist mit Paul?',
      options: [
        'Er sucht seine Eltern.',
        'Er hat seine Jacke verloren.',
        'Er ist im Zug.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Am Wochenende fahren Züge nach Celle.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Beratung gibt es neben dem Kiosk.',
      answer: true,
    ),
  ],
);

const a2Reading52 = ReadingPassage(
  id: 'a2-reading-52',
  levelCode: 'A2',
  afterLessonId: 'a2-22-reflexive-verbs',
  title: 'Ein Bad für fünf Personen',
  titleTranslation: 'حمّام لخمسة أشخاص',
  text:
      'Bei Familie Roth ist morgens viel los, denn es gibt nur ein Bad.\n\n'
      'Um sechs Uhr duscht sich der Vater. '
      'Er rasiert sich und singt dabei. '
      'Um halb sieben wäscht sich die Mutter und schminkt sich ein bisschen.\n\n'
      'Danach kommt Laura, 16. '
      'Sie braucht am längsten: Sie föhnt sich, kämmt sich und zieht sich dreimal um. '
      '„Beeil dich!“, rufen die Zwillinge Max und Moritz vor der Tür.\n\n'
      'Um zehn nach sieben dürfen sie endlich ins Bad. '
      'Sie putzen sich die Zähne. '
      'Fertig – in zwei Minuten!',
  questions: [
    ReadingChoice(
      question: 'Wer braucht im Bad am meisten Zeit?',
      options: ['der Vater', 'die Mutter', 'Laura'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was machen Max und Moritz im Bad?',
      options: [
        'Sie duschen sich.',
        'Sie putzen sich die Zähne.',
        'Sie ziehen sich um.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(statement: 'Der Vater singt beim Rasieren.', answer: true),
    ReadingTrueFalse(statement: 'Die Familie hat zwei Bäder.', answer: false),
  ],
);

const a2Reading53 = ReadingPassage(
  id: 'a2-reading-53',
  levelCode: 'A2',
  afterLessonId: 'a2-23-reflexive-prepositions',
  title: 'Zeit schenken',
  titleTranslation: 'إهداء الوقت',
  text:
      'Frau Lindner ist 81 und lebt allein. '
      'Jeden Donnerstag freut sie sich auf Besuch: Dann kommt Yusuf, 22, Student.\n\n'
      'Yusuf interessiert sich für Geschichte, und Frau Lindner erinnert sich gern an früher. '
      '„Wir unterhalten uns oft drei Stunden“, erzählt er. '
      'Manchmal gehen sie einkaufen, oder er kümmert sich um ihren Computer.\n\n'
      'Er macht das ehrenamtlich, also ohne Geld. '
      '„Aber ich bekomme viel dafür“, sagt Yusuf. '
      '„Meine Großeltern leben weit weg. '
      'Und Frau Lindner macht den besten Apfelkuchen der Stadt!“',
  questions: [
    ReadingChoice(
      question: 'Worauf freut sich Frau Lindner?',
      options: ['auf den Kuchen', 'auf Yusufs Besuch', 'auf ihren Computer'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wofür interessiert sich Yusuf?',
      options: ['für Geschichte', 'für Kuchen', 'für Computer'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Yusuf bekommt für seine Hilfe Geld.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Yusufs Großeltern wohnen nicht in der Nähe.',
      answer: true,
    ),
  ],
);

const a2Reading54 = ReadingPassage(
  id: 'a2-reading-54',
  levelCode: 'A2',
  afterLessonId: 'a2-24-health',
  title: 'Fragen Sie Doktor Wohl',
  titleTranslation: 'اسألوا الدكتور Wohl',
  text:
      'Lieber Doktor Wohl,\n\n'
      'ich arbeite im Büro und sitze den ganzen Tag. '
      'In einem Jahr habe ich acht Kilo zugenommen. '
      'Was soll ich tun? '
      'Eine Diät mag ich nicht. '
      'Bernd, 45\n\n'
      'Lieber Bernd,\n\n'
      'Sie brauchen keine Diät! '
      'Sie sollten sich mehr bewegen. '
      'Nehmen Sie die Treppe und gehen Sie mittags zwanzig Minuten spazieren. '
      'Abends sollten Sie weniger essen, am besten Gemüse und Vollkornbrot. '
      'Vermeiden Sie süße Getränke!\n\n'
      'Und noch ein Tipp: Schlafen Sie genug. '
      'Wer zu wenig schläft, hat mehr Hunger.',
  questions: [
    ReadingChoice(
      question: 'Was ist Bernds Problem?',
      options: [
        'Er schläft zu viel.',
        'Er hat zugenommen.',
        'Er isst kein Gemüse.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was sollte Bernd mittags machen?',
      options: ['schlafen', 'eine Diät', 'spazieren gehen'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Doktor Wohl findet eine Diät notwendig.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Bernd sollte keine süßen Getränke trinken.',
      answer: true,
    ),
  ],
);

const a2Reading55 = ReadingPassage(
  id: 'a2-reading-55',
  levelCode: 'A2',
  afterLessonId: 'a2-24-health',
  title: 'Besser schlafen',
  titleTranslation: 'نوم أفضل',
  text:
      'Schlafen Sie schlecht? '
      'Unsere sechs Ratschläge:\n\n'
      '1. '
      'Gehen Sie immer zur gleichen Zeit ins Bett, auch am Wochenende.\n\n'
      '2. '
      'Nach 15 Uhr sollten Sie keinen Kaffee mehr trinken.\n\n'
      '3. '
      'Essen Sie abends nichts Fettiges.\n\n'
      '4. '
      'Das Handy sollte nicht neben dem Bett liegen.\n\n'
      '5. '
      'Das Schlafzimmer sollte dunkel und kühl sein. '
      '18 Grad sind ideal.\n\n'
      '6. '
      'Bewegen Sie sich am Tag, aber nicht direkt vor dem Schlafen.\n\n'
      'Das hilft alles nicht? '
      'Wenn Sie länger als vier Wochen schlecht schlafen, sollten Sie mit Ihrem Arzt sprechen.',
  questions: [
    ReadingChoice(
      question: 'Bis wann kann man Kaffee trinken?',
      options: ['bis 15 Uhr', 'bis 18 Uhr', 'bis 20 Uhr'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie sollte das Schlafzimmer sein?',
      options: ['hell und warm', 'dunkel und kühl', 'dunkel und warm'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Am Wochenende sollte man später ins Bett gehen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Das Handy sollte nicht am Bett liegen.',
      answer: true,
    ),
  ],
);

const a2Reading56 = ReadingPassage(
  id: 'a2-reading-56',
  levelCode: 'A2',
  afterLessonId: 'a2-25-hospital',
  title: 'In der Notaufnahme',
  titleTranslation: 'في قسم الطوارئ',
  text:
      'Beim Fußballspielen ist Emil gefallen. '
      'Jetzt sitzt er mit seiner Mutter in der Notaufnahme. '
      'Sein Arm tut ihm sehr weh.\n\n'
      'Nach einer Stunde untersucht ihn die Ärztin. '
      '„Ich muss den Arm röntgen“, sagt sie. '
      'Auf dem Röntgenbild sieht man es genau: Der Arm ist gebrochen. '
      'Emil bekommt einen Gips. '
      '„Du darfst dir die Farbe wählen“, sagt der Pfleger. '
      'Emil nimmt Grün.\n\n'
      'Eine Operation braucht er zum Glück nicht. '
      'In sechs Wochen kommt der Gips wieder ab. '
      'Am nächsten Tag schreiben alle Freunde ihren Namen darauf.',
  questions: [
    ReadingChoice(
      question: 'Was ist mit Emils Arm?',
      options: ['Er blutet.', 'Er ist gebrochen.', 'Er ist wieder gesund.'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie lange muss Emil den Gips tragen?',
      options: ['einen Tag', 'eine Stunde', 'sechs Wochen'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Die Ärztin operiert Emil.', answer: false),
    ReadingTrueFalse(statement: 'Der Gips ist grün.', answer: true),
  ],
);

const a2Reading57 = ReadingPassage(
  id: 'a2-reading-57',
  levelCode: 'A2',
  afterLessonId: 'a2-26-job-search',
  title: 'Eine Stelle im Café',
  titleTranslation: 'وظيفة في المقهى',
  text:
      'Café Zimtstern sucht ab sofort eine freundliche Bedienung (Minijob, zehn Stunden pro Woche).\n\n'
      'Sie arbeiten gern mit anderen Menschen, sind flexibel und sprechen gut Deutsch? '
      'Dann würden wir Sie gern kennenlernen! '
      'Berufserfahrung ist keine Voraussetzung. '
      'Die Schicht am Samstag geht von 9 bis 14 Uhr. '
      'Wir zahlen 14 Euro pro Stunde, und das Trinkgeld gehört Ihnen.\n\n'
      'Bewerben Sie sich mit einem kurzen Anschreiben und einem Foto an: Frau Berger. '
      'Oder kommen Sie einfach vorbei. '
      'Am besten wäre es am Vormittag, da haben wir mehr Zeit.',
  questions: [
    ReadingChoice(
      question: 'Was muss man für die Stelle können?',
      options: ['gut Deutsch sprechen', 'Kuchen backen', 'Auto fahren'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wann soll man vorbeikommen?',
      options: ['am Vormittag', 'am Nachmittag', 'am Samstag um 14 Uhr'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Man braucht Berufserfahrung.', answer: false),
    ReadingTrueFalse(
      statement: 'Man darf das Trinkgeld behalten.',
      answer: true,
    ),
  ],
);

const a2Reading58 = ReadingPassage(
  id: 'a2-reading-58',
  levelCode: 'A2',
  afterLessonId: 'a2-27-workplace',
  title: 'Die Präsentation',
  titleTranslation: 'العرض',
  text:
      'Morgen muss Dilara vor dreißig Mitarbeitern ihr Projekt präsentieren. '
      'Sie hat Angst, etwas zu vergessen.\n\n'
      'Ihr Kollege Ralf gibt ihr Tipps: „Versuch, langsam zu sprechen. '
      'Es ist wichtig, die Leute anzusehen. '
      'Und vergiss nicht, Pausen zu machen!“\n\n'
      'Am nächsten Tag beginnt Dilara gut. '
      'Aber nach fünf Minuten funktioniert der Computer nicht mehr. '
      'Sie bleibt ruhig und erklärt alles ohne Bilder.\n\n'
      'Danach sagt die Chefin: „Das war ein großer Erfolg! '
      'Haben Sie Lust, nächste Woche mit mir zu den Kunden nach Wien zu fahren?“',
  questions: [
    ReadingChoice(
      question: 'Welchen Tipp gibt Ralf?',
      options: [
        'langsam sprechen',
        'viele Bilder zeigen',
        'keine Pausen machen',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was ist bei der Präsentation passiert?',
      options: [
        'Dilara hat alles vergessen.',
        'Der Computer ist ausgefallen.',
        'Die Leute sind gegangen.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Chefin ist mit Dilara zufrieden.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Dilara war schon in Wien.', answer: false),
  ],
);

const a2Reading59 = ReadingPassage(
  id: 'a2-reading-59',
  levelCode: 'A2',
  afterLessonId: 'a2-27-workplace',
  title: 'Neu im Team',
  titleTranslation: 'جديد في الفريق',
  text:
      'Liebe Kolleginnen und Kollegen,\n\n'
      'ab Montag haben wir einen neuen Mitarbeiter: Herrn Tomás Vega. '
      'Er ist verantwortlich für die Aufträge aus Spanien.\n\n'
      'Bitte helft ihm in den ersten Tagen, alles zu finden. '
      'Um zehn Uhr treffen wir uns in der Küche, um ihn zu begrüßen. '
      'Es gibt Kaffee und Brötchen.\n\n'
      'Noch eine Bitte: Einige von euch vergessen, abends das Licht auszumachen. '
      'Es ist eure Pflicht, daran zu denken!\n\n'
      'Die Mittagspause beginnt ab nächster Woche schon um 12 Uhr.\n\n'
      'Viele Grüße\n\n'
      'Sabine Moll',
  questions: [
    ReadingChoice(
      question: 'Was macht der neue Kollege?',
      options: [
        'Er macht das Licht aus.',
        'Er kümmert sich um Aufträge aus Spanien.',
        'Er kocht Kaffee.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wo treffen sich alle am Montag?',
      options: ['in der Küche', 'in der Kantine', 'bei Frau Moll'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Ab nächster Woche beginnt die Mittagspause um 12 Uhr.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Herr Vega arbeitet schon lange in der Firma.',
      answer: false,
    ),
  ],
);

const a2Reading60 = ReadingPassage(
  id: 'a2-reading-60',
  levelCode: 'A2',
  afterLessonId: 'a2-28-travel-planning',
  title: 'Drei Angebote',
  titleTranslation: 'ثلاثة عروض',
  text:
      'Reisebüro Weltblick – unsere Angebote im Mai\n\n'
      'A) Eine Woche Türkei: Hotel am Strand, Vollpension, Hin- und Rückflug, 549 Euro pro Person. '
      'Abflug nur am Samstag.\n\n'
      'B) Ostsee für Familien: Ferienwohnung für vier Personen, 80 Meter bis zum Meer. '
      'Sieben Nächte für 420 Euro. '
      'Kinder und Hunde sind willkommen. '
      'Die Anreise ist nicht inklusive.\n\n'
      'C) Wochenende in Prag: Fahrt mit dem Bus, zwei Nächte mit Frühstück und eine Stadtführung auf Deutsch, 179 Euro.\n\n'
      'Die Beratung ist kostenlos. '
      'Buchen Sie bis Ende April!',
  questions: [
    ReadingChoice(
      question:
          'Familie Kern will mit ihrem Hund verreisen. Welches Angebot passt?',
      options: ['A', 'B', 'C'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Herr Aziz hat nur drei Tage Zeit. Welches Angebot passt?',
      options: ['A', 'B', 'C'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'In Angebot A ist der Flug im Preis.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'In Prag ist die Stadtführung auf Tschechisch.',
      answer: false,
    ),
  ],
);

const a2Reading61 = ReadingPassage(
  id: 'a2-reading-61',
  levelCode: 'A2',
  afterLessonId: 'a2-29-travel-problems',
  title: 'Panne auf der Autobahn',
  titleTranslation: 'عطل على الطريق السريع',
  text:
      'Familie Celik war auf dem Weg in den Urlaub. '
      'Alle waren froh, obwohl es seit dem Morgen geregnet hat.\n\n'
      'Dann war da plötzlich ein lautes Geräusch: Ein Reifen war kaputt! '
      'Herr Celik hatte keinen Ersatz im Auto, deshalb musste er den Pannendienst anrufen. '
      'Die Familie hat zwei Stunden gewartet. '
      'Danach gab es noch eine Umleitung wegen einer Baustelle.\n\n'
      'Erst um Mitternacht sind sie im Hotel angekommen. '
      'Das Restaurant war schon geschlossen. '
      'Trotzdem hat der Kellner ihnen noch eine Suppe gebracht. '
      '„Das war die beste Suppe in meinem Leben!“, sagt der kleine Can.',
  questions: [
    ReadingChoice(
      question: 'Warum musste die Familie warten?',
      options: [
        'Ein Reifen war kaputt.',
        'Das Hotel war geschlossen.',
        'Es gab keinen Parkplatz.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wann ist die Familie im Hotel angekommen?',
      options: ['am Mittag', 'nach zwei Stunden', 'um zwölf Uhr nachts'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die Familie hat im Hotel nichts gegessen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Sonne hat am Morgen geschienen.',
      answer: false,
    ),
  ],
);

const a2Reading62 = ReadingPassage(
  id: 'a2-reading-62',
  levelCode: 'A2',
  afterLessonId: 'a2-29-travel-problems',
  title: 'Der Koffer ist nicht da',
  titleTranslation: 'الحقيبة لم تصل',
  text:
      'Sehr geehrte Damen und Herren,\n\n'
      'am 7. '
      'Juli bin ich mit dem Flug LX 412 von Tunis nach Zürich geflogen. '
      'Leider ist mein Koffer nicht angekommen. '
      'Am Flughafen hat man mir gesagt, dass er am nächsten Tag kommt. '
      'Jetzt sind schon fünf Tage vorbei, und ich habe trotzdem nichts gehört!\n\n'
      'Der Koffer ist blau und hat einen gelben Streifen. '
      'Im Koffer sind auch Geschenke für meine Enkel.\n\n'
      'Ich musste Kleidung für 120 Euro kaufen, deshalb möchte ich dieses Geld zurück. '
      'Die Quittung schicke ich mit.\n\n'
      'Mit freundlichen Grüßen\n\n'
      'Habib Mnasri',
  questions: [
    ReadingChoice(
      question: 'Warum schreibt Herr Mnasri?',
      options: [
        'Er möchte einen Flug buchen.',
        'Sein Koffer ist weg.',
        'Er hat ein Geschenk vergessen.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was möchte er?',
      options: ['einen neuen Koffer', '120 Euro', 'ein Ticket nach Tunis'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Der Koffer ist seit fünf Tagen weg.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Der Koffer ist ganz blau.', answer: false),
  ],
);

const a2Reading63 = ReadingPassage(
  id: 'a2-reading-63',
  levelCode: 'A2',
  afterLessonId: 'a2-30-flat-hunting',
  title: 'Wer passt zu uns?',
  titleTranslation: 'من يناسبنا؟',
  text:
      'Unsere Wohngemeinschaft sucht ab 1. '
      'Oktober eine nette Person, die gern kocht und nicht raucht!\n\n'
      'Das Zimmer, das frei wird, ist 16 Quadratmeter groß und hat einen Balkon. '
      'Die Wohnung liegt in einem Altbau im zweiten Stock. '
      'Die Warmmiete ist 390 Euro, die Kaution zwei Monatsmieten.\n\n'
      'Wir sind drei: Eva, die Medizin studiert, Paul, der als Koch arbeitet, und Emre, der fast immer Musik hört. '
      'Haustiere sind leider nicht möglich, weil Eva allergisch ist.\n\n'
      'Die Besichtigung ist am Samstag ab 15 Uhr. '
      'Bitte vorher anrufen!',
  questions: [
    ReadingChoice(
      question: 'Warum darf man keine Katze haben?',
      options: [
        'Der Vermieter verbietet es.',
        'Eva ist allergisch.',
        'Das Zimmer ist zu klein.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wer arbeitet als Koch?',
      options: ['Eva', 'Paul', 'Emre'],
      answer: 1,
    ),
    ReadingTrueFalse(statement: 'Das Zimmer hat einen Balkon.', answer: true),
    ReadingTrueFalse(
      statement: 'In der Wohnung darf man rauchen.',
      answer: false,
    ),
  ],
);

const a2Reading64 = ReadingPassage(
  id: 'a2-reading-64',
  levelCode: 'A2',
  afterLessonId: 'a2-31-house-rules',
  title: 'Die Hausordnung',
  titleTranslation: 'نظام البيت',
  text:
      'Liebe Mieterinnen und Mieter,\n\n'
      'bitte denken Sie an unsere Hausordnung:\n\n'
      'Mittagsruhe ist von 13 bis 15 Uhr, Nachtruhe ab 22 Uhr. '
      'In dieser Zeit darf man nicht bohren und keine laute Musik hören.\n\n'
      'Fahrräder gehören in den Keller und nicht ins Treppenhaus. '
      'Die Mülltonnen stehen im Hof. '
      'Bitte trennen Sie den Müll!\n\n'
      'Lassen Sie die Haustür nachts nicht offen.\n\n'
      'Wenn etwas kaputtgeht, rufen Sie den Hausmeister an: Herr Wolf, Montag bis Freitag von 8 bis 12 Uhr. '
      'Er lässt die Reparatur dann von einem Handwerker machen.',
  questions: [
    ReadingChoice(
      question: 'Wann darf man keine laute Musik hören?',
      options: ['um 10 Uhr', 'um 14 Uhr', 'um 18 Uhr'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wohin kommen die Fahrräder?',
      options: ['in den Hof', 'ins Treppenhaus', 'in den Keller'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die Mülltonnen sind im Keller.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Hausmeister ist am Samstag nicht da.',
      answer: true,
    ),
  ],
);

const a2Reading65 = ReadingPassage(
  id: 'a2-reading-65',
  levelCode: 'A2',
  afterLessonId: 'a2-31-house-rules',
  title: 'Der Wasserhahn tropft',
  titleTranslation: 'الحنفية تقطر',
  text:
      'Montag: Der Wasserhahn in der Küche tropft. '
      'Ich rufe den Hausmeister an. '
      'Er sagt: „Ich komme morgen.“\n\n'
      'Dienstag: Er kommt, sieht sich alles an und sagt: „Da müssen wir einen Klempner kommen lassen.“\n\n'
      'Mittwoch: Kein Klempner. '
      'Es tropft weiter. '
      'Ich kann nicht schlafen.\n\n'
      'Donnerstag: Mein Nachbar Ivo leiht mir sein Werkzeug. '
      'Wir sehen uns ein Video an und versuchen es selbst. '
      'Jetzt tropft es nicht mehr. '
      'Aber das Wasser läuft über den ganzen Boden!\n\n'
      'Freitag: Der Klempner ist da. '
      'Er lacht. '
      'Zehn Minuten später ist alles wieder in Ordnung.',
  questions: [
    ReadingChoice(
      question: 'Was macht der Hausmeister am Dienstag?',
      options: [
        'Er repariert den Wasserhahn.',
        'Er sieht sich das Problem an.',
        'Er bringt ein Video mit.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was ist am Donnerstag passiert?',
      options: [
        'Es ist noch schlimmer geworden.',
        'Alles war in Ordnung.',
        'Der Klempner ist gekommen.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Ivo leiht sein Werkzeug.', answer: true),
    ReadingTrueFalse(
      statement: 'Der Klempner braucht einen ganzen Tag.',
      answer: false,
    ),
  ],
);

const a2Reading66 = ReadingPassage(
  id: 'a2-reading-66',
  levelCode: 'A2',
  afterLessonId: 'a2-32-authorities',
  title: 'Nummer 87',
  titleTranslation: 'الرقم 87',
  text:
      'Bürgeramt, 9.40 Uhr. '
      'Herr Osman hat die Wartenummer 87. '
      'An der Wand steht: 61. '
      'Er braucht nur eine Bescheinigung für seinen neuen Wohnsitz.\n\n'
      'Neben ihm sitzt eine junge Frau. '
      'Sie möchte ihren Reisepass verlängern lassen, aber sie hat ihr Passfoto vergessen. '
      '„Könnten Sie kurz auf meinen Platz aufpassen?“, fragt sie. '
      'Unten im Haus gibt es einen Automaten für Fotos.\n\n'
      'Um 11.15 Uhr ist Herr Osman endlich dran. '
      'Die Sachbearbeiterin ist sehr nett. '
      '„Dürfte ich bitte Ihren Mietvertrag sehen?“ '
      'Oh nein! '
      'Der liegt zu Hause auf dem Tisch.',
  questions: [
    ReadingChoice(
      question: 'Was braucht Herr Osman?',
      options: ['einen Reisepass', 'eine Bescheinigung', 'ein Passfoto'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hat die junge Frau vergessen?',
      options: ['ihr Foto', 'ihre Nummer', 'ihren Mietvertrag'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Herr Osman muss länger als eine Stunde warten.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Herr Osman hat alle Papiere dabei.',
      answer: false,
    ),
  ],
);

const a2Reading67 = ReadingPassage(
  id: 'a2-reading-67',
  levelCode: 'A2',
  afterLessonId: 'a2-33-family-celebrations',
  title: 'Goldene Hochzeit',
  titleTranslation: 'اليوبيل الذهبي',
  text:
      'Seit fünfzig Jahren sind Gisela und Rolf verheiratet. '
      'Zum Jubiläum haben ihre Kinder ein großes Fest organisiert.\n\n'
      'Sechzig Verwandte und Freunde sind in den Saal gekommen. '
      'Es gab ein Buffet, und der Fotograf hat viele Bilder gemacht. '
      'Die Enkel haben den beiden eine Reise nach Italien geschenkt. '
      'Dort waren sie auch nach der Hochzeit.\n\n'
      'Dann hat Rolf eine kurze Rede gehalten: „Liebe Gisela, ich danke dir für fünfzig Jahre. '
      'Du hast mir jeden Morgen Kaffee gemacht. '
      'Ab morgen bringe ich dir den Kaffee ans Bett!“ '
      'Alle haben gelacht und mit ihnen angestoßen.',
  questions: [
    ReadingChoice(
      question: 'Was haben die Enkel geschenkt?',
      options: ['eine Reise', 'einen Fotoapparat', 'Kaffee'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was möchte Rolf ab morgen machen?',
      options: [
        'nach Italien fahren',
        'seiner Frau Kaffee bringen',
        'eine Rede halten',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Gisela und Rolf waren schon einmal in Italien.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Zum Fest sind nur die Kinder gekommen.',
      answer: false,
    ),
  ],
);

const a2Reading68 = ReadingPassage(
  id: 'a2-reading-68',
  levelCode: 'A2',
  afterLessonId: 'a2-34-customs',
  title: 'Das Fastenbrechen',
  titleTranslation: 'عيد الفطر',
  text:
      'Als ich ein Kind war, war das Fest nach dem Fasten für mich der schönste Tag im Jahr.\n\n'
      'Schon am Morgen haben wir neue Kleidung angezogen. '
      'Dann sind wir zu den Großeltern gegangen, und dort war die ganze Verwandtschaft. '
      'Meine Oma hat drei Tage lang Süßigkeiten gebacken! '
      'Jedes Mal, wenn wir an eine Tür geklopft haben, haben wir ein paar Münzen bekommen.\n\n'
      'Heute lebe ich in Köln. '
      'Ich lade zum Fest immer meine deutschen Nachbarn ein. '
      'Sie bringen Blumen mit, und ich backe nach dem Rezept von meiner Oma. '
      'Fast so gut wie sie!',
  questions: [
    ReadingChoice(
      question: 'Was haben die Kinder an den Türen bekommen?',
      options: ['Blumen', 'neue Kleidung', 'Geld'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Wen lädt die Person heute ein?',
      options: ['ihre Nachbarn', 'ihre Oma', 'niemanden'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Oma hat für das Fest viel gebacken.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Person lebt heute bei den Großeltern.',
      answer: false,
    ),
  ],
);

const a2Reading69 = ReadingPassage(
  id: 'a2-reading-69',
  levelCode: 'A2',
  afterLessonId: 'a2-34-customs',
  title: 'Laternen im November',
  titleTranslation: 'فوانيس في نوفمبر',
  text:
      'Im November sieht man in vielen deutschen Städten abends Kinder mit bunten Laternen. '
      'Das ist ein alter Brauch zum Martinstag.\n\n'
      'Die Kinder basteln die Laternen im Kindergarten oder in der Schule. '
      'Wenn es dunkel wird, gehen alle zusammen durch die Straßen und singen. '
      'Oft reitet vorne ein Mann auf einem Pferd. '
      'Danach gibt es ein Feuer, warme Getränke und süße Brötchen.\n\n'
      '„Als meine Tochter drei war, hatte sie Angst vor dem Pferd“, erzählt Samira aus Ulm. '
      '„Heute ist sie acht und möchte selbst reiten!“',
  questions: [
    ReadingChoice(
      question: 'Wo machen die Kinder die Laternen?',
      options: [
        'auf der Straße',
        'im Kindergarten oder in der Schule',
        'im Geschäft',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wovor hatte Samiras Tochter Angst?',
      options: ['vor dem Pferd', 'vor dem Feuer', 'vor der Dunkelheit'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement:
          'Die Kinder gehen am Morgen mit den Laternen durch die Straßen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Samiras Tochter ist jetzt acht Jahre alt.',
      answer: true,
    ),
  ],
);

const a2Reading70 = ReadingPassage(
  id: 'a2-reading-70',
  levelCode: 'A2',
  afterLessonId: 'a2-35-future',
  title: 'In zehn Jahren',
  titleTranslation: 'بعد عشر سنوات',
  text:
      'Unsere Klasse hat aufgeschrieben: Was werden wir in zehn Jahren machen?\n\n'
      'Ali: Ich werde ein eigenes Restaurant haben. '
      'Meine Mutter wird das Essen kochen, und ich werde das Geld zählen!\n\n'
      'Sofia: Ich werde wahrscheinlich im Ausland leben, vielleicht in Kanada. '
      'Ich träume von einem Haus am See.\n\n'
      'Minh: Hoffentlich werde ich nicht mehr so früh aufstehen müssen. '
      'Ich habe vor, selbstständig zu arbeiten.\n\n'
      'Unsere Lehrerin, Frau Pohl: In zehn Jahren werde ich in Rente sein. '
      'Dann werde ich euch alle besuchen – zuerst Ali, denn ich esse gern!',
  questions: [
    ReadingChoice(
      question: 'Wovon träumt Sofia?',
      options: [
        'von einem Restaurant',
        'von einem Haus am See',
        'von der Rente',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wen will Frau Pohl zuerst besuchen?',
      options: ['Ali', 'Sofia', 'Minh'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Minh steht gern früh auf.', answer: false),
    ReadingTrueFalse(
      statement: 'Frau Pohl wird in zehn Jahren nicht mehr arbeiten.',
      answer: true,
    ),
  ],
);
