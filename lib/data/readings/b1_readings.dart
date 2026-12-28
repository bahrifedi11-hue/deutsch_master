import '../../models/reading.dart';
import 'b1_short_readings.dart';

/// نصوص القراءة لمستوى B1 بترتيب الدروس: 20 نص طويل من الأقصر للأطول، وبيناتهم
/// الـ64 القصار متاع كل نهار (`b1_short_readings.dart`).
/// محتوى أصلي، والأسماء والأماكن خيالية.
const b1Readings = <ReadingPassage>[
  b1Reading21,
  b1Reading22,
  b1Reading23,
  ReadingPassage(
    id: 'b1-reading-01',
    levelCode: 'B1',
    afterLessonId: 'b1-02-past-irregular',
    title: 'Opas Märchen',
    titleTranslation: 'حكايات جدّي',
    text: 'Meine schönste Kindheitserinnerung ist der Sommer bei meinen Großeltern. Mein Elternhaus lag in der Stadt, aber in den Ferien fuhren wir aufs Land. Meine Eltern wollten uns immer behüten, Opa wollte uns lieber verwöhnen: Es gab Eis vor dem Essen, und auf die alte Schaukel durften wir auch bei Regen. Wir waren oft ungezogen. Wir wollten nicht gehorchen, wir wollten toben. Einmal nahm ich mit zwei Spielkameraden heimlich Omas Hut und setzte ihn dem Hund auf. Oma wollte uns für diesen Streich bestrafen, aber dann musste sie lachen. „Soll ich euch dafür vielleicht noch loben?“, fragte sie. Ihr Lachen war für uns das schönste Lob.\n\nAm Abend saßen wir neben der alten Puppenstube, und Opa erzählte ein Märchen: Ein König und eine Königin hatten eine Tochter. Die Prinzessin war klug und mutig. Eine Hexe war böse auf die Familie. Ihr Fluch traf den Prinzen aus dem Nachbarland: Er musste sich verwandeln, und zwar in einen Drachen! „Wer bricht den Fluch?“, rief der König. Es kam ein alter Zauberer, aber er konnte nicht mehr zaubern. Ein Riese und sieben Zwerge bekamen Angst und wollten fliehen. Nur die Prinzessin blieb. „Ich werde den Prinzen befreien“, sagte sie. Eine kleine Fee half ihr. Die Prinzessin gab dem Drachen ein Stück Kuchen, und da war er wieder ein Mensch. Als Belohnung wollte der König ihr ein Schloss schenken. „Nein danke“, sagte sie, „ich möchte lieber reisen.“ In Opas Märchen war der Held immer eine Frau.\n\nIn der Pubertät fand ich das alles langweilig. Heute ist Opas Haus verkauft. An der Tür steht: „Gasthaus zur Post, ehemalig“. Aber ich denke oft an diese Abende. Solche Geschichten können ein Kind prägen.',
    questions: [
      ReadingChoice(
        question: 'Was passierte mit Omas Hut?',
        options: [
          'Opa verkaufte ihn.',
          'Er ging im Regen verloren.',
          'Die Kinder setzten ihn dem Hund auf.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wer hilft dem Prinzen im Märchen?',
        options: ['die Prinzessin', 'der Zauberer', 'der Riese'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Die Eltern und Opa waren gleich streng.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Die Prinzessin möchte kein Schloss haben.',
        answer: true,
      ),
    ],
  ),
  b1Reading24,
  b1Reading25,
  ReadingPassage(
    id: 'b1-reading-02',
    levelCode: 'B1',
    afterLessonId: 'b1-04-past-perfect',
    title: 'Der Erfinder mit den zwei linken Händen',
    titleTranslation: 'المخترع الأخرق',
    text: 'Wer die Biografie von Theodor Linz liest, muss oft lachen. Linz lebte im letzten Jahrhundert und war ein bekannter Forscher. Er war genial, aber im Alltag passierte ihm ein Missgeschick nach dem anderen. Jeden Morgen konnte er seinen Kaffee verschütten, eine Tasse zerbrechen und über die eigene Katze stolpern, und das alles vor acht Uhr.\n\nSchon als Kind zeigte er Talent. Mit zwölf Jahren wollte er eine Maschine erfinden, die Schuhe putzt. Das klappte nicht, aber er gab nicht auf. Der Durchbruch kam an einem Wintertag. Linz fuhr mit dem Auto zur Universität. Auf der Straße lag Eis, und vor ihm ging eine Frau über die Straße. Er wollte bremsen, aber es war zu spät, um rechtzeitig zu stehen. Er fuhr gegen einen Baum. Die Frau war vor Schreck ausgerutscht, aber nach dem Sturz stand sie sofort wieder auf. Nach dem Zusammenstoß hatte das Auto eine große Beule und einen langen Kratzer. Man musste es abschleppen. Der Sachschaden war hoch, aber niemand war verletzt.\n\nEin Augenzeuge rief die Polizei. „Ich bin schuld“, sagte Linz. Die Frau war auch Zeugin. Sie sah das anders: „Die Schuld hat das Eis. Die Ursache war der glatte Boden. Da kann jeder ausrutschen, und da können auch gute Fahrer zusammenstoßen.“ Diese Frau war Marlene Kraus, und sie war selbst Forscherin! Die beiden tranken einen Kaffee zusammen und hatten eine Idee: ein Pulver, das Straßen im Winter sicher macht.\n\nZwei Jahre später konnten sie ihre Arbeit veröffentlichen. Die Entdeckung machte sie berühmt. Für diese Leistung bekamen sie eine Auszeichnung. Viele Menschen sagen, dass es die wichtigste Erfindung in dieser Epoche war. Linz und Kraus heirateten und arbeiteten noch vier Jahrzehnte zusammen. Nach dem Tod von Linz sagte seine Frau: „Er war ein großer Erfinder. Und er konnte jeden Tag etwas Neues entdecken, meistens auf dem Boden.“',
    questions: [
      ReadingChoice(
        question: 'Wo lernte Linz seine Frau kennen?',
        options: ['auf der Straße', 'an der Universität', 'in einem Café'],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was haben die beiden erfunden?',
        options: [
          'ein neues Auto',
          'eine Maschine für Schuhe',
          'etwas gegen glatte Straßen',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Bei dem Unfall wurde die Frau schwer verletzt.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Marlene Kraus gab dem Eis die Schuld.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Linz machte im Alltag oft etwas kaputt.',
        answer: true,
      ),
    ],
  ),
  b1Reading26,
  b1Reading27,
  b1Reading28,
  ReadingPassage(
    id: 'b1-reading-03',
    levelCode: 'B1',
    afterLessonId: 'b1-06-genitive',
    title: 'Wessen Uhr ist das?',
    titleTranslation: 'ساعة مَن هذه؟',
    text: 'Als Samira vor drei Jahren nach Freiburg zog, war für sie alles ungewohnt. Nach der Einreise wohnte sie zunächst bei einer Freundin. Anfangs fand sie vieles befremdlich: die Stille am Sonntag, das kalte Abendessen, die vielen Regeln. „Man kann sich nicht in einer Woche an alles gewöhnen“, sagte ihre Freundin. „Du musst dich nicht sofort anpassen.“ Wer sich zurechtfinden will, braucht Geduld, und die hatte Samira nicht. Im Supermarkt, im Bus, im Amt: Überall machte sie am Anfang Fehler. Die Umstellung war schwer, und oft hatte sie Sehnsucht nach ihrer Familie. Um sich einleben zu können, suchte sie Kontakt zu den Nachbarn. Allmählich wurde ihr die Stadt vertraut. „Sich anpassen heißt nicht, alles zu vergessen“, sagt sie heute. „Und sich gewöhnen dauert eben.“ Die Anpassung ist ihr gelungen: Mittlerweile kennt sie in ihrer Straße jeden.\n\nIhr bester Freund im Haus war Herr Vogt, ein Witwer von 84 Jahren. Seitdem seine Frau gestorben war, lebte er allein. Jeden Freitag tranken sie Tee. Einmal zeigte er ihr ein altes Familienfoto. „Das ist mein Urgroßvater, und das ist meine Urgroßmutter. Sie war schon mit dreißig Witwe.“ An der Wand hing ein Stammbaum mit allen Vorfahren. „Meine Abstammung kenne ich genau“, sagte er, „aber es gibt keine Nachkommen. Wer soll das alles einmal erben?“\n\nBevor Herr Vogt im letzten Winter starb, hatte er ein Testament geschrieben. Nachdem man es geöffnet hatte, rief man Samira an. Sein Besitz war nicht groß: ein paar Bücher, Möbel, eine goldene Uhr. Das Haus gehörte einem anderen Besitzer. Die Bücher bekam die Bibliothek. Aber für die Uhr, ein Erbstück aus dem Jahr 1890, stand im Testament ein anderer Name: Samira.\n\n„Ich war nicht mit ihm verwandt“, erzählt sie. „Ich wollte nie etwas von ihm besitzen. Aber dieses Erbe ist für mich etwas Besonderes.“ Wenn jemand fragt, wessen Uhr das ist, antwortet sie: „Die Uhr meines Freundes.“',
    questions: [
      ReadingChoice(
        question: 'Warum suchte Samira Kontakt zu den Nachbarn?',
        options: [
          'Sie suchte eine Arbeit.',
          'Sie wollte die Uhr kaufen.',
          'Sie wollte sich in der Stadt zu Hause fühlen.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wer bekam die Bücher von Herrn Vogt?',
        options: ['Samira', 'die Bibliothek', 'der Besitzer des Hauses'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Herr Vogt hatte keine Kinder.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Samira ist mit Herrn Vogt verwandt.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Für Samira war am Anfang alles leicht.',
        answer: false,
      ),
    ],
  ),
  b1Reading29,
  b1Reading30,
  ReadingPassage(
    id: 'b1-reading-04',
    levelCode: 'B1',
    afterLessonId: 'b1-08-n-declension',
    title: 'Vierzehn Stunden im Zug',
    titleTranslation: 'أربع عشرة ساعة في القطار',
    text: 'Eigentlich dauert die Fahrt von Hamburg nach München sechs Stunden. An diesem Freitag im Januar dauerte sie vierzehn. Trotz des schlechten Wetters war der Zug pünktlich losgefahren. Aber kurz nach Hannover hielt er plötzlich. „Wegen einer Signalstörung kommt es zu einer Verzögerung“, sagte der Lokführer. „Die Weiterfahrt ist voraussichtlich in zehn Minuten möglich.“ Aus den zehn Minuten wurden zwei Stunden. Draußen begann ein Unwetter. Der Schneefall wurde immer stärker, und auf den Straßen gab es Glatteis. Deshalb konnte auch kein Ersatzbus kommen. Innerhalb einer Stunde war die ganze Strecke weiß. Aufgrund der Sperrung zweier Brücken und wegen des Ausfalls der Heizung mussten alle in zwei Wagen zusammenrücken. „Ausfall, Verzögerung, Sperrung, das kenne ich seit zwanzig Jahren“, sagte eine Frau und holte ein Kartenspiel aus der Tasche.\n\nWährend dieser Nacht lernten sich Menschen kennen, die außerhalb des Zuges nie miteinander sprechen. Neben mir saß eine Diplomatin, die früher mit einem Präsidenten durch Afrika gereist war. „Ein Löwe schlief vor unserem Hotel“, erzählte sie. „Der Präsident hatte große Angst, der Löwe nicht.“ Ihr gegenüber saß ein Bauer aus Bayern, der zwei Hühner dabeihatte. Ein Psychologe und seine Kollegin, auch Psychologin, erklärten uns, wie man ruhig bleibt. Ein junger Soldat teilte sein Brot mit allen. Ein Architekt und eine Architektin zeichneten für die Kinder Häuser, und ein alter Komponist sang leise ein Lied. Auch ein Kandidat und eine Kandidatin für dasselbe Amt waren da. Zu Hause stritten sie jeden Tag. Im Zug spielten sie zusammen Karten.\n\n„Als Experte für Wetter sage ich Ihnen: Morgen scheint die Sonne“, rief ein Herr. „Und als Expertin für Züge sage ich Ihnen: Das hilft uns nicht“, antwortete die Frau mit den Karten. Alle lachten. Um drei Uhr nachts hatte ich den Gedanken, dass ich gar nicht mehr aussteigen wollte. Mein Glaube an die Menschen war nie so stark wie in dieser Nacht. Statt einer Entschuldigung gab es am Morgen in München für jeden einen Kaffee. Später wurde die Kandidatin übrigens Präsidentin ihres Landes. Und der Diplomat neben ihr auf dem Foto in der Zeitung? Das war der Mann, der im Zug neben dem Bauern geschlafen hatte.',
    questions: [
      ReadingChoice(
        question: 'Warum hielt der Zug zuerst?',
        options: [
          'wegen eines Baumes',
          'wegen eines Unfalls',
          'wegen einer Signalstörung',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was machten der Kandidat und die Kandidatin im Zug?',
        options: [
          'Sie stritten die ganze Nacht.',
          'Sie spielten zusammen.',
          'Sie sprachen nicht miteinander.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was bekamen die Leute in München?',
        options: ['eine Entschuldigung', 'ihr Geld', 'einen Kaffee'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Im Zug funktionierte die Heizung nicht mehr.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Die Person fand die Nacht nur schrecklich.',
        answer: false,
      ),
    ],
  ),
  b1Reading31,
  b1Reading32,
  ReadingPassage(
    id: 'b1-reading-05',
    levelCode: 'B1',
    afterLessonId: 'b1-10-genitive-or-von',
    title: 'Ein Stadtrundgang mit drei Schwestern',
    titleTranslation: 'جولة في المدينة مع ثلاث أخوات',
    text: 'In Falkenau gibt es einen Stadtrundgang, den man nicht vergisst. Ihn machen nämlich drei Schwestern zusammen: Greta, Henriette und Ida. Jede hat einen anderen Charakter. Greta ist ehrgeizig und weiß alles. Henriette ist gesellig, humorvoll und sehr chaotisch. Ida ist zurückhaltend und spricht leise, aber sie ist aufmerksam und sieht jedes Detail.\n\nWir beginnen am Brunnen vor dem Rathaus. „Dieser Brunnen ist das Wahrzeichen der Stadt“, sagt Greta. „Nein, das ist der Dom mit seiner grünen Kuppel“, ruft Henriette. Die beiden sind sehr stur. Ida zeigt leise auf eine Gedenktafel, die sonst niemand gesehen hat. Dort steht, dass man im Krieg fast jedes Gebäude der Altstadt zerstören wollte. Danach sank die Einwohnerzahl auf die Hälfte. Der Wiederaufbau dauerte dreißig Jahre.\n\nDann gehen wir an der alten Mauer entlang zum Turm. Er ist historisch besonders wichtig, denn im Mittelalter lebte hier Ritter Konrad. „Er war tapfer“, erklärt Greta. „Er war feige!“, lacht Henriette. „Als der Feind kam, versteckte er sich im Keller der Burg.“ Von der Burg selbst ist heute nur noch eine Ruine übrig, aber man will sie restaurieren. Neben der Ruine steht ein Denkmal. Der Ritter hält einen Spiegel in der Hand, denn er war auch sehr eitel. Ein Wesenszug, den man in der ganzen Stadt kennt!\n\nAm Ende sitzen wir im Café, und ich frage die Schwestern, wie sie es schaffen, jeden Tag zusammen zu arbeiten. „Henriette ist morgens launisch“, sagt Greta. „Und Greta ist nachtragend“, antwortet Henriette. „Sie spricht noch heute von einer Puppe, die ich 1975 verloren habe.“ Ida lächelt. „Ich bin empfindlich, wenn sie streiten“, sagt sie. „Aber ich bleibe gelassen. Sie sind beide warmherzig, sie zeigen es nur nicht.“ Was Ida nicht sagt: Sie hat ein Buch über Falkenau geschrieben, und ihre Schwestern haben alles aus diesem Buch gelernt. Warum sie das nicht erzählt hat? „Ida ist einfach bescheiden“, sagt Greta, und zum ersten Mal sind sich alle drei einig. Am Anfang war ich misstrauisch: ein Rundgang für zwanzig Euro? Jetzt möchte ich gleich noch einmal mitgehen. Wer nach Falkenau kommt, sollte sich unbedingt einen Nachmittag Zeit nehmen. Kinder bezahlen übrigens nichts, und Hunde dürfen auch mitkommen.',
    questions: [
      ReadingChoice(
        question: 'Wie ist Ida?',
        options: [
          'ruhig und aufmerksam',
          'laut und lustig',
          'launisch und eitel',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was ist heute von der Burg übrig?',
        options: ['ein Museum', 'nur der Keller', 'eine Ruine'],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wer hat das Buch über die Stadt geschrieben?',
        options: ['Greta', 'Ida', 'Ritter Konrad'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Greta und Henriette sind immer einer Meinung.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Die Person möchte den Rundgang noch einmal machen.',
        answer: true,
      ),
    ],
  ),
  b1Reading33,
  b1Reading34,
  b1Reading35,
  ReadingPassage(
    id: 'b1-reading-06',
    levelCode: 'B1',
    afterLessonId: 'b1-12-passive-past',
    title: 'Der Dieb, der nur Schokolade wollte',
    titleTranslation: 'اللصّ الذي أراد الشوكولاتة فقط',
    text: 'Die Firma Nussbaum in Adlerfeld ist klein, aber bekannt: Seit 1952 wird hier Schokolade hergestellt. „Wir wollen keine Massenproduktion“, sagt die Chefin Rosa Nussbaum. „Wir produzieren nur so viel, wie wir gut herstellen können.“ Bei der Herstellung hilft zwar ein Roboter am Fließband, aber die meiste Arbeit wird mit der Hand gemacht. Der wichtigste Rohstoff ist Kakao. Er wird mit dem Schiff nach Hamburg gebracht. Von dort muss man ihn mit dem Lkw nach Adlerfeld transportieren und dann in der Fabrik verarbeiten. Nach der Fertigung kommen Frauen aus dem Dorf, die jede Tafel einzeln verpacken. Sogar die kleinen Dosen aus Metall lackieren sie selbst. Das fertige Produkt wird ins Lager gebracht. Viele Hersteller exportieren ihre Waren in die ganze Welt, Nussbaum aber verkauft nur in der Region. Jede Ware hat eine Nummer, und so weiß man genau, was im Lager liegt.\n\nIm März bemerkte Frau Nussbaum, dass etwas fehlte. Jede Woche verschwanden genau zwölf Tafeln. Die Tür war nicht kaputt, kein Einbrecher hatte ein Fenster geöffnet. Wer wollte hier einbrechen, ohne Geld zu nehmen? War es überhaupt ein Einbruch? Frau Nussbaum ging zur Polizei, und die begann zu ermitteln. Die Ermittlung dauerte drei Wochen. Die Produktion lief in dieser Zeit normal weiter. Dann kam die Meldung, die alle überraschte: Der Täter war gefunden! Es war Herr Lampe, 79, der früher selbst in der Fabrik gearbeitet hatte. Er besaß noch einen alten Schlüssel.\n\nDie Zeitungen begannen zu berichten, und im Fernsehen wurde sogar eine Reportage gezeigt. „Das war kein Überfall“, erklärte Herr Lampe. „Es gab kein Opfer. Ich habe jede Woche das Geld in die Kaffeekasse gelegt.“ Das stimmte: In der Kasse lagen 180 Euro zu viel! Ein Diebstahl war es trotzdem, meinte die Polizei. Aber sie wollte den alten Mann nicht verhaften. „Wen sollen wir hier festnehmen?“, fragte ein Polizist. Die Sache kam vor Gericht. Der Richter wollte ihn nicht verurteilen. „Für zwölf Tafeln gibt es kein Gefängnis und keine Haftstrafe“, sagte er und lächelte. Herr Lampe musste nur den Schlüssel zurückgeben. Seitdem kommt er jeden Freitag zum Tor der Fabrik. Dort wartet Frau Nussbaum mit einem Paket auf ihn. Darin sind zwölf Tafeln, und bezahlen muss er nichts.',
    questions: [
      ReadingChoice(
        question: 'Was ist bei der Firma Nussbaum besonders?',
        options: [
          'Sie verkauft in die ganze Welt.',
          'Dort arbeiten nur Roboter.',
          'Das meiste wird mit der Hand gemacht.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Wie kam der Täter in das Lager?',
        options: [
          'mit einem alten Schlüssel',
          'durch ein Fenster',
          'mit einem Lkw',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was machte Herr Lampe mit dem Geld?',
        options: [
          'Er behielt es.',
          'Er legte es in die Kaffeekasse.',
          'Er gab es der Polizei.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Herr Lampe musste ins Gefängnis.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Heute bekommt Herr Lampe die Schokolade geschenkt.',
        answer: true,
      ),
    ],
  ),
  b1Reading36,
  b1Reading37,
  b1Reading38,
  ReadingPassage(
    id: 'b1-reading-07',
    levelCode: 'B1',
    afterLessonId: 'b1-14-state-passive',
    title: 'Das Haus, das wir selbst renovieren',
    titleTranslation: 'البيت الذي نجدّده بأنفسنا',
    text: 'Als wir das alte Haus am Kanal gekauft hatten, waren wir glücklich. Als wir die Vorschriften gelesen hatten, waren wir es nicht mehr. Unser Haus ist 200 Jahre alt, und für alte Häuser gibt es ein eigenes Gesetz. „Für jede Änderung brauchen Sie eine Genehmigung“, erklärte uns ein Mann im Rathaus freundlich. „Die Farbe der Fenster ist vorgeschrieben. Eine neue Tür ist zulässig, aber sie muss aus Holz sein. Plastik ist unzulässig.“ – „Und wenn wir das nicht beachten?“, fragte mein Mann. „Dann ist das ein Verstoß, und Sie müssen ein Bußgeld bezahlen. Wir kontrollieren das! Die erste Kontrolle ist im Mai.“ Wir lernten schnell, dass man mit einem alten Haus nicht nur ein Recht auf schöne Wände hat, sondern auch eine Verpflichtung. Gesetzlich darf hier fast nichts ohne Erlaubnis verändert werden. Aber wir wollten alles einhalten und jede Regel befolgen. Jede Vorschrift hängt jetzt in unserer Küche, gleich neben dem Rauchverbot für meinen Bruder.\n\nWir wollten alles selbst renovieren. Mein Mann ist Heimwerker, er liebt den Baumarkt mehr als das Kino. Ich konnte am Anfang nicht einmal eine Zange von einem Schraubenzieher unterscheiden. Zuerst mussten die Wände repariert werden. Man muss die Löcher spachteln und den alten Putz ausbessern, bevor man tapezieren darf. Unter der alten Tapete fanden wir eine noch ältere, mit blauen Vögeln. Die durfte bleiben. Dann kam das Bad. Jede Fliese musste einzeln auf die Wand geklebt werden. Der Kleber war nach einer Stunde überall: auf dem Boden, auf der Säge, in meinen Haaren. Mein Bruder half uns, ein Regal zu montieren. „Ich muss nur ein kleines Loch bohren“, sagte er. Der Dübel war zu groß, das Loch wurde größer, und am Ende konnten wir durch die Wand unsere Nachbarin sehen. Sie winkte.\n\nHeute, nach zwei Jahren, ist fast alles erledigt. Die Wände sind gestrichen (mit drei Farbrollen, zwei sind kaputt), die Fenster sind repariert, und die Tür ist aus Holz. Wenn wir abends nach Hause kommen und die Tür hinter uns abschließen, riecht es nach Farbe und altem Holz. Das Loch zur Nachbarin ist übrigens nicht geschlossen. Dort ist jetzt ein kleines Fenster, und jeden Morgen reichen wir uns da einen Kaffee. Dafür haben wir natürlich keine Genehmigung. Aber das bleibt bitte unter uns!',
    questions: [
      ReadingChoice(
        question: 'Was ist bei alten Häusern vorgeschrieben?',
        options: [
          'die Farbe der Fenster',
          'die Größe der Küche',
          'die Zahl der Zimmer',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was passierte, als der Bruder half?',
        options: [
          'Das Regal war zu klein.',
          'Die Tapete ging kaputt.',
          'Das Loch in der Wand wurde zu groß.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was ist heute an der Stelle mit dem Loch?',
        options: ['ein Regal', 'ein kleines Fenster', 'eine Tür'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Eine Tür aus Plastik ist nicht erlaubt.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Die Frau kannte sich schon immer gut mit Werkzeug aus.',
        answer: false,
      ),
    ],
  ),
  b1Reading39,
  b1Reading40,
  ReadingPassage(
    id: 'b1-reading-08',
    levelCode: 'B1',
    afterLessonId: 'b1-16-obwohl',
    title: 'Sieger mit leeren Flaschen',
    titleTranslation: 'الفائز بالقوارير الفارغة',
    text: 'In unserem Sportverein gibt es jeden Herbst einen besonderen Wettkampf. Es geht nicht um Tore und nicht um die Bestzeit, sondern um Müll. Zwei Mannschaften laufen fünf Stunden lang durch die Stadt und sammeln alles, was nicht auf die Straße gehört. Danach muss man die Sachen sortieren: Altglas, Altpapier, Plastik und Restmüll. Wer am meisten Wertstoffe findet, bekommt den Pokal. Unsere Trainerin Pia hatte die Idee. „Recycling braucht Kraft und Ausdauer, genau wie Sport“, sagt sie. „Und es ist besser für die Umwelt, Dinge wiederverwenden zu können, als alles auf die Deponie zu bringen.“\n\nObwohl es regnete, waren dieses Jahr achtzig Leute da. Das Wetter war schlecht, aber die Stimmung war gut, und alle hatten Handschuhe und große Säcke dabei. Pia erklärte die Regeln: „Für eine Mehrwegflasche gibt es drei Punkte, für eine Einwegflasche einen. Das Pfand bekommt der Verein. Alles, was abbaubar ist, kommt auf den Kompost hinter dem Vereinshaus. Sperrmüll dürft ihr nicht tragen, der wird am Montag abgeholt. Jeder Rohstoff ist eine Ressource. Um die Entsorgung kümmert sich die Stadt, dort steht ein Container. Und jetzt: sich dehnen, bitte!“ Niemand wollte sich dehnen. Das war ein Fehler.\n\nUnser Gegner war die Mannschaft vom Schwimmverein. Wir mussten gegen Leute antreten, die jeden Morgen um fünf trainieren! Nach drei Stunden tat mir jeder Muskel weh, und die Müdigkeit war groß. „Durchhalten!“, rief Pia. „Nur noch zwei Stunden!“ Im Park fanden wir ein Fahrrad, zwölf Schuhe und einen alten Fernseher. „Wer wirft so etwas weg, statt es richtig zu entsorgen?“, fragte meine Tochter. Darauf wusste ich keine Antwort.\n\nUm 17 Uhr pfiff der Schiedsrichter, ein Lehrer aus der Nachbarschaft, und wog alles auf einer großen Waage. Beide Mannschaften hatten genau 412 Kilo gesammelt: ein Unentschieden! Wer sollte siegen? Da kam meine Tochter angelaufen. Sie hatte noch eine einzige leere Flasche in ihrer Jacke. Der Schiedsrichter lachte und gab ihr die Medaille. Den Pokal teilten sich beide Vereine. Er ist übrigens aus alten Dosen gemacht. Seit diesem Tag gibt es in unserer Stadt sogar eine richtige Meisterschaft, und neun Vereine nehmen daran teil. Am nächsten Morgen konnte ich mich vor Muskelkater kaum bewegen. Trotzdem habe ich mich für das nächste Jahr schon angemeldet. Und dann werde ich mich vorher dehnen, das habe ich mir fest vorgenommen.',
    questions: [
      ReadingChoice(
        question: 'Worum geht es bei dem Wettkampf?',
        options: [
          'Man sammelt Müll.',
          'Man läuft möglichst schnell.',
          'Man schießt Tore.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was brachte der Tochter die Medaille?',
        options: ['ein altes Fahrrad', 'ein Fernseher', 'eine leere Flasche'],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Warum hatte die Person am nächsten Tag Schmerzen?',
        options: [
          'Sie war gestürzt.',
          'Sie hatte sich nicht gedehnt.',
          'Sie hatte schlecht geschlafen.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Eine Mannschaft hatte am Ende viel mehr gesammelt.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Der Pokal besteht aus alten Dosen.',
        answer: true,
      ),
    ],
  ),
  b1Reading41,
  b1Reading42,
  b1Reading43,
  b1Reading44,
  ReadingPassage(
    id: 'b1-reading-09',
    levelCode: 'B1',
    afterLessonId: 'b1-18-ohne-statt',
    title: 'Ein Referat über den Konsum',
    titleTranslation: 'عرض عن الاستهلاك',
    text: '„Wozu brauchst du drei Wasserkocher?“, fragte mich mein Mitbewohner Jannis, als wieder ein Paket ankam. Ich hatte keine gute Antwort. Ich studiere Biologie an einer Hochschule in Kiel, und zum Studium gehört Mathematik, aber rechnen kann ich mit meinem eigenen Geld offenbar nicht. Dabei hatte alles gut angefangen. Nach der Zulassung musste ich mich nur noch online einschreiben. („Sich einschreiben“ war das erste schwere Wort, das ich hier gelernt habe.) Ich bekam sogar ein Stipendium, damit ich neben dem Studium nicht arbeiten muss. Der Studiengang gefällt mir. Morgens sitze ich mit zweihundert anderen im Hörsaal und höre eine Vorlesung, nachmittags habe ich ein Seminar mit nur zwölf Kommilitonen.\n\nIm Seminar von Professorin Adler sollte jeder ein Referat halten. Mein Thema war der Konsum junger Leute. Um mich vorzubereiten, machte ich ein Experiment mit mir selbst: Einen Monat lang schrieb ich jeden Kauf auf. Das Ergebnis war furchtbar. Ich bestellte, ohne nachzudenken. Ich klickte, sobald irgendwo „versandkostenfrei“ stand. Ich suchte nach einem Gutscheincode, statt mich zu fragen, ob ich das Ding überhaupt brauche. Jeder zweite Kauf war ein Fehlkauf, und mein Zimmer wurde immer voller.\n\nDann wollte ich einiges zurückgeben, und das war eine Schule für sich. Bei einem Laden war der Widerruf ganz leicht, und die Erstattung kam nach zwei Tagen. Bei einem anderen musste ich um mein Rückgaberecht kämpfen. Die Lampe war mangelhaft, sie hatte einen klaren Mangel, aber der Verkäufer wollte den Kassenbon sehen. „Ohne Kaufvertrag keine Reklamation“, sagte er. Als Verbraucher darf man aber reklamieren, das hatte ich in der Vorlesung gelernt! Die dritte Rücksendung kam wieder bei mir an, denn ich hatte die falsche Lieferadresse auf das Paket geschrieben. Und die fünf Sterne in der Bewertung? Auch die waren falsch. Seitdem glaube ich nicht mehr allem, was andere bewerten.\n\nAm Ende stand ich vor dem Seminar, mit einem Wasserkocher in jeder Hand. Alle lachten, aber sie hörten auch zu. Ein Dozent aus einem anderen Studiengang, Professor Lund, bat mich sogar, in seiner Vorlesung zu sprechen. Aus dem Referat wurde meine Hausarbeit, und aus der Hausarbeit soll jetzt die Arbeit für den Bachelor werden. Vielleicht mache ich danach noch den Master. Die beiden Wasserkocher habe ich übrigens verschenkt. Jannis hat einen davon genommen. „Wozu?“, habe ich gefragt. „Damit du keinen mehr bestellst“, hat er gesagt.',
    questions: [
      ReadingChoice(
        question: 'Warum schrieb die Person einen Monat lang alles auf?',
        options: [
          'um Geld zu verdienen',
          'um sich auf das Referat vorzubereiten',
          'um Jannis zu ärgern',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Warum kam ein Paket zurück?',
        options: [
          'Der Kassenbon fehlte.',
          'Das Paket war zu schwer.',
          'Die Adresse war falsch.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was machte die Person mit zwei Wasserkochern?',
        options: [
          'Sie verkaufte sie.',
          'Sie verschenkte sie.',
          'Sie warf sie weg.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Die Person arbeitet neben dem Studium in einem Laden.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Die anderen im Seminar fanden das Referat interessant.',
        answer: true,
      ),
    ],
  ),
  b1Reading45,
  b1Reading46,
  b1Reading47,
  ReadingPassage(
    id: 'b1-reading-10',
    levelCode: 'B1',
    afterLessonId: 'b1-20-two-part-connectors',
    title: 'Das Theater, das im Dunkeln spielte',
    titleTranslation: 'المسرح الذي عرض في الظلام',
    text: 'Das kleine Theater in Rosenheim-Süd hatte ein Problem: Die Stromrechnung wurde jedes Jahr höher. „Wir hatten die Wahl“, erzählt die Chefin Carla Moor. „Wir konnten entweder die Karten teurer machen oder den Verbrauch senken.“ Also begann sie zu rechnen. Im Theater verbrauchen nicht nur die Lampen auf der Bühne Strom, sondern auch die alten Heizkörper. Die Heizkosten waren fast so hoch wie die Löhne der Schauspieler. Carla sprach mit einem Techniker. Er sagte: „Ihre Heizung ist weder modern noch effizient. Sie müssen zuerst das Dach isolieren. Dann brauchen Sie eine Wärmepumpe und eine Solaranlage.“ Das war zwar ein guter Rat, aber Carla hatte kein Geld dafür.\n\nDa hatte der Schauspieler Anton eine Idee: ein Theaterstück ganz ohne Strom! Die Schauspielerin Vera schrieb den Text. Er handelte von einer Stadt, wo das letzte Kraftwerk kaputtgeht. Eine junge Künstlerin malte ein riesiges Gemälde mit Feldern, Windkraft und Sonne als Hintergrund, ein anderer Künstler baute Lampen für Kerzen. Das Orchester der Musikschule spielte ohne Mikrofon. Jeder Stecker im Haus wurde gezogen. Bei der Premiere war das Theater so voll, dass einige Gäste stehen mussten. Das Publikum saß in dicken Jacken da, und es wurde so still, dass man den Regen auf dem Dach hörte. Nach der Aufführung gab es einen langen Applaus. Manche weinten sogar. „So etwas habe ich nicht einmal in der großen Oper erlebt“, sagte ein alter Herr.\n\nDie Zeitungen schrieben darüber, sodass bald Gäste aus dem ganzen Land kamen. Nach fünfzig Aufführungen war genug Geld da. Heute ist das Dach isoliert, und auf dem Dach steht eine Solaranlage. Der Energieverbrauch ist um die Hälfte gesunken. Die Energie für die Bühne ist jetzt erneuerbar. „Viele reden über Klimaschutz und Energiewende“, sagt Carla. „Wir haben einfach angefangen, indem wir das Licht ausgemacht haben.“ Das Stück ohne Strom wird noch immer gespielt, einmal im Monat, sowohl im Sommer als auch im Winter. Der Verbrauch an diesem Abend: null. Nur die Kerzen müssen jedes Mal neu gekauft werden, und danach riecht das ganze Haus nach Wachs. Aber das stört niemanden, denn jeder Abend ist ausverkauft. Wer eine Karte möchte, muss drei Monate warten. Und wer keine warme Jacke hat, bekommt am Eingang eine Decke und eine Tasse Tee. Im Winter steht dort auch ein Tisch mit warmer Suppe, und wer möchte, darf beim Kochen helfen.',
    questions: [
      ReadingChoice(
        question: 'Welches Problem hatte das Theater?',
        options: [
          'Es kamen keine Gäste mehr.',
          'Die Schauspieler waren krank.',
          'Strom und Heizung waren zu teuer.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was war an dem neuen Stück besonders?',
        options: [
          'Es dauerte nur zehn Minuten.',
          'Es wurde ohne Strom gespielt.',
          'Es gab keine Musik.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was machte das Theater mit dem Geld?',
        options: [
          'Es kaufte ein zweites Haus.',
          'Es machte Werbung.',
          'Es isolierte das Dach.',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Das Theater braucht heute viel weniger Energie als früher.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Das Stück ohne Strom wird nur im Winter gespielt.',
        answer: false,
      ),
    ],
  ),
  b1Reading48,
  b1Reading49,
  ReadingPassage(
    id: 'b1-reading-11',
    levelCode: 'B1',
    afterLessonId: 'b1-22-verbs-prep-acc',
    title: 'Liebe geht durch den Magen',
    titleTranslation: 'الحبّ يمرّ عبر المعدة',
    text: 'Nuri und Helena führten drei Jahre lang eine Fernbeziehung. Er lebte in Basel, sie in Bremen. Je länger sie sich nicht sahen, desto größer wurde der Liebeskummer. „Man kann lernen, sich zu sehnen und trotzdem zu arbeiten“, sagte Helena ihren Freundinnen. „Sich sehnen macht nicht satt.“ Nuri wurde aber nicht satt: Aus Einsamkeit begann er zu naschen. Jeden Abend gab es ein Fertiggericht vor dem Computer, kalorienreich und voller Fett. Jeden Abend kam der Heißhunger auf Schokolade.\n\nAls er Helena das erzählte, hatte sie eine Idee. Sie wollten jeden Sonntag zusammen kochen, jeder in seiner Küche, mit Video. Helena lebt vegan und weiß viel über gesundes Essen. „Deine Essgewohnheiten sind furchtbar“, lachte sie. „Du brauchst mehr Eiweiß und mehr Ballaststoffe. Hülsenfrüchte zum Beispiel sind sättigend und enthalten viele Nährstoffe. Und als Vorspeise essen wir Rohkost, die ist kalorienarm.“ – „Und die Kohlenhydrate?“, fragte Nuri traurig. „Darfst du essen, aber eine kleine Portion. Ausgewogen muss es sein!“ So lernte Nuri kochen. Und je besser er kochte, desto schöner wurden die Sonntage.\n\nNatürlich gab es auch Streit. Einmal sah Nuri im Hintergrund einen Mann in Helenas Küche. Die Eifersucht war sofort da. „Wer ist das? Will er mit dir flirten?“ – „Das ist mein Bruder!“, rief Helena und machte den Computer aus. Eine Woche lang sprachen sie nicht miteinander, und beide dachten schon an eine Trennung. Am Sonntag darauf stand Nuri mit einem Topf Linsensuppe vor ihrer Tür in Bremen. Er war zwölf Stunden mit dem Zug gefahren. „Kannst du mir vergeben?“, fragte er. So schnell können sich zwei Menschen versöhnen. „Sich versöhnen ist leichter mit Suppe“, sagt Helena heute.\n\nIn dieser Küche machte Nuri ihr dann auch den Heiratsantrag. Helenas Mutter hatte nach ihrer Scheidung eigentlich gesagt: „Eine Ehe braucht kein Mensch.“ Aber sie sah, wie groß die Zuneigung zwischen den beiden war. Für sie war das keine kurze Romanze, sondern eine echte Partnerschaft. „Treue ist wichtig“, sagte sie bei der Hochzeit. „Aber man muss nicht nur seinem Lebenspartner oder seiner Lebenspartnerin treu sein, sondern auch sich selbst.“ Heute wohnen die beiden in Bremen. Sonntags kochen sie immer noch zusammen, und manchmal stellen sie den Computer auf den Tisch. Dann kocht Helenas Mutter mit. Nur eines ist geblieben, wie es war: Die Schokolade versteckt Nuri noch immer hinter den Linsen. Helena weiß das natürlich längst.',
    questions: [
      ReadingChoice(
        question: 'Wie kochten Nuri und Helena zusammen?',
        options: [
          'jeder in seiner Küche, mit Video',
          'jeden Tag in Basel',
          'im Restaurant',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Warum war Nuri eifersüchtig?',
        options: [
          'Helena hatte ihren Geburtstag vergessen.',
          'Helena kochte nicht mehr mit ihm.',
          'Er kannte den Mann in der Küche nicht.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was machte Nuri nach dem Streit?',
        options: [
          'Er fuhr zu Helena.',
          'Er schrieb einen Brief.',
          'Er suchte eine neue Freundin.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(statement: 'Helena isst gern Fleisch.', answer: false),
      ReadingTrueFalse(
        statement: 'Das Paar lebt jetzt in derselben Stadt.',
        answer: true,
      ),
    ],
  ),
  b1Reading50,
  b1Reading51,
  b1Reading52,
  ReadingPassage(
    id: 'b1-reading-12',
    levelCode: 'B1',
    afterLessonId: 'b1-24-da-wo-compounds',
    title: 'Die Frau, die ihre Angst ins Internet stellte',
    titleTranslation: 'المرأة التي نشرت خوفها على الإنترنت',
    text: 'Jana Ott, 29, leidet seit ihrer Kindheit an Höhenangst. Schon auf einer Leiter bekam sie Panik. Nachts hatte sie immer denselben Albtraum: Sie fällt, und niemand hält sie. Viele Jahre sprach sie nicht darüber. „Wenn man ängstlich ist, lachen die Leute“, erzählt sie. Ihre Schwester war besorgt. „Du musst nicht leiden“, sagte sie. „Eine Phobie ist eine Krankheit. Man kann sie bewältigen.“ Jana begann zu recherchieren. Sie las Bücher, hörte einen Podcast und sah in der Mediathek eine Sendung über Angst. Dann begann sie einen Blog. In ihrem ersten Beitrag stand nur ein Satz: „Sich fürchten ist nicht schlimm, schweigen schon.“\n\nEinmal in der Woche wollte sie etwas posten. Sie schrieb, worüber sonst niemand schreibt: über die Furcht vor Brücken, über Zweifel, über nasse Hände im Aufzug. Bald kam der erste Kommentar, dann kamen hundert. Die Reichweite wuchs, und eine Zeitung machte ein Interview mit ihr. Aber mit dem Erfolg kamen auch Probleme. Ein fremder Mann begann, sie zu bedrohen. Und im Netzwerk erschien plötzlich die Schlagzeile: „Bloggerin lügt! Sie klettert jedes Wochenende!“ Dazu gab es ein Foto, auf dem eine Frau an einem Felsen hing. Jana war das nicht. Woher kam das Bild? Nach langer Recherche fand eine Journalistin die Quelle: Es zeigte eine Sportlerin aus Norwegen. Es war also eine Falschmeldung. „Ich möchte alle warnen“, schrieb Jana danach. „Glaubt nicht jedem Foto! Fragt immer, woher es kommt.“\n\nDiese Warnung wurde ihr meistgelesener Text. Die Bedrohung hörte auf, als Jana zur Polizei ging. Aber sie begann zu zweifeln: Sollte sie weitermachen? „Alles kann doch nicht von ein paar bösen Leuten abhängen“, sagte ihre Schwester. Also machte Jana weiter. Im Mai bekam sie eine Einladung in die Alpen: ein Kurs für Menschen mit Höhenangst. Die Teilnahme war kostenlos. Sie sollte nur danach darüber berichten.\n\nAm letzten Tag stand sie auf einer Brücke aus Glas, achtzig Meter über dem Fluss. Ihre Knie zitterten. Sie ging trotzdem. Das Video davon kann man auf ihrer Seite streamen. Es dauert vier Minuten, und in den ersten drei Minuten passiert fast nichts: Eine Frau steht vor einer Brücke und atmet. Dann macht sie einen Schritt. Ein Abonnement für ihren Blog haben heute 40.000 Menschen. Den Albtraum hat sie übrigens immer noch manchmal. Aber seit dem Sommer hält sie im Traum jemand fest. Wer es ist, weiß sie nicht. Vielleicht ist sie es selbst.',
    questions: [
      ReadingChoice(
        question: 'Wie begann Janas Blog?',
        options: [
          'mit einem Video',
          'mit einem einzigen Satz',
          'mit einem Interview',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was war an dem Foto falsch?',
        options: [
          'Es war zu dunkel.',
          'Es war zwanzig Jahre alt.',
          'Es zeigte eine andere Frau.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was machte Jana am Ende des Kurses?',
        options: [
          'Sie ging über eine Brücke aus Glas.',
          'Sie kletterte auf einen Felsen.',
          'Sie blieb im Hotel.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Eine Journalistin fand heraus, woher das Bild kam.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Jana hat heute nie mehr schlechte Träume.',
        answer: false,
      ),
    ],
  ),
  b1Reading53,
  b1Reading54,
  b1Reading55,
  ReadingPassage(
    id: 'b1-reading-13',
    levelCode: 'B1',
    afterLessonId: 'b1-26-noun-verb',
    title: 'Punkt sieben: ein Dach für den Fußballplatz',
    titleTranslation: 'البند السابع: سقف لملعب الكرة',
    text: 'Der Verein „Offene Hände“ ist gemeinnützig und sehr engagiert. Seit zehn Jahren hilft er Menschen, die bedürftig sind: mit Kleidung, mit warmem Essen und mit viel Zeit. Aber auch ein guter Verein muss manchmal lange sprechen, bevor etwas passiert. Am Dienstag wollte die Chefin, Frau Demir, eine Sitzung einberufen, denn es gab viel zu klären. Auf der Tagesordnung standen sieben Punkte. Um acht Uhr abends waren wir bei Punkt zwei.\n\n„Wir müssen auf die Nachbarn Rücksicht nehmen“, sagte Herr Pohl, der immer etwas zu sagen hat. Es ging um die Musik beim Sommerfest. „Man kann für vieles Verständnis haben, aber nicht für Trommeln um Mitternacht.“ Frau Demir wollte dazu nicht Stellung nehmen. Der nächste Tagesordnungspunkt war die Frage nach dem neuen Kopierer. Wer hat die Zuständigkeit dafür? Niemand wusste es. „Das müssen wir vertagen“, sagte Frau Demir müde. Punkt vier war traurig: Wir mussten von Frau Lang Abschied nehmen, die nach Spanien zieht. Sie konnte ihre Gefühle kaum zum Ausdruck bringen. Alle klatschten.\n\nEndlich kam Punkt sieben. Auf unserem kleinen Fußballplatz spielen jeden Tag vierzig Kinder, und viele von ihnen machen dort auch einen Sprachkurs. Sie können in kurzer Zeit große Fortschritte machen. Aber wenn es regnet, fällt alles aus. Wir brauchen ein Dach! „Wer soll das bezahlen?“, fragte Herr Pohl. „Eine Lösung wäre, bei der Stadt einen Antrag zu stellen“, sagte Frau Demir. „Einen Antrag stellen kann jeder, aber die Antwort dauert ein Jahr. Wir wollen nicht von der Stadt abhängig sein, wir wollen unabhängig bleiben.“ Da stand Ayla auf. Sie ist sechzehn und war zum ersten Mal dabei. „Warum machen wir keine Spendenaktion?“, fragte sie. „Wir laufen einmal um die ganze Stadt, und für jeden Kilometer bezahlt ein Spender zwei Euro. Eine Hilfsorganisation aus Köln ist auch interessiert. Ich habe sie schon gefragt, ob sie uns unterstützen will.“\n\nIm Raum wurde es still. Sie war so überzeugend, dass sogar Herr Pohl nickte. „Für mich kommt nur diese Idee in Frage“, sagte er. „Andere Ideen können gar nicht mehr in Frage kommen!“ Alle waren begeistert. Wir fragten, wer helfen kann, und zwanzig Hände gingen hoch. „Ich bin bereit“, rief Frau Lang, „Spanien kann warten!“ Um elf Uhr gab es einen Beschluss: Der Lauf findet im September statt. Der Platz beim Rathaus soll uns an diesem Tag zur Verfügung stehen, und die Hilfe der Stadt können wir für die Straßen in Anspruch nehmen. Auf dem Heimweg sagte Frau Demir zu mir: „Geld wird immer eine Rolle spielen. Aber ohne Engagement und Begeisterung geht gar nichts. Junge Menschen sollen bei uns Einfluss nehmen können. Sich engagieren heißt auch, anderen zuzuhören.“ Ayla hat am nächsten Tag die ersten hundert Euro Unterstützung gesammelt. Der erste Spender war Herr Pohl.',
    questions: [
      ReadingChoice(
        question: 'Warum braucht der Verein ein Dach?',
        options: [
          'Das alte Dach ist kaputt.',
          'Die Nachbarn möchten es.',
          'Bei Regen können die Kinder den Platz nicht benutzen.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was war Aylas Idee?',
        options: [
          'ein Antrag bei der Stadt',
          'ein Lauf für Geld',
          'ein Konzert',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was entschied der Verein über den Kopierer?',
        options: ['noch nichts', 'Er wird gekauft.', 'Er wird repariert.'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Frau Lang möchte in ein anderes Land ziehen.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Herr Pohl fand Aylas Idee am Ende schlecht.',
        answer: false,
      ),
    ],
  ),
  b1Reading56,
  b1Reading57,
  b1Reading58,
  ReadingPassage(
    id: 'b1-reading-14',
    levelCode: 'B1',
    afterLessonId: 'b1-28-relative-prepositions',
    title: 'Mein Lehrer war dreizehn',
    titleTranslation: 'معلّمي كان في الثالثة عشرة',
    text: 'Mit 74 Jahren bekam ich von meinen Kindern ein Gerät, vor dem ich Angst hatte: einen Computer. Er stand auf dem Tisch, schwarz und still. Daneben lagen ein Router, zwei Lautsprecher, eine Festplatte und ein Ladekabel, von dem ich nicht wusste, wohin es gehört. Als ich versuchte, alles zu verbinden, erschien eine Fehlermeldung. Ich machte den Computer wieder aus und las die Zeitung.\n\nDann kam Milo. Milo ist der Sohn der Familie, die unter mir wohnt. Er war damals dreizehn und brauchte Hilfe in Englisch. Ich war früher Englischlehrerin. „Ich habe eine Idee, die für uns beide gut ist“, sagte er sehr ernst. „Sie erklären mir die Zeiten, und ich erkläre Ihnen den Computer.“ So begann eine der schönsten Bekanntschaften, die ich je gemacht habe.\n\nMilo war ein strenger Lehrer. „Was ist Ihr Benutzername?“ – „Das weiß ich nicht mehr.“ – „Dann schreiben Sie ihn auf!“ Er zeigte mir, wie man eine Datei speichert und wie man ein Programm installiert. Ich lernte, meine Fotos zu sichern, bevor ein Update kommt. Ich lernte, dass Computer manchmal abstürzen und dass das nicht meine Schuld ist. „Der Speicher ist voll, das ist alles“, sagte Milo dann ruhig. „Und wenn die Software komisch ist, schauen Sie in die Einstellung.“ Nach drei Monaten konnte ich Bilder hochladen und mit meiner Enkelin in Chile sprechen. Nur mein Handy vergaß ich immer aufzuladen. „Aufladen!“, stand deshalb auf einem Zettel an meiner Tür, in Milos Schrift.\n\nUnd Milo? Seine Noten wurden besser. Aber wichtiger war etwas anderes. Er war ein stilles Kind, mit dem in der Schule niemand sprach. Bei mir hatte er eine Gesprächspartnerin, und ich hatte einen Gesprächspartner. Er erzählte mir von Forschern und Musikern. „Man braucht doch jemanden, den man bewundern kann“, meinte er. „Haben Sie auch ein Vorbild?“, fragte er mich einmal beim Tee. Ich dachte lange nach. Es gibt Menschen, denen ich viel verdanke: meine erste Chefin, die meine Mentorin war, und einen alten Kollegen, der auf seine Art ein Mentor und guter Wegbegleiter für mich war. Aber jemand, der mit dreizehn so viel Geduld hat, kann mich genauso beeindrucken.\n\nHeute studiert Milo in Aachen. Zu meinem achtzigsten Geburtstag kam eine Nachricht, für die ich noch immer dankbar bin. Er schrieb: „Die Begegnung mit Ihnen war für mich prägend. Von Ihnen habe ich Anerkennung bekommen, als ich sie am meisten brauchte. Sie haben großen Einfluss auf mein Leben gehabt.“ Ich musste weinen, aus Dankbarkeit. Wir reden heute so viel über Technik. Aber was wir wirklich brauchen, ist Wertschätzung für unsere Mitmenschen. Das ist beeindruckend einfach. Und wenn mein Computer wieder einmal nicht funktioniert, weiß ich, wen ich anrufen kann. Meistens reden wir dann fünf Minuten über den Computer und eine Stunde über alles andere.',
    questions: [
      ReadingChoice(
        question: 'Was bekam Milo von der Frau?',
        options: ['Hilfe in Englisch', 'einen Computer', 'Geld'],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Warum stand „Aufladen!“ an der Tür?',
        options: [
          'Milo wohnte dort.',
          'Die Frau vergaß oft ihr Handy.',
          'Der Computer war kaputt.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was schrieb Milo zum achtzigsten Geburtstag?',
        options: [
          'dass er den Computer braucht',
          'dass er nicht kommen kann',
          'dass die Frau für ihn sehr wichtig war',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Die Frau konnte schon immer gut mit Computern umgehen.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Milo hatte in der Schule wenige Freunde.',
        answer: true,
      ),
    ],
  ),
  b1Reading59,
  b1Reading60,
  b1Reading61,
  ReadingPassage(
    id: 'b1-reading-15',
    levelCode: 'B1',
    afterLessonId: 'b1-30-relative-wo-was',
    title: 'Der Krimi aus dem Pendlerzug',
    titleTranslation: 'رواية بوليسية من قطار الذاهبين إلى العمل',
    text: 'Es gibt Schriftsteller, die nur in einem schönen Haus am See schreiben können. Und es gibt Bruno Stahl. Der Autor, dessen dritter Roman gerade ein Bestseller geworden ist, schreibt im Zug. „Ich muss jeden Tag pendeln, von meinem Vorort in die Stadt und zurück, zusammen neunzig Minuten“, erzählt er. „Das ist meine Arbeitszeit.“ Dort sitzt er am Fenster. Die Pendler neben ihm sind müde, er aber ist wach, hört zu und schreibt auf, was er hört. „Alles, was ich über Menschen weiß, weiß ich aus dem Zug.“\n\nSeine Krimis haben eine Hauptfigur, die man sofort mag: die Polizistin Ella Rot, deren Hund besser riecht, als sie schießt. Die Handlung spielt immer in Stahls Heimatstadt, die er gut kennt. Da ist das laute, multikulturelle Viertel am Hafen, vielfältig und belebt, wo in jeder Kneipe eine andere Sprache gesprochen wird. Da ist die feine Wohngegend mit den großen Gärten. Und da ist der Stadtrand, der nachts so dunkel ist, dass man gern schneller geht. „Ich liebe das Stadtleben“, sagt Stahl. „Die Anonymität ist für einen Krimi perfekt: Niemand kennt den Nachbarn. Auf dem Land kennt man den Täter nach fünf Minuten.“ Trotzdem spielt sein neues Buch zum ersten Mal in einem Dorf. Es liegt abgelegen im Wald, ohne Bus und ohne Internet. „Alle denken, das Landleben ist eine Idylle. Multikulturell ist es dort nicht, und städtisch schon gar nicht. Aber genau das, was so friedlich aussieht, macht mir Angst.“\n\nDie ersten sieben Bücher wollte kein Verlag haben. Eine Lektorin schrieb ihm damals, dass die Sprache schön ist, aber dass zu viel gegessen wird. Stahl lacht, wenn er davon erzählt. „Sie hatte recht. In einem Kapitel gab es vier Mittagessen.“ Er wollte schon aufhören. Dann traf er bei einer Lesung die Autorin Mila Horn, eine Dichterin, deren Gedichte er schon als Schüler gelesen hatte. Sie sagte ihm etwas, was er nie vergessen hat: „Literatur entsteht nicht am Schreibtisch, sondern dort, wo du wirklich bist.“ Am nächsten Morgen nahm er sein Heft mit in den Zug. Von dem alten Dichter, der er werden wollte, ist nur ein einziges Gedicht geblieben. Es hängt in seiner Küche.\n\nHeute bekommt er jede Woche Post. Eine Leserin aus Husum schrieb, dass sie wegen seines Buches drei Stationen zu weit gefahren ist. Ein Leser schickte ihm ein Foto von seinem Platz im Zug. Die Atmosphäre morgens um sechs, sagt Stahl, kann man nicht erfinden: der Geruch von Kaffee, die nassen Jacken, das leise Schnarchen. Inzwischen könnte er zu Hause bleiben und in Ruhe arbeiten. Er hat es versucht, eine Woche lang. Er schrieb keinen einzigen Satz. Sein Lieblingsort bleibt Wagen vier, am Fenster, in Fahrtrichtung. Wenn Sie dort einmal einen Mann mit einem grünen Heft sehen, dann sprechen Sie ruhig weiter. Aber passen Sie auf, was Sie sagen. Vielleicht lesen Sie es nächstes Jahr.',
    questions: [
      ReadingChoice(
        question: 'Wo schreibt Bruno Stahl seine Bücher?',
        options: ['am See', 'in einer Kneipe', 'im Zug'],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was ist an seinem neuen Buch anders?',
        options: [
          'Es spielt in einem Dorf.',
          'Es hat keine Polizistin.',
          'Es ist ein Gedicht.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was passierte, als Stahl zu Hause arbeiten wollte?',
        options: [
          'Er schrieb sieben Bücher.',
          'Er schlief den ganzen Tag.',
          'Er konnte nichts schreiben.',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Früher wollte kein Verlag seine Bücher haben.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement:
            'Die Anonymität der Stadt findet Stahl für einen Krimi schlecht.',
        answer: false,
      ),
    ],
  ),
  b1Reading62,
  b1Reading63,
  b1Reading64,
  b1Reading65,
  ReadingPassage(
    id: 'b1-reading-16',
    levelCode: 'B1',
    afterLessonId: 'b1-32-wishes',
    title: 'Wenn ich im Lotto gewinnen würde',
    titleTranslation: 'لو ربحت في اليانصيب',
    text: '„Was würdet ihr mit einem Lottogewinn machen?“, fragte unser Kochlehrer Enzo, während er mit dem Nudelholz den Teig ausrollte. Wir waren acht Leute in seinem Kurs und hatten die Hände voller Mehl. „Beim Kochen darf man träumen“, sagte er. „Aber bitte dabei umrühren!“\n\n„Ich wünschte, ich könnte mir eine Villa am Meer kaufen“, sagte Petra, die gerade eine Zwiebel schälen wollte. „Mein Traumhaus hätte zehn Zimmer und einen Pool. Es wäre luxuriös, und ich müsste nie wieder putzen.“ Enzo nickte. „Nicht so grob, du musst die Zwiebel ganz fein hacken. Und du, Amir?“ Amir wollte eine Weltreise machen. „Wenn ich doch nur ein Jahr Zeit hätte! Wer sich so etwas leisten kann, ist wirklich reich. Sich leisten können, was man will: Das ist Freiheit.“ Enzo zeigte auf den Herd. „Die Soße soll nur leicht köcheln. Und vergesst nicht, den Backofen vorzuheizen. Vorheizen ist alles!“\n\nDie junge Kim lachte. „Ich brauche keinen Luxus. Aber ich wäre gern Sängerin, das ist mein Traumberuf. Ich würde gern berühmt werden.“ – „Berühmt ist man schnell, gut ist man langsam“, sagte Enzo. „Jetzt das Gemüse dünsten, mit wenig Öl. Dann würzen! Welches Gewürz fehlt? Genau, eine Prise Zimt. Mit etwas Fantasie schmeckt jede Soße.“ Herr Olsen, der schon siebzig ist, hatte bis dahin geschwiegen. „Wenn ich ein Vermögen hätte, würde ich alles verschenken“, sagte er leise. „Ich habe als Kind Armut erlebt. Und später habe ich für Menschen gearbeitet, die im Reichtum lebten. Sorgenfrei waren die auch nicht.“ Einen Moment hörte man nur das kochende Wasser.\n\n„Die Nudeln!“, rief Enzo. „Schnell, wir müssen sie abgießen. Wo ist das Sieb?“ Das Sieb war unter der Schüssel mit der geschlagenen Sahne, und in der Sahne steckte noch der Schneebesen. Fünf Minuten lang suchten, lachten und riefen alle durcheinander. Dann stand das Essen auf dem Tisch: Nudeln mit gebratenem Gemüse, und darüber geröstetes Brot, knusprig und goldbraun. „Am Ende alles mit frischen Kräutern bestreuen“, erklärte Enzo, „dann ist die Zubereitung fertig.“ Petra probierte und schloss die Augen. „Das ist das Paradies“, sagte sie.\n\n„Und du, Enzo?“, fragte Kim beim Dessert. „Was würdest du mit dem Geld machen? Am Strand liegen und faulenzen?“ Er dachte nach und schaute auf die vollen Teller, die nassen Gläser, die lachenden Gesichter. „Ich würde eine kleine Küche kaufen“, sagte er. „Mit einem großen Tisch. Und jeden Mittwoch würde ich mit acht Leuten ein Essen zubereiten und sie fragen, was sie sich wünschen.“ Wir brauchten einen Moment, bis wir verstanden. Dann hob Herr Olsen sein Glas. Das war im März. Seitdem spielen wir jede Woche zusammen Lotto, alle neun, mit einem einzigen Schein. Gewonnen haben wir bis jetzt genau vier Euro. Davon haben wir Zimt gekauft. Aber jeden Mittwoch sitzen wir an einem großen Tisch, essen zu viel und reden über Häuser, die wir nie besitzen werden. Ich glaube, reicher kann man kaum sein.',
    questions: [
      ReadingChoice(
        question: 'Was würde Herr Olsen mit viel Geld machen?',
        options: [
          'Er würde es verschenken.',
          'Er würde eine Villa kaufen.',
          'Er würde um die Welt reisen.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Wovon träumt Kim?',
        options: [
          'Sie möchte zehn Zimmer haben.',
          'Sie möchte singen und bekannt sein.',
          'Sie möchte Köchin werden.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was meint Enzo mit seiner Antwort?',
        options: [
          'Er braucht ein neues Restaurant.',
          'Er möchte nie wieder kochen.',
          'Er hat schon, was er sich wünscht.',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Die Gruppe hat im Lotto sehr viel Geld gewonnen.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Die Teilnehmer kochten Nudeln mit Gemüse.',
        answer: true,
      ),
    ],
  ),
  b1Reading66,
  b1Reading67,
  b1Reading68,
  b1Reading69,
  ReadingPassage(
    id: 'b1-reading-17',
    levelCode: 'B1',
    afterLessonId: 'b1-35-advice',
    title: 'Der Tag, an dem ich den Zug versäumte',
    titleTranslation: 'اليوم الذي فاتني فيه القطار',
    text: 'Rückblickend kann ich genau sagen, wann mein Leben anders wurde: am 3. August um 7.42 Uhr. Wenn ich an diesem Morgen schneller gelaufen wäre, hätte ich den Zug nach Zürich bekommen. Dann wäre ich heute vermutlich immer noch Manager in einer Ölfirma. Aber ich bekam ihn nicht. War es Zufall? War es Schicksal? Ich weiß es nicht.\n\nSchon seit Monaten war ich erschöpft. Ich schlief schlecht, vergaß Termine und war mit den einfachsten Dingen überfordert. Meine Frau hatte mir ein Gespräch in einer Beratungsstelle empfohlen, aber ich hatte keine Zeit dafür. Der Druck in der Firma war groß, und ich dachte, dass ohne mich nichts geht. Das war natürlich ein Irrtum. An diesem Morgen setzte ich mich auf eine Bank am Bahnhof und konnte nicht mehr aufstehen. Neben mir saß eine ältere Frau mit Rucksack. „Sie sehen nicht gut aus. Vielleicht brauchen Sie heute eine Alternative zu Ihrem Zug“, sagte sie. „Ich fahre in die Berge, zu meinem Gletscher. Kommen Sie mit?“ Es war leichtsinnig, einfach mitzugehen. Aber manchmal muss man etwas riskieren.\n\nSie hieß Regula Amstad und war Forscherin. Oben auf 2.800 Metern zeigte sie mir einen Stein mit einer roten Zahl: 1980. „Bis hierher ging das Eis damals“, sagte sie. Ich suchte das Eis und fand es weit oben, klein und grau. „Es wird weiter schmelzen“, sagte Regula. „Schuld ist die Erderwärmung. Jede Hitzewelle nimmt uns ein Stück. Und das hat Konsequenzen, auch für Menschen, die nie einen Berg gesehen haben: Der Meeresspiegel steigt, hier kommt erst die Überschwemmung und dann die Dürre. Im Süden gibt es jeden Sommer einen neuen Waldbrand. Vom Artensterben will ich gar nicht anfangen.“ Sie sagte es ohne Vorwurf, aber ich wusste genau, wo ich arbeitete. Unser Ausstoß von Kohlendioxid stand jedes Jahr in einem schönen Bericht, gleich neben dem Wort „Nachhaltigkeit“. Nachhaltig war daran nur das Papier.\n\nIm Nachhinein war dieser Tag der Wendepunkt. Ich ging zu der Beraterin, die meine Frau mir empfohlen hatte. Sie sprach von Überforderung und von der Gefahr eines Burnouts. „Aus Erschöpfung wird schnell ein Burnout“, sagte sie. „Ich möchte Ihnen eine Auszeit vorschlagen. Sich erholen kann man nicht nebenbei. Und sich entspannen muss man manchmal erst wieder lernen.“ Ihre Empfehlung waren drei Monate. Ich nahm sechs. Zur Entspannung ging ich jeden Tag wandern. Ein Berater meiner Bank rechnete mir vor, welches Risiko ich eingehe, wenn ich kündige. Ich musste die Vorteile und Nachteile abwägen, und am Ende war die Entscheidung klar. Vernünftig war sie vielleicht nicht.\n\nHeute arbeite ich in Regulas Team. Ich verdiene die Hälfte und erkläre Schulklassen, was Treibhausgase sind, welche Folgen die Klimakrise hat und welche Maßnahmen helfen. „Ist es eine Katastrophe?“, fragen die Kinder oft. „Es kann eine werden“, sage ich. „Aber noch haben wir die Gelegenheit, etwas zu tun.“ Manchmal fragt mich jemand, ob ich meine Entscheidung bereue. Ich empfinde keine Reue. Ich könnte mir höchstens vorwerfen, dass ich nicht früher gegangen bin. Aber wie hätte ich das ahnen sollen? Regulas Vorschlag kam zur richtigen Zeit. Man sollte im Leben nicht viel versäumen. Aber einen Zug darf man ruhig einmal verpassen.',
    questions: [
      ReadingChoice(
        question: 'Warum fuhr der Mann nicht nach Zürich?',
        options: [
          'Der Zug fiel aus.',
          'Er kam zu spät zum Bahnhof.',
          'Er wollte wandern gehen.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was zeigte der Stein mit der Zahl 1980?',
        options: [
          'wie hoch der Berg ist',
          'wann Regula geboren wurde',
          'wie groß das Eis früher war',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Was riet ihm die Beraterin?',
        options: [
          'mehr zu arbeiten',
          'eine lange Pause zu machen',
          'in eine andere Stadt zu ziehen',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Der Mann verdient heute mehr als früher.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Er ist zufrieden mit seiner Entscheidung.',
        answer: true,
      ),
    ],
  ),
  b1Reading70,
  b1Reading71,
  b1Reading72,
  b1Reading73,
  b1Reading74,
  ReadingPassage(
    id: 'b1-reading-18',
    levelCode: 'B1',
    afterLessonId: 'b1-38-noun-formation',
    title: 'Der Fall des verschwundenen Schnullers',
    titleTranslation: 'قضية المصّاصة المختفية',
    text: 'In der Kita „Vielfalt“ in der Lindenstraße passierte im Februar etwas, was allen rätselhaft war. Zuerst fehlte nur ein einziger Schnuller. Dann verschwand eine Windel, dann eine Puppe, dann sogar ein Fläschchen. „Dinge verschwinden hier jeden Tag“, sagte die Erzieherin Meral. „Aber sie verschwinden nicht spurlos!“ Die Kinder waren aufgeregt. Der fünfjährige Oskar wollte sofort Detektiv sein. „Wir müssen den Fall aufklären“, rief er. „Wer hat kein Alibi?“\n\nNun hatte jeder eine Vermutung. Die Köchin hatte den Hausmeister im Verdacht, weil er so wenig spricht. Ein Vater, der gerade in Elternzeit ist und seinen Kinderwagen immer im Flur lässt, glaubte, dass es jemand von draußen war. „Angeblich geht hier jeden Abend ein Mann vorbei“, sagte er. „Das finde ich verdächtig.“ Eine Großmutter wollte gehört haben, dass „die neue Familie“ etwas damit zu tun hat. Da wurde Meral zum ersten Mal böse. „Das ist ein Vorurteil und kein Beweis“, sagte sie. „Vermuten kann man viel. Aber man muss es auch beweisen. Ich lasse nicht zu, dass hier über Menschen so gesprochen wird.“\n\nAm nächsten Tag setzte sie sich mit den großen Kindern in einen Kreis. „Was ist gerecht?“, fragte sie. Die Kinder dachten nach. „Wenn alle gleich viel Kuchen bekommen“, sagte Lotte. „Wenn man nicht schimpft, bevor man etwas weiß“, sagte Oskar. Meral nickte. „Genau das ist Gerechtigkeit. Zu einer guten Gesellschaft gehören Respekt, Toleranz und Ehrlichkeit. Hier darf jeder seine Meinung sagen, das heißt Meinungsfreiheit. Aber man muss die anderen respektieren.“ – „Auch Babys?“, fragte Lotte. „Auch Babys! Die Menschenrechte gelten vom ersten Tag an.“ – „Und Mädchen dürfen dasselbe wie Jungen“, sagte Lotte. „Das heißt Gleichberechtigung“, sagte Meral. „Und wer hat recht, wenn wir uns nicht einig sind? Die Mehrheit?“ – „Meistens“, sagte Meral. „Aber auch eine Minderheit kann recht haben. Man muss zuhören und tolerant sein.“\n\nOskar war an diesem Tag in der Minderheit, denn er hatte als Einziger eine andere Idee. „Der Dieb muss sehr klein sein“, sagte er. Auf dem Boden hatte er nämlich einen Fingerabdruck aus Brei gefunden, winzig und ganz unten an der Tür. Er folgte der Spur durch den Flur, an der Küche vorbei, bis in das Zimmer der Krabbelgruppe. Dort betreuen eine Tagesmutter und ein junger Babysitter die Kleinsten. Die Betreuung ist nicht leicht: Man muss die Babys wickeln, trösten und beruhigen, und alle wollen kuscheln. Niemand hatte Zeit, hinter das große Sofa zu schauen. Oskar schaute. Da lagen der Schnuller, die Windel, die Puppe, das Fläschchen und außerdem drei Löffel, ein Schlüssel und ein Brief über das Kindergeld.\n\nIn diesem Moment kam die kleine Frida, elf Monate alt. Sie konnte erst seit Januar krabbeln, aber sie war schnell. In der Hand hielt sie Merals Brille. Sie legte die Brille zu den anderen Dingen, lachte und krabbelte davon. Das Rätsel war gelöst! „Vermutlich wollte sie nur spielen“, sagte Meral, als sie vor Lachen wieder sprechen konnte. Der Hausmeister baute noch am selben Tag zur Sicherheit ein kleines Gitter vor das Sofa. Und die Großmutter? Sie brachte der neuen Familie einen Kuchen und entschuldigte sich. Seitdem ist der Zusammenhalt in der Kita noch stärker geworden, und die Solidarität mit Frida ist groß. Nur eines bleibt geheim: Wo Frida jetzt ihre Sachen versteckt, das ist ihr Geheimnis. Oskar ermittelt schon.',
    questions: [
      ReadingChoice(
        question: 'Was war für Oskar der wichtigste Hinweis?',
        options: [
          'Ein Mann ging jeden Abend vorbei.',
          'Der Hausmeister sprach wenig.',
          'Der Fingerabdruck war sehr klein und weit unten.',
        ],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Warum wurde Meral böse?',
        options: [
          'Ihre Brille war kaputt.',
          'Jemand sprach ohne Beweise schlecht über eine Familie.',
          'Die Kinder waren zu laut.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Wer hatte die Sachen genommen?',
        options: ['die Köchin', 'der Babysitter', 'ein Baby'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement:
            'Die Großmutter sagte der neuen Familie, dass es ihr leidtut.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Die Sachen lagen draußen vor dem Haus.',
        answer: false,
      ),
    ],
  ),
  b1Reading75,
  b1Reading76,
  b1Reading77,
  b1Reading78,
  ReadingPassage(
    id: 'b1-reading-19',
    levelCode: 'B1',
    afterLessonId: 'b1-41-adjectival-nouns',
    title: 'Wagen 12 fährt los',
    titleTranslation: 'العربة 12 تنطلق',
    text: 'Als die Fabrik in Hohenau schloss, kam die Arbeitslosigkeit in fast jede Familie. Auch Dario, 52, verlor seine Stelle. Er war dreißig Jahre dort und glaubte, er wäre unkündbar. „Unkündbar ist niemand“, sagt er heute. „Jeder Vertrag ist kündbar.“ Die Gewerkschaft und der Betriebsrat hatten lange gekämpft, aber mehr als eine Kündigungsfrist von sieben Monaten war nicht machbar. Danach saß Dario mit anderen Arbeitslosen beim Amt und wartete. Der Beamte hinter dem Schreibtisch war freundlich, aber er hatte nichts für ihn. „Beruflich sind Sie leider sehr spezialisiert“, sagte er.\n\nHohenau liegt weit weg von allem. Der Nahverkehr ist schlecht: Der letzte Bus fährt um sechs, und der Bahnhof für den Fernverkehr ist vierzig Kilometer entfernt. Wer kein Auto hat, kommt nicht weg. Darüber sprach Dario eines Abends mit Selma, einer jungen Frau, die vor vier Jahren aus ihrem Herkunftsland geflohen war und im Heim für Geflüchtete gewohnt hatte. Sie wartete gerade auf ihre Einbürgerung. „Bei uns zu Hause gab es auch keinen Bus“, erzählte sie. „Wir hatten Wagen, die einfach herumfuhren und alle mitnahmen. Eine Mitfahrgelegenheit für jeden.“ Dario sah sie an. In der Garage der Fabrik standen noch zwei alte Busse.\n\nEin halbes Jahr später gab es den Verein „Wagen 12“. Der Vorsitzende ist Dario, Selma plant die Strecken. Das Prinzip ist einfach: Man ruft an, und der Bus kommt. Erwachsene bezahlen zwei Euro, Jugendliche einen, Obdachlose nichts. Auch Auszubildende mit einer Monatskarte fahren kostenlos. Im Berufsverkehr bringt der Wagen die Leute zur Arbeit, am Abend holt er Reisende vom Zug ab. Angehörige von Kranken werden ins Krankenhaus gefahren. Zuerst war die Arbeit unbezahlt. Dann half die Stadt, und heute bekommen die Fahrer mehr als den Mindestlohn. Dario hat eine Festanstellung. „1.900 netto“, sagt er stolz. „Brutto klingt natürlich besser.“ Gleitzeit gibt es auch, nur Homeoffice ist für Busfahrer schwierig. Wenn Schnee liegt, gibt es Mehrarbeit, aber niemand beschwert sich. Die jungen Fahrer hatten am Anfang nur einen Zeitvertrag. Jetzt bleiben alle.\n\nLeicht war es nicht. Einige Einheimische wollten nicht mit Fremden in einem Bus sitzen. „Willkommenskultur, das steht auf Plakaten“, sagt Selma. „In Hohenau gab es dafür Kuchen. Frau Huber, 81, fuhr jeden Tag mit und brachte Kuchen für alle. Nach zwei Wochen wollte jeder neben uns sitzen.“ Im Ort reden sie heute anders über Einwanderung und Zuwanderung als früher. Von den neun Fahrern haben sechs einen Migrationshintergrund. Ohne sie würde kein Wagen fahren.\n\nAuch sonst hat sich etwas verändert. Eine Lehrerin bringt ihre Kinder nun mit dem Lastenrad zur Schule, seit es einen neuen Fahrradweg gibt. Vier Nachbarn haben eine Fahrgemeinschaft gegründet, andere teilen sich per Carsharing ein Elektroauto, und vor dem Rathaus steht eine Ladestation. Die Abgaswerte sind besser geworden. Sogar ein Tempolimit gibt es jetzt auf der Hauptstraße, damit das Radfahren sicherer wird. „Für viele war der Umstieg auf ein anderes Verkehrsmittel unmöglich, bis es plötzlich möglich war“, sagt Dario. Er sitzt am Steuer, links auf der Fahrbahn will ihn ein Sportwagen überholen. Dario lässt ihn vorbei und lächelt. Sein Telefon klingelt, er ist fast immer erreichbar. Am Rand der Straße steht ein Mann mit einem Koffer und winkt. Dario kennt ihn: Es ist der Beamte vom Amt, der damals nichts für ihn hatte. Sein Auto ist kaputt. Der Wagen hält. „Steigen Sie ein“, sagt Dario, „bei uns ist noch Platz.“',
    questions: [
      ReadingChoice(
        question: 'Woher kam die Idee für den Verein?',
        options: [
          'Selma erzählte von Wagen in ihrer Heimat.',
          'Der Beamte beim Amt schlug sie vor.',
          'Dario las davon in der Zeitung.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Wie kommt man mit „Wagen 12“ ans Ziel?',
        options: [
          'Man wartet an der Haltestelle bis sechs Uhr.',
          'Man ruft an, und der Bus holt einen ab.',
          'Man kauft eine Karte im Internet.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was half, dass die Einheimischen mitfuhren?',
        options: [
          'ein Plakat am Rathaus',
          'ein Brief der Stadt',
          'Frau Huber und ihr Kuchen',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Die Fahrer arbeiten heute noch ohne Geld.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'In Hohenau kann man jetzt ein Elektroauto laden.',
        answer: true,
      ),
    ],
  ),
  b1Reading79,
  b1Reading80,
  b1Reading81,
  b1Reading82,
  b1Reading83,
  b1Reading84,
  ReadingPassage(
    id: 'b1-reading-20',
    levelCode: 'B1',
    afterLessonId: 'b1-45-sentence-structure',
    title: 'Die Klasse, die dem Minister schrieb',
    titleTranslation: 'الصفّ الذي كتب إلى الوزير',
    text: 'Es begann mit einem Streit. In der Berufsschule Seefeld saßen im Herbst zweiundzwanzig junge Leute, die alle eine Lehre machten: als Bäcker, als Maurer, als Elektrikerin. Ihre Lehrerin, Frau Baum, hatte eine Zeitung mitgebracht. Auf der ersten Seite stand eine Pressemitteilung der Regierung: Das Bundesland wollte drei kleine Berufsschulen schließen, auch die in Seefeld. „Das ist vernünftig“, sagte Jonas, ein Lehrling aus dem ersten Jahr. „Wir sind zu wenige.“ – „Ich bin ganz anderer Ansicht!“, rief Aylin. „Dann fahren wir jeden Tag drei Stunden!“ Frau Baum hob die Hand. „Gut“, sagte sie. „Dann lernen wir jetzt, richtig zu argumentieren.“\n\nEine Woche lang sammelten sie jedes Argument und jedes Gegenargument. Einerseits kostet eine kleine Schule viel Geld, andererseits finden junge Leute ohne Schule in der Nähe keinen Ausbildungsplatz. Die Behauptung, dass immer weniger Menschen ein Handwerk lernen wollen, konnten sie widerlegen: In Seefeld war die Zahl sogar gestiegen. Sie machten eine Umfrage unter den Firmen der Stadt. Laut dieser Umfrage sucht fast jeder Handwerksbetrieb Personal. „Der Fachkräftemangel ist unser größtes Problem“, sagte eine Ausbilderin. „Wir brauchen jede Fachkraft, die gut qualifiziert ist. Und Fachleute bekommt man nur, wenn man sie ausbildet.“ Ein Ausbilder, der selbst erst mit vierzig eine Umschulung gemacht hatte, erzählte von seinem Weg: vom Gesellen bis zur Meisterprüfung. „Sich weiterbilden kann man immer“, sagte er. „Aber irgendwo muss man anfangen. Kompetenz fällt nicht vom Himmel.“\n\nDann kam die Abstimmung. Sollten sie einen Brief schreiben? Zwanzig waren dafür, zwei dagegen. „In einer Demokratie entscheidet die Mehrheit“, sagte Frau Baum. Jonas konnte den Plan nicht befürworten, aber er wollte ihn auch nicht ablehnen. „Ich schreibe mit“, sagte er, „wenn auch mein Einwand im Brief steht.“ Das war ein guter Kompromiss. Nun mussten sie lernen, wie ein formeller Brief aussieht. Oben kommt der Briefkopf, dann der Betreff, dann die Anrede. Am Ende steht die Grußformel. Nach vier Versuchen war der Brief fertig:\n\n„Betreff: Schließung der Berufsschule Seefeld\n\nSehr geehrte Frau Ministerin Falk, sehr geehrter Herr Minister Brandt,\n\nunser Anliegen ist uns sehr wichtig. Laut Ihrer Mitteilung vom 4. Oktober soll unsere Schule geschlossen werden. Wir möchten Sie vom Gegenteil überzeugen. Die Ergebnisse unserer Umfrage finden Sie in der Anlage. Beiliegend schicken wir Ihnen eine Karte, die zeigt, wie lange unser Schulweg dann dauern würde. Viele von uns könnten die Fahrt nicht bezahlen, denn die Ausbildungsvergütung ist niedrig. Folglich würden manche ihre Lehre abbrechen. Wir wissen, dass Sie sparen müssen, und einer von uns findet Ihren Standpunkt sogar richtig. Zusammenfassend bitten wir Sie trotzdem: Kommen Sie nach Seefeld, bevor Sie entscheiden! Abschließend möchten wir sagen, dass wir gut kochen und backen können. Über eine Rückmeldung würden wir uns freuen.\n\nMit freundlichen Grüßen\nDie Klasse 11b“\n\nSie schickten den Brief fristgerecht ab, drei Tage vor der Sitzung im Parlament. Umgehend kam eine Antwort, aber es war nur eine automatische Bestätigung: „Wir bestätigen, dass Ihr Schreiben angekommen ist.“ An wen können Bürger sich wenden? An die Zeitung! Aylin rief dort an. Danach ging alles schnell. Der Bürgermeister kam in die Schule, obwohl man ihn sonst nur beim Stadtfest sieht. Eine Politikerin der Opposition besuchte den Unterricht, ein Politiker aus der größten Partei wollte ein Foto mit der Klasse. „Jetzt sind wir plötzlich interessant“, sagte Aylin. „Dabei haben die meisten hier noch gar kein Wahlrecht!“\n\nIm Dezember stand Minister Brandt wirklich vor der Tür. Er blieb nicht zwanzig Minuten, wie es im Programm stand, sondern drei Stunden. Er aß Brot, das die Bäcker gemacht hatten, und stritt mit Jonas über das Schulsystem, über Schuluniformen und über die Ganztagsschule. Zwei Monate später wollte das Parlament über den Plan abstimmen. Die Schule in Seefeld stand nicht mehr auf der Liste. Einige Zeitungen schrieben, dass der Minister nun zurücktreten muss, weil er seine Meinung geändert hat. Aylin versteht das nicht. „Wer zuhört und danach anders denkt, hat doch alles richtig gemacht“, sagt sie. Sie ist inzwischen im dritten Jahr. Eine Bürgerin aus dem Nachbardorf hat sie neulich gefragt, ob sie später in die Politik gehen will. „Erst werde ich Elektrikerin“, hat Aylin geantwortet. „Danach sehen wir, wo das Licht nicht funktioniert.“',
    questions: [
      ReadingChoice(
        question: 'Warum schrieb die Klasse einen Brief?',
        options: [
          'Ihre Schule sollte geschlossen werden.',
          'Sie wollte mehr Ferien.',
          'Sie suchte Ausbildungsplätze.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was stand auch im Brief, weil Jonas es wollte?',
        options: [
          'dass die Klasse gut kocht',
          'dass einer den Plan richtig findet',
          'dass der Bus zu teuer ist',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was passierte, nachdem Aylin die Zeitung angerufen hatte?',
        options: [
          'Viele Leute interessierten sich für die Schule.',
          'Die Schule wurde sofort geschlossen.',
          'Der Brief ging verloren.',
        ],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Wie endete die Geschichte für die Schule?',
        options: [
          'Sie zieht in eine andere Stadt.',
          'Sie wird eine Ganztagsschule.',
          'Sie bleibt offen.',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Der Minister blieb nur zwanzig Minuten.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Aylin findet es gut, wenn jemand seine Meinung ändert.',
        answer: true,
      ),
    ],
  ),
];
