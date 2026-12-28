import '../../models/reading.dart';

/// نصوص B1 القصيرة (إعلانات، رسائل، لوحات، مواعيد… كيف قراءة امتحان B1): مع
/// الـ20 الأوائل في `b1_readings.dart`، نص لكل نهار من الـ84 متاع المستوى
/// (`docs/daily_content_plan.md`). محتوى أصلي، والأسماء والأماكن خيالية.

const b1Reading21 = ReadingPassage(
  id: 'b1-reading-21',
  levelCode: 'B1',
  afterLessonId: 'b1-01-past-regular',
  title: 'Die Schaukel am See',
  titleTranslation: 'الأرجوحة عند البحيرة',
  text:
      'Als ich acht war, verbrachten wir jeden Sommer an einem kleinen See. '
      'An einem alten Baum hing eine Schaukel, und wir Kinder spielten dort bis zum Abend.\n\n'
      'Einmal sprang mein Bruder mit allen Kleidern ins Wasser. '
      'Ich lachte so laut, dass unsere Mutter kam. '
      'Sie wollte uns bestrafen, aber dann holte sie nur trockene Sachen und kochte Tee.\n\n'
      'Letztes Jahr fuhr ich mit meiner Tochter wieder an den See. '
      'Der Baum stand noch da, die Schaukel nicht mehr. '
      'Meine Tochter war enttäuscht. '
      'Also kauften wir ein Seil und ein Brett. '
      'Jetzt hängt dort wieder eine Schaukel.',
  questions: [
    ReadingChoice(
      question: 'Warum kam die Mutter zum See?',
      options: [
        'Sie hörte das Lachen.',
        'Sie wollte schwimmen.',
        'Das Essen war fertig.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was war letztes Jahr anders als früher?',
      options: [
        'Der Baum war weg.',
        'Die Schaukel fehlte.',
        'Der See war trocken.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Mutter hat die Kinder am Ende bestraft.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement:
          'Die Schreiberin und ihre Tochter haben eine neue Schaukel gebaut.',
      answer: true,
    ),
  ],
);

const b1Reading22 = ReadingPassage(
  id: 'b1-reading-22',
  levelCode: 'B1',
  afterLessonId: 'b1-01-past-regular',
  title: 'Strenge Eltern, gute Eltern?',
  titleTranslation: 'أهل صارمون، أهل جيدون؟',
  text:
      'Frage der Woche: Waren deine Eltern streng?\n\n'
      'Tobias, 41: Sehr! '
      'Um acht mussten wir im Bett sein, und beim Essen durfte niemand sprechen. '
      'Ein Lob hörte ich nie. '
      'Mit meinen Söhnen rede ich viel, und ich lobe sie oft.\n\n'
      'Samira, 29: Meine Mutter arbeitete den ganzen Tag, deshalb war meistens Oma da. '
      'Sie konnte uns herrlich verwöhnen. '
      'Aber lügen durften wir nicht, da war sie streng.\n\n'
      'Helga, 67: Mein Vater war Lehrer und wollte aus uns brave Kinder machen. '
      'Bei mir klappte das nicht. '
      'In der Pubertät ging ich heimlich tanzen. '
      'Er wusste es und sagte nichts. '
      'Das erfuhr ich erst später.',
  questions: [
    ReadingChoice(
      question: 'Was macht Tobias anders als seine Eltern?',
      options: [
        'Er schickt die Kinder früher ins Bett.',
        'Er ist strenger.',
        'Er lobt seine Kinder.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was war Samiras Oma wichtig?',
      options: [
        'dass die Kinder die Wahrheit sagten',
        'dass die Kinder früh schliefen',
        'dass die Kinder beim Essen still waren',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Helgas Vater wusste, dass sie tanzen ging.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Samiras Mutter war immer zu Hause.',
      answer: false,
    ),
  ],
);

const b1Reading23 = ReadingPassage(
  id: 'b1-reading-23',
  levelCode: 'B1',
  afterLessonId: 'b1-02-past-irregular',
  title: 'Märchenstunde in der Bibliothek',
  titleTranslation: 'ساعة الحكايات في المكتبة',
  text:
      'Jeden Samstag um 15 Uhr erzählt Frau Demir in unserer Bibliothek ein Märchen. '
      'Im Oktober kommen die Geschichten aus vier Ländern.\n\n'
      '4. '
      'Oktober: Der faule Riese (Norwegen)\n\n'
      '11. '
      'Oktober: Die Prinzessin und der Fischer (Tunesien)\n\n'
      '18. '
      'Oktober: Sieben Zwerge und ein Drache (Deutschland)\n\n'
      '25. '
      'Oktober: Der König ohne Schuhe (Türkei)\n\n'
      'Die Veranstaltung ist für Kinder von fünf bis neun Jahren. '
      'Kleine Geschwister dürfen in Begleitung mitkommen. '
      'Der Eintritt ist frei, aber bitte melden Sie Ihr Kind bis Freitagmittag an, denn wir haben nur 25 Plätze. '
      'Am 25. '
      'Oktober dürfen alle Kinder verkleidet kommen. '
      'Die schönste Hexe bekommt ein Buch!',
  questions: [
    ReadingChoice(
      question: 'An welchem Tag hört man ein Märchen aus Tunesien?',
      options: ['am 4. Oktober', 'am 11. Oktober', 'am 25. Oktober'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was muss man vorher machen?',
      options: ['eine Karte kaufen', 'ein Buch lesen', 'das Kind anmelden'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die Veranstaltung kostet nichts.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Kinder sollen jedes Mal verkleidet kommen.',
      answer: false,
    ),
  ],
);

const b1Reading24 = ReadingPassage(
  id: 'b1-reading-24',
  levelCode: 'B1',
  afterLessonId: 'b1-03-past-mixed',
  title: 'Eine Idee im Badezimmer',
  titleTranslation: 'فكرة في الحمّام',
  text:
      'Die besten Ideen kommen oft dann, wenn man nicht arbeitet. '
      'So war es auch bei der Forscherin Lene Brandt.\n\n'
      'Drei Jahre lang suchte sie nach einem Mittel gegen Kopfschmerzen. '
      'Im Labor klappte nichts. '
      'Eines Abends lag sie in der Badewanne und dachte an ihren Urlaub. '
      'Da hatte sie plötzlich die Lösung. '
      'Sie lief im Bademantel zum Schreibtisch und schrieb bis zum Morgen.\n\n'
      'Ein Jahr später veröffentlichte sie ihre Arbeit und bekam dafür eine Auszeichnung. '
      '„Ich danke meinen Kollegen“, sagte sie bei der Feier, „und natürlich meiner Badewanne.“',
  questions: [
    ReadingChoice(
      question: 'Wann hatte Lene Brandt die Lösung?',
      options: ['im Labor', 'im Urlaub', 'beim Baden'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was machte sie in dieser Nacht?',
      options: ['Sie schrieb.', 'Sie schlief.', 'Sie feierte.'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Sie suchte die Lösung nur ein paar Wochen lang.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Für ihre Arbeit wurde sie später geehrt.',
      answer: true,
    ),
  ],
);

const b1Reading25 = ReadingPassage(
  id: 'b1-reading-25',
  levelCode: 'B1',
  afterLessonId: 'b1-04-past-perfect',
  title: 'Unfall an der Kreuzung',
  titleTranslation: 'حادث عند التقاطع',
  text:
      'Neustadt. '
      'Am Montagmorgen gab es an der Kreuzung beim Bahnhof einen Zusammenstoß. '
      'Ein 52-jähriger Autofahrer hatte eine rote Ampel nicht gesehen. '
      'Er konnte nicht rechtzeitig bremsen und fuhr gegen einen Lieferwagen.\n\n'
      'Der Lieferwagen hatte Eier und Milch geladen. '
      'Danach war die Straße so glatt, dass zwei Fußgänger ausrutschten. '
      'Zum Glück wurde niemand schwer verletzt. '
      'Der Sachschaden beträgt etwa 9000 Euro.\n\n'
      'Die Polizei sucht noch Augenzeugen. '
      'Wer hat den Sturz oder den Zusammenstoß gesehen? '
      'Bitte melden Sie sich unter 0555 12 340.',
  questions: [
    ReadingChoice(
      question: 'Was war die Ursache des Unfalls?',
      options: [
        'Die Straße war glatt.',
        'Ein Fahrer hat die rote Ampel nicht gesehen.',
        'Ein Lieferwagen hat zu spät gebremst.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum sind zwei Fußgänger ausgerutscht?',
      options: [
        'Eier und Milch lagen auf der Straße.',
        'Es hatte geregnet.',
        'Sie waren zu schnell.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Mehrere Menschen wurden schwer verletzt.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Polizei möchte mit Augenzeugen sprechen.',
      answer: true,
    ),
  ],
);

const b1Reading26 = ReadingPassage(
  id: 'b1-reading-26',
  levelCode: 'B1',
  afterLessonId: 'b1-05-time-clauses',
  title: 'Mein erstes Jahr in Deutschland',
  titleTranslation: 'سنتي الأولى في ألمانيا',
  text:
      'Bevor ich nach Deutschland kam, dachte ich: In drei Monaten spreche ich perfekt Deutsch. '
      'Das war ein bisschen optimistisch!\n\n'
      'Anfangs war alles ungewohnt: die ruhigen Sonntage, das kalte Abendessen und die vielen Termine. '
      'Nachdem ich zweimal ohne Einladung bei Nachbarn geklingelt hatte, verstand ich: Hier ruft man vorher an.\n\n'
      'Allmählich lebte ich mich ein. '
      'Seitdem ich im Chor singe, habe ich auch Freunde. '
      'Mittlerweile esse ich abends gern Brot, und wenn jemand zehn Minuten zu spät kommt, schaue ich auf die Uhr. '
      'Meine Schwester sagt am Telefon: „Du bist ja schon ganz deutsch!“ '
      '– Rania',
  questions: [
    ReadingChoice(
      question: 'Was hat Rania bei den Nachbarn gelernt?',
      options: [
        'Man soll leise sein.',
        'Man meldet sich vorher an.',
        'Man bringt etwas mit.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wo hat sie Freunde gefunden?',
      options: ['im Deutschkurs', 'bei der Arbeit', 'im Chor'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Am Anfang fand sie die Sonntage zu laut.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Heute ist ihr Pünktlichkeit wichtig.',
      answer: true,
    ),
  ],
);

const b1Reading27 = ReadingPassage(
  id: 'b1-reading-27',
  levelCode: 'B1',
  afterLessonId: 'b1-05-time-clauses',
  title: 'Tipps für den Start',
  titleTranslation: 'نصائح للبداية',
  text:
      'Neu in der Stadt? '
      'Diese Tipps helfen Ihnen!\n\n'
      'Vor der Einreise: Lassen Sie wichtige Papiere übersetzen, bevor Sie losfahren. '
      'Das ist zu Hause oft billiger.\n\n'
      'In der ersten Woche: Melden Sie Ihre Adresse beim Amt an. '
      'Machen Sie den Termin im Internet, sonst warten Sie lange.\n\n'
      'Im ersten Monat: Eröffnen Sie ein Konto und suchen Sie einen Sprachkurs. '
      'Fragen Sie auch Ihre Nachbarn, sie kennen die Gegend am besten.\n\n'
      'Und die Sehnsucht nach zu Hause? '
      'Die ist normal. '
      'Vielen hilft es, etwas Vertrautes zu kochen und Gäste einzuladen. '
      'Haben Sie Geduld: Jede Umstellung braucht Zeit.',
  questions: [
    ReadingChoice(
      question: 'Was soll man noch zu Hause erledigen?',
      options: [
        'ein Konto eröffnen',
        'Papiere übersetzen lassen',
        'einen Termin beim Amt machen',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hilft vielen gegen die Sehnsucht?',
      options: [
        'vertrautes Essen und Gäste',
        'lange schlafen',
        'eine Reise nach Hause',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Ohne Termin geht es beim Amt schneller.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Nachbarn kennen die Gegend gut.',
      answer: true,
    ),
  ],
);

const b1Reading28 = ReadingPassage(
  id: 'b1-reading-28',
  levelCode: 'B1',
  afterLessonId: 'b1-06-genitive',
  title: 'Der Ring der Urgroßmutter',
  titleTranslation: 'خاتم أمّ الجدّة',
  text:
      'Nach dem Tod meiner Urgroßmutter fanden wir in ihrem Schrank eine kleine Kiste. '
      'Darin lagen ein Ring, ein altes Familienfoto und ein Brief.\n\n'
      'In dem Brief stand: „Der Ring gehört nicht mir. '
      'Er ist der Besitz meiner Freundin Clara. '
      'Sie gab ihn mir vor ihrer Reise nach Amerika und kam nie zurück.“\n\n'
      'Mein Bruder suchte im Internet nach Claras Nachkommen. '
      'Nach acht Monaten fand er ihren Enkel in Chicago. '
      'Wir schickten ihm das Erbstück mit der Post. '
      'Im Sommer besucht er uns. '
      'Er bringt das Foto seiner Großmutter mit. '
      'Wir sind nicht verwandt, aber es fühlt sich so an.',
  questions: [
    ReadingChoice(
      question: 'Wem gehörte der Ring?',
      options: ['der Urgroßmutter', 'Clara', 'dem Bruder'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wo lebt Claras Enkel?',
      options: ['in Deutschland', 'in den USA', 'Das weiß niemand.'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Der Bruder fand den Enkel nach wenigen Tagen.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Der Enkel kommt zu Besuch.', answer: true),
  ],
);

const b1Reading29 = ReadingPassage(
  id: 'b1-reading-29',
  levelCode: 'B1',
  afterLessonId: 'b1-07-genitive-prepositions',
  title: 'Durchsage am Bahnsteig',
  titleTranslation: 'إعلان على الرصيف',
  text:
      'Information für alle Fahrgäste nach Kassel:\n\n'
      'Wegen des Schneefalls in der letzten Nacht fährt der Zug um 8:14 Uhr heute nicht. '
      'Aufgrund einer Signalstörung kommt es auch bei anderen Zügen zu Verzögerungen von voraussichtlich 40 Minuten.\n\n'
      'Ein Ersatzbus steht vor dem Haupteingang. '
      'Er fährt um 8:45 Uhr und hält in allen Orten. '
      'Während der Fahrt gibt es trotz des Wetters heißen Tee, denn die Heizung im Bus ist leider kaputt.\n\n'
      'Fahrkarten gelten auch im Bus. '
      'Fragen zur Weiterfahrt beantworten unsere Mitarbeiter am Schalter 3. '
      'Wir bitten um Verständnis.',
  questions: [
    ReadingChoice(
      question: 'Warum fährt der Zug um 8:14 Uhr nicht?',
      options: [
        'Der Lokführer ist krank.',
        'Die Heizung ist kaputt.',
        'Es hat stark geschneit.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was gilt für den Ersatzbus?',
      options: [
        'Man braucht keine neue Fahrkarte.',
        'Er fährt direkt nach Kassel.',
        'Er wartet hinter dem Bahnhof.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Im Bus ist es wahrscheinlich kalt.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Alle anderen Züge sind pünktlich.',
      answer: false,
    ),
  ],
);

const b1Reading30 = ReadingPassage(
  id: 'b1-reading-30',
  levelCode: 'B1',
  afterLessonId: 'b1-08-n-declension',
  title: 'Ein Tag mit dem Architekten',
  titleTranslation: 'يوم مع المهندس المعماري',
  text:
      'Meryem macht ein Praktikum bei einem Architekten. '
      'In ihrem Bericht schreibt sie:\n\n'
      'Ich dachte, ein Architekt zeichnet den ganzen Tag. '
      'Das ist nicht so! '
      'Um acht waren wir schon auf der Baustelle. '
      'Dort sprach Herr Vogt mit einem Experten für Holz und mit einem wütenden Nachbarn. '
      'Dem Nachbarn war es zu laut.\n\n'
      'Mittags trafen wir einen Kunden, einen Bauern aus der Gegend. '
      'Er wünscht sich ein Haus, in dem auch seine zwölf Katzen Platz haben. '
      'Erst am Nachmittag saßen wir am Computer.\n\n'
      'Mein Gedanke am Abend: Man muss bei diesem Beruf vor allem gut zuhören können.',
  questions: [
    ReadingChoice(
      question: 'Was überraschte Meryem?',
      options: [
        'Ein Architekt zeichnet weniger, als sie dachte.',
        'Die Arbeit beginnt sehr spät.',
        'Herr Vogt arbeitet allein.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was ist für den Bauern wichtig?',
      options: [
        'ein großer Garten',
        'Platz für seine Tiere',
        'ein Haus aus Holz',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Der Nachbar war mit dem Lärm zufrieden.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Meryem findet Zuhören in diesem Beruf wichtig.',
      answer: true,
    ),
  ],
);

const b1Reading31 = ReadingPassage(
  id: 'b1-reading-31',
  levelCode: 'B1',
  afterLessonId: 'b1-09-adjective-endings',
  title: 'Mitbewohner gesucht',
  titleTranslation: 'نبحث عن رفيق سكن',
  text:
      'Wir sind Paul (chaotisch, aber humorvoll) und Yasmin (ordentlich, meistens gelassen). '
      'Unser Zimmer im vierten Stock ist ab Mai frei: 14 Quadratmeter, 380 Euro warm.\n\n'
      'Was wir suchen? '
      'Einen Menschen, der gesellig ist, aber auch mal die Tür zumachen kann. '
      'Du musst nicht perfekt sein. '
      'Zu empfindlich solltest du aber auch nicht sein, denn Paul singt unter der Dusche.\n\n'
      'Wir kochen jeden Sonntag zusammen. '
      'Wer launisch ist, bekommt zuerst einen Kaffee und dann den Abwasch.\n\n'
      'Schreib uns drei Sätze über dich, bitte ehrlich und nicht zu bescheiden!',
  questions: [
    ReadingChoice(
      question: 'Was für einen Menschen suchen Paul und Yasmin?',
      options: [
        'einen sehr ordentlichen',
        'einen geselligen',
        'einen perfekten Koch',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was machen die beiden jeden Sonntag?',
      options: [
        'Sie kochen gemeinsam.',
        'Sie putzen die Wohnung.',
        'Sie singen im Chor.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Das Zimmer ist sofort frei.', answer: false),
    ReadingTrueFalse(
      statement: 'Paul ist nicht so ordentlich wie Yasmin.',
      answer: true,
    ),
  ],
);

const b1Reading32 = ReadingPassage(
  id: 'b1-reading-32',
  levelCode: 'B1',
  afterLessonId: 'b1-10-genitive-or-von',
  title: 'Die Burg über dem Fluss',
  titleTranslation: 'القلعة فوق النهر',
  text:
      'Willkommen auf Burg Falkenau! '
      'Der Turm und die dicke Mauer stammen aus dem Mittelalter. '
      'Im 17. '
      'Jahrhundert wurde ein Teil der Burg in einem Krieg zerstört. '
      'Lange Zeit war sie nur eine Ruine.\n\n'
      'Vor vierzig Jahren gründeten Einwohner des Dorfes einen Verein und begannen mit dem Wiederaufbau. '
      'Heute ist die Burg das Wahrzeichen der Region.\n\n'
      'Öffnungszeiten: April bis Oktober täglich von 10 bis 18 Uhr, im Winter nur am Wochenende. '
      'Führungen beginnen am Brunnen, immer um 11 und um 15 Uhr. '
      'Achtung: Die Treppe im Turm ist eng und hat 212 Stufen!',
  questions: [
    ReadingChoice(
      question: 'Wer hat die Burg wieder aufgebaut?',
      options: ['der König', 'Menschen aus dem Dorf', 'eine große Firma'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wann ist die Burg im Januar geöffnet?',
      options: ['jeden Tag', 'gar nicht', 'am Samstag und am Sonntag'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die Führungen beginnen im Turm.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Ein Teil der Burg wurde im Krieg zerstört.',
      answer: true,
    ),
  ],
);

const b1Reading33 = ReadingPassage(
  id: 'b1-reading-33',
  levelCode: 'B1',
  afterLessonId: 'b1-11-passive-present',
  title: 'Wie kommt die Schokolade ins Regal?',
  titleTranslation: 'كيف تصل الشوكولاتة إلى الرفّ؟',
  text:
      'In unserer kleinen Fabrik wird jeden Tag eine Tonne Schokolade hergestellt. '
      'Der wichtigste Rohstoff ist Kakao. '
      'Er wird mit dem Schiff nach Hamburg transportiert und dann bei uns verarbeitet.\n\n'
      'Zuerst werden die Bohnen geröstet und gemahlen. '
      'Danach kommen Zucker und Milch dazu. '
      'Die Masse wird viele Stunden gerührt, das macht sie weich. '
      'Am Fließband füllt ein Roboter die Formen. '
      'Verpackt wird die Ware aber noch von Hand.\n\n'
      '„Eine Maschine macht keine schönen Schleifen“, sagt der Hersteller Emil Kern. '
      'Nach der Führung darf jeder Gast probieren, so viel er will.',
  questions: [
    ReadingChoice(
      question: 'Was macht der Roboter?',
      options: [
        'Er verpackt die Schokolade.',
        'Er füllt die Formen.',
        'Er rührt die Masse.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum wird die Masse so lange gerührt?',
      options: [
        'damit sie weich wird',
        'damit sie süß wird',
        'damit sie kalt wird',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Kakao kommt mit dem Flugzeug.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Besucher dürfen Schokolade essen.',
      answer: true,
    ),
  ],
);

const b1Reading34 = ReadingPassage(
  id: 'b1-reading-34',
  levelCode: 'B1',
  afterLessonId: 'b1-12-passive-past',
  title: 'Einbrecher ruft die Polizei',
  titleTranslation: 'لصّ يتّصل بالشرطة',
  text:
      'Bergheim. '
      'In der Nacht zum Sonntag brach ein Mann in ein Sportgeschäft ein. '
      'Durch ein kleines Fenster im Keller kam er hinein, aber nicht mehr hinaus: Er hatte im Geschäft drei Jacken übereinander angezogen und blieb im Fenster stecken.\n\n'
      'Nach zwei Stunden rief der Einbrecher selbst die Polizei. '
      '„Bitte kommen Sie schnell, mir ist heiß“, sagte er am Telefon. '
      'Der 28-Jährige wurde befreit und danach festgenommen.\n\n'
      'Die Polizei ermittelt jetzt, ob er auch für einen Diebstahl im Mai verantwortlich ist. '
      'Das Fenster wurde inzwischen repariert.',
  questions: [
    ReadingChoice(
      question: 'Warum kam der Mann nicht mehr hinaus?',
      options: [
        'Die Tür war zu.',
        'Die Polizei stand vor dem Haus.',
        'Er hatte zu viele Jacken an.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Wer rief die Polizei?',
      options: ['der Täter', 'ein Nachbar', 'der Verkäufer'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Mann wurde nach der Befreiung nach Hause geschickt.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Vielleicht hat er auch im Mai etwas gestohlen.',
      answer: true,
    ),
  ],
);

const b1Reading35 = ReadingPassage(
  id: 'b1-reading-35',
  levelCode: 'B1',
  afterLessonId: 'b1-12-passive-past',
  title: 'Die Zeugin mit den Blumen',
  titleTranslation: 'الشاهدة ومعها الأزهار',
  text:
      'Nach einem Überfall auf einen Kiosk in der Gartenstraße sucht die Polizei eine Frau. '
      'Sie ist ungefähr 60 Jahre alt, trug einen gelben Mantel und hatte einen großen Strauß Blumen dabei.\n\n'
      'Achtung: Die Frau ist nicht die Täterin! '
      'Sie hat dem Opfer geholfen und den Dieb mit ihren Blumen vertrieben. '
      'Danach ging sie einfach weiter, ohne ihren Namen zu nennen.\n\n'
      'Der Besitzer des Kiosks möchte sich bei ihr bedanken. '
      'Auch für die Ermittlung ist sie wichtig, denn sie hat das Gesicht des Täters gesehen. '
      'Bitte melden Sie sich bei der Polizei in Neustadt.',
  questions: [
    ReadingChoice(
      question: 'Warum sucht die Polizei die Frau?',
      options: [
        'Sie hat den Täter gesehen.',
        'Sie hat den Kiosk überfallen.',
        'Sie hat etwas verloren.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was machte die Frau mit den Blumen?',
      options: [
        'Sie schenkte sie dem Opfer.',
        'Sie verjagte damit den Dieb.',
        'Sie kaufte sie am Kiosk.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Frau hat der Polizei ihren Namen gesagt.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Mann vom Kiosk will ihr danken.',
      answer: true,
    ),
  ],
);

const b1Reading36 = ReadingPassage(
  id: 'b1-reading-36',
  levelCode: 'B1',
  afterLessonId: 'b1-13-passive-modal',
  title: 'Regeln im Schwimmbad',
  titleTranslation: 'قواعد المسبح',
  text:
      'Liebe Gäste, damit sich alle wohlfühlen, müssen einige Vorschriften eingehalten werden:\n\n'
      'Vor dem Schwimmen wird geduscht. '
      'Kinder unter acht Jahren dürfen nur mit ihren Eltern ins Wasser. '
      'Vom Rand springen ist nicht erlaubt, dafür haben wir den Sprungturm.\n\n'
      'Im ganzen Gebäude gilt ein Rauchverbot. '
      'Fotos dürfen nur mit einer Genehmigung gemacht werden. '
      'Essen ist auf der Wiese und im Café zulässig, nicht aber am Becken.\n\n'
      'Bei einem Verstoß kann unser Personal Sie nach Hause schicken. '
      'Das Eintrittsgeld wird dann nicht zurückgezahlt. '
      'Wir wünschen Ihnen viel Spaß!',
  questions: [
    ReadingChoice(
      question: 'Wo darf man essen?',
      options: ['am Becken', 'auf der Wiese', 'in der Dusche'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was passiert, wenn man die Regeln nicht beachtet?',
      options: [
        'Man muss ein Bußgeld bezahlen.',
        'Man bekommt das Geld zurück.',
        'Man muss das Schwimmbad vielleicht verlassen.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Ein siebenjähriges Kind darf allein schwimmen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Zum Fotografieren braucht man eine Erlaubnis.',
      answer: true,
    ),
  ],
);

const b1Reading37 = ReadingPassage(
  id: 'b1-reading-37',
  levelCode: 'B1',
  afterLessonId: 'b1-14-state-passive',
  title: 'Hilfe, meine Tapete fällt runter!',
  titleTranslation: 'النجدة، ورق جدراني يسقط!',
  text:
      'Frage von Heimwerker_Leo: Ich habe am Wochenende mein Schlafzimmer tapeziert. '
      'Heute Morgen lag eine Tapete auf meinem Bett, mit mir darunter! '
      'Was habe ich falsch gemacht?\n\n'
      'Antwort von Renate: Ist die alte Farbe entfernt? '
      'Auf einer glatten Wand hält der Kleber nicht. '
      'Außerdem müssen Löcher zuerst gespachtelt sein.\n\n'
      'Antwort von MalerMax: War das Fenster offen? '
      'Nach dem Tapezieren müssen Fenster und Türen einen Tag lang geschlossen sein, sonst trocknet alles zu schnell.\n\n'
      'Leo: Oh. '
      'Das Fenster war die ganze Nacht offen. '
      'Danke! '
      'Ich fahre jetzt in den Baumarkt.',
  questions: [
    ReadingChoice(
      question: 'Was war wahrscheinlich Leos Fehler?',
      options: [
        'Er hat nachts das Fenster geöffnet.',
        'Er hat zu viel Kleber genommen.',
        'Er hat die falsche Farbe gekauft.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was soll man laut Renate vorher tun?',
      options: [
        'die Türen schließen',
        'die alte Farbe entfernen',
        'ein Bild aufhängen',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Leo wurde von der Tapete im Schlaf überrascht.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Leo ruft jetzt einen Freund an.',
      answer: false,
    ),
  ],
);

const b1Reading38 = ReadingPassage(
  id: 'b1-reading-38',
  levelCode: 'B1',
  afterLessonId: 'b1-14-state-passive',
  title: 'Das Reparaturcafé',
  titleTranslation: 'مقهى التصليح',
  text:
      'Der Toaster ist kaputt? '
      'Das Radio bleibt still? '
      'Nicht wegwerfen! '
      'Im Reparaturcafé in der Mozartstraße helfen Ihnen Heimwerker aus dem Viertel. '
      'Zange, Säge und Schraubenzieher sind vorhanden, Ersatzteile bringen Sie bitte selbst mit.\n\n'
      'Wir reparieren nicht für Sie, sondern mit Ihnen. '
      'So lernen Sie etwas und können den nächsten Schaden allein ausbessern.\n\n'
      'Geöffnet ist jeden ersten Samstag im Monat von 10 bis 16 Uhr. '
      'Die Hilfe ist kostenlos, über eine kleine Spende freuen wir uns. '
      'Große Maschinen wie Waschmaschinen nehmen wir leider nicht an. '
      'Kaffee und Kuchen gibt es auch!',
  questions: [
    ReadingChoice(
      question: 'Was muss man mitbringen?',
      options: ['Werkzeug', 'Ersatzteile', 'Kuchen'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was ist das Besondere am Reparaturcafé?',
      options: [
        'Man repariert zusammen.',
        'Es ist jeden Tag offen.',
        'Man kann dort Werkzeug kaufen.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Auch Waschmaschinen werden dort repariert.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Die Hilfe kostet nichts.', answer: true),
  ],
);

const b1Reading39 = ReadingPassage(
  id: 'b1-reading-39',
  levelCode: 'B1',
  afterLessonId: 'b1-15-passive-processes',
  title: 'Welcher Müll wohin?',
  titleTranslation: 'أي نفايات توضع أين؟',
  text:
      'Liebe Mieter,\n\n'
      'leider wird der Müll in unserem Haus oft falsch sortiert. '
      'Die Firma hat die gelbe Tonne deshalb zweimal nicht geleert. '
      'Bitte beachten Sie:\n\n'
      'Altpapier gehört in die blaue Tonne, Kartons bitte klein machen. '
      'Altglas kommt in den Container an der Ecke, aber nicht nach 20 Uhr, denn die Flaschen sind laut. '
      'Flaschen mit Pfand bringen Sie zurück in den Supermarkt.\n\n'
      'Sperrmüll, zum Beispiel alte Möbel, wird nur mit Termin abgeholt. '
      'Das Sofa im Hof steht dort seit drei Wochen. '
      'Wem gehört es? '
      'Inzwischen schläft dort eine Katze.\n\n'
      'Ihre Hausverwaltung',
  questions: [
    ReadingChoice(
      question: 'Warum wurde die gelbe Tonne nicht geleert?',
      options: [
        'Sie war kaputt.',
        'Es war falscher Müll darin.',
        'Die Firma hatte Urlaub.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wann darf man kein Altglas wegbringen?',
      options: ['am späten Abend', 'am Vormittag', 'am Mittag'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Für Sperrmüll braucht man einen Termin.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Das Sofa im Hof gehört der Hausverwaltung.',
      answer: false,
    ),
  ],
);

const b1Reading40 = ReadingPassage(
  id: 'b1-reading-40',
  levelCode: 'B1',
  afterLessonId: 'b1-16-obwohl',
  title: 'Der letzte Platz',
  titleTranslation: 'المركز الأخير',
  text:
      'Obwohl Farid beim Stadtlauf als Letzter ins Ziel kam, klatschten die Leute für ihn am längsten. '
      'Warum?\n\n'
      'Bei Kilometer sechs sah er am Straßenrand einen Gegner, der nicht mehr weiterlaufen konnte. '
      'Der Mann hatte starke Schmerzen im Bein. '
      'Farid blieb stehen, half ihm beim Dehnen und gab ihm Wasser. '
      'Dann gingen die beiden langsam zusammen weiter.\n\n'
      'Seine Bestzeit konnte Farid natürlich vergessen. '
      'Eine Medaille gab es auch nicht. '
      '„Das macht nichts“, sagte er im Ziel. '
      '„Pokale stehen im Regal und werden staubig. '
      'Einen neuen Freund kann ich anrufen.“',
  questions: [
    ReadingChoice(
      question: 'Warum war Farid so langsam?',
      options: [
        'Er hatte Muskelkater.',
        'Er half einem anderen Läufer.',
        'Er hatte sich verlaufen.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was ist Farid wichtiger als ein Pokal?',
      options: ['ein neuer Freund', 'eine Medaille', 'seine Bestzeit'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Farid gewann den Wettkampf.', answer: false),
    ReadingTrueFalse(
      statement: 'Der andere Läufer hatte Schmerzen im Bein.',
      answer: true,
    ),
  ],
);

const b1Reading41 = ReadingPassage(
  id: 'b1-reading-41',
  levelCode: 'B1',
  afterLessonId: 'b1-17-purpose',
  title: 'Referat in letzter Minute',
  titleTranslation: 'عرض في آخر دقيقة',
  text:
      'Liebe Kommilitonen,\n\n'
      'ich brauche eure Hilfe! '
      'Am Donnerstag muss ich im Seminar von Professor Lindner ein Referat halten, aber seit gestern habe ich keine Stimme mehr. '
      'Der Arzt sagt, dass ich drei Tage lang nicht sprechen darf.\n\n'
      'Wer könnte mit mir tauschen? '
      'Ich habe den Termin am 14. '
      'Juni frei, damit wäre auch der Dozent einverstanden. '
      'Das Thema dürft ihr behalten.\n\n'
      'Als Dank koche ich für euch oder lese eure nächste Hausarbeit. '
      'Bitte schreibt mir und ruft nicht an, denn ich kann leider nur flüstern.\n\n'
      'Viele Grüße\n\n'
      'Nadja',
  questions: [
    ReadingChoice(
      question: 'Warum kann Nadja am Donnerstag kein Referat halten?',
      options: [
        'Sie ist verreist.',
        'Sie ist nicht fertig.',
        'Sie kann nicht sprechen.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was sucht sie?',
      options: [
        'jemanden, der den Termin tauscht',
        'ein neues Thema',
        'einen anderen Dozenten',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Man soll sie schnell anrufen.', answer: false),
    ReadingTrueFalse(
      statement: 'Sie bietet als Dank ein Essen an.',
      answer: true,
    ),
  ],
);

const b1Reading42 = ReadingPassage(
  id: 'b1-reading-42',
  levelCode: 'B1',
  afterLessonId: 'b1-17-purpose',
  title: 'Studieren mit fünfzig',
  titleTranslation: 'الدراسة في الخمسين',
  text:
      'Im Hörsaal ist Gisela Horn die Älteste, sogar älter als der Professor. '
      'Mit 51 hat sie sich an der Hochschule eingeschrieben, um Geschichte zu studieren.\n\n'
      '„Nach der Schule musste ich sofort Geld verdienen“, erzählt sie. '
      '„Jetzt sind meine Kinder groß, und ich habe Zeit.“ '
      'Am Vormittag besucht sie die Vorlesung, nachmittags arbeitet sie in einer Apotheke.\n\n'
      'Die jungen Kommilitonen helfen ihr am Computer. '
      'Dafür bringt sie ihnen selbst gebackenen Kuchen mit. '
      'Ein Stipendium bekommt sie in ihrem Alter nicht mehr. '
      'Aber den Bachelor will sie schaffen, „und danach vielleicht noch den Master“.',
  questions: [
    ReadingChoice(
      question: 'Warum studierte Gisela nicht früher?',
      options: [
        'Sie musste arbeiten.',
        'Sie hatte schlechte Noten.',
        'Sie wollte nicht.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wobei helfen ihr die jungen Studenten?',
      options: ['beim Backen', 'am Computer', 'in der Apotheke'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Gisela bekommt ein Stipendium.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Neben dem Studium arbeitet sie.',
      answer: true,
    ),
  ],
);

const b1Reading43 = ReadingPassage(
  id: 'b1-reading-43',
  levelCode: 'B1',
  afterLessonId: 'b1-18-ohne-statt',
  title: 'Reklamation: ein linker Schuh',
  titleTranslation: 'شكوى: فردة حذاء يسرى',
  text:
      'Sehr geehrte Damen und Herren,\n\n'
      'am 3. '
      'März habe ich bei Ihnen Wanderschuhe für 89 Euro bestellt. '
      'Gestern kam das Paket. '
      'Leider waren darin zwei linke Schuhe. '
      'Statt mich zu freuen, stehe ich jetzt mit zwei linken Schuhen im Flur.\n\n'
      'Ich möchte die Ware reklamieren und bitte Sie um einen rechten Schuh in Größe 43 oder um die Erstattung des Kaufpreises. '
      'Die Rücksendung sollte für mich kostenlos sein, denn der Fehler liegt nicht bei mir.\n\n'
      'Eine Kopie des Kassenbons finden Sie unten. '
      'Bitte antworten Sie bis zum 20. '
      'März, da ich im April wandern möchte.\n\n'
      'Mit freundlichen Grüßen\n\n'
      'Walid Haddad',
  questions: [
    ReadingChoice(
      question: 'Was ist das Problem?',
      options: [
        'Die Schuhe sind zu klein.',
        'Beide Schuhe sind für den linken Fuß.',
        'Das Paket kam nicht an.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was ist für Walid auch eine Lösung?',
      options: [
        'ein Gutscheincode',
        'andere Wanderschuhe',
        'das Geld zurückbekommen',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Walid will für die Rücksendung nichts bezahlen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Schuhe hat er für den Winter gekauft.',
      answer: false,
    ),
  ],
);

const b1Reading44 = ReadingPassage(
  id: 'b1-reading-44',
  levelCode: 'B1',
  afterLessonId: 'b1-18-ohne-statt',
  title: 'Einen Monat nichts kaufen',
  titleTranslation: 'شهر بلا شراء',
  text:
      'Kann man einen Monat leben, ohne etwas Neues zu kaufen? '
      'Unsere Kollegin Ines hat es probiert. '
      'Erlaubt waren nur Lebensmittel und Medikamente.\n\n'
      '„In der ersten Woche war es leicht. '
      'In der zweiten ging mein Föhn kaputt. '
      'Statt einen neuen zu bestellen, fragte ich im Haus. '
      'Jetzt teile ich mir einen Föhn mit Frau Albers, und wir trinken dabei Kaffee.“\n\n'
      'Am Ende hatte Ines 240 Euro gespart. '
      '„Früher habe ich oft etwas bestellt, wenn ich schlechte Laune hatte. '
      'Fast alles davon war ein Fehlkauf. '
      'Der Konsum macht nur kurz glücklich.“ '
      'Macht sie weiter? '
      '„Ja, aber neue Socken brauche ich jetzt wirklich.“',
  questions: [
    ReadingChoice(
      question: 'Was durfte Ines kaufen?',
      options: ['Essen', 'Kleidung', 'Elektrogeräte'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was machte sie, als ihr Föhn kaputtging?',
      options: [
        'Sie kaufte einen neuen.',
        'Sie ließ ihn reparieren.',
        'Sie lieh sich einen bei der Nachbarin.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Früher kaufte sie oft, wenn sie schlecht gelaunt war.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'In diesem Monat hat sie kein Geld gespart.',
      answer: false,
    ),
  ],
);

const b1Reading45 = ReadingPassage(
  id: 'b1-reading-45',
  levelCode: 'B1',
  afterLessonId: 'b1-19-consequence',
  title: 'Energie sparen leicht gemacht',
  titleTranslation: 'توفير الطاقة بسهولة',
  text:
      'Die Stromrechnung wird immer höher? '
      'Mit diesen Tipps senken Sie Ihren Verbrauch:\n\n'
      'Drehen Sie die Heizkörper nachts herunter. '
      'Ein Grad weniger spart etwa sechs Prozent der Heizkosten.\n\n'
      'Lüften Sie kurz und kräftig, sodass die Wände warm bleiben. '
      'Ein Fenster, das den ganzen Tag gekippt ist, kostet viel Geld.\n\n'
      'Sparen Sie Strom, indem Sie den Stecker ziehen. '
      'Viele Fernseher verbrauchen auch dann Energie, wenn sie aus sind.\n\n'
      'Stellen Sie keine Möbel vor die Heizung. '
      'Und zum Schluss: Zu zweit unter einer Decke ist es am wärmsten, und das völlig kostenlos!',
  questions: [
    ReadingChoice(
      question: 'Wie soll man lüften?',
      options: [
        'den ganzen Tag ein bisschen',
        'kurz, aber mit weit offenem Fenster',
        'nur nachts',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was kostet Strom, obwohl es aus ist?',
      options: ['die Heizung', 'die Lampe', 'der Fernseher'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Möbel vor dem Heizkörper sind eine gute Idee.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Ein Grad weniger senkt die Heizkosten.',
      answer: true,
    ),
  ],
);

const b1Reading46 = ReadingPassage(
  id: 'b1-reading-46',
  levelCode: 'B1',
  afterLessonId: 'b1-20-two-part-connectors',
  title: 'Drei Tipps für den Abend',
  titleTranslation: 'ثلاثة اقتراحات للمساء',
  text:
      'Theater am Markt: „Der doppelte Onkel“, ein Theaterstück zum Lachen. '
      'Das Publikum darf sowohl singen als auch auf die Bühne kommen. '
      'Premiere am Freitag, 19:30 Uhr, danach täglich außer Montag. '
      'Karten ab 12 Euro.\n\n'
      'Stadthalle: Das Orchester der Musikschule spielt bekannte Melodien aus der Oper. '
      'Die Künstler sind zwar erst zwölf bis siebzehn Jahre alt, aber schon sehr gut. '
      'Samstag, 17 Uhr, Eintritt frei.\n\n'
      'Haus der Kunst: Lange Nacht der Gemälde. '
      'Man kann entweder allein durch die Säle gehen oder eine Führung mitmachen. '
      'Samstag bis Mitternacht, 8 Euro, Kinder zahlen nichts.',
  questions: [
    ReadingChoice(
      question: 'Wo kann man selbst mitmachen?',
      options: [
        'im Theater am Markt',
        'in der Stadthalle',
        'im Haus der Kunst',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Sie möchten am Samstagnachmittag etwas Kostenloses besuchen. Was passt?',
      options: ['das Theaterstück', 'das Konzert', 'die Führung'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Das Theaterstück wird auch am Montag gespielt.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Im Haus der Kunst muss man keine Führung machen.',
      answer: true,
    ),
  ],
);

const b1Reading47 = ReadingPassage(
  id: 'b1-reading-47',
  levelCode: 'B1',
  afterLessonId: 'b1-20-two-part-connectors',
  title: 'Mein Fehler auf der Bühne',
  titleTranslation: 'خطئي على خشبة المسرح',
  text:
      'Ich bin weder Schauspieler noch besonders mutig. '
      'Trotzdem habe ich bei unserer Theatergruppe mitgemacht. '
      'In der Aufführung hatte ich nur einen Satz: „Die Suppe ist kalt, mein König.“\n\n'
      'Bei der Premiere war der Saal voll. '
      'Ich ging auf die Bühne, sah das Publikum und sagte: „Der König ist kalt, meine Suppe!“\n\n'
      'Zuerst war es ganz still, dann lachten alle. '
      'Der König nahm eine Decke und sagte: „Dann bring mir einen warmen Tee.“ '
      'Es gab nicht nur Applaus, sondern auch Blumen. '
      'Seitdem sage ich den Satz immer falsch, denn das Publikum möchte es so.',
  questions: [
    ReadingChoice(
      question: 'Was passierte bei der Premiere?',
      options: [
        'Der Schreiber vergaß seinen Satz.',
        'Der Schreiber vertauschte zwei Wörter.',
        'Der König war krank.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie reagierte das Publikum?',
      options: ['Es ging nach Hause.', 'Es war böse.', 'Es lachte.'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Der Schreiber arbeitet als Schauspieler.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Heute sagt er den Satz mit Absicht falsch.',
      answer: true,
    ),
  ],
);

const b1Reading48 = ReadingPassage(
  id: 'b1-reading-48',
  levelCode: 'B1',
  afterLessonId: 'b1-21-je-desto',
  title: 'Was esse ich am besten vor dem Sport?',
  titleTranslation: 'ماذا آكل قبل الرياضة؟',
  text:
      'Dr. '
      'Weiß antwortet auf Ihre Fragen.\n\n'
      'Je länger Sie trainieren, desto wichtiger ist die richtige Portion vorher. '
      'Zwei Stunden vor dem Sport empfehle ich Kohlenhydrate, zum Beispiel Nudeln oder Reis. '
      'Fett ist ungünstig, weil es lange im Magen bleibt.\n\n'
      'Kurz vor dem Training reicht eine Banane. '
      'Von Rohkost und Hülsenfrüchten rate ich in dieser Zeit ab: Sie sind zwar gesund und voller Ballaststoffe, machen beim Laufen aber Bauchschmerzen.\n\n'
      'Nach dem Sport braucht der Körper Eiweiß, etwa aus Eiern oder Bohnen. '
      'Und wer nur zehn Minuten spazieren geht, braucht keinen Extra-Teller Nudeln!',
  questions: [
    ReadingChoice(
      question: 'Was soll man zwei Stunden vor dem Sport essen?',
      options: ['Nudeln oder Reis', 'Bohnen', 'etwas mit viel Fett'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Warum ist Rohkost kurz vor dem Laufen nicht gut?',
      options: [
        'Sie hat keine Nährstoffe.',
        'Man kann davon Bauchschmerzen bekommen.',
        'Sie macht müde.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Nach dem Training ist Eiweiß wichtig.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Auch vor einem kurzen Spaziergang braucht man viel Essen.',
      answer: false,
    ),
  ],
);

const b1Reading49 = ReadingPassage(
  id: 'b1-reading-49',
  levelCode: 'B1',
  afterLessonId: 'b1-22-verbs-prep-acc',
  title: 'Liebe auf 600 Kilometer',
  titleTranslation: 'حبّ على بعد 600 كيلومتر',
  text:
      'Seit vier Jahren führen Elif und Jan eine Fernbeziehung: Sie lebt in Kiel, er in München. '
      'Alle zwei Wochen sitzt einer von beiden sieben Stunden im Zug.\n\n'
      '„Am Anfang litt ich oft unter Eifersucht“, sagt Jan. '
      '„Heute weiß ich: Treue hat nichts mit Kilometern zu tun.“ '
      'Die beiden kochen jeden Freitag das gleiche Rezept und essen vor dem Computer zusammen.\n\n'
      'Im Mai wollte Jan Elif einen Heiratsantrag machen. '
      'Er fuhr heimlich nach Kiel. '
      'Aber sie war nicht da: Sie saß gerade im Zug nach München, mit einem Ring in der Tasche!',
  questions: [
    ReadingChoice(
      question: 'Was machen die beiden jeden Freitag?',
      options: [
        'Sie fahren mit dem Zug.',
        'Sie essen gemeinsam per Computer.',
        'Sie gehen ins Restaurant.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was passierte im Mai?',
      options: [
        'Beide wollten den gleichen Antrag machen.',
        'Jan verlor den Ring.',
        'Elif zog nach München.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Jan ist heute eifersüchtiger als früher.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Elif wusste nichts von Jans Reise.',
      answer: true,
    ),
  ],
);

const b1Reading50 = ReadingPassage(
  id: 'b1-reading-50',
  levelCode: 'B1',
  afterLessonId: 'b1-23-verbs-prep-dat',
  title: 'Endlich auf dem Turm',
  titleTranslation: 'أخيراً على البرج',
  text:
      'Mein ganzes Leben lang litt ich unter Höhenangst. '
      'Schon auf einem Stuhl wurde mir schwindelig. '
      'Meine Freunde warnten mich deshalb nicht vor Hunden, sondern vor Leitern.\n\n'
      'Letztes Jahr begann ich ein Training. '
      'Die Teilnahme war freiwillig, aber ich zweifelte bis zum ersten Tag. '
      'Zuerst standen wir nur im ersten Stock am Fenster. '
      'Jede Woche ging es ein Stockwerk höher. '
      'Wenn die Panik kam, atmeten wir langsam und zählten bis zehn.\n\n'
      'Gestern stand ich auf dem Domturm, 97 Meter hoch. '
      'Meine Knie zitterten. '
      'Aber ich habe ein Foto gemacht. '
      'Darauf sieht man vor allem meine Hand. '
      '– Kerim',
  questions: [
    ReadingChoice(
      question: 'Wie hat Kerim gegen seine Angst trainiert?',
      options: [
        'Er sprang aus einem Flugzeug.',
        'Er ging jede Woche ein bisschen höher.',
        'Er las ein Buch darüber.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was half den Teilnehmern bei Panik?',
      options: [
        'langsam atmen und zählen',
        'die Augen schließen',
        'schnell weglaufen',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Auf dem Turm hatte Kerim überhaupt keine Furcht mehr.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Kerim war sich vor dem Training nicht sicher.',
      answer: true,
    ),
  ],
);

const b1Reading51 = ReadingPassage(
  id: 'b1-reading-51',
  levelCode: 'B1',
  afterLessonId: 'b1-24-da-wo-compounds',
  title: 'Der Löwe im Stadtpark',
  titleTranslation: 'الأسد في حديقة المدينة',
  text:
      '„Löwe im Stadtpark!“ '
      'Diese Schlagzeile verbreitete sich am Dienstag im Netzwerk schneller als jedes Feuer. '
      'Darunter war ein unscharfes Foto. '
      'In einer Stunde gab es 3000 Kommentare. '
      'Eltern holten ihre Kinder aus der Schule, die Polizei sperrte den Park.\n\n'
      'Dann begann unsere Kollegin zu recherchieren. '
      'Sie sprach mit dem Mann, der den Beitrag gepostet hatte. '
      'Woher kam das Foto? '
      '„Von meinem Schwager“, sagte er. '
      'Der Schwager lachte darüber: Der Löwe war Bruno, ein großer gelber Hund, frisch vom Friseur.\n\n'
      'Unser Tipp: Prüfen Sie immer die Quelle, bevor Sie etwas teilen!',
  questions: [
    ReadingChoice(
      question: 'Was war auf dem Foto zu sehen?',
      options: ['ein Löwe', 'eine Katze', 'ein Hund'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was empfiehlt der Text?',
      options: [
        'den Park nicht zu besuchen',
        'die Quelle einer Nachricht zu prüfen',
        'keine Fotos zu machen',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Polizei hat den Park gesperrt.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Falschmeldung hatte keine Folgen.',
      answer: false,
    ),
  ],
);

const b1Reading52 = ReadingPassage(
  id: 'b1-reading-52',
  levelCode: 'B1',
  afterLessonId: 'b1-24-da-wo-compounds',
  title: 'Unser Podcast',
  titleTranslation: 'برنامجنا الصوتي',
  text:
      'Worüber sprechen Nachbarn? '
      'Darüber wollten wir mehr wissen und haben den Podcast „Dritter Stock links“ '
      'gestartet. '
      'Jede Woche machen wir ein Interview mit einem Menschen aus unserem Haus.\n\n'
      'In Folge 1 erzählt Herr Okafor von seiner Zeit als Koch auf einem Schiff. '
      'In Folge 2 erklärt Emma, neun Jahre alt, wie man eine Schildkröte erzieht. '
      'Folge 3 kommt am Freitag: Darin streiten sich zwei Schwestern über das Rezept ihrer Mutter.\n\n'
      'Sie können uns kostenlos in der Mediathek hören, ganz ohne Abonnement. '
      'Wohnen Sie auch in einem interessanten Haus? '
      'Dann schreiben Sie uns!',
  questions: [
    ReadingChoice(
      question: 'Mit wem sprechen die Podcaster?',
      options: [
        'mit berühmten Köchen',
        'mit Leuten aus ihrem Haus',
        'mit ihren Hörern',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Worum geht es in Folge 3?',
      options: [
        'um ein Schiff',
        'um eine Schildkröte',
        'um einen Streit über ein Rezept',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Für den Podcast braucht man ein Abonnement.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Emma ist noch ein Kind.', answer: true),
  ],
);

const b1Reading53 = ReadingPassage(
  id: 'b1-reading-53',
  levelCode: 'B1',
  afterLessonId: 'b1-25-adjectives-prep',
  title: 'Tausend Kilometer für einen Brunnen',
  titleTranslation: 'ألف كيلومتر من أجل بئر',
  text:
      'Begeistert von seinem Rad und interessiert an fremden Ländern: Das war Moritz schon immer. '
      'Jetzt verbindet er beides mit einer guten Sache.\n\n'
      'Im Juli fährt der 24-Jährige mit dem Rad von Hamburg nach Wien. '
      'Für jeden Kilometer bekommt er von seinen Spendern Geld. '
      'Damit unterstützt er eine Hilfsorganisation, die in armen Dörfern Brunnen baut.\n\n'
      '„Ich bin nicht besonders sportlich“, gibt er zu. '
      '„Aber zu Hause sitzen und klagen hilft niemandem.“ '
      'Seine Oma ist bereit, zehn Euro pro Kilometer zu zahlen. '
      '„Sie hat wohl nicht geglaubt, dass ich ankomme!“',
  questions: [
    ReadingChoice(
      question: 'Wofür sammelt Moritz Geld?',
      options: ['für sein Rad', 'für eine Reise nach Afrika', 'für Brunnen'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Warum zahlt die Oma so viel?',
      options: [
        'Sie dachte vielleicht, dass er es nicht schafft.',
        'Sie fährt selbst gern Rad.',
        'Sie wohnt in Wien.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Moritz ist ein sehr guter Sportler.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Je weiter er fährt, desto mehr Geld kommt zusammen.',
      answer: true,
    ),
  ],
);

const b1Reading54 = ReadingPassage(
  id: 'b1-reading-54',
  levelCode: 'B1',
  afterLessonId: 'b1-25-adjectives-prep',
  title: 'Helfer für das Sommerfest',
  titleTranslation: 'مساعدون لحفل الصيف',
  text:
      'Hallo zusammen,\n\n'
      'unser gemeinnütziger Verein feiert am 21. '
      'Juni ein Sommerfest. '
      'Mit dem Geld aus dem Verkauf unterstützen wir bedürftige Familien in der Stadt.\n\n'
      'Wir suchen noch engagierte Leute, die uns helfen: beim Aufbau (ab 9 Uhr), am Grill (12 bis 16 Uhr) und beim Aufräumen (ab 18 Uhr). '
      'Für die Kinder brauchen wir jemanden, der zaubern kann. '
      'Kaninchen bitte selbst mitbringen!\n\n'
      'Wer eine Stunde Zeit hat, ist genauso willkommen wie jemand, der den ganzen Tag bleibt. '
      'Essen und Getränke sind für Helfer frei. '
      'Meldet euch bis zum 10. '
      'Juni bei Tarek.',
  questions: [
    ReadingChoice(
      question: 'Was macht der Verein mit dem Geld?',
      options: [
        'Er kauft einen Grill.',
        'Er hilft armen Familien.',
        'Er bezahlt die Helfer.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Sie haben nur am Abend Zeit. Wobei können Sie helfen?',
      options: ['beim Aufbau', 'am Grill', 'beim Aufräumen'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Man muss den ganzen Tag helfen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Helfer müssen für das Essen nichts bezahlen.',
      answer: true,
    ),
  ],
);

const b1Reading55 = ReadingPassage(
  id: 'b1-reading-55',
  levelCode: 'B1',
  afterLessonId: 'b1-26-noun-verb',
  title: 'Der Hund kommt mit ins Büro',
  titleTranslation: 'الكلب يأتي إلى المكتب',
  text:
      'Liebe Kolleginnen und Kollegen,\n\n'
      'in der letzten Sitzung haben wir über Tagesordnungspunkt 4 lange gesprochen: Dürfen Hunde ins Büro? '
      'Nun gibt es einen Beschluss.\n\n'
      'Ab Mai sind Hunde freitags erlaubt. '
      'Bitte nehmen Sie aber Rücksicht auf Menschen, die Angst haben oder allergisch sind. '
      'Für sie stehen im zweiten Stock Räume ohne Tiere zur Verfügung.\n\n'
      'Wer seinen Hund mitbringen möchte, stellt vorher einen kurzen Antrag. '
      'Katzen kommen leider nicht in Frage, und über das Pferd von Herrn Lange nehmen wir auch keine Diskussion mehr auf.\n\n'
      'Vielen Dank für Ihr Verständnis!\n\n'
      'Die Personalabteilung',
  questions: [
    ReadingChoice(
      question: 'Wann darf man Hunde mitbringen?',
      options: ['jeden Tag', 'am Freitag', 'nur im Mai'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was muss man vorher tun?',
      options: [
        'den Hund untersuchen lassen',
        'die Kollegen einladen',
        'einen Antrag stellen',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Im zweiten Stock gibt es Räume ohne Hunde.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Auch Katzen sind jetzt erlaubt.',
      answer: false,
    ),
  ],
);

const b1Reading56 = ReadingPassage(
  id: 'b1-reading-56',
  levelCode: 'B1',
  afterLessonId: 'b1-27-relative-dative',
  title: 'Mein Vorbild heißt Frau Peters',
  titleTranslation: 'قدوتي اسمها السيدة بيترس',
  text:
      'Viele Leute bewundern Sänger oder Fußballspieler. '
      'Mein Vorbild fährt den Bus der Linie 12.\n\n'
      'Als ich neu in der Stadt war, stieg ich jeden Morgen bei Frau Peters ein. '
      'Sie grüßte alle Fahrgäste, und denen, die traurig aussahen, sagte sie etwas Nettes. '
      'Mir brachte sie jeden Tag ein neues Wort bei. '
      'Das erste war „Regenschirm“.\n\n'
      'Diese kleinen Begegnungen haben mich beeindruckt. '
      'Heute arbeite ich selbst im Krankenhaus mit Menschen, denen es nicht gut geht. '
      'Dann denke ich an sie. '
      'Anerkennung braucht jeder, und ein freundlicher Satz kostet nichts. '
      '– Yassin',
  questions: [
    ReadingChoice(
      question: 'Was ist Frau Peters von Beruf?',
      options: ['Busfahrerin', 'Sängerin', 'Ärztin'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was hat Yassin von ihr gelernt?',
      options: [
        'wie man Bus fährt',
        'freundlich zu allen zu sein',
        'ein Lied zu singen',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Yassin fand das erste Wort im Wörterbuch.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Heute hilft Yassin kranken Menschen.',
      answer: true,
    ),
  ],
);

const b1Reading57 = ReadingPassage(
  id: 'b1-reading-57',
  levelCode: 'B1',
  afterLessonId: 'b1-28-relative-prepositions',
  title: 'Der Drucker druckt nicht',
  titleTranslation: 'الطابعة لا تطبع',
  text:
      'Kunde: Guten Tag, seit dem letzten Update druckt mein Gerät nicht mehr. '
      'Es erscheint die Fehlermeldung 404.\n\n'
      'Service: Guten Tag! '
      'Haben Sie die neue Software installiert?\n\n'
      'Kunde: Ja, gestern. '
      'Danach ist der Computer zweimal abgestürzt.\n\n'
      'Service: Ist der Drucker mit dem Router verbunden?\n\n'
      'Kunde: Ja, das grüne Licht ist an.\n\n'
      'Service: Öffnen Sie bitte die Einstellungen und starten Sie das Gerät neu. '
      'Sichern Sie vorher alle Dateien.\n\n'
      'Kunde: Es klappt nicht!\n\n'
      'Service: Ist denn Papier im Drucker?\n\n'
      'Kunde: Einen Moment … Ich danke Ihnen für Ihre Hilfe. '
      'Auf Wiedersehen.',
  questions: [
    ReadingChoice(
      question: 'Was war am Ende wohl das Problem?',
      options: ['die neue Software', 'der Router', 'das fehlende Papier'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was soll der Kunde vor dem Neustart tun?',
      options: [
        'die Dateien sichern',
        'das Ladekabel suchen',
        'ein Update laden',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Drucker war nicht mit dem Router verbunden.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Computer war nach der Installation abgestürzt.',
      answer: true,
    ),
  ],
);

const b1Reading58 = ReadingPassage(
  id: 'b1-reading-58',
  levelCode: 'B1',
  afterLessonId: 'b1-28-relative-prepositions',
  title: 'Handyfrei im Urlaub',
  titleTranslation: 'عطلة بلا هاتف',
  text:
      'Das Berghotel, in dem wir unseren Urlaub verbrachten, hatte eine besondere Regel: Handys gibt man am Empfang ab.\n\n'
      'Am ersten Tag suchte ich dauernd in meiner Tasche. '
      'Mein Sohn, mit dem ich sonst kaum rede, fragte nach dem Ladekabel für sein Gehirn. '
      'Am zweiten Tag spielten wir Karten. '
      'Am dritten erzählte er mir von dem Mädchen, in das er verliebt ist.\n\n'
      'Nach einer Woche bekamen wir die Geräte zurück. '
      '412 Nachrichten, keine davon wichtig. '
      'Wir haben jetzt auch zu Hause einen Korb, in den alle Handys beim Abendessen kommen.',
  questions: [
    ReadingChoice(
      question: 'Was musste man im Hotel abgeben?',
      options: ['die Schlüssel', 'das Handy', 'die Spielkarten'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hat die Familie zu Hause geändert?',
      options: [
        'Beim Abendessen liegen die Handys in einem Korb.',
        'Sie spielen jeden Tag Karten.',
        'Der Sohn hat kein Handy mehr.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Sohn erzählte im Urlaub etwas Persönliches.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Unter den Nachrichten waren viele wichtige.',
      answer: false,
    ),
  ],
);

const b1Reading59 = ReadingPassage(
  id: 'b1-reading-59',
  levelCode: 'B1',
  afterLessonId: 'b1-29-relative-genitive',
  title: 'Ein Autor zum Anfassen',
  titleTranslation: 'كاتب قريب من الناس',
  text:
      'Lesung in der Buchhandlung Seitenweise!\n\n'
      'Am 8. '
      'November liest Henrik Solberg aus seinem neuen Roman „Die Insel, deren Namen niemand kennt“. '
      'Der Autor, dessen Krimis in zwanzig Sprachen übersetzt wurden, erzählt diesmal eine Liebesgeschichte.\n\n'
      'Die Hauptfigur ist eine Briefträgerin, die auf einer winzigen Insel arbeitet. '
      'Eines Tages bringt sie einen Brief, der dreißig Jahre zu spät kommt.\n\n'
      'Beginn ist um 19 Uhr. '
      'Nach der Lesung beantwortet Solberg Fragen von Leserinnen und Lesern. '
      'Karten für 9 Euro gibt es nur in der Buchhandlung. '
      'Wie die Handlung endet, verrät er natürlich nicht!',
  questions: [
    ReadingChoice(
      question: 'Was ist an dem neuen Buch anders?',
      options: [
        'Es ist auf Norwegisch.',
        'Es ist kein Krimi.',
        'Es hat keine Hauptfigur.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wo bekommt man Karten?',
      options: ['im Internet', 'am Telefon', 'in der Buchhandlung'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Nach der Lesung kann man dem Autor Fragen stellen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Brief im Roman kommt pünktlich an.',
      answer: false,
    ),
  ],
);

const b1Reading60 = ReadingPassage(
  id: 'b1-reading-60',
  levelCode: 'B1',
  afterLessonId: 'b1-29-relative-genitive',
  title: 'Warum ich Krimis liebe',
  titleTranslation: 'لماذا أحبّ الروايات البوليسية',
  text:
      'Leserbrief\n\n'
      'In Ihrer letzten Ausgabe schreibt ein Autor, dass Krimis keine Literatur sind. '
      'Da muss ich lachen! '
      'Ich habe mit Krimis Deutsch gelernt.\n\n'
      'Ein Gedicht ist schön, aber nach zwei Zeilen schlafe ich ein. '
      'Bei einem Krimi, dessen Mörder ich noch nicht kenne, lese ich bis drei Uhr nachts. '
      'So lernt man viele Wörter. '
      'Beim Zahnarzt konnte ich sofort sagen: „Es tut hier weh.“ '
      'Aber ich wusste auch, was „Gift“ '
      'heißt.\n\n'
      'Und das Beste: Im letzten Kapitel ist die Welt wieder in Ordnung. '
      'In welchem Buch von großen Dichtern ist das so?\n\n'
      'Lucía Moreno, Köln',
  questions: [
    ReadingChoice(
      question: 'Wie hat Lucía Deutsch gelernt?',
      options: ['mit Gedichten', 'mit Krimis', 'beim Zahnarzt'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was gefällt ihr am Ende eines Krimis?',
      options: [
        'Alles wird wieder gut.',
        'Der Mörder flieht.',
        'Es bleiben viele Fragen.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Lucía ist der gleichen Meinung wie der Autor in der Zeitung.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Gedichte machen sie müde.', answer: true),
  ],
);

const b1Reading61 = ReadingPassage(
  id: 'b1-reading-61',
  levelCode: 'B1',
  afterLessonId: 'b1-30-relative-wo-was',
  title: 'Stadt oder Land?',
  titleTranslation: 'المدينة أم الريف؟',
  text:
      'Vor einem Jahr sind wir aus dem Zentrum in ein Dorf gezogen. '
      'Freunde fragen oft, ob wir das bereuen. '
      'Hier meine ehrliche Antwort.\n\n'
      'Was mir fehlt: die belebten Straßen, die Kneipe an der Ecke, wo jeder jeden kannte, und Brot um elf Uhr abends.\n\n'
      'Was mir gefällt: alles, was man nicht hört! '
      'Unsere Kinder spielen draußen, und der Nachbar bringt Eier.\n\n'
      'Das Schlimmste ist das Pendeln. '
      'Ich sitze täglich zwei Stunden im Zug. '
      'Aber Anonymität gibt es hier nicht: Als ich im März krank war, standen drei Suppen vor der Tür. '
      'In der Stadt war es nie eine. '
      '– Britta',
  questions: [
    ReadingChoice(
      question: 'Was findet Britta am Landleben am schlechtesten?',
      options: ['den langen Weg zur Arbeit', 'die Nachbarn', 'die Ruhe'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was passierte, als sie krank war?',
      options: [
        'Niemand merkte es.',
        'Nachbarn brachten ihr Suppe.',
        'Sie fuhr in die Stadt.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Britta vermisst das Stadtleben überhaupt nicht.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Ihre Kinder können draußen spielen.',
      answer: true,
    ),
  ],
);

const b1Reading62 = ReadingPassage(
  id: 'b1-reading-62',
  levelCode: 'B1',
  afterLessonId: 'b1-31-participles',
  title: 'Linsensuppe wie bei Mama',
  titleTranslation: 'شوربة عدس كما تصنعها أمّي',
  text:
      'Zutaten für vier Personen: 250 g rote Linsen, zwei Karotten, eine Zwiebel, eine Zitrone, Öl, Salz und eine Prise Kreuzkümmel.\n\n'
      'Zubereitung: Zwiebel und Karotten schälen und klein hacken. '
      'In etwas Öl fünf Minuten dünsten. '
      'Die Linsen waschen, durch ein Sieb abgießen und in den Topf geben. '
      'Einen Liter Wasser dazugeben und alles zwanzig Minuten köcheln lassen. '
      'Ab und zu umrühren!\n\n'
      'Zum Schluss mit Salz, Kreuzkümmel und Zitrone würzen. '
      'Dazu passt knuspriges Brot aus dem Backofen.\n\n'
      'Mamas Tipp: Kochen Sie die doppelte Menge. '
      'Am nächsten Tag schmeckt die Suppe noch besser.',
  questions: [
    ReadingChoice(
      question: 'Was macht man zuerst?',
      options: [
        'die Linsen kochen',
        'das Gemüse klein schneiden',
        'das Brot backen',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie lange soll die Suppe köcheln?',
      options: ['zwanzig Minuten', 'fünf Minuten', 'eine Stunde'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Zitrone kommt am Anfang in den Topf.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Suppe schmeckt auch am zweiten Tag.',
      answer: true,
    ),
  ],
);

const b1Reading63 = ReadingPassage(
  id: 'b1-reading-63',
  levelCode: 'B1',
  afterLessonId: 'b1-31-participles',
  title: 'Der gesalzene Kuchen',
  titleTranslation: 'الكعكة المالحة',
  text:
      'Zum Geburtstag meiner Chefin wollte ich einen Apfelkuchen backen. '
      'Ich schälte acht Äpfel, heizte den Backofen vor und suchte das Nudelholz. '
      'Leider fand ich es nicht. '
      'Mit einer Weinflasche ging es auch.\n\n'
      'Der Kuchen war goldbraun und knusprig. '
      'Zum Schluss bestreute ich ihn dick mit Zucker. '
      'Das dachte ich jedenfalls.\n\n'
      'Im Büro nahm meine Chefin das erste Stück. '
      'Sie kaute lange. '
      'Dann sagte sie: „Interessant! '
      'Ist das ein Rezept aus Ihrer Heimat?“ '
      'Es war Salz. '
      'Seitdem steht auf meinen Dosen in großen Buchstaben, was darin ist. '
      'Und zu Geburtstagen bringe ich Blumen mit. '
      '– Hedi',
  questions: [
    ReadingChoice(
      question: 'Womit rollte Hedi den Teig aus?',
      options: ['mit einem Nudelholz', 'mit einer Flasche', 'mit den Händen'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was war mit dem Kuchen nicht in Ordnung?',
      options: [
        'Er war verbrannt.',
        'Er war nicht fertig.',
        'Es war Salz darauf.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die Chefin sagte sofort, dass der Kuchen schrecklich ist.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Hedi hat seine Dosen jetzt beschriftet.',
      answer: true,
    ),
  ],
);

const b1Reading64 = ReadingPassage(
  id: 'b1-reading-64',
  levelCode: 'B1',
  afterLessonId: 'b1-32-wishes',
  title: 'Was wäre, wenn …?',
  titleTranslation: 'ماذا لو...؟',
  text:
      'Wir haben gefragt: Was würden Sie mit einer Million Euro machen?\n\n'
      'Nils, 19: Ich würde eine Weltreise machen und zwei Jahre lang nur faulenzen. '
      'Danach hätte ich wahrscheinlich kein Geld mehr, aber gute Geschichten!\n\n'
      'Fatma, 45: Eine Villa brauche ich nicht. '
      'Ich würde das Haus meiner Eltern renovieren und weiterarbeiten. '
      'Ohne meine Kolleginnen wäre mir langweilig.\n\n'
      'Otto, 78: Mit meinem Vermögen könnte ich endlich alle Enkel zum Essen einladen, und zwar auf einem Schiff. '
      'Am liebsten hätte ich aber etwas, was man nicht kaufen kann: neue Knie.',
  questions: [
    ReadingChoice(
      question: 'Wer möchte auch mit viel Geld arbeiten?',
      options: ['Nils', 'Fatma', 'Otto'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was wünscht sich Otto am meisten?',
      options: ['ein Schiff', 'eine Villa', 'gesunde Knie'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Nils würde das Geld sparen.', answer: false),
    ReadingTrueFalse(statement: 'Fatma mag ihre Kolleginnen.', answer: true),
  ],
);

const b1Reading65 = ReadingPassage(
  id: 'b1-reading-65',
  levelCode: 'B1',
  afterLessonId: 'b1-32-wishes',
  title: 'Mein Traumberuf',
  titleTranslation: 'مهنة أحلامي',
  text:
      'Als Kind wünschte ich mir, berühmt zu werden. '
      'Ich stellte mir ein luxuriöses Leben mit Schwimmbad und Hund vor. '
      'Heute, mit 34, bin ich Uhrmacherin. '
      'Niemand macht Fotos von mir.\n\n'
      'In meiner Werkstatt ist es still. '
      'Vor mir liegen Teile, die kleiner sind als ein Reiskorn. '
      'Manchmal arbeite ich drei Tage lang an einer einzigen Uhr. '
      'Reichtum bringt das nicht. '
      'Aber wenn eine alte Uhr wieder läuft, sind die Kunden glücklich, und eine Frau hat sogar geweint.\n\n'
      'Wäre ich als Sängerin zufriedener? '
      'Ich glaube nicht. '
      'Außerdem kann ich überhaupt nicht singen. '
      '– Theresa',
  questions: [
    ReadingChoice(
      question: 'Was macht Theresa beruflich?',
      options: ['Sie repariert Uhren.', 'Sie singt.', 'Sie fotografiert.'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was macht ihr an der Arbeit Freude?',
      options: [
        'das viele Geld',
        'die glücklichen Kunden',
        'der Kontakt zu berühmten Leuten',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Theresa braucht für manche Uhren mehrere Tage.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Sie wäre lieber Sängerin geworden.',
      answer: false,
    ),
  ],
);

const b1Reading66 = ReadingPassage(
  id: 'b1-reading-66',
  levelCode: 'B1',
  afterLessonId: 'b1-33-unreal-conditions',
  title: 'Hitzetage in der Stadt',
  titleTranslation: 'أيام الحرّ في المدينة',
  text:
      'Die Stadt Lindenau warnt vor einer Hitzewelle. '
      'Von Mittwoch bis Sonntag werden bis zu 38 Grad erwartet.\n\n'
      'Folgende Maßnahmen helfen: Trinken Sie mindestens zwei Liter Wasser am Tag. '
      'Bleiben Sie zwischen 12 und 17 Uhr im Haus. '
      'Lüften Sie nur früh am Morgen. '
      'Schauen Sie bitte auch nach älteren Nachbarn.\n\n'
      'Wegen der Dürre ist es verboten, den Garten mit Trinkwasser zu gießen. '
      'Im Wald darf man nicht grillen, denn die Gefahr eines Waldbrands ist hoch.\n\n'
      'Kühle Räume mit kostenlosem Wasser finden Sie in der Bibliothek und im Rathaus. '
      'Hunde sind dort auch willkommen.',
  questions: [
    ReadingChoice(
      question: 'Wann soll man die Fenster öffnen?',
      options: ['mittags', 'morgens', 'abends um fünf'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was ist zurzeit verboten?',
      options: [
        'im Wald zu grillen',
        'in die Bibliothek zu gehen',
        'Hunde mitzunehmen',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Im Rathaus kann man sich abkühlen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Den Garten darf man mit Trinkwasser gießen.',
      answer: false,
    ),
  ],
);

const b1Reading67 = ReadingPassage(
  id: 'b1-reading-67',
  levelCode: 'B1',
  afterLessonId: 'b1-34-past-subjunctive',
  title: 'Der verpasste Flug',
  titleTranslation: 'الرحلة التي فاتتني',
  text:
      'Im Juni 2015 versäumte ich meinen Flug nach Lissabon. '
      'Schuld war mein Wecker, oder besser gesagt ich, denn ich hatte ihn nicht gestellt. '
      'Am Flughafen war ich so wütend, dass ich meinen Kaffee über den Mann neben mir schüttete.\n\n'
      'Hätte ich damals den Wecker gestellt, wäre ich pünktlich gewesen. '
      'Dann hätte ich nie mit diesem Mann gesprochen. '
      'Er hatte seinen Flug auch verpasst! '
      'Wir warteten sechs Stunden zusammen auf den nächsten.\n\n'
      'Zufall oder Schicksal? '
      'Im Nachhinein ist es mir egal. '
      'Er heißt Miguel, und wir haben zwei Kinder. '
      'Den Wecker stellt jetzt er. '
      '– Anja',
  questions: [
    ReadingChoice(
      question: 'Warum verpasste Anja den Flug?',
      options: [
        'Sie hatte den Wecker nicht gestellt.',
        'Es gab Stau.',
        'Sie wartete auf Miguel.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wer ist Miguel heute?',
      options: ['ein Kollege', 'ihr Nachbar', 'ihr Mann'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Miguel war an diesem Tag pünktlich.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Anja bereut den verpassten Flug nicht.',
      answer: true,
    ),
  ],
);

const b1Reading68 = ReadingPassage(
  id: 'b1-reading-68',
  levelCode: 'B1',
  afterLessonId: 'b1-34-past-subjunctive',
  title: 'Was ich heute anders machen würde',
  titleTranslation: 'ماذا كنت سأفعل بشكل مختلف',
  text:
      'Mit 90 Jahren blickt Hermann Sauer zurück. '
      'Bereut er etwas?\n\n'
      '„Ich hätte weniger arbeiten sollen“, sagt er. '
      '„Meine Firma hätte auch ohne mich funktioniert, meine Kinder haben mich aber gebraucht.“ '
      'Einen Vorwurf machen sie ihm heute nicht. '
      'Trotzdem tut es ihm leid.\n\n'
      'Und was war richtig? '
      '„Dass ich mit siebzig noch schwimmen gelernt habe. '
      'Alle sagten: Das ist leichtsinnig! '
      'Rückblickend war es die beste Entscheidung.“\n\n'
      'Sein Rat an junge Leute: „Riskiert etwas, solange die Folgen klein sind. '
      'Und ruft eure Großeltern an. '
      'Wir sitzen neben dem Telefon, geben es aber nicht zu.“',
  questions: [
    ReadingChoice(
      question: 'Was tut Herrn Sauer heute leid?',
      options: [
        'dass er schwimmen gelernt hat',
        'dass er zu wenig Zeit für seine Kinder hatte',
        'dass er keine Firma hatte',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was rät er jungen Menschen?',
      options: [
        'nie ein Risiko einzugehen',
        'viel zu arbeiten',
        'die Großeltern anzurufen',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Mit siebzig lernte er noch etwas Neues.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Seine Kinder sind heute böse auf ihn.',
      answer: false,
    ),
  ],
);

const b1Reading69 = ReadingPassage(
  id: 'b1-reading-69',
  levelCode: 'B1',
  afterLessonId: 'b1-35-advice',
  title: 'Rat gesucht: immer müde',
  titleTranslation: 'أبحث عن نصيحة: متعبة دائماً',
  text:
      'Frage: Ich arbeite Vollzeit, lerne abends Deutsch und habe zwei kleine Kinder. '
      'In letzter Zeit bin ich so erschöpft, dass ich beim Vorlesen vor den Kindern einschlafe. '
      'Was soll ich tun? '
      '– Hanan\n\n'
      'Antwort: Liebe Hanan, Sie machen drei Berufe auf einmal! '
      'An Ihrer Stelle würde ich zuerst mit Ihrem Partner sprechen. '
      'Er könnte an zwei Abenden pro Woche die Kinder ins Bett bringen. '
      'Außerdem sollten Sie sich jeden Tag zwanzig Minuten Auszeit nehmen.\n\n'
      'Wird die Erschöpfung nicht besser, wäre ein Gespräch mit dem Hausarzt sinnvoll. '
      'Und das Einschlafen beim Vorlesen? '
      'Lassen Sie doch einmal die Kinder lesen!',
  questions: [
    ReadingChoice(
      question: 'Warum ist Hanan so müde?',
      options: [
        'Sie ist krank.',
        'Sie hat zu viele Aufgaben.',
        'Die Kinder schlafen nicht.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was wird zuerst empfohlen?',
      options: [
        'zum Arzt zu gehen',
        'den Deutschkurs zu beenden',
        'mit dem Partner zu reden',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Hanan soll jeden Tag eine kurze Pause machen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Hanan arbeitet nur am Vormittag.',
      answer: false,
    ),
  ],
);

const b1Reading70 = ReadingPassage(
  id: 'b1-reading-70',
  levelCode: 'B1',
  afterLessonId: 'b1-36-assumptions',
  title: 'Das Rätsel der Gartenzwerge',
  titleTranslation: 'لغز أقزام الحديقة',
  text:
      'In der Ahornstraße geschah etwas Rätselhaftes: Jede Nacht verschwand ein Gartenzwerg. '
      'Nach einer Woche fehlten sieben. '
      'Die Nachbarn hatten Herrn Pohl in Verdacht, weil er angeblich Zwerge hasst. '
      'Er hatte aber ein Alibi: Er war im Krankenhaus.\n\n'
      'Die zwölfjährige Mona spielte Detektiv. '
      'Sie streute Mehl auf den Weg und fand am Morgen Spuren von kleinen Pfoten. '
      'Sie folgte ihnen bis zu einer Höhle unter der alten Garage.\n\n'
      'Dort lagen alle sieben Zwerge, ein Schuh und drei Tennisbälle. '
      'Der Dieb war ein junger Fuchs. '
      'Vermutlich hat er sich einsam gefühlt.',
  questions: [
    ReadingChoice(
      question: 'Warum konnte es Herr Pohl nicht gewesen sein?',
      options: [
        'Er mag Zwerge.',
        'Er lag im Krankenhaus.',
        'Er hat keinen Garten.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie fand Mona den Dieb?',
      options: [
        'Sie folgte seinen Spuren.',
        'Sie fand einen Fingerabdruck.',
        'Sie wartete in der Garage.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Der Dieb war ein Tier.', answer: true),
    ReadingTrueFalse(
      statement: 'Die Polizei hat den Fall gelöst.',
      answer: false,
    ),
  ],
);

const b1Reading71 = ReadingPassage(
  id: 'b1-reading-71',
  levelCode: 'B1',
  afterLessonId: 'b1-36-assumptions',
  title: 'Wer wohnt in Nummer 13?',
  titleTranslation: 'من يسكن في رقم 13؟',
  text:
      'Im Haus Nummer 13 brennt nachts immer Licht, aber niemand hat dort je einen Menschen gesehen. '
      'In unserem Dorf gibt es viele Vermutungen.\n\n'
      'Die Bäckerin sagt, dort müsse ein Künstler wohnen. '
      'Der Postbote glaubt an einen geheimen Agenten, weil nie Briefe kommen. '
      'Und die Kinder sind sicher: Es ist ein Zauberer.\n\n'
      'Gestern habe ich einfach geklingelt. '
      'Eine junge Frau öffnete, in der Hand ein Teleskop. '
      '„Ich bin Astronomin“, sagte sie. '
      '„Nachts arbeite ich, tagsüber schlafe ich.“ '
      'Das Geheimnis habe ich niemandem erzählt. '
      'Unser Dorf hätte sonst nichts mehr zu reden. '
      '– Ole',
  questions: [
    ReadingChoice(
      question: 'Was macht die Frau nachts?',
      options: [
        'Sie malt.',
        'Sie beobachtet die Sterne.',
        'Sie schreibt Briefe.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum erzählt Ole den anderen nichts?',
      options: [
        'Dann hätten sie kein Thema mehr.',
        'Die Frau hat es verboten.',
        'Er hat Angst vor ihr.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Postbote hat im Haus schon viele Briefe abgegeben.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Die Frau schläft am Tag.', answer: true),
  ],
);

const b1Reading72 = ReadingPassage(
  id: 'b1-reading-72',
  levelCode: 'B1',
  afterLessonId: 'b1-37-infinitive',
  title: 'Babysitter für zwei Wirbelwinde',
  titleTranslation: 'جليسة لطفلين لا يهدآن',
  text:
      'Wir suchen ab sofort einen Babysitter für unsere Zwillinge (2 Jahre). '
      'Unsere Tagesmutter ist mittwochs nicht da, deshalb brauchen wir jeden Mittwoch von 14 bis 19 Uhr Betreuung.\n\n'
      'Wickeln, füttern und trösten sollte für Sie kein Problem sein. '
      'Ben schläft nur mit seinem blauen Schnuller ein, Ida nur ohne. '
      'Bitte nicht verwechseln!\n\n'
      'Schön wäre es, wenn Sie mit den beiden bei jedem Wetter rausgehen. '
      'Der Kinderwagen ist breit, passt aber durch die Tür. '
      'Fast immer.\n\n'
      'Wir zahlen 14 Euro pro Stunde. '
      'Erfahrung ist wichtig, gute Nerven sind wichtiger. '
      'Familie Sahin, Tel. '
      '0555 77 120',
  questions: [
    ReadingChoice(
      question: 'Warum brauchen die Eltern mittwochs Hilfe?',
      options: [
        'Die Tagesmutter hat frei.',
        'Die Kinder sind krank.',
        'Die Kita schließt.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was braucht Ben zum Schlafen?',
      options: ['ein Fläschchen', 'ein Lied', 'seinen Schnuller'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Der Babysitter soll mit den Kindern nur bei Sonne rausgehen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Für eine Stunde gibt es 14 Euro.',
      answer: true,
    ),
  ],
);

const b1Reading73 = ReadingPassage(
  id: 'b1-reading-73',
  levelCode: 'B1',
  afterLessonId: 'b1-37-infinitive',
  title: 'Papa bleibt zu Hause',
  titleTranslation: 'بابا يبقى في البيت',
  text:
      'Als unsere Tochter geboren wurde, nahm ich ein Jahr Elternzeit. '
      'Meine Kollegen meinten: „Dann hast du ja endlich Urlaub!“ '
      'Von wegen.\n\n'
      'Um fünf Uhr beginnt der Tag mit einem Fläschchen. '
      'Bis neun habe ich dreimal gewickelt und zweimal das Hemd gewechselt. '
      'In der Krabbelgruppe war ich am Anfang der einzige Mann. '
      'Die Mütter wollten mir zeigen, wie man ein Baby beruhigt. '
      'Heute fragen sie mich nach meinem Trick: Ich singe die Verkehrsnachrichten.\n\n'
      'Im Herbst gehe ich zurück ins Büro. '
      'Dort kann ich dann wieder ausruhen. '
      'Aber das Kuscheln am Morgen wird mir fehlen. '
      '– Dominik',
  questions: [
    ReadingChoice(
      question: 'Was dachten die Kollegen über die Elternzeit?',
      options: [
        'dass sie anstrengend ist',
        'dass sie wie Urlaub ist',
        'dass sie zu kurz ist',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie beruhigt Dominik sein Baby?',
      options: [
        'Er singt.',
        'Er fährt mit dem Auto.',
        'Er gibt ihm einen Schnuller.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'In der Krabbelgruppe waren anfangs viele Väter.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Dominik kehrt im Herbst in den Beruf zurück.',
      answer: true,
    ),
  ],
);

const b1Reading74 = ReadingPassage(
  id: 'b1-reading-74',
  levelCode: 'B1',
  afterLessonId: 'b1-38-noun-formation',
  title: 'Gemeinsam an einem Tisch',
  titleTranslation: 'معاً حول مائدة واحدة',
  text:
      'Seit drei Jahren stellt das Viertel Westhafen jeden September Tische auf die Straße. '
      'An einem 200 Meter langen Tisch essen dann Menschen aus vierzig Ländern zusammen.\n\n'
      '„Über Toleranz kann man lange reden“, sagt die Organisatorin Amal Rahmani. '
      '„Oder man kocht.“ '
      'Jeder bringt etwas mit, und neben jedem Teller liegt eine Karte mit einer Frage, zum Beispiel: Welches Vorurteil hören Sie am häufigsten?\n\n'
      'Letztes Jahr saß ein alter Seemann neben einer Studentin aus Syrien. '
      'Beide mögen keinen Kohl. '
      'Die Mehrheit im Viertel findet das Fest wichtig für den Zusammenhalt. '
      'Und die Minderheit? '
      '„Die kommt auch, wegen des Essens.“',
  questions: [
    ReadingChoice(
      question: 'Was liegt neben den Tellern?',
      options: ['ein Rezept', 'eine Karte mit einer Frage', 'ein Name'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was denken die meisten im Viertel über das Fest?',
      options: [
        'Es ist zu laut.',
        'Es ist zu teuer.',
        'Es verbindet die Menschen.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Das Essen wird von einem Restaurant geliefert.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Das Fest findet im September statt.',
      answer: true,
    ),
  ],
);

const b1Reading75 = ReadingPassage(
  id: 'b1-reading-75',
  levelCode: 'B1',
  afterLessonId: 'b1-39-adjective-formation',
  title: 'Homeoffice: ja oder nein?',
  titleTranslation: 'العمل من البيت: نعم أم لا؟',
  text:
      'Carina, 36: Seitdem ich drei Tage im Homeoffice arbeite, spare ich täglich zwei Stunden Weg. '
      'Mit der Gleitzeit kann ich mittags meinen Sohn abholen. '
      'Für mich gibt es nichts Besseres.\n\n'
      'Vedat, 28: Ich habe es ein Jahr lang gemacht und wurde immer einsamer. '
      'Beruflich lernt man viel in der Pause. '
      'Jetzt fahre ich wieder jeden Tag ins Büro.\n\n'
      'Rolf, 55, Betriebsrat: Wichtig sind klare Regeln. '
      'Wer zu Hause arbeitet, macht oft unbezahlte Mehrarbeit und merkt es nicht einmal. '
      'Um 18 Uhr sollte der Computer aus sein. '
      'Meiner geht dann aus, denn meine Frau zieht den Stecker.',
  questions: [
    ReadingChoice(
      question: 'Warum arbeitet Vedat wieder im Büro?',
      options: [
        'Er fühlte sich zu Hause allein.',
        'Sein Chef wollte es.',
        'Er hat keinen Computer.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wovor warnt Rolf?',
      options: [
        'vor langen Pausen',
        'vor zu viel Arbeit ohne Bezahlung',
        'vor einem weiten Weg',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Carina möchte lieber jeden Tag ins Büro.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Rolf findet, dass man abends Schluss machen soll.',
      answer: true,
    ),
  ],
);

const b1Reading76 = ReadingPassage(
  id: 'b1-reading-76',
  levelCode: 'B1',
  afterLessonId: 'b1-39-adjective-formation',
  title: 'Eine Frage zum Vertrag',
  titleTranslation: 'سؤال عن العقد',
  text:
      'Hallo Frau Winter,\n\n'
      'vielen Dank für den Arbeitsvertrag. '
      'Bevor ich unterschreibe, habe ich noch drei Fragen.\n\n'
      'Erstens: Im Gespräch haben wir über eine Festanstellung gesprochen. '
      'Hier steht aber, dass der Vertrag nach einem Jahr endet. '
      'Ist das ein Fehler?\n\n'
      'Zweitens: Sind die 2800 Euro brutto oder netto?\n\n'
      'Drittens: Die Kündigungsfrist beträgt für mich drei Monate, für die Firma nur vier Wochen. '
      'Könnte sie für beide Seiten gleich sein?\n\n'
      'Ich freue mich wirklich auf die Stelle und Ihr Team. '
      'Am Donnerstag kann ich gern vorbeikommen. '
      'Den Kuchen, den ich versprochen habe, bringe ich mit!\n\n'
      'Viele Grüße\n\n'
      'Ismail Karim',
  questions: [
    ReadingChoice(
      question: 'Was hat Ismail überrascht?',
      options: [
        'Der Vertrag gilt nur für ein Jahr.',
        'Er verdient mehr als gedacht.',
        'Er soll am Donnerstag anfangen.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was wünscht er sich bei der Kündigungsfrist?',
      options: [
        'dass es keine gibt',
        'dass sie länger wird',
        'dass sie für beide gleich lang ist',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Ismail hat den Vertrag schon unterschrieben.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Er möchte wissen, ob das Gehalt brutto oder netto ist.',
      answer: true,
    ),
  ],
);

const b1Reading77 = ReadingPassage(
  id: 'b1-reading-77',
  levelCode: 'B1',
  afterLessonId: 'b1-40-compounds',
  title: 'Eine Woche ohne Auto',
  titleTranslation: 'أسبوع بلا سيارة',
  text:
      'Fünf Familien haben für unsere Zeitung eine Woche lang ihr Auto stehen lassen. '
      'Familie Brandt hat Tagebuch geführt.\n\n'
      'Montag: Mit dem Lastenrad zum Kindergarten. '
      'Alle finden es lustig, nur mein Rücken nicht.\n\n'
      'Mittwoch: Regen! '
      'Die Monatskarte war eine gute Idee. '
      'Im Berufsverkehr überholt unser Bus alle, die im Stau stehen.\n\n'
      'Freitag: Großer Einkauf. '
      'Wir haben uns ein Auto beim Carsharing geliehen, 11 Euro für zwei Stunden.\n\n'
      'Sonntag: Fazit. '
      'Wir haben 38 Euro gespart und viel mehr geredet als sonst. '
      'Den Zweitwagen verkaufen wir. '
      'Den ersten behalten wir, für die Schwiegermutter auf dem Land.',
  questions: [
    ReadingChoice(
      question: 'Womit fuhr die Familie am Montag?',
      options: [
        'mit dem Bus',
        'mit dem Lastenrad',
        'mit einem geliehenen Auto',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was macht die Familie nach dieser Woche?',
      options: [
        'Sie verkauft beide Autos.',
        'Sie verkauft ein Auto.',
        'Sie kauft ein Elektroauto.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement:
          'Der Bus war im Berufsverkehr schneller als die Autos im Stau.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Woche ohne Auto war teurer als sonst.',
      answer: false,
    ),
  ],
);

const b1Reading78 = ReadingPassage(
  id: 'b1-reading-78',
  levelCode: 'B1',
  afterLessonId: 'b1-41-adjectival-nouns',
  title: 'Von Fremden zu Freunden',
  titleTranslation: 'من غرباء إلى أصدقاء',
  text:
      'Das Projekt „Tür an Tür“ '
      'bringt Geflüchtete und Einheimische zusammen. '
      'Jeweils zwei Personen treffen sich ein halbes Jahr lang einmal pro Woche.\n\n'
      'Der Rentner Karl hat so den 22-jährigen Auszubildenden Samuel aus Eritrea kennengelernt. '
      '„Ich sollte ihm bei Briefen vom Amt helfen“, erzählt Karl. '
      '„Aber die verstehe ich als Deutscher auch nicht!“ '
      'Also gingen sie zusammen zu einer Beamtin und ließen sich alles erklären.\n\n'
      'Heute kocht Samuel für Karl, und Karl repariert Samuels Rad. '
      'Im August hat Samuel seine Einbürgerung gefeiert. '
      'Die Rede hielt Karl. '
      'Er hat dabei mehr geweint als alle Angehörigen.',
  questions: [
    ReadingChoice(
      question: 'Wobei wollte Karl Samuel zuerst helfen?',
      options: ['beim Kochen', 'beim Radfahren', 'bei Briefen vom Amt'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was wurde im August gefeiert?',
      options: [
        'Samuels Einbürgerung',
        'Karls Geburtstag',
        'das Ende der Ausbildung',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Karl verstand die Briefe sofort.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Karl war bei der Feier sehr gerührt.',
      answer: true,
    ),
  ],
);

const b1Reading79 = ReadingPassage(
  id: 'b1-reading-79',
  levelCode: 'B1',
  afterLessonId: 'b1-42-arguments',
  title: 'Schuluniform: pro und contra',
  titleTranslation: 'الزيّ المدرسي: مع وضدّ',
  text:
      'Soll an unserer Schule eine Uniform eingeführt werden?\n\n'
      'Leonie, Schülerin: Ich lehne das ab. '
      'Kleidung zeigt, wer ich bin. '
      'Einerseits verstehe ich das Argument mit den teuren Marken, andererseits gibt es dann eben Streit um Handys.\n\n'
      'Herr Aziz, Vater: Ich befürworte die Uniform. '
      'Morgens wird bei uns eine halbe Stunde über Hosen diskutiert!\n\n'
      'Frau Neumann, Lehrerin: Beide haben recht. '
      'Mein Kompromiss wäre ein Pullover mit dem Namen der Schule, und den Rest wählt jeder selbst. '
      'Damit wären die Marken weniger wichtig. '
      'Überzeugen konnte ich Leonie aber erst, als sie den Pullover selbst entwerfen durfte.',
  questions: [
    ReadingChoice(
      question: 'Was stört Herrn Aziz?',
      options: [
        'die teuren Marken',
        'die Diskussionen am Morgen',
        'der Streit um Handys',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was schlägt Frau Neumann vor?',
      options: [
        'eine ganze Uniform',
        'gar nichts zu ändern',
        'nur einen Pullover für alle',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Leonie ist gegen die Uniform.', answer: true),
    ReadingTrueFalse(
      statement: 'Der Pullover wird von der Lehrerin entworfen.',
      answer: false,
    ),
  ],
);

const b1Reading80 = ReadingPassage(
  id: 'b1-reading-80',
  levelCode: 'B1',
  afterLessonId: 'b1-43-reported-speech',
  title: 'Die jüngste Bürgermeisterin',
  titleTranslation: 'أصغر رئيسة بلدية',
  text:
      'Mit 26 Jahren ist Nele Hartwig Bürgermeisterin von Oberau geworden. '
      'Bei der Abstimmung gewann sie mit 51 Prozent, also mit genau elf Stimmen mehr als ihr Gegner.\n\n'
      'Einer Partei gehört sie nicht an. '
      '„Ich wollte nur, dass der Bus wieder fährt“, sagt sie. '
      '„Dafür habe ich Unterschriften gesammelt. '
      'Plötzlich war ich Politikerin.“\n\n'
      'Der Bus fährt inzwischen jede Stunde. '
      'Als Nächstes plant sie einen Jugendklub. '
      'Jeden Montag sitzt sie mit Kaffee vor dem Rathaus und hört den Bürgern zu. '
      'Auch ihr Gegner kommt vorbei. '
      'Er bringt die Milch mit.',
  questions: [
    ReadingChoice(
      question: 'Warum ging Nele Hartwig in die Politik?',
      options: [
        'Ihre Partei wollte es.',
        'Sie kämpfte für eine Busverbindung.',
        'Ihr Vater war Bürgermeister.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was macht sie montags?',
      options: [
        'Sie spricht mit den Bürgern.',
        'Sie fährt mit dem Bus.',
        'Sie besucht den Jugendklub.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Sie gewann mit sehr großem Abstand.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Mit ihrem Gegner versteht sie sich heute gut.',
      answer: true,
    ),
  ],
);

const b1Reading81 = ReadingPassage(
  id: 'b1-reading-81',
  levelCode: 'B1',
  afterLessonId: 'b1-44-text-connectors',
  title: 'Bestätigung Ihrer Anmeldung',
  titleTranslation: 'تأكيد تسجيلكم',
  text:
      'Betreff: Ihre Anmeldung zum Computerkurs\n\n'
      'Sehr geehrte Frau Benali,\n\n'
      'hiermit bestätigen wir Ihre Anmeldung zum Kurs „Tabellen leicht gemacht“. '
      'Er beginnt am 6. '
      'Mai um 18 Uhr in Raum 204. '
      'Beiliegend finden Sie die Rechnung über 95 Euro. '
      'Bitte überweisen Sie den Betrag fristgerecht bis zum 25. '
      'April, sonst können wir Ihren Platz nicht frei halten.\n\n'
      'Eine Absage ist bis eine Woche vor Kursbeginn kostenlos. '
      'Danach müssen wir die Hälfte berechnen.\n\n'
      'Einen eigenen Laptop brauchen Sie nicht, aber gern etwas Geduld. '
      'Bei Fragen wenden Sie sich bitte an Herrn Roth.\n\n'
      'Mit freundlichen Grüßen\n\n'
      'Volkshochschule Neustadt',
  questions: [
    ReadingChoice(
      question: 'Was muss Frau Benali bis zum 25. April machen?',
      options: ['den Kurs bezahlen', 'sich anmelden', 'einen Laptop kaufen'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Sie sagt am 4. Mai ab. Was passiert?',
      options: [
        'Es kostet nichts.',
        'Sie bezahlt die Hälfte.',
        'Sie bezahlt den vollen Preis.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Der Kurs findet am Abend statt.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Frau Benali muss ihren Computer mitbringen.',
      answer: false,
    ),
  ],
);

const b1Reading82 = ReadingPassage(
  id: 'b1-reading-82',
  levelCode: 'B1',
  afterLessonId: 'b1-44-text-connectors',
  title: 'Eine Bewerbung mit Humor',
  titleTranslation: 'طلب عمل بروح مرحة',
  text:
      'Sehr geehrter Herr Lorenz,\n\n'
      'in der Zeitung habe ich gelesen, dass Sie für Ihr Hotel einen Nachtportier suchen. '
      'Ich wende mich an Sie, weil ich dafür perfekt geeignet bin: Ich kann seit Jahren nicht schlafen.\n\n'
      'In den letzten sechs Jahren habe ich als Taxifahrer gearbeitet, folglich kenne ich die Stadt, schwierige Gäste und jede Geschichte. '
      'Außerdem spreche ich Arabisch, Französisch und Deutsch.\n\n'
      'Meinen Lebenslauf finden Sie in der Anlage. '
      'Über eine Rückmeldung würde ich mich sehr freuen. '
      'Rufen Sie gern auch um drei Uhr nachts an, ich bin wach.\n\n'
      'Mit freundlichen Grüßen\n\n'
      'Mourad Slimani',
  questions: [
    ReadingChoice(
      question: 'Für welche Stelle bewirbt sich Mourad?',
      options: ['als Taxifahrer', 'als Koch', 'als Nachtportier'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Warum passt die Arbeit laut Mourad zu ihm?',
      options: [
        'Er hat in Hotels gearbeitet.',
        'Er schläft nachts sowieso nicht.',
        'Er wohnt neben dem Hotel.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(statement: 'Mourad spricht drei Sprachen.', answer: true),
    ReadingTrueFalse(
      statement: 'Seinen Lebenslauf schickt er später.',
      answer: false,
    ),
  ],
);

const b1Reading83 = ReadingPassage(
  id: 'b1-reading-83',
  levelCode: 'B1',
  afterLessonId: 'b1-45-sentence-structure',
  title: 'Vom Büro in die Backstube',
  titleTranslation: 'من المكتب إلى المخبز',
  text:
      'Zwölf Jahre lang verkaufte Kristin Versicherungen. '
      'Mit 38 begann sie eine Umschulung zur Bäckerin. '
      'Ihre Mutter hielt das für einen Witz.\n\n'
      '„Der Wecker klingelt um zwei Uhr“, sagt sie. '
      '„In der ersten Woche habe ich im Mehl geschlafen.“ '
      'Ihr Ausbilder ist jünger als sie, die anderen Lehrlinge in der Berufsschule könnten fast ihre Kinder sein. '
      'Die Ausbildungsvergütung ist niedrig, deshalb verzichtet sie auf Urlaub.\n\n'
      'Warum macht sie das? '
      '„Früher wusste ich abends nicht, was ich den ganzen Tag getan hatte. '
      'Heute kann ich es essen.“ '
      'Nach der Lehre möchte sie die Meisterprüfung machen.',
  questions: [
    ReadingChoice(
      question: 'Wie reagierte Kristins Mutter?',
      options: [
        'Sie glaubte es zuerst nicht.',
        'Sie war sofort begeistert.',
        'Sie wollte mitmachen.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was gefällt Kristin an der neuen Arbeit?',
      options: ['die Uhrzeit', 'das hohe Gehalt', 'Man sieht ein Ergebnis.'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Kristin verdient jetzt mehr als früher.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Ihr Ausbilder ist nicht so alt wie sie.',
      answer: true,
    ),
  ],
);

const b1Reading84 = ReadingPassage(
  id: 'b1-reading-84',
  levelCode: 'B1',
  afterLessonId: 'b1-45-sentence-structure',
  title: 'Das Handwerk sucht Jugendliche',
  titleTranslation: 'الحِرف تبحث عن الشباب',
  text:
      'Wer heute einen Handwerker braucht, wartet oft monatelang. '
      'Der Fachkräftemangel im Handwerk wird immer größer: In unserer Region sind 340 Ausbildungsplätze frei.\n\n'
      'Der Handwerksbetrieb Yildiz hat deshalb eine Idee. '
      'Jugendliche dürfen eine Woche lang alles ausprobieren: Dächer decken, Wände streichen, Rohre reparieren. '
      'Noten interessieren die Chefin nicht. '
      '„Mir ist wichtig, dass jemand pünktlich ist und Fragen stellt“, sagt Sevda Yildiz.\n\n'
      'Drei Teilnehmer haben schon einen Vertrag bekommen. '
      'Einer von ihnen ist Jamal. '
      '„In der Schule war ich immer zu unruhig“, erzählt er. '
      '„Auf dem Dach ist das kein Problem. '
      'Man darf nur nicht herunterfallen.“',
  questions: [
    ReadingChoice(
      question: 'Was ist Frau Yildiz bei Jugendlichen wichtig?',
      options: ['gute Noten', 'Pünktlichkeit und Interesse', 'viel Erfahrung'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was dürfen die Jugendlichen bei der Firma?',
      options: [
        'eine Woche Urlaub machen',
        'die Schule nachholen',
        'verschiedene Arbeiten testen',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Im Handwerk fehlen zurzeit viele Leute.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Jamal war in der Schule sehr ruhig.',
      answer: false,
    ),
  ],
);
