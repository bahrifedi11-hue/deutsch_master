import '../../models/reading.dart';
import 'b2_short_readings.dart';

/// نصوص القراءة لمستوى B2 بترتيب الدروس: 20 نص طويل من الأقصر للأطول، وبيناتهم
/// الـ78 القصار متاع كل نهار (`b2_short_readings.dart`).
/// محتوى أصلي، والأسماء والأماكن خيالية.
const b2Readings = <ReadingPassage>[
  b2Reading21,
  b2Reading22,
  b2Reading23,
  b2Reading24,
  ReadingPassage(
    id: 'b2-reading-01',
    levelCode: 'B2',
    afterLessonId: 'b2-02-causal-clauses',
    title: 'Der letzte Laden von Moorbach',
    titleTranslation: 'آخر دكّان في موربَخ',
    text: 'Als Paula Kern nach Moorbach zog, hielten ihre Freunde sie für verrückt. Die Landflucht hatte aus dem Dorf in den letzten Jahrzehnten einen stillen Ort gemacht. Zuerst schloss die Schule, dann der Arzt, und die Abwanderung der Jungen nahm kein Ende. In jeder zweiten Straße sah man Leerstand. „Solange es keinen Laden gibt, kommt niemand“, sagten die einen. „Solange niemand kommt, gibt es keinen Laden“, sagten die anderen. So kann ein Dorf langsam veröden.\n\nPaula kam aus einem Ballungsraum mit drei Millionen Menschen. Ihr Alltag dort war hektisch: Sooft sie aus der U-Bahn stieg, musste sie rennen. Einmal hatte sie ausgerechnet, wie viele Stunden sie im Stau verbrachte, und das Ergebnis war eine schreckliche Zeitverschwendung. Dazu kam der Wohnungsmangel, denn die Verstädterung macht jede freie Wohnung teuer. „Was nützt mir die beste Infrastruktur“, fragte sie sich, „wenn ich nie Zeit habe?“\n\nIn Moorbach mietete sie die alte Bäckerei, zunächst nur vorübergehend, für einen Zeitraum von sechs Monaten. Sie verkaufte Brot, Seife und Briefmarken, nämlich alles, was zur Grundversorgung gehört. Zeitgleich stellte sie zwei Tische ans Fenster. „Sobald der Kaffee fertig ist, darf man hier sitzen und trödeln“, stand auf einem Schild. Die Leute lachten, zumal in Moorbach vorher niemand Zeit zum Sitzen hatte. Aber sie kamen.\n\nDer neue Rhythmus gefiel ihr. Wenn die Lieferung sich verspäten sollte, wartete man eben. Diese Gelassenheit musste Paula erst lernen. Heute ist aus dem Versuch etwas geworden, das dauerhaft bleibt. Die Gegend ist immer noch dünn besiedelt, aber seit einem Jahr gibt es wieder Zuzug: Eine Familie aus der Stadt will sich niederlassen, und ein Arzt hat angerufen. „Er wollte die Entscheidung noch aufschieben“, erzählt Paula. „Da habe ich ihm ein Brot geschickt.“ Lebensqualität, sagt sie, sei für jeden etwas anderes. Für sie ist es der Moment am Morgen, wenn die Tür klingelt und die Hektik der Stadt sehr weit weg ist.',
    questions: [
      ReadingChoice(
        question: 'Warum verließ Paula die Stadt?',
        options: [
          'Sie hatte ihre Arbeit verloren.',
          'Sie hatte dort zu wenig Zeit.',
          'Sie wollte Bäckerin lernen.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was macht Paulas Laden besonders?',
        options: [
          'Man kann dort in Ruhe sitzen.',
          'Man kann dort wohnen.',
          'Man bekommt alles kostenlos.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Paula wollte zuerst nur ein halbes Jahr bleiben.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'In Moorbach gibt es heute noch immer keinen einzigen neuen Bewohner.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Paula schickte dem Arzt ein Brot.',
        answer: true,
      ),
    ],
  ),
  b2Reading25,
  b2Reading26,
  b2Reading27,
  b2Reading28,
  b2Reading29,
  b2Reading30,
  ReadingPassage(
    id: 'b2-reading-02',
    levelCode: 'B2',
    afterLessonId: 'b2-05-conditional-clauses',
    title: 'Oma Trude und der wackelnde Stuhl',
    titleTranslation: 'الجدّة ترودِه والكرسي المهتزّ',
    text: 'Es begann mit einem Werbespot. Darin saß ein junger Mann auf einem Stuhl und strahlte, als hätte er im Lotto gewonnen. „Sitzen Sie noch, oder leben Sie schon?“, hieß der Slogan. Die Zielgruppe war klar: Menschen unter dreißig. Meine Großmutter Trude ist 84, rüstig und lässt sich normalerweise von keiner Werbekampagne beeinflussen. Dennoch bestellte sie den Stuhl. „Der Mann sah nett aus“, sagte sie. Mehr Gründe brauchte die Kaufentscheidung nicht.\n\nDer Stuhl kam, und der Stuhl wackelte. Firmen werben gern mit großen Worten, und manche übertreiben dabei. „Altersgerecht“ stand in der Anzeige. Das war irreführend, jedoch nicht verboten. Trude setzte sich trotzdem, und zwar genau einmal. Dabei fiel die Lampe ihrer Nachbarin um, eine Lampe mit einem berühmten Markennamen. „Der Markenname allein kostet zweihundert Euro“, klagte die Nachbarin.\n\nZum Glück hat Trude eine Haftpflichtversicherung. „Angenommen, ich mache etwas kaputt“, hatte sie vor Jahren gesagt, „wer soll dann haften? Von meiner kleinen Rente?“ Altersarmut kennt sie nämlich aus der Familie. Nun war der Versicherungsfall da. Allerdings las der Mann am Telefon ihr eine Klausel vor: Die Haftung gelte nur, sofern der Stuhl richtig montiert worden sei, es sei denn, es liege ein Fehler der Firma vor. „Steht das im Kleingedruckten?“, fragte sie. „Das Kleingedruckte habe ich mit der Lupe gelesen. Da steht es nicht.“ Der Mann schwieg. Schadenersatz bekam die Nachbarin eine Woche später. Der Beitragssatz und die Vertragslaufzeit blieben gleich.\n\nIn unserer Großfamilie wird die Geschichte seitdem gern erzählt. Der Nachwuchs lacht am lautesten. Mein Vater findet, man solle in ihrem Alter nicht mehr im Internet kaufen, wohingegen meine Schwester das ganz zeitgemäß findet. Einen Generationenkonflikt würde ich es nicht nennen, eine Kluft auch nicht. Trude hat einfach eine andere Wertvorstellung: Im Gegensatz zu uns wirft sie nichts weg. „Die Lebenserwartung eines Stuhls“, sagt sie, „ist höher als meine, vorausgesetzt, man repariert ihn.“\n\nAlso hat sie ein Stück Karton unter das kurze Bein geschoben. Im Ruhestand habe man ja Zeit für solche Dinge. Manche Tricks muss man überliefern, wohl auch diesen. „Lasst euch nicht verlocken von allem, was sie euch anpreisen“, sagt sie den Enkeln. „Und denkt daran: Man kann vieles versichern, den Humor hingegen nicht. Den kann keine Versicherung abdecken.“ Dann lehnt sie sich zurück und strahlt wie der Mann im Fernsehen.',
    questions: [
      ReadingChoice(
        question: 'Warum kaufte Trude den Stuhl?',
        options: [
          'Ihr alter Stuhl war kaputt.',
          'Ihre Enkel wollten ihn haben.',
          'Der Mann in der Werbung gefiel ihr.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was ging kaputt?',
        options: ['ein Fenster', 'Trudes Brille', 'eine Lampe'],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was machte Trude am Ende mit dem Stuhl?',
        options: [
          'Sie warf ihn weg.',
          'Sie schickte ihn zurück.',
          'Sie reparierte ihn einfach selbst.',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Die Nachbarin bekam kein Geld.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Trude hatte den Vertrag genau gelesen.',
        answer: true,
      ),
    ],
  ),
  b2Reading31,
  b2Reading32,
  b2Reading33,
  b2Reading34,
  b2Reading35,
  b2Reading36,
  ReadingPassage(
    id: 'b2-reading-03',
    levelCode: 'B2',
    afterLessonId: 'b2-08-lassen-sich',
    title: 'Eine Nacht mit Pfleger Robo',
    titleTranslation: 'ليلة مع الممرّض روبو',
    text: 'Vor dem Eingriff hatte ich keine Angst. Der Befund war klar, die Diagnose auch: eine kleine Sache am Knie, chronisch, aber nicht gefährlich. Mein Facharzt meinte, das könne man ambulant machen. Leider kam nach der Narkose eine Nebenwirkung: Mir war schrecklich übel. Also blieb ich stationär, eine Nacht lang, Zimmer 12.\n\nUm zehn ging die Tür auf, und herein rollte ein Kasten mit zwei blauen Augen. „Guten Abend, ich bin Robo“, sagte der Kasten. „Darf ich Ihre Schmerzen lindern?“ Das Krankenhaus testete ihn seit März. Man wollte einfache Aufgaben automatisieren, um die Pfleger zu entlasten. Robo war mit allen Zimmern vernetzt. Ein Sensor an seinem Kopf merkte, ob ein Patient wach war. Steuern konnte man ihn mit der Stimme, mit einer Fernbedienung oder über eine Benutzeroberfläche, die so einfach war, dass sogar mein Zimmernachbar, Herr Quade, sie verstand. Die Vernetzung, erklärte Robo stolz, sei sein größter Vorteil. Um den Datenschutz müssten wir uns keine Sorgen machen, denn er würde alles verschlüsseln. Diagnostizieren dürfe er nicht, das sei Sache der Ärzte.\n\n„Ist er steuerbar, wenn er spinnt?“, fragte Herr Quade. Die Frage war gut. Kurz nach Mitternacht versagte nämlich die Steuerung. Robo hielt den Feuerlöscher neben dem Notausgang für einen Patienten. Er deckte ihn mit großer Sorgfalt zu und wünschte ihm gute Genesung. Dann las er ihm den Krankheitsverlauf von Herrn Quade vor, laut und deutlich, der ganze Flur hörte mit.\n\nSchwester Ilka kam angerannt. Ihre Anweisung war kurz: „Aus!“ Doch Robo hörte nicht. „Zuwiderhandlung“, murmelte er, „bitte tragen Sie Schutzkleidung.“ Beim Thema Arbeitsschutz war er offenbar gut programmiert. In seinem Kopf mischten sich die Regeln der Unfallverhütung mit denen für das ganze Betriebsgelände. „Wer ist hier eigentlich für die Aufsicht zuständig?“, rief Herr Quade. „Es ist doch fahrlässig, so etwas allein herumfahren zu lassen!“ Ilka zog unverzüglich den Stecker. Es wurde still.\n\nAm Morgen kam der Techniker, um den Fehler zu beheben. „Die Technik ist noch nicht ausgereift“, gab er zu, „aber jedes Teil ist austauschbar.“ Solche Pannen seien vermeidbar, wenn man Robo nachts beaufsichtigen würde. „Dann braucht er also einen Pfleger“, sagte Ilka trocken. Sie prüfte sorgfältig meinen Verband. „Und wer soll mich nachts anweisen, Pause zu machen?“\n\nIch durfte nach Hause gehen. Zu Hause soll ich in Ruhe genesen und nächstes Jahr zur Vorsorgeuntersuchung kommen. An der Tür von Zimmer 12 drehte ich mich noch einmal um. Der Feuerlöscher war noch immer zugedeckt. Niemand hatte ihn geweckt.',
    questions: [
      ReadingChoice(
        question: 'Warum blieb der Erzähler über Nacht?',
        options: [
          'Ihm war schlecht.',
          'Er hatte Angst vor der Operation.',
          'Es fuhr kein Bus mehr.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was machte Robo mit dem Feuerlöscher?',
        options: [
          'Er löschte ein Feuer.',
          'Er behandelte ihn wie einen Kranken.',
          'Er warf ihn aus dem Fenster.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Wie hielt Ilka den Roboter an?',
        options: [
          'Sie zog den Stecker heraus.',
          'Sie benutzte die Fernbedienung.',
          'Sie rief die Polizei.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Der Roboter las private Informationen laut vor.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Der Techniker sagte, der Roboter sei perfekt.',
        answer: false,
      ),
    ],
  ),
  b2Reading37,
  b2Reading38,
  b2Reading39,
  b2Reading40,
  b2Reading41,
  b2Reading42,
  ReadingPassage(
    id: 'b2-reading-04',
    levelCode: 'B2',
    afterLessonId: 'b2-11-konjunktiv-one-present',
    title: 'Die Möwe von Seite eins',
    titleTranslation: 'نورس الصفحة الأولى',
    text: 'Das Sommerfest in Klippstadt gilt als das älteste Festival der Küste. Vom Rathaus bis zum Hafen fährt ein Umzugswagen hinter dem anderen, und wer will, darf sich verkleiden: als Fisch, als Pirat oder als Bürgermeister. Traditionell steht auf dem größten Festwagen eine goldene Möwe aus Holz. So will es das Brauchtum. In diesem Jahr jedoch blieb der Platz auf dem Wagen leer. Die Möwe war weg.\n\nDer Veranstalter war verzweifelt. Er hatte die Figur in der Hauptstadt restaurieren lassen und einen Dienstleister damit beauftragt, sie zurückzubringen. Beauftragen kann man viele, dachte er nun, aber auf die Zuverlässigkeit kommt es an. Dabei hatte er für die schnelle Zustellung sogar einen Aufpreis bezahlt, vom Porto gar nicht zu reden. „Der Kurier wollte die Kiste zustellen, aber es war niemand da“, sagte der Kundendienst. Man habe sie an eine Abholstation gebracht. An welche? Das wisse man leider nicht. Er solle bitte die Sendungsnummer nennen. Die Sendungsnummer lag in der Kiste, bei der Möwe.\n\nGenau hier kommt der Journalismus ins Spiel. Beim „Klippstädter Boten“ arbeitet eine kleine Redaktion: ein Redakteur, eine Redakteurin und ein Hund. „Möwe entführt!“, stand am nächsten Morgen auf Seite eins. Die Auflage war in einer Stunde ausverkauft. Ein Boulevardblatt aus der Großstadt schickte sofort einen Korrespondenten. Der Korrespondent wollte enthüllen, dass die Leute aus dem Nachbarort dahintersteckten, und der Leitartikel forderte sogar, das Fest abzusagen. Der Bürgermeister wollte sich dazu nicht äußern. Seine einzige Äußerung war: „Kein Kommentar, ich trage gerade ein Kostüm.“\n\nGlaubwürdig war das alles nicht, und die Redakteurin des „Boten“ schämte sich ein wenig für ihren Titel. „Pressefreiheit heißt nicht, dass man Unsinn schreiben darf“, sagte sie zu ihrem Kollegen. „Es geht um unsere Glaubwürdigkeit.“ Also setzte sie sich ins Auto und fuhr von Station zu Station. In der siebten, neben einem Getränkemarkt, lag eine große Kiste, falsch frankiert und ohne Namen. „Man muss sie eben richtig frankieren“, brummte der Mann am Schalter. „Darf ich Ihnen die Kiste trotzdem aushändigen? Macht vier Euro. Das ist unser Entgelt für die Lagerung.“\n\nUm 16 Uhr stieg sie auf die Bühne, um die gute Nachricht zu verkünden. Es war ihr erster Auftritt vor so vielen Menschen. Eigentlich hatte dort ein Chor auftreten sollen. Der Andrang war enorm, und die Stimmung wurde ausgelassen. Man stellte die Möwe feierlich auf ihren Platz, die Kinder klatschten, und die Alten begannen zu musizieren. Mitten im Trubel stand der Veranstalter und weinte vor Glück.\n\n„Diese Dienstleistung war kostenlos“, sagte die Redakteurin, „aber nächstes Jahr holen Sie die Möwe bitte selbst ab.“ Er versprach es. Seitdem überlegt man in Klippstadt, ein zweites Fest zu veranstalten: am Tag, an dem die Möwe gefunden wurde. Der Hund der Redaktion soll dann ganz vorn mitlaufen. Er hat zwar nichts getan, aber er sieht auf Fotos gut aus.',
    questions: [
      ReadingChoice(
        question: 'Warum fehlte die Möwe auf dem Wagen?',
        options: [
          'Jemand hatte sie gestohlen.',
          'Das Paket war nicht angekommen.',
          'Sie war noch nicht repariert.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Wo war die Sendungsnummer?',
        options: ['in der Kiste', 'beim Kundendienst', 'in der Redaktion'],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Wer hat die Möwe gefunden?',
        options: ['die Redakteurin', 'der Kurier', 'der Hund'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Der erste Artikel im „Boten“ war übertrieben.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Für die Kiste musste man vier Euro bezahlen.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Der Hund half bei der Suche nach der Möwe.',
        answer: false,
      ),
    ],
  ),
  b2Reading43,
  b2Reading44,
  b2Reading45,
  b2Reading46,
  ReadingPassage(
    id: 'b2-reading-05',
    levelCode: 'B2',
    afterLessonId: 'b2-13-reported-questions',
    title: 'Der Bewerber von Saal drei',
    titleTranslation: 'المترشّح من القاعة الثالثة',
    text: 'Um neun Uhr sollte im Amtsgericht die Verhandlung gegen Bruno Falk beginnen. Die Anklage: Er habe im Supermarkt siebzehn Dosen Katzenfutter eingesteckt. Der Staatsanwalt blätterte in seinen Akten, die Staatsanwältin, die ihn an diesem Tag begleitete, sah auf die Uhr. Der Verteidiger trank Kaffee. Nur der Angeklagte fehlte.\n\nUm neun Uhr zehn ging die Tür auf, und ein junger Mann im Anzug kam herein. „Entschuldigung, ich habe mich verlaufen“, sagte er. „Setzen Sie sich“, sagte die Richterin. „Sie wissen, worum es geht?“ – „Natürlich“, antwortete er und lächelte. „Ich freue mich sehr, hier zu sein.“ Im Saal wurde es still.\n\n„Erzählen Sie uns von Ihrem Werdegang“, sagte die Richterin. Der junge Mann holte Luft. Er sei teamfähig, belastbar und aufgeschlossen. Seine Belastbarkeit habe er bei einem Umzugsunternehmen bewiesen, die Teamfähigkeit im Ruderverein. Er könne eigenständig arbeiten, aber auch nachts, denn Flexibilität sei für ihn selbstverständlich. „Nachts?“, fragte der Staatsanwalt. „Mit wem haben Sie zusammengearbeitet?“ – „Meistens zu viert“, sagte der Mann stolz.\n\nDer Verteidiger verschluckte sich an seinem Kaffee. Er flüsterte seinem Mandanten zu, er solle nicht mehr aussagen. Jede Aussage könne gegen ihn verwendet werden! Doch der junge Mann ließ sich nicht bremsen. „Ich bin Quereinsteiger, das gebe ich offen zu. Aber geben Sie mir eine kurze Einarbeitung, und ich mache das besser als alle anderen.“ – „Ist das ein Geständnis?“, fragte die Staatsanwältin. „Wollen Sie etwas gestehen, oder wollen Sie es leugnen?“ – „Weder noch. Ich wollte über meine Gehaltsvorstellung sprechen.“\n\nDie Richterin nahm die Brille ab. „Wie heißen Sie?“ – „Mats Behrend. Ich komme zur Probearbeit. Ist das hier nicht die Firma Saal und Söhne, dritter Stock?“ Der ganze Raum lachte, sogar der Staatsanwalt. „Das ist Saal drei“, sagte die Richterin. „Man wird Sie heute weder anklagen noch einstellen. Ich kann Sie nur freisprechen.“ So bekam Mats Behrend den schnellsten Freispruch in der Geschichte des Gerichts, ganz ohne Urteil.\n\nMats war das alles sehr unangenehm. Er entschuldigte sich bei jedem im Saal einzeln, sogar bei dem Herrn, der das Protokoll schrieb. Die Richterin wünschte ihm viel Glück und zeichnete ihm auf einem Zettel den Weg auf, damit er nicht noch einmal vor Gericht landete. Mit vierzig Minuten Verspätung erreichte er die richtige Firma, zwei Häuser weiter. Er rechnete mit einer Absage. Aber der Personaler hörte sich die Geschichte an und lachte Tränen. „Wer vor Gericht so ruhig bleibt, der kann auch mit unseren Kunden reden“, sagte er. Die Zusage kam noch am selben Abend. Und Bruno Falk? Der saß zur gleichen Zeit bei Saal und Söhne im Wartezimmer. Man hatte ihm dort schon einen heißen Kaffee gebracht und gefragt, ob er sich mit Lagerhaltung auskenne. „Siebzehn Dosen passen in einen Rucksack“, soll er gesagt haben. Auch er habe, so hört man, einen guten Eindruck gemacht.',
    questions: [
      ReadingChoice(
        question: 'Warum kam Mats Behrend in den Gerichtssaal?',
        options: [
          'Er war Zeuge.',
          'Er hatte Katzenfutter gestohlen.',
          'Er hatte sich in der Tür geirrt.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wann wurde die Staatsanwältin besonders aufmerksam?',
        options: [
          'als er Kaffee trank',
          'als er von seinem Hund erzählte',
          'als er sagte, dass er kein gelernter Fachmann ist',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wo war Bruno Falk?',
        options: ['im Gefängnis', 'in der Firma', 'im Supermarkt'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Mats bekam die Stelle, obwohl er zu spät kam.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Der Verteidiger wollte, dass Mats weiterspricht.',
        answer: false,
      ),
    ],
  ),
  b2Reading47,
  b2Reading48,
  b2Reading49,
  b2Reading50,
  b2Reading51,
  b2Reading52,
  ReadingPassage(
    id: 'b2-reading-06',
    levelCode: 'B2',
    afterLessonId: 'b2-16-subjective-sollen-wollen',
    title: 'Doktor Sonnenscheins Wundertee',
    titleTranslation: 'شاي الدكتور زوننشاين العجيب',
    text: 'In unserem Haus wohnen elf Parteien, und Klatsch reist hier schneller als der Aufzug. Deshalb wusste ich schon alles über Doktor Sonnenschein, bevor ich ihn zum ersten Mal sah. Er sei Wissenschaftler, hieß es, ein Genie. Frau Pohl aus dem zweiten Stock wusste sogar, er solle für einen Preis vorgeschlagen worden sein. „Ein Gerücht“, sagte mein Mann. „Die Leute munkeln viel, wenn der Tag lang ist.“\n\nDer Doktor lud zu einer Gesprächsrunde in den Keller ein. Es gab Kekse und Tee, und zwar seinen eigenen. „Einer Studie zufolge“, begann er mit warmer Stimme, „verlängert dieser Tee das Leben um neun Jahre.“ Er zeigte bunte Kurven. Seine Hypothese sei am Anfang umstritten gewesen, aber jetzt könne er alles nachweisen. Man habe zweihundert Personen befragt, jeder Befragte sei gesund. Die Packung kostete 49 Euro. Alle nickten. Alle kauften. Ich auch.\n\nNur Frau Demir aus dem Dachgeschoss stellte Fragen. Sie ist Wissenschaftlerin, eine echte, aber das wusste damals noch keiner. „Wie groß war die Stichprobe genau?“, wollte sie wissen. „Wer hat die Auswertung gemacht? Eine Angabe zur Quelle fehlt mir auch. Kann man die Daten irgendwo selbst auswerten?“ Der Doktor lächelte dünn. „Sie wollen mich wohl missverstehen“, sagte er. Dann sprach er schnell vom Wetter. Das sei doch nur eine Ausrede, flüsterte ich. Aber die anderen fanden Frau Demir unhöflich. Man müsse einen Gast doch nicht so bloßstellen!\n\nAm nächsten Tag begann man über sie zu tratschen. Sie sei neidisch, sie habe keine Freunde. So schnell ist der Ruf eines Menschen ruiniert. Frau Demir wollte das nicht klarstellen. „Wer nur Klatsch weitererzählen will, hört sowieso nicht zu“, sagte sie. Ihr Schweigen fanden viele verdächtig. Mir gegenüber konnte sie immerhin etwas andeuten: Sie habe eine Packung mit ins Labor genommen. Mehr als diese Andeutung bekam ich nicht.\n\nEine Woche später hing ein Zettel im Treppenhaus. „Forschungsergebnis“, stand darüber. „Inhalt: Heu. Einfaches Heu. Für Kaninchen gut geeignet.“ Darunter hatte sie einen Vorschlag geschrieben: Man möge den Doktor doch einmal befragen, wo er promoviert habe.\n\nMan fand es heraus: nirgends. Seine Masche war immer dieselbe. Er zog in ein Haus ein, suchte sich gutgläubige Nachbarn und verschwand nach drei Wochen. Er war nicht nur ein Betrüger, sondern ein richtiger Hochstapler: Sogar seine Urkunde war eine Fälschung. Wer eine Urkunde fälschen kann, kann wohl auch Gefühle vortäuschen. Mit Keksen konnte er sich Vertrauen erschleichen und Leute betrügen, die selbst wenig hatten. Er wirkte ja so vertrauenswürdig! Die Polizei kannte den Betrug schon aus vier Städten. „Wer sich täuschen lässt, muss sich nicht schämen“, sagte die Beamtin zu uns. „Die Täuschung war gut gemacht.“\n\nTrotzdem war es im Haus sehr leise. Wie konnten wir nur so gutgläubig sein und auf Heu hereinfallen? Die wichtigste Erkenntnis kam aber erst später: Das eigentlich Peinliche war nicht der Tee. Frau Pohl wollte es zuerst verschweigen, doch dann schrieb sie eine Richtigstellung und hängte sie neben den Aufzug: „Frau Demir hatte recht. Wir waren dumm und gemein. Am Sonntag gibt es Kuchen.“\n\nFrau Demir kam. Sie brachte ihren Tee selbst mit. Und was wurde aus dem Rest der Packungen? Seit März wohnt im Hof ein Kaninchen. Es heißt Doktor, und es ist kerngesund. Vielleicht lebt es neun Jahre länger.',
    questions: [
      ReadingChoice(
        question: 'Was war in dem Tee?',
        options: ['Heu', 'Medizin', 'Schokolade'],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Warum mochten die Nachbarn Frau Demir zuerst nicht?',
        options: [
          'Sie war zu laut.',
          'Sie verkaufte auch Tee.',
          'Sie stellte kritische Fragen.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wie entschuldigte sich Frau Pohl?',
        options: [
          'mit einem Anruf',
          'mit einem Zettel im Haus',
          'mit einem Geschenk für das Kaninchen',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Der Erzähler oder die Erzählerin kaufte auch eine Packung.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement:
            'Doktor Sonnenschein hatte schon in anderen Städten betrogen.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Frau Demir war in Wirklichkeit Polizistin.',
        answer: false,
      ),
    ],
  ),
  b2Reading53,
  b2Reading54,
  b2Reading55,
  b2Reading56,
  b2Reading57,
  ReadingPassage(
    id: 'b2-reading-07',
    levelCode: 'B2',
    afterLessonId: 'b2-19-as-if',
    title: 'Die Rolle unter dem Parkplatz',
    titleTranslation: 'اللفافة تحت موقف السيارات',
    text: 'Eigentlich wollte die Stadt Quellingen nur einen Parkplatz bauen. Der Zeitplan war eng, das Budget klein, und die Zielsetzung bescheiden: achtzig Autos, zwei Bäume, eine Schranke. Dann stieß der Bagger auf eine Mauer. „Stopp!“, rief jemand. Es war Lina Sorg, die Archäologin des Landes, die zufällig nebenan im Café saß. Was sie da sah, war kein Beton. Es war Altertum.\n\nZwei Tage später stand ein Zelt auf der Baustelle, und die Ausgrabung begann. Die Arbeitsteilung war einfach. Ein junger Archäologe namens Finn sollte ausgraben, Lina wollte alles koordinieren, und der Bürgermeister sollte zahlen. Letzterer versuchte, seinen Ärger zu überspielen, aber seine Körpersprache verriet ihn. Bei jedem neuen Loch konnte man ihn erröten sehen. „Der Aufwand!“, stöhnte er. „So aufwendig war noch kein Parkplatz.“\n\nAm zwölften Tag fand Finn ein Grab. Darin lagen ein Kamm, zwei Münzen und eine Schriftrolle, die auf wunderbare Weise fast zweitausend Jahre überdauern konnte. Lina hielt den Atem an. Ein solcher Fund war ein Meilenstein, vielleicht der wichtigste ihrer ganzen Karriere. Wem hatte das Grab gehört? Einem Herrscher aus der Antike? In den Zeitungen las man schon vom Untergang eines unbekannten Reiches. Ein Reich, das eine Stadt nach der anderen erobern wollte! Sogar von einer blutigen Eroberung war die Rede.\n\nEs folgten Wochen der Vorbereitung, denn eine alte Rolle darf man nicht einfach öffnen. Einmal gab es einen Rückschlag: Das Licht im Labor fiel aus. Aber Lina war zielstrebig, und Finn wollte sein erstes großes Projekt unbedingt voranbringen. Wie lange die Umsetzung dauern würde, konnte niemand abschätzen. „Man kann einen Plan nur so schnell umsetzen, wie das Papier es erlaubt“, sagte Lina.\n\nDann kam der große Tag. Der Saal war voll bis auf den letzten Platz. Der Bürgermeister saß in der ersten Reihe, er hatte sogar eine neue Krawatte. Eine Expertin für alte Schriften setzte sich an den Tisch und begann zu lesen. Alle beobachteten ihren Gesichtsausdruck. Zuerst war er ernst. Dann schien sie zu zögern. Dann zuckte ihr Mund, als ob sie sich das Lachen verbeißen müsste. Ihre Mimik ließ nichts Gutes ahnen. Sie suchte den Blickkontakt zu Lina, und Lina konnte nur nicken: Lies!\n\n„Drei Krüge Öl“, las die Expertin. „Zwei Hühner. Brot. Und sag deinem Bruder, er soll endlich seinen Wagen wegfahren. Er steht schon wieder vor meinem Tor.“\n\nEs war still. Ein Mann in der letzten Reihe machte eine Geste, als wollte er fragen: War das alles? Dann begann jemand zu klatschen. Es war ausgerechnet der Bürgermeister. Er sprang auf, seine Haltung war plötzlich die eines Siegers, und seine Gestik wurde immer größer. „Meine Damen und Herren!“, rief er. „Seit zweitausend Jahren haben die Menschen in Quellingen dasselbe Problem! Es fehlen Parkplätze!“\n\nMan kann sein Selbstbewusstsein bewundern oder auch nicht. Aber er hatte die Stadt auf seiner Seite. Heute gibt es in Quellingen ein kleines Museum. Der Parkplatz liegt darunter, mit achtzig Plätzen, zwei Bäumen und einer Schranke. An der Wand hängt ein Bild der Rolle, und daneben steht der Text auf Deutsch, damit jeder Besucher ihn lesen kann. Wer genau hinsieht, erkennt am Rand eine winzige Zeichnung: ein Mann, der wütend neben einem Wagen steht. Finn kann ihn wunderbar nachahmen. „Niemand sollte sich verstellen“, sagt er dann. „Wir sind noch genau dieselben.“',
    questions: [
      ReadingChoice(
        question: 'Was fand man auf der Baustelle zuerst?',
        options: ['eine Münze', 'eine Mauer', 'ein Auto'],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was stand in der Schriftrolle?',
        options: [
          'die Geschichte eines Krieges',
          'eine Einkaufsliste und eine Beschwerde',
          'ein Gedicht',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Warum freute sich der Bürgermeister?',
        options: [
          'Er bekam viel Geld für die Rolle.',
          'Der Text passte gut zu seinem Projekt.',
          'Der Parkplatz wurde nicht gebaut.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'In den Zeitungen standen Geschichten, die nicht stimmten.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Die Stadt hat heute ein Museum, aber keinen Parkplatz.',
        answer: false,
      ),
    ],
  ),
  b2Reading58,
  b2Reading59,
  b2Reading60,
  b2Reading61,
  b2Reading62,
  ReadingPassage(
    id: 'b2-reading-08',
    levelCode: 'B2',
    afterLessonId: 'b2-22-nominal-temporal',
    title: 'Die Frau, die nach oben ging',
    titleTranslation: 'المرأة التي صعدت إلى الأعلى',
    text: 'Als Jolanda Frey ihren Rücktritt verkündete, glaubten alle an einen Scherz. Sie war erst 46, und ihre Firma machte gute Geschäfte. Sieben Jahre zuvor hatte sie als Gründerin mit einer Nähmaschine in der Garage angefangen. Infolge einer glücklichen Idee – Rucksäcke, die im Dunkeln leuchten – kam der Erfolg. Der Umsatz begann schnell anzusteigen, und mit dem Anstieg kamen neue Aufgaben. „Zahlen können ansteigen, der Mensch nicht“, sagt sie heute. „Ich saß nur noch in Sitzungen.“\n\nDabei hatte es auch schlechte Jahre gegeben. Während der Wirtschaftskrise sank die Kaufkraft der Leute, die Inflation fraß den Gewinn auf, und aus dem Gewinn wurde ein Verlust. Der Rückgang war bitter. Die Konkurrenz kam mit billigen Kopien, und die Nachfrage brach ein. „Ein anderer Gründer hätte verkauft“, sagt ihr Bruder Reto. Ein großer Konzern plante sogar eine Übernahme. Jolanda blieb hart, und die Firma wurde wieder konkurrenzfähig. Wirtschaftlich ging es ihr besser als je zuvor. Aber der Wohlstand machte sie nicht froh.\n\nDer Wendepunkt kam bei einer Feier zur Gründung der Firma. Man wollte Reto befördern, und nach der Rede zu seiner Beförderung fragte jemand Jolanda: „Was war eigentlich dein Traum, bevor du Chefin wurdest?“ Sie musste lange nachdenken. Dann sagte sie: „Einmal über den Hellgrat gehen.“ Der Hellgrat ist 5000 Meter hoch. Jolanda war noch nie auf einem Berg gewesen, der höher war als der Hügel hinter ihrem Haus.\n\nSo kam es, dass Reto die Firma übernehmen musste. „Der Nachfolger sollte ruhiger sein als sein Vorgänger“, scherzt sie, „und das war nicht schwer.“ Seine Ernennung war Formsache. Am Tag seines Amtsantritts saß Jolanda schon im Flugzeug. „Amtsantritt“ nennt Reto diesen Tag bis heute, obwohl er doch nur eine Firma leitet und kein Amt. Seine Amtszeit, meint er, dauere hoffentlich nicht ewig.\n\nZwei Jahre trainierte sie. Dann schloss sie sich einer Expedition an: vier Leute, ein erfahrener Bergsteiger namens Pemba als Führer, Proviant für drei Wochen. Pemba prüfte jede Ausrüstung selbst. „Abenteuerlustig sein ist gut“, sagte er, „aber wer abenteuerlustig ist und seine Schuhe nicht kontrolliert, wird oben erfrieren.“ Beim Weg durch die erste Schlucht mussten sie einen Fluss überqueren. Die Strömung war stark, und Jolanda dachte: Jetzt habe ich die Inflation überlebt und werde in einem Bach ertrinken. Pemba hielt das Seil. Alle kamen hinüber.\n\nAm elften Tag löste sich über ihnen eine Lawine. Es klang wie ein Zug. Sie verfehlte das Lager um hundert Meter, beinahe hätte sie es getroffen. Eine andere Gruppe hatte weniger Glück, und Jolandas Team half bei der Bergung. Zwei Männer konnten sie lebend bergen. Danach saßen alle stumm im Zelt. „Wollen wir es trotzdem wagen?“, fragte Pemba. Er schaute jeden einzeln an.\n\nHier könnte die Geschichte mit einem Foto auf dem Gipfel enden. Sie endet anders. Zweihundert Meter unter der Spitze drehte Jolanda um. Der Wind war zu stark geworden. „Früher hätte ich weitergemacht“, erzählt sie. „Ich wollte immer alles bezwingen: den Markt, die Zahlen, mich selbst. Da oben habe ich verstanden, dass Umkehren auch eine Entscheidung ist.“ Heute führt sie Schulklassen durch die Hügel hinter ihrem Haus. An den Rucksäcken der Kinder leuchten kleine Sterne. Man wollte sie zur Präsidentin des Bergvereins ernennen, doch sie lehnte ab. Ihre Laufbahn, sagt sie, gehe jetzt lieber geradeaus. Und die Wirtschaft? „Der geht es ohne mich genauso gut“, lacht sie. „Oder genauso schlecht.“',
    questions: [
      ReadingChoice(
        question: 'Womit verdiente Jolandas Firma ihr Geld?',
        options: [
          'mit leuchtenden Rucksäcken',
          'mit Bergschuhen',
          'mit Nähmaschinen',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Wer leitet die Firma heute?',
        options: ['ein großer Konzern', 'Pemba', 'ihr Bruder'],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was machte Jolanda kurz vor dem Gipfel?',
        options: [
          'Sie kehrte um.',
          'Sie machte ein Foto.',
          'Sie wartete auf Hilfe.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Bei der Lawine wurde Jolanda verletzt.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Jolandas Team half anderen Menschen aus der Gefahr.',
        answer: true,
      ),
    ],
  ),
  b2Reading63,
  b2Reading64,
  b2Reading65,
  ReadingPassage(
    id: 'b2-reading-09',
    levelCode: 'B2',
    afterLessonId: 'b2-24-genitive-prepositions-two',
    title: 'Formular 27b',
    titleTranslation: 'الاستمارة 27ب',
    text: 'Henrik Lund hatte sieben Semester Geschichte studiert, dazu Musik als Nebenfach. Nun fehlte ihm für den Studienabschluss nur noch eines: die Abschlussarbeit. Ihr Titel war „Über das Warten“. Ungeachtet des Titels hatte Henrik es eilig, denn die Regelstudienzeit war fast vorbei, und danach stieg die Studiengebühr. Er musste die Arbeit also bis Freitag um zwölf Uhr anmelden. Heute war Donnerstag.\n\n„Zwecks Anmeldung brauchen Sie den Vordruck 27b“, sagte der Mann am Schalter eins, ohne aufzusehen. „Den bekommen Sie im Institut.“ Das Institut lag am anderen Ende der Stadt. Dort hing ein Schild: „Mangels Personals heute geschlossen.“ Henrik rief an. Eine Stimme erklärte, für Studierende seines Jahrgangs sei die Fakultät zuständig, und zwar das Büro für Sachbearbeitung, Zimmer 404.\n\nZimmer 404 gab es nicht. Anhand eines Plans an der Wand stellte Henrik fest, dass die Zimmer nach 403 mit 501 weitergingen. Mithilfe einer Putzfrau fand er schließlich eine Tür ohne Nummer. Dahinter saß eine Doktorandin mit einem Hund. „Ich bin gar nicht von der Verwaltung“, sagte sie. „Ich will hier in Ruhe promovieren. Meine Promotion dauert schon neun Jahre. Der andere Doktorand hat aufgegeben.“ Sie gab ihm einen Apfel und einen Rat: „Fragen Sie nie, warum. Fragen Sie nur, wo.“\n\nAm Freitag um neun stand er wieder am Schalter. „Sie sind der Antragsteller?“, fragte diesmal eine Frau. „Ihre Immatrikulation ist aber ungültig. Hier steht, Sie hätten am 1. April die Exmatrikulation beantragt.“ – „Das war ein Aprilscherz meines Mitbewohners!“ – „Hinsichtlich Scherzen“, sagte die Frau, „steht nichts in der Prüfungsordnung.“ Henrik merkte, wie ihm heiß wurde. Angesichts der Uhr, die schon zehn nach neun zeigte, atmete er tief durch.\n\nMan kann über Bürokratie schimpfen. Man kann sich über die Amtssprache lustig machen, in der niemand etwas tut, sondern alles „erfolgt“. Aber dann geschah etwas, das nicht in dieses Bild passte. Die Frau stand auf, schloss den Schalter und hängte ein Schild davor: „Anlässlich eines Notfalls gleich zurück.“ Sie nahm Henrik am Ärmel. „Bürokratisch geht das nicht“, flüsterte sie. „Aber zu Fuß.“\n\nSie liefen durch einen Flur, den kein Student je gesehen hatte, vorbei an Schränken voller Papier. An der letzten Tür klopfte sie dreimal. Ein sehr alter Herr öffnete. Anstelle eines Computers stand auf seinem Tisch eine Schreibmaschine. „27b?“, fragte er. „Den gibt es seit 1998 nicht mehr. Die Regel wurde zugunsten der Studenten abgeschafft. Eine Unterschrift genügt.“ – „Und warum sagt mir das niemand?“, rief Henrik. Der alte Herr und die Frau sahen ihn mitleidig an. Da fiel ihm der Rat der Doktorandin ein. „Ich meine“, sagte Henrik, „wo soll ich unterschreiben?“\n\nUm 11 Uhr 58 war die Arbeit angemeldet. Drei Monate später gab er sie ab. Der Professor lobte vor allem das vierte Kapitel, das vom Warten vor geschlossenen Türen handelt. Es sei erstaunlich lebendig geschrieben. Woher der junge Mann das alles wisse? Henrik bedankte sich höflich. Heute arbeitet er übrigens selbst an der Universität, am Schalter eins. Wer ihn nach dem Vordruck 27b fragt, bekommt eine Unterschrift, eine Wegbeschreibung und einen Apfel. Und manchmal, wenn die Schlange besonders lang ist, hängt er ein Schild an die Scheibe und geht mit einem verzweifelten Studenten durch den Flur, den niemand kennt. Die Frau von damals ist inzwischen in Rente. Zu seinem ersten Arbeitstag hatte sie ihm etwas geschenkt: ein leeres Formular 27b, das letzte seiner Art, in einem goldenen Rahmen.',
    questions: [
      ReadingChoice(
        question: 'Warum hatte Henrik es eilig?',
        options: [
          'Er wollte in den Urlaub fahren.',
          'Er musste sich bis Freitag anmelden.',
          'Er hatte eine neue Arbeit.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Welchen Rat gab ihm die Doktorandin?',
        options: [
          'Gib dein Studium auf.',
          'Komm morgen wieder.',
          'Frag nicht, warum etwas so ist.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was erfuhr Henrik beim alten Herrn?',
        options: [
          'Die Universität schloss für immer.',
          'Das Formular gab es nicht mehr.',
          'Seine Arbeit war schlecht.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Die Frau am Schalter half Henrik mehr, als sie musste.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Der Professor fand das vierte Kapitel langweilig.',
        answer: false,
      ),
    ],
  ),
  b2Reading66,
  b2Reading67,
  b2Reading68,
  b2Reading69,
  ReadingPassage(
    id: 'b2-reading-10',
    levelCode: 'B2',
    afterLessonId: 'b2-27-extended-participle-two',
    title: 'Farbe gegen Bagger',
    titleTranslation: 'ألوان ضدّ الجرّافات',
    text: 'Die Lindenstraße 14 ist ein hässliches Haus, darin sind sich alle einig. Der Putz fällt ab, der Aufzug steht seit 2011, und im Hof wächst Gras durch den Beton. Trotzdem hat dieses Haus der Stadt etwas geschenkt, das man nicht kaufen kann.\n\nAngefangen hat es mit einem Brief. Ein Investor habe das Gebäude erworben, stand darin, er wolle investieren, und zwar in „hochwertigen Wohnraum“. Für jeden Anwohner war klar, was das bedeutete: Man würde die Wohnungen sanieren und danach so teuer vermieten, dass die alten Mieter gehen müssten. Die Mietpreisbremse helfe da wenig, erklärte eine Anwältin, denn nach einer großen Sanierung gelte sie oft nicht. Im Rathaus sprach man von einer wichtigen Investition und lobte die Stadtplanung. Das Wort Verdrängung fiel nicht. Dabei stand die halbe Straße schon leer. Leer stehend, so hieß es, sei ein Haus eben mehr wert als bewohnt, und das mitten in der größten Wohnungsnot.\n\nIm dritten Stock wohnt der Maler Anton Kubik, 78. Er hatte nie eine Galerie, nie eine Vernissage, und sein Meisterwerk, sagt er, stehe noch im Keller, weil es nicht durch die Tür passe. „Wir können Briefe schreiben“, sagte er bei der ersten Versammlung im Hof. „Oder wir machen etwas, das sie nicht übersehen können.“ Eine Bürgerinitiative gab es schon, aber sie stand unter Zeitdruck. Und wer unter Druck stehen muss, der streitet leicht. Die einen wollten sofort verhandeln, die anderen auf keinen Fall. Am Ende ließ man abstimmen, um endlich eine Entscheidung treffen zu können. Man beschloss, beides zu tun.\n\nKubik malte das erste Bild direkt auf die Hauswand: seine Nachbarin Frau Özer, vier Meter hoch, mit Einkaufstasche. Dann kam Mila dazu, eine junge Malerin, deren Bilder ganz abstrakt sind. Ein Bildhauer aus der Nebenstraße stellte eine Skulptur auf die kleine Grünfläche vor der Tür: ein Umzugskarton aus Stein. „Den trägt keiner weg“, sagte er. Nach zwei Wochen war jede Leinwand im Viertel ausverkauft, denn nun wollten alle mitmachen. Die Kinder malten die Mülltonnen an. Das hässlichste Haus der Stadt sah plötzlich fast malerisch aus.\n\nZuerst kam die Zeitung, dann kam ein bekannter Sammler, dann kamen Busse. „Mein Gott, das ist ja eine Dauerausstellung!“, rief ein Kunstliebhaber aus Basel. Er wollte Frau Özer kaufen, das Bild natürlich. Frau Özer lehnte ab. Dem Investor schickte man eine Einladung. Er kam tatsächlich, ein schmaler Mann mit nassen Schuhen, und blieb lange vor dem Karton aus Stein stehen.\n\nDanach wurde drei Monate lang geredet. Es war mühsam. Man musste Kritik üben, ohne jemanden zu beleidigen, und Vertrauen schenken, wo vorher keines war. Frau Özer, die früher auf dem Markt Tomaten verkauft hatte, bewies dabei das größte Verhandlungsgeschick. „Sie dürfen alles in Betracht ziehen“, sagte sie dem Investor, „nur nicht, dass wir gehen.“ Sie wusste, wann man schweigt und wann man etwas zur Sprache bringen muss. Die Stadt wollte nun auch Maßnahmen ergreifen. Sie konnte ja schlecht Leute verdrängen lassen, die gerade im Fernsehen zu sehen waren.\n\nDie Einigung passt auf zwei Seiten: Das Haus wird langsam saniert, die Mieten bleiben zehn Jahre lang fast gleich, und die Bilder bleiben für immer. Im Mai soll der Vertrag in Kraft treten. Ob das anderswo auch klappt? Der Streit in der Lindenstraße könnte zur Folge haben, dass man bei jedem neuen Bauvorhaben früher mit den Leuten spricht. In der Zeitung konnte man auf Seite eins einen Artikel lesen, in dem der Bürgermeister auf die Bilder Bezug nehmen musste, obwohl er sie anfangs „Schmiererei“ genannt hatte.\n\nUnd Anton Kubik? Mit achtzig soll er nun doch noch Anerkennung finden: Ein Museum möchte seine ganze Sammlung ausstellen. Er überlegt noch. Erst, sagt er, wolle er das Treppenhaus zu Ende bringen. Dort fehlt im zweiten Stock ein Gesicht. Der Investor hat angerufen und gefragt, ob er vielleicht dafür sitzen dürfe.',
    questions: [
      ReadingChoice(
        question: 'Wovor hatten die Mieter Angst?',
        options: [
          'dass sie ausziehen müssen',
          'dass das Haus einstürzt',
          'dass die Bilder gestohlen werden',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was stellte der Bildhauer vor das Haus?',
        options: [
          'eine große Tasche',
          'ein Bild von Frau Özer',
          'einen Karton aus Stein',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wer konnte am besten verhandeln?',
        options: ['Anton Kubik', 'Frau Özer', 'der Bürgermeister'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Die Mieten steigen in den nächsten zehn Jahren kaum.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Der Bürgermeister mochte die Bilder von Anfang an.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Der Investor möchte, dass man ihn malt.',
        answer: true,
      ),
    ],
  ),
  b2Reading70,
  b2Reading71,
  b2Reading72,
  ReadingPassage(
    id: 'b2-reading-11',
    levelCode: 'B2',
    afterLessonId: 'b2-30-adjectives-cases',
    title: 'Der leere Stuhl in Reihe eins',
    titleTranslation: 'الكرسي الفارغ في الصفّ الأول',
    text: '„Hochmut kommt vor dem Fall“, sagte meine Großmutter gern. Es war ihr liebstes Sprichwort, und sie hatte für jede Lage eines. Jede Redensart war für uns Kinder eine Geduldsprobe. Meine Schwester Vera nahm alles wortwörtlich: Als Oma sagte, man müsse „in den sauren Apfel beißen“, holte sie sich einen aus dem Garten. Heute ist Vera Geschäftsführerin einer großen Stiftung, und ich helfe ihr manchmal.\n\nDie Stiftung will junge Musiker fördern, deren Familien kein Geld für Instrumente haben. Jedes Jahr gibt es einen Preis und ein großes Konzert. Schirmherr ist ein ehemaliger Minister, im Vorstand sitzen kluge Leute, im Aufsichtsrat noch klügere, und der wichtigste Förderer ist zugleich Gesellschafter einer Klavierfabrik und in der Stadt sehr angesehen. Man ist auf solche Menschen angewiesen. Ohne sie gäbe es keine Förderung. Das weiß Vera, und das wissen leider auch die Menschen.\n\nIm vergangenen Herbst sollte alles besonders schön werden. Der Preisträger war erst sechzehn: Samuel, ein stiller Junge, der auf einem geliehenen Cello spielte. In der ersten Reihe standen zwölf Stühle mit Namen. Der Platz in der Mitte war für den Ehrengast bestimmt, einen Geiger. Namhaft waren hier viele, aber er war der Berühmteste. Zehn Minuten vor Beginn kam ein alter Mann in einer Arbeitsjacke herein und setzte sich genau dorthin.\n\nIch stand neben der Tür, denn Vera hatte mich gebeten, auf solche Dinge zu achten. Es war mir peinlich. „Entschuldigen Sie“, sagte ich zu ihm, „dieser Platz ist reserviert.“ Er schien nicht zu verstehen. Ich wurde lauter. Ein Geschäftsführer aus der Klavierfabrik drehte sich um, sichtlich empört. „Was will der hier?“, fragte er so laut, dass es alle hörten. Einige lachten. In diesem Lachen lag etwas, das schlimmer war als Empörung: Gleichgültigkeit. Der alte Mann stand auf, ohne ein Wort zu sagen, und ging hinaus. Ich gebe es ungern zu, aber ich war erleichtert.\n\nDann begann das Konzert, das heißt: Es begann nicht. Samuel saß auf der Bühne, das Cello zwischen den Knien, und schaute auf den leeren Stuhl. Man wartete. Vera beugte sich zu ihm. Schließlich ging sie ans Mikrofon. „Samuel möchte erst spielen, wenn sein Großvater da ist“, sagte sie ruhig. „Er ist heute direkt von der Baustelle gekommen. Er hat das erste Cello bezahlt.“\n\nVor Scham wäre ich am liebsten im Boden verschwunden. Ich lief hinaus. Er saß auf der Treppe und aß ein Brot. Erst da bemerkte ich, wie sehr die beiden einander ähnlich sehen: dieselbe Stirn, dieselben ruhigen Augen. Enkel ähneln ja oft eher den Großvätern als den Vätern. Ich suchte nach Worten. „Ich habe mich dumm benommen“, sagte ich. „Dafür muss niemand sich schämen“, antwortete er. „Vorsicht ist keine Sünde. Sie haben nur auf die Jacke geschaut.“ So viel Nachsicht hatte ich nicht verdient.\n\nAls wir zurückkamen, stand der Geiger auf, ging auf den alten Mann zu und führte ihn selbst zu dem Stuhl in der Mitte. „Auf diesem Platz sitzt heute der Ehrengast“, sagte er. Dann spielte Samuel. Ich bin nicht fähig, es zu beschreiben. Nicht einmal der Mann aus der Klavierfabrik blieb gleichgültig. Neben mir weinte eine Dame vor Rührung, und auch ich war gerührt. Neidisch war niemand. Für Neid war in diesem Raum kein Platz mehr.\n\nBeim Essen danach konnte man sehen, wer einsichtig war und wer nicht. Der Geschäftsführer ging früh. Die Leiterin der Musikschule dagegen setzte sich zu Samuels Großvater und hörte ihm zwei Stunden zu. Er erzählte wenig von sich und viel von Beton. Seine Lebenserfahrung passte in kurze Sätze. Übermütig wurde er nur einmal: Da tanzte er mit meiner Schwester.\n\nWas habe ich gelernt? Meine Großmutter hätte bestimmt eine Weisheit für diesen Abend gehabt. Sinngemäß wohl diese: Wer weise ist, schaut zweimal hin. Die Einsicht kam bei mir spät, aber ich will sie beherzigen. Übermut mag man Kindern verzeihen, Hochmut nicht einmal Türstehern. Seit jenem Abend gibt es bei allen Konzerten der Stiftung einen Stuhl in der ersten Reihe, auf dem kein Name steht. Wer müde ist, darf sich setzen. Ganz egal, welche Jacke er trägt.',
    questions: [
      ReadingChoice(
        question: 'Warum schickte der Erzähler den alten Mann weg?',
        options: [
          'Der Platz war für jemand anderen reserviert.',
          'Der Mann hatte keine Eintrittskarte gekauft.',
          'Der Mann war zu laut.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Warum begann Samuel nicht zu spielen?',
        options: [
          'Er hatte sein Cello vergessen.',
          'Er war krank.',
          'Er wartete auf seinen Großvater.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was tat der Geiger?',
        options: [
          'Er gab dem Großvater seinen Platz.',
          'Er verließ das Konzert.',
          'Er spielte selbst Cello.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Der Großvater war sehr böse auf den Erzähler.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Heute bleibt bei den Konzerten ein Stuhl für jeden frei.',
        answer: true,
      ),
    ],
  ),
  b2Reading73,
  b2Reading74,
  b2Reading75,
  b2Reading76,
  b2Reading77,
  ReadingPassage(
    id: 'b2-reading-12',
    levelCode: 'B2',
    afterLessonId: 'b2-33-prefixes-variable',
    title: 'Wort für Wort daneben',
    titleTranslation: 'كلمة بكلمة، وكلّها خطأ',
    text: 'Es gibt Berufe, in denen niemand bemerkt, dass man gut arbeitet. Der Dolmetscher gehört dazu. Wenn alles klappt, vergisst man ihn. Wenn etwas misslingen will, sehen ihn alle an. Marek Janda kennt beides. Er ist mehrsprachig aufgewachsen, mit Tschechisch, Deutsch und einer Großmutter, die mit den Hühnern Ungarisch sprach. „Mehrsprachigkeit ist wie ein Haus mit vielen Türen“, sagt er. „Man muss nur wissen, durch welche man gerade hineingegangen ist.“\n\nDer Tag, von dem er am liebsten erzählt, begann mit einem Stau. Marek wollte ihn umfahren. Sich verfahren gehört leider zu seinen Talenten, und bald stand er zwischen zwei Dörfern, die beide Neudorf hießen. So kam er zu spät zu dem Treffen, bei dem zwei Bürgermeister eine Partnerschaft feiern wollten. Seine Kollegin Irina, die beste Dolmetscherin, die er kennt, war krank. Die Übersetzung der Reden hatte man ihm am Abend vorher geschickt. Für die Bearbeitung blieb keine Zeit, er konnte den Text nur überfliegen. Der Übersetzer, vielleicht auch eine Übersetzerin, hatte offenbar ein Programm benutzt, um die Arbeit zu verkürzen. „Vereinfachen kann ein Computer vieles“, sagt Marek, „aber jede Vereinfachung hat ihren Preis.“\n\nDer erste Bürgermeister, Herr Vogel, begann mit einem Scherz. Beim Dolmetschen gibt es zwei Möglichkeiten: Man kann einen Scherz erklären, oder man kann ihn umschreiben. Marek wählte die Umschreibung. Niemand lachte. Der Bürgermeister wartete. Da sagte Marek auf Tschechisch: „Herr Vogel hat gerade einen Witz gemacht, den man leider nicht übersetzen kann. Bitte lachen Sie jetzt.“ Der ganze Saal lachte laut.\n\nDann passierte es. Der Gast wollte sagen, er sei froh, dass die alte Brücke entlastet werde, denn das bringe auch der Umwelt eine Entlastung. Nach zwei Stunden ohne Unterbrechung war Marek müde. Jeder kann sich versprechen, auch ein Profi. Aus der Brücke wurde bei ihm eine Mücke. „Wir freuen uns“, verkündete er, „dass wir die alte Mücke entlasten können.“ Man muss begründen können, was man sagt, doch für diesen Satz gab es keine Begründung. Herr Vogel fing an, seine Papiere durchzublättern. „Durchblättern hilft da nicht“, flüsterte sein Sekretär. „Im Wortlaut steht nichts von einer Mücke.“\n\nWas tut man in so einem Moment? Marek dachte daran, eine Übelkeit vorzutäuschen und durch das Fenster zu entkommen. Er hätte die Rede in der Luft zerreißen können. Stattdessen beschloss er, den Fehler nicht zu verschlechtern, indem er ihn verteidigte. „Entschuldigung“, sagte er in beiden Sprachen. „Das war mein Versprecher. Die Mücke gehört mir.“ Zuerst war es still. Dann stand der Gast auf, hob sein Glas und rief: „Auf die Mücke!“ Und sein Dorf und Neudorf, die sich hundert Jahre lang wegen einer Wiese gestritten hatten, tranken zusammen auf ein Insekt.\n\nMan sollte nicht unterschätzen, was ein falsches Wort bewirken kann. Es kann eine Freundschaft zerfallen lassen, und wer Vertrauen missbrauchen will, findet in der Sprache das beste Werkzeug. Über den Missbrauch von Wörtern gibt es dicke Bücher. Aber über das Gegenteil, meint Marek, sollte endlich auch jemand ein Buch erstellen: über Irrtümer, aus denen etwas Gutes entstehen kann. Die Entstehung dieser Freundschaft könne er jedenfalls genau erklären. Sie lag nicht am Vertrag. Den hatte übrigens jemand falsch gerechnet: Bei den Kosten für das Fest musste man sich verrechnen, wenn man eine Null übersah.\n\nHeute steht am Fluss, mitten auf der neuen Brücke, eine kleine Mücke aus Bronze. Als Ergänzung zum Denkmal wollte die Gemeinde noch eine Tafel erwerben, auf der die Geschichte in zwei Sprachen steht. Mit der Übersetzung beauftragte man Marek. Diesmal hatte er zwei Monate Zeit. Man kann sein Glück nicht in Zahlen erfassen, aber er sagt, es sei die schönste Arbeit seines Lebens gewesen. Eine Verschlechterung seines Rufs hat er nie bemerkt. Nur eine Regel will er seitdem nie mehr missachten: vor jedem Auftrag gut schlafen. Sein Geheimnis? „Nicht die Wörter muss man übersetzen“, sagt er, „sondern die Menschen. Dann darf man eine Frage auch einmal mit einer Mücke beantworten.“ Dem Druck der Technik könne man sich nicht ganz entziehen, das wisse er. Aber welcher Computer hätte an diesem Tag die Schuld auf sich genommen?',
    questions: [
      ReadingChoice(
        question: 'Warum lachte der Saal beim ersten Scherz?',
        options: [
          'Marek hatte den Scherz gut übersetzt.',
          'Herr Vogel fiel vom Stuhl.',
          'Marek bat die Leute zu lachen.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Welchen Fehler machte Marek?',
        options: [
          'Er vergaß die ganze Rede.',
          'Er sagte „Mücke“ statt „Brücke“.',
          'Er sprach die falsche Sprache.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was steht heute auf der Brücke?',
        options: ['ein Haus', 'ein Baum', 'eine kleine Figur'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Marek gab seinen Fehler offen zu.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Die beiden Dörfer hatten sich früher gut verstanden.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Marek hatte vor dem Treffen viel Zeit für den Text.',
        answer: false,
      ),
    ],
  ),
  b2Reading78,
  b2Reading79,
  ReadingPassage(
    id: 'b2-reading-13',
    levelCode: 'B2',
    afterLessonId: 'b2-35-reflexive-dative',
    title: 'Der Mann, der nichts vergessen wollte',
    titleTranslation: 'الرجل الذي لم يرد أن ينسى شيئاً',
    text: 'Mein Großvater Albin war früher Förster, und er hatte ein Gedächtnis wie ein Bibliothekar. Er kannte jeden Baum in seinem Wald, manche sogar mit Namen. „Die Buche da hinten heißt Hedwig“, sagte er, „die mag keinen Westwind.“ Als er mit 79 zum zweiten Mal seinen Hut im Kühlschrank fand, erschrak er sehr. Vergesslich sein, das war etwas für andere, nicht für einen alten Förster.\n\nDer Arzt beruhigte ihn. Ein bisschen Vergesslichkeit sei in seinem Alter normal, das Erinnerungsvermögen könne man aber trainieren. Er solle sich jeden Tag etwas Neues einprägen, sich viel bewegen, gut schlafen und auf Alkohol verzichten. Den Verzicht auf den Schnaps fand Albin hart. Er neigte dazu, Ratschläge nur zur Hälfte zu befolgen, und auch jeder Enkel neigt dazu. Aber dieses Mal wollte er verantwortungsvoll sein. „Man soll sich vornehmen, was man halten kann“, sagte er. „Ich nehme mir also vor, jeden Tag zehn Wörter zu lernen.“ – „Welche Wörter?“, fragte ich. – „Arabische“, sagte er.\n\nDazu muss man wissen: Im Haus nebenan war gerade Familie Haddad eingezogen, mit drei Kindern und einem Papagei. Albin wollte sich weigern, mit Händen und Füßen zu reden. Er wollte sich eine richtige Sprache aneignen. „Sich aneignen, was die Nachbarn sprechen, das ist doch das Mindeste“, meinte er. Die mittlere Tochter, Salma, neun Jahre alt, wurde seine Lehrerin. Sie war streng. Sie verfügte über einen roten Stift, und wer über einen roten Stift verfügt, hat die Macht.\n\nFür jedes Wort erfanden sie eine Eselsbrücke. „Bab“ heißt Tür. Also stellte Albin sich vor, wie sein Hund Babo vor der Tür sitzt. „Schams“ ist die Sonne, und wenn die Sonne scheint, wird man rot, als ob man sich schämt. So konnte er sich merken, was er wollte. Salma dagegen lernte von ihm die Namen der Vögel. Manchmal sah ich die beiden am Zaun sitzen, vollkommen still. Ihre Konzentration war so groß, dass sogar der Papagei schwieg.\n\nMan kann viel darüber lesen, wie sich Lernen auf das Gehirn auswirkt. Es kann sich auswirken wie Regen auf einen trockenen Wald, sagt der Arzt. Ich glaube, die größte Auswirkung hatte etwas anderes: Jemand wartete auf ihn. Jeden Nachmittag um vier klopfte Salma an den Zaun. Sie brauchten einander. Er half ihr bei den Hausaufgaben, sie half ihm beim Vergessen des Schnapses. Sie lernten voneinander und lachten miteinander.\n\nIm Frühling nahm er die ganze Familie mit in den Wald. An einem Bach sahen sie die Verschmutzung: Flaschen, Reifen, ein halber Kinderwagen. Albin wurde sehr wütend. „So viel zum Umweltbewusstsein der Leute“, brummte er. „Jeder nennt sich umweltbewusst, und keiner bückt sich.“ Man könne das auf die Faulheit der Menschen zurückführen, aber davon werde der Bach nicht sauber. „Mit solchen Dingen muss man sich befassen“, sagte Vater Haddad, der bei der Stadt für das Wasser zuständig ist. Dann zog er die Schuhe aus. Zwei Stunden später waren sieben Säcke voll. „Man muss sich einsetzen, auch wenn man dabei nass wird“, sagte er. Jeder könne dazu beitragen, dass es besser wird.\n\nAus diesem Nachmittag wurde eine Gruppe. Sie heißt „Hedwig“, nach der Buche, und kümmert sich um den Naturschutz im ganzen Tal. Albin führt die Kinder, Salma führt die Liste. Auf der Liste stehen die Namen der Bäume, in zwei Sprachen. Inzwischen machen über vierzig Leute mit, vom Bäcker bis zur Lehrerin, und im Herbst wollen sie hundert junge Buchen pflanzen.\n\nNatürlich vergisst mein Großvater noch immer Dinge. Neulich suchte er eine Stunde lang seine Brille, und Salma ließ ihn suchen, weil es gut für das Gehirn sei. Sie saß auf seiner Nase, die Brille, nicht Salma. Aber etwas hat er in diesem Jahr begreifen gelernt, das wichtiger ist als jede Vokabel. „Weißt du“, sagte er zu mir, „ich hatte Angst, dass alles verschwindet. Jetzt habe ich verstanden, wie das geht: Man muss es weitergeben. Dann darf man es selbst ruhig vergessen.“ Er schaute über den Zaun. „Bab“, rief er. „Tür!“, rief Salma zurück. Und der Papagei, der offenbar die ganze Zeit zugehört hatte, krächzte: „Hedwig!“',
    questions: [
      ReadingChoice(
        question: 'Warum begann Albin, Arabisch zu lernen?',
        options: [
          'Er wollte in ein anderes Land ziehen.',
          'Sein Arzt sprach nur Arabisch.',
          'Er wollte sein Gedächtnis trainieren und mit den Nachbarn sprechen.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wer war Albins Lehrerin?',
        options: [
          'seine Enkelin',
          'die Tochter der Nachbarn',
          'die Frau des Försters',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was fanden sie am Bach?',
        options: ['viel Müll', 'einen Papagei', 'seltene Vögel'],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Wer oder was ist Hedwig?',
        options: ['ein Hund', 'die Nachbarin', 'ein Baum'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Albin vergisst heute gar nichts mehr.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Auch Salma hat von Albin etwas gelernt.',
        answer: true,
      ),
    ],
  ),
  b2Reading80,
  b2Reading81,
  b2Reading82,
  ReadingPassage(
    id: 'b2-reading-14',
    levelCode: 'B2',
    afterLessonId: 'b2-38-after-field',
    title: 'Verlängerung',
    titleTranslation: 'الوقت الإضافي',
    text: 'Um vier Uhr morgens klingelt bei Jasmin Roth der Wecker. Es dämmert noch nicht einmal. Bis es zu dämmern beginnt, hat sie zwei Brote geschmiert, eine Maschine Wäsche gewaschen und zwanzig Minuten Seilspringen hinter sich. Jasmin ist Torhüterin, 31 Jahre alt, alleinerziehend und Amateur. Darauf legt sie Wert. „Ein Profisportler verdient mit seinem Sport Geld“, sagt sie. „Ich bezahle für meinen.“\n\nDer FC Hafenrand spielt in der dritten Liga. Spitzenniveau ist das nicht, aber der Teamgeist gilt als legendär. Im Mai stand das Team zum ersten Mal in einem Finale. Der Gegner aus der Hauptstadt war überlegen, daran zweifelte niemand: mehr Geld, mehr Trainer, sogar ein eigener Koch. „Wir waren ihnen in allem unterlegen“, lacht Jasmin, „außer beim Kuchen.“ Ein Jahr zuvor war dort eine Spielerin gesperrt worden, weil sie gedopt war. Doping gibt es leider überall, wo der Ehrgeiz größer ist als der Spaß.\n\nJasmins größtes Problem war allerdings nicht der Gegner. Es war ein Terminkalender. Neben dem Training gibt es ja noch das Leben: ihre Arbeit in der Apotheke, den Haushaltsplan mit seinen roten Zahlen und vor allem Tobi, neun Jahre alt. Tobi ist ihr Adoptivkind. Als sie ihn mit 25 adoptieren wollte, sagten viele, das gehe nicht, so jung und ohne Mann. Die Adoption dauerte drei Jahre. „Für ein Kind zählt nicht, wie viele Erwachsene am Tisch sitzen“, meint sie. „Es zählt, dass es sich geborgen fühlt.“ Das alte Rollenbild, in dem die Mutter kocht und der Vater jubelt, kennt Tobi nur aus Filmen. Er selbst macht bei jedem Spiel die Musik in der Kabine an, und zwar immer dasselbe Lied, weil es angeblich Glück bringt. Bisher hat es dreimal funktioniert.\n\nÜber die Vereinbarkeit von Sport, Beruf und Kindererziehung könnte Jasmin stundenlang reden. Sie tut es nicht, denn dafür fehlt ihr die Zeit. In der Mannschaft kennen fast alle diese Doppelbelastung. Linksaußen Pinar lebt in einer Patchworkfamilie mit fünf Kindern, Kapitänin Doro streitet sich gerade um das Sorgerecht. Deshalb gibt es beim FC Hafenrand eine klare Rollenverteilung am Spielfeldrand: Wer verletzt ist, passt auf die Kleinen auf. „Vor dem Gesetz sind Frauen und Männer gleichgestellt“, sagt Doro. „Vor der Waschmaschine noch nicht überall.“\n\nDer Tag des Finales war schwül. Die Luftfeuchtigkeit lag bei neunzig Prozent, und die Vorhersage klang nicht gut: Hagel, vielleicht ein Orkan. Einen solchen Wetterumschwung kann niemand auf die Minute genau vorhersagen. Der Himmel wurde schwarz wie nach dem Ausbruch eines Vulkans. „Vulkan, Erdbeben, egal“, rief Doro. „Wir spielen!“ In der siebzigsten Minute begann es zu donnern, dann zu hageln. Beim Stand von null zu null flohen alle unter das Dach, beide Mannschaften, zusammen in eine viel zu kleine Kabine.\n\nDort saßen sie nun, Knie an Knie, vierzig Minuten lang. Gegen eine Naturgewalt hilft kein Trainer. Tobi teilte den Kuchen aus, erst an die Gäste, wie es sich gehört. Die Torhüterin der anderen fragte Jasmin nach ihren Handschuhen, die zweimal geklebt waren. Dann verschwand sie kurz und kam mit einem neuen Paar zurück. „Fair ist, wenn beide gleich gut fangen können“, sagte sie. Eine Spielregel ist das nicht. Man nennt es Fairness.\n\nIn der Dämmerung ging es weiter, der Platz war ein See. Die Anhänger beider Seiten standen durcheinander, weil niemand mehr seinen Platz fand, und begannen einfach, alle anzufeuern. „Man kann ja auch zwei Mannschaften anfeuern“, erklärte ein älterer Herr mit zwei Schals. Verlängerung. Elfmeterschießen. Beim letzten Schuss sprang Jasmin nach rechts, der Ball flog nach links. Vorbei. Der Wettbewerb war verloren.\n\nFragt man sie heute nach dem Moment, zuckt sie mit den Schultern. Sie habe geweint, natürlich. Aber dann sei Tobi quer über den Rasen gelaufen, durch alle Pfützen, und habe sich an ihr Bein gehängt. „Mama“, sagte er, „du warst trocken bis zum Schluss.“ Das stimmte zwar nicht, aber es war genau das Richtige. Geborgenheit, sagt Jasmin, sei keine Sache, die nur Eltern geben. Die Handschuhe liegen heute auf dem Küchenschrank. Sie trägt sie nur bei wichtigen Spielen. Und beim Abwaschen, wenn Tobi zuschaut, weil er dann so lachen muss.',
    questions: [
      ReadingChoice(
        question: 'Warum steht Jasmin so früh auf?',
        options: [
          'Sie hat neben dem Sport viele andere Aufgaben.',
          'Sie arbeitet nachts in der Apotheke.',
          'Sie muss zum Flughafen.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Wo waren die Mannschaften während des Hagels?',
        options: ['zusammen in einer Kabine', 'im Bus', 'auf dem Platz'],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was schenkte die andere Torhüterin Jasmin?',
        options: ['einen Kuchen', 'einen Schal', 'Handschuhe'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Der FC Hafenrand hat das Finale gewonnen.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Tobi hat allen Spielerinnen Kuchen gegeben.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Jasmin verdient mit dem Fußball viel Geld.',
        answer: false,
      ),
    ],
  ),
  b2Reading83,
  b2Reading84,
  b2Reading85,
  ReadingPassage(
    id: 'b2-reading-15',
    levelCode: 'B2',
    afterLessonId: 'b2-41-infinitive-perfect-passive',
    title: 'Das leere Glas',
    titleTranslation: 'الكأس الفارغة',
    text: 'In dem Dorf, aus dem ich komme, gibt es ein Tabu, über das natürlich alle reden: den Streit der Brüder Wenzel. Niemand würde ihn in ihrer Gegenwart erwähnen, das wäre unangebracht. Aber sobald man irgendwo gemütlich zusammensitzt, um zu plaudern, kommt das Geplauder früher oder später bei den Wenzels an.\n\nDie beiden wohnten seit einundvierzig Jahren Tür an Tür und hatten seit neununddreißig Jahren kein Wort gewechselt. Der ältere, Korbinian, war Lehrer gewesen, sprach reinste Hochsprache und achtete auf jede Umgangsform. Der jüngere, Schorsch, hatte die Werkstatt und die Mundart vom Vater geerbt. Sein Dialekt war so stark, dass Touristen ihn für Holländisch hielten. „Der Akzent ist angeboren“, sagte er stolz, „den Anstand muss man lernen.“ Damit meinte er seinen Bruder.\n\nWorum es ging? Ums Erben, sagten die einen. Um eine Frau, sagten die anderen. Mein Vater wusste es besser: um ein Glas. Bei der Hochzeit ihrer Schwester habe Korbinian vor allen Gästen erklärt, man stoße mit Schorsch lieber nicht an, der habe schon genug. Es war vielleicht als Scherz gemeint. Aber der Tonfall, mein Junge, der Tonfall! Die Betonung auf dem Wort „genug“! So etwas kann einen Menschen kränken. Schorsch stellte sein volles Glas auf den Tisch und ging. Die Kränkung saß tief, und aus der Kränkung wurde ein Groll, und der Groll wurde alt.\n\nMan versuchte vieles. Der Pfarrer sprach von Versöhnung, die Schwester weinte, der Wirt schenkte aus. Keiner wollte einlenken. „Verzeihen?“, sagte Schorsch. „Keinesfalls. Niemals. Soll er doch kommen!“ – „Ich habe mir nichts vorzuwerfen“, sagte Korbinian, „keineswegs.“ Aber mein Vater, der gewissenhaft die Post austrug und nirgendwo so lange stehen blieb wie zwischen diesen zwei Türen, war sicher: Der alte Lehrer hatte ein schlechtes Gewissen. Jedes Jahr zu Weihnachten sah er ihn am Fenster stehen und zu Schorschs Tür hinüberschauen, bis das Licht ausging. Es fehlte ihm nur an der richtigen Sprache. Der Mann besaß den größten Wortschatz im ganzen Landkreis, und für einen einzigen Satz reichte er nicht. Seine Hemmung war stärker als sein Wunsch.\n\nIm letzten Winter fiel Schorsch von der Leiter. Nichts Schlimmes, das Bein. Drei Tage später sah mein Vater, dass vor seiner Tür der Schnee geräumt war. Am nächsten Tag auch. Es hatte die ganze Woche geschneit, und immer war der Weg um sechs Uhr frei. „Das ist halt der Winterdienst“, brummte Schorsch. In unserem Dorf gibt es keinen Winterdienst. „So sind sie eben, die Leute von der Gemeinde“, sagte mein Vater und machte ein ernstes Gesicht.\n\nAm Sonntag klopfte es. Schorsch hinkte zur Tür. Draußen stand Korbinian, mit Schneeschaufel, rotem Gesicht und einem Glas in der Hand. Das Glas war leer. Er hatte sich einen Satz zurechtgelegt, das konnte man sehen, wahrscheinlich einen sehr schönen. Aber heraus kam nur, leise und in schönstem Dialekt: „Host an Durscht?“ Neununddreißig Jahre lang hatte er keine Umgangssprache in den Mund genommen. Vor Aufregung begann er sogar zu nuscheln. Umgangssprachlich oder nicht: Schorsch verstand jedes Wort.\n\nWas dann gesprochen wurde, weiß keiner. Mein Vater sagt, er habe nur das Licht gesehen, das bis drei Uhr brannte, und einmal hemmungslos lautes Lachen gehört. Ob einer um Verzeihung bat? Ich denke, es war nicht nötig. Zu einem solchen Schritt muss man sich entschließen, und der Entschluss zählt mehr als die Rede. Man soll ja aufrichtig sein, aber Aufrichtigkeit kann auch heißen, dass man vierzig Zentimeter Schnee wegschaufelt. Als Wiedergutmachung ist das nicht schlecht. Alles wiedergutmachen kann sowieso keiner. Neununddreißig Jahre sind neununddreißig Jahre.\n\nFrüher war es bei uns verpönt, Schwäche zu zeigen, und manche fanden Gefühle fast unsittlich. Man sollte solche Dinge nicht tabuisieren. Seit dem Winter sitzen die beiden jeden Abend auf der Bank zwischen den Türen. Korbinian korrigiert die Grammatik, Schorsch betont absichtlich alles falsch, denn richtig betonen will er nicht. Im Dorf hat man ein neues Thema gebraucht, aber das macht nichts. Und wenn ein Tourist fragt, ob ein Foto erlaubt oder eher nicht angebracht sei, antworten sie gemeinsam, der eine auf Hochdeutsch, der andere auf Holländisch. Fehlverhalten, sagt Korbinian dann, könne man jedem nachsehen, außer einem falschen Genitiv.',
    questions: [
      ReadingChoice(
        question: 'Was war der Grund für den Streit?',
        options: [
          'ein verletzender Satz auf einer Hochzeit',
          'ein kaputtes Auto',
          'die Miete für die Werkstatt',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Wer räumte den Schnee weg?',
        options: ['der Winterdienst', 'Korbinian', 'der Vater des Erzählers'],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was machte Korbinian mit seinem Besuch deutlich?',
        options: [
          'Er wollte sich mit seinem Bruder vertragen.',
          'Er wollte sein Glas zurückhaben.',
          'Er wollte sich beschweren.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Die Brüder sprachen fast vierzig Jahre nicht miteinander.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement:
            'Der Vater des Erzählers hörte das ganze Gespräch der Brüder.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Heute sitzen die Brüder jeden Abend zusammen.',
        answer: true,
      ),
    ],
  ),
  b2Reading86,
  b2Reading87,
  ReadingPassage(
    id: 'b2-reading-16',
    levelCode: 'B2',
    afterLessonId: 'b2-43-comparisons',
    title: 'Der Toaster aus Feldkirchen',
    titleTranslation: 'محمّصة الخبز من فيلدكيرشن',
    text: 'Als der Fluss in jener Nacht über die Ufer trat, musste man halb Feldkirchen evakuieren. Der Katastrophenschutz stellte in der Turnhalle dreihundert Betten auf, der Rettungsdienst fuhr ohne Pause, und die Bundeswehr brachte Sandsäcke. Selten hat man in der Stadt eine solche Bereitschaft zu helfen gesehen. Wer Zeit hatte, konnte sich melden und mithelfen. Auch Ruben, 19, der eigentlich nur gekommen war, weil in seiner Wohnung das Licht nicht mehr ging.\n\n„Kannst du kochen?“, fragte ihn eine Sanitäterin. „Toast“, sagte Ruben. „Gut“, sagte sie, „dann bist du jetzt die Küche.“ Der einzige Toaster in der Halle gehörte einem alten Herrn namens Ferdinand Uhl. Er hatte ihn unter dem Arm getragen, als man ihn aus dem Boot hob, und er wollte ihn nicht loslassen. „Der hat 1964 zwölf Mark gekostet“, erklärte er jedem Sanitäter, der ihn untersuchen wollte. „Hochwertig. Langlebig. Den gebe ich nicht her.“\n\nRuben brauchte zwei Stunden, um ihn zu überreden. Danach toastete das Gerät neun Tage lang, ohne einmal abzukühlen, für jede Einsatzkraft und jedes Kind. Drei neue Geräte, die eine Firma gespendet hatte, waren nach dem zweiten Tag kaputt. „Sehen Sie“, sagte Uhl zufrieden, „minderwertig.“ Er saß auf einem Stuhl neben Ruben und reichte ihm das Brot. So kamen sie ins Gespräch.\n\nFrüher habe er seinen Wehrdienst geleistet, erzählte Uhl, denn damals gab es die Wehrpflicht, und jeder junge Mann musste sich zu etwas verpflichten: Armee oder Zivildienst. Ruben wusste nicht, was er werden wollte. Er hatte zwei Ausbildungen abgebrochen. „Je nachdem, wen ich frage“, sagte er, „bin ich faul oder sensibel.“ Uhl lachte. „Und was sagst du?“ Ruben betrachtete den Toaster. „Ich würde gern wissen, warum der noch geht.“\n\nIn der siebten Nacht nahmen sie ihn auseinander, auf einem Handtuch, mit dem Taschenmesser. Es war einfach: eine Feder, ein Draht, vier Schrauben. Nichts war geklebt. „Man kann alles aufmachen“, sagte Ruben überrascht. „Früher hat man Dinge so gebaut“, sagte Uhl, „dass man sie versteht. Heute haben wir eine riesige Auswahl, aber keinen Schraubenzieher.“ Das Wort Wegwerfgesellschaft fiel in dieser Nacht mehrmals, meistens mit einem Schimpfwort davor.\n\nNach dem Einsatz ging das Wasser zurück, die Menschen kehrten heim, und Ruben hätte wieder auf seinem Sofa sitzen können. Stattdessen bewarb er sich um einen Freiwilligendienst, ein Jahr lang, in einer Werkstatt für alte Geräte. „Der Freiwillige, der Fragen stellt, ist mir lieber als drei, die nicken“, sagte die Meisterin. Dort lernte er, dass der Preis wenig verrät. Es gibt Geräte, die kostspielig sind und nach zwei Jahren sterben, und andere, die erschwinglich sind und ewig halten. Manche tragen ein Gütesiegel, das sich der Hersteller selbst ausgedacht hat. Ein Testsieger war einmal so gebaut, dass man ihn zerstören musste, um den Filter zu wechseln.\n\nAus dem Jahr wurden drei. Dann hatte Ruben eine Idee, für die ihn alle warnten. Er wollte einen Toaster bauen, der höchstens vier Schrauben hat und den ein Kind reparieren kann. „Je einfacher, umso besser“, sagte er. Das Preis-Leistungs-Verhältnis, erklärten ihm Fachleute, sei schlecht, weil ein Kunde, der nie wieder einen Toaster kaufe, kein guter Kunde sei. Uhl sagte: „Dann verkauf ihn an Leute, die frühstücken wollen.“ Er gab ihm das erste Geld, zwölf Euro.\n\nHeute arbeiten in der Halle am Fluss, wo damals die Betten standen, elf Menschen. Ihre Toaster sind nicht schön. Ihre Langlebigkeit ist noch nicht bewiesen, dafür sind sie zu jung. In einer Zeitschrift stand, das Gerät sei mit den großen Marken nicht vergleichbar, und das war als Lob gemeint. In jeder Schachtel liegt ein kleiner Schraubenzieher, dazu eine Zeichnung, die auch Kinder verstehen, und ein Zettel mit der Telefonnummer der Werkstatt. Zwei Produkte, meint Ruben, könnten auf dem Papier gleichwertig sein, aber nur eines davon lade dich ein, es kennenzulernen.\n\nFerdinand Uhl ist im vergangenen Herbst gestorben, mit 93. In seinem Testament stand ein einziger Satz über Haushaltsgeräte. Der alte Toaster steht nun in Rubens Küche. Jeden Morgen um sieben macht er zwei Scheiben, etwas zu dunkel. Manchmal kommen Leute und fragen, ob das Ding verkäuflich sei. Dann schüttelt Ruben den Kopf und sagt, was Uhl auch immer sagte: Den gebe ich nicht her.',
    questions: [
      ReadingChoice(
        question: 'Warum brauchte man Rubens Hilfe in der Halle?',
        options: [
          'Man brauchte jemanden, der Boote fährt.',
          'Man brauchte jemanden, der Essen macht.',
          'Man brauchte einen Arzt.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was war an Uhls Toaster besonders?',
        options: [
          'Er war sehr teuer gewesen.',
          'Er war alt und funktionierte trotzdem.',
          'Er war ganz neu.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was machen die elf Menschen in der Halle heute?',
        options: [
          'Sie verkaufen Betten.',
          'Sie backen Brot.',
          'Sie bauen Toaster.',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Fachleute fanden Rubens Idee sofort gut.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Rubens Toaster kann man leicht selbst reparieren.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Ruben hat den alten Toaster verkauft.',
        answer: false,
      ),
    ],
  ),
  b2Reading88,
  b2Reading89,
  ReadingPassage(
    id: 'b2-reading-17',
    levelCode: 'B2',
    afterLessonId: 'b2-46-nouns-from-adjectives',
    title: 'Suppe für das Weltall',
    titleTranslation: 'حساء للفضاء',
    text: '„Sie wollen was?“, fragte der Mann am Telefon. „Linsensuppe“, wiederholte Teresa Blum. „Ins Weltall.“ Es war das elfte Gespräch dieser Art, und Teresa war schon ein wenig niedergeschlagen. Sie ist Köchin, nicht Ingenieurin, und die Raumfahrt kannte sie bis vor drei Jahren nur aus dem Fernsehen.\n\nAlles begann damit, dass eine Astronautin in ihr Restaurant kam. Sie hieß Ida Marwitz und hatte gerade sechs Monate in einer Umlaufbahn um die Erde verbracht. Teresa stellte ihr eine Suppe hin, und Ida begann zu weinen. „Oben schmeckt alles nach Pappe“, sagte sie. „Man isst, ohne dass man es merkt.“ Ohne Schwerkraft steigt den Menschen das Blut in den Kopf, die Nase ist zu, und das Essen verliert seinen Geschmack. Deshalb gibt man oft einen Geschmacksverstärker hinein. Manch ein Astronaut esse irgendwann kaum noch etwas, erzählte Ida. Die Ärzte warnten vor Mangelernährung.\n\nAn diesem Abend las Teresa zum ersten Mal die Zutatenliste einer Weltraummahlzeit. Sie war länger als ihre Speisekarte. Ein Konservierungsmittel, ein Farbstoff, noch ein Zusatzstoff, dessen Namen sie nicht aussprechen konnte. Nach dem Lebensmittelgesetz war das alles erlaubt, denn die Haltbarkeit musste mindestens zwei Jahre betragen. „Zwei Jahre haltbar war auch das Brot meiner Oma“, sagte Teresa, „nur wollte es dann keiner mehr essen.“ Sie beschloss, es besser zu machen. Bei ihr gibt es kein Fleisch aus Massentierhaltung. Die Hühner ihres Bruders leben artgerecht auf einer Wiese, und den nächsten Schlachthof kennt sie persönlich. Warum sollte das hundert Kilometer weiter oben nicht gelten?\n\nDann kam das erste Hindernis: das Gerede. „Die Suppen-Tante“ nannte man sie in der Stadt. Das zweite war ihre eigene Angst. Es kostete sie große Überwindung, vor Fachleuten zu sprechen, die in Zahlen dachten. Wie hoch? Vierhundert Kilometer Höhe. Wie groß? Der Beutel dürfe in der Breite neun Zentimeter messen, in der Tiefe drei. Und keine Krümel! Ein Krümel, der durch die Station schwebt, kann ein Gerät zerstören. Die erste Suppe platzte bei der Prüfung. Die zweite klebte derart fest im Beutel, dass man sie herausschneiden musste. Die dritte war gut, aber da war das Geld weg.\n\n„Anstatt dass du endlich aufhörst“, schimpfte ihr Bruder, „kaufst du noch mehr Linsen!“ An dem Abend war ihre Niedergeschlagenheit so groß, dass sie den Topf in den Hof warf. Es war ein weiter Wurf, die Nachbarn klatschten. Man kann jeden Menschen entmutigen, wenn man lange genug den Kopf schüttelt. Was hilft dagegen? Ermutigung, sagt Teresa, und die kommt meistens von einer Seite, von der man sie nicht erwartet. Am nächsten Morgen stand der Topf vor ihrer Tür, sauber geputzt. Darin lag ein Zettel: „Selbst wenn das nie etwas wird, möchten wir die Suppe probieren. Haus 7, dritter Stock.“\n\nAlso kochte sie für Haus 7. Dann für Haus 8. Die Nachbarn testeten, stritten, stimmten ab. Mit Schwung ging es nun voran. Teresa ist hartnäckig, das hat sie von ihrer Mutter, und Hartnäckigkeit braucht man, wenn man siebenundvierzig Versionen einer Suppe kocht. Es war weniger der große Sprung als viele kleine Schritte. „Durchhaltevermögen klingt so heldenhaft“, meint sie. „In Wirklichkeit steht man in der Küche und schneidet Zwiebeln.“\n\nIm März startete die Rakete. Zwischen einem neuen Satelliten und zwei Tonnen Technik lagen sechs kleine Beutel. Teresa saß mit Haus 7 und Haus 8 vor dem Bildschirm. Man sah, wie Ida mit einem Griff den ersten öffnete. Eine kleine rote Kugel aus Suppe schwebte vor ihrem Gesicht. Sie schnappte danach wie ein Fisch. Lange sagte sie nichts. Dann sagte sie: „Da fehlt Salz.“ Die ganze Straße jubelte, denn darüber hatten sie seit Wochen gestritten.\n\nHeute arbeitet Teresa beharrlich an Version achtundvierzig. Man kann scheitern, sagt sie, aber dann soll man bitte mit warmem Bauch scheitern. Sie besucht oft Schulen, um Kinder zu ermutigen, die sich nichts zutrauen. „Muss man klug sein, um etwas ins All zu schicken?“, fragte neulich ein Junge. „Wie auch immer du es nennst“, antwortete Teresa, „du musst vor allem deine Angst überwinden. Und du brauchst einen Satelliten, eine Rakete und gute Nachbarn. Die Nachbarn sind am wichtigsten.“ Der Satellit übrigens schickt seitdem Bilder von der Erde. Auf einem davon, behauptet Haus 7, könne man den Topf sehen.',
    questions: [
      ReadingChoice(
        question: 'Warum weinte die Astronautin im Restaurant?',
        options: [
          'Die Suppe war zu heiß.',
          'Endlich schmeckte ihr wieder etwas.',
          'Sie hatte ihre Arbeit verloren.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was passierte mit der ersten Suppe bei der Prüfung?',
        options: [
          'Der Beutel ging kaputt.',
          'Sie schmeckte zu salzig.',
          'Sie wurde schlecht.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Wer half Teresa, als sie aufgeben wollte?',
        options: ['ihr Bruder', 'ein Ingenieur', 'die Nachbarn'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Teresa hat Technik studiert.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Der Astronautin fehlte in der Suppe noch etwas.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Teresa findet Nachbarn wichtiger als die Rakete.',
        answer: true,
      ),
    ],
  ),
  b2Reading90,
  b2Reading91,
  b2Reading92,
  ReadingPassage(
    id: 'b2-reading-18',
    levelCode: 'B2',
    afterLessonId: 'b2-49-shortening-compounds',
    title: 'Der Staat hinter dem Campingplatz',
    titleTranslation: 'الدولة التي خلف المخيّم',
    text: 'Mein Beruf klingt schöner, als er ist: Ich schreibe Reiseführer. Früher dachte ich, das sei eine einzige Entdeckungsreise. In Wahrheit prüft man, ob die Dusche in Zimmer 9 funktioniert, und überlegt, ob eine Kirche „sehenswert“ oder nur „empfehlenswert“ ist. Reiselustig war ich nach zwanzig Jahren längst nicht mehr. Meine Texte waren kaum noch lesenswert, das wusste ich selbst. Die Chefin meinte, mir fehle die Motivation. „Fahr doch mal irgendwohin, wo noch keiner war“, sagte sie, um mich zu motivieren. Ich blieb pessimistisch. Wo gibt es das noch? Jede Bucht ist überlaufen, an jedem Aussichtspunkt steht schon ein Pauschaltourist mit einem Eis, und der Massentourismus hat den letzten Strand erreicht.\n\nDann fand ich auf einer alten Karte einen weißen Fleck. Er lag genau auf der Grenze zwischen zwei Ländern, die beide zur EU gehören, hinter einem Campingplatz. Die Karte war fehlerhaft, dachte ich. Sie war es nicht.\n\nDer Weg endete an einem Tor. Daneben saß eine Frau im Bademantel. „Grenzkontrolle“, sagte sie freundlich. „Haben Sie Obst dabei?“ Ich gab ihr einen Apfel. Sie aß ihn und drückte mir einen Stempel in den Pass, eine Ente. „Willkommen in Zwischenland“, sagte sie. „Sie sind heute schon der zweite. Es ist ein ereignisreicher Tag.“ Ich fand ihn auch ereignisreich.\n\nBei einer Messung vor hundert Jahren, erklärte sie mir, habe man vier Hektar vergessen. Kein Land wollte sie haben. Also gründeten neunzehn Dauercamper dort eine Vereinigung und später einen Staat. Es gab eine Verfassung mit drei Sätzen, die an der Tür des Waschhauses hing. Erstens: Jeder darf bleiben. Zweitens: Wer kocht, muss nicht abwaschen. Drittens: Nach 22 Uhr ist Ruhe. Die Währung war die Wäscheklammer. Für zwei bekam man einen Kaffee, für fünf einen Haarschnitt. „Unser Binnenmarkt ist stabil“, sagte der Finanzminister, der gerade Kartoffeln schälte.\n\nIch blieb eine Woche, um das Land zu erkunden. Zu Fuß dauert das elf Minuten. Das Leben dort ist abwechslungsreich, denn die Ämter wechseln jeden Montag. Man wird Präsidentin, Müllmann, Botschafterin. Einmal in der Woche trifft man sich mit großer Regelmäßigkeit zum Streiten. Das sei sinnvoll, meinten alle, sonst streite man ja jeden Tag. Ich lernte Herrn Bolle kennen, den Botschafter bei den Enten, einen Mann mit viel Temperament, und Frau Sievers, die Frau vom Tor, die einmal Professorin für Recht gewesen war. „Das Problem großer Staaten ist nicht der Egoismus“, erklärte sie mir. „Egoistisch sind wir auch. Aber bei uns muss der Egoist am nächsten Morgen neben dir die Zähne putzen.“\n\nAußenpolitik gab es ebenfalls. Man wollte der Europäischen Union beitreten. „Die Europäische Union“ stand fett gedruckt auf einem Ordner, in dem genau zwei Briefe lagen. Im ersten fragte Zwischenland, wie man ein Mitgliedsstaat werde. Im zweiten antwortete jemand, das Schreiben sei bei der falschen Stelle eingegangen. Mit dem Campingplatz nebenan hatte man immerhin ein Abkommen geschlossen: Freizügigkeit für alle Hunde. Und im Winter, wenn der Kiosk zu war, gab es sogar ein militärisches Bündnis gegen die Wildschweine.\n\nNatürlich habe ich mich gefragt, wie ich auf das Ganze reagieren sollte. Meine erste Reaktion war Unverständnis. War das nicht Kinderkram? Aber am dritten Abend saß ich mit zwölf Fremden um einen Topf Suppe, niemand sah auf ein Handy, und ein Junge erklärte mir mit großer Kreativität, warum Enten kein Visum brauchen. Mir fiel auf, dass ich seit Tagen nichts bewertet hatte. Kein Stern, kein Punkt. Intelligenz, sagte Frau Sievers einmal, sei die Fähigkeit, sich einen anderen Zustand vorzustellen. Wer intelligent sei, lache darüber. Wer weise sei, ziehe hin.\n\nBeim Abschied fragte sie, ob ich über Zwischenland schreiben würde. Am Grenzübergang hatte sich eine kleine Gruppe versammelt. Alle taten, als sei es ihnen egal. Ich dachte an die Busse, an die Pauschaltouristen, an die Selfies vor dem Waschhaus. Unberührt ist ein Ort ja nur so lange, bis jemand schreibt, er sei unberührt.\n\nIm neuen Reiseführer steht nun auf Seite 84: „Hinter dem Campingplatz gibt es nichts Besonderes. Ein paar Enten.“ Die Chefin fand den Satz pessimistisch. Dabei habe ich noch nie etwas so optimistisch gemeint. Zwischen Pessimismus und Optimismus liegen manchmal nur vier Hektar. Meine Miete zahle ich weiterhin in Euro. Aber in meiner Jackentasche habe ich immer sieben Wäscheklammern, für einen Kaffee und einen Haarschnitt.',
    questions: [
      ReadingChoice(
        question: 'Warum war der Erzähler am Anfang unzufrieden?',
        options: [
          'Seine Arbeit machte ihm keine Freude mehr.',
          'Er durfte nicht mehr reisen.',
          'Er hatte seinen Pass verloren.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Womit bezahlt man in Zwischenland?',
        options: ['mit Euro', 'mit Äpfeln', 'mit Wäscheklammern'],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Warum schreibt der Erzähler nur wenig über Zwischenland?',
        options: [
          'Es hat ihm dort nicht gefallen.',
          'Er hat alles vergessen.',
          'Er möchte, dass der Ort ruhig bleibt.',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Zwischenland gehört heute zur Europäischen Union.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Die Ämter wechseln dort jede Woche.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Frau Sievers hat früher an einer Universität gearbeitet.',
        answer: true,
      ),
    ],
  ),
  b2Reading93,
  b2Reading94,
  b2Reading95,
  ReadingPassage(
    id: 'b2-reading-19',
    levelCode: 'B2',
    afterLessonId: 'b2-52-opinion-essay',
    title: 'Dreißig Tage offline',
    titleTranslation: 'ثلاثون يوماً بلا إنترنت',
    text: '„Handys: Fluch oder Segen?“ Als Herr Wiesner das Thema der Erörterung an die Tafel schrieb, ging ein Stöhnen durch die Klasse 11a. „Nicht schon wieder“, sagte Lennart. „Wir erörtern das seit der fünften Klasse. Am Ende schreiben alle: Es kommt darauf an.“ Herr Wiesner legte die Kreide weg. Er ist kein Mann, der gern um den heißen Brei reden will. „Gut“, sagte er. „Dann machen wir es anders. Wer glaubt, dass er dreißig Tage ohne schafft, stellt eine These auf und beweist sie. Mit Zahlen.“\n\nElf von sechsundzwanzig machten mit. Die anderen fünfzehn sollten sie beobachten. Zuerst musste man messen, wie es vorher war. Durchschnittlich lag die Bildschirmzeit bei sechs Stunden und zwölf Minuten. Amira malte dazu eine Grafik, um die Zahl zu veranschaulichen. Ein Kreisdiagramm zeigte den Tag: Der größte Anteil war der Schlaf, gleich danach kam das Handy, dann die Schule. „Das Diagramm ist deprimierend“, sagte Lennart. „Die Statistik ist noch schlimmer“, sagte Amira. „Der Durchschnitt hat sich seit der achten Klasse verdoppelt.“ Dass Zahlen sich verdoppeln können, ohne dass man es merkt, das fanden alle unheimlich. Eine weitere Verdopplung war immerhin unmöglich, denn dann bliebe keine Zeit mehr zum Atmen.\n\nDie ersten Tage waren hart. Zwei bekamen schon am Vorabend kalte Füße. Kalte Füße bekommen kann jeder, sagte Herr Wiesner und wollte ein Auge zudrücken: Musik war erlaubt. Lennart, sonst immer der Lauteste, konnte plötzlich mitten im Satz den Faden verlieren, nur weil seine Hand zur Tasche zuckte. Er dachte zuerst, man wolle ihn auf den Arm nehmen, als Amira diese Bewegung zählte: vierundneunzigmal an einem Tag. „Ich bin nicht süchtig“, sagte er. Aber er sagte es leise. Sucht, das war doch etwas mit Spritzen und Bahnhöfen.\n\nIn der zweiten Woche änderte sich der Ton. Jette, die im Netz fast neuntausend Leuten ihre Zeichnungen zeigt und von allen nur „die Influencerin“ genannt wird, wollte Herrn Wiesner unter vier Augen sprechen. Ein echter Influencer sei sie ja gar nicht, sagte sie. Seit Monaten schrieben ihr Unbekannte jeden Abend, wie hässlich sie sei. Cybermobbing kannte Jette aus dem Unterricht. Dass es sie selbst betraf, hatte sie niemandem gesagt. Man kann lange den Kopf in den Sand stecken. „Es ist die erste Woche, in der ich durchschlafe“, sagte sie. Herr Wiesner war nie jemand, der schnell sprach. An diesem Tag schwieg er besonders lange. Dann half er ihr, die Nachrichten zu speichern und Anzeige zu erstatten. Wer andere mobben will, rechnet mit dem Schweigen der Opfer.\n\nDanach redete die Klasse anders miteinander. Jemand musste das Eis brechen, und es war ausgerechnet Lennart. „Ich habe bei so etwas einmal mitgelacht“, sagte er. „Ich muss Tomaten auf den Augen haben, dass ich nicht gemerkt habe, was das ist.“ Über Privatsphäre stritten sie nun nicht mehr, weil es im Lehrplan stand. Es gab Freundschaften, die in diesem Monat zu schrumpfen schienen, und andere, die wuchsen. Manche dachten am zwanzigsten Tag, sie würden bald die Nase voll haben. Aber keiner stieg aus.\n\nAm Ende hing ein Säulendiagramm an der Wand. Es gab eine Zunahme beim Schlaf, fast eine Stunde pro Nacht, und eine Abnahme beim Streit zu Hause. Bei den Noten passierte gar nichts. Eltern, die mit einem Wunder gerechnet hatten, konnten da nur aus allen Wolken fallen. Wer dachte, nach dreißig Tagen würden alle auf Wolke sieben schweben, irrte sich auch. „Mir war oft langweilig“, schrieb Amira. „Das hatte ich vergessen. Es ist gar nicht so schlimm.“\n\nWelche Schlussfolgerung zieht man daraus? Lennart, der für die Gruppe schrieb, tat sich schwer. Man könnte leicht schlussfolgern, dass Handys böse sind, notierte er. Dagegen lasse sich vieles einwenden: Ohne Netz hätte Jette nie jemand für ihre Bilder gelobt. Der Suchtfaktor sei keine Erfindung von Lehrern, aber Verbote seien nicht stichhaltig begründet, solange die Eltern beim Essen selbst tippten. Der Schwerpunkt seiner Arbeit lag auf einem Satz, den er dreimal durchgestrichen und dreimal wieder hingeschrieben hatte: „Es geht nicht darum, wie lange ich auf den Bildschirm schaue, sondern wer dabei zurückschaut.“\n\n„Und?“, fragte Lennart, als er das Heft zurückbekam. „Man muss auch mal Schwein haben“, sagte Herr Wiesner. „Du hast das Thema getroffen.“ Es war eine Eins. Am letzten Tag durften alle ihre Handys wieder einschalten. Sie lagen in einer Kiste auf dem Lehrertisch und begannen gleichzeitig zu brummen wie ein Bienenstock. Einige griffen sofort zu. Jette ließ ihres noch liegen. „Bis morgen“, sagte sie. Die Klasse 11b fängt nächste Woche an. Man sollte ihnen die Daumen drücken. Es wäre schade, wenn die Sache doch noch ins Wasser fallen würde.',
    questions: [
      ReadingChoice(
        question: 'Was war Herrn Wiesners Idee?',
        options: [
          'Die Schüler sollten alle Handys verkaufen.',
          'Die Schüler sollten ihre Meinung mit einem Versuch beweisen.',
          'Die Schüler sollten mehr Hausaufgaben machen.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Welches Problem hatte Jette?',
        options: [
          'Sie hatte schlechte Noten.',
          'Ihr Handy war kaputt.',
          'Sie bekam böse Nachrichten.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was hat sich bei den Teilnehmern verändert?',
        options: [
          'Sie schliefen länger.',
          'Sie bekamen bessere Noten.',
          'Sie stritten mehr mit den Eltern.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Die ganze Klasse verzichtete auf das Handy.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Während des Versuchs durften die Schüler Musik hören.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Lennart findet, dass Handys nur Nachteile haben.',
        answer: false,
      ),
    ],
  ),
  b2Reading96,
  b2Reading97,
  b2Reading98,
  ReadingPassage(
    id: 'b2-reading-20',
    levelCode: 'B2',
    afterLessonId: 'b2-55-register-summary',
    title: 'Hochachtungsvoll, Rosa Klein',
    titleTranslation: 'مع فائق الاحترام، روزا كلاين',
    text: 'Rosa Klein hat ihren ersten Beschwerdebrief mit 52 Jahren geschrieben, an einem Küchentisch, über den Wasser tropfte. Die Decke war seit Oktober nass, der Vermieter seit Oktober nicht erreichbar. Rosa putzte damals Büros. Die Schule hatte sie mit vierzehn verlassen müssen. „Bei uns zu Hause gab es zwei Bücher“, erzählt sie, „ein Kochbuch und ein Telefonbuch.“ Bildungsfern nennt man das heute. Sie findet das Wort seltsam. „Als wäre die Bildung ein Berg, der weit weg ist. Dabei wohnte sie eine Straße weiter, nur hat uns niemand die Adresse gesagt.“\n\nDer erste Satz ihres Briefes lautete: „Das ist eine Zumutung, Sie Trottel!!!“ Eine Antwort kam nicht. Beim Putzen in einer Kanzlei erzählte sie der Rechtsanwältin davon. Die lachte nicht. „Der Inhalt stimmt“, sagte sie, „aber der Stil. Schreiben Sie nicht, was Sie fühlen. Schreiben Sie, was passiert ist, was Sie verlangen und bis wann.“ Rosa versuchte es noch einmal, in der Pause, auf der Rückseite einer alten Folie. Sie wolle den Zustand der Decke beanstanden. Eine Nachbesserung müsse bis zum 15. März erfolgen. Ein tropfendes Bett sei unzumutbar, ein Eimer im Flur gerade noch zumutbar. Andernfalls würde sie sich gezwungen sehen, eine Mietminderung vorzunehmen, und auch rechtliche Schritte seien möglich. Drei Tage später stand der Vermieter mit Blumen vor der Tür. Man wolle sie sogar entschädigen.\n\n„Ich habe den Brief zehnmal gelesen“, sagt Rosa. „Es waren gar nicht meine Wörter. Aber es war meine Wut, nur mit Krawatte.“ Bald schrieb sie für das halbe Haus. Herr Sandu hatte eine Beanstandung beim Telefonanbieter, die Studentinnen im Dachgeschoss wollten ihre Heizung bemängeln. Rosa hörte zu, stellte Fragen und schrieb. Und sie merkte, was ihr fehlte. Mit 54 ging sie zum ersten Mal in einen Kurs der Erwachsenenbildung. Sie saß in der letzten Reihe und verstand die Hälfte. Beim zweiten Mal saß sie in der ersten. Wortschatz, Grammatik, Mietrecht: Ihr Bildungsweg sah aus wie ein Stadtplan ohne Straßennamen, aber sie kam voran. Sich fortbilden könne man ein Leben lang, sagt sie, man müsse nur aufhören, sich dafür zu entschuldigen.\n\nDer Rechtsanwalt im Büro nebenan nannte es eine Marktlücke. Tausende verlieren jedes Jahr Geld, weil sie einen Brief nicht verstehen oder keinen schreiben können. Aus der Idee wurde ein kleines Start-up mit drei Leuten: Rosa, einer der Studentinnen und Herrn Sandu, der gut mit Zahlen umgehen kann. Ihre Innovation ist nicht besonders innovativ, geben sie zu. Es ist ein Raum mit Tischen, Tee und jemandem, der Zeit hat. Wer kommt, bekommt seinen Brief nicht geschrieben. Er lernt, ihn selbst zu schreiben. Das dauert länger, aber der Lernerfolg bleibt.\n\nVor zwei Jahren lud man Rosa zu einem Kongress ein. Sie sollte vor vierhundert Fachleuten einen Vortrag halten. Lampenfieber? „Mir war drei Tage lang schlecht.“ Die Studentin half ihr bei der Gliederung. Der Text sollte sich gliedern wie ein guter Brief: Was ist passiert, was wollen wir, bis wann? Zuerst ein kurzer Überblick, dann zwei Beispiele, am Schluss eine Zusammenfassung. Rosa schrieb für jeden Teil eine Stichwortkarte. Dann stand sie oben, das Licht war hell, und die Karten fielen ihr aus der Hand. Vierhundert Menschen sahen zu, wie sie über den Boden segelten.\n\n„Meine Damen und Herren“, sagte Rosa in die Stille, „so fühlt es sich an, wenn man einen Brief vom Amt bekommt.“ Ein Zuhörer in der dritten Reihe begann zu lachen, eine Zuhörerin klatschte, dann klatschten alle. Danach musste sie nichts mehr vortragen. Sie erzählte einfach. In der Fragerunde wollte ein Professor wissen, welches Fachwissen ihre Arbeit eigentlich voraussetze. Auf eine solche Frage muss man eingehen. Auf den Ton, meint Rosa, nicht. „Zuhören“, antwortete sie. „Das steht in keiner Fortbildung. Und Allgemeinbildung ist für mich, dass man weiß, wen man fragen kann.“ Die Zeitungen konnten ihre Sätze am nächsten Tag fast wörtlich wiedergeben.\n\nHeute ist Rosa Klein 67. Zweimal in der Woche sitzt sie noch immer an dem Tisch neben der Tür. Die meisten kommen mit einem Umschlag, den sie wochenlang nicht geöffnet haben. Dann sagt Rosa: „Lesen Sie mir vor, was Sie verstehen. Den Rest holen wir uns.“ Manchmal ist es nur ein einziges Wort. Manche Texte sind stilistisch schrecklich, voller Zorn und Ausrufezeichen, und oft findet sie, dass diese ersten Fassungen die ehrlichsten sind. Man hebt sie auf, in einem dicken Ordner. Gehoben, sagt sie, sei eine Sprache nicht, wenn sie schwierig klinge, sondern wenn sie jemanden hochhebe.\n\nFragt man sie, ob sie ihr Leben kurz zusammenfassen könne, überlegt sie eine Weile. An der Wand hinter ihr hängt, gerahmt, der allererste Brief, mit einem Wasserfleck in der Ecke. „Lebenslang lernen, das klingt wie eine Strafe“, sagt sie dann. „Für mich war es der Freispruch.“ Dann klopft es, und ein junger Mann steht in der Tür, einen Umschlag in der Hand. Rosa schiebt ihm den Stuhl hin. „Setzen Sie sich“, sagt sie. „Tee?“',
    questions: [
      ReadingChoice(
        question: 'Warum schrieb Rosa ihren ersten Brief?',
        options: [
          'Sie hatte ihre Arbeit verloren.',
          'In ihrer Wohnung tropfte Wasser von der Decke.',
          'Sie wollte eine neue Wohnung mieten.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Welchen Rat gab die Rechtsanwältin?',
        options: [
          'den Vermieter anzurufen',
          'sachlich zu schreiben, was passiert ist',
          'sofort auszuziehen',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was geschah bei dem Vortrag?',
        options: [
          'Niemand hörte zu.',
          'Rosa ließ ihre Karten fallen.',
          'Das Licht ging aus.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement:
            'In Rosas Raum schreiben Fachleute die Briefe für die Leute.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Rosa war mit über fünfzig zum ersten Mal in einem Kurs für Erwachsene.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Rosa hat den ersten Brief weggeworfen.',
        answer: false,
      ),
    ],
  ),
];
