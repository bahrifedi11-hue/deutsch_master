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
  "schreiben-a2-1-04": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie haben Ihren Schlüssel bei Ihrer Freundin Lea vergessen. Schreiben Sie ihr eine SMS.\n- Sagen Sie, was passiert ist.\n- Beschreiben Sie den Schlüssel.\n- Schlagen Sie ein Treffen vor.",
  },
  "schreiben-a2-1-05": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie ziehen am Samstag um. Schreiben Sie Ihrem Freund Jonas eine SMS.\n- Erzählen Sie von Ihrem Umzug.\n- Bitten Sie um Hilfe.\n- Laden Sie ihn danach zum Essen ein.",
  },
  "schreiben-a2-1-06": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Ihre Freundin Vera möchte am Freitag ins Kino gehen, aber Sie kennen den Film schon. Antworten Sie ihr.\n- Bedanken Sie sich für die Idee.\n- Sagen Sie, warum Sie den Film nicht sehen möchten.\n- Machen Sie einen anderen Vorschlag.",
  },
  "schreiben-a2-1-07": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie fahren übers Wochenende weg. Schreiben Sie Ihrer Nachbarin Karin eine SMS.\n- Sagen Sie, wohin Sie fahren.\n- Bitten Sie Karin um etwas.\n- Erklären Sie, wo der Schlüssel ist.",
  },
  "schreiben-a2-1-08": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Ihr Freund Mehmet hat die Prüfung bestanden. Schreiben Sie ihm eine SMS.\n- Gratulieren Sie ihm.\n- Fragen Sie nach der Prüfung.\n- Schlagen Sie eine kleine Feier vor.",
  },
  "schreiben-a2-1-09": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie wollten heute mit Ihrem Kollegen Ralf Sport machen, aber Sie sind krank. Schreiben Sie ihm.\n- Sagen Sie ab.\n- Erklären Sie, was Sie haben.\n- Schlagen Sie einen neuen Tag vor.",
  },
  "schreiben-a2-1-10": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Ihre Freundin Greta hat Ihnen ein Buch geliehen. Schreiben Sie ihr eine SMS.\n- Bedanken Sie sich.\n- Sagen Sie, wie Sie das Buch gefunden haben.\n- Schreiben Sie, wann Sie es zurückgeben.",
  },
  "schreiben-a2-1-11": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie haben ein neues Handy und eine neue Nummer. Schreiben Sie Ihrer Tante Ruth.\n- Sagen Sie, warum Sie schreiben.\n- Erklären Sie, was mit dem alten Handy war.\n- Bitten Sie um einen Anruf.",
  },
  "schreiben-a2-1-12": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie sind auf dem Weg zum Deutschkurs. Der Bus fährt heute nicht. Schreiben Sie Ihrer Lehrerin Anja.\n- Sagen Sie, wo Sie sind.\n- Erklären Sie das Problem.\n- Schreiben Sie, wann Sie kommen.",
  },
  "schreiben-a2-1-13": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie haben im Internet gelesen, dass Herr Ulrich einen Tisch verschenkt. Schreiben Sie ihm.\n- Sagen Sie, dass Sie den Tisch möchten.\n- Fragen Sie nach der Größe.\n- Schlagen Sie eine Zeit zum Abholen vor.",
  },
  "schreiben-a2-1-14": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Ihr Nachbar Willi hat gestern Ihren Computer repariert. Schreiben Sie ihm eine SMS.\n- Bedanken Sie sich bei ihm.\n- Sagen Sie, wie der Computer jetzt funktioniert.\n- Bieten Sie ihm auch etwas an.",
  },
  "schreiben-a2-1-15": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie warten am Theater auf Ihren Freund Ole. Er kommt nicht. Schreiben Sie ihm eine SMS.\n- Sagen Sie, wo Sie warten.\n- Fragen Sie, was los ist.\n- Schreiben Sie, was Sie jetzt machen.",
  },
  "schreiben-a2-1-16": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Ihre Freundin Frieda hat Sie zum Grillen eingeladen. Antworten Sie mit einer SMS.\n- Bedanken Sie sich und sagen Sie zu.\n- Fragen Sie, was Sie mitbringen können.\n- Schreiben Sie, was Sie nicht essen.",
  },
  "schreiben-a2-1-17": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie haben heute eine neue Arbeit bekommen. Schreiben Sie Ihrer Freundin Paula eine SMS.\n- Erzählen Sie die gute Nachricht.\n- Schreiben Sie, was Sie dort machen.\n- Laden Sie Paula ein.",
  },
  "schreiben-a2-1-18": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Ihre Oma wird achtzig. Sie suchen ein Geschenk. Schreiben Sie Ihrem Cousin Finn eine SMS.\n- Erinnern Sie Finn an den Geburtstag.\n- Schlagen Sie ein Geschenk vor.\n- Fragen Sie nach seiner Meinung.",
  },
  "schreiben-a2-1-19": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie machen gerade Urlaub in Wien. Schreiben Sie Ihrem Kollegen Bernd eine SMS.\n- Schreiben Sie, wie es Ihnen gefällt.\n- Erzählen Sie, was Sie gemacht haben.\n- Sagen Sie, wann Sie wieder im Büro sind.",
  },
  "schreiben-a2-1-20": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie haben nächste Woche eine Deutschprüfung. Schreiben Sie Ihrer Freundin Alma aus dem Kurs.\n- Schlagen Sie vor, zusammen zu lernen.\n- Schreiben Sie, was für Sie schwer ist.\n- Nennen Sie Ort und Zeit.",
  },
  "schreiben-a2-1-21": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Ihr Hund Balu ist weggelaufen. Schreiben Sie Ihrem Nachbarn Horst eine SMS.\n- Sagen Sie, was passiert ist.\n- Beschreiben Sie Ihren Hund.\n- Bitten Sie um Hilfe.",
  },
  "schreiben-a2-1-22": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie kommen heute später nach Hause. Schreiben Sie Ihrer Mitbewohnerin Resi eine SMS.\n- Sagen Sie, warum Sie später kommen.\n- Schreiben Sie etwas über das Abendessen.\n- Bitten Sie Resi um einen Gefallen.",
  },
  "schreiben-a2-1-23": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Morgen wird es sehr heiß. Schreiben Sie Ihrer Freundin Ella eine SMS.\n- Machen Sie einen Vorschlag für morgen.\n- Schreiben Sie, wie Sie dorthin kommen.\n- Sagen Sie, was Ella mitbringen soll.",
  },
  "schreiben-a2-1-24": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie sollten heute Ihren Freund Ludwig zum Arzt bringen, aber Ihr Auto ist kaputt. Schreiben Sie ihm.\n- Sagen Sie, was das Problem ist.\n- Machen Sie einen anderen Vorschlag.\n- Bieten Sie Hilfe an.",
  },
  "schreiben-a2-1-25": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie haben mit Ihrer Kollegin Tina einen Ausflug gemacht. Sie hat viele Fotos. Schreiben Sie ihr.\n- Schreiben Sie, wie der Tag für Sie war.\n- Bitten Sie um die Fotos.\n- Schlagen Sie den nächsten Ausflug vor.",
  },
  "schreiben-a2-1-26": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie brauchen ein neues Bett. Ihr Freund Rudi hat ein großes Auto. Schreiben Sie ihm eine SMS.\n- Sagen Sie, was Sie kaufen möchten.\n- Bitten Sie Rudi um Hilfe mit dem Auto.\n- Schreiben Sie, wann das Geschäft öffnet.",
  },
  "schreiben-a2-1-27": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "In Ihrer Wohnung gibt es keinen Strom. Schreiben Sie dem Hausmeister, Herrn Pohl.\n- Beschreiben Sie das Problem.\n- Fragen Sie, wann er kommen kann.\n- Sagen Sie, wo man Sie findet.",
  },
  "schreiben-a2-1-28": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Ihre Freundin Nele besucht Sie heute zum ersten Mal. Sie findet das Haus nicht. Schreiben Sie ihr.\n- Beschreiben Sie den Weg.\n- Beschreiben Sie Ihr Haus.\n- Sagen Sie, was Sie jetzt machen.",
  },
  "schreiben-a2-1-29": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie wollten morgen mit Ihrem Freund Erik in ein Konzert gehen. Es findet nicht statt. Schreiben Sie ihm.\n- Erklären Sie, was passiert ist.\n- Schreiben Sie etwas über das Geld für die Karten.\n- Schlagen Sie etwas anderes vor.",
  },
  "schreiben-a2-1-30": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Heute kommt ein Paket für Sie, aber Sie sind bei der Arbeit. Schreiben Sie Ihrer Nachbarin Ute.\n- Bitten Sie Ute, das Paket zu nehmen.\n- Schreiben Sie, was in dem Paket ist.\n- Sagen Sie, wann Sie es holen.",
  },
  "schreiben-a2-1-31": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie möchten am Freitagabend ausgehen und brauchen einen Babysitter. Schreiben Sie der Studentin Luisa.\n- Fragen Sie Luisa, ob sie Zeit hat.\n- Erzählen Sie von Ihrem Kind.\n- Schreiben Sie, wie viel Sie bezahlen.",
  },
  "schreiben-a2-1-32": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Ihr Deutschkurs macht am letzten Tag ein Fest. Schreiben Sie Ihrem Mitschüler Pawel.\n- Schreiben Sie, was Sie kochen.\n- Fragen Sie, was Pawel macht.\n- Erinnern Sie ihn an die Musik.",
  },
  "schreiben-a2-1-33": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie hatten gestern Streit mit Ihrer Schwester Dana. Jetzt tut es Ihnen leid. Schreiben Sie ihr.\n- Entschuldigen Sie sich.\n- Erklären Sie, warum Sie so reagiert haben.\n- Schlagen Sie ein Treffen vor.",
  },
  "schreiben-a2-1-34": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Sie sind neu in der Stadt und suchen einen Friseur. Schreiben Sie Ihrer Kollegin Heike eine SMS.\n- Sagen Sie, warum Sie schreiben.\n- Fragen Sie nach einem guten Friseur.\n- Fragen Sie nach dem Preis.",
  },
  "schreiben-a2-1-35": {
    level: "A2", part: 1, minWords: 20, maxWords: 30, requiredWords: 10,
    task: "Heute Abend spielt Ihre Lieblingsmannschaft. Schreiben Sie Ihrem Freund Volker eine SMS.\n- Laden Sie Volker zu sich ein.\n- Sagen Sie, wer noch kommt.\n- Schreiben Sie, was es zu essen gibt.",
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
  "schreiben-a2-2-04": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie haben sich für einen Kochkurs angemeldet, aber Sie können nicht kommen. Schreiben Sie Frau Behrens eine E-Mail.\n- Sagen Sie, dass Sie nicht kommen können.\n- Erklären Sie den Grund.\n- Fragen Sie nach Ihrem Geld.",
  },
  "schreiben-a2-2-05": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "In der Wohnung über Ihnen ist es nachts sehr laut. Schreiben Sie der Hausverwaltung, Herrn Seifert.\n- Beschreiben Sie das Problem.\n- Schreiben Sie, was Sie schon gemacht haben.\n- Bitten Sie um Hilfe.",
  },
  "schreiben-a2-2-06": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie möchten im Sommer ein Praktikum im Hotel „Rosenhof“ machen. Schreiben Sie an die Chefin, Frau Adler.\n- Sagen Sie, wer Sie sind.\n- Erklären Sie, warum Sie das Praktikum möchten.\n- Fragen Sie nach den Arbeitszeiten.",
  },
  "schreiben-a2-2-07": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie haben im Internet einen Koffer gekauft, aber er ist kaputt. Schreiben Sie dem Geschäft „Reisewelt“.\n- Schreiben Sie, was Sie gekauft haben.\n- Beschreiben Sie das Problem.\n- Sagen Sie, was Sie möchten.",
  },
  "schreiben-a2-2-08": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Ihr Deutschkurs ist zu Ende. Schreiben Sie Ihrem Lehrer, Herrn Lorenz, eine E-Mail.\n- Bedanken Sie sich.\n- Schreiben Sie, was Ihnen besonders gefallen hat.\n- Fragen Sie nach dem nächsten Kurs.",
  },
  "schreiben-a2-2-09": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Ihre Eltern besuchen Sie im Mai. Schreiben Sie der Pension „Lindenhof“ eine E-Mail.\n- Sagen Sie, was für ein Zimmer Sie brauchen.\n- Schreiben Sie, wann Ihre Eltern kommen.\n- Fragen Sie nach dem Aufzug.",
  },
  "schreiben-a2-2-10": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie brauchen einen Termin beim Bürgeramt, weil Sie umgezogen sind. Schreiben Sie an Herrn Dietz.\n- Erklären Sie, warum Sie einen Termin brauchen.\n- Schreiben Sie, wann Sie Zeit haben.\n- Fragen Sie, was Sie mitbringen müssen.",
  },
  "schreiben-a2-2-11": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Ihr Chef, Herr Falk, wird fünfzig und lädt Sie ein. Sie können nur kurz kommen. Schreiben Sie ihm.\n- Bedanken Sie sich für die Einladung.\n- Erklären Sie, warum Sie früher gehen müssen.\n- Fragen Sie, wo gefeiert wird.",
  },
  "schreiben-a2-2-12": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Ihre Tochter Mila ist krank und kann nicht in die Schule gehen. Schreiben Sie ihrer Lehrerin, Frau Bach.\n- Sagen Sie, warum Mila nicht kommt.\n- Schreiben Sie, wann sie wieder kommt.\n- Fragen Sie nach den Hausaufgaben.",
  },
  "schreiben-a2-2-13": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie haben Ihre Tasche im Zug vergessen. Schreiben Sie an das Fundbüro am Bahnhof.\n- Schreiben Sie, wann und wo Sie die Tasche vergessen haben.\n- Beschreiben Sie die Tasche.\n- Sagen Sie, wie man Sie erreichen kann.",
  },
  "schreiben-a2-2-14": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie haben gelesen, dass Frau Ritter ein Fahrrad verkauft. Schreiben Sie ihr eine E-Mail.\n- Sagen Sie, wofür Sie das Fahrrad brauchen.\n- Fragen Sie nach dem Zustand.\n- Schlagen Sie einen Termin vor.",
  },
  "schreiben-a2-2-15": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie möchten schwimmen lernen. Schreiben Sie an die Schwimmschule „Delfin“.\n- Schreiben Sie, warum Sie schwimmen lernen möchten.\n- Sagen Sie, wann Sie Zeit haben.\n- Fragen Sie nach dem Preis.",
  },
  "schreiben-a2-2-16": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie ziehen am Ersten in eine neue Wohnung. Schreiben Sie Ihrem Kollegen Uwe eine E-Mail.\n- Erzählen Sie von der neuen Wohnung.\n- Bitten Sie um Hilfe.\n- Schreiben Sie, was Sie danach machen möchten.",
  },
  "schreiben-a2-2-17": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie möchten mit Ihrem Deutschkurs ins Museum gehen. Schreiben Sie an Frau Kunze vom Stadtmuseum.\n- Schreiben Sie, wie viele Personen kommen.\n- Fragen Sie nach einer Führung in einfachem Deutsch.\n- Fragen Sie nach dem Eintritt.",
  },
  "schreiben-a2-2-18": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Ihre Chefin, Frau Noll, möchte, dass Sie am Samstag arbeiten. Sie haben schon etwas vor. Antworten Sie ihr.\n- Sagen Sie, dass Sie nicht können.\n- Erklären Sie, was Sie vorhaben.\n- Schlagen Sie einen anderen Tag vor.",
  },
  "schreiben-a2-2-19": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Ihre Cousine Yasmin besucht Sie für eine Woche. Schreiben Sie Ihrer deutschen Freundin Greta.\n- Stellen Sie Ihre Cousine vor.\n- Schreiben Sie, was Sie zusammen machen wollen.\n- Fragen Sie Greta nach einem Tipp.",
  },
  "schreiben-a2-2-20": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Seit drei Tagen funktioniert Ihr Internet nicht. Schreiben Sie an die Firma „Blitznetz“.\n- Beschreiben Sie das Problem.\n- Schreiben Sie, warum das Internet wichtig für Sie ist.\n- Bitten Sie um einen schnellen Termin.",
  },
  "schreiben-a2-2-21": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie waren eine Woche bei Familie Brandt in Bremen. Jetzt sind Sie wieder zu Hause. Schreiben Sie eine E-Mail.\n- Bedanken Sie sich.\n- Schreiben Sie, was Ihnen am besten gefallen hat.\n- Laden Sie die Familie ein.",
  },
  "schreiben-a2-2-22": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Ihre Firma bietet einen Deutschkurs an. Schreiben Sie an Frau Vogt vom Personalbüro.\n- Sagen Sie, dass Sie mitmachen möchten.\n- Schreiben Sie, was Sie besser lernen wollen.\n- Fragen Sie, wann der Kurs stattfindet.",
  },
  "schreiben-a2-2-23": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Ihr Kollege Anton hatte einen Unfall und liegt im Krankenhaus. Schreiben Sie ihm eine E-Mail.\n- Fragen Sie, wie es ihm geht.\n- Schreiben Sie, wann Sie ihn besuchen.\n- Fragen Sie, was er braucht.",
  },
  "schreiben-a2-2-24": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Ihre alte Klasse trifft sich nach zehn Jahren wieder. Schreiben Sie Ihrer Schulfreundin Marlene.\n- Sagen Sie, ob Sie kommen.\n- Erzählen Sie von Ihrem Leben heute.\n- Fragen Sie nach der Übernachtung.",
  },
  "schreiben-a2-2-25": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie suchen eine kleine Wohnung in Leipzig. Schreiben Sie dem Vermieter, Herrn Engel.\n- Stellen Sie sich vor.\n- Schreiben Sie, was Ihnen wichtig ist.\n- Fragen Sie nach einem Besichtigungstermin.",
  },
  "schreiben-a2-2-26": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie möchten in einem Verein Volleyball spielen. Schreiben Sie dem Trainer, Herrn Busch.\n- Schreiben Sie, wie gut Sie spielen.\n- Fragen Sie, wann die Gruppe trainiert.\n- Fragen Sie, ob Sie einmal zusehen dürfen.",
  },
  "schreiben-a2-2-27": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "In der Schule Ihres Sohnes gibt es ein Sommerfest. Schreiben Sie Frau Albrecht vom Elternrat.\n- Sagen Sie, was Sie mitbringen.\n- Schreiben Sie, wann Sie helfen können.\n- Stellen Sie eine Frage zum Fest.",
  },
  "schreiben-a2-2-28": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie haben ein neues Hobby. Schreiben Sie Ihrem Brieffreund Klaus eine E-Mail.\n- Erzählen Sie, was Sie machen.\n- Schreiben Sie, warum es Ihnen gefällt.\n- Fragen Sie nach seinen Hobbys.",
  },
  "schreiben-a2-2-29": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie können Ihre Bücher nicht pünktlich zurückbringen. Schreiben Sie an die Bibliothek, Frau Stein.\n- Erklären Sie, warum es nicht geht.\n- Bitten Sie um mehr Zeit.\n- Fragen Sie, ob Sie etwas bezahlen müssen.",
  },
  "schreiben-a2-2-30": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie möchten Ihren Freunden Vera und Stefan tunesisches Essen kochen. Schreiben Sie ihnen.\n- Laden Sie die beiden ein.\n- Beschreiben Sie das Essen.\n- Fragen Sie, was die beiden nicht mögen.",
  },
  "schreiben-a2-2-31": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie waren im Hotel „Seeblick“. In der Rechnung ist ein Fehler. Schreiben Sie an das Hotel.\n- Sagen Sie, wann Sie im Hotel waren.\n- Erklären Sie den Fehler.\n- Schreiben Sie, was das Hotel machen soll.",
  },
  "schreiben-a2-2-32": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie möchten mit Ihrer Freundin Nora im Herbst verreisen. Schreiben Sie ihr eine E-Mail.\n- Schlagen Sie ein Ziel vor.\n- Erklären Sie, warum es Ihnen dort gefällt.\n- Schreiben Sie etwas über das Geld.",
  },
  "schreiben-a2-2-33": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie waren lange krank. Jetzt geht es Ihnen wieder gut. Schreiben Sie Ihrer Ärztin, Frau Doktor Mai.\n- Bedanken Sie sich.\n- Schreiben Sie, was Sie jetzt wieder machen können.\n- Fragen Sie nach einem Kontrolltermin.",
  },
  "schreiben-a2-2-34": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie suchen jemanden, der mit Ihnen Deutsch spricht. Schreiben Sie an die Studentin Katrin.\n- Schreiben Sie, warum Sie Hilfe brauchen.\n- Sagen Sie, was Sie Katrin dafür anbieten.\n- Schlagen Sie einen Ort vor.",
  },
  "schreiben-a2-2-35": {
    level: "A2", part: 2, minWords: 30, maxWords: 40, requiredWords: 15,
    task: "Sie haben den Schlüssel für die Haustür verloren. Schreiben Sie Ihrer Vermieterin, Frau Lang.\n- Schreiben Sie, was passiert ist.\n- Sagen Sie, wo Sie schon gesucht haben.\n- Fragen Sie nach einem neuen Schlüssel.",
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
  "schreiben-b1-1-04": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie sind letzte Woche in Ihre erste eigene Wohnung gezogen. Ihre Freundin Carolin konnte beim Umzug nicht helfen. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Wie sieht die Wohnung aus?\n- Begründen Sie: Was gefällt Ihnen am besten und warum?\n- Machen Sie einen Vorschlag für ein Treffen.",
  },
  "schreiben-b1-1-05": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie waren gestern auf einem Konzert im Stadtpark. Ihr Freund Jonas liebt Musik, konnte aber nicht dabei sein. Schreiben Sie ihm eine E-Mail.\n- Beschreiben Sie: Wie war das Konzert?\n- Begründen Sie: Welches Lied hat Ihnen am besten gefallen und warum?\n- Schlagen Sie vor, zusammen ein Konzert zu besuchen.",
  },
  "schreiben-b1-1-06": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Ihre Familie hat seit einem Monat einen Hund. Ihre Freundin Emilia hat Sie gefragt, wie es mit ihm geht. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie den Hund.\n- Begründen Sie: Was hat sich in Ihrem Alltag geändert und warum?\n- Schlagen Sie einen gemeinsamen Spaziergang vor.",
  },
  "schreiben-b1-1-07": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben Ihre Deutschprüfung bestanden. Ihr Freund Fabian hat Ihnen beim Lernen geholfen. Schreiben Sie ihm eine E-Mail.\n- Beschreiben Sie: Wie war der Prüfungstag?\n- Begründen Sie: Was war am schwierigsten und warum?\n- Laden Sie Fabian zu einer kleinen Feier ein.",
  },
  "schreiben-b1-1-08": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Gestern gab es in Ihrem Viertel den ganzen Tag keinen Strom. Erzählen Sie Ihrer Freundin Marlene davon. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Was haben Sie an diesem Tag gemacht?\n- Begründen Sie: Was war gut oder schlecht daran und warum?\n- Schlagen Sie einen gemeinsamen Abend ohne Handy vor.",
  },
  "schreiben-b1-1-09": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Ihre Eltern haben Sie zum ersten Mal in Deutschland besucht. Ihre Freundin Greta möchte wissen, wie es war. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Was haben Sie zusammen unternommen?\n- Begründen Sie: Was hat Ihre Eltern überrascht und warum?\n- Machen Sie einen Vorschlag für ein Treffen.",
  },
  "schreiben-b1-1-10": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Seit einem Monat fahren Sie mit dem Fahrrad zur Arbeit. Ihr Freund Sebastian steht jeden Morgen im Stau. Schreiben Sie ihm eine E-Mail.\n- Beschreiben Sie Ihren neuen Weg zur Arbeit.\n- Begründen Sie: Warum haben Sie das geändert?\n- Schlagen Sie vor, es zusammen zu probieren.",
  },
  "schreiben-b1-1-11": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben am Wochenende für Freunde gekocht, und alles ging schief. Erzählen Sie Ihrer Freundin Klara davon. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Was ist passiert?\n- Begründen Sie: Warum war der Abend trotzdem schön?\n- Bitten Sie Klara, Ihnen das Kochen beizubringen.",
  },
  "schreiben-b1-1-12": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie besuchen seit zwei Wochen einen neuen Deutschkurs. Ihre frühere Mitschülerin Paula sucht auch einen Kurs. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Wie läuft der Unterricht?\n- Begründen Sie: Warum ist dieser Kurs besser als der alte?\n- Schlagen Sie Paula vor, einmal mitzukommen.",
  },
  "schreiben-b1-1-13": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Heute haben Sie zum ersten Mal in Ihrem Leben Schnee gesehen. Erzählen Sie Ihrem Freund Matteo davon. Schreiben Sie ihm eine E-Mail.\n- Beschreiben Sie: Was haben Sie erlebt?\n- Begründen Sie: Wie haben Sie sich gefühlt und warum?\n- Schlagen Sie einen Ausflug in den Schnee vor.",
  },
  "schreiben-b1-1-14": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben bei der Arbeit ein deutsches Wort falsch verstanden. Es war sehr lustig. Schreiben Sie Ihrer Freundin Viktoria eine E-Mail.\n- Beschreiben Sie das Missverständnis.\n- Begründen Sie: Warum haben Sie das Wort falsch verstanden?\n- Schlagen Sie vor, zusammen Deutsch zu üben.",
  },
  "schreiben-b1-1-15": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie helfen seit Kurzem jeden Samstag in einem Tierheim. Ihr Freund Timo sucht eine sinnvolle Aufgabe. Schreiben Sie ihm eine E-Mail.\n- Beschreiben Sie Ihre Aufgaben.\n- Begründen Sie: Warum machen Sie diese Arbeit gern?\n- Laden Sie Timo ein, einmal mitzukommen.",
  },
  "schreiben-b1-1-16": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Ihre Oma ist neunzig geworden, und die ganze Familie hat gefeiert. Ihre Freundin Luise konnte nicht kommen. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie das Fest.\n- Begründen Sie: Welches Geschenk war das schönste und warum?\n- Schlagen Sie Luise vor, Ihre Oma zu besuchen.",
  },
  "schreiben-b1-1-17": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben Ihr Handy verloren und eine Woche ohne Telefon gelebt. Ihr Freund Julius hat sich Sorgen gemacht. Schreiben Sie ihm eine E-Mail.\n- Beschreiben Sie: Wie haben Sie das Handy verloren?\n- Begründen Sie: Was war ohne Handy besonders schwierig und warum?\n- Machen Sie einen Vorschlag für ein Treffen.",
  },
  "schreiben-b1-1-18": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben beim dritten Mal die Führerscheinprüfung bestanden. Ihre Freundin Mira hat immer an Sie geglaubt. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Wie war die Prüfung?\n- Begründen Sie: Warum hat es diesmal geklappt?\n- Schlagen Sie eine gemeinsame Fahrt vor.",
  },
  "schreiben-b1-1-19": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben mit Ihren Nachbarn einen kleinen Garten angelegt. Ihr Freund Konstantin interessiert sich für Pflanzen. Schreiben Sie ihm eine E-Mail.\n- Beschreiben Sie den Garten.\n- Begründen Sie: Warum macht Ihnen die Gartenarbeit Spaß?\n- Bitten Sie Konstantin um Rat und laden Sie ihn ein.",
  },
  "schreiben-b1-1-20": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie waren zehn Tage im Krankenhaus. Ihre Kollegin und Freundin Annika hat Ihnen Blumen geschickt. Schreiben Sie ihr eine E-Mail.\n- Bedanken Sie sich und beschreiben Sie: Wie geht es Ihnen jetzt?\n- Begründen Sie: Was hat Ihnen im Krankenhaus gutgetan und warum?\n- Machen Sie einen Vorschlag für ein Treffen.",
  },
  "schreiben-b1-1-21": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben am Sonntag auf einem Flohmarkt alte Sachen verkauft. Ihre Freundin Sophie wollte auch kommen, hat aber verschlafen. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Was haben Sie verkauft?\n- Begründen Sie: Was war das Lustigste und warum?\n- Schlagen Sie vor, das nächste Mal zusammen zu verkaufen.",
  },
  "schreiben-b1-1-22": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie wollten übers Wochenende nach Prag fahren, aber die Reise lief anders als geplant. Schreiben Sie Ihrem Freund Laurenz eine E-Mail.\n- Beschreiben Sie: Was ist unterwegs passiert?\n- Begründen Sie: Warum hat Ihnen die Reise trotzdem gefallen?\n- Schlagen Sie eine gemeinsame Reise vor.",
  },
  "schreiben-b1-1-23": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben ein Buch gelesen, das Sie begeistert hat. Ihre Freundin Helene liest auch gern. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Worum geht es in dem Buch?\n- Begründen Sie: Warum hat es Ihnen so gut gefallen?\n- Schlagen Sie vor, das Buch zu tauschen und darüber zu sprechen.",
  },
  "schreiben-b1-1-24": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "In die Wohnung neben Ihnen ist eine Familie eingezogen. Ihre frühere Nachbarin Dagmar möchte wissen, wie die Leute sind. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie die neuen Nachbarn.\n- Begründen Sie: Warum verstehen Sie sich gut mit ihnen?\n- Laden Sie Dagmar ein.",
  },
  "schreiben-b1-1-25": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie treffen sich seit einem Monat mit einem Sprachpartner. Ihre Freundin Selina hat Ihnen diese Idee gegeben. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Wie laufen die Treffen ab?\n- Begründen Sie: Was hilft Ihnen am meisten und warum?\n- Schlagen Sie ein Treffen zu dritt vor.",
  },
  "schreiben-b1-1-26": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie werden in zwei Monaten für Ihre Arbeit nach Hannover ziehen. Ihr bester Freund Leonard weiß es noch nicht. Schreiben Sie ihm eine E-Mail.\n- Beschreiben Sie Ihre neue Stelle.\n- Begründen Sie: Warum fällt Ihnen der Umzug schwer?\n- Schlagen Sie vor, wie Sie in Kontakt bleiben können.",
  },
  "schreiben-b1-1-27": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Seit drei Monaten spielen Sie in einer Volleyballgruppe für Anfänger. Ihr Freund Rainer sitzt den ganzen Tag am Schreibtisch. Schreiben Sie ihm eine E-Mail.\n- Beschreiben Sie das Training.\n- Begründen Sie: Warum tut Ihnen der Sport gut?\n- Laden Sie Rainer zum Training ein.",
  },
  "schreiben-b1-1-28": {
    level: "B1", part: 1, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben nach zehn Jahren Ihre alte Schulklasse wiedergesehen. Ihre Schulfreundin Friederike war nicht da. Schreiben Sie ihr eine E-Mail.\n- Beschreiben Sie: Wie war das Treffen?\n- Begründen Sie: Wer hat Sie am meisten überrascht und warum?\n- Machen Sie einen Vorschlag für ein Treffen.",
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
  "schreiben-b1-2-04": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben im Fernsehen eine Diskussion zum Thema „Hausaufgaben abschaffen?“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.\nMarion, 20:15 Uhr: Hausaufgaben sind sinnlos. Mein Sohn sitzt jeden Nachmittag drei Stunden am Schreibtisch und hat keine Zeit zum Spielen.\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Nennen Sie Gründe und ein Beispiel.",
  },
  "schreiben-b1-2-05": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Im Radio wurde über das Thema „Einkaufen am Sonntag“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.\nDetlef, 11:30 Uhr: Ich arbeite die ganze Woche bis abends. Warum sind die Geschäfte am Sonntag zu? Das ist doch altmodisch!\n- Schreiben Sie, was Sie über das Thema denken.\n- Begründen Sie Ihre Meinung und vergleichen Sie mit Ihrer Heimat.",
  },
  "schreiben-b1-2-06": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "In einem Forum wird über das Thema „Haustiere in der Stadt“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.\nIngrid, 8:47 Uhr: Hunde gehören aufs Land! In einer kleinen Stadtwohnung können sie nicht glücklich sein.\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Nennen Sie Gründe und ein Beispiel.",
  },
  "schreiben-b1-2-07": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben einen Artikel zum Thema „Freizeitstress bei Kindern“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.\nCarsten, 13:22 Uhr: Meine Tochter hat montags Ballett, dienstags Klavier, donnerstags Tennis und samstags Chinesisch. So wird aus ihr etwas!\n- Schreiben Sie, was Sie über das Thema denken.\n- Begründen Sie Ihre Meinung und machen Sie einen Vorschlag.",
  },
  "schreiben-b1-2-08": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Im Radio wurde über das Thema „Bargeld oder Karte?“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.\nHartmut, 7:55 Uhr: Bargeld sollte man abschaffen. Mit der Karte geht alles schneller, und niemand kann mir das Portemonnaie leeren.\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Nennen Sie einen Vorteil und einen Nachteil.",
  },
  "schreiben-b1-2-09": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben im Fernsehen eine Diskussion zum Thema „Weniger Fleisch essen“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.\nWolfgang, 19:40 Uhr: Ohne Fleisch werde ich nicht satt. Diese Diskussion geht mir auf die Nerven. Jeder soll essen, was er will!\n- Schreiben Sie, was Sie über das Thema denken.\n- Begründen Sie Ihre Meinung und erzählen Sie von eigenen Erfahrungen.",
  },
  "schreiben-b1-2-10": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "In einem Forum wird über das Thema „Jugendliche und Nebenjobs“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.\nBeate, 16:05 Uhr: Mein Sohn ist 16 und will im Supermarkt arbeiten. Ich finde, Schüler sollen lernen und nicht Regale füllen.\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Nennen Sie Gründe und ein Beispiel.",
  },
  "schreiben-b1-2-11": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben einen Artikel zum Thema „Fernsehen beim Abendessen“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.\nUlrike, 21:10 Uhr: Bei uns läuft beim Essen immer der Fernseher. So streitet sich wenigstens niemand!\n- Schreiben Sie, was Sie über das Thema denken.\n- Nennen Sie Gründe und ein Beispiel.",
  },
  "schreiben-b1-2-12": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben im Fernsehen eine Diskussion zum Thema „Fahrradhelm als Pflicht“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.\nBernd, 18:20 Uhr: Ein Helm sieht dumm aus und macht die Haare kaputt. Eine Pflicht wäre wirklich das Letzte!\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Nennen Sie Gründe und ein Beispiel.",
  },
  "schreiben-b1-2-13": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Im Radio wurde über das Thema „Großeltern als Babysitter“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.\nGudrun, 10:32 Uhr: Ich bin 66 und liebe meine Enkel. Aber ich will nicht jeden Tag auf sie aufpassen. Ich habe mein Leben lang gearbeitet!\n- Schreiben Sie, was Sie über das Thema denken.\n- Begründen Sie Ihre Meinung und vergleichen Sie mit Ihrer Heimat.",
  },
  "schreiben-b1-2-14": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben einen Artikel zum Thema „Urlaub im eigenen Land“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.\nCornelia, 15:48 Uhr: Warum müssen alle nach Thailand fliegen? In Deutschland gibt es auch schöne Seen und Berge.\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Nennen Sie einen Vorteil und einen Nachteil.",
  },
  "schreiben-b1-2-15": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "In einem Forum wird über das Thema „Pünktlichkeit“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.\nSiegfried, 9:00 Uhr: Wer zu spät kommt, hat keinen Respekt vor anderen Menschen. Fünf Minuten sind schon zu viel!\n- Schreiben Sie, was Sie über das Thema denken.\n- Begründen Sie Ihre Meinung und vergleichen Sie mit Ihrer Heimat.",
  },
  "schreiben-b1-2-16": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben im Fernsehen eine Diskussion zum Thema „Taschengeld für Kinder“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.\nJutta, 17:12 Uhr: Meine Kinder bekommen kein Taschengeld. Wenn sie etwas brauchen, kaufe ich es ihnen. Sie würden doch nur Süßigkeiten holen!\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Nennen Sie Gründe und ein Beispiel.",
  },
  "schreiben-b1-2-17": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "In einem Forum wird über das Thema „Rauchen im Park“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.\nNorbert, 14:25 Uhr: Jetzt will die Stadt das Rauchen sogar im Park verbieten. Draußen stört es doch keinen Menschen!\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Begründen Sie Ihre Meinung und machen Sie einen Vorschlag.",
  },
  "schreiben-b1-2-18": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben einen Artikel zum Thema „Unterricht am Computer“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.\nAnke, 20:58 Uhr: Mein Englischkurs findet nur noch online statt. Perfekt! Ich lerne im Schlafanzug und spare die Fahrt.\n- Schreiben Sie, was Sie über das Thema denken.\n- Nennen Sie einen Vorteil und einen Nachteil.",
  },
  "schreiben-b1-2-19": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Im Radio wurde über das Thema „Tiere im Zoo“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.\nManuela, 12:40 Uhr: Zoos sind Gefängnisse für Tiere. Man sollte sie alle schließen!\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Nennen Sie Gründe und ein Beispiel.",
  },
  "schreiben-b1-2-20": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben einen Artikel zum Thema „Kassen ohne Personal“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.\nDominik, 16:33 Uhr: Endlich kann man im Supermarkt selbst scannen und bezahlen. Kein Warten mehr und keine langweiligen Gespräche!\n- Schreiben Sie, was Sie über das Thema denken.\n- Nennen Sie einen Vorteil und einen Nachteil.",
  },
  "schreiben-b1-2-21": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben im Fernsehen eine Diskussion zum Thema „Plastik verbieten“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.\nTorsten, 22:03 Uhr: Erst die Tüten, dann die Strohhalme. Was wird als Nächstes verboten? Mein kleiner Becher ändert doch nichts an der Welt!\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Begründen Sie Ihre Meinung und erzählen Sie von eigenen Erfahrungen.",
  },
  "schreiben-b1-2-22": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Im Radio wurde über das Thema „Alte Menschen am Steuer“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.\nYvonne, 8:15 Uhr: Mein Vater ist 84 und fährt noch Auto. Ich habe jedes Mal Angst! Ab 75 sollte jeder einen Test machen müssen.\n- Schreiben Sie, was Sie über das Thema denken.\n- Nennen Sie Gründe und ein Beispiel.",
  },
  "schreiben-b1-2-23": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "In einem Forum wird über das Thema „Du oder Sie im Büro?“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.\nEckhard, 10:18 Uhr: In unserer neuen Firma duzen sich alle, auch den Chef. Ich finde das respektlos. Ein „Sie“ schafft Ordnung.\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Begründen Sie Ihre Meinung und vergleichen Sie mit Ihrer Heimat.",
  },
  "schreiben-b1-2-24": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben einen Artikel zum Thema „Vier Tage arbeiten“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.\nKerstin, 7:20 Uhr: Vier Tage arbeiten und drei Tage frei, bei gleichem Lohn? Davon träume ich! Aber welcher Chef macht da mit?\n- Schreiben Sie, was Sie über das Thema denken.\n- Nennen Sie einen Vorteil und einen Nachteil.",
  },
  "schreiben-b1-2-25": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben im Fernsehen eine Diskussion zum Thema „Noten in der Schule“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.\nHeike, 19:25 Uhr: Kinder brauchen Noten. Ohne Noten strengt sich doch niemand an! Das Leben ist auch nicht immer nett.\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Begründen Sie Ihre Meinung und erzählen Sie von eigenen Erfahrungen.",
  },
  "schreiben-b1-2-26": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "In einem Forum wird über das Thema „Nachrichten lesen“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.\nVolker, 6:50 Uhr: Ich lese keine Nachrichten mehr. Es ist sowieso alles schlecht, und seitdem schlafe ich wunderbar.\n- Schreiben Sie, was Sie über das Thema denken.\n- Begründen Sie Ihre Meinung und erzählen Sie von eigenen Erfahrungen.",
  },
  "schreiben-b1-2-27": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Sie haben einen Artikel zum Thema „Alt und Jung unter einem Dach“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.\nRoswitha, 11:11 Uhr: Seit März wohnt eine Studentin bei mir. Sie zahlt keine Miete, dafür kauft sie ein und hilft mir im Garten. Wunderbar!\n- Schreiben Sie, was Sie über das Thema denken.\n- Nennen Sie einen Vorteil und einen Nachteil.",
  },
  "schreiben-b1-2-28": {
    level: "B1", part: 2, minWords: 80, maxWords: 80, requiredWords: 40,
    task: "Im Radio wurde über das Thema „Feuerwerk an Silvester“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.\nJochen, 23:59 Uhr: Kein Feuerwerk an Silvester? Dann können wir auch gleich ins Bett gehen. Einmal im Jahr darf es doch laut sein!\n- Schreiben Sie, ob Sie die Meinung richtig finden.\n- Begründen Sie Ihre Meinung und machen Sie einen Vorschlag.",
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
  "schreiben-b1-3-04": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Der Bus fährt nur einmal pro Stunde. Deshalb werden Sie ab nächster Woche immer zehn Minuten zu spät zum Deutschkurs kommen. Schreiben Sie Ihrer Kursleiterin, Frau Albrecht.\n- Entschuldigen Sie sich höflich.\n- Erklären Sie den Grund.\n- Fragen Sie, ob das ein Problem ist.",
  },
  "schreiben-b1-3-05": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie haben am Mittwoch einen Termin beim Zahnarzt, Herrn Doktor Pfeiffer. Sie sind krank und können nicht kommen. Schreiben Sie an die Praxis.\n- Sagen Sie den Termin ab.\n- Erklären Sie den Grund.\n- Bitten Sie um einen anderen Termin.",
  },
  "schreiben-b1-3-06": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Ihre Chefin, Frau Lindemann, hat alle Mitarbeiter mit Partnern zur Betriebsfeier eingeladen. Sie kommen gern, aber Ihr Partner kann nicht. Schreiben Sie Frau Lindemann.\n- Bedanken Sie sich.\n- Erklären Sie, warum Sie allein kommen.\n- Fragen Sie, was Sie mitbringen können.",
  },
  "schreiben-b1-3-07": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "In Ihrer Wohnung ist seit dem Wochenende die Heizung kaputt. Schreiben Sie Ihrem Vermieter, Herrn Schuster.\n- Beschreiben Sie das Problem.\n- Bitten Sie um eine schnelle Reparatur.\n- Schreiben Sie, wann Sie zu Hause sind.",
  },
  "schreiben-b1-3-08": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Ihr Bruder heiratet im August in Ihrer Heimat. Sie brauchen dafür zwei Wochen Urlaub. Schreiben Sie an die Leiterin der Personalabteilung, Frau Sommer.\n- Bitten Sie höflich um Urlaub.\n- Erklären Sie den Grund.\n- Schreiben Sie, wer Ihre Arbeit übernimmt.",
  },
  "schreiben-b1-3-09": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie haben von Ihrem Fitnessstudio eine Rechnung über 90 Euro bekommen, aber Ihr Vertrag kostet nur 30 Euro. Schreiben Sie dem Leiter, Herrn Kaiser.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie den Fehler.\n- Bitten Sie um eine neue Rechnung.",
  },
  "schreiben-b1-3-10": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie haben vergessen, zwei Bücher in die Bibliothek zurückzubringen, und sind jetzt verreist. Schreiben Sie der Bibliothekarin, Frau Ziegler.\n- Entschuldigen Sie sich höflich.\n- Erklären Sie die Situation.\n- Fragen Sie, was Sie bezahlen müssen.",
  },
  "schreiben-b1-3-11": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Ihr Schreibtisch steht direkt neben dem Drucker. Es ist laut, und Sie können sich nicht konzentrieren. Schreiben Sie Ihrem Abteilungsleiter, Herrn Reuter.\n- Erklären Sie die Situation.\n- Machen Sie einen Vorschlag.\n- Bitten Sie um ein kurzes Gespräch.",
  },
  "schreiben-b1-3-12": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Ihr Sohn Adam ist krank und kann heute nicht in die Schule gehen. Schreiben Sie seinem Lehrer, Herrn Winkler.\n- Entschuldigen Sie Ihr Kind.\n- Schreiben Sie, wie lange es fehlt.\n- Fragen Sie nach den Hausaufgaben.",
  },
  "schreiben-b1-3-13": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie haben gestern Ihre Jacke im Restaurant „Linde“ vergessen. Schreiben Sie der Chefin des Restaurants, Frau Moser.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie die Jacke.\n- Schreiben Sie, wann Sie sie abholen können.",
  },
  "schreiben-b1-3-14": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Ihr Deutschkurs ist zu leicht für Sie. Sie möchten in einen höheren Kurs wechseln. Schreiben Sie dem Leiter der Sprachschule, Herrn Engel.\n- Schreiben Sie, was Sie möchten.\n- Erklären Sie den Grund.\n- Fragen Sie, ob Sie einen Test machen müssen.",
  },
  "schreiben-b1-3-15": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Ihr älterer Nachbar, Herr Brückner, hat während Ihres Urlaubs Ihre Blumen gegossen. Schreiben Sie ihm.\n- Bedanken Sie sich.\n- Schreiben Sie kurz, wie der Urlaub war.\n- Laden Sie ihn ein.",
  },
  "schreiben-b1-3-16": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie haben im Internet eine Anzeige für eine Dreizimmerwohnung gesehen. Schreiben Sie der Maklerin, Frau Stein.\n- Erklären Sie, warum Sie schreiben.\n- Stellen Sie zwei Fragen zur Wohnung.\n- Bitten Sie um einen Besichtigungstermin.",
  },
  "schreiben-b1-3-17": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Ihre Nachbarin, Frau Jansen, sucht jemanden, der ihren Hund zweimal pro Woche ausführt. Sie interessieren sich dafür. Schreiben Sie ihr.\n- Erklären Sie, warum Sie schreiben.\n- Schreiben Sie von Ihrer Erfahrung mit Hunden.\n- Schlagen Sie einen Termin vor.",
  },
  "schreiben-b1-3-18": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie ziehen am 1. Oktober um. Informieren Sie Ihre Versicherung. Schreiben Sie an Ihren Berater, Herrn Thiele.\n- Erklären Sie, warum Sie schreiben.\n- Nennen Sie Ihre neue Adresse.\n- Fragen Sie, ob sich der Preis ändert.",
  },
  "schreiben-b1-3-19": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie haben im Bus einen Schlüsselbund mit dem Namen „Dr. Heller“ gefunden. Sie kennen die Praxis. Schreiben Sie Frau Doktor Heller.\n- Schreiben Sie, was Sie gefunden haben.\n- Schreiben Sie, wo und wann das war.\n- Schlagen Sie vor, wie sie die Schlüssel zurückbekommt.",
  },
  "schreiben-b1-3-20": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie sollen am Montag im Deutschkurs ein Referat halten, sind aber noch nicht fertig. Schreiben Sie Ihrem Lehrer, Herrn Dietrich.\n- Entschuldigen Sie sich höflich.\n- Erklären Sie den Grund.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b1-3-21": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie möchten ein zweiwöchiges Praktikum in einer Tierarztpraxis machen. Schreiben Sie der Tierärztin, Frau Doktor Brehm.\n- Stellen Sie sich kurz vor.\n- Erklären Sie Ihr Interesse.\n- Fragen Sie, wann das Praktikum möglich ist.",
  },
  "schreiben-b1-3-22": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie haben am Samstag eine Sprachprüfung, aber Sie haben noch keine Informationen zum Ort bekommen. Schreiben Sie der Mitarbeiterin des Prüfungszentrums, Frau Noack.\n- Erklären Sie die Situation.\n- Fragen Sie nach Ort und Uhrzeit.\n- Bitten Sie um eine schnelle Antwort.",
  },
  "schreiben-b1-3-23": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie haben für nächste Woche ein Hotelzimmer gebucht. Sie schlafen schlecht und brauchen ein ruhiges Zimmer. Schreiben Sie dem Hotelchef, Herrn Aigner.\n- Erklären Sie die Situation.\n- Bitten Sie um ein ruhiges Zimmer.\n- Fragen Sie nach dem Frühstück.",
  },
  "schreiben-b1-3-24": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie möchten Ihre Mitgliedschaft im Sportverein beenden, weil Sie in eine andere Stadt ziehen. Schreiben Sie dem Vorsitzenden, Herrn Petri.\n- Kündigen Sie die Mitgliedschaft.\n- Erklären Sie den Grund.\n- Bedanken Sie sich.",
  },
  "schreiben-b1-3-25": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie spielen Klavier. Ihre Nachbarin, Frau Seidel, hat sich über den Lärm am Abend beschwert. Schreiben Sie ihr.\n- Entschuldigen Sie sich höflich.\n- Erklären Sie, warum Sie abends spielen.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b1-3-26": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie sind neu in der Stadt und möchten bei einer Bank ein Konto eröffnen. Schreiben Sie dem Bankberater, Herrn Lorentz.\n- Schreiben Sie, was Sie möchten.\n- Fragen Sie, welche Papiere Sie brauchen.\n- Bitten Sie um einen Termin.",
  },
  "schreiben-b1-3-27": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Die Schule Ihrer Kinder feiert ein Fest. Die Direktorin, Frau Vogel, bittet die Eltern um Hilfe. Schreiben Sie ihr.\n- Schreiben Sie, wobei Sie helfen können.\n- Erklären Sie, wann Sie keine Zeit haben.\n- Stellen Sie eine Frage zum Fest.",
  },
  "schreiben-b1-3-28": {
    level: "B1", part: 3, minWords: 40, maxWords: 40, requiredWords: 20,
    task: "Sie haben in einer Buchhandlung ein Wörterbuch bestellt. Es ist nach drei Wochen noch nicht da. Schreiben Sie dem Buchhändler, Herrn Ritter.\n- Erklären Sie die Situation.\n- Erklären Sie, warum Sie das Buch brauchen.\n- Bitten Sie um eine schnelle Antwort.",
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
