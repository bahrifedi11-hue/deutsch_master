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
  "schreiben-b2-1-04": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Bargeld abschaffen“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum viele Menschen lieber mit Karte zahlen.\n- Nennen Sie andere Möglichkeiten.\n- Nennen Sie Vorteile dieser anderen Möglichkeiten.",
  },
  "schreiben-b2-1-05": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Schulnoten“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum viele Eltern Noten wichtig finden.\n- Nennen Sie Nachteile.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-06": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Hausaufgaben“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Probleme, die zu Hause entstehen können.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-07": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Ein autofreies Stadtzentrum“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Personen, für die das schwierig wäre.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-08": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Selbstbedienungskassen“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum Supermärkte solche Kassen einführen.\n- Nennen Sie Nachteile.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-09": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Nachtzug statt Flugzeug“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum Nachtzüge wieder beliebt werden.\n- Nennen Sie Nachteile.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-10": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Unbezahlte Praktika“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum junge Leute trotzdem solche Praktika machen.\n- Nennen Sie mögliche Folgen.\n- Schlagen Sie sinnvolle Regeln vor.",
  },
  "schreiben-b2-1-11": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Duzen am Arbeitsplatz“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Situationen, in denen das „Sie“ besser passt.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-12": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Mit Freunden alt werden“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum immer mehr ältere Menschen so wohnen möchten.\n- Nennen Sie Nachteile.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-13": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Elternzeit für Väter“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum viele Väter nur kurz zu Hause bleiben.\n- Nennen Sie mögliche Folgen.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-14": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Ein Tag ohne Handy“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum das vielen Menschen schwerfällt.\n- Berichten Sie von eigenen Erfahrungen.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-15": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Billige Mode“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum so viel billige Kleidung gekauft wird.\n- Nennen Sie mögliche Folgen.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-16": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „E-Scooter in der Stadt“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Probleme, die dadurch entstehen.\n- Schlagen Sie sinnvolle Regeln vor.",
  },
  "schreiben-b2-1-17": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Geschäfte am Sonntag öffnen“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum sich manche Kunden das wünschen.\n- Nennen Sie Nachteile.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-18": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Haustiere im Büro“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Gründe, warum einige Kollegen dagegen sein könnten.\n- Schlagen Sie sinnvolle Regeln vor.",
  },
  "schreiben-b2-1-19": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Brauchen wir noch Zoos?“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum Familien gern in den Zoo gehen.\n- Nennen Sie Nachteile.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-20": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Private Feuerwerke“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum viele Menschen daran festhalten.\n- Nennen Sie mögliche Folgen.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-21": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Essen vom Lieferdienst“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum so viele Menschen Essen bestellen.\n- Nennen Sie Nachteile.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-22": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Kochen als Schulfach“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Schwierigkeiten für die Schulen.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-23": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Tattoos im Beruf“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum manche Arbeitgeber sie ablehnen.\n- Nennen Sie mögliche Folgen.\n- Schlagen Sie sinnvolle Regeln vor.",
  },
  "schreiben-b2-1-24": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Arzttermine per Video“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Situationen, in denen man persönlich zum Arzt gehen sollte.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-25": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Essen aus der Region“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Schwierigkeiten beim Einkaufen.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-26": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Kinderbilder im Netz“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum Eltern solche Bilder veröffentlichen.\n- Nennen Sie mögliche Folgen.\n- Schlagen Sie sinnvolle Regeln vor.",
  },
  "schreiben-b2-1-27": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Ein Schuljahr im Ausland“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Gründe, warum viele Jugendliche darauf verzichten.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-28": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Oma und Opa als Babysitter“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Probleme, die dabei entstehen können.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-29": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Lernen mit kurzen Videos“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Schwächen dieser Methode.\n- Schlagen Sie sinnvolle Regeln vor.",
  },
  "schreiben-b2-1-30": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Reparieren statt wegwerfen“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum viele Menschen Geräte nicht reparieren lassen.\n- Nennen Sie Vorteile.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-31": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Musik bei der Arbeit“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Tätigkeiten, bei denen Musik eher stört.\n- Schlagen Sie sinnvolle Regeln vor.",
  },
  "schreiben-b2-1-32": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Fremdsprachen im Kindergarten“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum viele Eltern das wünschen.\n- Nennen Sie Nachteile.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-33": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Werbung für Kinder“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum Firmen sich an Kinder wenden.\n- Nennen Sie mögliche Folgen.\n- Schlagen Sie sinnvolle Regeln vor.",
  },
  "schreiben-b2-1-34": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Ein Jahr Pause nach der Schule“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum sich viele Schulabgänger das wünschen.\n- Nennen Sie Nachteile.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-35": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Zum Arbeiten ins Ausland“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum Menschen diesen Schritt wagen.\n- Nennen Sie Nachteile.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-36": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Sport in der Arbeitszeit“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum Firmen solche Angebote machen.\n- Nennen Sie Nachteile.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-37": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Kinder im Restaurant“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum manche Lokale keine Kinder zulassen.\n- Nennen Sie mögliche Folgen.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-38": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Bibliotheken von heute“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum manche Menschen sie für überflüssig halten.\n- Nennen Sie Vorteile.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-39": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Gärten für alle“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Schwierigkeiten, die auftreten können.\n- Schlagen Sie sinnvolle Regeln vor.",
  },
  "schreiben-b2-1-40": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Trinkgeld geben“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum viele Gäste Trinkgeld geben.\n- Nennen Sie Nachteile.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-41": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Fernbeziehungen“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Probleme, mit denen solche Paare leben müssen.\n- Nennen Sie Vorteile.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-42": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Gebrauchte Kleidung“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Gründe, warum manche Menschen keine gebrauchten Sachen tragen.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-43": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Leben ohne eigenes Auto“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Situationen, in denen ein Auto fehlt.\n- Nennen Sie Vorteile.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-44": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Ehrlichkeit bei Bewertungen“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum viele Menschen Bewertungen vertrauen.\n- Nennen Sie mögliche Folgen.\n- Schlagen Sie sinnvolle Regeln vor.",
  },
  "schreiben-b2-1-45": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Leben auf kleiner Fläche“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Menschen, für die das nicht geeignet ist.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-46": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Handys am Esstisch“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum viele ihr Gerät nicht weglegen.\n- Nennen Sie mögliche Folgen.\n- Schlagen Sie sinnvolle Regeln vor.",
  },
  "schreiben-b2-1-47": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Nachbarschaftshilfe per App“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Risiken.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-b2-1-48": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Prüfungen am Computer“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Vorteile.\n- Nennen Sie Nachteile für bestimmte Personen.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-1-49": {
    level: "B2", part: 1, minWords: 150, maxWords: 150, requiredWords: 75,
    task: "Sie schreiben einen Forumsbeitrag zum Thema „Alte Bräuche bewahren“.\n- Äußern Sie Ihre Meinung zu diesem Thema.\n- Nennen Sie Gründe, warum manche Bräuche verschwinden.\n- Nennen Sie mögliche Folgen.\n- Schlagen Sie eine Lösung vor.",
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
  "schreiben-b2-2-04": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten in einem Architekturbüro und haben für Mai Urlaub eingetragen. Nun möchten Sie ihn in den Juni verschieben. Schreiben Sie Ihrer Vorgesetzten, Frau Lindemann.\n- Bitten Sie um Verständnis für Ihre Situation.\n- Erklären Sie den Grund.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-05": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie teilen sich ein Büro mit fünf Kollegen und können sich wegen des Lärms kaum konzentrieren. Schreiben Sie Ihrem Abteilungsleiter, Herrn Seifert.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie, wie sich der Lärm auf Ihre Arbeit auswirkt.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-06": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten in einem Forschungsinstitut. Sie sollten bis Freitag einen Bericht abgeben, schaffen es aber nicht rechtzeitig. Schreiben Sie Ihrer Chefin, Frau Doktor Engelhardt.\n- Entschuldigen Sie sich.\n- Erklären Sie den Grund.\n- Beschreiben Sie, was bereits fertig ist.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-07": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten seit drei Jahren in einem Hotel und haben inzwischen mehr Aufgaben. Schreiben Sie dem Hoteldirektor, Herrn Falkenberg, und bitten Sie um ein Gespräch.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie, welche Aufgaben neu dazugekommen sind.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-08": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten in einer Druckerei. Durch Ihren Fehler hat ein Kunde zu wenige Einladungskarten bekommen. Schreiben Sie dem Kunden, Herrn Brückner.\n- Entschuldigen Sie sich.\n- Erklären Sie den Grund.\n- Zeigen Sie Verständnis für den Ärger des Kunden.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-09": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie möchten zwei Tage pro Woche von zu Hause arbeiten, weil Ihr Weg zur Arbeit sehr lang ist. Schreiben Sie Ihrer Teamleiterin, Frau Marquardt.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie, welche Aufgaben Sie zu Hause erledigen können.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-10": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "In Ihrer Arztpraxis wurde ein neues Computerprogramm eingeführt, das viele Fehler hat. Schreiben Sie dem Praxisleiter, Herrn Doktor Winkler.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Beschreiben Sie zwei Probleme mit dem Programm.\n- Erklären Sie, welche Folgen das für die Patienten hat.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-11": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten in einem Pflegeheim. Wegen einer Prüfung möchten Sie Ihre Schicht mit einem Kollegen tauschen. Schreiben Sie der Pflegedienstleiterin, Frau Rosenthal.\n- Bitten Sie um Verständnis für Ihre Situation.\n- Erklären Sie den Grund.\n- Beschreiben Sie, mit wem und wann Sie tauschen möchten.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-b2-2-12": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Ihr Praktikum in einem Museum ist zu Ende. Ihr Betreuer, Herr Althaus, hat Sie sehr unterstützt. Schreiben Sie ihm.\n- Bedanken Sie sich.\n- Beschreiben Sie, was Sie gelernt haben.\n- Erklären Sie, welche Pläne Sie jetzt haben.\n- Bitten Sie um ein Arbeitszeugnis.",
  },
  "schreiben-b2-2-13": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "In der Kantine Ihrer Firma gibt es fast nur Pommes und Fleisch. Schreiben Sie an die Leiterin der Personalabteilung, Frau Oberländer.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Beschreiben Sie, was Ihnen und Ihren Kollegen fehlt.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-14": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten in einer Möbelfirma und möchten zu einer Fachmesse nach Mailand fahren. Schreiben Sie Ihrem Chef, Herrn Stadler.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie, welchen Nutzen die Firma davon hat.\n- Zeigen Sie, dass Sie an die Kosten gedacht haben.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-15": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie besuchen einen Deutschkurs, der viel zu leicht für Sie ist. Schreiben Sie der Leiterin der Sprachschule, Frau Petersen.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Beschreiben Sie das Problem.\n- Erklären Sie, warum die Zeit für Sie knapp ist.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-16": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Der Spielplatz in Ihrer Straße ist verschmutzt und teilweise gefährlich. Schreiben Sie an die Stadtverwaltung, an Herrn Kleinschmidt.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie den Zustand des Platzes.\n- Erklären Sie, warum der Platz wichtig ist.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-17": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie haben zugesagt, auf dem Sommerfest Ihrer Firma eine Rede zu halten. Nun geht das nicht. Schreiben Sie der Organisatorin, Frau Wittmann.\n- Entschuldigen Sie sich.\n- Erklären Sie den Grund.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-18": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Vor dem Krankenhaus, in dem Sie arbeiten, gibt es kaum Platz für Fahrräder. Schreiben Sie dem Verwaltungsleiter, Herrn Overbeck.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie, welche Probleme dadurch entstehen.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-19": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie haben einen Arbeitsvertrag bekommen, aber einige Angaben stimmen nicht mit dem Gespräch überein. Schreiben Sie der Personalchefin, Frau Neuhaus.\n- Bedanken Sie sich.\n- Beschreiben Sie, was im Vertrag anders steht.\n- Zeigen Sie, dass Sie die Stelle weiterhin möchten.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-b2-2-20": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten in einer Steuerkanzlei und möchten einen Englischkurs machen, weil immer mehr Kunden kein Deutsch sprechen. Schreiben Sie dem Inhaber, Herrn Mahler.\n- Erklären Sie, warum Sie schreiben.\n- Nennen Sie ein Beispiel aus Ihrem Arbeitsalltag.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-21": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Vor Ihrem Wohnhaus wird im Winter nicht gestreut, und Ihre Nachbarin ist gestürzt. Schreiben Sie der Hausverwalterin, Frau Eckert.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie, was passiert ist.\n- Fragen Sie, wer für das Streuen zuständig ist.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-22": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "In der Bibliothek, in der Sie als Aushilfe arbeiten, beschweren sich viele Besucher über laute Gespräche. Schreiben Sie der Leiterin, Frau Sonntag.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie, was die Besucher stört.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-23": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Ihre Chefin, Frau Baumgart, hat Sie gebeten, das Betriebsfest zu organisieren. Es gibt aber noch offene Fragen. Schreiben Sie ihr.\n- Bedanken Sie sich.\n- Beschreiben Sie, was Sie bereits vorbereitet haben.\n- Fragen Sie nach dem Geld, das Ihnen zur Verfügung steht.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-24": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie sollten morgen für Ihre Firma nach Zürich fahren, sind aber krank geworden. Schreiben Sie Ihrem Vorgesetzten, Herrn Ritter.\n- Bitten Sie um Verständnis für Ihre Situation.\n- Erklären Sie den Grund.\n- Beschreiben Sie, was für die Reise schon vorbereitet ist.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-25": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie betreuen seit Jahren die Kindermannschaft eines Handballvereins, haben aber keine Zeit mehr. Schreiben Sie dem Vorsitzenden, Herrn Drechsler.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie den Grund.\n- Zeigen Sie, dass Ihnen die Kinder wichtig sind.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-26": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Neue Mitarbeiter in Ihrer Logistikfirma bekommen kaum Hilfe. Schreiben Sie der Betriebsleiterin, Frau Hagemann.\n- Erklären Sie, warum Sie schreiben.\n- Berichten Sie von Ihrem eigenen Anfang in der Firma.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-27": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "In der Behörde, in der Sie arbeiten, wird sehr viel Papier verbraucht. Schreiben Sie dem Amtsleiter, Herrn Vollmer.\n- Erklären Sie, warum Sie schreiben.\n- Nennen Sie ein Beispiel.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-28": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Ihre Tochter hat seit fünf Wochen keinen Mathematikunterricht, weil der Lehrer krank ist. Schreiben Sie der Schulleiterin, Frau Kessler.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie, warum Sie sich Sorgen machen.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-29": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie haben eine Ferienwohnung gemietet, die nicht dem Prospekt entsprach. Schreiben Sie dem Vermieter, Herrn Gerlach.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Beschreiben Sie, was anders war als im Prospekt.\n- Erklären Sie, welche Folgen das für Sie hat.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-30": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie unterrichten an einer Berufsschule und möchten mit Ihrer Klasse eine Schokoladenfabrik besuchen. Schreiben Sie dem Besucherservice, an Frau Lorenz.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie Ihre Gruppe.\n- Stellen Sie zwei Fragen zum Ablauf.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-31": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Ihr Sohn kommt in die Schule, und Sie möchten morgens später anfangen. Schreiben Sie Ihrem Chef in der Wäscherei, Herrn Böttcher.\n- Bitten Sie um Verständnis für Ihre Situation.\n- Erklären Sie den Grund.\n- Zeigen Sie, dass die Arbeit nicht darunter leidet.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-32": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Ihre Stromrechnung ist doppelt so hoch wie im letzten Jahr. Schreiben Sie dem Kundenberater der Stadtwerke, Herrn Hübner.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie, warum Ihnen die Rechnung falsch vorkommt.\n- Schlagen Sie vor, wie man die Sache klären kann.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-b2-2-33": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "In Ihrem Projektteam gibt es Streit über die Verteilung der Arbeit. Schreiben Sie der Projektleiterin, Frau Behrens.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie den Konflikt, ohne jemanden zu beleidigen.\n- Erklären Sie, welche Folgen er für das Projekt hat.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-34": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten in einem Kindergarten, in dem viele Spielsachen kaputt sind. Schreiben Sie der Trägerin der Einrichtung, Frau Steinbach.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie, was die Kinder am dringendsten brauchen.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-35": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten in einem Restaurant. Der Gemüselieferant kommt ständig zu spät. Schreiben Sie dem Geschäftsführer des Lieferanten, Herrn Kaminski.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Beschreiben Sie, was in letzter Zeit passiert ist.\n- Erklären Sie, welche Folgen das für Sie hat.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-b2-2-36": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Die Feuerwehr Ihres Ortes plant einen Tag der offenen Tür. Sie sind freiwilliges Mitglied und haben Ideen. Schreiben Sie dem Leiter, Herrn Schäfer.\n- Erklären Sie, warum Sie schreiben.\n- Stellen Sie zwei Ideen vor.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Bieten Sie Ihre Hilfe an.",
  },
  "schreiben-b2-2-37": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie bewerben sich um eine Stelle und möchten Ihren früheren Professor, Herrn Doktor Lindner, als Referenz angeben. Schreiben Sie ihm.\n- Erklären Sie, warum Sie schreiben.\n- Erinnern Sie ihn daran, woher er Sie kennt.\n- Beschreiben Sie die Stelle.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-b2-2-38": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie betreiben ein kleines Café. Vor der Tür wird seit Wochen gebaut, und die Gäste bleiben weg. Schreiben Sie dem Bauleiter, Herrn Petzold.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Beschreiben Sie, was Sie besonders stört.\n- Erklären Sie, welche Folgen das für Sie hat.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-39": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie studieren Biologie und möchten im Sommer ein Praktikum in einem Naturpark machen. Schreiben Sie der Leiterin, Frau Wolters.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie Ihre bisherigen Erfahrungen.\n- Schlagen Sie einen Zeitraum vor.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-b2-2-40": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie haben beim Amt wichtige Unterlagen abgegeben, die nun verschwunden sind. Schreiben Sie der zuständigen Mitarbeiterin, Frau Radke.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie, wann und wo Sie die Unterlagen abgegeben haben.\n- Erklären Sie, welche Folgen das für Sie hat.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-41": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Ihre Großmutter wurde in einem Krankenhaus sehr gut betreut. Schreiben Sie der Klinikleiterin, Frau Doktor Sievers.\n- Bedanken Sie sich.\n- Beschreiben Sie eine Situation, die Sie beeindruckt hat.\n- Nennen Sie etwas, was man noch verbessern könnte.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-42": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Das Schwimmbad schließt seit Kurzem schon um 18 Uhr. Für Berufstätige ist das ungünstig. Schreiben Sie dem Betreiber, Herrn Hoffmeister.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Erklären Sie, wen die neue Regelung besonders trifft.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-43": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten in einer Buchhandlung, in die immer weniger junge Leute kommen. Schreiben Sie der Inhaberin, Frau Wegmann.\n- Erklären Sie, warum Sie schreiben.\n- Stellen Sie Ihre Idee vor.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Erläutern Sie den Nutzen für beide Seiten.",
  },
  "schreiben-b2-2-44": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie bekommen auch abends und am Wochenende dienstliche Nachrichten. Schreiben Sie Ihrer Chefin in der Werbeagentur, Frau Tillmann.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie, welche Folgen das für Sie hat.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-45": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "In Ihrer Fabrik sollen die Pausen kürzer werden. Schreiben Sie der Vorsitzenden des Betriebsrats, Frau Schuster.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie, warum die Pausen wichtig sind.\n- Fragen Sie nach der rechtlichen Situation.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-46": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Ihr Nachbar Herr Imhoff hat sich beschwert, weil Sie auf dem Balkon grillen. Schreiben Sie ihm einen höflichen Brief.\n- Entschuldigen Sie sich.\n- Zeigen Sie Verständnis für seinen Ärger.\n- Erklären Sie Ihre Sicht.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-47": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie sind Elternvertreter in einer Grundschule. Viele Eltern verstehen bei den Treffen nur wenig Deutsch. Schreiben Sie dem Schulleiter, Herrn Wiesner.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie, was beim letzten Treffen passiert ist.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-48": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie sind vor vier Monaten ausgezogen und haben Ihre Kaution noch nicht zurückbekommen. Schreiben Sie Ihrem früheren Vermieter, Herrn Thoma.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Beschreiben Sie die Situation.\n- Erklären Sie, welche Folgen das für Sie hat.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-b2-2-49": {
    level: "B2", part: 2, minWords: 100, maxWords: 100, requiredWords: 50,
    task: "Sie arbeiten bei einem ambulanten Pflegedienst und besuchen Ihre Patienten mit dem eigenen Auto. Schreiben Sie der Geschäftsführerin, Frau Mertens.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie, welche Schwierigkeiten es gibt.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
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
  "schreiben-c1-1-04": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte die Vier-Tage-Woche bei vollem Lohn zur Regel werden?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Erläutern Sie, welche Branchen davon profitieren könnten.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-05": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte der Staat die Höhe der Mieten begrenzen?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Erläutern Sie, welche weiteren Maßnahmen sinnvoll wären.",
  },
  "schreiben-c1-1-06": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Soll der Staat stark gezuckerte Getränke durch eine Steuer verteuern?\n- Erläutern Sie, warum der hohe Zuckerkonsum problematisch ist.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-07": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten gedruckte Schulbücher vollständig durch digitale Medien ersetzt werden?\n- Nennen Sie Vorteile.\n- Nennen Sie Risiken.\n- Argumentieren Sie anhand eigener Lernerfahrungen.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-08": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Ist es noch vertretbar, für einen kurzen Urlaub zu fliegen?\n- Erläutern Sie, warum Kurzreisen mit dem Flugzeug so beliebt sind.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-09": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Tragen bekannte Persönlichkeiten eine besondere Verantwortung für ihr Verhalten?\n- Erläutern Sie, welchen Einfluss Prominente auf junge Menschen haben.\n- Nennen Sie Risiken.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-10": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten mehr Kameras an öffentlichen Orten installiert werden?\n- Nennen Sie Vorteile.\n- Nennen Sie Risiken.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-11": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Theater und Museen weiterhin mit öffentlichen Mitteln unterstützt werden?\n- Erläutern Sie, welche Aufgaben kulturelle Einrichtungen haben.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-12": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten alle jungen Menschen ein Jahr lang für die Gesellschaft arbeiten müssen?\n- Nennen Sie Vorteile.\n- Erläutern Sie, welche Schwierigkeiten bei der Umsetzung entstehen.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-13": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte jeder Mensch automatisch als Organspender gelten, solange er nicht widerspricht?\n- Erläutern Sie, warum es zu wenige Spenderorgane gibt.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-14": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Schaden englische Wörter der deutschen Sprache?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-15": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Beschäftigte gesetzlich verpflichtet sein, sich regelmäßig weiterzubilden?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Nennen Sie Vorteile.\n- Gehen Sie auf ein Gegenargument ein.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-16": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten beliebte Reiseziele die Zahl der Besucher begrenzen?\n- Erläutern Sie, wie Einheimische unter dem Massentourismus leiden.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-17": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Forscherinnen und Forscher sich stärker an öffentlichen Debatten beteiligen?\n- Erläutern Sie, warum manche Menschen der Wissenschaft misstrauen.\n- Nennen Sie Vorteile.\n- Nennen Sie Risiken.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-18": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Darf der Staat wichtige Aufgaben den Freiwilligen überlassen?\n- Erläutern Sie, was Menschen dazu bewegt, sich freiwillig zu engagieren.\n- Nennen Sie Risiken.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-19": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten selbstfahrende Autos den Menschen am Steuer eines Tages ganz ersetzen?\n- Nennen Sie Vorteile.\n- Erläutern Sie, welche rechtlichen und moralischen Fragen offen sind.\n- Gehen Sie auf ein Gegenargument ein.\n- Geben Sie einen Ausblick auf die Zukunft.",
  },
  "schreiben-c1-1-20": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Werden Kinder heute zu viel gelobt?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Nennen Sie Risiken.\n- Argumentieren Sie anhand eines Beispiels.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-21": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Bewerbungen künftig ohne Namen, Foto und Alter eingereicht werden?\n- Erläutern Sie, wie Vorurteile die Auswahl beeinflussen.\n- Nennen Sie Vorteile.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-22": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Haben wir verlernt, Stille auszuhalten?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Erläutern Sie, welche Wirkung Stille auf den Menschen haben kann.\n- Argumentieren Sie anhand eines Beispiels.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-23": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte man vor dem Kauf eines Hundes eine Prüfung ablegen müssen?\n- Erläutern Sie, welche Probleme durch unüberlegte Käufe entstehen.\n- Nennen Sie Vorteile.\n- Gehen Sie auf ein Gegenargument ein.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-24": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Kann ein von künstlicher Intelligenz erzeugtes Bild Kunst sein?\n- Erläutern Sie, was ein Kunstwerk Ihrer Meinung nach ausmacht.\n- Nennen Sie Risiken.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-25": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sind Versuche an Tieren für die medizinische Forschung noch zu rechtfertigen?\n- Erläutern Sie, wozu solche Versuche durchgeführt werden.\n- Gehen Sie auf ein Gegenargument ein.\n- Nennen Sie andere Möglichkeiten.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-26": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sind feste Quoten der richtige Weg zu mehr Gleichberechtigung?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Nennen Sie Vorteile.\n- Gehen Sie auf ein Gegenargument ein.\n- Erläutern Sie, welche weiteren Veränderungen notwendig sind.",
  },
  "schreiben-c1-1-27": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Was kann eine Gesellschaft gegen die Einsamkeit älterer Menschen unternehmen?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Erläutern Sie, welche Folgen Einsamkeit haben kann.\n- Argumentieren Sie anhand eines Beispiels.\n- Schlagen Sie konkrete Maßnahmen vor.",
  },
  "schreiben-c1-1-28": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Dialekte in Schule und Beruf mehr Platz bekommen?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Nennen Sie Vorteile.\n- Argumentieren Sie anhand eigener Erlebnisse mit Dialekten.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-29": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Straßen umbenannt werden, die nach historisch belasteten Personen heißen?\n- Erläutern Sie, warum Straßennamen mehr sind als eine Adresse.\n- Gehen Sie auf ein Gegenargument ein.\n- Nennen Sie andere Möglichkeiten.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-30": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Kann ein reines Online-Studium die Universität vor Ort ersetzen?\n- Nennen Sie Vorteile.\n- Nennen Sie Risiken.\n- Argumentieren Sie anhand eines Beispiels.\n- Geben Sie einen Ausblick auf die Zukunft.",
  },
  "schreiben-c1-1-31": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Müssen Anwohner den Bau von Windkraftanlagen hinnehmen?\n- Erläutern Sie, warum es Widerstand gegen Windräder gibt.\n- Gehen Sie auf ein Gegenargument ein.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-32": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte das Wahlalter bei allen Wahlen auf sechzehn Jahre gesenkt werden?\n- Nennen Sie Vorteile.\n- Gehen Sie auf ein Gegenargument ein.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, welche Voraussetzungen dafür erfüllt sein müssten.",
  },
  "schreiben-c1-1-33": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Verschärfen private Schulen die soziale Ungleichheit?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Erläutern Sie, welche Auswirkungen das auf staatliche Schulen hat.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-34": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Brauchen wir einen anderen Umgang mit Fehlern?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Nennen Sie mögliche Folgen.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, wie Betriebe und Schulen offener mit Fehlern umgehen könnten.",
  },
  "schreiben-c1-1-35": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte man im Internet nur noch unter seinem echten Namen schreiben dürfen?\n- Erläutern Sie, wie sich der Umgangston im Netz verändert hat.\n- Nennen Sie Vorteile.\n- Gehen Sie auf ein Gegenargument ein.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-36": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Supermärkte gesetzlich verpflichtet werden, unverkaufte Lebensmittel zu spenden?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Erläutern Sie, was jeder Einzelne beitragen kann.",
  },
  "schreiben-c1-1-37": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Muss das Rentenalter angesichts der steigenden Lebenserwartung weiter angehoben werden?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Gehen Sie auf ein Gegenargument ein.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, welche flexiblen Modelle denkbar wären.",
  },
  "schreiben-c1-1-38": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Können zufällig ausgewählte Bürgerräte die Demokratie stärken?\n- Erläutern Sie, warum sich viele Menschen von der Politik nicht vertreten fühlen.\n- Nennen Sie Vorteile.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-39": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Lohnt es sich für eine Stadt, Olympische Spiele auszurichten?\n- Nennen Sie Vorteile.\n- Nennen Sie Risiken.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, unter welchen Bedingungen Sie einer Bewerbung zustimmen würden.",
  },
  "schreiben-c1-1-40": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Gesundheitsdaten zentral gespeichert und der Forschung zur Verfügung gestellt werden?\n- Nennen Sie Vorteile.\n- Nennen Sie Risiken.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-41": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten zugewanderte Eltern mit ihren Kindern zu Hause Deutsch sprechen?\n- Erläutern Sie, warum diese Frage so emotional diskutiert wird.\n- Nennen Sie Vorteile.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-42": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Studieren in Deutschland zu viele junge Menschen?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Erläutern Sie, welche Folgen der Mangel an Handwerkern hat.\n- Argumentieren Sie anhand eines Beispiels.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-43": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte der Wasserverbrauch in trockenen Sommern begrenzt werden?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-44": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten soziale Netzwerke für Kinder unter sechzehn verboten werden?\n- Nennen Sie Risiken.\n- Gehen Sie auf ein Gegenargument ein.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-45": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Macht weniger Besitz glücklicher?\n- Erklären Sie die Ursachen dieser Entwicklung.\n- Nennen Sie Vorteile.\n- Gehen Sie auf ein Gegenargument ein.\n- Argumentieren Sie anhand eines Beispiels.",
  },
  "schreiben-c1-1-46": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sind kostenlose Internetdienste in Wahrheit zu teuer?\n- Erläutern Sie, wie kostenlose Dienste Geld verdienen.\n- Nennen Sie Risiken.\n- Gehen Sie auf ein Gegenargument ein.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-47": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Schülerinnen und Schüler noch jahrhundertealte Literatur lesen?\n- Erläutern Sie, warum viele Jugendliche ältere Texte ablehnen.\n- Nennen Sie Vorteile.\n- Argumentieren Sie anhand eines Beispiels.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-48": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sagt das Wirtschaftswachstum etwas über das Wohlergehen der Menschen aus?\n- Erläutern Sie, was bei der üblichen Berechnung unberücksichtigt bleibt.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Nennen Sie andere Möglichkeiten.",
  },
  "schreiben-c1-1-49": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sind die hohen Ausgaben für die Raumfahrt gerechtfertigt?\n- Nennen Sie Vorteile.\n- Gehen Sie auf ein Gegenargument ein.\n- Nehmen Sie Stellung zu privaten Unternehmen in der Raumfahrt.\n- Geben Sie einen Ausblick auf die Zukunft.",
  },
  "schreiben-c1-1-50": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Müssen nachträglich veränderte Fotos in der Werbung gekennzeichnet werden?\n- Erläutern Sie, welche Wirkung solche Bilder haben.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-51": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte der Staat Menschen stärker ermutigen, ein eigenes Unternehmen zu gründen?\n- Erläutern Sie, was viele Menschen von einer Gründung abhält.\n- Nennen Sie Risiken.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-52": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten in Städten Parkplätze in Grünflächen umgewandelt werden?\n- Nennen Sie Vorteile.\n- Gehen Sie auf ein Gegenargument ein.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, wie ein fairer Kompromiss aussehen könnte.",
  },
  "schreiben-c1-1-53": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Wie lässt sich Kinderarmut in wohlhabenden Gesellschaften wirksam bekämpfen?\n- Erläutern Sie, woran man Kinderarmut im Alltag erkennt.\n- Nennen Sie mögliche Folgen.\n- Gehen Sie auf ein Gegenargument ein.\n- Schlagen Sie konkrete Schritte vor.",
  },
  "schreiben-c1-1-54": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Patente auf lebenswichtige Arzneimittel zeitweise aufgehoben werden können?\n- Erläutern Sie, wozu Patente dienen.\n- Gehen Sie auf ein Gegenargument ein.\n- Argumentieren Sie anhand eines Beispiels.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
  },
  "schreiben-c1-1-55": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Dürfen Programme über Kredite, Stellen oder Strafen entscheiden?\n- Nennen Sie Vorteile.\n- Nennen Sie Risiken.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie, welche Regeln sinnvoll wären.",
  },
  "schreiben-c1-1-56": {
    level: "C1", part: 1, minWords: 230, maxWords: 230, requiredWords: 115,
    task: "Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Darf man über alles lachen?\n- Erläutern Sie, welche Funktion Humor in einer Gesellschaft erfüllt.\n- Argumentieren Sie anhand eines Beispiels.\n- Gehen Sie auf ein Gegenargument ein.\n- Äußern Sie Ihre Meinung zu diesem Thema.",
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
  "schreiben-c1-2-04": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie arbeiten als freie Übersetzerin oder freier Übersetzer. Ein guter Kunde, Herr Dorn, bietet Ihnen einen eiligen Auftrag an, den Sie nicht annehmen können. Schreiben Sie ihm.\n- Bedanken Sie sich.\n- Erklären Sie den Grund.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-05": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie haben eine schriftliche Beurteilung Ihrer Arbeit erhalten, die Sie teilweise ungerecht finden. Schreiben Sie der Personalleiterin, Frau Eisenberg.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Erklären Sie, mit welchem Punkt Sie nicht einverstanden sind.\n- Argumentieren Sie anhand eines Beispiels.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-06": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "An Ihrer Schule streiten sich zwei Gruppen von Lehrkräften über den Umgang mit Handys. Schreiben Sie dem Direktor, Herrn Falk.\n- Erklären Sie, warum Sie schreiben.\n- Stellen Sie beide Standpunkte sachlich dar.\n- Beschreiben Sie die Folgen für die Schüler.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-07": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "In Ihrem Schlafzimmer hat sich Schimmel gebildet, und die Vermieterin, Frau Tresser, reagiert nicht. Schreiben Sie ihr.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie den Schaden und was Sie bisher unternommen haben.\n- Erklären Sie, welche Folgen das für Sie hat.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-08": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie organisieren die Vortragsreihe eines Kulturvereins und möchten die Historikerin Frau Doktor Amsel als Rednerin gewinnen. Schreiben Sie ihr.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie, warum gerade diese Rednerin für Sie interessant ist.\n- Informieren Sie über Termin, Ort und Honorar.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-c1-2-09": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ihre Bildungsreise nach Prag wurde anders durchgeführt als angekündigt. Schreiben Sie dem Kundendienstleiter, Herrn Ostermann.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Beschreiben Sie zwei wesentliche Abweichungen vom Programm.\n- Erklären Sie, welche Folgen das für Sie hat.\n- Schlagen Sie eine Lösung vor.",
  },
  "schreiben-c1-2-10": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie schreiben eine Masterarbeit und brauchen wegen einer Erkrankung mehr Zeit. Schreiben Sie dem Vorsitzenden des Prüfungsausschusses, Herrn Professor Gerstner.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie den Grund.\n- Beschreiben Sie den aktuellen Stand der Arbeit.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-11": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Die Stadt will die Unterstützung für Ihren Chor streichen. Schreiben Sie der Leiterin des Kulturamts, Frau Hennig.\n- Erklären Sie, warum Sie schreiben.\n- Erläutern Sie, was der Chor für die Stadt leistet.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-12": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Eine Autowerkstatt berechnet Ihnen Arbeiten, die Sie nicht in Auftrag gegeben haben. Schreiben Sie dem Inhaber, Herrn Krumm.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Erklären Sie, welche Punkte der Rechnung nicht stimmen.\n- Verweisen Sie auf das, was vereinbart war.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-13": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "In Ihrer Abteilung wird die Stelle der Teamleitung frei. Sie möchten sich dafür empfehlen. Schreiben Sie der Bereichsleiterin, Frau Doktor Kern.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie, was Sie für die Aufgabe qualifiziert.\n- Skizzieren Sie eine Idee für das Team.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-c1-2-14": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Durch Ihr Versehen wurde eine Mitgliederliste mit Adressen an Außenstehende verschickt. Schreiben Sie dem Vereinsvorsitzenden, Herrn Mattern.\n- Entschuldigen Sie sich.\n- Schildern Sie, wie es dazu gekommen ist.\n- Erklären Sie, was Sie bereits unternommen haben.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-15": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ihr kleiner Verlag möchte den Vertrag mit einer Druckerei nicht verlängern. Schreiben Sie der Geschäftsführerin der Druckerei, Frau Albers.\n- Bedanken Sie sich.\n- Erklären Sie den Grund.\n- Zeigen Sie, dass Ihnen die Entscheidung schwerfällt.\n- Machen Sie einen Vorschlag für die Zeit bis zum Vertragsende.",
  },
  "schreiben-c1-2-16": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Die Volkshochschule, an der Sie unterrichten, ist für Menschen im Rollstuhl nicht zugänglich. Schreiben Sie dem Leiter, Herrn Sandmann.\n- Erklären Sie, warum Sie schreiben.\n- Schildern Sie einen konkreten Fall.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-17": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "In der Firmenzeitung wird ein Projekt gelobt, das hauptsächlich Ihre Kollegin entwickelt hat. Genannt werden nur Sie. Schreiben Sie dem Redaktionsleiter, Herrn Ullmann.\n- Bedanken Sie sich.\n- Stellen Sie richtig, wer woran gearbeitet hat.\n- Erklären Sie, warum Ihnen die Korrektur wichtig ist.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-18": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie möchten einen Schüleraustausch zwischen Ihrer Schule in Tunis und einem Gymnasium in Lübeck aufbauen. Schreiben Sie der dortigen Schulleiterin, Frau Petersdorf.\n- Erklären Sie, warum Sie schreiben.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Machen Sie einen Vorschlag für den Anfang.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-c1-2-19": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Unter Ihrem Fenster hat ein Restaurant bis nach Mitternacht Tische im Freien. Schreiben Sie der Wirtin, Frau Castell.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Beschreiben Sie, wodurch Sie gestört werden.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-20": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie renovieren ein altes Haus und haben unter der Farbe Wandmalereien entdeckt. Schreiben Sie der Restauratorin Frau Lindwurm.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie Ihre Entdeckung.\n- Stellen Sie zwei konkrete Fragen.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-c1-2-21": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ihre Tischlerei kann eine Einbauküche nicht rechtzeitig liefern. Schreiben Sie dem Kunden, Herrn Rautenberg.\n- Entschuldigen Sie sich.\n- Erklären Sie den Grund.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-22": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Seit Monaten bekommen Sie von Ihrem Betreuer keine Rückmeldung zu Ihrer Doktorarbeit. Schreiben Sie der Leiterin des Graduiertenzentrums, Frau Doktor Vogler.\n- Erklären Sie, warum Sie schreiben.\n- Erläutern Sie, wie sich die Situation auf Ihre Arbeit auswirkt.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-23": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "In dem Krankenhaus, in dem Sie arbeiten, kündigen viele neue Pflegekräfte schon nach kurzer Zeit. Schreiben Sie der Pflegedirektorin, Frau Matthiesen.\n- Erklären Sie, warum Sie schreiben.\n- Nennen Sie die Gründe, die Ihnen bekannt sind.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-24": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie haben auf einem Flohmarkt ein Gemälde gekauft und erfahren, dass es einem Museum gestohlen wurde. Schreiben Sie der Direktorin, Frau Steglitz.\n- Erklären Sie, warum Sie schreiben.\n- Schildern Sie, wie Sie zu dem Bild gekommen sind.\n- Erklären Sie, woran Sie die Herkunft erkannt haben.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-25": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ihre Firma will alle Beschäftigten an fünf Tagen ins Büro zurückholen. Sie vertreten Ihre Abteilung. Schreiben Sie dem Geschäftsführer, Herrn Landgraf.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Argumentieren Sie anhand eines Beispiels.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-26": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ihre Hausarbeit an der Universität wurde schlecht bewertet, und die Begründung überzeugt Sie nicht. Schreiben Sie der Dozentin, Frau Doktor Imhof.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Räumen Sie eine eigene Schwäche ein.\n- Erklären Sie, welche Begründung Sie nicht überzeugt.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-27": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ihr Antrag auf Anerkennung Ihres Berufsabschlusses wurde abgelehnt. Schreiben Sie dem zuständigen Referatsleiter, Herrn Bachmann.\n- Erklären Sie, warum Sie schreiben.\n- Begründen Sie, warum Sie die Entscheidung für falsch halten.\n- Schlagen Sie einen Weg vor, die fehlenden Nachweise zu erbringen.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-c1-2-28": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Die Firma, bei der Sie arbeiten, plant eine Werbung, die ältere Menschen lächerlich macht. Schreiben Sie der Marketingleiterin, Frau Sperling.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Erklären Sie, was Sie an der Werbung stört.\n- Weisen Sie auf mögliche Folgen für die Firma hin.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-29": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie koordinieren Freiwillige in einer Kleiderkammer, die überlastet sind. Schreiben Sie dem Vorsitzenden des Trägervereins, Herrn Pastor Lüders.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie die Lage der Freiwilligen.\n- Erklären Sie, was ohne Veränderungen passieren würde.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-30": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ihr Unternehmen zieht an den Stadtrand. Viele Kollegen sind beunruhigt. Schreiben Sie als Teamsprecher der Leiterin der Verwaltung, Frau Hollmann.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Geben Sie die Sorgen der Belegschaft wieder.\n- Stellen Sie zwei Fragen zur Planung.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-31": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "An einer Kreuzung nahe einer Grundschule kommt es immer wieder zu Unfällen. Schreiben Sie dem Verkehrsdezernenten, Herrn Asmus.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie die Gefahr anhand konkreter Beobachtungen.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-32": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ihre Vorgesetzte, Frau Doktor Winter, bietet Ihnen die Leitung einer Filiale in Rostock an. Sie möchten nicht annehmen. Schreiben Sie ihr.\n- Bedanken Sie sich.\n- Erklären Sie den Grund.\n- Zeigen Sie, dass Sie weiterhin gern für die Firma arbeiten.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-33": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie leiten ein kleines Hotel. Eine Gästin, Frau Hallstein, hat sich über Sauberkeit und Personal beschwert, größtenteils zu Recht. Schreiben Sie ihr.\n- Entschuldigen Sie sich.\n- Gehen Sie auf die einzelnen Kritikpunkte ein.\n- Erklären Sie, was Sie bereits geändert haben.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-34": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie arbeiten an einem Projekt über Olivenbäume und Trockenheit und suchen ein Labor als Partner. Schreiben Sie der Institutsleiterin, Frau Professorin Eichler.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie das Projekt in wenigen Sätzen.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-c1-2-35": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie sind Mitglied einer Bürgerinitiative, deren Ton Ihnen zu aggressiv geworden ist. Schreiben Sie der Sprecherin, Frau Ruprecht.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Begründen Sie, warum Sie Ihre Mitarbeit beenden.\n- Machen Sie deutlich, dass Sie das Ziel weiterhin unterstützen.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-36": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie haben für eine Agentur Fotos gemacht. Trotz einer Mahnung wurde Ihre Rechnung nicht bezahlt. Schreiben Sie dem Inhaber, Herrn Tesche.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Fassen Sie die bisherigen Ereignisse zusammen.\n- Erklären Sie, welche Folgen das für Sie hat.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-37": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "In Ihrer Behörde häufen sich Konflikte mit verärgerten Bürgern. Schreiben Sie der Amtsleiterin, Frau Doktor Seidel.\n- Erklären Sie, warum Sie schreiben.\n- Nennen Sie ein Beispiel.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-38": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie leiten ein kleines Festival. Ein bereits ausverkauftes Konzert muss ausfallen. Schreiben Sie der wichtigsten Förderin, Frau Baronin Hohenfels.\n- Entschuldigen Sie sich.\n- Erklären Sie den Grund.\n- Erklären Sie, was mit den verkauften Karten geschieht.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-39": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie leiten eine Abteilung und möchten künftig nur noch vier Tage arbeiten. Schreiben Sie dem Vorstand, Herrn Doktor Behrendt.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie den Grund.\n- Entkräften Sie mögliche Bedenken.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-40": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Eine alte Schmiede in Ihrem Dorf soll für einen Parkplatz abgerissen werden. Schreiben Sie der Leiterin der Denkmalbehörde, Frau Doktor Ziegler.\n- Erklären Sie, warum Sie schreiben.\n- Erläutern Sie die Bedeutung des Gebäudes.\n- Gehen Sie auf die Argumente der Gemeinde ein.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-41": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Eine begabte Schülerin aus Ihrer Klasse kann sich das Musikinternat nicht leisten. Schreiben Sie der Vorsitzenden einer Stiftung, Frau von Rehden.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie die Fähigkeiten der Schülerin.\n- Schildern Sie ihre familiäre Situation mit Taktgefühl.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-c1-2-42": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Eine Zeitung hat über Ihr Restaurant falsche Behauptungen veröffentlicht. Schreiben Sie dem Chefredakteur, Herrn Merten.\n- Erklären Sie, warum Sie schreiben.\n- Stellen Sie die Tatsachen richtig.\n- Erklären Sie, welche Folgen das für Sie hat.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-43": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ihr kleiner Blumenladen kann eine Rate des Kredits nicht pünktlich zahlen. Schreiben Sie dem Kundenberater der Bank, Herrn Seidler.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie den Grund.\n- Zeigen Sie, dass sich die Lage bald bessern wird.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-44": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie möchten in Ihrem Stadtteil einen Ort einrichten, an dem man Werkzeug leihen kann. Schreiben Sie dem Leiter des Bürgerhauses, Herrn Kuhnert.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie, wie das Angebot organisiert werden soll.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-c1-2-45": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ihr Lieferant für Stoffe lässt seine Ware offenbar unter schlechten Bedingungen herstellen. Schreiben Sie dem Exportleiter, Herrn Doktor Falkner.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Nennen Sie die Vorwürfe und Ihre Quelle.\n- Machen Sie Ihre Haltung deutlich.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-46": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Der Inhaber der Bäckerei, in der Sie arbeiten, Herr Kleiber, geht in Rente und hat keinen Nachfolger. Sie möchten den Betrieb übernehmen. Schreiben Sie ihm.\n- Bedanken Sie sich.\n- Erklären Sie, warum Sie den Betrieb übernehmen möchten.\n- Skizzieren Sie, wie die Übergabe ablaufen könnte.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-c1-2-47": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Nach dem Stadtfest lagen überall Plastikbecher. Sie sind in einer Umweltgruppe aktiv. Schreiben Sie der Organisatorin, Frau Lemke.\n- Beginnen Sie höflich, indem Sie etwas Positives nennen.\n- Beschreiben Sie das Ausmaß des Problems.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-48": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Im Krankenhaus, in dem Sie arbeiten, übersetzen oft Kinder für ihre Eltern. Schreiben Sie dem ärztlichen Direktor, Herrn Professor Stein.\n- Erklären Sie, warum Sie schreiben.\n- Nennen Sie ein Beispiel.\n- Nennen Sie mögliche Folgen.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-49": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ein Schüler Ihrer Berufsschule soll abgeschoben werden. Schreiben Sie der Vorsitzenden der Härtefallkommission, Frau Doktor Reimann.\n- Erklären Sie, warum Sie schreiben.\n- Beschreiben Sie, wie sich der Schüler entwickelt hat.\n- Erklären Sie, welche Folgen eine Abschiebung hätte.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-50": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ein direktes Gespräch mit einem Kollegen, der ständig laut telefoniert und andere unterbricht, blieb erfolglos. Schreiben Sie Ihrer Vorgesetzten, Frau Adler.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie, was Sie bereits versucht haben.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-51": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie wohnen in einem Haus mit vierzig Eigentumswohnungen und schlagen eine Solaranlage auf dem Dach vor. Schreiben Sie dem Verwalter, Herrn Reichelt.\n- Erklären Sie, warum Sie schreiben.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Gehen Sie auf die Bedenken einiger Eigentümer ein.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-52": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie waren drei Jahre lang Elternsprecher und möchten das Amt vorzeitig abgeben. Schreiben Sie der Schulleiterin, Frau Doktor Thielen.\n- Bedanken Sie sich.\n- Erklären Sie den Grund.\n- Sprechen Sie ein Thema an, das noch offen ist.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-53": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie haben eine einfache App entwickelt, die ältere Menschen an Medikamente erinnert. Schreiben Sie der Leiterin eines Seniorenheims, Frau Wiegand.\n- Erklären Sie, warum Sie schreiben.\n- Erläutern Sie den Nutzen für beide Seiten.\n- Entkräften Sie Bedenken zum Datenschutz.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-c1-2-54": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Ihre Firma will Sie gegen Ihren Willen in eine andere Abteilung versetzen. Schreiben Sie dem Personalchef, Herrn Doktor Zeller.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie, welche Nachteile die Versetzung hätte.\n- Zeigen Sie Verständnis für die Situation der anderen Seite.\n- Machen Sie einen Vorschlag.",
  },
  "schreiben-c1-2-55": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie forschen über tunesische Arbeiter im Ruhrgebiet und möchten das Archiv einer Zeche nutzen, das nicht öffentlich ist. Schreiben Sie dem Archivleiter, Herrn Doktor Wessling.\n- Erklären Sie, warum Sie schreiben.\n- Erklären Sie, welche Unterlagen Sie einsehen möchten.\n- Sichern Sie den Schutz persönlicher Daten zu.\n- Bitten Sie um eine Rückmeldung.",
  },
  "schreiben-c1-2-56": {
    level: "C1", part: 2, minWords: 120, maxWords: 120, requiredWords: 60,
    task: "Sie verlassen nach zwanzig Jahren Ihre Firma. Schreiben Sie der Gründerin, Frau Doktor Hellmer.\n- Bedanken Sie sich.\n- Erinnern Sie an ein gemeinsames Erlebnis.\n- Äußern Sie taktvoll eine Kritik.\n- Machen Sie einen Vorschlag.",
  },
};
