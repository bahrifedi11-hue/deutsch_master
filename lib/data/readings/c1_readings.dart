import '../../models/reading.dart';
import 'c1_short_readings.dart';

/// نصوص القراءة لمستوى C1 بترتيب الدروس: 20 نص طويل من الأقصر للأطول، وبيناتهم
/// الـ92 القصار متاع كل نهار (`c1_short_readings.dart`).
/// محتوى أصلي، والأسماء والأماكن خيالية.
const c1Readings = <ReadingPassage>[
  c1Reading21,
  c1Reading22,
  c1Reading23,
  c1Reading24,
  ReadingPassage(
    id: 'c1-reading-01',
    levelCode: 'C1',
    afterLessonId: 'c1-02-let-alone',
    title: 'Ein Euro für alle',
    titleTranslation: 'يورو واحد للجميع',
    text: 'Im Theatercafé von Hallstein kostet der Kaffee einen Euro, und zwar für jeden. Wer mehr zahlen möchte, darf das tun; wer weniger hat, zahlt eben weniger. Die Idee klingt plausibel, doch um dieses Café ist ein heftiger Diskurs entstanden. Inwieweit soll ein Betrieb leisten, was eigentlich der Sozialstaat leisten müsste?\n\nDie Wirtin Nora Feld weiß, inwiefern Armut unsichtbar macht. Ihre Mutter arbeitete für einen Niedriglohn, und das Geld reichte kaum für die Miete, geschweige denn für ein Stück Kuchen im Café. „Existenzangst ist wie ein Geräusch, das nie aufhört“, sagt sie. „Man geht nicht mehr aus und lädt niemanden ein, ganz zu schweigen von Urlaub. Teilhabe heißt für mich: Jeder kann sich an einen Tisch setzen.“\n\nNicht alle sind begeistert. Der Wirt von gegenüber findet das Projekt nur insoweit gut, als es ehrlich gemeint sei. Es beruhige aber das Gewissen der Reichen und könne sogar Menschen benachteiligen, die ihre Preise nicht senken können. „Von einem billigen Kaffee wird die Welt nicht gerechter“, meint er. „Wer glaubt, dass ein Café gegen das Verelenden ganzer Viertel hilft, folgt einem Trugschluss. Dazu braucht es Umverteilung, gute Schulen und eine Grundsicherung, die mehr ist als ein Existenzminimum.“\n\nDie Kontroverse wurde bald auch in der Zeitung geführt, und zwar überraschend differenziert. Ein Leser wollte die Kritik mit Zahlen untermauern: In Hallstein lebe jede fünfte Familie in einer prekären Lage. Eine Leserin versuchte, genau dieses Argument zu entkräften. Die Prämisse, dass Hilfe nur vom Staat kommen dürfe, sei falsch. Gegen Benachteiligung helfe beides, das Gesetz und der Nachbar. Echte Chancengleichheit beginne erst recht im Alltag.\n\nNora Feld liest die Briefe gern. „Kontrovers ist gut“, sagt sie, „das bringt Gäste.“ Die Rechnung geht übrigens auf, soweit man das nach einem Jahr sagen kann. Etwa ein Drittel zahlt mehr als einen Euro, die Hälfte genau einen, der Rest weniger. Nur insofern hat sie sich geirrt, als sie dachte, die Armen würden zuerst kommen. Sie kamen zuletzt, vorsichtig und in ihren besten Mänteln. Die Plausibilität ihrer Idee misst sie heute nicht am Geld. Auf Tisch vier liegt jeden Morgen eine Blume. Niemand weiß, wer sie bringt. Prekär, sagt Nora, sei nur eines: dass der Kaffee manchmal schon um drei Uhr leer ist.',
    questions: [
      ReadingChoice(
        question: 'Was ist an dem Café besonders?',
        options: [
          'Es gibt dort nur Gäste ohne Geld.',
          'Man entscheidet selbst, wie viel man zahlt.',
          'Der Kaffee ist immer kostenlos.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was kritisiert der Wirt von gegenüber?',
        options: [
          'Ein Café löst das Problem der Armut nicht.',
          'Der Kaffee schmeckt nicht gut.',
          'Die Gäste sind zu laut.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Eine Leserin meint, dass sowohl das Gesetz als auch die Nachbarn helfen sollten.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Die ärmeren Gäste kamen gleich am ersten Tag.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Nora ärgert sich über die Diskussion in der Zeitung.',
        answer: false,
      ),
    ],
  ),
  c1Reading25,
  c1Reading26,
  c1Reading27,
  c1Reading28,
  c1Reading29,
  c1Reading30,
  ReadingPassage(
    id: 'c1-reading-02',
    levelCode: 'C1',
    afterLessonId: 'c1-05-text-connectors',
    title: 'Die Nacht, in der das Wasser kam',
    titleTranslation: 'الليلة التي جاء فيها الماء',
    text: 'Unsere Kolumnistin Ilse Brandner schreibt sonst jede Woche eine Glosse, kurz, pointiert und meistens über ihren Hund. Diesmal bat die Redaktion sie um etwas anderes. Der Kolumnist, der über die Politik schreibt, war krank, und infolgedessen erschien im Feuilleton ihr Bericht über eine Nacht im Rathaus.\n\n„Um 23 Uhr war es nur Regen. Um Mitternacht stand das Wasser im Keller der Schule, und der Bürgermeister rief den Krisenstab zusammen. Ich durfte dabei sein, vorbehaltlich der Zusage, keine Namen zu nennen. Acht Leute saßen um einen Tisch, auf dem kalte Pizza lag. Für den Ernstfall gab es zwar einen Plan, nur dass er von 1988 stammte. Darin stand, man solle ein Fax schicken.\n\nDass die Lage sich zuspitzen würde, war klar, als der Strom ausfiel. Es kam zu einem Engpass bei den Sandsäcken, wobei niemand wusste, wer sie bestellt hatte. Zwei Männer schrien einander an, und einen Moment lang drohte der Streit zu eskalieren. Da stand eine Frau vom Technischen Hilfswerk auf. ‚Wir haben eine Notlage und keine Talentshow‘, sagte sie ruhig. Es war die beste Art zu deeskalieren, die ich je gesehen habe. Sei es ihr Ton, sei es ihre gelbe Jacke: Plötzlich hörten alle zu.\n\nFerner lernte ich in dieser Nacht, wie ein Staat funktioniert. Den Notstand kann man nicht einfach ausrufen, dafür gibt es eine Verordnung mit vielen Paragrafen. Der Jurist im Raum las sie mit einer Taschenlampe. Die Rechtslage war klar, gleichwohl hatte er einen Vorbehalt: In Paragraf 7 fand er eine Gesetzeslücke. Durfte man die private Turnhalle ohne Erlaubnis öffnen? Allenfalls mit einer Ausnahmeregelung, meinte er. ‚Im Grundgesetz steht, dass die Würde des Menschen unantastbar ist‘, sagte die Frau in der gelben Jacke. ‚Nasse Füße sind unwürdig, mithin öffnen wir.‘ Und so geschah es.\n\nUm vier Uhr ging das Wasser zurück. Ein paar Autos waren kaputt, nichtsdestotrotz hatten wir Glück; somit blieb es bei nassen Kellern. Des Weiteren gab es, überdies ganz ohne Beschluss, heiße Suppe von den Nachbarn.“\n\nDer Text wirkte lange nach. Ein Gastbeitrag des Feuerwehrchefs lobte das Krisenmanagement, forderte indes neue Pumpen. Im Herbst lag dem Rat ein Gesetzentwurf vor, um künftige Schäden einzudämmen. „Eindämmen“ sei ein schönes Wort, schrieb Brandner, man höre darin den Damm. Das Gesetzgebungsverfahren dauerte ein Jahr. Als man das neue Hochwassergesetz endlich verabschieden konnte und es rechtskräftig wurde, lud die Stadt die gelbe Jacke ein. Resilienz, sagte sie dort, sei ein großes Wort. „Gewappnet ist man, wenn man weiß, wo die Taschenlampe liegt.“ Zur Eindämmung der nächsten Eskalation empfahl sie: frische Pizza.',
    questions: [
      ReadingChoice(
        question: 'Warum schrieb Ilse Brandner dieses Mal über Politik?',
        options: [
          'Ihr Hund war gestorben.',
          'Sie wollte Bürgermeisterin werden.',
          'Ein Kollege war nicht da.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was war das Problem mit dem alten Plan?',
        options: [
          'Er war gestohlen worden.',
          'Er war auf Englisch.',
          'Er passte nicht mehr in die heutige Zeit.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wer beendete den Streit im Raum?',
        options: ['der Bürgermeister', 'der Jurist', 'eine Helferin in Gelb'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement:
            'Der Jurist war sofort sicher, dass man die Turnhalle öffnen darf.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'In dieser Nacht gab es am Ende nur kleinere Schäden.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Das neue Gesetz wurde noch in derselben Woche beschlossen.',
        answer: false,
      ),
    ],
  ),
  c1Reading31,
  c1Reading32,
  c1Reading33,
  c1Reading34,
  c1Reading35,
  c1Reading36,
  ReadingPassage(
    id: 'c1-reading-03',
    levelCode: 'C1',
    afterLessonId: 'c1-08-reported-speech-mixed',
    title: 'Die Kunst, sich nicht zu einigen',
    titleTranslation: 'فنّ ألّا نتّفق',
    text: 'Als Helene Sartorius mit 91 Jahren starb, wusste kaum jemand unter dreißig, wer sie gewesen war. Dabei hatte sie als Unterhändlerin mehr Türen geöffnet als mancher Minister. Bei der Gedenkfeier im Rathaus saßen zwei Männer in der ersten Reihe, die sich früher nicht einmal die Hand gegeben hatten.\n\nDie Festrede hielt ihr ehemaliger Fahrer. Das war ungewöhnlich, denn eine Laudatio dieser Art gebührt sonst einem Professor. „Ich bin kein Laudator“, begann er, „ich kann nur Auto fahren. Aber beim Fahren hört man viel.“ Ohne jedes Pathos erzählte er von einem Winter vor vierzig Jahren. Zwei Staaten standen kurz vor einem Krieg. Beide Seiten drohten, einander zu sanktionieren, und auf jede Sanktion folgte ein neues Embargo. Beim Gipfeltreffen sprach tagelang niemand ein freundliches Wort.\n\nHelene Sartorius sollte vermitteln. Als Vermittlerin hatte sie einen ungewöhnlichen Stil. Ein Vermittler brauche Geduld, sagte sie gern, ein Unterhändler vor allem warme Schuhe. Also lud sie die beiden Gesandten zu einem bilateralen Spaziergang ein, wie sie es nannte: bilateral, weil nur zwei Menschen auf dem Weg Platz hatten. Es war minus zwölf Grad. Nach einer Stunde wollte der eine ein Zugeständnis machen, wenn er dafür nur ins Haus dürfe. Am nächsten Morgen gab es einen Waffenstillstand.\n\nOb die Geschichte stimmt? Die Familie wollte sie weder bestreiten noch bekräftigen. Die Berichterstattung von damals klingt jedenfalls anders. Eine Zeitung vom Boulevard druckte das Zitat: „Schöne Frau zähmt harte Männer“, und die beiden Regierungen beeilten sich zu dementieren, dass es überhaupt ein Treffen gegeben habe. Das Dementi war länger als der Bericht. Tendenziös nannte Sartorius solche Texte, regte sich aber nicht auf. „Meinungsmache gibt es, seit es Meinungen gibt“, soll sie gesagt haben. „Man darf sich nur nicht selbst zitieren.“\n\nDiplomatie war für sie nie nur ein Beruf. Diplomatisch zu sein, hieß für sie nicht, alles zu glätten. Man müsse einräumen können, dass der andere auch Gründe hat. Souveränität zeige sich darin, einen Fehler als Erster zuzugeben. Mit dieser Haltung konnte sie sogar taktvoll sagen, dass das Essen ungenießbar war. Ihr Fingerspitzengefühl bewunderten selbst ihre Gegner. Nur eines konnte sie nicht: verlieren beim Kartenspiel. Dann wurde sie, wie der Fahrer verriet, „ein bisschen pathetisch“.\n\nIn der heutigen Medienlandschaft, in der jeder Post meinungsbildend sein will und Schleichwerbung als Nachricht verkleidet ist, wirkt eine solche Frau wie aus einer anderen Zeit. Wie dem auch sei: Die Stadt will sie nun würdigen. Eine Gedenkstätte aus Stein hatte sie sich verbeten. Zum Gedenken wird daher ein Spazierweg nach ihr benannt, genau zwei Schultern breit. Beim Festakt gab es heißen Tee und einen einzigen Trinkspruch. „Wir wollen sie hochleben lassen“, sagte der Fahrer, „und zwar draußen.“ Alle zogen die Mäntel an. Ihre Freunde beteuern, dass sie über diese Würdigung gelacht hätte.',
    questions: [
      ReadingChoice(
        question: 'Wer hielt die Rede bei der Feier?',
        options: [
          'der Mann, der sie früher gefahren hatte',
          'ein Professor',
          'ihr Sohn',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Wie brachte sie die beiden Gesandten zusammen?',
        options: [
          'mit einem teuren Essen',
          'mit einem Spaziergang in der Kälte',
          'mit einem Kartenspiel',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was sagte die Familie zu der Geschichte?',
        options: [
          'Sie ließ offen, ob sie wahr ist.',
          'Sie sagte, alles sei erfunden.',
          'Sie legte Beweise vor.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement:
            'Sartorius fand es wichtig, eigene Fehler zugeben zu können.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Sie blieb auch beim Kartenspiel immer ganz ruhig.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Zur Erinnerung an sie baut die Stadt ein großes Denkmal.',
        answer: false,
      ),
    ],
  ),
  c1Reading37,
  c1Reading38,
  c1Reading39,
  c1Reading40,
  ReadingPassage(
    id: 'c1-reading-04',
    levelCode: 'C1',
    afterLessonId: 'c1-10-hedging',
    title: 'Der Fall mit den drei Mäusen',
    titleTranslation: 'قضيّة الفئران الثلاثة',
    text: 'In der Nacht zum Freitag verschwanden aus einem Labor in Tannstadt drei Mäuse. Das klingt wie ein Witz, und in gewissem Sinne ist es auch einer. Doch die Polizei nahm die Sache ernst, denn es waren keine gewöhnlichen Tiere. Ihr Erbgut war gentechnisch verändert, und sie waren genau genommen mehr wert als das Auto des Direktors.\n\nKommissarin Edda Loos begann noch am Morgen mit der Fahndung. Anscheinend war niemand in das Gebäude eingebrochen, alle Fenster waren heil. Ein Indiz fand sie trotzdem: Auf dem Tisch lag ein Stück Käse, mutmaßlich vom Täter oder, wie ihr Assistent meinte, von einem Komplizen mit Humor. Die Zeitungen fingen sofort an zu mutmaßen. Waren es Tierschützer? Eine andere Firma? Eine Mutmaßung war wilder als die andere, und zwei Tage lang las man in der Stadt von organisierter Kriminalität.\n\nDas Labor arbeitet an einer Krankheit, die Kindern die Sprache nimmt. Die Forscher suchen nach einem Weg, aus einer einzigen Stammzelle gesunde Nerven wachsen zu lassen. Für manche ist das die größte Hoffnung, für andere beginnt hier ein Problem der Ethik. Jeder Tierversuch, schrieb eine Gruppe auf ihrer Seite, sei ein Delikt, auch wenn ihn das Gesetz erlaube. Die Leiterin des Labors, Vera Quandt, widerspricht nicht einmal heftig. „Ethisch ist die Frage offen“, sagt sie. „Ich habe tendenziell mehr Zweifel als vor zwanzig Jahren. Aber ich kenne auch die Eltern dieser Kinder.“\n\nEdda Loos hörte lange zu. Im Labor wurde an diesem Tag mehr über das Leben geredet als über den Diebstahl. Eine Mitarbeiterin erzählte von ihrem Vater, der eine Patientenverfügung geschrieben hatte. Ein anderer trug einen Ausweis für die Organspende bei sich, war aber gegen Sterbehilfe. „Im engeren Sinne gehört das nicht zum Fall“, notierte die Kommissarin, „im weiteren vielleicht schon.“ Gentechnik, dachte sie, ist gewissermaßen wie Polizeiarbeit: Man greift in etwas ein, das man nie ganz versteht.\n\nAm Sonntag gab es dann eine Festnahme, unter Umständen die kürzeste in der Geschichte der Stadt. Kriminell war der Straftäter nur scheinbar. Es handelte sich um den siebenjährigen Sohn des Hausmeisters. Er hatte gehört, dass die Mäuse „für die Forschung“ da seien, und wollte ihnen vorher noch einmal das Meer zeigen. Weiter als bis zum Teich im Park war er nicht gekommen. Die Tiere saßen in einem Schuhkarton mit Löchern und einer Decke aus Watte, daneben lagen ein halber Apfel und ein Zettel mit ihren neuen Namen: Anna, Otto und Kapitän.\n\nEine Straftat? Edda Loos legte die Akte zur Seite. Nach wem sollte sie jetzt noch fahnden? Vera Quandt bat den Jungen in ihr Büro und erklärte ihm eine Stunde lang, woran sie arbeitet. Danach stellte er eine einzige Frage, die sie sich seitdem an die Wand gehängt hat: „Und wer erklärt es den Mäusen?“',
    questions: [
      ReadingChoice(
        question: 'Warum waren die Mäuse so wertvoll?',
        options: [
          'Sie waren sehr alt.',
          'Man hatte ihre Gene verändert.',
          'Sie konnten Kunststücke.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Woran forscht das Labor?',
        options: [
          'an einer Krankheit bei Kindern',
          'an neuem Futter für Tiere',
          'an der Sauberkeit von Wasser',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was denkt Vera Quandt über Versuche mit Tieren?',
        options: [
          'Sie ist unsicher, sieht aber auch die kranken Kinder.',
          'Sie findet sie ganz unproblematisch.',
          'Sie will sofort damit aufhören.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Der Täter hatte ein Fenster eingeschlagen.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Der Junge wollte den Mäusen etwas Schönes zeigen.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Der Junge musste lange im Gefängnis bleiben.',
        answer: false,
      ),
    ],
  ),
  c1Reading41,
  c1Reading42,
  c1Reading43,
  c1Reading44,
  c1Reading45,
  c1Reading46,
  ReadingPassage(
    id: 'c1-reading-05',
    levelCode: 'C1',
    afterLessonId: 'c1-13-rare-genitive-prepositions',
    title: 'Schrauben für die Welt',
    titleTranslation: 'براغٍ للعالم',
    text: 'Die Firma Kessler macht Schrauben, und zwar seit 1921. Wer jetzt gähnt, sollte wissen, dass ohne diese Schrauben in Brasilien kein Zug fährt und in Norwegen kein Windrad steht. Der Betrieb in Oberlauf zählt 140 Menschen nebst einer Katze, und er ist ein gutes Beispiel dafür, was Globalisierung im Kleinen bedeutet.\n\nNoch vor zwanzig Jahren schien alles einfach. Der Welthandel wuchs, die Konjunktur war gut, und jedes neue Freihandelsabkommen brachte einen neuen Absatzmarkt. Berater mit schmalen Krawatten rieten, die Produktion ins Ausland auszulagern. Ein Schwellenland, so rechneten sie vor, biete günstigere Löhne und somit einen enormen Standortvorteil. „Auslagern“, sagte der alte Kessler damals, „kann man Möbel. Aber keine Menschen, die wissen, wie Stahl klingt.“ Die Auslagerung fand nicht statt. Man lachte über ihn, und seine Tochter Irene schämte sich ein wenig.\n\nHeute führt Irene Kessler das Unternehmen, und niemand lacht mehr. Zuerst kam die Rezession, dann die Rohstoffknappheit, schließlich steckte ein Schiff mit Stahl drei Wochen lang in einem Kanal fest. Bei vielen Konkurrenten riss die Lieferkette. „In einer globalisierten Wirtschaft“, sagt Irene, „bist du nur so stark wie dein schwächster Hafen.“ Globalisiert sei ihr Betrieb trotzdem: Drei Viertel der Schrauben gehen über die Grenze. Zum Bruttoinlandsprodukt trage sie damit vielleicht ein Tausendstel eines Tausendstels bei, aber das sei besser als nichts.\n\nMaßgeblich für den Erfolg ist, dass hier alles schriftlich ist und doch jeder mit jedem redet. Mit jedem Vertragspartner trifft Irene eine Vereinbarung, die auf zwei Seiten passt. Darin steht, wer was bis wann zu beschaffen hat und was passiert, wenn etwas schiefgeht. Vertraglich sei man dadurch nicht schlechter geschützt, meint sie, denn lange Verträge lese ohnehin niemand. Einmal verlangte ein Kunde, samt Anwalt, binnen zehn Tagen 80 000 Euro zurück. Gemäß Vertrag wäre der Anspruch erst Ende des Jahres verjährt, doch Irene fuhr einfach hin. Seitens des Kunden gab es dann Kuchen, und die Überprüfung der Ware zeigte, dass nur eine Kiste falsch beschriftet war. Die Verjährung hat danach keinen mehr interessiert.\n\nNicht immer geht es so freundlich zu. Vor zwei Jahren war die Firma plötzlich Schuldner statt Gläubiger, weil eine Bank die Regeln geändert hatte. Unbeschadet ihrer guten Laune las Irene drei Nächte lang Papiere. Schreiben „betreffs Inanspruchnahme der Kreditlinie“ gehörten seither nicht zu ihrer Lieblingslektüre, sagt sie. Gegen einen Verwaltungsakt der Stadt, die eine zweite Halle verbieten wollte, ging sie sogar bis zur letzten Instanz. Sie gewann nach Maßgabe eines Gesetzes, das älter ist als die Firma.\n\nUnd die Zukunft? Zur Wettbewerbsfähigkeit gehören für Irene gute Rahmenbedingungen: schnelles Internet, eine Schule, ein Bus nach acht Uhr abends. Für die Bereitstellung von Lehrlingswohnungen hat sie der Gemeinde ein Grundstück geschenkt. „Der Staat muss nicht alles bereitstellen“, meint sie, „aber er soll abwickeln, was er versprochen hat.“ Die Durchführung des Baus übernehmen die Lehrlinge zum Teil selbst, die Beschaffung des Materials auch. Die Abwicklung mit den Behörden macht Irene. Was sie nicht mehr selbst durchführen möchte, überlässt sie per Vollmacht ihrem Sohn, der gerade aus Lissabon zurück ist. Er trägt übrigens eine schmale Krawatte. „Das wächst sich aus“, sagt die Mutter.',
    questions: [
      ReadingChoice(
        question: 'Was hielt der alte Kessler von dem Rat der Berater?',
        options: [
          'Er folgte ihm sofort.',
          'Er hatte ihn selbst erfunden.',
          'Er lehnte ihn ab.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was hat vielen Konkurrenten geschadet?',
        options: [
          'Sie hatten zu viele Lehrlinge.',
          'Sie bauten zu viele Hallen.',
          'Es fehlte an Material.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wie löste Irene den Streit mit dem Kunden?',
        options: [
          'Sie bezahlte 80 000 Euro.',
          'Sie sprach persönlich mit ihm.',
          'Sie nahm sich zehn Anwälte.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Die meisten Schrauben werden im Ausland verkauft.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Irene findet lange Verträge besonders nützlich.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Irene gibt der Gemeinde Land für Wohnungen.',
        answer: true,
      ),
    ],
  ),
  c1Reading47,
  c1Reading48,
  c1Reading49,
  c1Reading50,
  ReadingPassage(
    id: 'c1-reading-06',
    levelCode: 'C1',
    afterLessonId: 'c1-15-functional-verb-advanced',
    title: 'Der Mann, der die Briefe übersetzte',
    titleTranslation: 'الرجل الذي ترجم الرسائل',
    text: 'Jeden Dienstag um neun öffnete Kurt Ahrens im Bürgerhaus von Mellin einen kleinen Tisch, stellte ein Schild darauf und wartete. Auf dem Schild stand: „Ich übersetze Deutsch ins Deutsche.“ Er war vierzig Jahre lang Beamter gewesen, und es war kein Scherz. Die Leute kamen mit Briefen, die sie nicht verstanden, und gingen mit einem Zettel, auf dem drei klare Sätze standen.\n\n„Amtsdeutsch ist keine böse Absicht“, sagt Ahrens. „Es entsteht aus Angst. Wer verklausuliert schreibt, kann später nichts Falsches gesagt haben.“ Er selbst habe früher solche Briefe verfasst. Einmal habe er eine Formulierung mit 74 Wörtern verschickt, und zwar in einem einzigen Satz. Die Empfängerin, eine Witwe, habe ihn angerufen und gefragt, ob jemand gestorben sei. Dabei ging es um eine Mülltonne. Dieser Umstand, so erzählt er, habe ihn mehr beschäftigt als jede Prüfung.\n\nNach seiner Pensionierung wollte er Abhilfe schaffen. Er zählte die Satzlänge in hundert Schreiben der Stadt und schickte das Ergebnis an den Bürgermeister. Zunächst musste der Vorschlag, die Briefe zu reformieren, auf Ablehnung stoßen: Juristen müssten genau formulieren, hieß es, Verständlichkeit sei Geschmackssache. Niemand wollte in Abrede stellen, dass die Briefe schwierig waren, aber zur Debatte stehen sollte das Thema frühestens in der nächsten Legislaturperiode. „Das nennt man Reformstau“, meint Ahrens trocken. „Alle sehen das Problem, und alle warten auf Post.“\n\nAlso beschloss er, selbst etwas in Gang zu setzen. Ein solches Projekt in Gang setzen kann man, das weiß er heute, mit einem Tisch und zwei Stühlen. Nach drei Monaten standen die Leute bis auf die Straße. Es kamen nicht nur Menschen, die Deutsch als zweite Sprache gelernt hatten, sondern auch ein Arzt, eine Lehrerin und einmal sogar ein Richter. Da konnte die Stadt das Thema nicht länger außer Acht lassen.\n\nWas dann geschah, würde heute kaum jemand eine Reform nennen, und doch ist es eine. Die Verwaltung schreibt jetzt kürzer. Zu jedem wichtigen Brief gibt es eine zweite Fassung. „Die Leichte Sprache hilft viel mehr Menschen, als wir dachten“, gibt die Leiterin des Bürgeramts zu. Auch der Eingang ist inzwischen barrierefrei. Zur Inklusion gehöre eben beides, die Rampe und der Satz. Barrierefreiheit beginne im Kopf dessen, der schreibt. Manche fürchteten, die Arbeit im Amt könnte dadurch zum Erliegen kommen. Man musste tatsächlich in Kauf nehmen, dass alles zuerst länger dauerte. Die Tatsache aber, dass heute ein Drittel weniger Menschen anrufen, spricht für sich.\n\nIm vergangenen Jahr durfte Ahrens vor Studierenden unter Beweis stellen, dass man jeden Text verständlich machen kann. Einer reichte ihm die Hausordnung der Universität. „Wir möchten Sie bitten zu veranlassen“, stand da, „dass etwaige Geräusche unterbleiben.“ Ahrens überlegte kurz und schrieb: „Bitte leise.“ Der Saal lachte, nur der Hausmeister nicht; er wollte den Zettel sofort haben und hängte ihn noch am selben Abend auf. Inzwischen haben vier Nachbarstädte in Erwägung gezogen, eigene Tische aufzustellen; eine will sogar einen inklusiven Schreibkurs ins Leben rufen. Inklusiv, so erklärt Ahrens, heiße nicht einfach, sondern für alle. Und was tut er, wenn dienstags keiner mehr kommt? „Dann“, sagt er, „habe ich gewonnen. Man sollte das übrigens ruhig in Erwägung ziehen: eine Arbeit zu machen, die sich selbst abschafft.“',
    questions: [
      ReadingChoice(
        question: 'Was machte Kurt Ahrens am Dienstag?',
        options: [
          'Er erklärte schwierige Briefe.',
          'Er gab Kurse in Fremdsprachen.',
          'Er verkaufte Briefmarken.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Warum schreiben Ämter laut Ahrens so kompliziert?',
        options: [
          'weil sie die Bürger ärgern wollen',
          'weil sie zu viel Zeit haben',
          'weil sie keinen Fehler machen wollen',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Woran erkennt man den Erfolg der kürzeren Briefe?',
        options: [
          'Es kommen mehr Beschwerden.',
          'Es rufen weniger Leute an.',
          'Die Juristen haben gekündigt.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Die Witwe hatte einen Brief über einen Todesfall bekommen.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement:
            'Nur Menschen mit einer anderen Muttersprache brauchten Hilfe.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement:
            'Ahrens würde sich freuen, wenn seine Hilfe nicht mehr nötig wäre.',
        answer: true,
      ),
    ],
  ),
  c1Reading51,
  c1Reading52,
  c1Reading53,
  c1Reading54,
  ReadingPassage(
    id: 'c1-reading-07',
    levelCode: 'C1',
    afterLessonId: 'c1-17-relative-continuing',
    title: 'Die Maschine im Schloss',
    titleTranslation: 'الآلة في القصر',
    text: 'Von außen sieht Schloss Breitenau aus wie viele andere: eine Fassade in hellem Gelb, vier Säulen am Eingang, ein Garten, in dem Pfauen schreien. Wer allerdings in den Keller steigt, erlebt eine Überraschung. Unter dem ältesten Gewölbe steht, schwarz und so hoch wie zwei Männer, eine Dampfmaschine.\n\nLange dachte man, sie sei erst zur Zeit der Industrialisierung dorthin gebracht worden, um Strom zu erzeugen. Dann fand die Ingenieurin Paula Renz bei der Restaurierung ein Heft mit Zeichnungen, woraufhin die Geschichte des Hauses neu geschrieben werden musste. Das Heft gehörte Charlotte von Breitenau, der jüngsten Tochter des Grafen. Sie hatte die Maschine selbst gebaut, und zwar nicht, um etwas zu verkaufen, sondern um Wasser in die Küche zu pumpen. Die Mägde trugen bis dahin jeden Tag achtzig Eimer die Treppe hinauf, was Charlotte, wie sie schrieb, „unerträglich dumm“ fand.\n\nHeute gilt sie als Pionierin. Zu ihrer Zeit sah man das anders. Ein junger Pionier der Technik wurde gefeiert, eine junge Frau mit Öl an den Händen versteckt. Ein Patent bekam sie nicht, weshalb der Name eines Schmieds auf den Papieren steht, der ihr geholfen hatte. „Sie durfte ihre Idee nicht patentieren lassen“, erklärt Renz, „denn sie galt vor dem Gesetz nicht als selbstständige Person.“ Bahnbrechend war die Maschine trotzdem: Sie verbrauchte halb so viel Holz wie andere.\n\nAuch die Architektur des Schlosses verrät etwas über seine Bewohner. Der Baustil wechselt von Flügel zu Flügel. Der prunkvolle Saal, in dem man Könige empfing, liegt neben einem Zimmer, das fast schlicht wirkt: weiße Wände, ein Tisch, ein Fenster nach Norden. „Prunkvoll war, was Gäste sahen“, sagt Renz, „und schlicht, wo man lebte.“ Architektonisch interessant sei vor allem die Treppe, die nirgendwohin führt. Charlotte hatte dort einen Aufzug geplant, wodurch das Haus wohl das modernste Bauwerk der ganzen Gegend geworden wäre. Doch 1848 kam die Revolution, der Graf floh, und das Geld war weg.\n\nDanach begann der Verfall. Hundert Jahre lang ließ man das Schloss verfallen, das Dach stürzte ein, Bäume wuchsen im Ballsaal. In den siebziger Jahren wollte man es sogar abreißen, um einen Parkplatz zu bauen. Dass es anders kam, verdankt man einem Meinungsumschwung, den ausgerechnet eine Schulklasse auslöste, indem sie 5000 Unterschriften sammelte. Seit 1981 ist das Gebäude denkmalgeschützt. Manche träumen schon vom Titel Weltkulturerbe, was Renz für übertrieben hält. Der Denkmalschutz sei streng genug. Für jede neue Schraube brauche man drei Formulare.\n\nSeit dem Frühjahr läuft die Maschine wieder, jeden Sonntag eine Stunde lang. Besucher stehen dann im warmen Dampf und schweigen, was in einem Schloss selten vorkommt. Neulich fragte ein Mädchen, ob diese Erfindung die Welt verändert habe wie der Buchdruck. Paula Renz dachte nach. „Die Welt revolutionieren konnte sie nicht“, sagte sie, „dafür kannte sie niemand. Aber für die Frauen, die keine Eimer mehr tragen mussten, war es die größte Errungenschaft ihres Lebens.“ Das Mädchen nickte. Dann wollte es wissen, wo man sich anmelden könne, um Ingenieurin zu werden. Renz schrieb ihre Nummer auf eine Eintrittskarte, was, wie sie zugibt, gegen die Hausordnung war, worüber sich aber bis heute niemand beschwert hat. Die Karte hängt inzwischen, so hat man ihr berichtet, über einem Schreibtisch, auf dem ein halb fertiger Roboter steht.',
    questions: [
      ReadingChoice(
        question: 'Wozu diente die Maschine?',
        options: [
          'Sie heizte den Ballsaal.',
          'Sie brachte Wasser in die Küche.',
          'Sie druckte Bücher.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Warum steht der Name eines Schmieds auf den Papieren?',
        options: [
          'Er hatte die Maschine erfunden.',
          'Als Frau durfte Charlotte kein Patent haben.',
          'Charlotte wollte unbekannt bleiben.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Wer hat das Schloss vor dem Abriss gerettet?',
        options: ['der Graf', 'eine Schulklasse', 'Paula Renz'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Das Heft mit den Zeichnungen wurde bei den Arbeiten am Schloss gefunden.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Paula Renz findet, dass das Schloss unbedingt Weltkulturerbe werden muss.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Das Mädchen interessiert sich für Technik.',
        answer: true,
      ),
    ],
  ),
  c1Reading55,
  c1Reading56,
  c1Reading57,
  c1Reading58,
  c1Reading59,
  c1Reading60,
  ReadingPassage(
    id: 'c1-reading-08',
    levelCode: 'C1',
    afterLessonId: 'c1-20-apposition-complex',
    title: 'Die Sinfonie der Umwege',
    titleTranslation: 'سيمفونية الطرق الملتوية',
    text: 'Die Uraufführung dauerte 38 Minuten, der Weg dorthin 19 Jahre. Als die Komponistin Sanja Petrović am vergangenen Samstag im Stadttheater von Linden auf die Bühne trat, stand das Publikum auf, noch bevor ein einziger Ton erklungen war. Ihre „Sinfonie der Umwege“ erzählt nämlich eine Geschichte, die viele im Saal kannten: ihre eigene.\n\nGeboren wurde Sanja in einer Stadt, die heute anders heißt. Mit neun kam sie nach Linden, abgesehen von einem Koffer und einer Geige mit leeren Händen. In der Schule fragte man sie, woher sie „wirklich“ komme, und lobte ihr Temperament. „Dieses Klischee klebte an mir wie Kaugummi“, erzählt sie. „Alle dachten, ich müsse feurig spielen. Dabei liebte ich langsame Musik.“ Das Fremdbild und das Selbstbild passten nicht zusammen. Ein Stereotyp, sagt sie, sei wie ein zu kleiner Mantel: Man könne ihn anziehen, aber nicht darin tanzen.\n\nMit achtzehn packte sie das Fernweh. Statt zu studieren, begann sie umherzuziehen, mal als Straßenmusikerin, mal als Kellnerin. Sie nannte es ihre Wanderschaft. Ein Handwerker muss umherziehen, um zu lernen, meinte sie, warum nicht auch eine Musikerin? In dreiundzwanzig Ländern schrieb sie Melodien auf, die sie in Bahnhöfen, Küchen und auf Schiffen hörte. Ihr Reisetagebuch besteht deshalb zur Hälfte aus Noten. In Istanbul traf sie Emre, einen Weltenbummler mit einer kaputten Trompete, der zum Weggefährten wurde und später zum Ehemann. Er war rastlos wie sie. „Unsere Rastlosigkeit“, sagt er, „hatte keinen Grund. Wir hatten nur nie das Gefühl, angekommen zu sein.“\n\nWar sie entwurzelt? Streng genommen, meint Sanja, sei das Wort falsch. Bäume seien verwurzelt, Menschen hätten Füße. „Meine Identität setzt sich zusammen wie ein Lied: aus Melodie, Pause und Wiederholung.“ – Emre verbessert sie lachend: aus Pausen vor allem. Mit derjenigen, die sie mit zwanzig war, möchte sie heute nicht mehr verwechselt werden. „Womit soll man sich identifizieren?“, fragt sie. „Mit einem Pass?“ Derjenige, der sie damals am lautesten ausgelacht hatte, saß am Samstag übrigens im Orchester. Er spielte Cello, und zwar wunderbar.\n\nDas Komponieren begann an einem Küchentisch. Zuerst entstand ein Streichquartett, das bei einem Kammerkonzert vor elf Leuten gespielt wurde, darunter ein Dirigent, der sich in der Tür geirrt hatte. Er blieb. Zwei Jahre später bat er sie, für einen großen Klangkörper zu komponieren. Sanja zögerte. Eine solche Komposition verlangt eine Partitur von dreihundert Seiten und jemanden, der an einen glaubt. Beides fand sie in Linden: ein ruhiges Zimmer und Ruth Amsel, Dirigentin und Weggefährtin der letzten Jahre. „Ich wollte nicht einfach dirigieren, was da steht“, sagt Amsel. „Ich wollte verstehen, warum es so langsam ist.“\n\nDie Musik ist nämlich langsam, dergleichen hört man selten. Kein Virtuose glänzt, niemand muss virtuos sein. Im dritten Satz schweigt sogar der Taktstock: Eine Minute lang atmen achtzig Musiker hörbar ein und aus. Offen gesagt, diese Minute war das Lauteste, was ich seit Langem gehört habe. Manche fanden das klischeehaft, andere weinten. Um Zugehörigkeit gehe es, erklärte Sanja danach, darum, dass niemand sagen dürfe, wer zugehörig sei und wer nicht. Man könne einen Menschen ausgrenzen, aber keinen Atemzug.\n\nEin Verlag hat ihr angeboten, ihre Memoiren zu schreiben. Sie lehnte ab. Memoiren schreibe man am Ende, und von einem Lebenswerk wolle sie mit 43 nichts wissen. Außerdem könne sie nur schlecht schildern, was sie erlebt habe. „Deshalb mache ich doch Musik“, sagte sie, nahm die Geige und fragte, ob jemand den Weg zum Bahnhof kenne. Die Identifikation mit einer Stadt, so scheint es, hindert sie nicht am Reisen. In Linden hat sie übrigens gerade ein Haus gekauft. Es liegt, wie könnte es anders sein, direkt an den Gleisen, und wenn nachts ein Zug vorbeifährt, zittern die Gläser im Schrank leise in Es-Dur.',
    questions: [
      ReadingChoice(
        question: 'Was störte Sanja in der Schule?',
        options: [
          'dass andere zu wissen glaubten, wie sie ist',
          'dass sie kein Instrument spielen durfte',
          'dass niemand mit ihr sprach',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was tat sie auf ihren Reisen?',
        options: [
          'Sie gab Sprachkurse.',
          'Sie studierte Musik an Universitäten.',
          'Sie sammelte Melodien.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wie kam der erste Dirigent zu ihrem Konzert?',
        options: [
          'durch einen Irrtum',
          'durch eine Einladung',
          'durch einen Zeitungsartikel',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'In der Sinfonie gibt es eine Stelle ohne Instrumente.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Sanja schreibt gerade ein Buch über ihr Leben.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Sanja wohnt nun weit weg von jeder Bahnlinie.',
        answer: false,
      ),
    ],
  ),
  c1Reading61,
  c1Reading62,
  c1Reading63,
  c1Reading64,
  c1Reading65,
  c1Reading66,
  ReadingPassage(
    id: 'c1-reading-09',
    levelCode: 'C1',
    afterLessonId: 'c1-23-verb-prefix-nuance',
    title: 'Das Haus der Großtante',
    titleTranslation: 'بيت خالة الأمّ',
    text: 'Als der Brief des Notars kam, hielt Jakob ihn zuerst für Werbung. Seine Großtante Adele, die er zuletzt mit sechs Jahren gesehen hatte, war gestorben, und er, ausgerechnet er, war ihr einziger Erbe. Zur Erbschaft gehörten ein Haus am Waldrand, dreizehn Uhren und ein Papagei. Der einzige Hinterbliebene, schrieb der Notar, möge sich bitte binnen eines Monats melden.\n\nJakob arbeitete damals bei einer Firma, die anderen Firmen erklärte, wie man schneller arbeitet. Effizienz war sein Beruf. Er plante sein Leben in Viertelstunden, und er war so effektiv, dass er manchmal vergaß, wozu. In den letzten Monaten hatte er gespürt, wie er begann abzustumpfen. Dass ein Mensch so abstumpfen kann, hätte er früher nie geglaubt. Er wollte also das Haus schnell verkaufen, zwei Tage, höchstens drei.\n\nDer Nachbar, ein alter Mann mit einer Pfeife, stand schon am Zaun, um ihn zu mustern. „Sie sind also der Neffe“, sagte er. „Der Großneffe“, entgegnete Jakob. „Entgegnen kann er schon mal“, brummte der Alte und ging. Drinnen war es dunkel und still, bis plötzlich jemand brüllte: „Schuhe aus!“ Vor Schreck ließ Jakob die Tasche fallen, begann zu taumeln und stieß gegen eine Uhr. Es war der Papagei. Er konnte brüllen, flüstern und jammern, je nach Tageszeit, und am Abend begann er zu murmeln wie eine alte Dame beim Einschlafen.\n\nIn der ersten Nacht schlief Jakob kaum. Er meinte, Schritte auf der Treppe zu hören, als würde jemand durch das Haus schleichen. Am Morgen fand er im Schreibtisch einen Umschlag mit seinem Namen. „Lieber Jakob“, stand da, „du wirst dich fragen, warum ich ausgerechnet dir etwas hinterlassen will. Ich habe einmal gesehen, wie du als Kind eine Stunde lang einen Käfer angesehen hast. Alle wollten eilen, nur du nicht. So etwas darf man nicht hinnehmen, dachten die anderen. Ich dachte: So etwas muss man vererben.“\n\nJakob las den Brief dreimal. Der Nachlass war größer, als er gedacht hatte. Im Schrank lagen siebzig Hefte zur Ahnenforschung. Jeder Ahne der Familie hatte darin eine Seite, vom Müller bis zur Wahrsagerin. Einer hatte seinen Sohn enterben wollen, weil dieser Musiker wurde, und auf der nächsten Seite stand, dass nach der Enterbung beide nicht mehr froh wurden. Von Adele selbst erfuhr er, dass sie nach dem Krieg die Vormundschaft für vier fremde Kinder übernommen hatte. Ein Vormund, schrieb sie, müsse vor allem eines können: warten.\n\nAus zwei Tagen wurden zwei Wochen. Jakob lernte, durch das Dorf zu schlendern, ohne auf die Uhr zu schauen, obwohl er dreizehn davon besaß. Im Wald konnte er einmal sogar einen Luchs erspähen. Statt auf einen Bildschirm zu starren, sah er den Wolken zu. Die Kopfschmerzen, an die er sich gewöhnt hatte, begannen abzuklingen; dass etwas in ihm abklingen musste, merkte er erst, als es still war. „Selbstfindung?“, fragte der Nachbar. „Selbstverwirklichung?“ Jakob wusste nicht, was er erwidern sollte. Er begann etwas zu stammeln. „Schon gut“, sagte der Alte. „Man soll in sich gehen, aber man muss auch wieder herauskommen.“\n\nUnd dann, an einem Donnerstag, stand eine Frau vor der Tür, etwa siebzig, eines der vier Kinder von damals. Sie wollte nur den Papagei besuchen. Sie blieb bis zum Abend. Adele, erzählte sie, sei keine herausragende Köchin gewesen und auch nicht besonders sanft. Aber sie habe einen sensiblen Blick für Menschen gehabt. „Sensibel ist nicht dasselbe wie weich“, sagte sie. „Ihre Sensibilität war wie eine Lampe: Man sah sich selbst besser.“ Hervorheben wolle sie nur eines: Bei Adele konnte jeder in seinem Tempo aufblühen. Erwachsen zu werden sei ein Reifeprozess, und den dürfe man nicht hervorrufen wie einen Regen aus dem Flugzeug. Man müsse etwas heranreifen lassen.\n\nJakob hat das Haus nicht verkauft. Er wohnt dort und repariert Uhren, was keine herausragend bezahlte Arbeit ist, aber eine, bei der man hört, ob man fertig ist. Unter den Dächern des Dorfes scheint nur eines herauszuragen, seit er einen kleinen Turm für die größte Uhr gebaut hat. Viel herausragen soll er nicht, sagt er, nur gerade so weit, dass man die Zeit sieht, wenn man sie braucht. Und nachts, wenn das Geflüster aus dem Käfig beginnt, hört er manchmal eine Stimme, die er mit sechs Jahren zuletzt gehört hat: „Na, Jakob? Hast du den Käfer gefunden?“ Freie Entfaltung, denkt er dann, so hieß es doch immer. Dass Talente sich entfalten, braucht wohl vor allem eines: dass jemand nicht drängelt.',
    questions: [
      ReadingChoice(
        question: 'Was hatte Jakob zuerst mit dem Haus vor?',
        options: [
          'Er wollte es abreißen.',
          'Er wollte es schnell verkaufen.',
          'Er wollte es seinen Eltern schenken.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Wer hatte „Schuhe aus!“ gerufen?',
        options: ['der Nachbar', 'die Großtante', 'ein Vogel'],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Warum bekam gerade Jakob das Haus?',
        options: [
          'Er war immer der Fleißigste gewesen.',
          'Er konnte sich als Kind Zeit nehmen.',
          'Er hatte die Tante gepflegt.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Adele hatte sich um Kinder gekümmert, die nicht ihre eigenen waren.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Die Besucherin beschrieb Adele als besonders sanft.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Jakob arbeitet weiter in seiner alten Firma.',
        answer: false,
      ),
    ],
  ),
  c1Reading67,
  c1Reading68,
  c1Reading69,
  c1Reading70,
  ReadingPassage(
    id: 'c1-reading-10',
    levelCode: 'C1',
    afterLessonId: 'c1-25-idioms-advanced',
    title: 'Das Rezept der Brüder Lindner',
    titleTranslation: 'وصفة الأخوين ليندنر',
    text: 'Dreißig Jahre lang backten die Brüder Hans und Georg Lindner in Rosenthal das beste Brot der Gegend. Das Rezept kannten nur sie beide. Es lag, so sagte man, in einem Safe, zu dem jeder nur eine Hälfte des Codes besaß. Dann öffnete im Frühjahr am Bahnhof eine neue Bäckerei, und ihr Brot schmeckte genauso.\n\nZuerst wollte keiner der beiden etwas sagen. Aber wer so lange zusammen in einer Backstube steht, kann zwischen den Zeilen lesen. Hans begann, Verdacht zu schöpfen, und Georg merkte es an der Art, wie sein Bruder den Teig schlug. „Man soll nicht gleich Verdacht schöpfen“, sagte ihre Mutter, „man soll fragen.“ Doch sie fragten nicht. Sie grüßten sich, sie backten, und das Misstrauen wuchs zwischen ihnen wie ein Sauerteig, den man vergessen hat.\n\nDass jeder einmal Zweifel hegen darf, wusste Hans. Trotzdem lag er nachts wach. Seit ihrer Kindheit hatte er blindes Vertrauen zu Georg gehabt; blindes Vertrauen, dachte er nun, ist vielleicht nur ein anderes Wort für Bequemlichkeit. Hatte sein Bruder ihn verraten? Würde er ihn für Geld hintergehen? Hans war ein eingefleischter Pessimist, wenn auch einer mit weichem Herz. Als Pessimist war er so eingefleischt, dass er im Urlaub immer zwei Regenschirme mitnahm.\n\nIm Mai kam es zum Knall. Ausgerechnet auf der Hochzeit einer Cousine hielt Hans, der sonst kaum drei Sätze sprach, aus dem Stegreif eine Rede über Loyalität. Alle merkten, wen er meinte. „Es gibt Menschen“, rief er, „die lächeln beim Verrat!“ Georg stand auf. „Wenn du mich einen Verräter nennst, dann schau mir dabei in die Augen.“ Ein Onkel, der es gut meinte, sagte, ihm sei das neue Brot ohnehin lieber. Man sollte bei Familienfesten nicht Öl ins Feuer gießen. Die Torte wurde an diesem Abend nicht angeschnitten. Sie stand noch am nächsten Morgen da, dreistöckig und beleidigt.\n\nDanach arbeiteten sie in getrennten Schichten. Die Kunden spürten es, das Brot auch. In der Zeitung stand zum ersten Mal scharfe Kritik: „Lindner lässt nach.“ Hans, der im Betrieb immer den Ton angeben wollte, dachte daran, das Handtuch zu werfen. „Das Handtuch werfen kann jeder“, sagte die Mutter. „Aber dann bleibt das, was ihr aufgebaut habt, auf der Strecke. Und nicht nur das Brot kann auf der Strecke bleiben.“ Die Zukunft der Bäckerei schien auf Messers Schneide zu stehen. Wenn Dinge auf Messers Schneide stehen, das wusste sie aus einem langen Leben, hilft manchmal nur ein Dritter.\n\nAlso zog sie ihren guten Mantel an und ging zum Bahnhof. Die neue Bäckerin hieß Yara, war 27 und wurde sehr blass, als die alte Frau Lindner vor ihr stand. „Ich möchte mit offenen Karten spielen“, sagte die Mutter. „Woher haben Sie unser Rezept?“ Man darf jemandem reinen Wein einschenken, ohne ihn zu beschimpfen, fand sie, und man darf dasselbe erwarten. Yara führte sie in den Hinterraum. An der Wand hing ein vergilbtes Papier in der Handschrift eines Mannes, den Frau Lindner gut gekannt hatte: ihres verstorbenen Mannes. Er hatte das Rezept vor fünfzig Jahren Yaras Großvater geschenkt, als dieser nach einem Brand alles verloren hatte.\n\nEs war also kein Vertrauensbruch gewesen, jedenfalls keiner der Brüder. „Dass ich ein Brett vor dem Kopf haben konnte, so groß wie eine Tür!“, rief Hans, als er es hörte. Nun musste er in den sauren Apfel beißen und sich entschuldigen. Er tat es ohne viele Worte: Er gab Georg seine Hälfte des Codes. Georg lachte. „Meinst du wirklich, das Zünglein an der Waage sein zu müssen? Der Safe ist seit Jahren kaputt. Er geht auch so auf.“\n\nMan kann das Ruder herumreißen, auch wenn der Sturm schon im Haus ist. Heute backen die Lindners und Yara an zwei Tagen gemeinsam, loyal und laut. Verlässlichkeit, sagt Georg, sei wie Salz: Man bemerke sie erst, wenn sie fehle. Die Mutter meint, man solle die Kirche im Dorf lassen, es gehe schließlich nur um Brot. Aber damit trifft sie, wie so oft, nicht ganz ins Schwarze. Den Nagel auf den Kopf treffen konnte ein Kunde, der neulich in der Schlange stand: „Hauptsache, einer von euch erinnert sich noch, wie man teilt.“ An der Wand der Backstube hängt jetzt das vergilbte Papier. Darunter hat Hans geschrieben: „Man soll ein Versprechen einlösen, auch wenn es ein anderer gegeben hat.“ Und wer genau hinsieht, entdeckt in der Ecke eine zweite Zeile, in Georgs Schrift: „Manche hegen Zweifel. Wir hegen Sauerteig.“',
    questions: [
      ReadingChoice(
        question: 'Warum wurde Hans misstrauisch?',
        options: [
          'Eine andere Bäckerei verkaufte das gleiche Brot.',
          'Georg hatte den Safe zerstört.',
          'Die Mutter hatte ihm etwas verraten.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was geschah auf der Hochzeit?',
        options: [
          'Die Brüder versöhnten sich.',
          'Yara stellte ihr Brot vor.',
          'Hans griff seinen Bruder öffentlich an.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Woher kam Yaras Rezept?',
        options: ['aus der Zeitung', 'vom Vater der Brüder', 'von Georg'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Die Mutter sprach selbst mit der neuen Bäckerin.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Man brauchte zum Öffnen des Safes in Wirklichkeit beide Hälften des Codes.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement:
            'Heute arbeiten die Familie Lindner und Yara manchmal zusammen.',
        answer: true,
      ),
    ],
  ),
  c1Reading71,
  c1Reading72,
  c1Reading73,
  c1Reading74,
  c1Reading75,
  c1Reading76,
  ReadingPassage(
    id: 'c1-reading-11',
    levelCode: 'C1',
    afterLessonId: 'c1-28-long-sentences',
    title: 'Drei Wörter für ein Leben',
    titleTranslation: 'ثلاث كلمات لحياة كاملة',
    text: 'Leonie Brandt verdiente ihr Geld mit sehr wenigen Wörtern. Sie war Werbetexterin, und zwar eine der besten. Ein Werbetexter, sagte sie gern, sei ein Dichter mit Miete. Ihr berühmtester Satz bestand aus drei Wörtern und verkaufte Matratzen: „Liegen. Lassen. Leben.“ Das Wortspiel war so einprägsam, dass die Leute es sich auf T-Shirts druckten. Dass man es sogar in Schulbüchern fand, machte sie stolz und ein wenig müde.\n\nDabei hatte sie etwas ganz anderes gelernt. An der Universität hatte sie Philosophie studiert, bei einem Philosophen, der im Winter keine Socken trug, und bei einer Philosophin, die nie lachte. Ihre Abschlussarbeit handelte von der Willensfreiheit. Kann ein Mensch wirklich frei entscheiden, oder entscheidet sein Unterbewusstsein, lange bevor er es merkt? „Damals wusste ich nicht“, sagt sie, „dass ich später von dieser Frage leben würde.“ Denn was tut Werbung anderes? Sie spricht nicht mit dem Verstand, sie wirkt unbewusst.\n\nDer Tag, an dem alles anders wurde, begann mit einer Bestellung. Eine Partei wollte Plakate, und der Text sollte reißerisch sein. „Wir brauchen einen Blickfang“, sagte der Kunde, „etwas, das Aufsehen macht. Die Überschrift muss knallen, der Untertitel darf lügen.“ Leonie schrieb zwei Stunden lang. Es wurde ihre beste Arbeit: plakativ, frech, aufsehenerregend. Dann las sie sie laut vor und erschrak. Es gab darin eine Anspielung auf die Nachbarn im Osten der Stadt, so fein, dass man sie leugnen konnte. Wer auf etwas anspielen will, ohne es zu sagen, braucht Talent. Leonie hatte Talent. Sie löschte die Datei.\n\nMoralisch war ihr der Fall sofort klar, vernünftig war er nicht. Der Auftrag hätte sie ein Jahr lang ernährt. „Moral ist teuer“, schrieb sie an diesem Abend in ihr Heft, „aber man zahlt sie nur einmal.“ Die Vernunft, auf die sich alle immer berufen, riet ihr zum Gegenteil. Sie kündigte trotzdem. In der Zeitung erschien ein Foto von ihr mit leeren Händen, und die Bildunterschrift lautete: „Ihr fehlen die Worte.“ Das fand sie, ehrlich gesagt, ziemlich gut. In den Monaten danach verkaufte sie zuerst ihr Auto, dann das Sofa und schließlich, mit einem gewissen Vergnügen, ihre Matratze. Freunde fragten, ob sie verrückt geworden sei. Ihr alter Professor, der ohne Socken, schickte ihr eine Postkarte, auf der nur ein Fragezeichen stand. Sie hängte sie über den Küchentisch, denn genau das hatte ihr jahrelang gefehlt: jemand, der ihr keine Antwort verkaufen wollte. Abends saß sie davor, trank Tee und stellte sich vor, wie er barfuß durch den Schnee lief.\n\nSeitdem unterrichtet sie junge Menschen in Rhetorik. Der erste Kurs fand in einer Turnhalle statt. Wer glaubt, gute Redner würden geboren, den korrigiert sie freundlich. Charisma helfe, Eloquenz auch, doch beides sei wie eine schöne Stimme am Telefon: Man höre gern zu und wisse danach nicht, worum es ging. Überzeugungskraft entstehe anders. „Such dir einen Aufhänger, der wahr ist“, rät sie. „Eine Erinnerung, einen Geruch, eine Zahl. Nimm keine Redewendung, die schon tausend andere benutzt haben. Und lass jedes Schlagwort weg, das auch auf einer Matratze stehen könnte.“\n\nIhr liebster Schüler heißt Tarek und stotterte. Er wollte vor dem Gemeinderat für einen Jugendraum plädieren. Rhetorisch gesehen war seine Rede ein Unfall. Er verlor den Zettel, er machte lange Pausen, seine Wortwahl war einfach. Nach ihm sprach eine Rednerin, die sehr wortgewandt war und dreimal den Bürgermeister zum Lachen brachte. Doch als abgestimmt wurde, erinnerten sich alle nur an einen Satz des Jungen: „Wir sitzen im Winter in der Bushaltestelle, weil sie ein Dach hat.“ Das war kein Appell und kein Trick. Mitreißend war es auf eine stille Art. Es war das kürzeste Plädoyer, das man in diesem Saal je gehört hatte, und es bekam elf von elf Stimmen. Tarek selbst merkte es erst, als seine Mutter in der letzten Reihe zu klatschen begann.\n\nAbends, wenn die Halle leer ist, liest Leonie wieder die alten Bücher. Sie nennt das ihre private Wahrheitssuche. Erkenntnistheorie lese sich heute anders als mit zwanzig, sagt sie, nämlich langsamer und mit mehr Humor. Was ist Bewusstsein? Warum ist unser Dasein so kurz und die Warteschlange im Supermarkt so lang? Philosophisch betrachtet, meint sie, habe sie ihr ganzes Leben lang an denselben Fragen gearbeitet, nur mit verschiedenen Preisen. „Man darf an Gefühle appellieren“, steht in ihrem Heft auf der letzten Seite, „aber man soll dem anderen die Tür offen lassen, damit er Nein sagen kann.“ Darunter hat sie drei Wörter geschrieben, die niemand kaufen kann: „Fragen. Zuhören. Bleiben.“',
    questions: [
      ReadingChoice(
        question: 'Warum löschte Leonie den Text für die Partei?',
        options: [
          'Er griff versteckt andere Menschen an.',
          'Er war ihr nicht frech genug.',
          'Der Kunde hatte nicht bezahlt.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question:
            'Was hält Leonie für wichtig, wenn man andere überzeugen will?',
        options: [
          'möglichst viele bekannte Sprüche',
          'eine besonders schöne Stimme',
          'etwas Echtes zu erzählen',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Warum hatte Tarek Erfolg?',
        options: [
          'Sein einfacher Satz blieb allen im Gedächtnis.',
          'Er sprach viel besser als alle anderen.',
          'Er brachte den Bürgermeister zum Lachen.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Leonie hatte früher Philosophie studiert.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement:
            'Das Nein zu dem Auftrag war für Leonie finanziell ein Vorteil.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Das Foto in der Zeitung machte sie sehr wütend.',
        answer: false,
      ),
    ],
  ),
  c1Reading77,
  c1Reading78,
  c1Reading79,
  c1Reading80,
  c1Reading81,
  c1Reading82,
  ReadingPassage(
    id: 'c1-reading-12',
    levelCode: 'C1',
    afterLessonId: 'c1-31-irony',
    title: 'Das Komma des Herrn Wenzel',
    titleTranslation: 'فاصلة السيّد فينتسل',
    text: 'Herr Wenzel arbeitete seit 34 Jahren im Lektorat eines kleinen Verlags, und wer ihn suchte, folgte dem Geräusch seines Bleistifts. Er konnte nicht anders, als Korrektur zu lesen. Er las Speisekarten Korrektur, Fahrpläne und einmal sogar eine Todesanzeige, was ihm die Familie lange nicht verzieh. „Korrektur lesen ist kein Beruf“, pflegte er zu sagen, „es ist eine Art zu atmen.“\n\nEines Morgens lag auf seinem Tisch ein Manuskript ohne Absender. Es umfasste 200 Seiten, und es enthielt kein einziges Komma. Keinen Punkt, kein Semikolon, nichts. Nur ab und zu einen Gedankenstrich, wie eine Tür, die im Wind schlägt. Herr Wenzel setzte die Brille auf, nahm sie wieder ab und kochte Tee. Dann begann er zu lesen, um halb neun. Um vier Uhr nachmittags hatte er noch keinen Strich gemacht. Das war ihm noch nie passiert.\n\nDas Buch war eine Satire. Es erzählte von einem Land, in dem die Regierung die Zeichensetzung verbietet, weil Pausen die Leute zum Nachdenken bringen. Ein Kabarettist wird verhaftet, nachdem er auf der Bühne einen Doppelpunkt gemacht hat, und zwar mit den Fäusten. Eine Kabarettistin tritt danach nur noch auf und schweigt, zwei Stunden lang, während das Publikum Tränen lacht. Das kleine Kabarett wird zum einzigen Ort, an dem man noch Luft holen darf. Satirisch war jede Zeile, doch unter dem Spott lag etwas Trauriges, eine Art Galgenhumor, der Herrn Wenzel an seinen Vater erinnerte.\n\nSeine Chefin, eine studierte Soziologin, war weniger begeistert. „Das kann niemand lesen“, sagte sie. „Ein Soziologe an der Universität vielleicht, der über Individualisierung forscht. Aber doch nicht die Leute im Zug.“ Es sei eine sehr bequeme Ironie, sich über alle lustig zu machen. Die Oberschicht werde verspottet, die Mittelschicht auch, und keine soziale Schicht komme gut weg. „Die Soziologie nennt so etwas Wertewandel“, sagte sie, halb ironisch, „ich nenne es schlechte Laune.“ Verspotten könne jeder. Wo bleibe das Gemeinwohl? Und die Rechtschreibung! In jedem dritten Absatz ein Tippfehler!\n\nHerr Wenzel hatte zu diesem Punkt zwei Dinge zu sagen, und er sagte sie, wie es seine Art war, der Reihe nach. „Es gibt die Regeln, und es gibt den Text. Ersteres kann man lernen, Letzteres nicht.“ Das sei keine Übertreibung. Darüber hinaus habe er die Tippfehler gezählt. Es seien 26, und wenn man die falschen Buchstaben hintereinander schreibe, ergebe sich das Alphabet. Hierzu fiel der Chefin nichts ein. Sie wurde nicht sarkastisch, obwohl Sarkasmus sonst ihre Art war, müde zu sein. Sie setzte sich.\n\nWas dann folgte, war das seltsamste Lektorat der Verlagsgeschichte. Zu lektorieren gab es ja eigentlich nichts, und doch saßen sie sechs Wochen daran. Jedes Anführungszeichen wurde diskutiert, das der Autor nicht gesetzt hatte, jede Klammer, die fehlte. Am Ende fügten sie genau einen Bindestrich ein, auf Seite 87, damit niemand ein Wort falsch verstand. „Eine halbe Stunde pro Millimeter“, rechnete Herr Wenzel aus. Es war eine Untertreibung. In diesen Wochen veränderte sich etwas im Haus. Die Chefin ließ mittags die Tür offen, was sie seit Jahren nicht getan hatte, und einmal hörte man die beiden sogar lachen. Den Umschlag durfte der Lehrling entwerfen. Er blieb weiß, und nur wer ihn schräg ins Licht hielt, sah darauf einen einzigen glänzenden Punkt. Die Druckerei rief zweimal an, weil sie das für einen Fehler hielt, und schickte zur Sicherheit noch ein Muster.\n\nDas Buch wurde ein Erfolg, und zwar gerade bei den Leuten im Zug. Sie lasen es laut, denn nur so verstand man, wo die Pausen lagen. In manchen Abteilen lasen sich Fremde gegenseitig vor. Der Individualismus unserer Zeit, schrieb eine Zeitung etwas spöttisch, habe für zwei Stationen Pause gemacht. Demgegenüber klagten einige Lehrer, die Jugend verlerne nun endgültig, wo ein Komma stehe. Ein Schüler antwortete ihnen in einem Leserbrief ohne ein einziges Satzzeichen, und niemand wusste, ob er es ernst meinte.\n\nWer der Autor war, kam erst Jahre später heraus. Bei Herrn Wenzels Abschied, es gab Kuchen und zu warmen Sekt, stand die Putzfrau des Verlags auf, Frau Dimitrova, die seit elf Jahren jeden Abend seinen Papierkorb geleert hatte. Darin hatte sie gelesen, was er strich. „Er hat so viele Kommas weggeworfen“, sagte sie. „Da dachte ich, ich schreibe ihm mal ein Buch, in dem er sie alle wieder einsetzen darf.“ Herr Wenzel sah sie lange an. Dann nahm er seinen Bleistift, legte ihn ihr in die Hand und machte, vielleicht zum ersten Mal in seinem Leben, eine Pause ohne Zeichen.',
    questions: [
      ReadingChoice(
        question: 'Was war an dem Manuskript ungewöhnlich?',
        options: [
          'Es war in einer fremden Sprache geschrieben.',
          'Es bestand nur aus Bildern.',
          'Es hatte fast keine Satzzeichen.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was entdeckte Herr Wenzel an den Fehlern?',
        options: [
          'Sie stammten von der Chefin.',
          'Sie waren mit Absicht gemacht.',
          'Sie waren alle auf derselben Seite.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Wo wurde das Buch besonders gern gelesen?',
        options: ['in Schulen', 'in Theatern', 'in Zügen'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Die Chefin war von Anfang an von dem Buch begeistert.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Am Ende fügte der Verlag nur ein einziges Zeichen ein.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Eine Mitarbeiterin, die im Verlag putzte, hatte das Buch geschrieben.',
        answer: true,
      ),
    ],
  ),
  c1Reading83,
  c1Reading84,
  c1Reading85,
  c1Reading86,
  c1Reading87,
  c1Reading88,
  ReadingPassage(
    id: 'c1-reading-13',
    levelCode: 'C1',
    afterLessonId: 'c1-34-particles-advanced',
    title: 'Der Krieg um das Wort',
    titleTranslation: 'الحرب على الكلمة',
    text: 'Im Haus Lerchenweg 9 wohnen acht Parteien, und seit März haben sie Zoff. Angefangen hat alles mit einem Zettel im Treppenhaus. „Liebe Community“, stand da, „am Samstag großes Cleaning im Hof. Bitte bloß nicht vergessen!“ Darunter hatte jemand mit roter Tinte geschrieben: „Wir sind keine Community. Wir sind Mieter.“\n\nDer Zettel stammte von Mila, 19, aus dem dritten Stock, die rote Tinte von Herrn Sebald, 78, aus dem ersten. Herr Sebald ist Sprachpurist, und zwar aus Überzeugung. Jeder Anglizismus schmerzt ihn wie ein Stein im Schuh. Am liebsten würde er alles eindeutschen, sogar den Computer. Mila hingegen findet, dass man Sprache nicht einsperren kann. „Fenster ist auch ein Lehnwort“, rief sie ihm durch die Tür zu, „und Sie haben sechs davon!“ Es begann ein Zank, wie ihn das Haus lange nicht erlebt hatte.\n\nBald ging es nicht mehr um den Hof. Man begann zu sticheln, zuerst auf Zetteln, dann im Aufzug. Die einen sprachen von Sprachpflege, die anderen von Museum. Frau Okoye aus dem Erdgeschoss, die nicht wollte, dass alle sich zanken, wollte den Streit verharmlosen: „Es ist doch nur ein Zettel.“ Aber gerade diese Verharmlosung brachte Herrn Sebald dazu, aus der Haut zu fahren. „Man muss doch einmal aus der Haut fahren dürfen!“, rief er. „So fängt es immer an! Heute heißt der Hausmeister Facility Manager, morgen heißen Entlassungen Freisetzung. Das ist kein Sprachwandel, das ist Manipulation!“\n\nMan kann ihn einen Nörgler nennen, und das tun auch viele. Aber wer ihm zuhört, erfährt etwas. Als Kind hatte er erlebt, wie Propaganda klingt. Er weiß, dass ein Euphemismus selten allein kommt und dass man Menschen zuerst mit Wörtern verletzt. Für jedes Jahr sammelt er in einem Heft ein Unwort. „Wer die Dinge beschönigen will, hat etwas vor“, sagt er. „Zuerst schafft man ein Feindbild, dann einen Sündenbock, dann wundert man sich über die Hetze.“ Jeder Populist wisse das. Populismus lebe davon, dass keiner nachfragt. Populistisch, so Sebald, sei nicht der, der einfach spreche, sondern der, der andere für dumm halte.\n\nDas Problem war nur: Genau das warf Mila ihm vor. Er tue so, als wolle sie jemanden manipulieren oder diffamieren, dabei wolle sie nur den Hof putzen. Zudem spreche er selbst nicht wie die anderen. Als ehemaliger Seemann benutzt er einen Jargon, den im Haus kein Mensch versteht. Eine Fachsprache, sagt er. „Und was ist dann Jugendsprache?“, fragte Mila. „Auch eine. Sie hat nur jüngere Fachleute.“ Darauf wusste er zum ersten Mal keine Antwort.\n\nNun sind beide Dickköpfe, das liegt vielleicht am Haus. Frau Okoye, die beruflich Streit schlichten muss, wurde schließlich zum Schlichter ernannt. „Schlichterin“, verbesserte sie, „so viel Sprachpflege darf sein.“ Sie stellte zwei Stühle in den Hof und eine Regel auf: Jeder schenkt dem anderen ein Wort. Nörgeln ist verboten. Herr Sebald, dickköpfig, wie er ist, kam mit einem Zettel, auf dem „Kladderadatsch“ stand. „Das wird aussterben, wenn es keiner benutzt“, sagte er. „Es bedeutet: Alles fällt mit viel Lärm herunter.“ Mila lachte so laut, dass im zweiten Stock ein Fenster aufging. Sie schenkte ihm „lost“. „Kein Modewort“, erklärte sie. „Es ist, wenn man irgendwo steht und nicht mehr weiß, warum.“ Herr Sebald schwieg. Dann sagte er leise: „Das kenne ich.“\n\nVon da an trafen sie sich jeden Samstag. Herr Sebald lernte, dass „LG“ eine Abkürzung ist und keine Firma. Mila erfuhr, dass Frau Okoyes Großmutter eine Minderheitensprache sprach, die heute nur noch vierzig Menschen verstehen, und dass es dort für Schnee kein Wort gibt, aber elf für Regen. Eines davon meint den Regen, der erst fällt, wenn man die Wäsche schon hereingeholt hat. Herr Sebald schrieb es dreimal in sein Heft und benutzt es seitdem für die Hausverwaltung. Sie begannen eine Liste zu führen, auf der jeder neue Fachbegriff und jedes alte Wort willkommen ist, denn man kann auch das Schöne propagieren. Über den richtigen Sprachgebrauch streiten sie natürlich weiter. Sturheit, sagt Mila, sei auch eine Form von Treue. „Du kannst mir ruhig mal recht geben, du Dickkopf“, sagt sie dann, und er antwortet: „Morgen.“\n\nDer Hof ist übrigens immer noch nicht geputzt. Aber im Treppenhaus hängt ein neuer Zettel, in zwei Handschriften, eine rot, eine grün: „Liebe Nachbarn, am Samstag großer Kladderadatsch im Hof. Danach Kuchen. Wer nicht weiß, wo der Hof ist, ist lost.“ Es kamen, zum ersten Mal seit vielen Jahren, alle acht Parteien. Sogar das Ehepaar aus dem vierten Stock, von dem niemand gewusst hatte, dass es überhaupt zu Hause war.',
    questions: [
      ReadingChoice(
        question: 'Was störte Herrn Sebald an dem ersten Zettel?',
        options: ['die Uhrzeit', 'der Kuchen', 'die englischen Wörter'],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Warum achtet Herr Sebald so genau auf Wörter?',
        options: [
          'Er war früher Deutschlehrer.',
          'Er hat erlebt, wie man mit Sprache Menschen schadet.',
          'Er versteht nur wenig Deutsch.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was mussten Mila und Herr Sebald im Hof tun?',
        options: [
          'sich gegenseitig ein Wort schenken',
          'gemeinsam den Hof putzen',
          'einen Brief an den Vermieter schreiben',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Mila wollte mit ihrem Zettel jemanden beleidigen.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Herr Sebald kennt das Gefühl, das „lost“ beschreibt.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Der neue Zettel stammt von beiden zusammen.',
        answer: true,
      ),
    ],
  ),
  c1Reading89,
  c1Reading90,
  c1Reading91,
  c1Reading92,
  c1Reading93,
  c1Reading94,
  ReadingPassage(
    id: 'c1-reading-14',
    levelCode: 'C1',
    afterLessonId: 'c1-37-quoting-sources',
    title: 'Die Fußnote',
    titleTranslation: 'الهامش',
    text: 'Als Dr. Henrike Vogt die Leitung des Archivs für Wetterkunde übernahm, warnte man sie vor allem Möglichen: vor dem Dach, vor der Heizung und vor Herrn Lüders. Niemand warnte sie vor der Fußnote 114.\n\nDas Archiv gibt seit 1920 eine Fachzeitschrift heraus, die auf der ganzen Welt etwa 300 Menschen lesen, diese allerdings gründlich. Die Hierarchie im Haus war so alt wie die Möbel. Ganz oben saß der Direktor, ganz unten der Praktikant, und dazwischen klopfte man an. Henrike wollte nicht hierarchisch führen. Von einer Führungskraft erwartete sie, dass sie Türen öffnet. Ihr Führungsstil bestand darin, dass sie morgens mit dem Kaffee durch alle Zimmer ging und fragte: „Was würden Sie anders machen?“ Zuerst sagte niemand etwas. Mitspracherecht muss man üben wie Klavier.\n\nNach zwei Monaten klopfte es. Es war Jonte, der Praktikant, und er war weiß wie Papier. Er hatte für ein Gutachten alte Arbeiten geprüft und war dabei auf ein Buch von Herrn Lüders gestoßen, das im Haus als Bibel galt: „Der Nebel im Norden“, streng empirisch und 600 Seiten lang, ein Werk, von dem mehrere Preise und ein Straßenname abhingen. „In Fußnote 114“, sagte Jonte, „fehlt eine Quellenangabe. Und wenn man genau hinsieht, fehlt sie nicht nur dort.“ Er legte ein dünnes, vergilbtes Heft auf den Tisch, geschrieben 1951 von einer gewissen Alma Reuter. Ganze Seiten stimmten überein, Wort für Wort.\n\nHenrike las die Nacht hindurch. Sie wollte nichts behaupten, was sie nicht belegen konnte. Als Forscherin wusste sie, dass eine Analyse nur so gut ist wie ihre Methode, und so ging sie methodisch vor: links das Heft, rechts das Buch. Die Fragestellung war dieselbe, die Methodik auch. Sogar die Versuchsperson, die 1950 jeden Morgen aus dem Fenster geschaut und den Nebel gezeichnet hatte, trug denselben Namen. Manchmal hatte Lüders versucht, den Text zu paraphrasieren, doch jede Paraphrase war nur ein dünner Mantel. Im Inhaltsverzeichnis hatte er drei Kapitel vertauscht. Im Literaturverzeichnis, das neunzehn Seiten lang war, fehlte genau ein Name. Es war ein Plagiat, daran gab es am Morgen keinen Zweifel mehr. Jeder Beleg lag auf dem Tisch.\n\nNun hätte man das Ganze still regeln können, und einige im Haus rieten dazu. Das Betriebsklima! Der Ruf! Wer wolle denn heute noch wissen, wer 1951 den Nebel gezählt habe? Das Urheberrecht, sagte ein Kollege, sei Sache der Juristen. Destruktiv nannte ein anderer die Eigeninitiative des Praktikanten. Henrike hörte sich jede Meinungsverschiedenheit an. Dann sagte sie: „Man kann Aufgaben delegieren, aber keine Verantwortung.“ Sie zog ihren Mantel an und fuhr zu Herrn Lüders.\n\nEr öffnete selbst, ein kleiner Mann von 85 Jahren. Als er das Heft sah, setzte er sich auf die Treppe. „Ich habe vierzig Jahre auf Sie gewartet“, sagte er. Und dann erzählte er. Zu plagiieren sei nie sein Plan gewesen. Alma Reuter sei seine Lehrerin gewesen, eine glänzende Forscherin, der man keine Stelle gab. Nach ihrem Tod habe er ihre Arbeit veröffentlichen wollen, doch der Verlag habe gesagt: ohne bekannten Namen kein Buch. Er habe sich eingeredet, es sei für sie. Dann kam der erste Preis, und dann war es zu spät. „Der Urheber eines Buches ist nicht, wer auf dem Umschlag steht“, sagte er. „Es ist der, der gefroren hat, als er den Nebel gezählt hat.“\n\nWas tut man mit einem solchen Satz? Henrike berief eine Sitzung ein, zu der alle kamen, auch der Hausmeister. Eine Schlichtung war es nicht, denn es gab nichts zu schlichten. Sie wollte konstruktiv sein. Zuerst ließ sie Jonte darlegen, was er gefunden hatte. Seine Darlegung dauerte zehn Minuten und war besser als manche Vorlesung. Zum Forschungsstand sagte er, die Empirie von 1951 sei bis heute richtig; nur eine Variable, der Wind, sei damals nicht gemessen worden. „Da ist noch eine Forschungslücke“, meinte er und wurde rot. „Die könnte man schließen.“\n\nIm Herbst erschien das Buch neu, mit einem anderen Namen auf dem Umschlag. Das Vorwort hatte Herr Lüders geschrieben, zwei Seiten, ohne eine einzige Entschuldigung, die man nicht verstanden hätte. Ein Preis wurde zurückgegeben, die Straße umbenannt. Alma Reuters Heft gehört jetzt zur Primärliteratur, und was andere darüber schreiben, ist, wie es sich gehört, Sekundärliteratur. Die Fluktuation im Archiv ist gesunken, was vermutlich nicht nur an der neuen Heizung liegt. Über Mitarbeiterführung hält Henrike inzwischen Vorträge, in denen nur ein einziges Bild vorkommt: eine Fußnote.\n\nUnd Jonte? In seinem Arbeitszeugnis steht, er habe „stets sehr genau hingesehen“. Er hat es eingerahmt. Zurzeit steht er jeden Morgen um sechs am Fenster des Archivs, misst den Wind und zeichnet den Nebel. Man müsse analysieren, sagt er, worauf unser Wissen beruhe. Meistens beruhe es auf jemandem, der früh aufgestanden sei. Neben ihm auf dem Fensterbrett liegt ein Heft, dessen erste Seite noch leer ist, bis auf eine Zeile: „Mit Dank an A. R.“',
    questions: [
      ReadingChoice(
        question: 'Was war an dem Buch von Herrn Lüders falsch?',
        options: [
          'Die Messungen waren erfunden.',
          'Es war nie gedruckt worden.',
          'Er hatte es von seiner Lehrerin abgeschrieben.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wie reagierte Herr Lüders auf den Besuch?',
        options: [
          'Er gab alles zu.',
          'Er rief einen Anwalt.',
          'Er schickte Henrike weg.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was fehlte in der Arbeit von 1951?',
        options: [
          'Messungen des Windes',
          'Zeichnungen des Nebels',
          'die Namen der Städte',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Alle Kollegen wollten den Fall sofort öffentlich machen.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Die Straße hat heute einen anderen Namen.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Jonte führt die Arbeit von Alma Reuter weiter.',
        answer: true,
      ),
    ],
  ),
  c1Reading95,
  c1Reading96,
  c1Reading97,
  ReadingPassage(
    id: 'c1-reading-15',
    levelCode: 'C1',
    afterLessonId: 'c1-40-numbers-data-language',
    title: 'Die Wiese, die zählen konnte',
    titleTranslation: 'المرج الذي كان يعدّ',
    text: 'Am Rand von Grevenau, zwischen einem alten Atomkraftwerk und einer Schnellstraße, liegt eine Wiese, für die sich fünfzig Jahre lang niemand interessierte. Heute ist sie die am besten untersuchte Wiese des Landes. An 240 Stellen stecken kleine Mikrofone in der Erde, und in einem Bauwagen daneben sitzt Nele Harms und hört zu.\n\nNele ist Biologin, aber sie sagt lieber, sie sei Buchhalterin der Natur. Als man die Kernkraft in Grevenau aufgab, blieb rund um das Werk ein Streifen Land, den keiner betreten durfte. Ein besseres Versprechen kann man der Artenvielfalt nicht machen. „Kein Dünger, kein Hund, kein Picknick“, zählt sie auf. „Fast fünfzig Jahre Ruhe. Das ist für einen Käfer länger als für uns die ganze Evolution.“ Ein Ökosystem, das man in Ruhe lasse, werde nicht ordentlicher, sondern reicher.\n\nDoch wie zählt man, was sich versteckt? Früher ging man mit Netz und Notizbuch los. Man begann, die Tiere zu sortieren, wie man es gelernt hatte: hier ein Säugetier, dort ein Reptil, dort Vögel. Jede Gattung bekam ihr Kästchen. Dass wir die Welt einteilen, ist nützlich, findet Nele, aber es hat eine Schwäche: Man findet nur, wonach man sucht. Die Mikrofone dagegen hören alles, auch das, wofür es noch keinen Namen gibt. Die Datenmenge ist gewaltig. In einer einzigen Nacht entstehen schätzungsweise achtzig Stunden Tonmaterial, in einem Sommer annähernd das Dreifache dessen, was ein Mensch in seinem Leben hören könnte.\n\nHier kommt die künstliche Intelligenz ins Spiel. Ein Algorithmus vergleicht jedes Geräusch mit einer Datenbank und versucht, es zu klassifizieren. Am Anfang war die Fehlerquote erschreckend. Einen Traktor hielt das Programm für einen Frosch, und Neles Schnarchen, sie war im Bauwagen eingeschlafen, für ein seltenes Wildschwein. Inzwischen ist sie um zwanzig Prozentpunkte gesunken. Trotzdem prüft Nele jede größere Abweichung selbst. „Die Maschine gibt mir eine Wahrscheinlichkeit“, sagt sie, „keine Wahrheit. Wenn ihre Einteilung von meiner abweichen sollte, höre ich dreimal hin. Zweimal hat sie recht.“\n\nIm vergangenen Mai geschah etwas Merkwürdiges. Jeden Freitag gegen elf Uhr abends wurden die Grillen leiser, alle gleichzeitig, um fast die Hälfte unter dem Mittelwert. Eine solche Regelmäßigkeit kennt die Natur nicht; Grillen haben kein Wochenende. Was konnte so etwas auslösen? Gab es überhaupt einen einzigen Auslöser? Nele prüfte die Temperatur, den Mond, den Verkehr. Sie fand eine Korrelation nach der anderen, denn mit genug Daten lässt sich fast alles verbinden. Die Zahl der Lastwagen schien mit dem Schweigen zu korrelieren, der Bierverkauf im Dorf aber auch. „Zwei Dinge können zusammen auftreten, ohne dass das eine das andere verursachen muss“, erklärt sie. „Das ist die wichtigste Definition, die ich je gelernt habe: Man muss definieren, was man mit ‚weil‘ meint.“\n\nAlso setzte sie sich an einem Freitag selbst in die Wiese. Um zehn vor elf hörte sie Schritte. Es war ein alter Mann mit einer Taschenlampe und einem Akkordeon. Er setzte sich auf einen Stein, spielte zwei Lieder und ging. Der Verursacher hieß Benno Kraus und hatte dreißig Jahre im Kraftwerk gearbeitet. Seine Frau und er hatten sich freitags nach der Spätschicht an diesem Zaun getroffen. „Das darf man wohl nicht?“, fragte er. „Doch“, sagte Nele, „Sie müssen sogar. Sie sind Teil der Datenerhebung.“ Er lachte, zum ersten Mal seit Langem, wie er später erzählte, und fragte, ob sie einen Musikwunsch habe. Sie wünschte sich das Lied, zu dem seine Frau am liebsten getanzt hatte. Es war ein Walzer, der viel zu schnell begann und dann immer langsamer wurde, und Nele vergaß zum ersten Mal in diesem Sommer, auf die Uhr zu sehen.\n\nUrsächlich für die Stille war übrigens nicht die Musik, sondern das Licht der Lampe. Auch das fand sie nur durch Zufall heraus, als Benno einmal die Batterien vergaß. Die Wechselwirkung zwischen Tieren und Licht ist seither ihr eigentliches Thema. Ein Merkmal der Grevenauer Grillen scheint zu sein, dass sie auf rotes Licht nicht reagieren. Mehrere Städte wollen nun ihre Laternen ändern. Klimaneutral wird die Welt davon nicht, das weiß Nele. Jeder Energieträger hat seinen Preis, ob Kohle, Wind oder ein anderer Brennstoff, und keine Emission verschwindet, weil jemand eine Wiese liebt. Von einem Kipppunkt zu sprechen, macht vielen Menschen nur Angst. Sie erzählt ihnen deshalb lieber von Benno.\n\nUnter dem Oberbegriff „Störung“ hatte der Computer die Freitage abgelegt. Nele hat dafür eine neue Klassifikation angelegt, eine, die nur einen einzigen Eintrag umfasst: „Akkordeon, Walzer, verliebt“. Wer im Herbst Daten erheben möchte, kann sich bei ihr melden. Man bekommt eine Decke, eine rote Lampe und die Anweisung, eine Stunde lang nichts zu tun. Bisher, sagt sie, habe das noch niemand beim ersten Mal geschafft. Der Rekord liegt bei 41 Minuten. Eine Neunjährige hält ihn, und als man sie fragte, wie sie das gemacht habe, legte sie den Finger auf den Mund und zeigte auf das Gras.',
    questions: [
      ReadingChoice(
        question: 'Warum leben auf der Wiese so viele Arten?',
        options: [
          'Man hat dort viele Tiere ausgesetzt.',
          'Bauern haben sie gut gepflegt.',
          'Lange Zeit durfte niemand dorthin.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was tat der alte Mann freitags auf der Wiese?',
        options: [
          'Er dachte musizierend an seine Frau.',
          'Er fing Grillen.',
          'Er reparierte die Mikrofone.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was machte die Grillen wirklich leiser?',
        options: [
          'der Klang des Akkordeons',
          'das Licht einer Lampe',
          'der Lärm der Lastwagen',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Nele glaubt dem Computer, ohne ihn zu kontrollieren.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Nele sagt, dass zwei Dinge gleichzeitig passieren können, ohne dass eins der Grund für das andere ist.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Die meisten Menschen schaffen es leicht, eine Stunde lang nichts zu tun.',
        answer: false,
      ),
    ],
  ),
  c1Reading98,
  c1Reading99,
  c1Reading100,
  ReadingPassage(
    id: 'c1-reading-16',
    levelCode: 'C1',
    afterLessonId: 'c1-43-past-tenses-narrative',
    title: 'Das Gedicht unter dem Fußboden',
    titleTranslation: 'القصيدة تحت الأرضية',
    text: 'Als die Handwerker im alten Pfarrhaus von Zehlin den Fußboden öffneten, fanden sie Staub, eine Puppe ohne Kopf und eine Blechdose. In der Dose lagen achtzehn Gedichte, mit Bleistift auf die Rückseiten von Lebensmittelkarten geschrieben. Kein Name, kein Datum, nur unter dem letzten Vers ein kleines gezeichnetes Schiff.\n\nDie Lehrerin Marlene Kuhn, die im Dorf den Leseklub leitet, nahm die Dose mit nach Hause und schlief drei Nächte nicht. „Ich bin keine Fachfrau für Lyrik“, sagt sie. „Aber ich merke, wenn jemand um sein Leben schreibt.“ Das Papier stammte aus der Nachkriegszeit. Zehlin lag damals in der sowjetischen Besatzungszone, zwei Kilometer weiter begann die britische, und dazwischen floss ein Bach, über den man als Kind noch springen konnte und als Erwachsener nicht mehr durfte. Was jede Siegermacht auf ihrer Seite versprach, klang ähnlich. Was sie tat, unterschied sich.\n\nDer Leseklub begann zu interpretieren, wie man es in der Schule lernt: Wer spricht hier? Welche Strophe reimt sich, welche nicht, und warum? Das Versmaß war einfach, fast wie in einem Kinderlied. Der Reim aber fehlte immer an derselben Stelle, dort, wo das Wort „Haus“ stand. „Vielleicht darf das Wort sich reimen, aber es will nicht“, meinte der Bäcker, „weil es kein Haus mehr gab.“ Die einen fanden die Texte melancholisch, die anderen zornig. Ein Rentner, der sonst nie etwas sagte, las eine Zeile vor: „Dein Antlitz trägt der Bach davon“, und dann musste er hinausgehen. Marlene lernte daraus, dass die beste Interpretation manchmal eine zufallende Tür ist.\n\nWar das Schiff ein Symbol? Sollte es die Flucht symbolisieren, die Hoffnung, den Tod? In jedem Gedicht kam Wasser vor, es war das Leitmotiv, und die ganze Symbolik schien sich darum zu drehen. Man einigte sich auf eine Metapher für die Freiheit. Das war klug gedacht und, wie sich zeigte, vollkommen falsch.\n\nDenn im Frühjahr veröffentlichte Marlene die Gedichte in einer kleinen Zeitung, und eine Woche später rief eine Frau aus Kanada an. Sie war 93 und hieß Edith. „Das Schiff ist kein Schiff“, sagte sie, „das ist unser Hund. Er sah aus wie ein Boot, und ich konnte nicht zeichnen.“ Es dauerte einen Moment, bis Marlene lachen konnte, und dann noch einen, bis sie weinte. Sie hatte die Lyrikerin gefunden.\n\nEdiths Geschichte klingt wie eine Kurzgeschichte, in der sie selbst die Protagonistin ist, und wie jeder gute Erzähler ließ sie das Wichtigste zuerst weg. Mit siebzehn hatte sie Flugblätter gegen das neue Regime verteilt. „Eine Diktatur war gerade gestorben, und schon roch es nach der nächsten“, sagte sie. Widerstand sei ein großes Wort; sie habe nur nicht zweimal im Leben schweigen wollen. Ihr Gegenspieler war kein Diktator, sondern der freundliche Lehrer nebenan, der Listen schrieb. Eines Nachts musste sie weg, über den Bach, mit dem Hund. Die Gedichte ließ sie unter dem Fußboden, „weil Papier schwimmt, aber schlecht“.\n\nDann kam der Kalte Krieg, und aus dem Bach wurde eine Grenze mit Türmen. Vierzig Jahre blieb das Land geteilt. Von der Teilung sprach Edith in Toronto nie. Ihre Kinder hielten sie für wehmütig, wenn sie am Fenster stand. „Es war keine Wehmut“, sagt sie, „es war Wut in Hausschuhen.“ Als der Mauerfall im Fernsehen kam, bügelte sie gerade. Sie bügelte weiter, bis das Hemd ein Loch hatte. Zur Wiedervereinigung schickte ihr jemand ein Stück Stein in einer Plastiktüte. Es liegt seitdem auf dem Kühlschrank und hält einen Einkaufszettel fest.\n\nWarum sie nie zurückgekommen sei? Nach der Wende habe sie es geplant, zweimal sogar gepackt. Aber sie habe Angst gehabt, dass alles kleiner sei, als sie es brauche. Zur Aufarbeitung, erklärt Marlene, gehöre nun einmal auch das, was nicht passiert ist. Der Zeitgeist verlange nach klaren Geschichten mit einem Helden, einem Protagonisten, an dem man alles verdeutlichen könne. Ediths Leben sei nicht so. Es wechsle ständig die Erzählperspektive.\n\nIm September kam sie doch. Ihre Enkelin schob den Rollstuhl, das halbe Dorf stand an der Straße, und niemand wusste, was man in einem solchen Fall tut. Jemand hatte sehnsüchtig ein Lied vorbereitet, aber die Musik fiel aus. Edith wollte zuerst das Haus sehen, dann den Bach. Er war sehr schmal. „Lyrisch ist das ja nicht gerade“, stellte sie fest, denn am Ufer lag ein alter Autoreifen. Man lachte, und die Melancholie, mit der alle gerechnet hatten, blieb irgendwo auf dem Feldweg stehen.\n\nAm Abend las sie vor, ohne Brille, denn sie konnte alles auswendig. Ein junger Lyriker aus der Stadt, der extra angereist war, fragte danach, ob das fehlende Reimwort auf „Haus“ metaphorisch zu verstehen sei. Edith dachte nach. „Nein“, sagte sie. „Mir ist damals einfach nur Maus eingefallen, und das fand ich dumm.“ Dann bat sie um ein Stück Papier und zeichnete, mit zitternder Hand, noch einmal den Hund. Diesmal sah er wirklich aus wie ein Hund. Aber wer genau hinsah, erkannte unter seinen Pfoten ein paar kleine Wellen.',
    questions: [
      ReadingChoice(
        question: 'Wo lagen die Gedichte?',
        options: [
          'unter dem Boden eines Hauses',
          'in einer Bibliothek',
          'auf einem Schiff',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was zeigte die kleine Zeichnung wirklich?',
        options: ['ein Haus', 'ein Tier', 'ein Boot'],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Warum musste Edith ihr Dorf verlassen?',
        options: [
          'Sie wollte in Kanada studieren.',
          'Sie hatte sich gegen das Regime gestellt.',
          'Ihr Haus war abgebrannt.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was war der Grund für das fehlende Reimwort?',
        options: [
          'Edith wollte an ihr verlorenes Haus erinnern.',
          'Das Papier war kaputt.',
          'Edith fiel kein gutes ein.',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement:
            'Edith erzählte ihren Kindern oft von der Teilung des Landes.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Edith kannte ihre Gedichte noch auswendig.',
        answer: true,
      ),
    ],
  ),
  c1Reading101,
  c1Reading102,
  c1Reading103,
  ReadingPassage(
    id: 'c1-reading-17',
    levelCode: 'C1',
    afterLessonId: 'c1-46-austrian-swiss-german',
    title: 'Knödel für die Regisseurin',
    titleTranslation: 'كنودل للمخرجة',
    text: 'Der Film „Zwischen drei Tellern“ hat in diesem Jahr alles gewonnen, was man mit wenig Geld gewinnen kann. Er spielt fast nur in einer Küche. Die Geschichte dahinter ist mindestens so gut wie das Drehbuch, und sie beginnt damit, dass drei Menschen, die alle Deutsch sprachen, einander nicht verstanden.\n\nDie Regisseurin Pia Hollmann kommt aus Kiel. Für die Verfilmung eines Romans, der in den Bergen spielt, suchte sie eine passende Besetzung und fand Resi Moser, 71, eine Köchin aus der Steiermark, und Beat Zgraggen, 69, einen pensionierten Postboten aus dem Kanton Uri. Beide hatten noch nie vor einer Kamera gestanden. Gedreht werden sollte im Jänner. „Im Januar“, sagte Pia. „Sag ich ja“, sagte Resi, „heuer im Jänner.“\n\nAm ersten Tag gab es eine Einkaufsliste, geschrieben von Resi: ein Kilo Erdäpfel, sechs Paradeiser, Topfen, Schlagobers und, wenn es sie gab, getrocknete Marillen. Der Praktikant aus Hamburg stand eine Stunde im Supermarkt und rief schließlich an. „Was ist ein Erdapfel?“, flüsterte er. „Ist das Obst?“ Er kam mit Äpfeln zurück, und zwar mit Erde daran, weil er dachte, das sei gemeint. Resi weinte vor Lachen. Einen Paradeiser hatte er für eine Blume gehalten, eine Marille für einen Vornamen. Am Abend gab es deshalb Apfelstrudel, und niemand beschwerte sich, am allerwenigsten natürlich der Praktikant selbst.\n\nBeat wiederum verschwand am zweiten Morgen. Er hatte gesagt, er wolle nur schnell das Velo parkieren, und kam nicht wieder. Man suchte ihn im Hof und auf der Straße. Er saß auf dem Trottoir vor dem Haus und wartete, weil ihn niemand zum Morgenessen gerufen hatte. „Es heißt Frühstück“, sagte Pia. „Das habt ihr auch gerufen“, antwortete Beat, „aber ich dachte, das sei etwas anderes. Es war ja schon acht.“ Am Wochenende wollte er für alle grillieren, bei minus zehn Grad, und tat es auch.\n\nNun könnte man über solche Dinge einfach lachen, und das taten sie auch oft. Schwieriger war etwas anderes. Pia sagte, was sie dachte, sofort und ganz. „Das war nichts. Noch mal.“ In Kiel ist eine solche Direktheit üblich, beinahe höflich. Resi aber schwieg nach diesem Satz einen halben Tag. „Bei uns sagt man: Es war schon sehr schön, aber vielleicht probieren wir es noch ein bisserl anders“, erklärte sie später. Beat sagte gar nichts. Dass das in seinem Dorf unmissverständlich Nein bedeutet, erfuhr Pia erst nach einer Woche. Der Kulturschock, den man in Tokio erwartet, traf sie in einer Küche mit lauter Menschen, die dieselben Bücher lesen.\n\nEs wäre falsch, daraus eine Verallgemeinerung zu machen. Nicht jeder aus dem Norden ist direkt, nicht jeder in den Bergen schweigt. Wer sofort verallgemeinern will, meint Pia heute, spare sich nur das Zuhören. Aber es gibt Gepflogenheiten, und jede Gepflogenheit wirkt von außen wie eine Laune. Dass Resi niemanden vom Tisch aufstehen ließ, bevor er zweimal genommen hatte, fand der Kameramann unüblich, ja übergriffig, bis er begriff, dass sie einfach gastfreundlich war. Was uns befremden kann, ist oft nur gut gemeint.\n\nDer Durchbruch kam an einem Abend, an dem der Strom ausfiel. Man saß im Dunkeln, und Pia bat jeden, den Streit des Tages aus der Sicht eines anderen zu erzählen. Es war ein Spiel, aber einen besseren Perspektivwechsel hätte sie nicht inszenieren können. Beat spielte Pia so gut, dass sie rot wurde, was zum Glück niemand sah. Pia spielte Resi und verstand mitten im Satz, warum diese geschwiegen hatte. Am nächsten Tag warf sie das halbe Drehbuch weg. Sie wollte nicht länger einen Roman verfilmen, sie wollte diese Küche zeigen.\n\nAls der Film herauskam, war sich keine Rezension mit der anderen einig. Ein bekannter Kritiker, der sonst nur große Namen rezensieren mag, nannte die erste halbe Stunde langatmig: Man sehe einer Frau beim Kartoffelschälen zu. Eine junge Kritikerin fand genau diese Szene packend, „weil man hört, was sie nicht sagt“. Das Bühnenbild, wenn man bei einem Film so sagen darf, bestand aus einem echten Herd und einer Uhr, die falsch ging. Von einer Inszenierung sei kaum etwas zu spüren, schrieb ein Regisseur aus Wien, und das sei das größte Lob, das er kenne. Seit Kurzem zeigt man den Film auch in Kursen für interkulturelle Kommunikation, obwohl alle darin dieselbe Sprache sprechen. Oder gerade deshalb. Interkulturell, sagt Pia, sei schon eine Ehe zwischen zwei Straßen.\n\nUnd die drei? Sie sind nicht unbedingt weltoffen geworden, das waren sie vorher schon. Anpassungsfähig aber, das ja. Resi hat Beat besucht, als er im Spital lag, und ihm Knödel ins Zimmer geschmuggelt. Seine Enkelin, die gerade die Matura gemacht hat, die Schweizer sagen tatsächlich genauso, will nun Schauspielerin werden. Pia hat gelernt, einen halben Tag zu warten. Sie nennt es Offenheit mit Verspätung. Im nächsten Winter drehen sie wieder. Auf der Einkaufsliste, die schon jetzt am Kühlschrank hängt, steht in drei Handschriften jedes Ding dreimal, und ganz unten, für den Praktikanten: „Äpfel. Ohne Erde.“',
    questions: [
      ReadingChoice(
        question: 'Was brachte der Praktikant aus dem Supermarkt mit?',
        options: ['gar nichts', 'das falsche Produkt', 'zu viele Kartoffeln'],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Warum kam Beat nicht zum Essen?',
        options: [
          'Er hatte das Wort nicht so verstanden wie die anderen.',
          'Er war im Krankenhaus.',
          'Er mochte Resis Essen nicht.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Warum schwieg Resi einen halben Tag?',
        options: [
          'Sie hatte ihren Text vergessen.',
          'Sie verstand kein Hochdeutsch.',
          'Pias Kritik hatte sie verletzt.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was änderte Pia nach dem Abend im Dunkeln?',
        options: ['das Drehbuch', 'die Schauspieler', 'den Drehort'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Alle Kritiker hatten zu dem Film die gleiche Meinung.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Die drei wollen noch einmal zusammen drehen.',
        answer: true,
      ),
    ],
  ),
  c1Reading104,
  c1Reading105,
  c1Reading106,
  ReadingPassage(
    id: 'c1-reading-18',
    levelCode: 'C1',
    afterLessonId: 'c1-49-education-science-system',
    title: 'Der Abgeordnete aus dem Schrebergarten',
    titleTranslation: 'النائب القادم من حديقة صغيرة',
    text: 'Es gibt in Bremerhude eine Eckkneipe, die sich seit 1903 nicht verändert hat, und wer sie betritt, sagt „Moin“, egal ob es acht Uhr morgens oder Mitternacht ist. Dort, unter einer Lampe in Form eines Fisches, trifft sich jeden Donnerstag ein Stammtisch, der einmal beinahe Geschichte geschrieben hätte.\n\nFrüher gehörte Jupp Harmsen einfach dazu. Er war Schlosser, bodenständig und berühmt für seine Tomaten. Im Schrebergarten Nummer 41 verbrachte er mehr Zeit als zu Hause, und wenn er nicht goss, ging es um einen Plausch über den Zaun. „Lass uns mal schnacken“, sagte er, und dann dauerte es. Man mochte ihn, auch wenn er seine Eigenarten hatte. Die auffälligste Eigenart war, dass er Briefe schrieb: an den Bundeskanzler, später an die Bundeskanzlerin, einmal sogar an den Bundespräsidenten, immer mit Durchschlag. Es ging um Buslinien, Bänke und eine Ampel. „Eigenartig war das schon“, sagt die Wirtin Frauke, „aber er bekam immer Antwort.“\n\nAls der Kiez rund um die Gärten einem Einkaufszentrum weichen sollte, hörte Jupp mit den Briefen auf und fing an zu sammeln. In sechs Wochen hatte er 11 000 Unterschriften für einen Volksentscheid. Die Wahlbeteiligung lag bei 74 Prozent, höher als bei jeder anderen Abstimmung zuvor. Das Einkaufszentrum wurde nicht gebaut. Und Jupp hatte ein Problem: Nun wollten ihn alle.\n\nDen Wahlkampf führte er mit einer Schubkarre. Darin lag Gemüse, und wer eine Frage hatte, bekam eine Tomate dazu. So wurde er mit 58 Jahren Abgeordneter im Bundestag. Viele Wähler hatten vorher noch nie gewählt. „Der erste Wähler, den ich überzeugt habe, war mein Schwager“, erzählt er, „und der war der schwerste.“ In Berlin saß er dann in einer Fraktion von 120 Leuten und verstand am Anfang nur die Hälfte. Föderalismus, dachte er, das sei etwas für Prüfungen. Bis ein Gesetz über Kleingärten, sein erstes, durch den Bundesrat musste, weil in einem föderalen Staat, föderal bis in die Gartenhecke, die Länder mitreden. Es dauerte zwei Jahre. Gewaltenteilung heiße, lernte er, dass einem ständig jemand auf die Finger schaut. „Und das ist verdammt gut so.“\n\nAn dieser Stelle könnte die Geschichte enden, mit deftigem Essen und einer Rede. Sie nahm aber einen anderen Weg. Jupp hatte nie die Hochschulreife erworben, und das ärgerte ihn mehr, als er zugab. Bei einer Reise nach Wien, wo man den Nationalrat besuchte, stand er neben einer Studentin, die ihm in fünf Minuten erklärte, was er in zwei Jahren nicht begriffen hatte. Sie hieß Selin, war Stipendiatin und schrieb über kleine Parteien. „Warum studieren Sie das nicht einfach?“, fragte sie. Er lachte. In der Nacht lachte er nicht mehr.\n\nNach acht Jahren trat er nicht wieder an. Mit 66 schrieb er sich an der Universität ein, für Geschichte. Den Numerus clausus gab es für dieses Fach nicht, und für Menschen mit Beruf und Erfahrung hatte die Hochschule ein eigenes Auswahlverfahren. Er bestand es knapp. In der ersten Vorlesung hielten ihn alle für den Professor und wurden still. Die Dozentin, halb so alt wie er, kam herein, sah ihn an und sagte: „Falls Sie der Neue sind: Bei mir herrscht Anwesenheitspflicht.“ Da wusste er, dass er richtig war.\n\nSeine beste Kommilitonin war 19 und erklärte ihm den Kopierer. Er erklärte ihr dafür, wie man eine Sitzung überlebt. In der Mensa saß er bald nicht mehr allein, denn wer mit Jupp aß, erfuhr Dinge, die in keinem Buch stehen. Einmal hätte er sogar fast ein Auslandssemester gemacht, doch wer hätte dann die Tomaten gegossen? Es wurde ein Auslandsaufenthalt von drei Wochen, in Krakau, mit einem Stipendiaten aus Peru im selben Zimmer. „Der schnarchte“, sagt Jupp, „auf Spanisch.“\n\nGern sprach man an der Universität von Exzellenz und noch lieber von Drittmitteln. Jupp hörte zu, wie er früher in Berlin zugehört hatte, und hob dann die Hand. Ob man auch Geld bekomme, fragte er, wenn man etwas erforschen wolle, das niemandem etwas einbringt, zum Beispiel, worüber Leute am Zaun reden? Es gab ein langes Schweigen. Dann bekam er Drittmittel, 3000 Euro, und schrieb seine Abschlussarbeit über genau diese Frage. Der Titel: „Schwätzen als Staatsform“. Heute wird sie sogar in einer Habilitation zitiert, was er am Stammtisch dreimal erklären musste. Dort hält man „Habilitation“ für etwas, das der Arzt verschreibt.\n\nBodenständigkeit, hat einmal eine Zeitung über ihn geschrieben, sei sein größtes Talent. Er mag das Wort nicht besonders, heimatverbunden auch nicht. Es klinge, sagt er, als dürfe man sich nicht bewegen. Dabei sei er doch weit gekommen: vom Garten nach Berlin, von Berlin in den Hörsaal und von dort wieder in ein Wirtshaus, so urig, dass Touristen fragen, ob es echt sei. Auf dem Tisch steht deftig Gebratenes, draußen regnet es. Montags von zehn bis zwölf hält Jupp Harmsen übrigens Sprechzeit, nicht an der Uni, sondern am Zaun von Nummer 41. Man braucht keinen Termin. Man muss nur ein bisschen schwätzen können und bereit sein, mit einer Tomate nach Hause zu gehen.',
    questions: [
      ReadingChoice(
        question: 'Was erreichte Jupp mit den Unterschriften?',
        options: [
          'Das Einkaufszentrum wurde schneller gebaut.',
          'Die Buslinie wurde verlängert.',
          'Das Einkaufszentrum wurde verhindert.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was lernte er über die Gewaltenteilung?',
        options: [
          'Ein Einzelner sollte alles entscheiden.',
          'Sie gilt nur in Wien.',
          'Es ist gut, wenn Macht kontrolliert wird.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question:
            'Warum wurden die Studierenden in der ersten Vorlesung still?',
        options: [
          'Die Dozentin schimpfte laut.',
          'Sie hielten Jupp für den Lehrenden.',
          'Sie kannten ihn aus dem Fernsehen.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Worüber schrieb Jupp seine Abschlussarbeit?',
        options: [
          'über Tomaten',
          'über den Bundesrat',
          'über Gespräche am Gartenzaun',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Jupp verbrachte ein ganzes Semester im Ausland.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement:
            'Wer mit Jupp reden möchte, muss vorher einen Termin machen.',
        answer: false,
      ),
    ],
  ),
  c1Reading107,
  c1Reading108,
  c1Reading109,
  ReadingPassage(
    id: 'c1-reading-19',
    levelCode: 'C1',
    afterLessonId: 'c1-52-summarizing-multiple-sources',
    title: 'Die Insel ohne Kameras',
    titleTranslation: 'الجزيرة بلا كاميرات',
    text: 'Auf der Insel Halmö leben 312 Menschen, 40 Kühe und bis vor Kurzem keine einzige Überwachungskamera. Dass sich das beinahe geändert hätte, lag an einem Husten. Was folgte, ist inzwischen Stoff für Seminare, und die Protokollantin des Gemeinderats, Frau Iversen, hat dafür einen eigenen Ordner angelegt. Sie möchte übrigens „Protokollant“ genannt werden, das sei kürzer, und wer 40 Jahre lang alles protokollieren müsse, der spare an jeder Silbe.\n\nEs begann im Februar. Ein unbekannter Erreger ging um, und zwei Fischer lagen mit Fieber im Bett. Niemand sprach von einer Pandemie, aber jeder dachte daran. Die Ärztin, die einzige auf der Insel, war der Auffassung, man müsse zeitnah handeln. Wie ansteckend die Krankheit war, wusste man noch nicht, von Immunität konnte keine Rede sein. Sie schickte beide Familien in Quarantäne. Bezugnehmend auf ein altes Seuchengesetz schlug der Bürgermeister vor, den Hafen zu überwachen, mit Kameras, nur vorübergehend, versteht sich. Der Verkäufer war zufällig gerade auf der Insel.\n\nNun gibt es auf Halmö eine Regel: Wichtiges wird im Gemeindehaus besprochen, und zwar so lange, bis keiner mehr friert. An jenem Abend kamen 200 Leute, was wegen der Ansteckung, wie die Ärztin bemerkte, nicht unbedingt klug war. Man öffnete alle Fenster. Der Bürgermeister sprach zuerst. Die Zukunftsfähigkeit der Insel stehe auf dem Spiel. Man müsse sich digitalisieren, eine Kamera sei doch heute nichts Besonderes. Digitalisierung sei nun einmal der Weg, und wer nichts zu verbergen habe, brauche auch nichts zu fürchten.\n\n„Das ist naheliegend“, sagte da eine Stimme aus der letzten Reihe, „und trotzdem falsch.“ Es war Ragna Holt, eine Freiberuflerin, die Bücher über Vögel illustriert. Sie sei auf die Insel gezogen, weil hier niemand zusehe. Das wolle sie dem Bürgermeister entgegenhalten: Überwachung schütze vor Dieben, aber nicht vor Bakterien. „Ein Erreger schaut nicht in die Kamera.“ Man lachte, doch der Bürgermeister gab nicht auf. In den Städten habe man wegen des Terrorismus auch überall Kameras. „Und wie viele Terroristen“, fragte Ragna freundlich, „hatten wir dieses Jahr?“ Frau Iversen notierte: Terrorist, Anzahl: null.\n\nSo einfach war es allerdings nicht. Ein junger Vater stand auf, blass, denn sein Kind war krank. Ihm seien die Bürgerrechte heute Abend ziemlich egal, sagte er, er wolle wissen, wer das Fieber auf die Insel gebracht habe. Es wurde still. Man spürte plötzlich das ganze Spannungsfeld: Freiheit auf der einen Seite, Angst auf der anderen, und dazwischen Menschen, die sich am nächsten Morgen beim Bäcker wiedersehen. Eine Gesellschaft dürfe freiheitlich sein, meinte die Lehrerin, aber nicht gleichgültig. Eine Abwägung sei kein Kampf. Zu fragen sei nach der Verhältnismäßigkeit: Was hilft wirklich, und was beruhigt nur? Drei Kameras für zwei Kranke, das sei unverhältnismäßig. Ein Telefon, das rund um die Uhr besetzt ist, sei verhältnismäßig und billiger.\n\nErstaunlich war, wer dann sprach. Der alte Reeder Olsen, der seit Jahren die Übereinstimmung mit keinem Menschen gesucht hatte, erzählte von der letzten Epidemie, 1957. Damals habe man eine Leine quer durch das Dorf gespannt und Körbe daran gehängt. Wer krank war, legte einen Zettel hinein, und die Gesunden brachten Suppe. „Kein Mensch hat uns überwacht“, sagte er. „Wir haben aufeinander aufgepasst. Zwischen beidem liegt eine Diskrepanz, da passt der ganze Atlantik hinein.“ An dieser Stelle hat Frau Iversen im Protokoll eine Zeile frei gelassen. Es habe, sagt sie, niemand etwas gesagt, und das müsse man auch festhalten.\n\nDie Kameras wurden abgelehnt, mit 160 zu 31 Stimmen. Stattdessen spannte man wieder die Leine. Nach drei Wochen war das Fieber verschwunden, und die meisten waren immun, jedenfalls gegen diesen Husten. Untersucht wurde er später auch: eine harmlose Sache, die ein Gast aus der Stadt mitgebracht hatte. Der Verkäufer.\n\nSeither hat sich mehr verändert als nur der Hafen. In der Zeit der Quarantäne hatten viele gemerkt, dass sie vorher krank gewesen waren, ohne es so zu nennen. Müdigkeit, sagt die Ärztin, sei die eigentliche Volkskrankheit, gegen die im ganzen Gesundheitswesen kein Kraut gewachsen sei. Eine Impfpflicht gegen Arbeitsverdichtung wäre ihr am liebsten. Die Fischfabrik führte die Vier-Tage-Woche ein, zuerst auf Probe, dann einfach weiter. Dass die Zahlen am Ende übereinstimmen würden, hatte keiner geglaubt; es wird aber genauso viel Fisch verpackt wie zuvor. Zwei Leute wagten den Schritt in die Selbstständigkeit. Ein Freiberufler, warnte Ragna, die selbst seit zwanzig Jahren freiberuflich zeichnet, müsse vor allem eines lernen: rechtzeitig aufzuhören. Selbstausbeutung merke man nicht, sie trage bequeme Kleidung.\n\nManchmal kommen heute Leute vom Festland, um zu lernen, wie Halmö den Strukturwandel schafft. Sie suchen ein Konzept und finden eine Leine. Der Bürgermeister, der inzwischen selbst darüber lacht, zeigt sie gern. Zukunftsfähig sei nicht, wer die meiste Technik habe, erklärt er, sondern, und hier zögert er kurz, wer den Nachbarn vermisst, wenn er einen Tag nicht zu sehen war. Dass die Insel dies begriffen hat, verdankt sie nicht zuletzt einem Mann mit einem Koffer voller Kameras. Man hat ihm im Sommer eine Postkarte geschickt. Darauf stand: „Gute Besserung. Wir haben Sie im Auge.“',
    questions: [
      ReadingChoice(
        question: 'Warum wollte der Bürgermeister Kameras?',
        options: [
          'Er wollte nach dem Ausbruch der Krankheit den Hafen kontrollieren.',
          'Man hatte im Hafen Diebe gesehen.',
          'Die Touristen hatten es verlangt.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was schlug die Lehrerin vor?',
        options: [
          'ein Verbot von Besuchen',
          'ein Telefon, das immer erreichbar ist',
          'mehr Kameras',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Wie halfen sich die Menschen 1957?',
        options: [
          'Sie schickten die Kranken aufs Festland.',
          'Sie brachten den Kranken Essen.',
          'Sie beobachteten alle Häuser.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Wer hatte die Krankheit mitgebracht?',
        options: ['ein Fischer', 'der Verkäufer der Kameras', 'die Ärztin'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement:
            'Bei der Versammlung stimmte die Mehrheit gegen die Kameras.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Mit der Vier-Tage-Woche wird in der Fabrik weniger Fisch verpackt.',
        answer: false,
      ),
    ],
  ),
  c1Reading110,
  c1Reading111,
  c1Reading112,
  ReadingPassage(
    id: 'c1-reading-20',
    levelCode: 'C1',
    afterLessonId: 'c1-55-mediation-translation',
    title: 'Was Nachtigallen auf Deutsch sagen',
    titleTranslation: 'ما تقوله البلابل بالألمانية',
    text: 'An dem Abend, an dem alles schiefging, saß Lina Haddad in einer Kabine aus Glas und hatte Kopfhörer auf. Sie war Simultandolmetscherin, eine der jüngsten im Haus, und es war ihre erste Talkshow. Der übliche Moderator war krank. Live, zwei Millionen Zuschauer, drei Gäste, und moderieren sollte eine Moderatorin, die für ihre Schlagfertigkeit berühmt war. Ein älterer Simultandolmetscher, Herr Brückner, saß neben ihr und aß eine Birne. „Atmen“, sagte er. „Der Rest ist Verspätung mit Stil.“\n\nDer wichtigste Gast hieß Samir Nassar, 80 Jahre alt, ein Dichter aus einem Dorf in den Bergen, der nur Arabisch sprach und noch nie in einem Fernsehstudio gewesen war. Eigentlich sollte über Heimat diskutiert werden. Schon nach zwei Minuten redeten alle durcheinander. Man soll nicht jemandem ins Wort fallen, das lernt jedes Kind, doch der Professor in der Mitte hatte es vergessen, und wenn man ihn etwas fragte, antwortete er ausweichend. „Darf ich kurz einhaken?“, rief er, und dann hakte er zehn Minuten lang ein. Jede Abschweifung führte zu einer neuen. Lina übersetzte in das eine Ohr des Dichters, was sie im anderen hörte, simultan, atemlos, und merkte, wie er immer stiller wurde.\n\n„Herr Nassar“, sagte die Moderatorin endlich, „ich möchte zurückkommen auf Ihr Dorf. Was bedeutet Ihnen dieser Ort?“ Es war eine Frage, der man leicht ausweichen kann. Samir Nassar wich nicht aus. Er schloss die Augen und begann zu sprechen, langsam, als ginge er durch ein Haus und machte in jedem Zimmer Licht. Er sprach davon, wie die Hänge im Mai duften, vom Duft nach Thymian und vom Gestank der Ziegen, der ihm heute lieber sei als jedes Parfüm. Von der Tür, die immer knarren musste, damit die Großmutter wusste, wer kam. Vom Feuer, das knistern konnte wie Papier, und vom Rascheln der Maulbeerblätter in der Nacht.\n\nLina dolmetschte. Sie fand das Äquivalent für jedes Ding: rau die Mauer, samtig die Pfirsiche, modrig der Brunnen, stickig der Raum, in dem elf Kinder schliefen, grell der Mittag, schummrig die Kapelle. Sie hatte vergessen, dass es sie gab. Und dann benutzte er ein Wort, das sie nur ein einziges Mal gehört hatte, von ihrem Vater, am Flughafen. Es meint die Trauer um einen Ort, der noch da ist, an dem aber niemand mehr auf einen wartet. Ein Wort, vier Buchstaben. Unübersetzbar.\n\nEine Sekunde verging, dann zwei. In einer Livesendung ist das eine Ewigkeit. Herr Brückner hörte auf zu kauen. In jedem Lehrbuch steht, was man in einem solchen Fall tut: Man überträgt sinnentsprechend, man umschreibt, man rettet sich. Der Zieltext muss nicht aussehen wie der Ausgangstext, er muss nur dasselbe tun. Das alles wusste Lina. Sie war zweisprachig aufgewachsen und hatte ihre Zweisprachigkeit immer für eine Brücke gehalten. Jetzt stand sie mitten darauf und sah nach unten.\n\n„Entschuldigung“, sagte sie ins Mikrofon, und zwei Millionen Menschen hörten eine Stimme, die sie eigentlich gar nicht wahrnehmen sollten. „Dafür habe ich kein deutsches Wort. Ich glaube, es gibt keines. Es ist, wenn man nach Hause kommt und der Schlüssel passt noch, aber die Schuhe im Flur sind fremd.“\n\nIm Studio wurde es still. Sogar der Professor schwieg. Die Moderatorin, die sonst auf alles eine schlagfertige Antwort hatte, sah auf ihre Karten und legte sie dann weg. „Schlagfertig“, sagte sie später, „ist man ja meistens aus Angst.“ Es war der Moment, in dem die Moderation aufhörte und das Gespräch begann. Ein Gast, bis dahin sehr laut, erzählte von seinem Elternhaus in Schlesien. Es gab keine einzige Wortmeldung mehr, bei der jemand abschweifen wollte. Samir Nassar hatte die Kopfhörer abgenommen. Er sah zu der Glasscheibe hinüber und legte die Hand auf die Brust.\n\nLina rechnete damit, entlassen zu werden. Wer dolmetscht, soll unsichtbar sein. Am nächsten Tag lagen in der Redaktion vierhundert Nachrichten. Leute schickten Wörter: aus dem Polnischen, dem Kurdischen, aus dem Dialekt ihrer Großmütter. Ein Muttersprachler nach dem anderen beteuerte, bei ihm zu Hause gebe es genau dafür einen Ausdruck, aber er sei leider nicht zu übertragen. „Da haben Sie Ihre Verständigung“, brummte Herr Brückner. „Alle sind sich einig, dass es nicht geht.“\n\nMan hört oft, eine gute Übertragung sei wie eine Glasscheibe: Man sehe hindurch. Lina glaubt das nicht mehr. Unsere Sinneswahrnehmung, sagt sie, sei schon die erste Übersetzung, und keine Wahrnehmung gleiche der anderen. Sprachmittlung heiße, zwischen zwei Menschen zu stehen und beiden zu gestehen, was unterwegs verloren geht. Dazu brauche man Grammatik, Geduld und Sprachgefühl, vor allem aber den Mut zur Lücke. Seit jenem Abend führt sie ein Heft mit dem Titel „Kein Wort dafür“. Es hat inzwischen 212 Einträge, und bei jedem steht, wer ihn geschickt hat und wonach es in dieser Erinnerung riecht.\n\nIm Frühling fuhr sie in das Dorf. Samir Nassar holte sie an der Straße ab, in einem Anzug, der ihm zu groß war. Das Haus stand noch, die Tür knarrte, die Ziegen stanken. Am Abend saßen sie unter dem Maulbeerbaum, und eine Nachtigall fing an zu singen. „Übersetzen Sie das“, sagte der alte Mann und lächelte. Lina hörte lange zu. Sie dachte an Ausgangstexte und Zieltexte, an die Kabine aus Glas und an ihren Vater, dem sie von hier aus eine Karte schreiben wollte. Dann antwortete sie, zuerst auf Arabisch und danach, leiser, für sich selbst, auf Deutsch: „Sie sagt, dass sie noch da ist.“ Er nickte. Es war, soweit sich das beurteilen lässt, vollkommen richtig übersetzt.',
    questions: [
      ReadingChoice(
        question: 'Warum schwieg Lina mitten in der Sendung?',
        options: [
          'Es gab für ein Wort keine deutsche Entsprechung.',
          'Ihre Kopfhörer waren kaputt.',
          'Sie verstand den Professor nicht.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Wie löste Lina das Problem?',
        options: [
          'Sie ließ den Satz einfach weg.',
          'Sie gab es zu und beschrieb das Gefühl mit einem Bild.',
          'Sie bat Herrn Brückner, weiterzumachen.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was geschah danach im Studio?',
        options: [
          'Die Gäste sprachen ruhiger und persönlicher.',
          'Die Sendung wurde abgebrochen.',
          'Der Dichter verließ den Raum.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was schickten die Zuschauer?',
        options: [
          'Beschwerden über den Dichter',
          'Geld für das Dorf',
          'Wörter aus ihren eigenen Sprachen',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Lina verlor nach der Sendung ihre Arbeit.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Lina besuchte den Dichter in seinem Dorf.',
        answer: true,
      ),
    ],
  ),
];
