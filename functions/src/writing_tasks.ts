// يتولّد: flutter test tool/writing_tasks_test.dart. ما تبدّلوش باليد.

export interface WritingTask {
  level: "A1" | "A2" | "B1" | "B2" | "C1";
  part: number;
  minWords: number;
  maxWords: number;
  requiredWords: number;
  task: string;
}

export const writingTasks: Record<string, WritingTask> = {
  "schreiben-a1-2-01": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie sind krank und können heute nicht zum Deutschkurs kommen. Schreiben Sie an Ihre Lehrerin, Frau Berger.\n- Warum schreiben Sie?\n- Wann kommen Sie wieder?\n- Fragen Sie: Hausaufgaben?",
  },
  "schreiben-a1-2-02": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie haben eine neue Arbeit und möchten mit Ihrem Freund Paul feiern. Schreiben Sie ihm eine E-Mail.\n- Warum feiern Sie?\n- Wann und wo?\n- Was soll Paul mitbringen?",
  },
  "schreiben-a1-2-03": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten schwimmen lernen. Im Internet finden Sie das Sportzentrum „Blauwasser“. Schreiben Sie eine E-Mail.\n- Warum schreiben Sie?\n- Fragen Sie: Wann ist der Kurs?\n- Fragen Sie: Preis?",
  },
  "schreiben-a1-2-04": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie sind krank und können heute nicht arbeiten. Schreiben Sie an Ihre Chefin, Frau Reuter.\n- Warum schreiben Sie?\n- Wie lange bleiben Sie zu Hause?\n- Wann rufen Sie an?",
  },
  "schreiben-a1-2-05": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie treffen heute Ihre Freundin Jana, aber Sie müssen länger arbeiten. Schreiben Sie Jana.\n- Warum schreiben Sie?\n- Neue Uhrzeit?\n- Wo treffen Sie sich?",
  },
  "schreiben-a1-2-06": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten im August nach Dresden fahren. Schreiben Sie an die Touristeninformation.\n- Warum schreiben Sie?\n- Bitten Sie um Informationen über die Stadt.\n- Bitten Sie um Hoteladressen.",
  },
  "schreiben-a1-2-07": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihr Freund Felix heiratet und lädt Sie ein. Sie können nicht kommen. Schreiben Sie ihm.\n- Danken Sie für die Einladung.\n- Warum kommen Sie nicht?\n- Was wünschen Sie Felix?",
  },
  "schreiben-a1-2-08": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "In Ihrer Wohnung ist es kalt, die Heizung funktioniert nicht. Schreiben Sie an Ihren Vermieter, Herrn Lorenz.\n- Warum schreiben Sie?\n- Seit wann?\n- Wann sind Sie zu Hause?",
  },
  "schreiben-a1-2-09": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie werden dreißig und möchten feiern. Schreiben Sie an Ihre Freunde Eva und Tim.\n- Warum schreiben Sie?\n- Wann und wo?\n- Was gibt es zu essen?",
  },
  "schreiben-a1-2-10": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihre Kollegin Laura hat ein Baby bekommen. Schreiben Sie ihr.\n- Gratulieren Sie.\n- Fragen Sie: Name?\n- Wann können Sie Laura besuchen?",
  },
  "schreiben-a1-2-11": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie machen Urlaub in Spanien. Schreiben Sie Ihrer Nachbarin, Frau Kruse, eine Postkarte.\n- Wie ist das Wetter?\n- Was machen Sie jeden Tag?\n- Wann kommen Sie zurück?",
  },
  "schreiben-a1-2-12": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten in der Stadtbibliothek Bücher ausleihen. Schreiben Sie eine E-Mail.\n- Warum schreiben Sie?\n- Fragen Sie: Öffnungszeiten?\n- Fragen Sie: Was brauchen Sie für den Ausweis?",
  },
  "schreiben-a1-2-13": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie haben am Dienstag einen Termin beim Zahnarzt, aber Sie können nicht. Schreiben Sie an die Praxis.\n- Warum schreiben Sie?\n- Nennen Sie den Grund.\n- Bitten Sie um einen neuen Termin.",
  },
  "schreiben-a1-2-14": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie fahren zwei Wochen weg. Ihr Nachbar Herr Yilmaz soll Ihre Blumen gießen. Schreiben Sie ihm.\n- Warum schreiben Sie?\n- Wie oft gießen?\n- Wo ist der Schlüssel?",
  },
  "schreiben-a1-2-15": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie lesen im Internet: „Verkaufe Damenrad, fast neu. Peter Sauer“. Schreiben Sie an Herrn Sauer.\n- Warum schreiben Sie?\n- Fragen Sie: Preis?\n- Wann können Sie das Rad sehen?",
  },
  "schreiben-a1-2-16": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie suchen eine Wohnung und finden eine Anzeige: zwei Zimmer, Lindenstraße, Frau Hoffmann. Schreiben Sie ihr.\n- Wer sind Sie?\n- Fragen Sie: Miete?\n- Wann können Sie die Wohnung sehen?",
  },
  "schreiben-a1-2-17": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie müssen am Freitagabend arbeiten und suchen jemanden für Ihre Tochter Lina. Schreiben Sie Ihrer Nachbarin Anne.\n- Warum schreiben Sie?\n- Von wann bis wann?\n- Was braucht Lina?",
  },
  "schreiben-a1-2-18": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten die Prüfung A1 machen. Schreiben Sie an die Sprachschule „Lingua Plus“.\n- Warum schreiben Sie?\n- Fragen Sie: Wann ist die Prüfung?\n- Fragen Sie: Preis?",
  },
  "schreiben-a1-2-19": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten einen Computerkurs an der Volkshochschule machen. Schreiben Sie eine E-Mail.\n- Warum schreiben Sie?\n- Wann haben Sie Zeit?\n- Fragen Sie: Anmeldung?",
  },
  "schreiben-a1-2-20": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie haben gestern Ihre Tasche im Zug vergessen. Schreiben Sie an das Fundbüro.\n- Wann und wo?\n- Wie sieht die Tasche aus?\n- Was ist in der Tasche?",
  },
  "schreiben-a1-2-21": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie haben im Internet eine Hose bestellt, aber sie ist zu klein. Schreiben Sie an das Geschäft „Modehaus Blum“.\n- Warum schreiben Sie?\n- Was möchten Sie?\n- Fragen Sie: Wohin schicken?",
  },
  "schreiben-a1-2-22": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten Sport machen. Schreiben Sie an das Fitnessstudio „Aktiv“.\n- Warum schreiben Sie?\n- Fragen Sie: Kurse am Abend?\n- Fragen Sie: Preis?",
  },
  "schreiben-a1-2-23": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Das Wetter wird schön und Sie möchten ein Picknick machen. Schreiben Sie an Ihre Freundin Klara.\n- Warum schreiben Sie?\n- Wann und wo?\n- Was bringt Klara mit?",
  },
  "schreiben-a1-2-24": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihr Freund Tom kommt am Wochenende zu Ihnen nach Köln. Schreiben Sie ihm.\n- Fragen Sie: Wann kommt er an?\n- Wo treffen Sie ihn?\n- Was machen Sie zusammen?",
  },
  "schreiben-a1-2-25": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihre Tante Ingrid hat Ihnen zum Geburtstag ein Paket geschickt. Schreiben Sie ihr.\n- Danken Sie für das Geschenk.\n- Wie war Ihr Geburtstag?\n- Laden Sie Ingrid ein.",
  },
  "schreiben-a1-2-26": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihre Tochter Mia ist krank und kann nicht in den Kindergarten gehen. Schreiben Sie an die Erzieherin, Frau Lang.\n- Warum schreiben Sie?\n- Was hat Mia?\n- Wann kommt sie wieder?",
  },
  "schreiben-a1-2-27": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie arbeiten am Samstag, aber Ihre Schwester heiratet. Schreiben Sie an Ihren Kollegen Marco.\n- Warum schreiben Sie?\n- Was soll Marco machen?\n- Wann arbeiten Sie für ihn?",
  },
  "schreiben-a1-2-28": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten im September Urlaub machen. Schreiben Sie an Ihren Chef, Herrn Baumann.\n- Warum schreiben Sie?\n- Von wann bis wann?\n- Wer macht Ihre Arbeit?",
  },
  "schreiben-a1-2-29": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihre Familie möchte im Restaurant „Zur Mühle“ essen. Schreiben Sie an das Restaurant.\n- Warum schreiben Sie?\n- Tag, Uhrzeit, Personen?\n- Fragen Sie: Essen ohne Fleisch?",
  },
  "schreiben-a1-2-30": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten am Mittwoch ins Kino gehen. Schreiben Sie an Ihren Freund Lukas.\n- Welcher Film?\n- Wann und wo?\n- Wer kauft die Karten?",
  },
  "schreiben-a1-2-31": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie bekommen eine neue Wohnung und brauchen Hilfe. Schreiben Sie an Ihre Freunde.\n- Warum schreiben Sie?\n- Wann beginnt die Arbeit?\n- Was gibt es danach?",
  },
  "schreiben-a1-2-32": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie wohnen jetzt in Bonn. Schreiben Sie an Ihre alte Nachbarin, Frau Engel.\n- Wie ist die Wohnung?\n- Wie ist die Adresse?\n- Laden Sie Frau Engel ein.",
  },
  "schreiben-a1-2-33": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Die Klasse von Ihrem Sohn macht einen Ausflug. Sie haben Fragen. Schreiben Sie an den Lehrer, Herrn Wendler.\n- Warum schreiben Sie?\n- Fragen Sie: Wann zurück?\n- Fragen Sie: Was mitbringen?",
  },
  "schreiben-a1-2-34": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihr Sohn möchte Fußball spielen. Schreiben Sie an den Sportverein „SV Grünfeld“.\n- Warum schreiben Sie?\n- Wie alt ist Ihr Sohn?\n- Fragen Sie: Training?",
  },
  "schreiben-a1-2-35": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie lesen: „Gitarrenlehrer für Anfänger – Simon Feld“. Schreiben Sie an Herrn Feld.\n- Warum schreiben Sie?\n- Fragen Sie: Preis?\n- Fragen Sie: Wo ist der Unterricht?",
  },
  "schreiben-a1-2-36": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihr Internet zu Hause funktioniert nicht. Schreiben Sie an die Firma „Netz24“.\n- Warum schreiben Sie?\n- Seit wann?\n- Wie kann man Sie erreichen?",
  },
  "schreiben-a1-2-37": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie fahren am Wochenende weg. Ihre Freundin Vera soll Ihre Katze füttern. Schreiben Sie ihr.\n- Warum schreiben Sie?\n- Was isst die Katze?\n- Wann sind Sie zurück?",
  },
  "schreiben-a1-2-38": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie lesen in der Zeitung: „Ich lerne Arabisch und suche einen Partner. Nina“. Schreiben Sie an Nina.\n- Wer sind Sie?\n- Was möchten Sie zusammen machen?\n- Wann haben Sie Zeit?",
  },
  "schreiben-a1-2-39": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Es ist Dezember. Schreiben Sie Ihren Freunden in Zürich eine Karte zum neuen Jahr.\n- Was wünschen Sie?\n- Wie war Ihr Jahr?\n- Wann sehen Sie sich?",
  },
  "schreiben-a1-2-40": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie sind mit drei Freunden in Hamburg und möchten eine Stadtrundfahrt machen. Schreiben Sie an „Hafen-Tours“.\n- Warum schreiben Sie?\n- Wie viele Personen?\n- Fragen Sie: Sprache?",
  },
  "schreiben-a1-2-41": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten mit Ihrer Schwester in Freiburg übernachten. Schreiben Sie an die Jugendherberge.\n- Wann kommen Sie?\n- Was für ein Zimmer brauchen Sie?\n- Fragen Sie: Frühstück?",
  },
  "schreiben-a1-2-42": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten den Führerschein machen. Schreiben Sie an die Fahrschule „Grün“.\n- Warum schreiben Sie?\n- Fragen Sie: Welche Papiere?\n- Fragen Sie: Preis?",
  },
  "schreiben-a1-2-43": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihr Hund Bello ist krank. Schreiben Sie an die Tierärztin, Frau Doktor Ritter.\n- Warum schreiben Sie?\n- Seit wann?\n- Bitten Sie um einen Termin.",
  },
  "schreiben-a1-2-44": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Die Schule lädt zum Elternabend ein. Schreiben Sie an die Lehrerin, Frau Kaiser.\n- Kommen Sie?\n- Sie sprechen nicht so gut Deutsch. Was brauchen Sie?\n- Fragen Sie: Wie lange?",
  },
  "schreiben-a1-2-45": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Gestern waren Sie auf der Party von Ihrer Freundin Rosa. Schreiben Sie ihr.\n- Danken Sie Rosa.\n- Was war besonders gut?\n- Was haben Sie vergessen?",
  },
  "schreiben-a1-2-46": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten eine Lampe aufhängen und haben keine Leiter. Schreiben Sie an Ihren Nachbarn, Herrn Sommer.\n- Warum schreiben Sie?\n- Wann brauchen Sie die Leiter?\n- Wann bringen Sie sie zurück?",
  },
  "schreiben-a1-2-47": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie lesen: „Supermarkt Frisch sucht Verkäufer, 20 Stunden pro Woche“. Schreiben Sie an den Supermarkt.\n- Wer sind Sie?\n- Wann können Sie arbeiten?\n- Fragen Sie: Wann beginnen?",
  },
  "schreiben-a1-2-48": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie fliegen am Mittwoch sehr früh und brauchen ein Taxi. Schreiben Sie an „Taxi Krause“.\n- Wann und wohin?\n- Wie viele Personen und Koffer?\n- Fragen Sie: Preis?",
  },
  "schreiben-a1-2-49": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie möchten im Sommer ein Praktikum im „Hotel Seeblick“ machen. Schreiben Sie an Herrn Fischer.\n- Warum schreiben Sie?\n- Wann haben Sie Zeit?\n- Welche Sprachen sprechen Sie?",
  },
  "schreiben-a1-2-50": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihre Freundin Sara wird 25. Sie planen eine Überraschung. Schreiben Sie an Saras Bruder Jakob.\n- Was planen Sie?\n- Wann und wo?\n- Was soll Jakob machen?",
  },
  "schreiben-a1-2-51": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihre Kollegin Ute wohnt in Ihrer Straße und fährt mit dem Auto zur Arbeit. Schreiben Sie ihr.\n- Warum schreiben Sie?\n- Wann beginnen Sie?\n- Was bezahlen Sie?",
  },
  "schreiben-a1-2-52": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Der Deutschkurs ist zu Ende. Sie möchten mit allen essen gehen. Schreiben Sie an die Gruppe.\n- Warum schreiben Sie?\n- Wann und wo?\n- Bis wann antworten?",
  },
  "schreiben-a1-2-53": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Sie haben noch ein Buch von Ihrem Freund Anton. Schreiben Sie ihm.\n- Warum schreiben Sie?\n- Wie war das Buch?\n- Wann geben Sie es zurück?",
  },
  "schreiben-a1-2-54": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihre Freundin Emilia hat einen Kuchen gebacken und Sie möchten das Rezept haben. Schreiben Sie ihr.\n- Warum schreiben Sie?\n- Für wen backen Sie?\n- Fragen Sie: Was kaufen?",
  },
  "schreiben-a1-2-55": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihr Nachbar Moritz hört nachts laut Musik und Sie können nicht schlafen. Schreiben Sie ihm.\n- Warum schreiben Sie?\n- Wann stehen Sie auf?\n- Was soll Moritz machen?",
  },
  "schreiben-a1-2-56": {
    level: "A1", part: 2, minWords: 30, maxWords: 30, requiredWords: 15,
    task: "Ihr Freund Jonas ist im Krankenhaus. Schreiben Sie ihm.\n- Fragen Sie: Wie geht es ihm?\n- Wann besuchen Sie ihn?\n- Was bringen Sie mit?",
  },
  "schreiben-a2-1-01": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie treffen sich heute mit Ihrer Freundin Mara im Café, aber Ihr Bus kommt nicht. Schreiben Sie Mara eine SMS.\n- Entschuldigen Sie sich und sagen Sie, warum Sie später kommen.\n- Schreiben Sie, wann Sie da sind.\n- Machen Sie einen Vorschlag für die Wartezeit.",
  },
  "schreiben-a2-1-02": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Ihr Fahrrad ist kaputt, aber Sie möchten am Wochenende einen Ausflug machen. Schreiben Sie Ihrem Freund Emil eine SMS.\n- Erzählen Sie, was Sie am Wochenende machen.\n- Bitten Sie Emil um sein Fahrrad.\n- Schreiben Sie, wann Sie es zurückbringen.",
  },
  "schreiben-a2-1-03": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie haben zwei Karten für ein Konzert gewonnen. Schreiben Sie Ihrer Freundin Greta eine SMS.\n- Erzählen Sie von den Karten.\n- Laden Sie Greta ein.\n- Schlagen Sie vor, wo und wann Sie sich treffen.",
  },
  "schreiben-a2-2-01": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie haben am Montag eine Prüfung in der Sprachschule. Sie müssen an diesem Tag aber arbeiten. Schreiben Sie eine E-Mail an Frau Keller von der Sprachschule.\n- Erklären Sie Ihr Problem.\n- Fragen Sie nach einem neuen Termin.\n- Schreiben Sie, wann Sie Zeit haben.",
  },
  "schreiben-a2-2-02": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "In Ihrer Wohnung funktioniert die Heizung nicht. Schreiben Sie eine E-Mail an Ihren Vermieter, Herrn Brandt.\n- Erklären Sie das Problem.\n- Bitten Sie um Hilfe.\n- Schreiben Sie, wann Sie zu Hause sind.",
  },
  "schreiben-a2-2-03": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Ihre Chefin, Frau Doktor Lindner, hat Sie zum Sommerfest der Firma eingeladen. Schreiben Sie ihr eine E-Mail.\n- Bedanken Sie sich und sagen Sie, dass Sie kommen.\n- Fragen Sie, ob Sie jemanden mitbringen können.\n- Fragen Sie nach dem Weg.",
  },
  "schreiben-b1-1-01": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben vor einer Woche eine neue Arbeit angefangen. Ihre Freundin Johanna möchte wissen, wie es Ihnen dort geht. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Wie war Ihr erster Tag?\n- Begründen Sie: Was gefällt Ihnen besonders gut und warum?\n- Machen Sie einen Vorschlag für ein Treffen.",
  },
  "schreiben-b1-1-02": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie waren am Wochenende mit einer Gruppe in den Bergen. Ihr Freund Lukas konnte nicht mitkommen, weil er arbeiten musste. Schreiben Sie ihm eine E-Mail.\n- Beschreiben Sie: Was haben Sie gemacht?\n- Begründen Sie: Was war für Sie der schönste Moment und warum?\n- Schlagen Sie einen gemeinsamen Ausflug vor.",
  },
  "schreiben-b1-1-03": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie besuchen seit zwei Monaten einen Kochkurs. Ihre Freundin Helena sucht auch ein neues Hobby. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Was machen Sie im Kurs?\n- Begründen Sie: Warum haben Sie dieses Hobby gewählt?\n- Laden Sie Helena zu einer Kursstunde ein.",
  },
  "schreiben-b1-2-01": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben im Radio eine Diskussion zum Thema „Handyverbot in der Schule“ gehört. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.\nPatrick, 9:14 Uhr: Ich finde ein Verbot richtig. Die Kinder schauen in jeder Pause nur auf das Display und sprechen nicht mehr miteinander.\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Nennen Sie Gründe und ein Beispiel.",
  },
  "schreiben-b1-2-02": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "In Ihrer Stadt diskutiert man über kostenlose Busse und Bahnen. In einem Forum lesen Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.\nRenate, 18:40 Uhr: Kostenlose Busse? Das klingt schön, aber am Ende bezahlen wir alle dafür. Ich fahre lieber mit dem Auto.\n- Schreiben Sie, was Sie über die Idee denken.\n- Nennen Sie einen Vorteil und einen Nachteil.",
  },
  "schreiben-b1-2-03": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben einen Artikel über die Arbeit zu Hause gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.\nOliver, 12:05 Uhr: Für mich gibt es nichts Besseres als die Arbeit zu Hause. Ich verstehe nicht, warum noch jemand ins Büro fährt!\n- Schreiben Sie, ob Sie Olivers Meinung teilen.\n- Begründen Sie Ihre Meinung und erzählen Sie von eigenen Erfahrungen.",
  },
  "schreiben-b1-3-01": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Die Lehrerin Ihrer Tochter, Frau Hoffmann, hat Sie am Dienstag zu einem Gespräch eingeladen. Sie können nicht kommen. Schreiben Sie Frau Hoffmann eine E-Mail.\n- Entschuldigen Sie sich höflich.\n- Erklären Sie, warum Sie nicht kommen können.\n- Bitten Sie um einen anderen Termin.",
  },
  "schreiben-b1-3-02": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Ihre Schwester möchte Sie für drei Wochen besuchen. Dafür brauchen Sie die Erlaubnis Ihrer Vermieterin, Frau Krüger. Schreiben Sie ihr eine E-Mail.\n- Erklären Sie die Situation.\n- Bitten Sie höflich um Erlaubnis.\n- Bitten Sie um eine schnelle Antwort.",
  },
  "schreiben-b1-3-03": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Ihr Trainer im Sportverein, Herr Schulte, sucht Helfer für ein Turnier am Samstag. Sie möchten helfen, haben aber nur am Vormittag Zeit. Schreiben Sie ihm eine E-Mail.\n- Schreiben Sie, dass Sie gern helfen.\n- Erklären Sie, warum Sie nur am Vormittag können.\n- Fragen Sie nach Ihrer Aufgabe.",
  },
  "schreiben-b2-1-01": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zur Vier-Tage-Woche.\n- Äußern Sie Ihre Meinung zur Vier-Tage-Woche.\n- Nennen Sie Gründe, warum viele Beschäftigte sie sich wünschen.\n- Nennen Sie Berufe, in denen sie schwierig ist.\n- Schlagen Sie eine andere Lösung vor.",
  },
  "schreiben-b2-1-02": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Einkaufen im Internet.\n- Äußern Sie Ihre Meinung zum Einkaufen im Internet.\n- Nennen Sie Gründe, warum so viele Menschen online einkaufen.\n- Nennen Sie Folgen für die Geschäfte in der Stadt.\n- Schlagen Sie vor, wie man die Geschäfte unterstützen kann.",
  },
  "schreiben-b2-1-03": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Freiwillige Arbeit nach der Schule“.\n- Äußern Sie Ihre Meinung zu einem freiwilligen Jahr nach der Schule.\n- Nennen Sie Gründe, warum sich junge Menschen dafür entscheiden.\n- Nennen Sie mögliche Schwierigkeiten.\n- Schlagen Sie vor, wie man mehr junge Menschen gewinnen kann.",
  },
  "schreiben-b2-2-01": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten in einem Reisebüro. Ihre Vorgesetzte, Frau Albrecht, hat Sie für nächste Woche zu einer Fortbildung angemeldet. Sie können aber nicht teilnehmen. Schreiben Sie ihr eine Nachricht.\n- Bitten Sie um Verständnis für Ihre Absage.\n- Beschreiben Sie, warum Sie nicht teilnehmen können.\n- Zeigen Sie, dass Ihnen die Fortbildung wichtig ist.\n- Machen Sie einen Vorschlag für einen späteren Zeitpunkt.",
  },
  "schreiben-b2-2-02": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten in einem Supermarkt und haben im letzten Monat fast nur spät gearbeitet. Schreiben Sie eine Nachricht an Ihren Filialleiter, Herrn Dietrich.\n- Erklären Sie den Grund Ihrer Nachricht.\n- Beschreiben Sie die Folgen für Ihren Alltag.\n- Zeigen Sie Verständnis für die Situation im Markt.\n- Machen Sie einen Vorschlag für den nächsten Plan.",
  },
  "schreiben-b2-2-03": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie sind Praktikantin oder Praktikant in einem Architekturbüro und sollen am Freitag eine Präsentation halten. Sie sind noch nicht fertig. Schreiben Sie eine Nachricht an Ihre Betreuerin, Frau Doktor Seidel.\n- Informieren Sie sie über das Problem.\n- Beschreiben Sie, was Sie schon gemacht haben.\n- Bitten Sie um konkrete Hilfe.\n- Schlagen Sie einen neuen Termin vor.",
  },
  "schreiben-c1-1-01": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für das Internetforum „Bildung heute“ verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Lernende künstliche Intelligenz für ihre Aufgaben nutzen dürfen?\n- Erklären Sie, wofür Lernende künstliche Intelligenz heute nutzen.\n- Argumentieren Sie anhand eines Beispiels für den Einsatz.\n- Nennen Sie Risiken.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-02": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für das Internetforum „Leben & Wohnen“ verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Ist das Leben auf dem Land heute wieder attraktiver?\n- Erklären Sie, warum Menschen aufs Land ziehen.\n- Beschreiben Sie anhand eines Beispiels die Vorteile.\n- Nennen Sie Gründe, die dagegen sprechen.\n- Erläutern Sie, was Politik und Gemeinden tun könnten.",
  },
  "schreiben-c1-1-03": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für das Internetforum „Medien im Gespräch“ verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Kann man sich allein über soziale Medien gut informieren?\n- Erklären Sie, weshalb viele Menschen Nachrichten nur noch dort lesen.\n- Beschreiben Sie anhand eines Beispiels einen Vorteil.\n- Nennen Sie Gefahren.\n- Erläutern Sie, wie man lernen kann, Quellen zu prüfen.",
  },
  "schreiben-c1-2-01": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie haben für viel Geld an einem Wochenendseminar teilgenommen, das nicht der Beschreibung entsprach. Schreiben Sie eine Beschwerde an den Leiter des Instituts, Herrn Wegener.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Beschreiben Sie, was nicht der Ankündigung entsprach.\n- Erklären Sie, welche Folgen das für Sie hatte.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-c1-2-02": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "In Ihrem Wohnhaus stehen im Treppenhaus immer mehr Fahrräder und Kinderwagen. Schreiben Sie an die Leiterin der Hausverwaltung, Frau Mertens.\n- Nennen Sie höflich den Anlass Ihres Schreibens.\n- Beschreiben Sie, welche Gefahren entstehen.\n- Zeigen Sie Verständnis für die Nachbarn.\n- Machen Sie einen konkreten Vorschlag.",
  },
  "schreiben-c1-2-03": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie leiten ein Projekt für einen wichtigen Kunden. Der vereinbarte Termin kann nicht eingehalten werden. Schreiben Sie an die Ansprechpartnerin des Kunden, Frau Doktor Brehm.\n- Informieren Sie sie über die Verzögerung und entschuldigen Sie sich.\n- Erklären Sie die Ursachen.\n- Beschreiben Sie, was Sie bereits unternommen haben.\n- Schlagen Sie einen neuen Zeitplan vor.",
  },
};
