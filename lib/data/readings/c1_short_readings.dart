import '../../models/reading.dart';

/// نصوص C1 القصيرة (تعليقات، أخبار، قواعد، رسائل… كيف قراءة امتحان C1): مع
/// الـ20 الأوائل في `c1_readings.dart`، نص لكل نهار من الـ112 متاع المستوى
/// (`docs/daily_content_plan.md`). محتوى أصلي، والأسماء والأماكن خيالية.

const c1Reading21 = ReadingPassage(
  id: 'c1-reading-21',
  levelCode: 'C1',
  afterLessonId: 'c1-01-insofar-clauses',
  title: 'Streitkultur im Aufzug',
  titleTranslation: 'ثقافة الخلاف في المصعد',
  text:
      'Letzte Woche blieb ich mit zwei Fremden vierzig Minuten im Aufzug stecken. '
      'Zum Thema wurde rasch das Tempolimit, eine Kontroverse, die sich für enge Räume nur bedingt eignet.\n\n'
      'Bemerkenswert war das Ergebnis insofern, als niemand den anderen überzeugte und dennoch alle klüger ausstiegen. '
      'Da keiner weglaufen konnte, musste jeder zuhören. '
      'Wer sein Argument untermauern wollte, tat dies leise, denn die Luft war knapp.\n\n'
      'Inwieweit sich das Modell auf Parlamente übertragen lässt, sei dahingestellt. '
      'Plausibel erscheint es mir allemal. '
      'Der Techniker, der uns befreite, wurde übrigens gebeten, noch fünf Minuten zu warten: Wir seien gerade bei der Prämisse.',
  questions: [
    ReadingChoice(
      question: 'Warum verlief das Gespräch nach Ansicht des Autors fruchtbar?',
      options: [
        'Alle waren derselben Meinung.',
        'Niemand konnte dem Gespräch entkommen.',
        'Der Techniker vermittelte.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was zeigt die Bitte an den Techniker?',
      options: [
        'Die drei wollten weiterdiskutieren.',
        'Die Tür war noch blockiert.',
        'Sie hatten Angst vor dem Ausstieg.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement:
          'Einer der Fremden änderte seine Haltung zum Tempolimit vollständig.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Autor hält die Idee, so auch im Parlament zu diskutieren, für einleuchtend.',
      answer: true,
    ),
  ],
);

const c1Reading22 = ReadingPassage(
  id: 'c1-reading-22',
  levelCode: 'C1',
  afterLessonId: 'c1-01-insofar-clauses',
  title: 'Der Storch und die Geburtenrate',
  titleTranslation: 'اللقلق ومعدّل الولادات',
  text:
      'Wo viele Störche nisten, kommen mehr Kinder zur Welt. '
      'Die Zahlen stimmen, der Trugschluss ist trotzdem perfekt: Auf dem Land gibt es eben beides häufiger, Störche wie kinderreiche Familien.\n\n'
      'Solche Scheinbeweise bestimmen so manchen öffentlichen Diskurs. '
      'Soweit sie komisch sind, richten sie keinen Schaden an. '
      'Heikel wird es, wenn man damit über Schulen oder Krankenhäuser entscheidet.\n\n'
      'Entkräften lassen sie sich mit einer einzigen Frage: Was könnte sonst noch dahinterstecken? '
      'Meine Großmutter stellte sie ständig, allerdings meinem Großvater, wenn er spät nach Hause kam. '
      'An Störche glaubte sie ebenso wenig wie an Überstunden.',
  questions: [
    ReadingChoice(
      question: 'Wie erklärt der Text den Zusammenhang zwischen Störchen und Geburten?',
      options: [
        'Störche mögen Kinder.',
        'Beides hängt mit dem Leben auf dem Land zusammen.',
        'Die Zahlen wurden gefälscht.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wann hält der Autor falsche Schlüsse für gefährlich?',
      options: [
        'wenn man über sie lacht',
        'wenn Großeltern sie verbreiten',
        'wenn sie politische Entscheidungen bestimmen',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die genannten Zahlen über Störche und Kinder sind falsch.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Großmutter zweifelte an den Erklärungen ihres Mannes.',
      answer: true,
    ),
  ],
);

const c1Reading23 = ReadingPassage(
  id: 'c1-reading-23',
  levelCode: 'C1',
  afterLessonId: 'c1-02-let-alone',
  title: 'Der aufgeschobene Kaffee',
  titleTranslation: 'القهوة المؤجّلة',
  text:
      'Im Café Morgenrot kann man zwei Kaffee bezahlen und nur einen trinken. '
      'Der zweite wird an einer Tafel notiert. '
      'Wer sich keinen leisten kann, geschweige denn ein Stück Torte, bestellt „einen von der Tafel“.\n\n'
      'Wirtin Danuta Wolny räumt mit einem Missverständnis auf: „Damit bekämpft man keine Armut, erst recht keine prekären Arbeitsverhältnisse. '
      'Dafür braucht es einen funktionierenden Sozialstaat.“ '
      'Ihr gehe es um Teilhabe, also darum, dass jemand im Warmen sitze, ohne sich erklären zu müssen.\n\n'
      'Missbrauch? '
      'Einmal habe ein Mann im Maßanzug von der Tafel bestellt. '
      'Er habe geweint. '
      'Man sehe, sagt sie, den Leuten eben nicht an, was ihnen fehle.',
  questions: [
    ReadingChoice(
      question: 'Worum geht es der Wirtin vor allem?',
      options: [
        'um höhere Einnahmen',
        'um die Abschaffung der Armut',
        'um die Möglichkeit, dazuzugehören',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was will sie mit dem Beispiel des Mannes sagen?',
      options: [
        'Not ist nicht immer äußerlich erkennbar.',
        'Reiche nutzen das Angebot aus.',
        'Die Regeln müssen strenger werden.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Wer von der Tafel bestellt, muss seine Lage begründen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Frau Wolny sieht die Politik in der Verantwortung.',
      answer: true,
    ),
  ],
);

const c1Reading24 = ReadingPassage(
  id: 'c1-reading-24',
  levelCode: 'C1',
  afterLessonId: 'c1-02-let-alone',
  title: 'Die Rechnung am Elternabend',
  titleTranslation: 'الحساب في اجتماع الأولياء',
  text:
      '„Es sind ja nur zwölf Euro.“ '
      'Dieser Satz fällt an Elternabenden, wenn es um den Zoo, den Zirkus oder das Klassenfoto geht. '
      'Bei vier Ausflügen und drei Kindern werden daraus hundertvierundvierzig, ganz zu schweigen von Turnschuhen.\n\n'
      'Wer wenig verdient, meldet sich dann nicht. '
      'Er sagt, das Kind sei leider krank. '
      'Lehrerin Vesna Kolar kennt diese Krankheit. '
      'Sie tritt auffallend oft an Ausflugstagen auf.\n\n'
      'Seit zwei Jahren steht deshalb eine Keksdose im Lehrerzimmer. '
      'Jeder wirft hinein, was er kann, und niemand erfährt, wer etwas herausnimmt. '
      'Chancengleichheit sei das noch lange nicht, sagt Kolar. '
      'Aber die Krankheit sei seither fast ausgestorben.',
  questions: [
    ReadingChoice(
      question: 'Warum melden sich manche Eltern nicht zu Wort?',
      options: [
        'Sie sind an Ausflügen nicht interessiert.',
        'Sie verschweigen, dass ihnen das Geld fehlt.',
        'Sie haben den Termin vergessen.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was ist das Besondere an der Keksdose?',
      options: [
        'Geben und Nehmen bleiben anonym.',
        'Nur Lehrer dürfen sie benutzen.',
        'Alle zahlen denselben Betrag.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Mit „Krankheit“ ist hier eine Ausrede gemeint.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Frau Kolar hält das Problem der Benachteiligung für gelöst.',
      answer: false,
    ),
  ],
);

const c1Reading25 = ReadingPassage(
  id: 'c1-reading-25',
  levelCode: 'C1',
  afterLessonId: 'c1-03-restrictive-connectors',
  title: 'Paragraf elf, Absicht unbekannt',
  titleTranslation: 'المادة الحادية عشرة، القصد مجهول',
  text:
      'Nach einer Verordnung aus dem Jahr 1911 darf in Seefelden niemand nach 22 Uhr „mit Geflügel lustwandeln“. '
      'Aufgehoben wurde sie nie, nur dass sich niemand mehr daran erinnerte.\n\n'
      'Bis Studentin Ruth Ebner sie im Archiv entdeckte und die Rechtslage prüfen ließ. '
      'Das Ergebnis: Die Vorschrift gilt, wobei das Bußgeld von drei Mark allenfalls symbolisch zu verstehen sei.\n\n'
      'Seither treffen sich jeden Freitag Dutzende Bürger mit Hühnern, Enten und einem Schwan am Marktplatz, und zwar um 21.59 Uhr. '
      'Der Gemeinderat müsste die Verordnung nun streichen, zögert aber. '
      'Der Wirt am Platz hat beantragt, eine Ausnahmeregelung zu schaffen: für mehr Geflügel, unter Vorbehalt der Reinigung.',
  questions: [
    ReadingChoice(
      question: 'Was ergab die Prüfung?',
      options: [
        'Die Vorschrift wurde bereits 1920 gestrichen.',
        'Die Vorschrift ist noch gültig.',
        'Das Bußgeld wurde erhöht.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum ist der Wirt für die Treffen?',
      options: [
        'Vermutlich profitiert er von den Gästen.',
        'Er züchtet selbst Enten.',
        'Er sitzt im Gemeinderat.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement:
          'Die Bürger brechen die Vorschrift jeden Freitag um Mitternacht.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Eine Studentin stieß auf die alte Regelung.',
      answer: true,
    ),
  ],
);

const c1Reading26 = ReadingPassage(
  id: 'c1-reading-26',
  levelCode: 'C1',
  afterLessonId: 'c1-03-restrictive-connectors',
  title: 'Wie ein Gesetz entsteht',
  titleTranslation: 'كيف يولد قانون',
  text:
      'Leserin Maja, 16, fragt: Warum dauert ein Gesetzgebungsverfahren so lange?\n\n'
      'Weil Eile schlechte Gesetze macht. '
      'Jeder Gesetzentwurf wird mehrfach beraten, Fachleute werden angehört, Länder reden mit. '
      'Erst dann wird er verabschiedet.\n\n'
      'Das wirkt umständlich, schützt aber vor Überraschungen. '
      'Manche Gesetzeslücke fällt nämlich erst auf, wenn jemand gründlich nachfragt. '
      'So sollte einmal das Mitführen von Messern auf Volksfesten verboten werden, wobei niemand an die Würstchenbuden gedacht hatte.\n\n'
      'Umgekehrt gilt freilich: Wer jahrelang prüft, will mitunter gar nicht entscheiden. '
      'Woran man den Unterschied erkennt? '
      'An der Frage nach dem Datum. '
      'Wer sorgfältig arbeitet, nennt eines. '
      'Wer verzögert, verweist auf den Vorbehalt eines Kollegen, der gerade im Urlaub ist.',
  questions: [
    ReadingChoice(
      question: 'Worin sieht der Text den Nutzen langer Beratungen?',
      options: [
        'Fehler werden rechtzeitig entdeckt.',
        'Politiker lernen sich besser kennen.',
        'Die Kosten sinken.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Woran erkennt man laut Text bewusste Verzögerung?',
      options: [
        'an der Zahl der Fachleute',
        'daran, dass kein Termin genannt wird',
        'an der Länge des Textes',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Beim Messerverbot hatte man eine praktische Folge übersehen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Autor verteidigt jede Verzögerung.',
      answer: false,
    ),
  ],
);

const c1Reading27 = ReadingPassage(
  id: 'c1-reading-27',
  levelCode: 'C1',
  afterLessonId: 'c1-04-zero-conditional-inversion',
  title: 'Stromausfall in der Kantstraße',
  titleTranslation: 'انقطاع الكهرباء في شارع كانت',
  text:
      'Sollte bei Ihnen einmal elf Stunden der Strom ausfallen, wünsche ich Ihnen Nachbarn wie meine. '
      'Kaum war es dunkel, bildete sich im Treppenhaus eine Art Krisenstab, bestehend aus einer Hebamme, einem Koch und einem Jungen mit Stirnlampe.\n\n'
      'Hätte jemand vorher gefragt, wer für den Ernstfall gewappnet sei, wäre es still geblieben. '
      'Nun brachte einer Kerzen, ein anderer den Inhalt seines Gefrierfachs. '
      'Gegen Mitternacht aßen siebzehn Menschen Garnelen.\n\n'
      'Zugespitzt hat sich die Lage erst, als das Licht wiederkam: Man sah plötzlich, wer im Schlafanzug war. '
      'Seitdem schlagen Einzelne vor, die Sicherung einmal im Monat herauszudrehen, sei es auch nur für ein Stündchen.',
  questions: [
    ReadingChoice(
      question: 'Was überraschte an den Nachbarn?',
      options: [
        'Sie halfen sich, ohne vorbereitet zu sein.',
        'Sie hatten einen genauen Plan.',
        'Sie gerieten sofort in Panik.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was bedeutet der Vorschlag am Schluss?',
      options: [
        'Man möchte Strom sparen.',
        'Man wünscht sich die Gemeinschaft zurück.',
        'Die Leitungen müssen geprüft werden.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Lebensmittel wurden gemeinsam gegessen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Strom fiel nur für kurze Zeit aus.',
      answer: false,
    ),
  ],
);

const c1Reading28 = ReadingPassage(
  id: 'c1-reading-28',
  levelCode: 'C1',
  afterLessonId: 'c1-04-zero-conditional-inversion',
  title: 'Proben für das Schlimmste',
  titleTranslation: 'تدريب على الأسوأ',
  text:
      'Katastrophenforscherin Ilka Neumayr im Gespräch\n\n'
      'Was macht gutes Krisenmanagement aus?\n\n'
      'Langeweile. '
      'Haben alle ihre Aufgaben hundertmal geübt, passiert nichts Aufregendes. '
      'Eskalation beginnt meist mit jemandem, der improvisiert und dabei gefilmt werden möchte.\n\n'
      'Und die Bevölkerung?\n\n'
      'Die wird unterschätzt. '
      'Von Massenpanik liest man ständig, tatsächlich helfen die Leute einander. '
      'Resilienz entsteht nicht durch Vorräte, sondern durch Bekanntschaften. '
      'Wer im Notfall klingeln kann, ist besser dran als jemand mit neunzig Dosen Ravioli.\n\n'
      'Sie selbst haben also keine Vorräte?\n\n'
      'Doch, sechs Dosen. '
      'Käme es zum Engpass, würde ich damit bei der Nachbarin klingeln. '
      'Sie hat einen Gaskocher und, soweit ich weiß, einen Öffner.',
  questions: [
    ReadingChoice(
      question: 'Was hält Frau Neumayr für die größte Gefahr?',
      options: [
        'Personen, die sich in Szene setzen',
        'zu viele Übungen',
        'hilfsbereite Nachbarn',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was schützt ihrer Ansicht nach am besten?',
      options: [
        'große Vorräte',
        'gute Kontakte in der Umgebung',
        'schnelle Nachrichten',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Sie meint, dass Menschen in Krisen meist in Panik geraten.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Sie würde im Notfall mit der Nachbarin zusammenarbeiten.',
      answer: true,
    ),
  ],
);

const c1Reading29 = ReadingPassage(
  id: 'c1-reading-29',
  levelCode: 'C1',
  afterLessonId: 'c1-05-text-connectors',
  title: 'Glosse: Das Meeting über Meetings',
  titleTranslation: 'مقال ساخر: اجتماع عن الاجتماعات',
  text:
      'Studien zufolge verbringen Angestellte ein Drittel ihrer Zeit in Besprechungen. '
      'Infolgedessen berief unser Vorstand eine Besprechung ein, um deren Zahl zu senken.\n\n'
      'Zunächst wurde eine Arbeitsgruppe gebildet. '
      'Diese gründete ferner zwei Untergruppen, eine für lange und eine für überflüssige Sitzungen. '
      'Gleichwohl kam man voran: Nach sechs Terminen stand fest, dass sechs Termine zu viel seien.\n\n'
      'Überdies einigte man sich auf Stehtische. '
      'Wer stehe, rede kürzer. '
      'Indes brachten die Kollegen bald Barhocker mit.\n\n'
      'Das Ergebnis wurde mithin vertagt. '
      'Nichtsdestotrotz spricht der Vorstand von einem Erfolg, und ich kann ihm nur zustimmen: Den Bericht darüber habe ich während der Sitzung geschrieben.',
  questions: [
    ReadingChoice(
      question: 'Worüber macht sich die Autorin oder der Autor lustig?',
      options: [
        'über faule Kollegen',
        'darüber, dass Sitzungen mit Sitzungen bekämpft werden',
        'über schlechte Möbel',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welche Wirkung hatten die Stehtische?',
      options: [
        'Man umging den Zweck, indem man sich setzte.',
        'Die Gespräche wurden kürzer.',
        'Niemand kam mehr.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Vorstand gibt zu, dass das Projekt gescheitert ist.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Text entstand während einer Besprechung.',
      answer: true,
    ),
  ],
);

const c1Reading30 = ReadingPassage(
  id: 'c1-reading-30',
  levelCode: 'C1',
  afterLessonId: 'c1-05-text-connectors',
  title: 'Gastbeitrag: Lob der Lücke',
  titleTranslation: 'مقال ضيف: مديح الفراغ',
  text:
      'Wer heute wartet, wartet nicht mehr. '
      'Er wischt. '
      'Zwischen Bäcker und Bus passt mühelos ein halbes Feuilleton. '
      'Ich halte das für einen Verlust, und zwar ausgerechnet als jemand, der vom Schreiben lebt.\n\n'
      'Gute Einfälle kommen selten beim Lesen, sondern kurz danach, beim Starren aus dem Fenster. '
      'Des Weiteren verlernt, wer jede Pause füllt, sich selbst auszuhalten. '
      'Somit ist Langeweile kein Mangel, vielmehr der Boden, auf dem etwas wächst.\n\n'
      'Man wird mir vorhalten, das sei nostalgisch. '
      'Mag sein. '
      'Dennoch bitte ich Sie, diesen Text nun wegzulegen und drei Minuten lang nichts zu tun. '
      'Mein Honorar habe ich ja bereits bekommen.',
  questions: [
    ReadingChoice(
      question: 'Welche These vertritt der Text?',
      options: [
        'Lesen macht dumm.',
        'Leere Zeit ist für Ideen notwendig.',
        'Zeitungen sind überholt.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welchen Einwand nimmt der Autor vorweg?',
      options: [
        'Er sehne sich bloß nach früher.',
        'Er verdiene zu viel.',
        'Er schreibe zu lang.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Autor selbst verdient sein Geld mit Texten.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Er meint, man solle Pausen sinnvoll mit Lektüre füllen.',
      answer: false,
    ),
  ],
);

const c1Reading31 = ReadingPassage(
  id: 'c1-reading-31',
  levelCode: 'C1',
  afterLessonId: 'c1-06-konjunktiv-one-wish',
  title: 'Laudatio auf einen Hausschlüssel',
  titleTranslation: 'كلمة تكريم لمفتاح بيت',
  text:
      'Sehr verehrte Trauergemeinde,\n\n'
      'wir sind hier versammelt, um einen Schlüssel zu würdigen, der gestern in den Gully der Lindenstraße gefallen ist. '
      'Er wurde neunzehn Jahre alt.\n\n'
      'Ihm gebührt Dank. '
      'Er öffnete Türen, Bierflaschen und einmal, unter großem Pathos, ein Aquarium. '
      'Nie hat er sich beklagt, auch nicht, als wir ihn nachts für den Fahrradschlüssel hielten.\n\n'
      'Wie dem auch sei: Es lebe der Schlüsseldienst! '
      'Er möge weiterhin erreichbar und halbwegs bezahlbar bleiben. '
      'Erheben wir nun das Glas, das wir leider aus der Kneipe holen mussten, da wir ja nicht in die Wohnung kommen.\n\n'
      'Möge der Neue ebenso treu sein und besser schwimmen.',
  questions: [
    ReadingChoice(
      question: 'Was ist der Anlass der Rede?',
      options: [
        'der Tod eines Verwandten',
        'der Verlust eines Gegenstands',
        'die Eröffnung einer Kneipe',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Worauf beruht der Humor des Textes?',
      options: [
        'Über etwas Alltägliches wird feierlich gesprochen.',
        'Jemand verwechselt die Namen.',
        'Die Gäste kennen einander nicht.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement:
          'Der Schlüssel wurde manchmal auch als Flaschenöffner benutzt.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Trauernden haben bereits wieder Zugang zur Wohnung.',
      answer: false,
    ),
  ],
);

const c1Reading32 = ReadingPassage(
  id: 'c1-reading-32',
  levelCode: 'C1',
  afterLessonId: 'c1-06-konjunktiv-one-wish',
  title: 'Die Rede, die keiner hielt',
  titleTranslation: 'الخطاب الذي لم يُلقَ',
  text:
      'Zur jährlichen Gedenkfeier im ehemaligen Lager Hochfeld war der Minister als Festredner angekündigt. '
      'Er erschien, stellte sich ans Mikrofon und schwieg.\n\n'
      'Nach einer Weile bat er Frau Rosen, 96, nach vorn. '
      'Sie hatte dort zwei Jahre ihrer Kindheit verbracht. '
      '„Mir steht es nicht zu, über Ihr Leben zu sprechen“, sagte er. '
      '„Man höre ihr zu.“\n\n'
      'Sie sprach vier Minuten, ohne jedes Pathos, über ein Mädchen, das ihr das Lesen beigebracht hatte, mit einem Stock im Sand. '
      'Dessen Namen nannte sie dreimal.\n\n'
      'Eine würdigere Form des Gedenkens hat diese Stätte selten erlebt. '
      'Der vorbereitete Text des Ministers blieb ungelesen.',
  questions: [
    ReadingChoice(
      question: 'Warum hielt der Minister seine Rede nicht?',
      options: [
        'Er hatte seine Stimme verloren.',
        'Er wollte eine Betroffene zu Wort kommen lassen.',
        'Er war schlecht vorbereitet.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wovon erzählte Frau Rosen?',
      options: [
        'von einem Mädchen, dem sie viel verdankt',
        'von ihrer politischen Arbeit',
        'vom Bau der Gedenkstätte',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Frau Rosen sprach sehr pathetisch.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Text bewertet das Verhalten des Ministers positiv.',
      answer: true,
    ),
  ],
);

const c1Reading33 = ReadingPassage(
  id: 'c1-reading-33',
  levelCode: 'C1',
  afterLessonId: 'c1-07-konjunktiv-two-polite',
  title: 'Frieden am Gartenzaun',
  titleTranslation: 'سلام عند سياج الحديقة',
  text:
      'Wäre es übertrieben, bei zwei Kleingärtnern von Diplomatie zu sprechen? '
      'Keineswegs. '
      'Seit dem Frühjahr herrschte zwischen Parzelle 8 und 9 ein Embargo: keine Leiter, kein Zucker, kein Gruß. '
      'Schuld war ein Kirschbaum mit grenzüberschreitenden Ästen.\n\n'
      'Vermittlerin wurde die elfjährige Frida, Enkelin der einen und Freundin der anderen Seite. '
      'Beim Gipfeltreffen auf dem Kompost fragte sie: „Dürfte ich vorschlagen, dass ihr die Kirschen einfach esst?“\n\n'
      'Beide machten Zugeständnisse. '
      'Die Äste bleiben, die Ernte wird geteilt, die Kerne darf jeder in den eigenen Garten spucken. '
      'Der Waffenstillstand hält nun seit sieben Wochen. '
      'Die Vögel, bislang nicht am Tisch, haben ihn allerdings nie anerkannt.',
  questions: [
    ReadingChoice(
      question: 'Was löste den Streit aus?',
      options: [
        'Äste ragten über die Grenze.',
        'Jemand stahl Kirschen.',
        'Eine Leiter ging verloren.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wer brachte die Lösung?',
      options: [
        'der Vorstand des Vereins',
        'ein Kind mit Bindung an beide Seiten',
        'ein Anwalt',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Der Baum wurde schließlich gefällt.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Text beschreibt einen Nachbarschaftsstreit mit Wörtern aus der Politik.',
      answer: true,
    ),
  ],
);

const c1Reading34 = ReadingPassage(
  id: 'c1-reading-34',
  levelCode: 'C1',
  afterLessonId: 'c1-07-konjunktiv-two-polite',
  title: 'Die Kunst des höflichen Nein',
  titleTranslation: 'فنّ الرفض المهذّب',
  text:
      'Wer nie Nein sagt, dessen Ja ist wertlos. '
      'Taktvoll abzulehnen, ist jedoch schwieriger, als man meint. '
      'Drei Vorschläge von Unterhändlerin Amal Farouk, die früher Friedensgespräche begleitete:\n\n'
      'Erstens: Danken Sie, bevor Sie ablehnen, aber nur einmal. '
      'Zweimal klingt nach schlechtem Gewissen.\n\n'
      'Zweitens: Nennen Sie höchstens einen Grund. '
      'Drei Gründe laden dazu ein, sie einzeln zu widerlegen.\n\n'
      'Drittens: Bieten Sie etwas anderes an, sofern Sie es ernst meinen. '
      '„Es wäre mir lieber, wenn wir im März darüber sprächen“ '
      'ist ein Angebot. '
      '„Irgendwann mal“ '
      'ist eine Lüge.\n\n'
      'Fingerspitzengefühl, so Farouk, bedeute nicht, unklar zu bleiben. '
      'Wer seinem Gegenüber falsche Hoffnungen mache, sei nicht höflich, sondern feige.',
  questions: [
    ReadingChoice(
      question: 'Warum rät sie von mehreren Begründungen ab?',
      options: [
        'Man macht sich dadurch angreifbar.',
        'Man wirkt dadurch arrogant.',
        'Das kostet zu viel Zeit.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was versteht sie unter Taktgefühl?',
      options: [
        'jede Ablehnung zu vermeiden',
        'klar und zugleich respektvoll zu sein',
        'sich mehrfach zu bedanken',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Unbestimmte Vertröstungen hält sie für unehrlich.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Sie empfiehlt, sich so oft wie möglich zu bedanken.',
      answer: false,
    ),
  ],
);

const c1Reading35 = ReadingPassage(
  id: 'c1-reading-35',
  levelCode: 'C1',
  afterLessonId: 'c1-08-reported-speech-mixed',
  title: 'Das Dementi des Bäckers',
  titleTranslation: 'نفي الخبّاز',
  text:
      'Der „Stadtbote“ '
      'berichtete am Montag, Bäcker Lorenz verwende seit Jahren Fertigteig. '
      'Dieser dementierte umgehend. '
      'Er habe nie anderen Teig verwendet als seinen eigenen, bekräftigte er, und wer etwas anderes behaupte, solle um drei Uhr früh vorbeikommen.\n\n'
      'Die Zeitung räumte daraufhin ein, das Zitat stamme von einem Mitbewerber. '
      'Man habe die Worte „soll angeblich“ '
      'aus Platzgründen gestrichen.\n\n'
      'Meinungsmache sei das keine gewesen, beteuerte der Chefredakteur, allenfalls Kürze. '
      'Am Dienstag um drei standen dennoch elf Leser vor der Backstube. '
      'Lorenz ließ sie kneten. '
      'Die Berichterstattung vom Mittwoch fiel entsprechend milde aus, der Redakteur hatte noch Mehl im Haar.',
  questions: [
    ReadingChoice(
      question: 'Was war an dem Bericht problematisch?',
      options: [
        'Eine unsichere Behauptung wurde als Gewissheit gedruckt.',
        'Der Name war falsch geschrieben.',
        'Der Artikel war zu lang.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie entkräftete Lorenz den Vorwurf?',
      options: [
        'Er verklagte die Zeitung.',
        'Er ließ die Leute bei der Arbeit mitmachen.',
        'Er zeigte seine Rechnungen.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Behauptung kam von einem Konkurrenten.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement:
          'Der Chefredakteur gab zu, absichtlich Stimmung gemacht zu haben.',
      answer: false,
    ),
  ],
);

const c1Reading36 = ReadingPassage(
  id: 'c1-reading-36',
  levelCode: 'C1',
  afterLessonId: 'c1-08-reported-speech-mixed',
  title: 'Anzeige oder Artikel?',
  titleTranslation: 'إعلان أم مقال؟',
  text:
      '„Diese Matratze hat mein Leben verändert“, stand vorige Woche in einem Magazin, zwischen einem Porträt und einem Kochrezept. '
      'Dass es sich um eine bezahlte Anzeige handelte, verriet ein Wort in Schriftgröße vier.\n\n'
      'Der Verlag bestreitet den Vorwurf der Schleichwerbung. '
      'Der Hinweis sei vorhanden gewesen, man habe ihn bloß „zurückhaltend gestaltet“. '
      'Eine Leserin entgegnete, zurückhaltend sei auch ihre Katze, die finde man aber.\n\n'
      'Medienwissenschaftler warnen, dass gerade solche Texte meinungsbildend wirkten, weil man sie arglos lese. '
      'Ihr Rat: Wo kein einziger Nachteil genannt werde, habe vermutlich jemand bezahlt.\n\n'
      'Dieser Text wurde übrigens von niemandem bezahlt. '
      'Der Nachteil: Er endet abrupt.',
  questions: [
    ReadingChoice(
      question: 'Wie war die Anzeige gekennzeichnet?',
      options: [
        'überhaupt nicht',
        'mit einem großen Hinweis',
        'mit einem winzigen Wort',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Woran lässt sich verdeckte Werbung erkennen?',
      options: [
        'Sie erwähnt ausschließlich Vorteile.',
        'Sie steht immer neben Rezepten.',
        'Sie enthält viele Zitate.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Verlag gab zu, die Leser getäuscht zu haben.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Leserin antwortete mit einem humorvollen Vergleich.',
      answer: true,
    ),
  ],
);

const c1Reading37 = ReadingPassage(
  id: 'c1-reading-37',
  levelCode: 'C1',
  afterLessonId: 'c1-09-subjective-modality-nuances',
  title: 'Der Einbrecher, der abwusch',
  titleTranslation: 'اللصّ الذي غسل الصحون',
  text:
      'Anscheinend ist in der Nacht zum Freitag jemand in die Wohnung von Familie Radtke eingedrungen. '
      'Gestohlen wurde nichts. '
      'Mutmaßlich hat der Täter jedoch gespült, zwei Hemden gebügelt und die Katze gebürstet.\n\n'
      'Die Polizei steht vor einem Rätsel. '
      'Ein Delikt liege zweifellos vor, sagt Kommissarin Lüders, nur welches? '
      'Als Indiz gilt ein Zettel: „Bitte die Pfanne einweichen!“\n\n'
      'Frau Radtke will die Handschrift erkannt haben. '
      'Es dürfte sich um ihre Schwiegermutter handeln, die noch einen Schlüssel besitzt. '
      'Diese bestreitet scheinbar empört jede Beteiligung.\n\n'
      'Auf eine Festnahme wird verzichtet. '
      'Herr Radtke hat das Schloss ausgetauscht, allerdings erst, nachdem auch die Fenster geputzt waren.',
  questions: [
    ReadingChoice(
      question: 'Wen hat Frau Radtke in Verdacht?',
      options: ['ein Mitglied der Familie', 'einen Nachbarn', 'die Putzfrau'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was deutet das Ende an?',
      options: [
        'Herr Radtke fürchtet sich.',
        'Herr Radtke fand die Hilfe ganz praktisch.',
        'Der Täter wurde bestraft.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(statement: 'Aus der Wohnung fehlt Geld.', answer: false),
    ReadingTrueFalse(
      statement: 'Am Tatort wurde eine schriftliche Nachricht hinterlassen.',
      answer: true,
    ),
  ],
);

const c1Reading38 = ReadingPassage(
  id: 'c1-reading-38',
  levelCode: 'C1',
  afterLessonId: 'c1-09-subjective-modality-nuances',
  title: 'Warum wir Krimis lieben',
  titleTranslation: 'لماذا نحبّ الروايات البوليسية',
  text:
      'Die Kriminalität sinkt seit Jahren, die Zahl der Fernsehkommissare steigt. '
      'In manchen Landkreisen dürften mittlerweile mehr Leichen gedreht als gefunden werden.\n\n'
      'Woran liegt das? '
      'Man mag mutmaßen, der Mensch sei eben grausam. '
      'Wahrscheinlicher scheint mir das Gegenteil: Im Krimi wird jede Straftat aufgeklärt, spätestens um 21.45 Uhr. '
      'Wo sonst gibt es eine derart zuverlässige Gerechtigkeit?\n\n'
      'Echte Ermittler müssen darüber lachen. '
      'Eine Fahndung bestehe zu neunzig Prozent aus Formularen, erzählte mir einer. '
      'Komplizen verrieten sich selten beim Schach, eher durch einen Parkschein.\n\n'
      'Abends schaue er trotzdem Krimis. '
      'Er wolle, sagt er, wenigstens einmal am Tag einen Fall abschließen.',
  questions: [
    ReadingChoice(
      question: 'Wie erklärt der Autor die Beliebtheit von Krimis?',
      options: [
        'Am Ende siegt verlässlich das Recht.',
        'Die Menschen genießen Gewalt.',
        'Es geschehen immer mehr Verbrechen.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie sieht die echte Polizeiarbeit aus?',
      options: [
        'überwiegend bürokratisch',
        'dauernd gefährlich',
        'meist abends',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der befragte Ermittler verabscheut Krimis.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'In Wirklichkeit nimmt die Zahl der Verbrechen ab.',
      answer: true,
    ),
  ],
);

const c1Reading39 = ReadingPassage(
  id: 'c1-reading-39',
  levelCode: 'C1',
  afterLessonId: 'c1-10-hedging',
  title: 'Darf man Mammuts zurückholen?',
  titleTranslation: 'هل يجوز إحياء الماموث؟',
  text:
      'Genau genommen wäre es kein Mammut, sondern ein Elefant mit dickem Fell. '
      'Forscher wollen dessen Erbgut gentechnisch so verändern, dass er Kälte verträgt. '
      'Gewissermaßen eine Kopie aus dem Gedächtnis.\n\n'
      'Befürworter hoffen, die Tiere könnten unter Umständen das Klima in Sibirien stabilisieren. '
      'Gegner fragen, wer die Elefantenkühe um ihre Meinung gebeten habe, die solche Kälber austragen müssten.\n\n'
      'Die Ethikerin Dr. '
      'Noor Haddad hält die Debatte für tendenziell unehrlich. '
      '„Wir retten lieber spektakulär, was tot ist, als mühsam, was noch lebt.“ '
      'Für das Geld ließen sich im engeren Sinne lebendige Arten schützen, darunter ein sehr unscheinbarer Käfer. '
      'Ihm fehle leider das Fell für die Titelseite.',
  questions: [
    ReadingChoice(
      question: 'Was entstünde bei dem Projekt eigentlich?',
      options: [
        'ein echtes Mammut',
        'ein veränderter Elefant',
        'ein neuer Käfer',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welche Kritik äußert Dr. Haddad?',
      options: [
        'Man vernachlässigt bedrohte, aber unauffällige Arten.',
        'Die Technik ist noch zu teuer für Sibirien.',
        'Mammuts schaden dem Klima.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Für das Vorhaben würden Elefantenkühe gebraucht.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Dr. Haddad befürwortet das Projekt ohne Einschränkung.',
      answer: false,
    ),
  ],
);

const c1Reading40 = ReadingPassage(
  id: 'c1-reading-40',
  levelCode: 'C1',
  afterLessonId: 'c1-10-hedging',
  title: 'Das Formular in der Schublade',
  titleTranslation: 'الاستمارة في الدرج',
  text:
      'Vor drei Jahren habe ich eine Patientenverfügung ausgefüllt, bei Kaffee und Pflaumenkuchen. '
      'Genau genommen hat meine Tochter gefragt und ich habe geantwortet.\n\n'
      'Zuerst war es beklemmend. '
      'Darf man bei Kuchen über Beatmung reden? '
      'Unter Umständen gerade dann. '
      'Bei der Organspende musste ich nicht überlegen: Wer meine Leber haben möchte, dem sei sie gegönnt, sie hat Humor.\n\n'
      'Schwieriger war die Frage, was für mich ein gutes Leben sei. '
      'Ich schrieb: Solange ich Musik erkenne. '
      'Meine Tochter fragte: Auch Schlager? '
      'Wir haben sehr gelacht.\n\n'
      'Es war gewissermaßen unser ehrlichstes Gespräch. '
      'Das Papier liegt in der Schublade, bei den Kerzen. '
      'Man findet es, wenn es dunkel wird.',
  questions: [
    ReadingChoice(
      question: 'Wie empfand die Person das Gespräch im Rückblick?',
      options: ['als überflüssig', 'als besonders aufrichtig', 'als Streit'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Woran macht sie Lebensqualität fest?',
      options: [
        'an der Fähigkeit, Musik wahrzunehmen',
        'am Essen von Kuchen',
        'an der Unabhängigkeit von der Tochter',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Sie lehnt es ab, Organe zu spenden.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Trotz des ernsten Themas wurde gelacht.',
      answer: true,
    ),
  ],
);

const c1Reading41 = ReadingPassage(
  id: 'c1-reading-41',
  levelCode: 'C1',
  afterLessonId: 'c1-11-nominal-style-complex',
  title: 'Bereitstellung einer Gießkanne',
  titleTranslation: 'توفير مرشّة',
  text:
      'Unter Maßgabe der „Richtlinie zur Pflege öffentlicher Grünanlagen“ '
      'beantragte Rentnerin Ella Voigt die Bereitstellung einer Gießkanne für den Baum vor ihrem Haus.\n\n'
      'Die Prüfung der Zuständigkeit dauerte vier Wochen. '
      'Die Überprüfung der Prüfung weitere drei. '
      'Für die Beschaffung waren nach Auskunft der Behörde drei Angebote einzuholen, sodass die Abwicklung in den Herbst fiel.\n\n'
      'Unterdessen goss Frau Voigt den Baum mit einem Kochtopf. '
      'Im November lieferte man ihr eine Kanne samt Verwaltungsakt, demzufolge die Inanspruchnahme ab sofort gestattet sei, außer bei Frost.\n\n'
      'Es war Frost. '
      'Der Baum steht. '
      'Maßgeblich dafür, so die Behörde in ihrem Jahresbericht, sei die erfolgreiche Durchführung der Maßnahme gewesen.',
  questions: [
    ReadingChoice(
      question: 'Wem verdankt der Baum tatsächlich sein Überleben?',
      options: [
        'der Behörde',
        'Frau Voigt und ihrem Topf',
        'dem Regen im Herbst',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was kritisiert der Text?',
      options: [
        'umständliche Abläufe und falschen Stolz',
        'die Höhe der Kosten',
        'die Ungeduld der Rentnerin',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Kanne kam rechtzeitig vor dem Sommer.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Behörde schreibt sich den Erfolg selbst zu.',
      answer: true,
    ),
  ],
);

const c1Reading42 = ReadingPassage(
  id: 'c1-reading-42',
  levelCode: 'C1',
  afterLessonId: 'c1-11-nominal-style-complex',
  title: 'Das Amt der offenen Fenster',
  titleTranslation: 'دائرة النوافذ المفتوحة',
  text:
      'Wer in Brunnenau einen Pass braucht, sitzt nicht mehr im Flur, sondern im Café. '
      'Die Behörde hat ihre Schalter in das ehemalige Kaufhaus verlegt.\n\n'
      'Maßgeblich für die Entscheidung war eine simple Beobachtung: Die Leute hatten Angst. '
      '„Manche haben vor der Tür ihre Unterlagen geübt wie ein Gedicht“, erzählt Amtsleiter Cem Arslan. '
      'Die Rahmenbedingungen seien wichtiger als jede neue Software.\n\n'
      'Heute werden Anträge am runden Tisch abgewickelt, mit Blick auf den Brunnen. '
      'Die Bearbeitungszeit hat sich halbiert, vor allem, weil weniger vergessen wird.\n\n'
      'Nur eine Beschwerde ging bisher ein. '
      'Ein Herr vermisste das Warten: Er habe dabei immer so gut lesen können.',
  questions: [
    ReadingChoice(
      question: 'Warum wurde das Amt umgestaltet?',
      options: [
        'Das alte Gebäude war baufällig.',
        'Viele Bürger fühlten sich eingeschüchtert.',
        'Es gab zu wenig Personal.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie erklärt sich die kürzere Bearbeitungszeit?',
      options: [
        'Die Unterlagen sind vollständiger.',
        'Es kommen weniger Menschen.',
        'Eine neue Software hilft.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Arslan hält die Umgebung für bedeutender als die Technik.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement:
          'Alle Besucher sind mit der Neuerung uneingeschränkt zufrieden.',
      answer: false,
    ),
  ],
);

const c1Reading43 = ReadingPassage(
  id: 'c1-reading-43',
  levelCode: 'C1',
  afterLessonId: 'c1-12-genitive-attribute-chains',
  title: 'Die Weltreise einer Jeans',
  titleTranslation: 'رحلة بنطال جينز حول العالم',
  text:
      'Baumwolle aus Usbekistan, Garn aus der Türkei, Farbe aus Polen, genäht in Bangladesch: Bevor eine Jeans im Regal liegt, ist sie weiter gereist als die meisten ihrer Träger.\n\n'
      'Die Lieferkette der Hose, die unsere Autorin gerade trägt, umfasst elf Stationen. '
      'Trotz der Auslagerung fast aller Arbeitsschritte bleiben die Kosten des Transports erstaunlich gering: pro Stück kaum zwanzig Cent. '
      'Der Lohn der Näherin liegt noch darunter.\n\n'
      'Als ein Frachter im Kanal stecken blieb, fehlte in Köln plötzlich Größe 38. '
      'So wurde vielen die Verletzlichkeit des Welthandels bewusst. '
      'Die Autorin hat ihre Jeans daraufhin geflickt. '
      'Der Faden stammt, laut Etikett, aus Vietnam.',
  questions: [
    ReadingChoice(
      question: 'Was überrascht an den Transportkosten?',
      options: [
        'Sie sind sehr niedrig.',
        'Sie übersteigen den Verkaufspreis.',
        'Sie steigen jährlich.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Welche Wirkung hatte der Vorfall im Kanal?',
      options: [
        'Die Löhne stiegen.',
        'Die Abhängigkeit von fernen Ländern wurde sichtbar.',
        'Die Jeans wurden billiger.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Näherin erhält pro Hose mehr, als der Transport kostet.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement:
          'Auch beim Reparieren entkommt die Autorin dem Welthandel nicht.',
      answer: true,
    ),
  ],
);

const c1Reading44 = ReadingPassage(
  id: 'c1-reading-44',
  levelCode: 'C1',
  afterLessonId: 'c1-12-genitive-attribute-chains',
  title: 'Rückkehr der Knopffabrik',
  titleTranslation: 'عودة مصنع الأزرار',
  text:
      'Die Verlagerung der Produktion nach Asien galt 2003 als Rettung der Knopffabrik Seidel. '
      'Nun kehrt sie zurück ins Erzgebirge.\n\n'
      '„Der Standortvorteil niedriger Löhne ist geschmolzen“, erklärt Inhaberin Paula Seidel. '
      'Dazu kämen Rohstoffknappheit, lange Wege und eine Konjunktur, in der niemand mehr auf Vorrat bestelle. '
      'Kunden wollten heute vierhundert Knöpfe bis Donnerstag, nicht vierzigtausend bis Ostern.\n\n'
      'Das größte Problem der Rückkehr war das verlorene Wissen der alten Belegschaft. '
      'Seidel fand es im Altenheim: Drei ehemalige Dreherinnen schulen nun die Neuen, dienstags, zwischen Gymnastik und Kaffee.\n\n'
      'Zur Rezession befragt, winkt die Älteste ab. '
      'Hosen, sagt sie, müssten in jeder Lage geschlossen bleiben.',
  questions: [
    ReadingChoice(
      question: 'Warum lohnt sich die Produktion im Ausland nicht mehr?',
      options: [
        'Die Kostenvorteile sind geschwunden und Kunden wollen schnelle Lieferung.',
        'Knöpfe sind aus der Mode.',
        'Der Staat hat sie verboten.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wer gibt das Fachwissen weiter?',
      options: [
        'Ingenieure aus Asien',
        'frühere Mitarbeiterinnen',
        'die Inhaberin selbst',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Kunden bestellen heute größere Mengen als früher.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement:
          'Die älteste Dreherin blickt gelassen auf die Wirtschaftslage.',
      answer: true,
    ),
  ],
);

const c1Reading45 = ReadingPassage(
  id: 'c1-reading-45',
  levelCode: 'C1',
  afterLessonId: 'c1-13-rare-genitive-prepositions',
  title: 'Die verjährten Pfannkuchen',
  titleTranslation: 'الفطائر التي سقطت بالتقادم',
  text:
      'Vertrag vom 4. '
      'Juli 1998: „Hiermit verpflichtet sich Oliver, seiner Schwester Nadja binnen zehn Jahren hundert Pfannkuchen zu backen. '
      'Gemäß Absprache erhält er dafür ihren Walkman samt Kassetten.“\n\n'
      'Bis 2008 waren seitens des Schuldners exakt einundvierzig geliefert worden. '
      'Nadja mahnte. '
      'Oliver berief sich auf Verjährung, sie auf das Kleingedruckte: „unbeschadet aller Ausreden“.\n\n'
      'Neulich, zu ihrem vierzigsten Geburtstag, klingelte es morgens um sieben. '
      'Draußen standen Oliver, zwei Pfannen und ein Eimer Teig. '
      'Neunundfünfzig Stück, dazu neunundfünfzig Kerzen, wegen der Zinsen.\n\n'
      'Die Gläubigerin war sprachlos. '
      'Den Walkman hat sie zurückbekommen. '
      'Er läuft noch. '
      'Auf der Kassette hört man zwei Kinder über Pfannkuchen streiten.',
  questions: [
    ReadingChoice(
      question: 'Wie begründete Oliver, dass er nicht mehr liefern wollte?',
      options: [
        'Es sei zu viel Zeit vergangen.',
        'Der Walkman sei kaputt gewesen.',
        'Der Vertrag sei nicht unterschrieben.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was geschah am Geburtstag?',
      options: [
        'Nadja verzichtete auf den Rest.',
        'Oliver erfüllte den Vertrag vollständig.',
        'Der Streit ging vor Gericht.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Vereinbarung entstand, als beide noch Kinder waren.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Oliver hatte bis 2008 keinen einzigen Pfannkuchen gebacken.',
      answer: false,
    ),
  ],
);

const c1Reading46 = ReadingPassage(
  id: 'c1-reading-46',
  levelCode: 'C1',
  afterLessonId: 'c1-13-rare-genitive-prepositions',
  title: 'Hinweise für Mieter der Vereinsküche',
  titleTranslation: 'تعليمات لمستأجري مطبخ الجمعية',
  text:
      'Betreffs der Nutzung unserer Küche gilt gemäß Beschluss vom 2. '
      'Mai:\n\n'
      'Die Übergabe des Schlüssels erfolgt ausschließlich gegen Vorlage der Vereinbarung. '
      'Wer jemanden schickt, stelle bitte eine Vollmacht aus; „der Cousin vom Uwe“ '
      'genügt nicht.\n\n'
      'Schäden sind binnen 24 Stunden zu melden. '
      'Seitens des Vereins wird dann geprüft, ob die Kaution samt Zinsen zurückgezahlt werden kann.\n\n'
      'Unbeschadet dessen ist die Küche besenrein zu verlassen. '
      'Was besenrein bedeutet, zeigt ein Foto neben der Spüle. '
      'Was es nicht bedeutet, zeigt das Foto daneben. '
      'Es stammt von unserem eigenen Sommerfest.\n\n'
      'Bei Fragen wenden Sie sich an den Vertragspartner Ihres Vertrauens, also an Gisela.',
  questions: [
    ReadingChoice(
      question: 'Was braucht jemand, der den Schlüssel für andere abholt?',
      options: [
        'den Ausweis von Uwe',
        'eine schriftliche Erlaubnis',
        'die Kaution in bar',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was zeigt das zweite Foto?',
      options: [
        'einen schlecht gereinigten Raum',
        'die Küche nach dem Umbau',
        'Gisela beim Putzen',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Man hat eine Woche Zeit, um Schäden anzugeben.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Verein nimmt sich in dem Text selbst nicht ganz ernst.',
      answer: true,
    ),
  ],
);

const c1Reading47 = ReadingPassage(
  id: 'c1-reading-47',
  levelCode: 'C1',
  afterLessonId: 'c1-14-verb-or-noun-balance',
  title: 'Bitte nehmen Sie Abstand vom Nichtbetreten',
  titleTranslation: 'يرجى الامتناع عن عدم الدخول',
  text:
      'In einer U-Bahn-Station hing drei Jahre lang der Satz: „Der Umstand der Nichtbenutzbarkeit der Treppe veranlasst zur Benutzung des Aufzugs.“ '
      'Kaum jemand nahm den Aufzug.\n\n'
      'Dann schrieb jemand mit Filzstift darunter: „Treppe kaputt. '
      'Aufzug links.“ '
      'Seitdem ist er voll.\n\n'
      'Verklausulierte Hinweise sind mehr als eine Stilfrage. '
      'Verständlichkeit entscheidet darüber, wer Zugang hat: zum Bahnsteig, zum Kindergeld, zur Arztpraxis. '
      'Leichte Sprache wurde für Menschen mit Lernschwierigkeiten entwickelt, doch von ihr profitieren Touristen, Eilige und jeder vor dem ersten Kaffee.\n\n'
      'Tatsache ist: Klar zu formulieren, macht mehr Arbeit. '
      'Die Mühe hat dann der Schreiber, nicht der Leser. '
      'So herum gehört es sich auch.',
  questions: [
    ReadingChoice(
      question: 'Was bewirkte der Satz mit Filzstift?',
      options: [
        'Die Treppe wurde repariert.',
        'Die Leute verstanden endlich, was zu tun war.',
        'Der Schreiber wurde bestraft.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wer soll nach Ansicht des Textes die Mühe tragen?',
      options: [
        'wer den Text verfasst',
        'wer den Text liest',
        'beide gleichermaßen',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Leichte Sprache nützt nur einer kleinen Gruppe.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Unverständliche Texte können Menschen ausschließen.',
      answer: true,
    ),
  ],
);

const c1Reading48 = ReadingPassage(
  id: 'c1-reading-48',
  levelCode: 'C1',
  afterLessonId: 'c1-14-verb-or-noun-balance',
  title: 'Rampen für den Kopf',
  titleTranslation: 'منحدرات للعقل',
  text:
      'Barrierefreiheit, das klingt nach Rampen und breiten Türen. '
      'Museumsführerin Svea Lund denkt weiter. '
      'Einmal im Monat führt sie Gruppen durch das Schifffahrtsmuseum, in denen Blinde, Kinder, Professorinnen und Menschen mit Demenz gemeinsam unterwegs sind.\n\n'
      '„Am Anfang habe ich für jede Gruppe eigene Sätze formuliert“, erzählt sie. '
      '„Dann merkte ich, dass die einfachen den Professorinnen am besten gefielen.“\n\n'
      'Statt der Jahreszahl gibt sie ein Tau herum. '
      'Es riecht nach Teer, und plötzlich erzählt ein Herr, der seit Wochen kaum gesprochen hat, von seiner Zeit als Matrose.\n\n'
      'Inklusion bedeute nicht, dass alle dasselbe bekämen, sagt Lund. '
      'Sondern dass niemand draußen warte, während die anderen staunten.',
  questions: [
    ReadingChoice(
      question: 'Was hat Svea Lund festgestellt?',
      options: [
        'Fachleute brauchen komplizierte Texte.',
        'Schlichte Sätze kommen bei allen gut an.',
        'Kinder langweilen sich im Museum.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welche Wirkung hatte das Tau?',
      options: [
        'Es weckte bei einem Besucher Erinnerungen.',
        'Es verletzte einen Besucher.',
        'Es ersetzte die Führung.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Jede Gruppe wird streng getrennt geführt.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement:
          'Für Lund heißt Inklusion, dass niemand ausgeschlossen bleibt.',
      answer: true,
    ),
  ],
);

const c1Reading49 = ReadingPassage(
  id: 'c1-reading-49',
  levelCode: 'C1',
  afterLessonId: 'c1-15-functional-verb-advanced',
  title: 'Die Schulreform der Hausmeisterin',
  titleTranslation: 'إصلاح المدرسة على يد عاملة الصيانة',
  text:
      'Seit drei Legislaturperioden steht an der Gesamtschule Nord der spätere Unterrichtsbeginn zur Debatte. '
      'Studien wurden in Auftrag gegeben, Vorschläge in Erwägung gezogen, und jede Reform kam vor den Ferien zum Erliegen.\n\n'
      'In Gang gesetzt hat die Sache schließlich Hausmeisterin Bärbel Kuhn. '
      'Sie schloss die Schule eines Montags erst um neun auf. '
      'Der Schlüssel sei verschwunden gewesen, gab sie an.\n\n'
      'Die Lehrer stellten fest, dass niemand gähnte. '
      'Am Dienstag fehlte der Schlüssel erneut. '
      'Nach zwei Wochen stellten die Noten unter Beweis, was die Studien vermutet hatten.\n\n'
      'Nun gilt neun Uhr offiziell. '
      'Kuhn stellt weiterhin in Abrede, etwas geplant zu haben. '
      'Der Schlüssel hing die ganze Zeit an ihrem Gürtel.',
  questions: [
    ReadingChoice(
      question: 'Woran scheiterten frühere Versuche?',
      options: [
        'am Protest der Schüler',
        'Es blieb immer beim Beraten.',
        'am fehlenden Geld',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie gelang die Veränderung?',
      options: [
        'durch eigenmächtiges Handeln',
        'durch einen Beschluss des Ministeriums',
        'durch eine neue Studie',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Frau Kuhn gibt offen zu, dass sie alles geplant hat.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Leistungen verbesserten sich durch den späteren Beginn.',
      answer: true,
    ),
  ],
);

const c1Reading50 = ReadingPassage(
  id: 'c1-reading-50',
  levelCode: 'C1',
  afterLessonId: 'c1-15-functional-verb-advanced',
  title: 'Vierzig Euro fürs Zuhören',
  titleTranslation: 'أربعون يورو مقابل الإصغاء',
  text:
      'In Hohenbrück hat man etwas Ungewöhnliches ins Leben gerufen: Vor jeder wichtigen Abstimmung lost die Stadt zwanzig Bürger aus. '
      'Sie erhalten vierzig Euro, ein Mittagessen und Zeit.\n\n'
      'Zunächst stieß die Idee auf Ablehnung. '
      'Laien würden wesentliche Fakten außer Acht lassen, hieß es. '
      'Eingetreten ist das Gegenteil: Die Ausgelosten fragen, was Profis peinlich wäre. '
      '„Was ist ein Haushaltsloch, und wer hat gegraben?“\n\n'
      'Man nimmt in Kauf, dass alles länger dauert. '
      'Dafür wird seltener geklagt. '
      'Beim umstrittenen Schwimmbad schuf ausgerechnet ein Nichtschwimmer Abhilfe: Er schlug Kurse für Erwachsene vor, wodurch das Bad auch morgens voll ist.\n\n'
      'Er kann es übrigens noch immer nicht. '
      'Aber er steht schon bis zum Hals drin.',
  questions: [
    ReadingChoice(
      question: 'Was befürchteten die Gegner?',
      options: [
        'hohe Kosten für das Essen',
        'mangelndes Wissen der Teilnehmer',
        'zu viele Freiwillige',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welchen Vorteil bringt das Verfahren?',
      options: [
        'Entscheidungen werden eher akzeptiert.',
        'Entscheidungen fallen schneller.',
        'Das Schwimmbad wurde geschlossen.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Teilnehmer werden durch Zufall bestimmt.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Nichtschwimmer hat inzwischen perfekt schwimmen gelernt.',
      answer: false,
    ),
  ],
);

const c1Reading51 = ReadingPassage(
  id: 'c1-reading-51',
  levelCode: 'C1',
  afterLessonId: 'c1-16-multi-part-attributes',
  title: 'Wohnen im Wasserturm',
  titleTranslation: 'السكن في برج الماء',
  text:
      'Der 1902 errichtete, lange dem Verfall überlassene und inzwischen denkmalgeschützte Wasserturm von Grünhagen hat wieder Bewohner: ein Architektenpaar mit Zwillingen und Hund.\n\n'
      'Die Restaurierung der Fassade dauerte vier Jahre. '
      'Der Denkmalschutz verlangte, dass jede ersetzte Klinke der ursprünglichen gleiche. '
      'Das Problem mit den runden Wänden löste er nicht. '
      '„Kein einziger Schrank passt“, sagt Ida Frey. '
      '„Wir besitzen dadurch weniger und finden mehr.“\n\n'
      'Das prunkvolle Gewölbe des Erdgeschosses dient als Küche, der schlichte Tank unter dem Dach als Kinderzimmer. '
      'Verstecken können sich die Zwillinge dort nicht, sie haben ja keine Ecken. '
      'Zur Strafe in die Ecke geschickt werden sie allerdings ebenso wenig.',
  questions: [
    ReadingChoice(
      question: 'Welchen Vorteil sieht Frau Frey in den runden Wänden?',
      options: [
        'Man besitzt nur das Nötigste.',
        'Man spart Heizkosten.',
        'Man hört die Nachbarn nicht.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Welche Bedingung stellte der Denkmalschutz?',
      options: [
        'Der Tank musste entfernt werden.',
        'Neue Teile mussten wie die alten aussehen.',
        'Niemand durfte dort wohnen.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Der Turm befand sich vor dem Umbau in schlechtem Zustand.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Das Kinderzimmer liegt im Erdgeschoss.',
      answer: false,
    ),
  ],
);

const c1Reading52 = ReadingPassage(
  id: 'c1-reading-52',
  levelCode: 'C1',
  afterLessonId: 'c1-16-multi-part-attributes',
  title: 'Schönheit aus Beton',
  titleTranslation: 'جمال من الخرسانة',
  text:
      'Kaum ein Baustil wird so innig gehasst wie jener der grauen Betonriesen der siebziger Jahre. '
      'Rathäuser, Schulen, Kirchen: abweisend, fleckig, zugig. '
      'Abreißen, rufen die einen. '
      'Auf die Liste des Weltkulturerbes, rufen die anderen.\n\n'
      'Ich gehörte zu den einen, bis ich mich bei Regen in der verhassten Stadthalle unterstellte. '
      'Von innen fiel das Licht durch schmale Schlitze auf die rohen Wände, und plötzlich war da eine Stille wie im Wald.\n\n'
      'Auch gotische Dome galten übrigens einmal als barbarisch, und den Eiffelturm wollte man nach zwanzig Jahren wieder abbauen. '
      'Vielleicht braucht jedes Bauwerk eine Generation, die es verabscheut, damit die nächste es entdecken kann. '
      'Zugig bleibt es trotzdem.',
  questions: [
    ReadingChoice(
      question: 'Wodurch änderte sich die Meinung des Autors?',
      options: [
        'durch einen Vortrag',
        'durch ein unerwartetes Erlebnis im Gebäude',
        'durch einen Architekten',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wozu erwähnt er den Eiffelturm?',
      options: [
        'um zu zeigen, dass sich der Geschmack wandelt',
        'um für Paris zu werben',
        'um Beton zu kritisieren',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Autor sieht keinerlei Nachteile an dem Gebäude.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Früher teilte er die Abneigung vieler gegen solche Bauten.',
      answer: true,
    ),
  ],
);

const c1Reading53 = ReadingPassage(
  id: 'c1-reading-53',
  levelCode: 'C1',
  afterLessonId: 'c1-17-relative-continuing',
  title: 'Die Pionierin des Kaffeefilters',
  titleTranslation: 'رائدة مرشّح القهوة',
  text:
      'Der Satz im Kaffee störte sie, weshalb die Dresdner Hausfrau Melitta Bentz 1908 zum Löschpapier ihres Sohnes griff. '
      'Sie legte es in einen durchlöcherten Messingtopf, woraufhin der Kaffee klar in die Tasse lief.\n\n'
      'Im selben Jahr meldete sie ihre Erfindung zum Schutz an und gründete ein Unternehmen, dessen Startkapital 73 Pfennig betrug. '
      'Ihr Mann und ihre Söhne arbeiteten mit.\n\n'
      'Bahnbrechend war nicht nur der Filter. '
      'Bentz führte früh Weihnachtsgeld und kürzere Arbeitszeiten ein, was damals keineswegs selbstverständlich war.\n\n'
      'Ob der Sohn für das zerschnittene Löschpapier entschädigt wurde, ist nicht überliefert. '
      'Immerhin leitete er später die Firma. '
      'Die Tinte auf seinen Heften dürfte weiter geflossen sein.',
  questions: [
    ReadingChoice(
      question: 'Was veranlasste Melitta Bentz zu ihrer Erfindung?',
      options: [
        'Rückstände in der Tasse',
        'der hohe Preis des Kaffees',
        'ein Wettbewerb',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wodurch zeichnete sie sich als Unternehmerin aus?',
      options: [
        'durch strenge Regeln',
        'durch fortschrittliche Arbeitsbedingungen',
        'durch großes Startkapital',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Das erste Material für den Filter stammte aus dem Schulbedarf eines Kindes.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement:
          'Sie musste lange warten, bis sie ein Unternehmen gründen konnte.',
      answer: false,
    ),
  ],
);

const c1Reading54 = ReadingPassage(
  id: 'c1-reading-54',
  levelCode: 'C1',
  afterLessonId: 'c1-17-relative-continuing',
  title: 'Erfindungen, die niemand wollte',
  titleTranslation: 'اختراعات لم يردها أحد',
  text:
      'Im Museum der gescheiterten Ideen steht eine Dampfmaschine zum Eierkochen. '
      'Sie funktioniert tadellos, braucht allerdings vierzig Minuten Vorlauf, wodurch das Frühstück zum Mittagessen wird.\n\n'
      'Nebenan liegt ein patentierter Hut, der von selbst grüßt. '
      'Ihn revolutionär zu nennen, wäre untertrieben. '
      'Er grüßte auch Laternen.\n\n'
      '„Wir lachen gern“, sagt Direktorin Hanneke Vos, „aber jede Errungenschaft hat hundert solcher Cousins.“ '
      'Der Buchdruck habe Vorläufer gehabt, an denen Leute verzweifelt seien, das Telefon ebenso.\n\n'
      'Kinder dürfen am Ausgang eigene Ideen einreichen, woraufhin eine Jury die unpraktischste prämiert. '
      'Letzten Monat gewann ein Regenschirm mit Löchern: „damit man merkt, wenn es aufhört“. '
      'Er hängt nun neben dem Hut.',
  questions: [
    ReadingChoice(
      question: 'Was will die Direktorin deutlich machen?',
      options: [
        'Zum Fortschritt gehören viele Fehlschläge.',
        'Früher gab es bessere Ideen.',
        'Patente sind überflüssig.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Welche Ideen der Kinder werden ausgezeichnet?',
      options: [
        'die nützlichsten',
        'die am wenigsten brauchbaren',
        'die teuersten',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Maschine zum Eierkochen war kaputt.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Hut reagierte auch auf Gegenstände.',
      answer: true,
    ),
  ],
);

const c1Reading55 = ReadingPassage(
  id: 'c1-reading-55',
  levelCode: 'C1',
  afterLessonId: 'c1-18-rare-relatives',
  title: 'Woher kommst du wirklich?',
  titleTranslation: 'من أين أنت حقّاً؟',
  text:
      '„Aus Wuppertal.“\n\n'
      '„Nein, ich meine, wirklich.“\n\n'
      'Wer diese Frage stellt, meint es selten böse. '
      'Derjenige, der sie zum tausendsten Mal hört, versteht trotzdem: Du gehörst nicht ganz dazu. '
      'Zwischen Selbstbild und Fremdbild passt mitunter ein halber Kontinent, in meinem Fall einer, den ich zweimal besucht habe.\n\n'
      'Ich habe es mit Gegenfragen versucht. '
      'Eine Dame aus Bonn erzählte daraufhin von ihren hugenottischen Vorfahren, ein Herr von seiner Flucht aus Schlesien. '
      'Beide hatte lange niemand gefragt.\n\n'
      'Seither glaube ich: Nicht die Neugier grenzt aus, sondern ihre Richtung. '
      'Fragen wir doch alle oder keinen. '
      'Verwurzelt bin ich übrigens dort, wo die Schwebebahn quietscht. '
      'Das meine ich wörtlich, es ist die Linie 60.',
  questions: [
    ReadingChoice(
      question: 'Was stört die Person an der Frage?',
      options: [
        'Sie vermittelt das Gefühl, fremd zu sein.',
        'Sie ist grammatisch falsch.',
        'Sie wird zu selten gestellt.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was zeigten die Gegenfragen?',
      options: [
        'Nur Zugewanderte haben interessante Geschichten.',
        'Auch andere haben eine bewegte Herkunft.',
        'Niemand wollte antworten.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Person unterstellt allen Fragenden böse Absichten.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Sie fühlt sich in Wuppertal zu Hause.',
      answer: true,
    ),
  ],
);

const c1Reading56 = ReadingPassage(
  id: 'c1-reading-56',
  levelCode: 'C1',
  afterLessonId: 'c1-18-rare-relatives',
  title: 'Der Verein der untypischen Deutschen',
  titleTranslation: 'نادي الألمان غير النمطيين',
  text:
      'Sie kommen zu spät, trennen ihren Müll nachlässig und hassen Kartoffeln. '
      'Mitglied werden kann derjenige, der mindestens drei Klischees über Deutsche widerlegt.\n\n'
      'Gegründet wurde der Verein 2016 von einer Zugbegleiterin, die Pünktlichkeit für ein Gerücht hält. '
      'Bei Treffen erscheint man irgendwann zwischen sieben und neun. '
      'Dergleichen Freiheit überfordert manchen: Ein Bewerber stellte sich den Wecker, um sich sicher zu verspäten. '
      'Er wurde abgelehnt.\n\n'
      'Hinter dem Spaß steckt eine ernste Frage. '
      'Mit welchem Bild identifizieren wir uns, und wer hat es gezeichnet? '
      'Stereotype, meint die Gründerin, seien wie fremde Mäntel: Manche passten verblüffend gut, man habe sie sich nur nie ausgesucht.\n\n'
      'Eine Satzung gibt es. '
      'Sie hat neunundvierzig Seiten.',
  questions: [
    ReadingChoice(
      question: 'Warum wurde der Bewerber abgelehnt?',
      options: [
        'Er kam pünktlich.',
        'Er mochte Kartoffeln.',
        'Er plante seine Verspätung zu gewissenhaft.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Worin liegt der Witz des letzten Satzes?',
      options: [
        'Der Verein bestätigt damit selbst ein Klischee.',
        'Niemand kann die Satzung lesen.',
        'Der Verein hat keine Regeln.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Gründerin arbeitet bei der Bahn.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement:
          'Nach Meinung der Gründerin sucht man sich Stereotype bewusst aus.',
      answer: false,
    ),
  ],
);

const c1Reading57 = ReadingPassage(
  id: 'c1-reading-57',
  levelCode: 'C1',
  afterLessonId: 'c1-19-participial-clauses',
  title: 'Aus dem Tagebuch einer Sesshaften',
  titleTranslation: 'من يوميات امرأة مستقرّة',
  text:
      'Von Fernweh geplagt, buchte ich mit fünfzig eine Weltreise. '
      'Drei Koffer packte ich, zwei davon mit Büchern über das Ankommen.\n\n'
      'Am Hafen von Genua, umgeben von Weltenbummlern mit wettergegerbten Gesichtern, stellte ich fest: Offen gesagt, wollte ich nirgendwohin. '
      'Ich mochte nur den Gedanken.\n\n'
      'Also blieb ich drei Monate in Genua, eine Straße vom Hafen entfernt. '
      'Abgesehen von der Bäckerin kannte mich niemand. '
      'Jeden Morgen schilderten mir Fremde ihre Abenteuer, und ich schenkte Kaffee nach. '
      'Streng genommen habe ich so die ganze Welt bereist.\n\n'
      'Zu Hause fragte man, wie es gewesen sei. '
      '„Weit“, sagte ich. '
      'Mein Reisetagebuch besteht aus lauter fremden Sätzen. '
      'Es ist mein liebstes.',
  questions: [
    ReadingChoice(
      question: 'Was erkannte die Autorin am Hafen?',
      options: [
        'Ihre Koffer waren zu schwer.',
        'Sie liebte eher die Vorstellung vom Reisen.',
        'Das Schiff war schon abgefahren.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wovon handelt ihr Tagebuch?',
      options: [
        'von den Erlebnissen anderer Leute',
        'von ihrer Fahrt um die Welt',
        'von italienischen Bäckereien',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Sie blieb die ganze Zeit in einer einzigen Stadt.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'In Genua war sie bereits allgemein bekannt.',
      answer: false,
    ),
  ],
);

const c1Reading58 = ReadingPassage(
  id: 'c1-reading-58',
  levelCode: 'C1',
  afterLessonId: 'c1-19-participial-clauses',
  title: 'Zimmermann auf Wanderschaft',
  titleTranslation: 'نجّار متجوّل',
  text:
      'Schwarzer Hut, weite Hose, ein Bündel über der Schulter: Seit zwei Jahren zieht Zimmermann Joris umher. '
      'Den Regeln der Wanderschaft folgend, darf er seinem Heimatort nicht näher kommen als fünfzig Kilometer, und Fahrgeld auszugeben, gilt als unfein.\n\n'
      'Losgegangen ist er mit fünf Euro. '
      'Mit fünf Euro soll er zurückkehren, weder reicher noch ärmer. '
      'Streng genommen, sagt er, sei das der härteste Teil.\n\n'
      'Nachts im Heu liegend, frage er sich manchmal, ob das nicht aus der Zeit gefallen sei. '
      'Dann treffe er Weggefährten aus Island oder Ghana, repariere ein Dach und werde bekocht.\n\n'
      'Sein Handy hat er zu Hause gelassen. '
      'Seine Mutter liest in der Zeitung, wo er steckt.',
  questions: [
    ReadingChoice(
      question: 'Welche Regel gilt für Joris?',
      options: [
        'Er muss Abstand von seiner Heimat halten.',
        'Er darf nur im Sommer arbeiten.',
        'Er muss Geld sparen.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was fällt ihm nach eigener Aussage am schwersten?',
      options: [
        'nachts im Heu zu schlafen',
        'ohne Gewinn heimzukommen',
        'ohne Telefon zu leben',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Joris begegnet unterwegs auch Reisenden aus anderen Ländern.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Er fährt gewöhnlich mit dem Zug von Ort zu Ort.',
      answer: false,
    ),
  ],
);

const c1Reading59 = ReadingPassage(
  id: 'c1-reading-59',
  levelCode: 'C1',
  afterLessonId: 'c1-20-apposition-complex',
  title: 'Hustenpause in Reihe neun',
  titleTranslation: 'استراحة سعال في الصف التاسع',
  text:
      'Bei der Uraufführung der dritten Sinfonie von Ingrid Solheim, einer Komponistin mit Sinn für Zufälle, hustete im leisesten Moment ein Mann. '
      'Kurz, trocken, in Es.\n\n'
      'Die Dirigentin, für ihre Strenge gefürchtet, ließ den Taktstock sinken. '
      'Der Saal erstarrte. '
      'Dann bat sie den Herrn, noch einmal zu husten, und zwar zwei Takte früher.\n\n'
      'Solheim, eine schmale Frau in der letzten Reihe, notierte etwas in ihre Partitur. '
      'In der gedruckten Fassung steht nun auf Seite 88: „Husten (ein Mann, freundlich)“.\n\n'
      'Seither reist Herbert Blum, ein pensionierter Optiker, mit dem Orchester. '
      'Er gilt als virtuos. '
      'Nur im Winter, wenn das Publikum mitmacht, fühlt er sich nicht genügend gewürdigt.',
  questions: [
    ReadingChoice(
      question: 'Wie reagierte die Dirigentin auf die Störung?',
      options: [
        'Sie warf den Mann hinaus.',
        'Sie baute das Geräusch in das Stück ein.',
        'Sie beendete das Konzert.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum stört Herrn Blum der Winter?',
      options: [
        'Er wird dann häufig krank.',
        'Die Konzerte fallen aus.',
        'Viele Zuhörer husten ebenfalls.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die Komponistin saß während der Aufführung im Saal.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Herr Blum war früher Berufsmusiker.',
      answer: false,
    ),
  ],
);

const c1Reading60 = ReadingPassage(
  id: 'c1-reading-60',
  levelCode: 'C1',
  afterLessonId: 'c1-20-apposition-complex',
  title: 'Ein Streichquartett für Kühe',
  titleTranslation: 'رباعي وتري للأبقار',
  text:
      'Jeden Mittwoch um fünf spielt das Quartett „Vierklang“, ein Ensemble aus lauter Musiklehrern, im Stall von Bauer Hinrichs. '
      'Das Publikum, sechzig schwarzbunte Kühe, erscheint vollzählig.\n\n'
      'Entstanden ist das Kammerkonzert aus einer Notlösung. '
      'Den vier Musikern, seit Monaten ohne Probenraum, bot Hinrichs den Stall an. '
      'Die Milchmenge sei seitdem gestiegen, behauptet er, besonders bei langsamen Sätzen.\n\n'
      'Bei moderner Musik drehen sich die Tiere um. '
      '„Ein ehrliches Publikum“, findet Bratschistin Miriam Falk. '
      '„Niemand klatscht aus Höflichkeit.“\n\n'
      'Inzwischen reisen Menschen aus der Stadt an. '
      'Sie sitzen auf Strohballen, mit Gummistiefeln aus dem Verleih. '
      'Die Kuh Berta, eine erklärte Liebhaberin des Adagios, hat einen eigenen Fanclub.',
  questions: [
    ReadingChoice(
      question: 'Warum spielte das Quartett ursprünglich im Stall?',
      options: [
        'Es fehlte ein Raum zum Üben.',
        'Der Bauer liebte Opern.',
        'Es war ein wissenschaftlicher Versuch.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was schätzt Frau Falk an den Kühen?',
      options: [
        'Sie sind immer still.',
        'Sie zeigen, was ihnen nicht gefällt.',
        'Sie bezahlen gut.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Mittlerweile kommen auch menschliche Gäste.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Moderne Stücke mögen die Tiere am liebsten.',
      answer: false,
    ),
  ],
);

const c1Reading61 = ReadingPassage(
  id: 'c1-reading-61',
  levelCode: 'C1',
  afterLessonId: 'c1-21-synonyms-nuance',
  title: 'Siebenundzwanzig Arten zu gehen',
  titleTranslation: 'سبع وعشرون طريقة للمشي',
  text:
      'Vom Fenster meines Büros aus mustere ich täglich den Bahnhofsplatz. '
      'Am Gang erkenne ich, wer wohin will.\n\n'
      'Angestellte eilen, auch wenn der Zug erst in zehn Minuten fährt. '
      'Verliebte schlendern, selbst im Regen. '
      'Schüler schleichen morgens und rennen mittags. '
      'Freitagnachts wird getaumelt.\n\n'
      'Neulich erspähte ich einen älteren Herrn, der keiner Gruppe angehörte. '
      'Er ging drei Schritte, blieb stehen, starrte auf den Boden, murmelte etwas und ging weiter. '
      'Ich rätselte tagelang.\n\n'
      'Schließlich lief ich hinunter und fragte. '
      '„Ich zähle die Steine“, erwiderte er. '
      '„Und Sie?“ '
      'Ich stammelte, ich zählte Leute. '
      'Er nickte, als sei das ein ordentlicher Beruf.',
  questions: [
    ReadingChoice(
      question: 'Woraus schließt der Erzählende auf die Ziele der Menschen?',
      options: [
        'aus ihrer Kleidung',
        'aus ihrer Art zu gehen',
        'aus ihrem Gepäck',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welche Reaktion zeigt der ältere Herr am Ende?',
      options: [
        'Er akzeptiert die Antwort ganz selbstverständlich.',
        'Er fühlt sich beleidigt.',
        'Er lacht laut.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Beobachter musste seinen Platz verlassen, um das Rätsel zu lösen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Verliebte gehen seiner Beobachtung nach bei Regen schneller.',
      answer: false,
    ),
  ],
);

const c1Reading62 = ReadingPassage(
  id: 'c1-reading-62',
  levelCode: 'C1',
  afterLessonId: 'c1-21-synonyms-nuance',
  title: 'Lautstärke zwölf',
  titleTranslation: 'مستوى الصوت اثنا عشر',
  text:
      'Leserfrage: Mein Kollege brüllt beim Telefonieren. '
      'Was tun? '
      'Nora W.\n\n'
      'Liebe Nora, zunächst: Er merkt es nicht. '
      'Wer am Telefon sein Gegenüber schlecht hört, wird selbst lauter, ein uralter Reflex.\n\n'
      'Jammern bei anderen hilft wenig, Starren auch nicht. '
      'Bitten Sie ihn um ein Gespräch und sagen Sie freundlich, was Sie wissen: „Ihre Tochter hat Mandelentzündung, Ihr Auto braucht Bremsen, und Ihr Arzt rät zu Haferbrei.“ '
      'Glauben Sie mir, er wird flüstern.\n\n'
      'Entgegnet er, Sie sollten eben nicht zuhören, schenken Sie ihm bessere Kopfhörer. '
      'Das kostet weniger als eine Kündigung.\n\n'
      'Und falls das Geflüster danach schlimmer ist, weil Sie nichts mehr verstehen: Das ist normal. '
      'Es legt sich.',
  questions: [
    ReadingChoice(
      question: 'Wie erklärt der Text das laute Sprechen?',
      options: [
        'als unbewusste Anpassung an schlechten Ton',
        'als Zeichen von Unhöflichkeit',
        'als Folge einer Krankheit',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie soll Nora dem Kollegen das Problem zeigen?',
      options: [
        'durch böse Blicke',
        'indem sie wiederholt, was sie mitgehört hat',
        'indem sie selbst laut wird',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Laut Text ist es sinnvoll, sich bei anderen zu beklagen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Schluss spielt darauf an, dass Nora neugierig geworden sein könnte.',
      answer: true,
    ),
  ],
);

const c1Reading63 = ReadingPassage(
  id: 'c1-reading-63',
  levelCode: 'C1',
  afterLessonId: 'c1-22-homonyms-false-friends',
  title: 'Die Erbschaft der Tante Philomena',
  titleTranslation: 'ميراث العمّة فيلومينا',
  text:
      'Neun Neffen saßen beim Notar, als der Nachlass von Tante Philomena eröffnet wurde. '
      'Man erwartete ein Vermögen. '
      'Hinterlassen hatte sie einen Brief.\n\n'
      '„Meine Lieben, das Haus habe ich verkauft und mir davon elf schöne Jahre gemacht. '
      'Enterbt habe ich niemanden, es ist nur nichts mehr da. '
      'Jeder von euch erhält ein Glas Marmelade. '
      'Bitte öffnet es zusammen.“\n\n'
      'Sensibel, wie Neffen sind, herrschte zunächst Empörung. '
      'Dann öffnete einer sein Glas. '
      'Unter der Marmelade lag ein Stück Papier mit einer Zeile ihres berühmten Rezepts. '
      'Erst alle neun ergaben das Ganze.\n\n'
      'Seitdem treffen sich die Hinterbliebenen jeden September zum Einkochen. '
      'Eine effektivere Familienpolitik hat es nie gegeben.',
  questions: [
    ReadingChoice(
      question: 'Wofür hatte die Tante ihr Geld verwendet?',
      options: [
        'für eine Stiftung',
        'für ihr eigenes Vergnügen',
        'für ihre Neffen',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welche Absicht steckt hinter den Marmeladengläsern?',
      options: [
        'Die Verwandten sollen zusammenkommen.',
        'Die Tante wollte sich rächen.',
        'Das Rezept sollte geheim bleiben.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Einer der Neffen erhielt das vollständige Rezept.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Familie pflegt seither einen gemeinsamen Brauch.',
      answer: true,
    ),
  ],
);

const c1Reading64 = ReadingPassage(
  id: 'c1-reading-64',
  levelCode: 'C1',
  afterLessonId: 'c1-22-homonyms-false-friends',
  title: 'Ahnen auf Abwegen',
  titleTranslation: 'أجداد ضلّوا الطريق',
  text:
      'Ahnenforschung beginnt meist mit der Hoffnung auf einen Grafen und endet bei einem Hühnerdieb. '
      'So ging es Bankkaufmann Lutz Harms, der drei Winter in Kirchenbüchern verbrachte.\n\n'
      'Zunächst lief alles gut: Müller, Pfarrer, Müller. '
      'Dann, 1791, ein Vorfahre, der gleichzeitig mit zwei Frauen verheiratet war, in zwei Dörfern, durch einen Fluss getrennt. '
      '„Effizient war er“, sagt Harms, „die Fähre fuhr zweimal täglich.“\n\n'
      'Unter den Nachkommen der zweiten Familie fand er seinen Chef. '
      'Beide stammen von demselben Bigamisten ab, was die Gehaltsverhandlung im Frühjahr auflockerte.\n\n'
      'Vererbt habe sich, so Harms, vor allem eines: Auch der Chef fahre auffallend gern Fähre. '
      'Seine Frau wisse Bescheid.',
  questions: [
    ReadingChoice(
      question: 'Was entdeckte Harms über seinen Chef?',
      options: [
        'Er ist adlig.',
        'Er ist mit ihm verwandt.',
        'Er hat zwei Ehefrauen.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was wird über Ahnenforschung gesagt?',
      options: [
        'Sie enttäuscht oft hohe Erwartungen.',
        'Sie ist sehr teuer.',
        'Sie gelingt nur Fachleuten.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Vorfahre lebte mit beiden Frauen unter einem Dach.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Harms berichtet mit Humor von seinen Funden.',
      answer: true,
    ),
  ],
);

const c1Reading65 = ReadingPassage(
  id: 'c1-reading-65',
  levelCode: 'C1',
  afterLessonId: 'c1-23-verb-prefix-nuance',
  title: 'Spät aufgeblüht',
  titleTranslation: 'إزهار متأخّر',
  text:
      'Mit sechzig meldete sich Buchhalterin Renate Kopp zum Trapezkurs an. '
      '„Man reift auch nach oben“, sagt sie.\n\n'
      'Vierzig Jahre lang hatte sie hingenommen, dass andere entschieden: der Vater, die Firma, der Terminkalender. '
      'Abgestumpft sei sie gewesen, ohne es zu merken. '
      'Der Auszug der Kinder rief zunächst Leere hervor, dann Neugier.\n\n'
      'Selbstverwirklichung ist ein großes Wort, das sie nicht mag. '
      'Lieber hebt sie den Muskelkater hervor, der nie ganz abklingt. '
      '„Er erinnert mich daran, dass ich einen Körper habe und nicht nur einen Rücken.“\n\n'
      'Herausragend ist ihre Technik nicht, sagt der Trainer. '
      'Aber wenn sie oben hängt, kopfüber, sehe sie als Einzige zufrieden aus. '
      'Die Jüngeren schauten immer nach dem Netz.',
  questions: [
    ReadingChoice(
      question: 'Wie beurteilt Renate Kopp ihre früheren Jahre?',
      options: ['als besonders glücklich', 'als fremdbestimmt', 'als zu kurz'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was unterscheidet sie laut Trainer von den Jüngeren?',
      options: [
        'ihre Gelassenheit in der Höhe',
        'ihre bessere Technik',
        'ihre größere Kraft',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Sie spricht gern von Selbstverwirklichung.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Muskelkater hat für sie auch etwas Positives.',
      answer: true,
    ),
  ],
);

const c1Reading66 = ReadingPassage(
  id: 'c1-reading-66',
  levelCode: 'C1',
  afterLessonId: 'c1-23-verb-prefix-nuance',
  title: 'Der Ratgeber gegen Ratgeber',
  titleTranslation: 'دليل ضدّ أدلّة النصائح',
  text:
      'Mein Regal enthält zweiundvierzig Bücher über Selbstfindung. '
      'Gefunden habe ich vor allem Buchhandlungen.\n\n'
      'Alle versprechen Entfaltung in sieben Schritten. '
      'Man solle in sich gehen, den inneren Garten jäten, früh aufstehen. '
      'Ich ging in mich. '
      'Es war niemand da, vermutlich noch im Bett.\n\n'
      'Dabei übersehen solche Bücher, wie Reifeprozesse verlaufen: ungeordnet, oft peinlich, meistens in Gesellschaft. '
      'Was in mir herangereift ist, verdanke ich keiner Übung, sondern einer Freundin, die einmal sagte: „Du redest seit Jahren von dir. '
      'Wie geht es eigentlich mir?“\n\n'
      'Dieser Satz hat mehr hervorgerufen als alle sieben Schritte. '
      'Die Bücher habe ich verschenkt, mit Widmung: „Bitte nur bis Seite zehn.“ '
      'Dort beginnt nämlich immer der zweite Band.',
  questions: [
    ReadingChoice(
      question: 'Was bewirkte die Frage der Freundin?',
      options: [
        'Sie brachte die Person zum Umdenken.',
        'Sie beendete die Freundschaft.',
        'Sie führte zum Kauf weiterer Bücher.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie verläuft persönliche Entwicklung laut Text?',
      options: [
        'nach einem festen Plan',
        'ohne klare Ordnung und mit anderen Menschen',
        'nur in der Einsamkeit',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement:
          'Die Autorin oder der Autor empfiehlt Ratgeber mit sieben Schritten.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Satz „vermutlich noch im Bett“ ist scherzhaft gemeint.',
      answer: true,
    ),
  ],
);

const c1Reading67 = ReadingPassage(
  id: 'c1-reading-67',
  levelCode: 'C1',
  afterLessonId: 'c1-24-collocations',
  title: 'Der loyalste Verräter',
  titleTranslation: 'أوفى الخائنين',
  text:
      'Als eingefleischter Fan des SV Rot weiß man: Zu Blau geht man nicht. '
      'Genau das aber tat Torben, vierzehn Jahre lang Trommler der Roten.\n\n'
      'Verdacht schöpfte zuerst seine Frau. '
      'Samstags kam er heiser nach Hause, obwohl Rot spielfrei hatte. '
      'Die Fankurve sprach von Verrat, das blinde Vertrauen war dahin.\n\n'
      'Vor versammelter Kneipe legte Torben schließlich alles offen: Sein Vater, schwer krank und lebenslang Blauer, konnte nicht mehr allein ins Stadion. '
      'Er hatte ihm versprochen, jedes Heimspiel mit ihm zu besuchen, und dieses Versprechen löste er ein.\n\n'
      'Es wurde still. '
      'Am Samstag darauf saßen neun Rote im blauen Block, schweigend und mit verschränkten Armen. '
      'Nur der Vater jubelte.',
  questions: [
    ReadingChoice(
      question: 'Warum besuchte Torben die Spiele des Gegners?',
      options: [
        'Er bekam Geld dafür.',
        'Er begleitete seinen kranken Vater.',
        'Rot spielte zu schlecht.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie verhielten sich die anderen Fans zuletzt?',
      options: [
        'Sie zeigten ihm auf ihre Art Solidarität.',
        'Sie schlossen ihn aus.',
        'Sie wechselten den Verein.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Torben hatte seine Frau von Anfang an eingeweiht.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Zunächst fühlten sich die Fans hintergangen.',
      answer: true,
    ),
  ],
);

const c1Reading68 = ReadingPassage(
  id: 'c1-reading-68',
  levelCode: 'C1',
  afterLessonId: 'c1-24-collocations',
  title: 'Vertrauen auf vier Rädern',
  titleTranslation: 'ثقة على أربع عجلات',
  text:
      'Wer sein Auto Fremden verleiht, hegt entweder keine Zweifel oder keine Liebe zu Autos. '
      'Über eine Plattform vermietet Sanna Vik seit fünf Jahren ihren alten Kombi.\n\n'
      'Zweimal kam er zerkratzt zurück, einmal mit einer schlafenden Ziege. '
      'Einen echten Vertrauensbruch habe sie nie erlebt. '
      '„Die meisten geben ihn sauberer ab, als sie ihn bekommen haben, was mich beschämt.“\n\n'
      'Verlässlichkeit, sagt Forscher Emil Toth, entstehe online durch gegenseitige Bewertungen. '
      'Scharfe Kritik schreibe kaum jemand, man fürchte die Rache. '
      'Misstrauisch solle man daher werden, wenn alle fünf Sterne hätten.\n\n'
      'Vik hat viereinhalb. '
      'Den halben hat ihr ein Kunde abgezogen, weil im Handschuhfach keine Bonbons mehr lagen. '
      'Seither liegen dort Bonbons. '
      'Und ein Foto der Ziege.',
  questions: [
    ReadingChoice(
      question: 'Welche Erfahrung hat Frau Vik überwiegend gemacht?',
      options: [
        'Die Mieter gehen sorgsam mit dem Wagen um.',
        'Die Mieter betrügen sie häufig.',
        'Niemand will das alte Auto.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Warum sind Bewertungen laut Emil Toth nicht immer ehrlich?',
      options: [
        'Sie werden von der Plattform geschrieben.',
        'Man hat Angst vor einer schlechten Gegenbewertung.',
        'Sie sind zu kurz.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Ausschließlich beste Noten sollten einen stutzig machen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement:
          'Frau Vik hat nach der Ziege aufgehört, ihr Auto zu verleihen.',
      answer: false,
    ),
  ],
);

const c1Reading69 = ReadingPassage(
  id: 'c1-reading-69',
  levelCode: 'C1',
  afterLessonId: 'c1-25-idioms-advanced',
  title: 'Rettung aus dem Stegreif',
  titleTranslation: 'إنقاذ مرتجل',
  text:
      'Das Laientheater Sülzfeld wollte schon das Handtuch werfen. '
      'Zwei Stunden vor der Premiere hatte sich der Hauptdarsteller den Fuß gebrochen, und die Kasse war so leer, dass alles auf Messers Schneide stand.\n\n'
      'Regieassistentin Lotte schenkte dem Publikum reinen Wein ein: „Unser König liegt im Krankenhaus. '
      'Hat jemand Zeit?“ '
      'Es meldete sich Klempner Gregor Mies, 58, der bloß seine Frau hatte abholen wollen.\n\n'
      'Er las den Text vom Blatt, und wo dieser fehlte, sprach er aus dem Stegreif. '
      'Als der Drache nicht erschien, sagte er: „Verstopft vermutlich.“ '
      'Der Saal tobte.\n\n'
      'Damit war das Ruder herumgerissen. '
      'Die Vorstellung ist bis März ausverkauft. '
      'Der echte König ist genesen und spielt nun den Drachen.',
  questions: [
    ReadingChoice(
      question: 'Wie kam Gregor Mies auf die Bühne?',
      options: [
        'Er hatte sich lange beworben.',
        'Er sprang spontan ein.',
        'Er war der Ersatzdarsteller.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie ging es für das Theater weiter?',
      options: [
        'Es wurde sehr erfolgreich.',
        'Es musste schließen.',
        'Es wechselte den Ort.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Lotte verschwieg dem Publikum das Problem.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement:
          'Der ursprüngliche Hauptdarsteller hat jetzt eine andere Rolle.',
      answer: true,
    ),
  ],
);

const c1Reading70 = ReadingPassage(
  id: 'c1-reading-70',
  levelCode: 'C1',
  afterLessonId: 'c1-25-idioms-advanced',
  title: 'Zwischen den Zeilen der Wohnungsanzeige',
  titleTranslation: 'بين سطور إعلان الشقّة',
  text:
      '„Charmante Dachwohnung für Individualisten, zentral gelegen, mit viel Potenzial.“ '
      'Wer zwischen den Zeilen lesen kann, weiß: Man stößt sich den Kopf, unten fährt die Straßenbahn, und das Bad fehlt.\n\n'
      'Lassen wir die Kirche im Dorf: Nicht jeder Makler lügt. '
      'Manche spielen sogar mit offenen Karten. '
      'So schrieb eine Vermieterin aus Halle: „Dunkel, laut, dritter Stock ohne Aufzug. '
      'Nachbarin backt donnerstags.“ '
      'Es kamen zweihundert Bewerber.\n\n'
      'Sie hatte den Nagel auf den Kopf getroffen. '
      'Nach Jahren voller „lichtdurchfluteter Wohnträume“ '
      'sehnen sich Suchende offenbar nach jemandem, der ihnen die Wahrheit zumutet.\n\n'
      'Den Zuschlag bekam ein Schichtarbeiter, der tagsüber schläft und Hefezopf liebt. '
      'Das Zünglein an der Waage war der Donnerstag.',
  questions: [
    ReadingChoice(
      question: 'Wofür steht „mit viel Potenzial“ im Beispiel?',
      options: [
        'für einen erheblichen Mangel',
        'für eine günstige Miete',
        'für eine schöne Aussicht',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Weshalb war die ehrliche Anzeige so erfolgreich?',
      options: [
        'Die Wohnung war groß.',
        'Die Leute schätzten die Aufrichtigkeit.',
        'Die Miete war kostenlos.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Der Text hält alle Makler für Lügner.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement:
          'Das Gebäck der Nachbarin spielte bei der Entscheidung eine Rolle.',
      answer: true,
    ),
  ],
);

const c1Reading71 = ReadingPassage(
  id: 'c1-reading-71',
  levelCode: 'C1',
  afterLessonId: 'c1-26-word-order-emphasis',
  title: 'Drei Minuten für eine Bushaltestelle',
  titleTranslation: 'ثلاث دقائق من أجل موقف حافلة',
  text:
      'Den Rhetorikpreis des Landkreises gewann kein Politiker, sondern die Schülerin Hatice Onur, 15. '
      'Drei Minuten hatte jeder Redner. '
      'Sie brauchte zwei.\n\n'
      '„Sechzehn Kilometer“, begann sie, „gehe ich jede Woche, weil jemand 1998 beschlossen hat, dass in Unterlohe niemand wohnt.“ '
      'Dann schwieg sie fünf Sekunden, und niemand hustete.\n\n'
      'Auf große Gesten verzichtete sie. '
      'Kein Appell an die Zukunft, kein geborgtes Pathos. '
      'Mitreißend war die Schlichtheit: Sie stellte ihre durchgelaufenen Schuhe auf das Pult und ging barfuß zurück zu ihrem Platz.\n\n'
      'Eloquenz, befand die Jury, bestehe mitunter im Weglassen. '
      'Den Preis, eine Reise, nahm sie an. '
      'Die Haltestelle steht seit April. '
      'An den Schuhen lässt sie nichts reparieren.',
  questions: [
    ReadingChoice(
      question: 'Womit überzeugte Hatice die Jury?',
      options: [
        'mit wissenschaftlichen Daten',
        'mit einfachen, konkreten Mitteln',
        'mit einer besonders langen Rede',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was erreichte sie außer dem Preis?',
      options: [
        'Der Ort bekam eine Haltestelle.',
        'Sie bekam neue Schuhe.',
        'Sie wurde Politikerin.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Sie überschritt die vorgegebene Redezeit.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Ihre Rede enthielt eine bewusst gesetzte Pause.',
      answer: true,
    ),
  ],
);

const c1Reading72 = ReadingPassage(
  id: 'c1-reading-72',
  levelCode: 'C1',
  afterLessonId: 'c1-26-word-order-emphasis',
  title: 'Plädoyer für den Nachtisch',
  titleTranslation: 'مرافعة دفاعاً عن الحلوى',
  text:
      'Hohes Gericht! '
      'Angeklagt ist der Nachtisch. '
      'Ihm wird vorgeworfen, süß, überflüssig und an allem schuld zu sein.\n\n'
      'Süß, das räumen wir ein. '
      'Überflüssig? '
      'Überflüssig ist auch Musik, sind Blumen, ist der Umweg am See entlang. '
      'Wer nur das Nötige zulässt, der isst, um zu arbeiten, und arbeitet, um zu essen.\n\n'
      'Schuld an allem? '
      'Wo war denn die Mousse, meine Damen und Herren, als Sie am Dienstag um Mitternacht vor dem Kühlschrank standen und kalte Nudeln aßen?\n\n'
      'Ich plädiere auf Freispruch. '
      'Nicht täglich, nicht maßlos, aber sonntags, am Tisch, mit zwei Löffeln. '
      'Denn dies, verehrtes Gericht, ist sein eigentliches Verbrechen: Er lässt sich teilen.',
  questions: [
    ReadingChoice(
      question: 'Welche Form ahmt der Text nach?',
      options: ['ein Kochrezept', 'eine Rede vor Gericht', 'einen Arztbrief'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welches Argument steht am Schluss?',
      options: [
        'Süßes schafft Gemeinschaft.',
        'Süßes ist gesund.',
        'Süßes ist billig.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Sprecher behauptet, Nachtisch sei nicht süß.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement:
          'Er vergleicht den Nachtisch mit anderen schönen, unnötigen Dingen.',
      answer: true,
    ),
  ],
);

const c1Reading73 = ReadingPassage(
  id: 'c1-reading-73',
  levelCode: 'C1',
  afterLessonId: 'c1-27-ellipsis',
  title: 'Oma stoppt Zug. Alles gut.',
  titleTranslation: 'جدّة توقف قطاراً. الكلّ بخير',
  text:
      'Sechs Uhr früh, Redaktionssitzung. '
      'Gesucht: eine Überschrift. '
      'Vorhanden: eine Rentnerin, ein Regionalzug, ein Regenschirm.\n\n'
      '„Heldin rettet 200 Leben!“, schlägt der Chef vor. '
      'Aufsehenerregend, keine Frage. '
      'Falsch leider auch. '
      'Tatsächlich hatte Frau Brehm, 81, dem Lokführer gewinkt, weil ihre Enkelin den Turnbeutel vergessen hatte.\n\n'
      '„Schirm-Oma trotzt Stahlkoloss“? '
      'Zu reißerisch. '
      '„Beutel gut, alles gut“? '
      'Ein Wortspiel, immerhin.\n\n'
      'Am Ende druckten wir es schlicht. '
      'Die Leser waren verwirrt. '
      'Mehrere vermuteten eine Anspielung, zwei kündigten ihr Abonnement wegen fehlender Leichen.\n\n'
      'Einprägsam war es dennoch: Die Bahn plakatiert den Satz inzwischen in allen Zügen. '
      'Darunter, als Untertitel: „Bitte nicht nachmachen.“',
  questions: [
    ReadingChoice(
      question: 'Warum hielt Frau Brehm den Zug an?',
      options: [
        'Auf den Gleisen lag ein Baum.',
        'Sie wollte mitfahren.',
        'Ihre Enkelin hatte etwas vergessen.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was macht der Text sichtbar?',
      options: [
        'wie Zeitungen um Aufmerksamkeit kämpfen',
        'wie gefährlich Züge sind',
        'wie man Abonnenten gewinnt',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der erste Vorschlag des Chefs entsprach der Wahrheit.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Bahn verwendet den gedruckten Satz inzwischen selbst.',
      answer: true,
    ),
  ],
);

const c1Reading74 = ReadingPassage(
  id: 'c1-reading-74',
  levelCode: 'C1',
  afterLessonId: 'c1-27-ellipsis',
  title: 'Der Mann hinter „Knackt. Schmeckt.“',
  titleTranslation: 'الرجل وراء «يقرمش. لذيذ.»',
  text:
      'Zwei Wörter, zwei Punkte, zwei Jahre Miete: Für den Spruch auf der Zwiebacktüte bekam Werbetexter Hannes Ruge 1996 ein Vermögen. '
      'Zu Recht?\n\n'
      '„Bezahlt wird nicht, was dasteht“, sagt er. '
      '„Sondern was wegfällt.“ '
      'Dreihundert Fassungen habe er geschrieben, darunter einen halben Roman über Getreide. '
      'Übrig blieb: nichts als der Kern.\n\n'
      'Plakativ ist für ihn kein Schimpfwort. '
      'Ein Blickfang müsse im Vorbeifahren funktionieren, bei Tempo fünfzig, mit quengelnden Kindern auf dem Rücksitz.\n\n'
      'Und privat? '
      'Seiner Frau machte er einen Antrag aus einem Wort. '
      '„Und?“ '
      'Sie antwortete mit zwei. '
      '„Na gut.“ '
      'Sie arbeitet, das sollte man wissen, bei der Konkurrenz.',
  questions: [
    ReadingChoice(
      question: 'Worin besteht laut Ruge die eigentliche Leistung?',
      options: [
        'im Kürzen',
        'im schnellen Schreiben',
        'im Erfinden neuer Wörter',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question:
          'Worauf muss ein Werbespruch seiner Ansicht nach Rücksicht nehmen?',
      options: [
        'auf die Geschichte der Firma',
        'auf flüchtige, abgelenkte Leser',
        'auf den Geschmack der Kinder',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Der bekannte Spruch entstand auf Anhieb.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Seine Frau ist ebenfalls in der Werbung tätig.',
      answer: true,
    ),
  ],
);

const c1Reading75 = ReadingPassage(
  id: 'c1-reading-75',
  levelCode: 'C1',
  afterLessonId: 'c1-28-long-sentences',
  title: 'Philosophie für Siebenjährige',
  titleTranslation: 'فلسفة لأبناء السابعة',
  text:
      '„Wenn ich mir alle Haare schneiden lasse, bin ich dann noch ich?“ '
      'Mit dieser Frage eröffnete Mats, sieben, das philosophische Gespräch in der Grundschule am Teich, das dort jeden Donnerstag stattfindet und von dem die Philosophin Helene Marx sagt, es sei anspruchsvoller als manches Seminar.\n\n'
      'Kinder, so ihre Erfahrung, stört es nicht, wenn auf eine Frage nur weitere folgen, während Erwachsene, die sich an Antworten gewöhnt haben, schnell unruhig werden.\n\n'
      'Einigen konnte man sich an jenem Tag nicht. '
      'Ein Mädchen gab zu bedenken, dass ja auch die Haare nicht wüssten, dass sie Mats gewesen seien. '
      'Daraufhin dachte die Klasse elf Minuten über das Bewusstsein von Haaren nach.',
  questions: [
    ReadingChoice(
      question: 'Was unterscheidet laut Helene Marx Kinder von Erwachsenen?',
      options: [
        'Kinder sind weniger geduldig.',
        'Kinder halten offene Fragen besser aus.',
        'Kinder kennen mehr Antworten.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie endete die Stunde?',
      options: [
        'Es kam eine neue Frage hinzu.',
        'Mats ließ sich die Haare schneiden.',
        'Die Lehrerin gab die Lösung.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement:
          'Die Klasse fand eine gemeinsame Antwort auf die Frage von Mats.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Frau Marx nimmt die Gespräche der Kinder sehr ernst.',
      answer: true,
    ),
  ],
);

const c1Reading76 = ReadingPassage(
  id: 'c1-reading-76',
  levelCode: 'C1',
  afterLessonId: 'c1-28-long-sentences',
  title: 'Ob ich diesen Keks essen musste',
  titleTranslation: 'هل كان عليّ أن آكل هذه الكعكة',
  text:
      'Seit Forscher gezeigt haben wollen, dass unser Gehirn Entscheidungen vorbereitet, ehe sie uns bewusst werden, steht die Willensfreiheit unter Verdacht, eine höfliche Erfindung zu sein.\n\n'
      'Sollte das stimmen, dann habe nicht ich gestern den letzten Keks gegessen, der für meinen Mitbewohner bestimmt war, sondern mein Unterbewusstsein, gegen das ich, wie ich ihm darlegen wollte, machtlos bin.\n\n'
      'Er hörte sich das an, lobte meinen Verstand und erklärte dann, sein eigenes Gehirn habe soeben beschlossen, mein Fahrrad zu behalten. '
      'Moralisch könne er da leider nichts machen.\n\n'
      'Wir haben uns darauf geeinigt, dass Freiheit womöglich unbeweisbar, im Zusammenleben aber unverzichtbar ist. '
      'Kekse kaufe ich jetzt freiwillig nach.',
  questions: [
    ReadingChoice(
      question: 'Wozu benutzt der Erzählende die Hirnforschung zunächst?',
      options: [
        'als Ausrede',
        'als Beweis für seine Klugheit',
        'als Grund für einen Umzug',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie bringt der Mitbewohner ihn zum Einlenken?',
      options: [
        'Er droht mit der Polizei.',
        'Er wendet dieselbe Logik gegen ihn an.',
        'Er widerlegt die Forscher.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement:
          'Am Ende halten beide die Idee der Freiheit für praktisch notwendig.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Keks gehörte dem Erzählenden selbst.',
      answer: false,
    ),
  ],
);

const c1Reading77 = ReadingPassage(
  id: 'c1-reading-77',
  levelCode: 'C1',
  afterLessonId: 'c1-29-text-reference',
  title: 'Mieten oder besitzen?',
  titleTranslation: 'الإيجار أم التملّك؟',
  text:
      'Soziologin Dr. '
      'Meret Zaugg hat Bohrmaschinen untersucht, genauer: deren Besitzer. '
      'Im Laufe ihres Daseins werde eine solche Maschine durchschnittlich elf Minuten benutzt.\n\n'
      'Warum also leiht man sie nicht? '
      'Zwei Erklärungen bieten sich an, Gewohnheit und Stolz. '
      'Erstere lasse sich ändern, Letzterer kaum. '
      'In der Mittelschicht gelte Eigentum nach wie vor als Beweis, es geschafft zu haben.\n\n'
      'Demgegenüber beobachtet sie bei Jüngeren einen Wertewandel. '
      'Diese prahlten eher damit, was sie nicht besäßen. '
      'Auch hierzu passe freilich, dass sie es fotografierten.\n\n'
      'Darüber hinaus fand Zaugg heraus: In Häusern mit gemeinsamer Bohrmaschine kennen sich die Nachbarn beim Namen. '
      'Dafür, so räumt sie ein, werde dort auch sonntags gebohrt.',
  questions: [
    ReadingChoice(
      question: 'Worauf bezieht sich „Letzterer“?',
      options: ['auf die Gewohnheit', 'auf den Stolz', 'auf den Besitzer'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welchen Nebeneffekt hat das Teilen?',
      options: [
        'Die Bewohner lernen einander besser kennen.',
        'Die Maschinen halten länger.',
        'Es wird nur werktags gebohrt.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Eine Bohrmaschine wird meist nur wenige Minuten gebraucht.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement:
          'Bei jungen Leuten nimmt die Bedeutung des Besitzes laut Zaugg zu.',
      answer: false,
    ),
  ],
);

const c1Reading78 = ReadingPassage(
  id: 'c1-reading-78',
  levelCode: 'C1',
  afterLessonId: 'c1-29-text-reference',
  title: 'Die Bank vor dem Haus',
  titleTranslation: 'المقعد أمام البيت',
  text:
      'Zwei Straßen, dieselbe Miete, dieselbe Anzahl Bäume. '
      'In der einen grüßt man sich, in der anderen nicht. '
      'Woran liegt das?\n\n'
      'Soziologen der Hochschule Lahn haben mitgezählt. '
      'Der Unterschied: eine Holzbank, von einem Rentner ohne Genehmigung aufgestellt. '
      'Auf dieser verbringen im Schnitt neun Personen täglich je zwölf Minuten. '
      'Darüber hinaus steht dort ein Eimer mit Kreide.\n\n'
      'Individualismus, heißt es oft, zerstöre das Gemeinwohl. '
      'Die Forscher widersprechen: Die Leute wollten durchaus allein sein, nur eben nebeneinander. '
      'Hierzu brauche es keine Programme, sondern Sitzflächen.\n\n'
      'Letzteres nahm die Stadt wörtlich und genehmigte vierzig Bänke. '
      'Dem Rentner schickte sie, der Ordnung halber, einen Bescheid über fünfunddreißig Euro. '
      'Er sitzt ihn aus.',
  questions: [
    ReadingChoice(
      question: 'Worin unterscheiden sich die beiden Straßen?',
      options: [
        'im Einkommen der Bewohner',
        'in einer Sitzgelegenheit',
        'in der Zahl der Bäume',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was bedeutet der letzte Satz?',
      options: [
        'Er zahlt nicht und wartet ab.',
        'Er hat Beschwerde eingelegt.',
        'Er baut die Bank ab.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Nach Meinung der Forscher schließen sich Eigenständigkeit und Gemeinschaft aus.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Bank war nicht offiziell genehmigt.',
      answer: true,
    ),
  ],
);

const c1Reading79 = ReadingPassage(
  id: 'c1-reading-79',
  levelCode: 'C1',
  afterLessonId: 'c1-30-punctuation',
  title: 'Tod eines Semikolons',
  titleTranslation: 'موت فاصلة منقوطة',
  text:
      'Es war immer das höflichste der Satzzeichen; es trennte, ohne zu verlassen. '
      'Nun droht das Semikolon zu verschwinden. '
      'In einem durchschnittlichen Roman findet man es heute dreimal: zweimal aus Versehen.\n\n'
      'Lektorin Edda Wulf kämpft dagegen. '
      '„Der Punkt ist eine Tür, das Komma ein Vorhang“, sagt sie, „das Semikolon aber eine angelehnte Tür.“ '
      'Jungen Autoren schenkt sie zum Vertragsabschluss je zehn Stück, ausgeschnitten aus Pappe.\n\n'
      'Der Gedankenstrich hingegen – das räumt sie ein – vermehrt sich ungehemmt. '
      'Er sei bequem, er sehe nach Nachdenken aus.\n\n'
      'Und das Ausrufezeichen? '
      '„Brauche ich zweimal im Jahr“, sagt Wulf. '
      '„Bei Feuer; und wenn jemand ‚Korrektur gelesen‘ hat.“',
  questions: [
    ReadingChoice(
      question: 'Was leistet das Semikolon nach Ansicht der Lektorin?',
      options: [
        'Es beendet einen Gedanken endgültig.',
        'Es trennt Sätze und hält sie zugleich verbunden.',
        'Es drückt Gefühle aus.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie steht sie zum Gedankenstrich?',
      options: [
        'Sie findet, dass er zu häufig verwendet wird.',
        'Sie hält ihn für höflich.',
        'Sie schneidet ihn aus Pappe aus.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Das Semikolon wird in heutigen Romanen selten gebraucht.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Frau Wulf benutzt Ausrufezeichen täglich.',
      answer: false,
    ),
  ],
);

const c1Reading80 = ReadingPassage(
  id: 'c1-reading-80',
  levelCode: 'C1',
  afterLessonId: 'c1-30-punctuation',
  title: 'Der teuerste Tippfehler',
  titleTranslation: 'أغلى خطأ مطبعي',
  text:
      '„Komm wir essen Opa.“ '
      'Dass Zeichensetzung Leben retten kann, lernt jedes Kind anhand dieses Satzes. '
      'Dass sie Geld kostet, lernte die Gemeinde Tiefenbach.\n\n'
      'Im Vertrag über das Sommerfest stand: „Der Veranstalter zahlt, nicht die Gemeinde.“ '
      'Gedruckt wurde: „Der Veranstalter zahlt nicht, die Gemeinde.“ '
      'Ein verrutschtes Komma, elftausend Euro.\n\n'
      'Bürgermeisterin Lenz nahm es sportlich. '
      'Sie stellte einen pensionierten Deutschlehrer ein, der seither jedes Schriftstück liest, mit rotem Stift und ohne Gnade. '
      'Er fand in alten Akten neununddreißig weitere Tücken, darunter eine fehlende Klammer, die der Gemeinde rückwirkend einen halben Wald bescherte.\n\n'
      'Nach diesem Komma hat man nun einen Platz benannt. '
      'Er liegt, wie es sich gehört, zwischen zwei Straßen.',
  questions: [
    ReadingChoice(
      question: 'Welche Folge hatte der Fehler?',
      options: [
        'Die Gemeinde musste bezahlen.',
        'Das Fest fiel aus.',
        'Der Veranstalter wurde verurteilt.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was brachte die Arbeit des Lehrers der Gemeinde ein?',
      options: [
        'zusätzlichen Grundbesitz',
        'einen Rechtsstreit',
        'neue Straßen',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Bürgermeisterin reagierte gelassen und zog Konsequenzen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'In den alten Akten war alles fehlerfrei.',
      answer: false,
    ),
  ],
);

const c1Reading81 = ReadingPassage(
  id: 'c1-reading-81',
  levelCode: 'C1',
  afterLessonId: 'c1-31-irony',
  title: 'Herzlichen Glückwunsch, Sie stehen im Stau',
  titleTranslation: 'تهانينا، أنتم في زحمة السير',
  text:
      'Wieder einmal haben die Verkehrsplaner Großes geleistet. '
      'Die Umleitung um die Baustelle führt neuerdings durch eine zweite Baustelle, was für Abwechslung sorgt.\n\n'
      'Besonders durchdacht ist die Ampel am Ring. '
      'Sie schaltet auf Grün, sobald niemand mehr da ist. '
      'Man möchte den Erfinder umarmen, käme man nur bis zu ihm durch.\n\n'
      'Kleinliche Naturen fordern nun Radwege. '
      'Dabei haben wir doch einen! '
      'Er ist vierzig Meter lang und endet an einem Baum, der vermutlich auch auf jemanden wartet.\n\n'
      'Ich jedenfalls genieße die gewonnene Lebenszeit. '
      'Gestern habe ich im Wagen Weihnachtskarten geschrieben. '
      'Es ist zwar erst Mai, doch ich muss ja noch zur Post.',
  questions: [
    ReadingChoice(
      question: 'Wie ist das Lob für die Planer zu verstehen?',
      options: [
        'als ehrliche Anerkennung',
        'als das Gegenteil dessen, was dasteht',
        'als Dank für den Radweg',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was kritisiert der Text eigentlich?',
      options: [
        'schlechte Verkehrsplanung',
        'ungeduldige Radfahrer',
        'zu viele Weihnachtskarten',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Radweg ist kurz und nutzlos.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Verfasser freut sich wirklich über die Zeit im Stau.',
      answer: false,
    ),
  ],
);

const c1Reading82 = ReadingPassage(
  id: 'c1-reading-82',
  levelCode: 'C1',
  afterLessonId: 'c1-31-irony',
  title: 'Lachen in Reihe eins',
  titleTranslation: 'الضحك في الصف الأول',
  text:
      'Kabarettistin Tuna Berger im Gespräch\n\n'
      'Worüber darf Satire lachen?\n\n'
      'Über jeden, der oben steht. '
      'Nach unten zu treten, ist kein Humor, sondern Turnen.\n\n'
      'Verstehen alle Ihre Ironie?\n\n'
      'Nein. '
      'Neulich lobte ich eine Stunde lang den Mietmarkt. '
      'Danach bat mich ein Vermieter um ein Autogramm. '
      'Ich schrieb: „Weiter so!“ '
      'Er hat es gerahmt.\n\n'
      'Tut Spott nicht auch weh?\n\n'
      'Doch. '
      'Ich verspotte zuerst mich selbst, dann haben die Leute Vertrauen. '
      'Und Galgenhumor lernt man, wenn man vor vier Zuschauern spielt, von denen zwei die Techniker sind.\n\n'
      'Gab es das?\n\n'
      'Fünfzehn Jahre lang. '
      'Die beiden Techniker kommen heute noch. '
      'Freiwillig, sagen sie. '
      'Das halte ich für Übertreibung, aber für eine nette.',
  questions: [
    ReadingChoice(
      question: 'Welche Grenze zieht Frau Berger?',
      options: [
        'Man soll sich nicht über Schwächere lustig machen.',
        'Man soll nie über Politik lachen.',
        'Man soll nur über sich selbst sprechen.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was zeigt die Geschichte vom Vermieter?',
      options: [
        'Vermieter haben Humor.',
        'Ironie wird manchmal missverstanden.',
        'Autogramme sind wertvoll.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Sie hatte von Beginn an großen Erfolg.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Selbstironie hilft ihr, das Publikum zu gewinnen.',
      answer: true,
    ),
  ],
);

const c1Reading83 = ReadingPassage(
  id: 'c1-reading-83',
  levelCode: 'C1',
  afterLessonId: 'c1-32-euphemisms',
  title: 'Wir haben Sie freigestellt',
  titleTranslation: 'لقد أعفيناكم',
  text:
      'Niemand wird mehr entlassen. '
      'Man wird „freigesetzt“, wie eine Taube. '
      'Die Firma „richtet sich neu aus“, und wer dabei hinausfällt, dem stehen „alle Türen offen“, vor allem eine.\n\n'
      'Euphemismen beschönigen, das ist ihr Beruf. '
      'Harmlos sind sie im Schlafzimmer und beim Friseur. '
      'Gefährlich werden sie, wo sie Verantwortung verschwinden lassen: Wenn von „Kollateralschäden“ '
      'die Rede ist, liegt irgendwo jemand, dessen Namen keiner nennt.\n\n'
      'Jedes Jahr kürt eine Jury das Unwort des Jahres. '
      'Das ändert wenig, schärft aber das Ohr.\n\n'
      'Mein Vorschlag: Sagen Sie es laut und einfach. '
      '„Wir haben zu viel Geld verloren, und Sie bezahlen dafür.“ '
      'Wer das nicht über die Lippen bringt, sollte vielleicht nicht den Satz ändern, sondern den Plan.',
  questions: [
    ReadingChoice(
      question: 'Wann werden beschönigende Ausdrücke laut Text gefährlich?',
      options: [
        'im privaten Gespräch',
        'wenn sie Leid und Verantwortung verdecken',
        'wenn man sie nicht versteht',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was empfiehlt der Verfasser am Ende?',
      options: [
        'bessere Umschreibungen zu suchen',
        'die Jury abzuschaffen',
        'unschöne Entscheidungen selbst zu überdenken',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Der Verfasser lehnt beschönigende Wörter in jeder Lage ab.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Vergleich mit der Taube ist spöttisch gemeint.',
      answer: true,
    ),
  ],
);

const c1Reading84 = ReadingPassage(
  id: 'c1-reading-84',
  levelCode: 'C1',
  afterLessonId: 'c1-32-euphemisms',
  title: 'Wie eine Lüge laufen lernt',
  titleTranslation: 'كيف تتعلّم الكذبة المشي',
  text:
      'Zuerst ist da ein Foto: ein leerer Supermarkt. '
      'Dann ein Satz: „So sieht es bald überall aus.“ '
      'Kein Datum, kein Ort. '
      'Aufgenommen wurde es, wie sich später zeigt, beim Umbau.\n\n'
      'Bis dahin haben es zwei Millionen gesehen. '
      'Manipulation braucht selten eine erfundene Geschichte, es genügt eine weggelassene. '
      'Populisten wissen das. '
      'Ein Feindbild liefern sie gleich mit, denn Angst sucht sich gern eine Adresse.\n\n'
      'Faktencheckerin Olga Lind rät zu drei Fragen: Wer sagt das? '
      'Woher weiß er es? '
      'Und warum macht es mich so wütend? '
      'Vor allem die dritte helfe gegen Propaganda.\n\n'
      'Der Supermarkt ist übrigens wieder geöffnet. '
      'Das Foto davon hat elf Personen gefallen, darunter Olga und der Filialleiter.',
  questions: [
    ReadingChoice(
      question: 'Wodurch täuschte das Bild?',
      options: [
        'Es war technisch verändert.',
        'Wichtige Informationen dazu fehlten.',
        'Es zeigte ein fremdes Land.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum ist die dritte Frage so nützlich?',
      options: [
        'Man erkennt, dass mit Gefühlen gearbeitet wird.',
        'Man findet dadurch den Fotografen.',
        'Man wird dadurch beliebter.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement:
          'Die Richtigstellung erreichte ebenso viele Menschen wie das Foto.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Laden war nur wegen Bauarbeiten leer.',
      answer: true,
    ),
  ],
);

const c1Reading85 = ReadingPassage(
  id: 'c1-reading-85',
  levelCode: 'C1',
  afterLessonId: 'c1-33-register-youth-slang',
  title: 'Oma googelt, Enkel schreibt Briefe',
  titleTranslation: 'الجدّة تبحث والحفيد يكتب رسائل',
  text:
      '„Digga, das ist voll cringe“, sagte meine Großmutter, als ich ihr zum Geburtstag einen Blumenstrauß überreichte. '
      'Sie ist 83 und besucht einen Kurs über Jugendsprache.\n\n'
      'Ich, 22, studiere Germanistik und schreibe seit Kurzem mit Füller. '
      'Modewörter meide ich, sie altern schlecht. '
      '„Knorke“ '
      'wird schließlich auch nicht mehr gesagt.\n\n'
      '„Eben“, meint Oma. '
      '„Benutz sie, solange sie frisch sind, wie Erdbeeren.“\n\n'
      'Der Sprachwandel verläuft in unserer Familie also rückwärts. '
      'Neulich fragte sie mich, was „mitnichten“ '
      'bedeute. '
      'Ich erklärte es ihr. '
      'Sie notierte es und fragte, ob man das noch retten könne oder ob es schon ausgestorben sei. '
      'Mitnichten, sagte ich.',
  questions: [
    ReadingChoice(
      question: 'Was ist an der Familie ungewöhnlich?',
      options: [
        'Die Rollen von Alt und Jung sind vertauscht.',
        'Niemand interessiert sich für Sprache.',
        'Alle sprechen eine Fremdsprache.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wozu dient der Vergleich mit den Erdbeeren?',
      options: [
        'Er zeigt, dass Jugendsprache süß klingt.',
        'Er zeigt, dass Modewörter schnell veralten.',
        'Er zeigt, dass die Großmutter gern isst.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Großmutter lernt freiwillig, wie Jugendliche reden.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Enkel benutzt am liebsten die neuesten Ausdrücke.',
      answer: false,
    ),
  ],
);

const c1Reading86 = ReadingPassage(
  id: 'c1-reading-86',
  levelCode: 'C1',
  afterLessonId: 'c1-33-register-youth-slang',
  title: 'Handy, Beamer und andere Erfindungen',
  titleTranslation: 'هاندي وبيمر واختراعات أخرى',
  text:
      'Sprachpuristen beklagen seit Jahrhunderten, das Deutsche gehe unter. '
      'Früher war das Französische schuld, heute sind es Anglizismen.\n\n'
      'Dabei ist die Lage komischer, als sie glauben. '
      '„Handy“ '
      'sagt in London niemand, wenn er telefonieren will, und wer in New York um einen „Beamer“ '
      'bittet, bekommt womöglich einen BMW gezeigt. '
      'Solche Wörter haben wir nicht geborgt, sondern selbst gebastelt.\n\n'
      'Manches ließ sich eindeutschen, ohne dass es jemand merkte: „Keks“ '
      'war einmal „cakes“, „Streik“ '
      'kam von „strike“. '
      'Beschwert hat sich darüber seit hundert Jahren keiner.\n\n'
      'Sprachpflege, scheint mir, heißt nicht, die Tür zuzusperren. '
      'Es heißt, den Gästen zu zeigen, wo die Hausschuhe stehen.',
  questions: [
    ReadingChoice(
      question: 'Was ist an Wörtern wie „Handy“ bemerkenswert?',
      options: [
        'Sie klingen englisch, werden dort aber anders verwendet.',
        'Sie stammen aus dem Französischen.',
        'Sie sind im Deutschen verboten.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Welche Haltung vertritt der Text?',
      options: [
        'Fremde Wörter sollten ersetzt werden.',
        'Neue Wörter dürfen kommen und passen sich an.',
        'Früher war die Sprache besser.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Klagen über den Untergang des Deutschen sind etwas Neues.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Das Wort „Keks“ geht auf ein englisches Wort zurück.',
      answer: true,
    ),
  ],
);

const c1Reading87 = ReadingPassage(
  id: 'c1-reading-87',
  levelCode: 'C1',
  afterLessonId: 'c1-34-particles-advanced',
  title: 'Dicke Luft in der Spülküche',
  titleTranslation: 'توتّر في غرفة غسل الصحون',
  text:
      '„Räum ruhig mal die Maschine ein“, sagte ich zu meinem Bruder. '
      'Schon war der Zoff da.\n\n'
      'Er behauptet, Messer gehörten mit der Klinge nach oben. '
      'Ich sage, bloß nicht! '
      'Unsere Mutter schlichtet seit dreißig Jahren und hat dabei drei Tassen verloren.\n\n'
      'Diesmal wurde es ernst. '
      'Er stichelte, ich nörgele wie Tante Uschi. '
      'Ich nannte ihn einen Dickkopf. '
      'Beide fuhren wir aus der Haut, während das Wasser aus der Maschine lief, denn keiner hatte die Tür geschlossen.\n\n'
      'Wir wischten schweigend. '
      'Dann fing er an zu lachen, ich auch. '
      'Einen Sündenbock fanden wir ebenfalls: den Hund. '
      'Der trug es mit Fassung. '
      'Er hatte als Einziger etwas vom Braten abbekommen.',
  questions: [
    ReadingChoice(
      question: 'Worüber stritten die Geschwister?',
      options: [
        'über die richtige Lage der Messer',
        'über den Braten',
        'über das Verhalten der Mutter',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie löste sich die Spannung?',
      options: [
        'Die Mutter griff ein.',
        'Sie mussten gemeinsam über die Lage lachen.',
        'Der Bruder ging nach Hause.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Weil beide abgelenkt waren, gab es eine Überschwemmung.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Hund war tatsächlich schuld an dem Unglück.',
      answer: false,
    ),
  ],
);

const c1Reading88 = ReadingPassage(
  id: 'c1-reading-88',
  levelCode: 'C1',
  afterLessonId: 'c1-34-particles-advanced',
  title: 'Nörgeln, aber richtig',
  titleTranslation: 'التذمّر، لكن بإتقان',
  text:
      'Der Nörgler hat einen schlechten Ruf. '
      'Zu Unrecht, findet Paartherapeut Vincent Adler. '
      'Wer nörgele, habe die Hoffnung schließlich noch nicht aufgegeben.\n\n'
      'Zanken dürfe man sich also ruhig, nur bitte nach Regeln. '
      'Bloß nicht „immer“ '
      'und „nie“ '
      'sagen, denn beides stimme nie. '
      'Und bloß nicht nach 23 Uhr, da streite nur noch die Müdigkeit.\n\n'
      'Sturheit hält Adler für überschätzt. '
      'Bei ihm sitzen manchmal zwei Dickköpfige auf dem Sofa, die sich seit neun Jahren über eine Heizung zanken. '
      '„Dann drehe ich sie aus, und wir warten, wer zuerst friert.“\n\n'
      'Meist rücken die beiden irgendwann zusammen. '
      'Ob aus Zuneigung oder wegen der Kälte, sei zweitrangig. '
      'Hauptsache, man rücke.',
  questions: [
    ReadingChoice(
      question: 'Was sieht Adler im Nörgeln Positives?',
      options: [
        'Es zeigt, dass man noch etwas erwartet.',
        'Es macht wach.',
        'Es verhindert jeden Streit.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wozu dreht er die Heizung aus?',
      options: [
        'Er will Energie sparen.',
        'Er will die beiden einander näherbringen.',
        'Er will die Sitzung beenden.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Adler rät davon ab, spät in der Nacht zu streiten.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Verallgemeinernde Wörter hält er im Streit für hilfreich.',
      answer: false,
    ),
  ],
);

const c1Reading89 = ReadingPassage(
  id: 'c1-reading-89',
  levelCode: 'C1',
  afterLessonId: 'c1-35-politeness-conflict',
  title: 'Der Chef, der Fragen stellte',
  titleTranslation: 'المدير الذي يطرح أسئلة',
  text:
      'Aus einem Arbeitszeugnis, diesmal umgekehrt: Die Belegschaft bewertet ihre Führungskraft.\n\n'
      '„Herr Quist leitete unsere Abteilung sechs Jahre lang. '
      'Hierarchie war ihm bekannt, er machte jedoch nur im Notfall Gebrauch davon. '
      'Bei Meinungsverschiedenheiten hörte er zu, mitunter sogar uns.\n\n'
      'Sein Führungsstil war konstruktiv. '
      'Er delegierte Aufgaben und, was seltener ist, auch das Lob dafür. '
      'Fehler nannte er ‚Umwege mit Aussicht‘. '
      'Seine Eigeninitiative beim Kaffeekochen bleibt unvergessen, das Ergebnis leider ebenfalls.\n\n'
      'Die Fluktuation sank unter ihm auf null, sieht man von der Zimmerpflanze ab. '
      'Wir hätten ihn gern behalten und wünschen seiner neuen Firma, dass sie ihn verdient.“\n\n'
      'Unterschrieben haben alle siebzehn. '
      'Quist hat es eingerahmt, neben dem echten.',
  questions: [
    ReadingChoice(
      question: 'Was ist das Besondere an diesem Zeugnis?',
      options: [
        'Es wurde von den Angestellten verfasst.',
        'Es ist sehr negativ.',
        'Es wurde nie überreicht.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Welche Eigenschaft wird mit Humor kritisiert?',
      options: [
        'seine Ungeduld',
        'die Qualität seines Kaffees',
        'sein Umgang mit Fehlern',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Herr Quist nahm Lob immer für sich allein in Anspruch.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'In seiner Zeit verließ kaum jemand die Abteilung.',
      answer: true,
    ),
  ],
);

const c1Reading90 = ReadingPassage(
  id: 'c1-reading-90',
  levelCode: 'C1',
  afterLessonId: 'c1-35-politeness-conflict',
  title: 'Kritik im Sandwich',
  titleTranslation: 'النقد في شطيرة',
  text:
      'Erst ein Lob, dann der Tadel, dann wieder ein Lob: So lernen es Vorgesetzte seit Jahrzehnten. '
      'Personalberaterin Yara Mansour rät davon ab.\n\n'
      '„Nach dem zweiten Mal hören die Leute das Lob nicht mehr. '
      'Sie warten auf den Schinken.“ '
      'Wer konstruktiv sein wolle, trenne beides. '
      'Lob brauche keinen Anlass, Kritik dagegen einen Vorschlag.\n\n'
      'Gut fürs Betriebsklima sei auch die umgekehrte Richtung. '
      'In einem Betrieb, den sie beriet, dürfen Auszubildende dem Direktor einmal im Monat sagen, was sie stört. '
      'Anfangs blieb es still. '
      'Dann meldete sich einer: Die Tür seines Büros quietsche, das mache allen Angst.\n\n'
      'Sie wurde geölt. '
      'Seitdem kommen die Leute herein. '
      'Das nenne sie, sagt Mansour, Mitspracherecht.',
  questions: [
    ReadingChoice(
      question:
          'Warum hält Frau Mansour die Technik mit doppeltem Lob für schlecht?',
      options: [
        'Sie dauert zu lange.',
        'Das Lob wirkt irgendwann nicht mehr glaubhaft.',
        'Vorgesetzte loben ungern.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was gehört ihrer Ansicht nach zu jeder Kritik?',
      options: [
        'eine Idee, wie es besser geht',
        'ein kleines Geschenk',
        'ein Zeuge',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Auszubildenden äußerten sich sofort sehr offen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Eine Kleinigkeit veränderte den Kontakt zum Direktor.',
      answer: true,
    ),
  ],
);

const c1Reading91 = ReadingPassage(
  id: 'c1-reading-91',
  levelCode: 'C1',
  afterLessonId: 'c1-36-academic-style',
  title: 'Der Brotversuch',
  titleTranslation: 'تجربة الخبز',
  text:
      'Die vorliegende Untersuchung geht der Fragestellung nach, warum ein Butterbrot stets auf die bestrichene Seite fällt. '
      'Der Forschungsstand ist dürftig: Bisherige Darlegungen beruhen überwiegend auf Flüchen.\n\n'
      'Methodisch wurde wie folgt vorgegangen: Zwei Versuchspersonen, beide sieben Jahre alt, stießen je hundert Brote vom Tisch. '
      'Variiert wurden Belag und Tischhöhe.\n\n'
      'Die Analyse ergab: Bei üblicher Höhe schafft das Brot nur eine halbe Drehung und landet auf der Butter. '
      'Bei drei Metern hingegen fällt es häufig richtig herum. '
      'Die Empirie spricht also für höhere Tische.\n\n'
      'Eine Forschungslücke besteht hinsichtlich der Marmelade. '
      'Die Versuchspersonen haben das Material aufgegessen. '
      'Der Hund, als Variable nicht vorgesehen, half dabei.',
  questions: [
    ReadingChoice(
      question: 'Wovon hängt laut Versuch ab, wie das Brot landet?',
      options: [
        'vom Gewicht der Butter',
        'von der Fallhöhe',
        'vom Alter der Kinder',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Worin liegt die Komik des Textes?',
      options: [
        'Ein alltäglicher Vorgang wird streng wissenschaftlich beschrieben.',
        'Die Kinder erzählen Witze.',
        'Der Hund führt die Untersuchung durch.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement:
          'Bei großer Höhe landet das Brot oft mit der Butter nach oben.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Frage nach der Marmelade wurde vollständig geklärt.',
      answer: false,
    ),
  ],
);

const c1Reading92 = ReadingPassage(
  id: 'c1-reading-92',
  levelCode: 'C1',
  afterLessonId: 'c1-36-academic-style',
  title: 'Was Forscher nicht erzählen',
  titleTranslation: 'ما لا يرويه الباحثون',
  text:
      'In wissenschaftlichen Aufsätzen steht, was gelang. '
      'Biologin Swantje Ahlers sammelt das andere: Misserfolge, sauber dokumentiert.\n\n'
      'Ihr Archiv umfasst neunhundert Versuche ohne Ergebnis. '
      '„Neun Gruppen haben denselben Irrweg genommen, weil niemand den acht vorigen sagte, dass er im Sumpf endet“, erklärt sie. '
      'Eine Methode, die nicht funktioniert, sei eine wertvolle Auskunft.\n\n'
      'Kollegen reagierten zunächst verlegen. '
      'Mittlerweile schicken sie ihr Pannen mit einem gewissen Stolz. '
      'Eingereicht wurde kürzlich die Analyse einer seltenen Alge, die sich nach drei Jahren als grüne Socke erwies.\n\n'
      'Auch diese Arbeit wurde empirisch einwandfrei durchgeführt. '
      'Die Daten zur Socke sind frei zugänglich. '
      'Sie wurden bereits viermal verwendet.',
  questions: [
    ReadingChoice(
      question: 'Warum hält Frau Ahlers Misserfolge für wichtig?',
      options: [
        'Andere müssen dieselben Fehler nicht wiederholen.',
        'Sie sind unterhaltsam.',
        'Sie bringen mehr Geld ein.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie hat sich die Haltung der Kollegen verändert?',
      options: [
        'Aus Scham wurde Bereitschaft zum Teilen.',
        'Sie lehnen das Archiv inzwischen ab.',
        'Sie verheimlichen ihre Fehler stärker.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement:
          'Bei der vermeintlichen Alge handelte es sich um ein Kleidungsstück.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'In Aufsätzen wird üblicherweise ausführlich über Fehlschläge berichtet.',
      answer: false,
    ),
  ],
);

const c1Reading93 = ReadingPassage(
  id: 'c1-reading-93',
  levelCode: 'C1',
  afterLessonId: 'c1-37-quoting-sources',
  title: 'Wer hat das gesagt?',
  titleTranslation: 'من قال هذا؟',
  text:
      '„Glauben Sie nicht alles, was im Internet steht. '
      '(Goethe)“ '
      'Falsche Zuschreibungen gibt es zu Tausenden. '
      'Einstein soll so viel gesagt haben, dass ihm für die Physik kaum Zeit geblieben wäre.\n\n'
      'Bibliothekar Matthis Oehme geht solchen Sätzen nach. '
      'Für etwa ein Drittel findet er einen Beleg. '
      'Der Rest führt über Kalenderblätter und Teetassen ins Nichts.\n\n'
      '„Eine Quellenangabe ist kein Zierrat“, sagt er. '
      'Wer den wahren Urheber verschweige, bestehle ihn, meist sei es eine Frau gewesen. '
      'Ein beliebter Satz über Mut stamme etwa nicht von einem Kaiser, sondern aus dem Brief einer Köchin.\n\n'
      'Oehme hat ihr eine Tasse drucken lassen. '
      'Mit Namen, Datum und Fundstelle auf dem Boden.',
  questions: [
    ReadingChoice(
      question: 'Wie viele Zitate kann Oehme nachweisen?',
      options: ['fast alle', 'rund jedes dritte', 'kein einziges'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Weshalb ist ihm die Herkunft so wichtig?',
      options: [
        'Er empfindet falsche Angaben als Unrecht gegenüber den wahren Verfassern.',
        'Er verkauft Tassen.',
        'Er verehrt Goethe.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Satz am Anfang stammt wirklich von Goethe.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement:
          'Laut Oehme werden häufig Frauen um ihre Urheberschaft gebracht.',
      answer: true,
    ),
  ],
);

const c1Reading94 = ReadingPassage(
  id: 'c1-reading-94',
  levelCode: 'C1',
  afterLessonId: 'c1-37-quoting-sources',
  title: 'Abgeschrieben, aber mit Gefühl',
  titleTranslation: 'منقول، ولكن بإحساس',
  text:
      'Liebe Frau Professor Hahn,\n\n'
      'Sie haben in meiner Hausarbeit ein Plagiat entdeckt, Seite 14, zweiter Abschnitt. '
      'Ich möchte mich erklären.\n\n'
      'Paraphrasieren wollte ich die Stelle durchaus. '
      'Elfmal habe ich es versucht. '
      'Aber der Satz war so gut, dass jede Fassung schlechter wurde. '
      'Also ließ ich ihn stehen, vergaß die Fußnote und ging schlafen.\n\n'
      'Erst heute sehe ich im Literaturverzeichnis nach und stelle fest: Er ist von Ihnen, Fachzeitschrift für Volkskunde, 1998.\n\n'
      'Das entschuldigt nichts. '
      'Ich schreibe die Arbeit neu, mit Primärliteratur und allen Angaben. '
      'Dürfte ich Ihren Satz diesmal richtig zitieren? '
      'Ich kann ihn mittlerweile auswendig.\n\n'
      'Mit zerknirschten Grüßen\n\n'
      'Jonna Pape',
  questions: [
    ReadingChoice(
      question: 'Wer hat den abgeschriebenen Satz ursprünglich verfasst?',
      options: ['Jonna selbst', 'ein unbekannter Autor', 'die Professorin'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Warum hat Jonna den Satz übernommen?',
      options: [
        'Sie fand ihn unübertrefflich.',
        'Sie hatte keine Zeit.',
        'Sie wollte die Professorin prüfen.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Jonna sieht ihr Verhalten als Fehler an.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Sie bittet darum, die Arbeit nicht neu schreiben zu müssen.',
      answer: false,
    ),
  ],
);

const c1Reading95 = ReadingPassage(
  id: 'c1-reading-95',
  levelCode: 'C1',
  afterLessonId: 'c1-38-defining-classifying',
  title: 'Ist ein Hotdog ein Sandwich?',
  titleTranslation: 'هل الهوت دوغ شطيرة؟',
  text:
      'Zwei Stunden diskutierte unsere Reisegruppe im Zug von Kassel nach Kiel über diese Frage. '
      'Am Ende hatten wir vier Definitionen und einen Fleck.\n\n'
      'Wer einteilen will, braucht ein Merkmal. '
      'Zählt das Brot? '
      'Dann gehört der Hotdog zur Gattung der Sandwiches. '
      'Zählt, dass zwei Scheiben getrennt sind? '
      'Dann nicht, denn sein Brot ist nur aufgeschnitten.\n\n'
      'Biologen kennen das. '
      'Das Schnabeltier legt Eier und säugt seine Jungen; als man es erstmals nach London schickte, hielt man es für einen Scherz. '
      'Man klassifizierte es schließlich als Säugetier, mit Zusatzbemerkung.\n\n'
      'Grenzfälle, so lernten wir, sind kein Fehler der Einteilung. '
      'Sie zeigen, dass die Welt vor den Schubladen da war. '
      'Der Fleck war übrigens Senf.',
  questions: [
    ReadingChoice(
      question: 'Was soll das Beispiel des Schnabeltiers verdeutlichen?',
      options: [
        'Auch in der Natur passt nicht alles in feste Gruppen.',
        'Tiere sind schwer zu fangen.',
        'Biologen arbeiten ungenau.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Welches Ergebnis hatte das Gespräch?',
      options: [
        'Man einigte sich auf keine eindeutige Definition.',
        'Der Hotdog gilt nun als Sandwich.',
        'Die Freunde zerstritten sich.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Das Schnabeltier wurde von Anfang an ernst genommen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Grenzfälle sprechen laut Text nicht gegen jede Ordnung.',
      answer: true,
    ),
  ],
);

const c1Reading96 = ReadingPassage(
  id: 'c1-reading-96',
  levelCode: 'C1',
  afterLessonId: 'c1-39-cause-effect-science',
  title: 'Schuld war der Biber',
  titleTranslation: 'المذنب كان القندس',
  text:
      'Als im Juli in Erlenbach das Internet ausfiel, suchte man den Verursacher zuerst bei der Technik, dann bei der Nachbargemeinde.\n\n'
      'Tatsächlich hatte ein Biber eine Weide gefällt, die auf eine Leitung stürzte. '
      'Der Ausfall wiederum löste eine Kette aus: Der Supermarkt konnte nicht kassieren, die Leute tauschten Eier gegen Batterien, und am Abend saß das halbe Dorf am Fluss, um den Täter zu sehen.\n\n'
      'Ursächlich, so eine Gewässerkundlerin, sei streng betrachtet nicht das Tier. '
      'Man habe den Fluss begradigt, der Biber korrigiere das lediglich. '
      'Seine Dämme hielten bei Starkregen sogar Wasser zurück.\n\n'
      'Die Leitung liegt inzwischen unter der Erde. '
      'Der Biber liegt, soweit bekannt, zufrieden daneben.',
  questions: [
    ReadingChoice(
      question: 'Welche Ursache nennt die Fachfrau eigentlich?',
      options: [
        'die alte Technik',
        'den Eingriff des Menschen in den Fluss',
        'die Nachbargemeinde',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welchen Nutzen hat der Biber?',
      options: [
        'Er mildert die Folgen starken Regens.',
        'Er repariert Leitungen.',
        'Er lockt zahlende Touristen an.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement:
          'Während des Ausfalls halfen sich die Bewohner mit Tauschgeschäften.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Biber wurde nach dem Vorfall vertrieben.',
      answer: false,
    ),
  ],
);

const c1Reading97 = ReadingPassage(
  id: 'c1-reading-97',
  levelCode: 'C1',
  afterLessonId: 'c1-40-numbers-data-language',
  title: 'Achtzig Prozent Regen',
  titleTranslation: 'ثمانون بالمئة مطر',
  text:
      '„Regenwahrscheinlichkeit dreißig Prozent.“ '
      'Was heißt das? '
      'In einer Umfrage nannten annähernd vier von zehn Befragten eine falsche Antwort: Es regne auf dreißig Prozent der Fläche oder während dreißig Prozent des Tages.\n\n'
      'Gemeint ist: An zehn Tagen mit genau solchen Bedingungen fällt schätzungsweise an dreien Regen. '
      'Der Algorithmus kennt nur ähnliche Tage, nicht Ihren.\n\n'
      'Heikel wird es in der Medizin. '
      '„Das Risiko verdoppelt sich“ '
      'klingt dramatisch. '
      'Steigt es von einem auf zwei Fälle unter zehntausend, ist das Doppelte immer noch fast nichts, nämlich eine Zunahme um 0,01 Prozentpunkte.\n\n'
      'Fragen Sie also stets: Doppelt so viel wie was? '
      'Und nehmen Sie den Schirm mit. '
      'Meine Fehlerquote liegt bei hundert Prozent.',
  questions: [
    ReadingChoice(
      question: 'Was bedeutet die Angabe „dreißig Prozent“ richtig?',
      options: [
        'Es regnet knapp ein Drittel des Tages.',
        'Bei vergleichbarem Wetter regnet es an drei von zehn Tagen.',
        'Ein Drittel des Landes wird nass.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wovor warnt der Text?',
      options: [
        'vor schlechten Schirmen',
        'vor Vergleichen ohne Ausgangswert',
        'vor Medikamenten',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Mehrheit der Befragten antwortete falsch.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement:
          'Eine Verdopplung kann trotz des großen Wortes unbedeutend sein.',
      answer: true,
    ),
  ],
);

const c1Reading98 = ReadingPassage(
  id: 'c1-reading-98',
  levelCode: 'C1',
  afterLessonId: 'c1-41-literary-analysis',
  title: 'Der Protagonist beschwert sich',
  titleTranslation: 'البطل يشتكي',
  text:
      'Sehr geehrte Autorin,\n\n'
      'ich bin die Hauptfigur Ihrer Kurzgeschichte „Der leere Bahnsteig“ '
      'und möchte Einspruch erheben.\n\n'
      'Seit elf Seiten stehe ich im Regen. '
      'Schülern zufolge symbolisiert er meine Einsamkeit. '
      'Mir ist einfach kalt. '
      'Mein Koffer gilt als Metapher für die Vergangenheit; es sind Hemden darin.\n\n'
      'Mein Gegenspieler, der Schaffner, sitzt derweil im Warmen. '
      'Aus welcher Erzählperspektive soll das gerecht sein? '
      'Der Erzähler behauptet, alles zu wissen, verrät mir aber nicht, wann der Zug kommt.\n\n'
      'Interpretieren Sie mich, wie Sie wollen. '
      'Doch gönnen Sie mir bitte auf Seite zwölf einen Tee.\n\n'
      'Hochachtungsvoll\n\n'
      'K.\n\n'
      'PS: Warum nur ein Buchstabe? '
      'War die Tinte alle?',
  questions: [
    ReadingChoice(
      question: 'Wer spricht in diesem Brief?',
      options: ['ein Schüler', 'eine erfundene Figur', 'der Schaffner'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Worüber macht sich der Text lustig?',
      options: [
        'über das Suchen nach tieferer Bedeutung in jedem Detail',
        'über unpünktliche Züge',
        'über schlechte Schüler',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Für K. hat der Koffer eine tiefere Bedeutung.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'K. fühlt sich vom Erzähler schlecht informiert.',
      answer: true,
    ),
  ],
);

const c1Reading99 = ReadingPassage(
  id: 'c1-reading-99',
  levelCode: 'C1',
  afterLessonId: 'c1-42-poetic-language',
  title: 'Reim dich, oder ich fress dich',
  titleTranslation: 'القافية بأيّ ثمن',
  text:
      'Zum siebzigsten Geburtstag unseres Vereinsvorsitzenden sollte ich ein Gedicht verfassen. '
      'Er heißt Günther Mönch. '
      'Auf „Mönch“ '
      'reimt sich im Deutschen nichts.\n\n'
      'Drei Nächte rang ich mit der ersten Strophe. '
      'Lyriker, dachte ich voller Wehmut, müsste man sein, dann dürfte man den Reim weglassen und es Absicht nennen.\n\n'
      'Also schrieb ich ohne. '
      'Fünf Verse über sein Lachen, seine Leiter und den Apfelbaum, den er für uns alle gepflanzt hat. '
      'Ein Versmaß hatte das nicht, eher ein Hinken.\n\n'
      'Beim Vortragen wurde es still. '
      'Günther, dieses sonst so wetterfeste Antlitz, putzte sich lange die Nase. '
      '„Endlich mal keiner, der ‚Lönch‘ sagt“, brummte er. '
      'Das Blatt hängt im Vereinsheim, neben dem Dartbrett.',
  questions: [
    ReadingChoice(
      question: 'Vor welchem Problem stand die Person?',
      options: [
        'Der Name ließ sich nicht reimen.',
        'Der Vorsitzende mochte keine Gedichte.',
        'Die Zeit war zu knapp.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie nahm Günther das Gedicht auf?',
      options: ['gleichgültig', 'sichtlich bewegt', 'verärgert'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Das Gedicht folgte einem strengen Rhythmus.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Text wird heute im Vereinsheim gezeigt.',
      answer: true,
    ),
  ],
);

const c1Reading100 = ReadingPassage(
  id: 'c1-reading-100',
  levelCode: 'C1',
  afterLessonId: 'c1-43-past-tenses-narrative',
  title: 'Die Nacht der offenen Schranke',
  titleTranslation: 'ليلة الحاجز المفتوح',
  text:
      'Als am 9. '
      'November 1989 die Nachricht vom Mauerfall kam, schlief meine Mutter. '
      'Sie war Krankenschwester in Ost-Berlin und hatte Frühdienst.\n\n'
      'Mein Vater weckte sie. '
      '„Die Grenze ist offen.“ '
      'Sie glaubte, er habe geträumt, und drehte sich um. '
      'Er ging allein, mit Hausschuhen, denn er wollte nur kurz schauen.\n\n'
      'Um vier Uhr kehrte er zurück, mit einer Banane, die ihm eine Fremde geschenkt hatte, und einem Stadtplan des anderen Teils. '
      'Achtundzwanzig Jahre Teilung hatten auf seiner eigenen Karte einen weißen Fleck hinterlassen.\n\n'
      'Meine Mutter ging zum Dienst. '
      'Von neun Kolleginnen erschienen zwei. '
      'Die Wende, sagt sie heute, habe für sie mit doppelter Arbeit begonnen. '
      'Die Hausschuhe besitzt er noch.',
  questions: [
    ReadingChoice(
      question: 'Wie reagierte die Mutter zunächst?',
      options: [
        'Sie hielt die Nachricht für einen Traum ihres Mannes.',
        'Sie lief sofort zur Grenze.',
        'Sie weinte vor Freude.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wofür steht der weiße Fleck auf der Karte?',
      options: [
        'für einen Druckfehler',
        'für den unbekannten Westteil der Stadt',
        'für verschütteten Kaffee',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Viele Kolleginnen fehlten am nächsten Morgen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Vater hatte den Ausflug sorgfältig geplant.',
      answer: false,
    ),
  ],
);

const c1Reading101 = ReadingPassage(
  id: 'c1-reading-101',
  levelCode: 'C1',
  afterLessonId: 'c1-44-film-theatre-review',
  title: 'Hamlet im Hallenbad',
  titleTranslation: 'هاملت في المسبح',
  text:
      'Rezension: Regisseurin Paulina Roth inszeniert „Hamlet“ '
      'in einem stillgelegten Hallenbad. '
      'Das Bühnenbild war also schon da: Kacheln, Startblöcke, eine Uhr, die seit 2011 auf zehn nach vier steht.\n\n'
      'Die Besetzung überrascht. '
      'Hamlet wird von der 67-jährigen Greta Oster gespielt, die zögert, weil sie das Leben kennt, nicht weil sie es fürchtet. '
      'Das ist packend.\n\n'
      'Langatmig gerät dagegen der zweite Teil. '
      'Wer Ophelia ausgerechnet im Nichtschwimmerbecken untergehen lässt, riskiert Heiterkeit, und die gab es reichlich.\n\n'
      'Fazit: eine kluge, frierende Inszenierung. '
      'Warme Kleidung wird empfohlen, Badekappen sind entgegen dem Hinweis an der Kasse freiwillig. '
      'Der Kritiker trug trotzdem eine.',
  questions: [
    ReadingChoice(
      question: 'Was gefällt dem Kritiker besonders?',
      options: [
        'die Darstellerin der Hauptrolle',
        'der zweite Teil',
        'die Temperatur im Raum',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was hält er für misslungen?',
      options: [
        'Eine ernste Szene wirkte unfreiwillig komisch.',
        'Der Ort war schwer zu finden.',
        'Der Text wurde verändert.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Das Bühnenbild wurde aufwendig neu gebaut.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Insgesamt fällt sein Urteil eher positiv aus.',
      answer: true,
    ),
  ],
);

const c1Reading102 = ReadingPassage(
  id: 'c1-reading-102',
  levelCode: 'C1',
  afterLessonId: 'c1-45-culture-comparison',
  title: 'Schuhe aus oder an?',
  titleTranslation: 'نخلع الأحذية أم لا؟',
  text:
      'Als ich nach Deutschland kam, befremdete mich nicht das Wetter, sondern die Direktheit. '
      '„Das steht dir nicht“, sagte eine Kollegin am zweiten Tag. '
      'In meiner Heimat wäre das eine Kriegserklärung gewesen. '
      'Hier war es ein Freundschaftsangebot.\n\n'
      'Umgekehrt verwirrte ich die anderen. '
      'Fragte man mich, ob ich komme, sagte ich „vielleicht“ '
      'und meinte unmissverständlich Nein. '
      'Dreimal wartete man mit dem Essen.\n\n'
      'Verallgemeinern möchte ich nicht. '
      'Gastfreundlich sind Menschen überall, nur die Gepflogenheiten unterscheiden sich: Die einen ziehen dir die Schuhe aus, die anderen einen zweiten Teller aus dem Schrank.\n\n'
      'Zum Perspektivwechsel genügt oft ein Satz: „Wie macht ihr das?“ '
      'Die Bluse trage ich weiterhin. '
      'Die Kollegin hatte aber recht.',
  questions: [
    ReadingChoice(
      question: 'Wie deutet die Person die Bemerkung der Kollegin heute?',
      options: [
        'als Beleidigung',
        'als Zeichen von Vertrauen',
        'als Missverständnis der Sprache',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welches Missverständnis verursachte sie selbst?',
      options: [
        'Ihr „vielleicht“ wurde nicht als Absage verstanden.',
        'Sie kam stets zu früh.',
        'Sie zog die Schuhe nicht aus.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Person findet, dass man in manchen Ländern nicht gastfreundlich ist.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Sie empfiehlt, nach den Gewohnheiten der anderen zu fragen.',
      answer: true,
    ),
  ],
);

const c1Reading103 = ReadingPassage(
  id: 'c1-reading-103',
  levelCode: 'C1',
  afterLessonId: 'c1-46-austrian-swiss-german',
  title: 'Ein Knödel, drei Länder',
  titleTranslation: 'كرة عجين وثلاثة بلدان',
  text:
      'Meine Hochzeit fand im Jänner statt, wie mein Mann sagt, im Januar, wie ich sage. '
      'Er stammt aus Graz, ich aus Kiel, der Trauzeuge aus dem Kanton Uri.\n\n'
      'Die Einkaufsliste war ein Abenteuer. '
      '„Topfen, Erdäpfel, Schlagobers“, stand darauf. '
      'Ich kam mit Blumentöpfen zurück. '
      'Der Schweizer Freund wollte unterdessen sein Velo auf dem Trottoir parkieren, was meine Eltern für eine Krankheit hielten.\n\n'
      'Beim Essen stritten alle über Marillen und Aprikosen, bis mein Großvater rief: „Es ist dasselbe Obst!“ '
      'Darauf herrschte beleidigte Stille.\n\n'
      'Inzwischen haben wir eine Tochter. '
      'Heuer kommt sie in die Schule. '
      'Sie sagt zu Tomaten abwechselnd „Tomaten“ '
      'und „Paradeiser“, je nachdem, von wem sie etwas möchte.',
  questions: [
    ReadingChoice(
      question: 'Warum kam die Braut mit Blumentöpfen zurück?',
      options: [
        'Es gab keine Lebensmittel mehr.',
        'Sie verstand ein österreichisches Wort falsch.',
        'Sie wollte die Feier schmücken.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie nutzt die Tochter ihre Sprachkenntnisse?',
      options: [
        'Sie passt ihre Wortwahl dem Gegenüber an.',
        'Sie korrigiert ihre Eltern.',
        'Sie spricht nur Hochdeutsch.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Alle Beteiligten kamen aus demselben Land.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Großvater wollte den Streit beenden.',
      answer: true,
    ),
  ],
);

const c1Reading104 = ReadingPassage(
  id: 'c1-reading-104',
  levelCode: 'C1',
  afterLessonId: 'c1-47-regional-spoken',
  title: 'Schnacken über den Zaun',
  titleTranslation: 'دردشة فوق السياج',
  text:
      'Parzelle 23, Schrebergarten „Abendfrieden“. '
      'Hier wird geschnackt, nicht geredet. '
      'Wer „Guten Tag“ '
      'sagt, ist von der Bank. '
      'Alle anderen sagen „Moin“, auch um neun Uhr abends.\n\n'
      'Vor zwei Jahren zog eine Familie aus Stuttgart ein. '
      'Sie schwätzten, statt zu schnacken, und stellten keinen Gartenzwerg auf. '
      'Eigenartig, fand der Stammtisch.\n\n'
      'Dann kam der Sturm. '
      'Die Schwaben standen nachts mit der Säge parat und verteilten morgens Maultaschen, deftig und reichlich. '
      'Der Vorsitzende, ein bodenständiger Mann, kaute lange. '
      '„Kann man essen“, sagte er. '
      'Höheres Lob ist im Norden nicht vorgesehen.\n\n'
      'Zum Dank bekam die Familie einen Zwerg geschenkt. '
      'Er steht nun am Tor und trägt, eine Eigenart des neuen Besitzers, eine kleine Kehrschaufel.',
  questions: [
    ReadingChoice(
      question: 'Wodurch gewann die Familie Anerkennung?',
      options: [
        'durch ihre Hilfe nach dem Unwetter',
        'durch viele Gartenzwerge',
        'durch perfektes Plattdeutsch',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie ist „Kann man essen“ hier gemeint?',
      options: ['als Kritik', 'als großes Kompliment', 'als Frage'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'In dem Gartenverein grüßt man zu jeder Tageszeit mit „Moin“.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Familie wurde vom ersten Tag an herzlich aufgenommen.',
      answer: false,
    ),
  ],
);

const c1Reading105 = ReadingPassage(
  id: 'c1-reading-105',
  levelCode: 'C1',
  afterLessonId: 'c1-48-political-system',
  title: 'Wahlhelferin für einen Tag',
  titleTranslation: 'متطوّعة في مكتب اقتراع',
  text:
      'Um 7.30 Uhr schwören wir, neutral zu sein, um 8 Uhr steht der erste Wähler vor der Tür, Herr Baginski, 90, im Anzug. '
      'Er sei immer der Erste, sagt er, seit 1957.\n\n'
      'Wahlkampf ist hier verboten. '
      'Eine Dame muss ihre Jacke ausziehen, weil darauf der Name einer Partei steht. '
      'Darunter trägt sie einen Bademantel.\n\n'
      'Mittags liegt die Wahlbeteiligung bei 41 Prozent. '
      'Ein Vater erklärt seiner Tochter die Gewaltenteilung anhand dreier Gummibärchen. '
      'Sie isst die Regierung.\n\n'
      'Nach 18 Uhr zählen wir. '
      'Zweimal. '
      'Es fehlt ein Zettel, er klebt an meinem Schuh. '
      'Kurz vor Mitternacht stimmt alles. '
      'Wer den Bundestag für fern hält, sollte einmal zählen: Er besteht aus Papier, Kreuzchen und müden Leuten.',
  questions: [
    ReadingChoice(
      question: 'Warum muss die Dame ihre Jacke ablegen?',
      options: [
        'Im Raum ist es zu warm.',
        'Politische Werbung ist im Wahllokal nicht erlaubt.',
        'Die Jacke ist nass.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welche Einsicht vermittelt der letzte Satz?',
      options: [
        'Demokratie lebt von der Mitarbeit gewöhnlicher Menschen.',
        'Wahlen sind überflüssig.',
        'Man sollte digital abstimmen.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Beim ersten Zählen stimmte das Ergebnis nicht.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Herr Baginski wählt zum ersten Mal.',
      answer: false,
    ),
  ],
);

const c1Reading106 = ReadingPassage(
  id: 'c1-reading-106',
  levelCode: 'C1',
  afterLessonId: 'c1-49-education-science-system',
  title: 'Mensa, 12.17 Uhr',
  titleTranslation: 'المطعم الجامعي، 12:17',
  text:
      'Wer eine Universität verstehen will, sollte keine Vorlesung besuchen, sondern die Mensa. '
      'Hier sitzen sie alle: die Stipendiatin mit dem Laptop, der Professor mit der Suppe, drei Erstsemester mit Panik.\n\n'
      'Am Fenstertisch bereiten zwei Kommilitoninnen ihr Auslandssemester vor. '
      'Die eine will nach Oslo, die andere will, dass sie bleibt. '
      'Beides wird nicht ausgesprochen.\n\n'
      'Nebenan klagt eine Dozentin über Drittmittel. '
      'Für Exzellenz gebe es Geld, für Kreide nicht. '
      'Ihre Sprechzeit hält sie seit Jahren hier ab, zwischen Salat und Nachtisch. '
      'Es kämen mehr Studierende als ins Büro, sagt sie, und keiner habe Angst.\n\n'
      'Anwesenheitspflicht besteht nicht. '
      'Trotzdem ist der Saal voll. '
      'Es gibt Kartoffelpuffer.',
  questions: [
    ReadingChoice(
      question: 'Was erfährt man über die beiden Kommilitoninnen?',
      options: [
        'Sie streiten laut.',
        'Eine verschweigt, dass sie die Trennung fürchtet.',
        'Sie reisen gemeinsam.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum empfängt die Dozentin Studierende in der Mensa?',
      options: [
        'Die Atmosphäre ist dort entspannter.',
        'Ihr Büro wird renoviert.',
        'Das Essen ist dort kostenlos.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Dozentin kritisiert, wofür Geld ausgegeben wird.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Verfasser hält Vorlesungen für den besten Einblick in die Universität.',
      answer: false,
    ),
  ],
);

const c1Reading107 = ReadingPassage(
  id: 'c1-reading-107',
  levelCode: 'C1',
  afterLessonId: 'c1-50-work-culture',
  title: 'Freitags bleibt die Säge still',
  titleTranslation: 'المنشار يصمت يوم الجمعة',
  text:
      'Die Schreinerei Obermaier hat die Vier-Tage-Woche eingeführt, bei gleichem Lohn. '
      'Der Steuerberater hielt das für Selbstausbeutung des Chefs, die Konkurrenz für einen Scherz.\n\n'
      'Nach einem Jahr liegt der Umsatz leicht über dem alten. '
      'Von Arbeitsverdichtung könne keine Rede sein, versichert Meister Alois Obermaier. '
      'Man habe lediglich aufgehört, Dinge zweimal zu tun. '
      'Aufträge würden zeitnah digital erfasst, früher standen sie auf Holzresten. '
      'Zwei wurden verheizt.\n\n'
      'Der eigentliche Gewinn sei ein anderer: Auf eine freie Stelle bewarben sich vierunddreißig Leute. '
      'Zuvor waren es null gewesen.\n\n'
      'Und was macht der Meister freitags? '
      '„Ich baue ein Boot“, sagt er. '
      '„In der Werkstatt. '
      'Aber das ist keine Arbeit.“',
  questions: [
    ReadingChoice(
      question: 'Welchen Vorteil betont der Meister besonders?',
      options: [
        'Der Betrieb findet leichter Personal.',
        'Die Löhne konnten gesenkt werden.',
        'Der Steuerberater ist zufrieden.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie wurde die Zeit eingespart?',
      options: [
        'Man arbeitet schneller.',
        'Man vermeidet doppelte Arbeitsschritte.',
        'Man lehnt Kunden ab.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Seit der Umstellung verdienen die Angestellten weniger.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Meister hält sich selbst nicht ganz an die freie Zeit in der Werkstatt.',
      answer: true,
    ),
  ],
);

const c1Reading108 = ReadingPassage(
  id: 'c1-reading-108',
  levelCode: 'C1',
  afterLessonId: 'c1-51-argumentative-text',
  title: 'Die Kamera am Kuchenstand',
  titleTranslation: 'الكاميرا عند كشك الحلوى',
  text:
      'Beim Schulfest verschwanden dreizehn Euro. '
      'Nun fordert der Elternrat eine Überwachungskamera. '
      'Ist das verhältnismäßig?\n\n'
      'Dafür spricht die Abschreckung. '
      'Dem lässt sich entgegenhalten, dass Kinder lernen sollen, ehrlich zu sein, wenn niemand hinsieht. '
      'Wer ständig überwacht wird, übt Vorsicht, nicht Anstand.\n\n'
      'Naheliegend wäre ein Kompromiss: eine Kasse mit Deckel. '
      'Kosten: vier Euro. '
      'Dass darüber niemand sprach, zeigt, wie schnell wir im Spannungsfeld von Sicherheit und Freiheit nach Technik rufen, nicht zuletzt, weil sie nach Entschlossenheit aussieht.\n\n'
      'Bei sorgfältiger Abwägung halte ich die Kamera für überzogen. '
      'Zumal sich das Geld gefunden hat. '
      'Es lag, in Alufolie gewickelt, unter dem Marmorkuchen. '
      'Der Elternrat hatte es dort in Sicherheit gebracht.',
  questions: [
    ReadingChoice(
      question: 'Welches Argument spricht laut Text gegen die Kamera?',
      options: [
        'Sie ist technisch veraltet.',
        'Kinder sollen aus eigenem Antrieb ehrlich sein.',
        'Sie stört beim Backen.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was stellte sich am Ende heraus?',
      options: [
        'Es hatte gar keinen Diebstahl gegeben.',
        'Ein Kind war der Täter.',
        'Die Kasse war kaputt.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Verfasser schlägt eine billigere Lösung vor.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Er hält die Forderung des Elternrats für angemessen.',
      answer: false,
    ),
  ],
);

const c1Reading109 = ReadingPassage(
  id: 'c1-reading-109',
  levelCode: 'C1',
  afterLessonId: 'c1-52-summarizing-multiple-sources',
  title: 'Zwei Studien, ein Schnupfen',
  titleTranslation: 'دراستان وزكام واحد',
  text:
      'Hilft Hühnersuppe gegen Erkältung? '
      'Zwei Arbeiten, zwei Antworten.\n\n'
      'Forscher aus Omaha beobachteten im Labor, dass die Suppe bestimmte Abwehrzellen bremst, was Beschwerden lindern könnte. '
      'Ein Team aus Bern vertritt die Auffassung, entscheidend sei der heiße Dampf; Tee leiste dasselbe.\n\n'
      'Übereinstimmung herrscht darin, dass die Suppe den Erreger nicht beseitigt. '
      'Immun macht sie ebenso wenig. '
      'Die Diskrepanz betrifft allein die Frage, ob das Huhn etwas beiträgt.\n\n'
      'Keine der beiden Arbeiten untersuchte freilich, wer die Suppe bringt. '
      'Dabei deutet eine dritte, kleinere Erhebung unter siebzig Kranken darauf hin, dass sich Personen, die bekocht wurden, einen Tag früher gesund fühlten. '
      'Ansteckend ist offenbar auch Zuwendung.',
  questions: [
    ReadingChoice(
      question: 'Worin sind sich die beiden Teams einig?',
      options: [
        'Die Suppe bekämpft die Ursache der Krankheit nicht.',
        'Tee ist völlig wirkungslos.',
        'Das Huhn ist entscheidend.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was legt die dritte Untersuchung nahe?',
      options: [
        'Suppe wirkt nur kalt.',
        'Fürsorge unterstützt das Wohlbefinden.',
        'Kranke sollten allein bleiben.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement:
          'Laut dem Team aus Bern könnte man statt Suppe auch Tee trinken.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die ersten beiden Studien berücksichtigten, wer die Suppe zubereitet.',
      answer: false,
    ),
  ],
);

const c1Reading110 = ReadingPassage(
  id: 'c1-reading-110',
  levelCode: 'C1',
  afterLessonId: 'c1-53-free-speech-discussion',
  title: 'Darf ich kurz ausreden?',
  titleTranslation: 'هل لي أن أكمل كلامي؟',
  text:
      'Moderatorin Rahel Stern über neunhundert Talkshows\n\n'
      'Was ist das Schwierigste an Ihrem Beruf?\n\n'
      'Das Schweigen auszuhalten. '
      'Wenn jemand ausweicht, warte ich. '
      'Nach vier Sekunden sagt er entweder die Wahrheit oder etwas noch Schöneres.\n\n'
      'Und wenn sich alle ins Wort fallen?\n\n'
      'Dann rede ich leiser. '
      'Das irritiert sie. '
      'Lauter zu werden, bringt nichts, ich bin ja keine Trillerpfeife.\n\n'
      'Bewundern Sie schlagfertige Gäste?\n\n'
      'Weniger als früher. '
      'Schlagfertigkeit ist oft nur Schnelligkeit. '
      'Mich beeindruckte ein Minister, der einmal sagte: „Darauf weiß ich keine Antwort.“ '
      'Das Publikum klatschte zwei Minuten.\n\n'
      'Um auf Ihre erste Frage zurückzukommen: Schwierig ist auch das Wasser. '
      'Es steht immer dort, wo Leute mit den Händen reden.',
  questions: [
    ReadingChoice(
      question: 'Wie bringt Frau Stern ausweichende Gäste zum Reden?',
      options: [
        'Sie wiederholt die Frage laut.',
        'Sie lässt eine Pause entstehen.',
        'Sie wechselt das Thema.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hat ihr an dem Minister imponiert?',
      options: [
        'Er gab seine Unwissenheit zu.',
        'Er antwortete besonders schnell.',
        'Er brachte alle zum Lachen.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'In hitzigen Momenten senkt sie die Stimme.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Schnelle Antworten schätzt sie heute mehr als am Anfang.',
      answer: false,
    ),
  ],
);

const c1Reading111 = ReadingPassage(
  id: 'c1-reading-111',
  levelCode: 'C1',
  afterLessonId: 'c1-54-creative-writing',
  title: 'Der Keller meiner Kindheit',
  titleTranslation: 'قبو طفولتي',
  text:
      'Die dritte Stufe knarrte, die siebte nicht, das wusste ich im Dunkeln. '
      'Unten war die Luft modrig und süß zugleich, ein Duft aus Erde, Äpfeln und nassem Hund, obwohl wir nie einen Hund besaßen.\n\n'
      'Schummriges Licht fiel durch das Gitter auf die rauen Wände. '
      'Hinter den Kartoffeln raschelte es. '
      'Großvater nannte das Rascheln „den Untermieter“.\n\n'
      'Gestern stand ich wieder dort. '
      'Das Haus wird verkauft. '
      'Grelle Lampen, weiße Farbe, kein Gestank, kein Duft. '
      'Ich schloss die Augen und trat auf die dritte Stufe. '
      'Nichts.\n\n'
      'Erst als ich ging, knisterte etwas unter meinem Schuh: ein Stück Schale, braun, trocken. '
      'Ich habe daran gerochen, lange. '
      'Es war alles noch da.',
  questions: [
    ReadingChoice(
      question: 'Was hat sich im Keller verändert?',
      options: [
        'Er wurde renoviert und verlor seinen Charakter.',
        'Er steht unter Wasser.',
        'Er ist voller Tiere.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Welche Bedeutung hat die Schale am Schluss?',
      options: [
        'Sie beweist, dass jemand dort wohnt.',
        'Ihr Geruch bringt die Erinnerung zurück.',
        'Sie ärgert den Käufer des Hauses.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Familie hatte früher einen Hund.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die dritte Stufe macht heute kein Geräusch mehr.',
      answer: true,
    ),
  ],
);

const c1Reading112 = ReadingPassage(
  id: 'c1-reading-112',
  levelCode: 'C1',
  afterLessonId: 'c1-55-mediation-translation',
  title: 'Das Wort, das fehlte',
  titleTranslation: 'الكلمة الناقصة',
  text:
      'Simultandolmetscher Karim Osseiran saß in seiner Kabine, als der Redner sagte: „Wir sollten endlich Feierabend machen.“ '
      'Ein Äquivalent gibt es im Arabischen nicht. '
      'Er hatte anderthalb Sekunden.\n\n'
      '„Die Übertragung muss sinnentsprechend sein, nicht wörtlich“, erklärt er. '
      'Er sagte also: „Lasst uns nach Hause gehen, die Arbeit hat uns für heute verziehen.“ '
      'Im Saal lächelte die Hälfte des Publikums, gut drei Sekunden nach der anderen.\n\n'
      'Zweisprachig aufgewachsen, vertraut er seinem Sprachgefühl mehr als jedem Wörterbuch. '
      'Unübersetzbar sei nichts, manches dauere nur länger.\n\n'
      'Nach der Konferenz fragte ihn der Redner, was er da Schönes gesagt habe. '
      'Osseiran übersetzte es zurück. '
      '„Das nehme ich nächstes Mal“, meinte der Redner. '
      '„Auf Deutsch.“',
  questions: [
    ReadingChoice(
      question: 'Wie löste Osseiran das Problem?',
      options: [
        'Er ließ den Satz weg.',
        'Er umschrieb den Sinn mit einem eigenen Bild.',
        'Er sprach das deutsche Wort aus.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie reagierte der Redner?',
      options: [
        'Er wollte die Übersetzung selbst übernehmen.',
        'Er fühlte sich falsch wiedergegeben.',
        'Er verstand kein Wort.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Für Osseiran ist das genaue Wort wichtiger als der Sinn.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Ein Teil des Publikums lächelte mit etwas Verspätung.',
      answer: true,
    ),
  ],
);
