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
