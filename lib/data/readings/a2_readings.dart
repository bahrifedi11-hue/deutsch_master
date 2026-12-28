import '../../models/reading.dart';
import 'a2_short_readings.dart';

/// نصوص القراءة لمستوى A2 بترتيب الدروس: 20 نص طويل من الأقصر للأطول، وبيناتهم
/// الـ50 القصار متاع كل نهار (`a2_short_readings.dart`).
/// محتوى أصلي، والأسماء والأماكن خيالية.
const a2Readings = <ReadingPassage>[
  a2Reading21,
  a2Reading22,
  ReadingPassage(
    id: 'a2-reading-01',
    levelCode: 'A2',
    afterLessonId: 'a2-02-dative-pronouns',
    title: 'Geschenke für Oma und Opa',
    titleTranslation: 'هدايا للجدّة والجدّ',
    text:
        'Nächsten Sonntag besuchen Lena und ihr Bruder Felix ihre Großeltern. '
        'Oma und Opa feiern ein großes Fest, und die beiden möchten ihnen etwas '
        'schenken. Aber was? Und wem schenken sie was? Lena hat eine Idee: '
        '„Oma mag Schmuck. Wir kaufen ihr einen Ring oder eine Kette.“ Felix '
        'sagt: „Ein Armband ist auch schön. Oder ein Parfüm?“ Am Ende nehmen '
        'sie eine Kette und ein Paar Ohrringe. Für Opa kaufen sie eine '
        'Krawatte aus Seide und eine Sonnenbrille. Opa findet Mode langweilig, '
        'aber eine Sonnenbrille braucht er im Sommer.\n\n'
        'Dann gehen sie in ein Geschäft für Kleidung. Lena will einen Pullover '
        'für sich selbst. Sie möchte ihn anziehen und geht in die '
        'Umkleidekabine. Der erste Pullover ist kariert und aus Wolle. „Der '
        'gefällt mir nicht, er ist zu altmodisch“, sagt sie. Der zweite ist '
        'gestreift und aus Baumwolle. „Das Muster ist schön, und der Stoff ist '
        'weich. Und er ist sportlich, aber auch elegant.“ Felix lacht: „Du hast '
        'einen guten Geschmack.“ Er selbst kauft nichts, denn er findet die '
        'Jacken aus Leder zu teuer.\n\n'
        'Zu Hause wollen sie die Geschenke einpacken. Leider haben sie kein '
        'Geschenkpapier. Felix kann es vom Nachbarn leihen. „Ich muss dir das '
        'Papier morgen zurückgeben“, sagt der Nachbar. Lena macht noch eine '
        'Schleife aus Papier. Dazu kommen ein Blumenstrauß, eine Schokolade und '
        'eine Karte. Für die kleine Cousine haben sie Spielzeug: eine Puppe. '
        'Für die Tante gibt es einen Gutschein.\n\n'
        'Am Sonntag will Oma alles sofort auspacken. Sie ist voller Freude. '
        '„Vielen Dank! Die Kette gefällt mir sehr“, sagt sie. Opa probiert die '
        'Sonnenbrille. Dann schenkt er den Kindern ein Andenken aus seiner '
        'Jugend: ein altes Foto. Lena sagt: „Das ist das schönste Geschenk.“ '
        'Als Dank bekommt sie von Oma einen Kuchen.',
    questions: [
      ReadingChoice(
        question: 'Was kaufen Lena und Felix für Oma?',
        options: [
          'einen Ring und ein Parfüm',
          'eine Kette und Ohrringe',
          'ein Armband',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Der Pullover aus Wolle gefällt Lena nicht.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Felix kauft eine Jacke aus Leder.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Was schenkt Opa den Kindern?',
        options: ['eine Puppe', 'einen Gutschein', 'ein altes Foto'],
        answer: 2,
      ),
    ],
  ),
  a2Reading23,
  a2Reading24,
  a2Reading25,
  ReadingPassage(
    id: 'a2-reading-02',
    levelCode: 'A2',
    afterLessonId: 'a2-04-dative-prepositions',
    title: 'Gute Nachbarschaft',
    titleTranslation: 'جيرة طيّبة',
    text:
        'Karim hat zwei Mitbewohner. Sie wohnen zusammen in einer Wohnung im Stadtteil '
        'Lindenau. Die Gegend ist schön: In der Nähe gibt es eine '
        'Fußgängerzone, einen Spielplatz und ein Schwimmbad. Mit dem Fahrrad '
        'fährt Karim auf dem Radweg zur Arbeit, aber oft geht er auch zu Fuß. '
        'Auf dem Bürgersteig sind am Morgen viele Fußgänger unterwegs. Neben '
        'dem Haus sind ein Kiosk und eine Reinigung. Ein Einkaufszentrum, eine '
        'Tankstelle mit Werkstatt und ein großer Parkplatz sind ein bisschen '
        'weiter weg, beim Stadion.\n\n'
        'Die Nachbarschaft ist gut. Im Treppenhaus begegnet Karim oft Frau '
        'Krüger. Sie ist sehr freundlich und hilfsbereit. Heute hängt ein '
        'Zettel an seiner Tür: „Lieber Nachbar, ich habe eine Bitte. Können Sie '
        'mir einen Gefallen tun? Ich bin morgen bei meiner Tochter. Mein Paket '
        'kommt um zehn. Danke! Ihre Frau Krüger“. Karim nimmt das Paket an. Am '
        'Abend will sie bei ihm vorbeikommen. Sie will ihm danken und bringt ihm '
        'einen Kuchen. „Der Kuchen schmeckt toll!“, sagt Karim.\n\n'
        'Aber es gibt auch ein Problem: der Lärm. Ein Mann im dritten Stock ist '
        'unhöflich. Er hört laut Musik, auch in der Nacht. Karim will höflich '
        'bleiben. Er geht zu ihm und will klingeln. Der Mann öffnet und sagt: '
        '„Was wollen Sie?“ Karim erklärt das Problem. Der Mann will zuerst '
        'widersprechen. Dann hört er Karim doch zu und sagt: „Das muss Ihnen '
        'nicht leidtun. Das ist richtig.“ Karim ist froh, denn er will '
        'nicht streiten.\n\n'
        'Alle Nachbarn kommen außer dem Mann zu einem Fest im Garten. Frau '
        'Krüger sagt: „Hier gehört jeder dazu. Wir vertrauen uns.“ Karim muss '
        'ihr zustimmen. Nur eine Sache fehlt ihm: seine Familie in Tunesien. '
        'Aber er kann jetzt gut zuhören und seinen Nachbarn folgen. Sie sprechen schnell, aber er versteht fast alles, '
        'auch am Telefon. Er ist sehr stolz darauf.',
    questions: [
      ReadingChoice(
        question: 'Wie fährt Karim oft zur Arbeit?',
        options: ['mit dem Auto', 'mit dem Fahrrad', 'mit dem Bus'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Frau Krüger ist sehr unfreundlich.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Was bringt Frau Krüger Karim?',
        options: ['einen Kuchen', 'einen Zettel', 'ein Paket'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Der Mann im dritten Stock hört laut Musik.',
        answer: true,
      ),
    ],
  ),
  a2Reading26,
  a2Reading27,
  a2Reading28,
  ReadingPassage(
    id: 'a2-reading-03',
    levelCode: 'A2',
    afterLessonId: 'a2-06-two-way-location',
    title: 'Sport und Ordnung',
    titleTranslation: 'رياضة ونظام',
    text:
        'Tarek ist Sportler. Er spielt Fußball in einer Mannschaft, und sein '
        'Trainer ist streng. Dreimal in der Woche ist Training. Tarek will fit '
        'bleiben, also geht er zusätzlich ins Fitnessstudio und macht Yoga. '
        'Bewegung ist für ihn sehr wichtig. Ohne Sport kann er nicht leben.\n\n'
        'Am Samstag ist ein Turnier in der Halle. Viele Zuschauer sind da, '
        'auch seine Freundin Sara. Sie ist Sportlerin und spielt Tennis. Das '
        'erste Spiel gegen eine Mannschaft aus der Nachbarstadt ist schwer. '
        'Nach dem Spiel sagt der Trainer: „Das ist keine Niederlage, das ist '
        'ein Punkt!“ Im zweiten Spiel schießt Tarek ein Tor. Jeder Spieler ist '
        'froh. Am Ende ist es ein Sieg! Sara läuft durch die Halle zu ihm. Am '
        'Sonntag will sie bei einem Rennen mitlaufen. Tarek will trainieren '
        'und mitmachen.\n\n'
        'Am Sonntagabend sucht Tarek seine Schuhe. Sein Zimmer ist nicht '
        'ordentlich. Wo ist alles? Der Schreibtisch steht am Fenster. Auf dem '
        'Schreibtisch liegen Bücher und Papiere. Über dem Schreibtisch hängt '
        'ein Bild an der Wand. Neben dem Bett steht ein Nachttisch, und hinter '
        'der Tür steht eine Kommode. Unter dem Bett liegt ein Ball. Die Jacke '
        'hängt an einem Haken. Der Schlüssel steckt in der Tür. Das Handy liegt '
        'auf dem Boden neben der Steckdose. Auf einem Hocker sitzt seine Katze. '
        'Der Vorhang ist offen. Oben auf dem Schrank liegt ein Koffer, unten im '
        'Schrank liegen Socken.\n\n'
        'Und die Schuhe? Endlich findet er sie in einer Schublade! Wie kommen '
        'sie dahin? Tarek ist müde. Seine Schwester lacht. Das Haus hat ein Dach mit einem '
        'kleinen Fenster, und von dort sieht man die Halle. Tarek denkt: '
        '„Morgen ist wieder Training. Aber zuerst brauche ich Ordnung in '
        'meinem Zimmer.“ Er räumt bis Mitternacht auf. Dann legt er die Schuhe neben die Tür. Jetzt kann er sie morgen sofort finden.',
    questions: [
      ReadingChoice(
        question: 'Welchen Sport macht Sara?',
        options: ['Fußball', 'Tennis', 'Yoga'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Das erste Spiel ist ein Sieg.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wo findet Tarek seine Schuhe?',
        options: ['unter dem Bett', 'in einer Schublade', 'auf dem Schrank'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Die Katze sitzt auf einem Hocker.',
        answer: true,
      ),
    ],
  ),
  a2Reading29,
  ReadingPassage(
    id: 'a2-reading-04',
    levelCode: 'A2',
    afterLessonId: 'a2-07-two-way-direction',
    title: 'Der Umzug',
    titleTranslation: 'الانتقال',
    text:
        'Familie Aydin hat eine neue Wohnung. Am Samstag ist der Umzug. Der '
        'Vater hat einen Transporter gemietet. Freunde und Nachbarn kommen als '
        'Helfer. Zuerst müssen sie jede Kiste und jeden Karton zum Auto tragen. '
        'Die Möbel sind schwer. Den Schrank müssen sie abbauen, sonst passt er '
        'nicht durch die Tür. „Vorsichtig!“, ruft die Mutter. „Das ist ein '
        'altes Möbelstück von meiner Großmutter.“ Zwei Männer schieben das Sofa '
        'in den Transporter.\n\n'
        'In der neuen Wohnung ist noch nichts fertig. Zuerst wollen sie die '
        'Wände streichen. Der Vater holt die Leiter, einen Pinsel und die '
        'Farbe. Die Wände sollen hell sein, weiß oder gelb. Dann müssen sie die '
        'Möbel aufbauen und die Wohnung einrichten. Die Einrichtung soll '
        'gemütlich und modern sein. Der Sohn holt die Bohrmaschine. Er braucht '
        'auch einen Hammer, einen Nagel und eine Schraube. Er will ein Regal an '
        'die Wand hängen. Die Mutter stellt den Tisch an das Fenster und den '
        'Teppich unter den Tisch. Die Tochter legt die Kissen auf das Sofa und '
        'setzt sich daneben. „Endlich eine Pause!“, sagt sie.\n\n'
        'Am Abend wird es dunkel. Aber das Licht im Flur funktioniert nicht. '
        'Wo ist eine Glühbirne? Alle suchen. In welchem Karton ist sie? Der '
        'Vater findet sie endlich in einer Kiste mit Töpfen. Er steigt auf die '
        'Leiter und dreht die Glühbirne hinein. Jetzt ist es hell!\n\n'
        'Um neun Uhr sitzen alle zusammen auf dem Boden und essen Pizza. Die '
        'Helfer sind müde, aber froh. Der Vater sagt: „Ohne euch geht das '
        'nicht.“ Er dankt allen. Die Mutter schaut sich um: Die '
        'Bilder stehen noch auf dem Boden, und viele Kartons sind noch voll. '
        'Aber das macht nichts. Morgen ist auch noch ein Tag. Und die erste '
        'Nacht in der neuen Wohnung ist ruhig. Die Tochter sagt leise: „Gute Nacht, neue Wohnung! Bis morgen!“',
    questions: [
      ReadingTrueFalse(
        statement: 'Familie Aydin hat einen Transporter gemietet.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Warum müssen sie den Schrank abbauen?',
        options: [
          'Er ist kaputt.',
          'Er passt nicht durch die Tür.',
          'Er ist zu alt.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Wo findet der Vater die Glühbirne?',
        options: [
          'in einer Kiste mit Töpfen',
          'im Transporter',
          'unter dem Sofa',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Am Abend sind alle Kartons leer.',
        answer: false,
      ),
    ],
  ),
  a2Reading30,
  a2Reading31,
  a2Reading32,
  a2Reading33,
  ReadingPassage(
    id: 'a2-reading-05',
    levelCode: 'A2',
    afterLessonId: 'a2-09-perfect-separable',
    title: 'Kurs am Abend, Arbeit am Tag',
    titleTranslation: 'درس في المساء وعمل في النهار',
    text:
        'Mona arbeitet in der Abteilung für Kunden bei einer großen Firma. '
        'Jeden Morgen hat sie viel zu tun. Heute hat sie zuerst eine Akte '
        'bearbeitet. Dann hatte sie eine Besprechung mit ihrem Chef. Sie '
        'wollten einen neuen Plan besprechen, aber das Telefon kann jede '
        'Besprechung unterbrechen, und heute klingelt es oft. Mona hat das Protokoll geschrieben. Danach musste sie es '
        'ausdrucken. Aber der Drucker war kaputt! Also ist sie zum Kopierer '
        'gegangen und hat eine Kopie gemacht. Die Unterlagen hat sie in einen '
        'Ordner gelegt.\n\n'
        'Am Nachmittag hat sie an ihrem Bildschirm E-Mails gelesen. Ihre '
        'Tastatur ist alt, deshalb schreibt sie langsam. Sie musste einen Text '
        'überprüfen und verbessern. Dann wollte sie den Brief abschicken. '
        'Sie hat ihn um vier abgeschickt. Mittags hat sie in der Kantine '
        'gegessen. Heute macht sie keine Überstunde, denn um fünf will sie die '
        'Arbeit beenden. Endlich Feierabend!\n\n'
        'Am Abend geht Mona zur Volkshochschule. Sie macht dort eine '
        'Weiterbildung in Englisch. Anfänger lernen in einem anderen Kurs. Mona ist '
        'schon fortgeschritten. Der Kurs dauert ein Semester, also ein '
        'Halbjahr. Jede Woche lernen sie eine neue Lektion mit einem neuen '
        'Thema. Der Unterricht ist interessant. Der Kursleiter, Herr Becker, '
        'kann sehr gut unterrichten. Er sagt: „Sie müssen regelmäßig lernen, '
        'sonst können Sie die Prüfung nicht bestehen.“\n\n'
        'In der Gruppe sind zwölf Leute. Jeder Teilnehmer und jede '
        'Teilnehmerin will am Ende ein Zertifikat erhalten. Ein Mann arbeitet viel, '
        'aber er will sich nicht abmelden. Er sagt: „Ich will nicht '
        'durchfallen!“ Mona sagt: „Keine Angst! Du hast doch immer eine gute '
        'Note.“ Der Kurs kostet monatlich vierzig Euro. Die Firma bezahlt ihn, '
        'denn sie bezahlt jährlich eine Weiterbildung für jeden. Im nächsten '
        'Halbjahr möchte Mona wieder teilnehmen. Sie will sich gleich morgen '
        'anmelden. Ihr Chef ist zufrieden, denn ihr Englisch hilft der Firma. Er sagt: „Lernen ist nie zu Ende.“',
    questions: [
      ReadingChoice(
        question: 'Warum hat Mona eine Kopie gemacht?',
        options: [
          'Der Drucker war kaputt.',
          'Der Chef wollte eine Kopie.',
          'Der Computer war langsam.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Mona macht heute eine Überstunde.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Was lernt Mona an der Volkshochschule?',
        options: ['Deutsch', 'Englisch', 'Französisch'],
        answer: 1,
      ),
      ReadingTrueFalse(statement: 'Die Firma bezahlt den Kurs.', answer: true),
    ],
  ),
  a2Reading34,
  a2Reading35,
  ReadingPassage(
    id: 'a2-reading-06',
    levelCode: 'A2',
    afterLessonId: 'a2-11-past-modal-verbs',
    title: 'Früher und heute',
    titleTranslation: 'في الماضي واليوم',
    text:
        'Herr Klein ist Journalist. Er schreibt Artikel für eine Zeitschrift '
        'und macht auch Sendungen für einen Sender im Radio. Heute hat er einen '
        'Bericht über das Thema Erziehung geschrieben: „Wie erziehen Eltern '
        'ihre Kinder heute? Und wie war es früher?“ Er hat mit vielen Leuten '
        'telefoniert und mit ihnen diskutiert. Viele Leute haben den Artikel '
        'online kommentiert.\n\n'
        'Herr Klein denkt an seine Kindheit. Im Kindergarten war er sehr '
        'brav. Aber in der Schulzeit war er oft frech. Seine Eltern waren '
        'streng. Er durfte nicht lange fernsehen. Das Fernsehen war für ihn '
        'ein Verbot. Er musste jeden Tag Hausaufgaben machen und konnte nur am '
        'Wochenende mit Freunden spielen. Er wollte immer mehr Taschengeld, '
        'aber er hat nur fünf Euro im Monat bekommen. Für freche Kinder gab es eine '
        'Strafe. Die Mutter musste oft schimpfen. Sie hat ihm viel verboten. '
        'Der Vater hat manchmal etwas erlaubt, aber er sollte es der Mutter '
        'nicht sagen.\n\n'
        'In seiner Klasse waren dreißig Schüler. Jeder Schüler und jede '
        'Schülerin musste gut aufpassen. Sein bester Klassenkamerad war Jonas. '
        'Er hat heute noch Kontakt mit ihm.\n\n'
        'Heute sind die Medien anders. Es gibt viel Werbung und viele Programme. '
        'Kinder sehen jede Serie und jedes Video auf dem Handy. Die Eltern '
        'können das nicht immer verbieten. Herr Klein will die Eltern '
        'informieren. Er nennt in seinem Bericht drei Ideen: „Sprechen Sie mit '
        'Ihren Kindern. Bringen Sie ihnen Regeln bei. Und denken Sie daran: '
        'Auch Eltern sehen zu viel auf das Handy!“ Eine Journalistin aus seiner '
        'Firma findet den Artikel sehr aktuell. Sie sagt: „Das Thema brennt '
        'vielen Eltern auf der Seele.“ Aber leider funktioniert sein Computer '
        'heute nicht gut. Er muss den Artikel noch einmal schicken. Dann ruft er seine Mutter an. Sie sagt: „Ich war streng, das stimmt. Aber du bist doch ein guter Mensch geworden!“ Herr Klein lacht. Er denkt: Vielleicht waren seine Eltern gar nicht so schlecht.',
    questions: [
      ReadingChoice(
        question: 'Worüber schreibt Herr Klein einen Bericht?',
        options: ['über Sport', 'über Erziehung', 'über Werbung'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Als Kind durfte Herr Klein lange fernsehen.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Die Eltern von Herrn Klein waren streng.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Wie viel Taschengeld hat er im Monat bekommen?',
        options: ['fünf Euro', 'zehn Euro', 'zwanzig Euro'],
        answer: 0,
      ),
    ],
  ),
  a2Reading36,
  a2Reading37,
  a2Reading38,
  a2Reading39,
  ReadingPassage(
    id: 'a2-reading-07',
    levelCode: 'A2',
    afterLessonId: 'a2-13-comparative',
    title: 'Ein Neuanfang in Deutschland',
    titleTranslation: 'بداية جديدة في ألمانيا',
    text:
        'Rami ist in Aleppo geboren. Dort wollte er auch aufwachsen und alt werden. Vor zehn Jahren musste er seine '
        'Heimat verlassen. Er sagt: „Es gab dort keine Chance für junge Leute.“ '
        'Er wollte nach Deutschland auswandern und dort einen Neuanfang machen. '
        'Viele Menschen aus seiner Generation haben das gemacht. Migration ist '
        'nie leicht. Für Deutschland bedeutet das: Viele Menschen wollen einwandern, '
        'und das Land muss sich ändern.\n\n'
        'Am Anfang war alles fremd. Die Kultur, das Essen, die Gewohnheiten: '
        'Alles war neu. Rami war oft einsam und hatte Heimweh. Deutsch war für '
        'ihn schwierig, eine echte Fremdsprache. Seine Muttersprache ist Arabisch. '
        'Die größte Schwierigkeit war die Grammatik. Aber er hat einen '
        'Integrationskurs besucht. Dort hat er viel über Integration gelernt, '
        'zum Beispiel über die Unterschiede zwischen seiner Herkunft und dem '
        'Leben in Deutschland. Nach einem Jahr wurde sein Deutsch viel besser.\n\n'
        'Zuerst hat Rami in einer Großstadt gewohnt, in der Hauptstadt Berlin. '
        'Dort ist das Leben lebendig, aber auch laut. Es gibt viel Verkehr und '
        'jeden Morgen einen Stau. Die Luft ist nicht gut. Aber es gibt mehr '
        'Möglichkeiten: mehr Kinos, mehr Restaurants, mehr Arbeit. Das ist ein '
        'großer Vorteil.\n\n'
        'Heute wohnt Rami in einer Kleinstadt. Sie hat nur 20.000 Einwohner. Die '
        'Umgebung ist ländlich und ruhig, die Landschaft ist schön. Das Leben '
        'ist hier günstig, und die Wohnungen kosten weniger. Die Straßen sind '
        'sicher, nicht so gefährlich wie in der Großstadt. Ein Nachteil: Es '
        'gibt weniger Arbeit und nur einen Bus pro Stunde.\n\n'
        'Rami will die beiden Städte vergleichen. Sein Vergleich ist klar: '
        '„In der Großstadt ist es interessanter, aber in der Kleinstadt bin '
        'ich glücklicher. Die Leute hier kennen mich, und ich kenne sie.“ Er '
        'ruft oft seine Mutter an. Sie fragt: „Bist du jetzt zufrieden in '
        'Deutschland?“ Rami lacht: „Ja, Mama. Ich habe hier gute Freunde, eine feste Arbeit und eine schöne Wohnung. Und ich spreche jeden Tag Deutsch. Hier ist jetzt auch meine '
        'Heimat.“',
    questions: [
      ReadingChoice(
        question: 'Wo ist Rami aufgewachsen?',
        options: ['in Berlin', 'in Aleppo', 'in einer Kleinstadt'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Am Anfang war Rami oft einsam.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Was ist ein Vorteil der Großstadt?',
        options: [
          'Es gibt mehr Möglichkeiten.',
          'Die Luft ist besser.',
          'Das Leben ist günstiger.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'In der Kleinstadt gibt es mehr Arbeit.',
        answer: false,
      ),
    ],
  ),
  a2Reading40,
  ReadingPassage(
    id: 'a2-reading-08',
    levelCode: 'A2',
    afterLessonId: 'a2-14-superlative',
    title: 'Das große Quiz',
    titleTranslation: 'المسابقة الكبيرة',
    text:
        'Jeden Freitag gibt es im Fernsehen ein Quiz über die Welt. Heute '
        'spielen zwei Personen: Nora aus Hamburg und Ahmed aus München. Wer '
        'weiß am meisten? Der Lehrer stellt die Fragen.\n\n'
        'Erste Frage: „Wie viele Kontinente gibt es auf der Erde?“ Nora weiß '
        'es: „Sieben: Afrika, Asien, Europa, Nordamerika, Südamerika, '
        'Australien und die Antarktis.“ Richtig! Zweite Frage: „Welcher Ozean '
        'ist der größte?“ Ahmed antwortet: „Der Pazifik. Er ist auch am '
        'tiefsten. An der tiefsten Stelle ist er fast 11.000 Meter tief.“ Auch '
        'richtig!\n\n'
        'Dritte Frage: „Was ist die größte Wüste in Afrika?“ – „Die Sahara“, '
        'sagt Nora. „Sie liegt im Norden von Afrika. Ihre Fläche ist sehr '
        'groß, über neun Millionen Quadratkilometer.“ Vierte Frage: „Wo ist '
        'der höchste Berg der Welt?“ Ahmed sagt: „Im Gebirge Himalaya, in '
        'Asien. Der Gipfel liegt fast 9.000 Meter hoch.“ Der Lehrer nickt.\n\n'
        'Fünfte Frage: „Welches Land hat die größte Bevölkerung?“ Beide sind '
        'nicht sicher. Ahmed sagt: „Indien.“ Das ist richtig! Sechste Frage: '
        '„Wie lang ist die Küste von Tunesien? Ungefähr 1.150 Kilometer oder '
        'ungefähr 115 Kilometer?“ Nora sagt: „1.150. Tunesien hat Strände im '
        'Osten und im Norden.“ Richtig! Im Süden von Tunesien liegt ein Teil '
        'der Sahara, und im Westen ist Algerien.\n\n'
        'Letzte Frage: „Was ist der Rekord für das tiefste Tal in Europa?“ '
        'Niemand weiß es. Der Lehrer lacht: „Das ist auch die schwerste '
        'Frage heute.“ Am Ende hat Ahmed die meisten Punkte. Er ist jetzt '
        'berühmt, denn viele Menschen haben ihn im Fernsehen gesehen. Er '
        'gewinnt eine Reise. Er sagt: „Ich will die schönsten Orte der Welt '
        'sehen. Aber am liebsten sehe ich das Meer.“ Nora ist nicht traurig. '
        'Sie sagt: „Nächstes Jahr spiele ich wieder. Dann bin ich die Beste!“ Ahmed antwortet: „Dann sehen wir uns hier wieder. Und vielleicht lernen wir bis dahin, wie tief das tiefste Tal in Europa ist.“ Alle lachen, und die Sendung ist zu Ende. Nächsten Freitag kommen zwei neue Leute ins Fernsehen.',
    questions: [
      ReadingChoice(
        question: 'Welcher Ozean ist der größte?',
        options: ['der Atlantik', 'der Pazifik', 'der Indische Ozean'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Die Sahara liegt im Süden von Afrika.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wer hat am Ende die meisten Punkte?',
        options: ['Nora', 'der Lehrer', 'Ahmed'],
        answer: 2,
      ),
      ReadingTrueFalse(statement: 'Ahmed gewinnt eine Reise.', answer: true),
    ],
  ),
  a2Reading41,
  a2Reading42,
  a2Reading43,
  ReadingPassage(
    id: 'a2-reading-09',
    levelCode: 'A2',
    afterLessonId: 'a2-16-adjective-indefinite',
    title: 'Wer ist das?',
    titleTranslation: 'من هذا؟',
    text:
        'In der Pause spielen die Kollegen von Lisa ein Spiel. Eine Person '
        'muss jemanden beschreiben, und die anderen müssen die Person '
        'erkennen. Zuerst beschreibt Lisa das Aussehen: „Die Person ist jung '
        'und mittelgroß. Er ist schlank und hat eine sportliche Figur. Er hat '
        'eine Glatze, also keine Frisur, aber einen langen Bart. Seine Stirn '
        'ist hoch, seine Augenbraue ist dick. Auf dem Arm hat er eine '
        'Tätowierung.“ Alle lachen: „Das ist Ben aus dem Büro!“ Richtig!\n\n'
        'Dann ist Ben dran: „Diese Person ist eine Frau. Sie ist sehr hübsch '
        'und attraktiv. Ihr Haar ist lang und lockig, nicht glatt. Oft trägt '
        'sie einen Zopf. Sie hat rote Wangen, schmale Lippen und ein kleines '
        'Kinn. Sie sieht ihrer Mutter sehr ähnlich.“ Niemand weiß es. Ben sagt: '
        '„Das ist meine Frau!“ Die anderen protestieren: „Wie sollen wir sie '
        'erkennen? Sie ist nicht im Büro!“\n\n'
        'Jetzt spielen sie anders: Sie beschreiben den Charakter. Lisa sagt: '
        '„Diese Person ist sehr fleißig und zuverlässig. Sie ist immer ehrlich '
        'und geduldig, nie ungeduldig. Sie ist großzügig und nicht geizig. Sie '
        'ist klug und kreativ. Manchmal ist sie ernst, aber oft auch lustig.“ '
        'Ein Kollege ruft: „Das ist die Chefin!“ Richtig. Die Chefin ist auch '
        'da. Sie lacht: „Danke! Aber ich habe auch eine Schwäche: Ich bin '
        'neugierig.“\n\n'
        'Dann beschreibt Ben einen Kollegen: „Er ist ein bisschen faul und '
        'manchmal dumm. Nein, das ist nicht nett!“ Alle lachen. Ben sagt: „Gut, '
        'ich sage es anders: Er ist offen und sehr sympathisch. Er ist nicht '
        'schüchtern, er ist selbstbewusst. Seine Stärke ist: Er hört immer zu.“ '
        'Das ist Max. Er sagt: „Jede Persönlichkeit hat gute und schlechte '
        'Eigenschaften. Meine beste Eigenschaft: Ich bringe jeden Freitag '
        'Kuchen mit.“\n\n'
        'Am Ende sagt die Chefin: „Das Spiel ist toll. Man lernt seine Kollegen '
        'besser kennen. Gut aussehen ist schön, aber das Aussehen ist nicht so wichtig wie der '
        'Charakter.“ Alle stimmen ihr zu. Dann ist die Pause vorbei, und alle '
        'gehen zurück an die Arbeit.',
    questions: [
      ReadingChoice(
        question: 'Wie sieht Ben aus?',
        options: [
          'Er hat lockiges Haar.',
          'Er hat eine Glatze und einen Bart.',
          'Er hat einen Zopf.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Die Kollegen erkennen Bens Frau sofort.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Was ist die Schwäche der Chefin?',
        options: ['Sie ist faul.', 'Sie ist geizig.', 'Sie ist neugierig.'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Max bringt jeden Freitag Kuchen mit.',
        answer: true,
      ),
    ],
  ),
  a2Reading44,
  a2Reading45,
  a2Reading46,
  ReadingPassage(
    id: 'a2-reading-10',
    levelCode: 'A2',
    afterLessonId: 'a2-18-weil',
    title: 'Ein Fahrrad für Jonas',
    titleTranslation: 'درّاجة ليوناس',
    text:
        'Jonas braucht ein neues Fahrrad, weil sein altes kaputt ist. Ein neues '
        'Fahrrad ist teuer, deshalb sucht er ein gebrauchtes. Er liest eine '
        'Kleinanzeige: „Fahrrad zu verkaufen, Marke Blitz, gebraucht, aber '
        'neuwertig. Zustand: sehr gut. Preis: 150 Euro.“ Das ist preiswert. '
        'Aber das Modell ist ein bisschen alt.\n\n'
        'Er sucht auch in einem Onlineshop. Dort gibt es ein neues Fahrrad mit '
        'zwanzig Prozent Rabatt. Der Versand ist kostenlos, und die Lieferung '
        'dauert nur drei Tage. Die Qualität ist gut, und es gibt zwei Jahre '
        'Garantie. Jonas legt das Fahrrad in den Warenkorb. Dann denkt er: '
        '„Und wenn es mir nicht gefällt? Kann ich es zurückschicken?“ Ja, das '
        'kann er. Er macht die Bestellung nicht sofort, weil er noch auf den '
        'Flohmarkt gehen will.\n\n'
        'Am Samstag geht Jonas mit seiner Freundin Mia auf den Flohmarkt. Ein '
        'Händler verkauft dort alte Fahrräder. Jonas sieht ein rotes Fahrrad '
        'und ist sofort verliebt. Er ist so aufgeregt! Der Händler will 120 '
        'Euro, aber Jonas bekommt es für 90. Das ist ein Schnäppchen! Er ist '
        'sehr zufrieden und stolz. Er bekommt auch eine Quittung. Ein anderer '
        'Käufer ist enttäuscht, weil er das Fahrrad auch wollte.\n\n'
        'Mia aber ist sauer. Sie hat schlechte Laune. Was ist der Grund? Sie '
        'ist eifersüchtig, weil Jonas nur das Fahrrad ansieht und nicht sie. '
        'Jonas ist überrascht. Dann muss er lächeln: „Du bist eifersüchtig auf '
        'ein Fahrrad?“ Mia lacht auch. Ihre Wut ist weg. Die Stimmung ist '
        'wieder gut.\n\n'
        'Auf dem Weg nach Hause hat Jonas ein komisches Gefühl. Er ist nervös. '
        'Plötzlich macht das Fahrrad ein lautes Geräusch und fährt nicht mehr! Jonas '
        'will schreien. Er ist gestresst, und die Enttäuschung ist groß. Mia '
        'sagt: „Kein Stress! Mein Vater kann das reparieren.“ Am Abend ist das '
        'Fahrrad wieder in Ordnung, und Jonas ist froh. Keine Trauer mehr! Am Sonntag fahren Jonas und Mia zusammen an den See. Jonas fährt auf dem roten Fahrrad, Mia auf ihrem alten. Sie lachen viel. Jonas sagt: „Siehst du? Das Fahrrad ist ein Schnäppchen, aber du bist mir wichtiger.“ Mia lächelt.',
    questions: [
      ReadingChoice(
        question: 'Warum braucht Jonas ein neues Fahrrad?',
        options: [
          'Sein altes ist kaputt.',
          'Er hat Geburtstag.',
          'Mia will ein Fahrrad.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Jonas kauft das Fahrrad im Onlineshop.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wie viel bezahlt Jonas auf dem Flohmarkt?',
        options: ['150 Euro', '120 Euro', '90 Euro'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Mia ist eifersüchtig auf das Fahrrad.',
        answer: true,
      ),
    ],
  ),
  a2Reading47,
  a2Reading48,
  a2Reading49,
  ReadingPassage(
    id: 'a2-reading-11',
    levelCode: 'A2',
    afterLessonId: 'a2-20-wenn',
    title: 'Sparen für die Umwelt und für das Konto',
    titleTranslation: 'التوفير للبيئة وللحساب',
    text:
        'Lea und Omar wohnen seit einem Jahr zusammen. Sie haben oft eine '
        'andere Meinung. Lea meint, dass jeder Mensch die Umwelt schützen '
        'muss. Für sie ist Umweltschutz sehr wichtig. Sie ist überzeugt, dass '
        'der Klimawandel ein großes Problem ist. Omar behauptet: „Wir zwei '
        'können die Welt nicht retten.“ Lea sagt: „Doch! Wenn jeder etwas '
        'macht, dann hilft das.“\n\n'
        'Deshalb haben sie zu Hause Regeln. Sie wollen Energie und Strom '
        'sparen. Wenn niemand im Zimmer ist, ist das Licht aus. Sie trennen den '
        'Abfall: Plastik und Verpackung kommen in eine Tonne, Papier in eine '
        'andere, und der Biomüll in eine dritte. Mülltrennung ist in '
        'Deutschland normal. Eine Pfandflasche darf man nicht wegwerfen. Man '
        'bringt sie zurück in den Supermarkt und bekommt Geld. Dort kann man '
        'Flaschen recyceln. Lea findet: Alles soll umweltfreundlich sein. Omar findet '
        'das manchmal zu viel, aber er will die Natur auch nicht verschmutzen.'
        '\n\n'
        'Aber sie müssen nicht nur für die Umwelt sparen, sondern auch für '
        'ihr Konto. Am Ende vom Monat ist das Geld oft knapp. Omar bekommt sein '
        'Gehalt am Ersten, Lea bekommt ihren Lohn am Fünfzehnten. Die Kosten '
        'für die Wohnung sind hoch. Jeden Monat müssen sie die Miete '
        'überweisen. Lea macht die Überweisung online. Sie braucht nur die IBAN '
        'und den Betrag.\n\n'
        'Omar mag lieber Bargeld. Er geht oft zum Geldautomaten und will Geld '
        'abheben. Er steckt die Bankkarte hinein und gibt seine PIN ein. Dann '
        'bekommt er einen Schein von fünfzig Euro. Münzen sammelt er in einer '
        'Dose. Wenn die Dose voll ist, geht er zur Bank und will das Geld '
        'einzahlen.\n\n'
        'Lea sagt: „Wir dürfen nicht so viel Geld ausgeben. Falls wir ein Auto '
        'kaufen wollen, brauchen wir einen Kredit. Aber ich will keine '
        'Schulden. Für einen Kredit muss man Zinsen bezahlen.“ Omar ist '
        'einverstanden. Er sagt: „Dann fahren wir lieber mit dem Fahrrad. Das '
        'ist auch gut für die Umwelt.“ Lea lacht: „Siehst du? Wir haben doch '
        'die gleiche Meinung!“ Am Abend machen sie zusammen einen Plan: weniger Strom, weniger Plastik und mehr Geld auf dem Konto. Omar sagt: „Und wenn wir sparen, können wir im Sommer ans Meer fahren.“',
    questions: [
      ReadingTrueFalse(
        statement: 'Lea meint, dass Umweltschutz nicht wichtig ist.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Was macht man mit einer Pfandflasche?',
        options: [
          'Man wirft sie weg.',
          'Man bringt sie zurück in den Supermarkt.',
          'Man legt sie in den Biomüll.',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Wie bezahlt Lea die Miete?',
        options: ['bar', 'mit einer Überweisung', 'mit Münzen'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Lea möchte keine Schulden haben.',
        answer: true,
      ),
    ],
  ),
  a2Reading50,
  a2Reading51,
  ReadingPassage(
    id: 'a2-reading-12',
    levelCode: 'A2',
    afterLessonId: 'a2-21-indirect-questions',
    title: 'Eine lange Warteschleife',
    titleTranslation: 'انتظار طويل على الهاتف',
    text:
        'Herr Said hat ein neues Handy gekauft. Aber es gibt ein Problem: Das '
        'Internet funktioniert nicht. Er liest die Anleitung, aber vieles ist '
        'unklar. In der Broschüre steht ein Hinweis: „Bei Fragen rufen Sie '
        'unsere Hotline an.“ Also ruft er beim Kundenservice an. Zuerst muss er '
        'die Vorwahl wählen, dann die Nummer.\n\n'
        'Eine Durchsage sagt: „Herzlich willkommen beim Kundenservice. Leider '
        'sind alle Leitungen besetzt. Bitte warten Sie.“ Herr Said ist '
        'jetzt in der Warteschleife. Er hört Musik, fünf Minuten, zehn Minuten, '
        'zwanzig Minuten. Dann endlich spricht eine Frau: „Guten Tag, wie kann '
        'ich Ihnen helfen?“\n\n'
        'Herr Said erklärt: „Ich möchte wissen, ob Sie mir helfen können. Mein '
        'Internet funktioniert nicht. Können Sie mir sagen, was ich machen '
        'soll?“ Die Frau sagt: „Für Technik bin ich leider nicht zuständig. Ich '
        'muss Sie weiterleiten.“ Wieder Musik. Herr Said ist sauer.\n\n'
        'Ein Mann meldet sich: „Ich bin Ihr Ansprechpartner für Technik. Ich '
        'kann Sie beraten. Haben Sie die Information auf Seite zwölf gelesen?“ '
        'Herr Said muss nachfragen: „Was meinen Sie?“ Der Mann spricht sehr schnell. '
        'Herr Said sagt: „Entschuldigung, können Sie bitte deutlich sprechen? '
        'Ich verstehe nicht alles.“ Der Mann wiederholt alles langsam. Dann '
        'sagt er: „Ah, ich glaube, das ist ein Missverständnis. Ihr Handy ist '
        'nicht kaputt. Sie haben das Internet noch nicht eingeschaltet.“\n\n'
        'Herr Said ist froh, aber auch ein bisschen sauer. Er sagt: „Ich möchte '
        'eine Beschwerde machen. Ich habe dreißig Minuten gewartet!“ Der Mann '
        'sagt: „Das tut mir leid. Ich möchte Ihnen mitteilen, dass Sie eine '
        'E-Mail mit einem Gutschein bekommen.“ Danach will Herr Said noch eine '
        'Auskunft: „Können Sie mir sagen, wann der Laden am Samstag geöffnet '
        'ist?“ Der Mann weiß es nicht. Er sagt: „Das können Sie auf unserer '
        'Webseite erfahren.“\n\n'
        'Am Abend erzählt Herr Said alles seiner Frau. Sie lacht: „Beim '
        'nächsten Mal frag mich zuerst. Meine Beratung ist kostenlos, und du '
        'musst nicht warten!“ Herr Said lacht auch. Er weiß jetzt: Manchmal ist '
        'die Lösung ganz einfach. Er schreibt in sein Heft: „Zuerst die Anleitung lesen, dann die Frau fragen, und erst dann die Hotline anrufen.“ Diesen Hinweis will er nicht vergessen. Das ist gut so.',
    questions: [
      ReadingChoice(
        question: 'Was ist das Problem von Herrn Said?',
        options: [
          'Das Handy ist kaputt.',
          'Das Internet funktioniert nicht.',
          'Er hat keine Anleitung.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Die erste Frau ist für Technik zuständig.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Was bekommt Herr Said nach der Beschwerde?',
        options: ['ein neues Handy', 'einen Gutschein', 'Geld zurück'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Herr Said hat dreißig Minuten gewartet.',
        answer: true,
      ),
    ],
  ),
  a2Reading52,
  a2Reading53,
  ReadingPassage(
    id: 'a2-reading-13',
    levelCode: 'A2',
    afterLessonId: 'a2-23-reflexive-prepositions',
    title: 'Ein voller Samstag',
    titleTranslation: 'سبت مزدحم',
    text:
        'Am Samstag wacht Paul spät auf. Er muss sich beeilen, denn um zehn hat '
        'er eine Verabredung. Zuerst will er sich duschen. Aber die Dusche ist '
        'kaputt! Also muss er sich waschen, und zwar nur am Waschbecken. Er nimmt Seife und '
        'ein Handtuch. Das Shampoo steht neben der Badewanne. Dann putzt er die '
        'Zähne mit Zahnbürste und Zahnpasta. Dann will er sich rasieren, aber '
        'der Rasierer ist leer. Dann nimmt er den Kamm und will sich kämmen. '
        'Den Föhn braucht er nicht. Zum Schluss nimmt er etwas Creme für die '
        'Haut. Seine Schwester ist auch im Bad. Sie will sich schminken. Schnell '
        'muss Paul sich anziehen, aber er findet keine Socken.\n\n'
        'Um zehn ist Paul im Seniorenheim. Dort arbeitet er freiwillig. Sein '
        'Ehrenamt ist ihm sehr wichtig. Um alte Menschen will er sich kümmern. '
        'Ein Senior, Herr Möller, ist schon 90 Jahre alt. Mit ihm kann '
        'Paul sich unterhalten, stundenlang. An früher kann Herr Möller sich erinnern, und zwar sehr gut. '
        'Er erzählt von seiner Jugend. Paul kann sich freuen, denn die '
        'Geschichten sind toll.\n\n'
        'Am Nachmittag gibt Paul Nachhilfe in Mathe. Das macht er '
        'ehrenamtlich. Ein Junge, Leo, findet Mathe langweilig. Für Fußball kann Leo sich interessieren, aber nicht für Mathe. '
        'Mit seinem Handy will er sich beschäftigen, nicht mit Zahlen. Manchmal muss Paul '
        'sich ärgern. Dann will Leo sich entschuldigen. Er sagt: „Ich habe '
        'kein Interesse an Mathe, aber ich mag dich.“ Paul lacht.\n\n'
        'Am Abend gibt es eine Veranstaltung im Stadtteil. Paul ist Mitglied in '
        'einem Verein für Nachbarn. Die Gemeinschaft sammelt Geld. Jeder kann '
        'etwas spenden. Jede Spende hilft den Kindern im Stadtteil. Dort lernt '
        'Paul Anna kennen. Sie ist sehr nett. Kann man sich verlieben, '
        'nach nur einer Stunde? Paul glaubt: ja. Für Sonntag wollen sie sich verabreden.\n\n'
        'Spät in der Nacht ist Paul zu Hause. Er möchte sich ausziehen und ins '
        'Bett gehen. Er will sich ausruhen. Er denkt an Anna. Worauf freut er '
        'sich am meisten? Auf Sonntag! Er freut sich sehr darauf. Wie kann er '
        'sich fühlen? Müde, aber glücklich. Morgen will er Anna anrufen. Vielleicht gehen sie zusammen ins Kino oder in ein Café. Paul kann es kaum erwarten. Dann schläft er ein und träumt von Anna.',
    questions: [
      ReadingChoice(
        question: 'Warum muss Paul sich am Waschbecken waschen?',
        options: [
          'Die Dusche ist kaputt.',
          'Seine Schwester ist in der Dusche.',
          'Er hat kein Wasser.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Paul bekommt für die Arbeit im Seniorenheim Geld.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wofür interessiert sich Leo nicht?',
        options: ['für sein Handy', 'für Mathe', 'für Sport'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Paul und Anna wollen sich für Sonntag verabreden.',
        answer: true,
      ),
    ],
  ),
  a2Reading54,
  a2Reading55,
  a2Reading56,
  ReadingPassage(
    id: 'a2-reading-14',
    levelCode: 'A2',
    afterLessonId: 'a2-25-hospital',
    title: 'Gesund leben – und ein Unfall',
    titleTranslation: 'العيش بصحّة – وحادث',
    text:
        'Herr Becker ist 55 Jahre alt. Beim Arzt hat er gehört: „Ihr Blutdruck '
        'ist zu hoch, und Sie haben Übergewicht. Sie müssen an Ihre Gesundheit '
        'denken.“ Der Arzt hat ihm einen Ratschlag gegeben: „Gesund sollten Sie '
        'sich ernähren, und Sie müssen abnehmen. Eine Diät allein ist nicht genug.“ Herr '
        'Becker ist erschrocken. Er will nicht noch mehr zunehmen. Er will '
        'keine Krankheit bekommen.\n\n'
        'Jetzt hat er neue Regeln. Seine Ernährung ist anders: Er isst '
        'Vollkornbrot statt Weißbrot, viel Obst und Gemüse. Jedes Vitamin ist wichtig. Er '
        'will Pommes und Kuchen vermeiden, denn vieles ist fettig und hat zu viele Kalorien. Er zählt '
        'jede Kalorie. Pommes und Schokolade sind ungesund. Er trinkt keinen '
        'Alkohol mehr und raucht keine Zigarette mehr. Er braucht auch genug '
        'Schlaf, mindestens sieben Stunden. Für die Fitness geht er jeden Tag '
        'spazieren. Sein Tipp für andere: „Wenig ist besser als gar '
        'nichts.“ Nach drei Monaten ist sein Gewicht zehn Kilo weniger.\n\n'
        'Aber dann passiert ein Unfall. Herr Becker fährt mit dem Fahrrad und '
        'stürzt. Sein Arm tut sehr weh, und das Knie fängt an zu bluten. Ein '
        'Krankenwagen bringt ihn in die Notaufnahme. Dort macht ein Arzt eine '
        'Untersuchung. Er will den Arm röntgen. Auf dem Röntgenbild sieht man: '
        'Der Arm ist gebrochen. Der Arzt muss ihn operieren. Vor der Operation '
        'bekommt Herr Becker eine Spritze. Danach hat er einen Gips am Arm.\n\n'
        'Die Wunde am Knie bekommt eine Salbe, ein Pflaster und einen Verband. '
        'Die Krankenpflegerin fragt: „Haben Sie eine Allergie?“ – „Ja, ich bin '
        'allergisch gegen Penicillin.“ Das ist wichtig für die Behandlung. Die '
        'Ärzte können ihn jetzt richtig behandeln.\n\n'
        'Herr Becker liegt auf der Station drei. Im Zimmer ist noch ein '
        'Patient, ein junger Mann mit einem gebrochenen Bein. Eine Patientin im '
        'Zimmer gegenüber hat eine Operation am Herzen gehabt. Die Besuchszeit '
        'ist von zwei bis sieben. Seine Frau kommt mit Blumen. Sie lacht: „Du '
        'machst so viel Sport für deine Gesundheit, und dann das!“ Nach vier '
        'Tagen kann das Krankenhaus ihn entlassen. Herr Becker sagt: „Das Blut '
        'auf dem Knie war nicht schön. Aber mein Blutdruck ist jetzt perfekt!“ Seine Frau fragt: „Und jetzt? Fährst du wieder Fahrrad?“ Herr Becker lacht: „Natürlich! Aber jetzt fahre ich langsam und vorsichtig. Und ich trage immer einen Helm.“',
    questions: [
      ReadingChoice(
        question: 'Was hat der Arzt Herrn Becker geraten?',
        options: [
          'mehr Fleisch essen',
          'sich besser ernähren und abnehmen',
          'mehr Kaffee trinken',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Herr Becker trinkt jetzt keinen Alkohol mehr.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Was ist bei dem Unfall passiert?',
        options: [
          'Sein Bein ist gebrochen.',
          'Sein Arm ist gebrochen.',
          'Er hat Kopfschmerzen.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Herr Becker bleibt zwei Wochen im Krankenhaus.',
        answer: false,
      ),
    ],
  ),
  a2Reading57,
  a2Reading58,
  a2Reading59,
  ReadingPassage(
    id: 'a2-reading-15',
    levelCode: 'A2',
    afterLessonId: 'a2-27-workplace',
    title: 'Der neue Job',
    titleTranslation: 'الوظيفة الجديدة',
    text:
        'Amira war ein Jahr beim Jobcenter gemeldet. Sie hatte nur einen '
        'Minijob in einem Café. Sie wollte eine richtige Arbeit. Jeden Tag hat '
        'sie eine Stellenanzeige gelesen. Eines Morgens findet sie eine '
        'Anzeige: „Wir suchen eine Mitarbeiterin für unser Büro. '
        'Voraussetzung: gute Kenntnisse in Deutsch und Englisch, '
        'Berufserfahrung, flexibel.“ Amira denkt: „Das würde gut passen!“ Sie '
        'will sich bewerben.\n\n'
        'Sie schreibt ein Anschreiben und einen Lebenslauf. Ihre Qualifikation '
        'ist gut: Sie hat in Tunesien studiert und drei Jahre in einem Büro '
        'gearbeitet. Eine Woche später bekommt sie eine Einladung zum '
        'Vorstellungsgespräch. Sie ist nervös. Was würde sie sagen, wenn sie '
        'keine Antwort weiß? Ihre Freundin sagt: „An deiner Stelle hätte ich '
        'keine Angst. Du bist super.“\n\n'
        'Das Gespräch läuft gut. Der Arbeitgeber, Herr Lorenz, erklärt: „Der '
        'Arbeitsvertrag ist zuerst befristet, für ein Jahr. Die Probezeit '
        'dauert sechs Monate. Danach ist er vielleicht unbefristet. Sie '
        'arbeiten nicht in Schichten, nur am Tag.“ Zwei Tage später ruft er an: '
        '„Wir möchten Sie einstellen!“ Amira ist sehr froh. Jetzt kann sie den '
        'Minijob kündigen. Jetzt hat sie einen Arbeitgeber, und sie ist '
        'Arbeitnehmerin. Ihr Bruder sagt: „Arbeitgeber und Arbeitnehmer brauchen sich!“\n\n'
        'Ihr neuer Arbeitsplatz ist schön. Sie arbeitet in einem Team mit fünf '
        'Mitarbeitern. Jeder Mitarbeiter hat eine Pflicht und eine '
        'Verantwortung. Amira ist für ein neues Projekt verantwortlich. Sie '
        'soll eine Dienstreise nach Wien organisieren und planen. Das ist ihr '
        'erster großer Auftrag. Jeden Montag ist ein Meeting. Dort sprechen sie '
        'über die Zusammenarbeit. Alle sollen gut zusammenarbeiten.\n\n'
        'In der Mittagspause isst sie mit den Kollegen. Sie hat eine Frist: '
        'In zwei Wochen muss sie eine Präsentation machen. Sie ist nervös, aber '
        'sie will es versuchen. Am Tag der Präsentation steht sie vor allen. Sie '
        'muss das Projekt präsentieren. Danach klatschen alle. Herr Lorenz '
        'sagt: „Das war ein großer Erfolg! Sie sind sehr erfolgreich. Für '
        'unseren Betrieb sind Sie wichtig.“ Amira ruft am Abend ihre Mutter an. '
        '„Mama, ich habe es geschafft!“ Ihre Mutter weint vor Freude. Am Wochenende feiert die Familie. Ihr Vater sagt: „Vor einem Jahr warst du traurig, weil du keine Arbeit hattest. Heute hast du einen guten Job und ein tolles Team. Ich bin sehr stolz auf dich.“ Amira lächelt. Sie weiß: Die Probezeit ist noch nicht vorbei. Aber sie hat keine Angst mehr.',
    questions: [
      ReadingChoice(
        question: 'Wo hat Amira vorher gearbeitet?',
        options: ['in einem Café', 'in einem Krankenhaus', 'beim Jobcenter'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Der Arbeitsvertrag ist zuerst befristet.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Amira arbeitet in Schichten, auch in der Nacht.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Was soll Amira organisieren?',
        options: ['ein Fest', 'eine Dienstreise nach Wien', 'einen Kurs'],
        answer: 1,
      ),
    ],
  ),
  a2Reading60,
  ReadingPassage(
    id: 'a2-reading-16',
    levelCode: 'A2',
    afterLessonId: 'a2-28-travel-planning',
    title: 'Wohin im Sommer?',
    titleTranslation: 'إلى أين في الصيف؟',
    text:
        'Familie Weber möchte im Sommer verreisen. Aber wohin? Jeder hat ein '
        'anderes Reiseziel. Der Vater möchte an die Ostsee. Die Mutter möchte '
        'in die Türkei fliegen. Die Tochter, Lisa, will eine Kreuzfahrt machen. '
        'Der Sohn, Max, will auf einen Campingplatz und im Zelt schlafen. Sie '
        'diskutieren lange.\n\n'
        'Am Samstag gehen sie ins Reisebüro. Die Frau im Reisebüro hat viele '
        'Ideen. Sie sagt: „Eine Pauschalreise in die Türkei ist im Moment sehr '
        'günstig. Der Flug, das Hotel und das Essen sind dabei. Sie können '
        'Halbpension oder Vollpension wählen. Mit Vollpension bekommen Sie '
        'drei Mahlzeiten am Tag.“ Die Mutter ist begeistert. Aber der Vater '
        'sagt: „In der Saison ist es dort sehr heiß und voll.“\n\n'
        'Die Frau zeigt noch eine andere Möglichkeit: „An der Ostsee gibt es '
        'schöne Ferienwohnungen. Eine Ferienwohnung ist eine gute Unterkunft '
        'für eine Familie. Sie haben eine Küche und können selbst kochen. Und '
        'in der Nähe ist auch ein Campingplatz.“ Max ist froh. Lisa fragt: „Und '
        'eine Kreuzfahrt?“ Die Frau lacht: „Die ist leider sehr teuer.“\n\n'
        'Zu Hause diskutieren sie weiter. Am Ende machen sie einen Plan: Der '
        'Aufenthalt dauert zwei Wochen. Die erste Woche fliegen sie in die '
        'Türkei. Der Hinflug ist am 1. Juli, der Rückflug am 8. Juli. Die '
        'zweite Woche fahren sie mit dem Auto an die Ostsee, in eine '
        'Ferienwohnung neben einem Campingplatz. Dort darf Max eine Nacht im '
        'Zelt schlafen. Und Lisa? Sie bekommt eine kurze Fahrt mit dem Schiff '
        'auf der Ostsee. Das ist fast eine Kreuzfahrt!\n\n'
        'Am Montag macht der Vater die Buchung im Reisebüro. Er bekommt die '
        'Tickets. Die Mutter kontrolliert die Papiere: Jeder braucht einen '
        'gültigen Ausweis oder einen Reisepass. Lisas Reisepass ist noch neu. '
        'Max kauft einen Reiseführer über die Türkei und liest jeden Abend. Er '
        'weiß bald alles über das Land.\n\n'
        'Am 1. Juli stehen alle am Flughafen. Am Schalter bekommen sie ihre '
        'Bordkarte. Die Mutter sagt: „Jetzt beginnt der Urlaub!“ Und der Vater '
        'freut sich schon auf die Ostsee. Max sagt: „Zwei Wochen, zwei Länder, ein Flugzeug, ein Auto, ein Schiff und ein Zelt. Das ist der beste Urlaub!“ Lisa lacht: „Und was machen wir nächstes Jahr? Vielleicht eine richtige Kreuzfahrt?“ Der Vater schaut auf die Preise und sagt: „Nächstes Jahr bleiben wir vielleicht zu Hause.“ Alle lachen. Dann steigen sie ins Flugzeug.',
    questions: [
      ReadingChoice(
        question: 'Wohin möchte der Vater am liebsten?',
        options: ['in die Türkei', 'an die Ostsee', 'auf ein Schiff'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Eine Kreuzfahrt ist sehr günstig.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wie lange dauert der Aufenthalt?',
        options: ['eine Woche', 'zwei Wochen', 'drei Wochen'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Max darf eine Nacht im Zelt schlafen.',
        answer: true,
      ),
    ],
  ),
  a2Reading61,
  a2Reading62,
  a2Reading63,
  ReadingPassage(
    id: 'a2-reading-17',
    levelCode: 'A2',
    afterLessonId: 'a2-30-flat-hunting',
    title: 'Pech auf der Reise, Glück bei der Wohnung',
    titleTranslation: 'سوء حظّ في السفر، وحظّ في الشقّة',
    text:
        'Yasmin wohnt seit zwei Jahren in einer Wohngemeinschaft. Jetzt sucht '
        'sie eine eigene Wohnung in Hamburg. Am Freitag hat sie eine '
        'Besichtigung. Sie will mit dem Auto von Bremen nach Hamburg fahren. '
        'Aber sie hat Pech. Auf der Autobahn gibt es eine Baustelle und eine '
        'Umleitung. Dann hat sie eine Panne: Ein Reifen ist kaputt! Das ist '
        'sehr ärgerlich. Sie ruft ihren Bruder an. Er kommt und bringt einen '
        'Ersatz für den Reifen. Trotzdem ist sie eine Stunde zu spät.\n\n'
        'Schon letzte Woche hatte sie Pech. Ihr Zug sollte nach München '
        'fahren, aber die Fahrt musste ausfallen, weil die Bahn streiken '
        'wollte. Durch den Streik hat sie den Anschluss verpasst. Sie wollte '
        'sich beschweren. Jetzt bekommt sie eine Entschädigung. Die Bahn will '
        'ihr das Geld erstatten. Ihre Reise in die Schweiz hat sie storniert. '
        'Zum Glück hat sie eine Reiseversicherung. Und am Bahnhof hat sie noch '
        'ihre Handtasche verloren! Sie ist zum Fundbüro gegangen. Dort war die '
        'Tasche. Kein Schaden, alles war noch drin. Nur beim Zoll an der Grenze '
        'gab es keine Probleme.\n\n'
        'Jetzt aber zur Wohnung. Der Makler wartet vor dem Haus. Zum Glück ist '
        'er geduldig. Die Wohnung liegt in der zweiten Etage, nicht im '
        'Erdgeschoss. Es ist ein Altbau, aber er ist renoviert. Die Lage ist '
        'super: sehr zentral, nicht weit vom Bahnhof. Es gibt eine '
        'Einbauküche, eine neue Heizung und eine Garage. Die Kaltmiete ist 600 '
        'Euro, die Warmmiete 750 Euro. Die Kaution ist zwei Kaltmieten hoch. '
        'Eine Provision für den Makler muss sie nicht bezahlen.\n\n'
        'Yasmin fragt: „Darf man hier ein Haustier haben? Ich habe eine '
        'Katze.“ – „Ja, eine Katze ist kein Problem.“ Yasmin vergleicht: Ein '
        'Neubau ist moderner, aber teurer. Das Hochhaus neben dem Bahnhof hat '
        'kleine Zimmer. Dieser Altbau ist perfekt.\n\n'
        'Der Makler sagt: „Es gibt noch zwei andere Interessenten.“ Aber am '
        'Abend ruft er an: „Sie bekommen die Wohnung!“ Yasmin ist sehr froh. '
        'Eine Woche später unterschreibt sie den Mietvertrag. Jetzt ist sie '
        'Mieterin in Hamburg. Der alte Mieter hat seine Kündigung schon '
        'geschrieben, er zieht zu seiner Freundin. Am Abend feiert Yasmin mit '
        'ihren Mitbewohnern. Sie sagt: „Nach so viel Pech habe ich endlich '
        'Glück gehabt!“ Ihre Mitbewohner sind ein bisschen traurig. Aber Yasmin sagt: „Ihr könnt mich jederzeit besuchen, auch am Sonntag. Und meine Katze freut sich auch auf euch.“',
    questions: [
      ReadingChoice(
        question: 'Warum ist Yasmin zu spät zur Besichtigung?',
        options: [
          'Sie hat den Zug verpasst.',
          'Sie hat eine Panne mit dem Auto.',
          'Sie hat die Adresse vergessen.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Yasmin hat ihre Handtasche im Fundbüro gefunden.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Wie hoch ist die Warmmiete?',
        options: ['600 Euro', '750 Euro', '1.200 Euro'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'In der Wohnung sind Haustiere verboten.',
        answer: false,
      ),
    ],
  ),
  a2Reading64,
  a2Reading65,
  a2Reading66,
  ReadingPassage(
    id: 'a2-reading-18',
    levelCode: 'A2',
    afterLessonId: 'a2-32-authorities',
    title: 'Ärger im Haus, Termine beim Amt',
    titleTranslation: 'مشاكل في البيت ومواعيد في الإدارة',
    text:
        'Yasmin wohnt jetzt seit drei Monaten in ihrer neuen Wohnung. Im '
        'Treppenhaus hängt die Hausordnung. Dort steht: „Mittagsruhe von 13 '
        'bis 15 Uhr, Nachtruhe ab 22 Uhr. Bitte seien Sie rücksichtsvoll und '
        'stören Sie Ihre Nachbarn nicht. Die Mülltonne steht im Hof.“ Die '
        'meisten Nachbarn sind nett. Nur ein Mann hört nachts laute Musik. Das '
        'ist eine echte Störung.\n\n'
        'Leider gibt es auch Probleme in der Wohnung. Der Wasserhahn in der '
        'Küche ist undicht. Er tropft die ganze Nacht. Das Waschbecken im Bad '
        'ist verstopft. Die Klingel funktioniert nicht, und das Schloss an der '
        'Tür klemmt. Im Bad gibt es Schimmel an der Wand. Yasmin muss jeden Tag '
        'lüften und richtig heizen. Was kann noch alles kaputtgehen?\n\n'
        'Sie ruft den Hausmeister an. Er sagt: „Eine Reparatur? Ich schicke '
        'Ihnen einen Handwerker.“ Am nächsten Tag kommt ein Klempner für den '
        'Wasserhahn und das Waschbecken. Ein Elektriker kommt für die Klingel. '
        'Nach zwei Tagen ist alles in Ordnung.\n\n'
        'Jetzt muss Yasmin noch zu den Ämtern. Zuerst geht sie zum Bürgeramt. '
        'Dort muss sie ihren neuen Wohnsitz anmelden. Sie zieht eine '
        'Wartenummer und wartet eine Stunde. Dann ist sie dran. Die '
        'Sachbearbeiterin sagt: „Sie müssen persönlich kommen. Das haben Sie '
        'gemacht. Haben Sie Ihren Pass?“ Yasmin gibt ihr das Dokument. Ihr '
        'Pass ist noch gültig, aber ihre Aufenthaltserlaubnis ist bald '
        'abgelaufen. „Sie müssen zur Ausländerbehörde gehen und die '
        'Aufenthaltserlaubnis verlängern.“\n\n'
        'Bei der Ausländerbehörde braucht sie viele Papiere: ein Passfoto, '
        'eine Bescheinigung von ihrem Arbeitgeber, einen Nachweis über ihr '
        'Gehalt und eine Kopie von ihrem Mietvertrag. Ihre Geburtsurkunde muss '
        'sie beglaubigen lassen. Der Sachbearbeiter sagt: „Könnten Sie bitte '
        'alle Unterlagen bis Freitag einreichen? Dann bekommen Sie in zwei '
        'Wochen einen Bescheid. Die Verlängerung kostet 100 Euro.“\n\n'
        'Und dann kommt noch ein Brief vom Finanzamt. Es geht um die Steuer. '
        'Yasmin seufzt. Sie fragt ihren Kollegen: „Könnten wir uns am Abend '
        'treffen? Ich verstehe den Brief nicht.“ Er lacht: „In Deutschland '
        'braucht man für alles ein Formular. Aber keine Angst, ich helfe dir.“ '
        'Am Abend ist alles klar. Yasmin denkt: „Deutsch lernen ist schwer. Aber '
        'Behördendeutsch ist noch schwerer!“ Am Wochenende schreibt sie ihrer Mutter in Marokko eine Nachricht: „Die Wohnung ist schön, die Nachbarn sind nett, und alle Papiere sind fertig. Jetzt kann ich mich endlich auf meine Arbeit konzentrieren.“ Ihre Mutter antwortet: „Ich bin stolz auf dich. Und vergiss nicht zu essen!“',
    questions: [
      ReadingChoice(
        question: 'Wann ist die Nachtruhe?',
        options: ['ab 20 Uhr', 'ab 22 Uhr', 'ab 24 Uhr'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Der Elektriker repariert den Wasserhahn.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Was muss Yasmin bei der Ausländerbehörde machen?',
        options: [
          'ihren Wohnsitz anmelden',
          'die Aufenthaltserlaubnis verlängern',
          'die Steuer bezahlen',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Ein Kollege hilft Yasmin mit dem Brief vom Finanzamt.',
        answer: true,
      ),
    ],
  ),
  a2Reading67,
  a2Reading68,
  a2Reading69,
  ReadingPassage(
    id: 'a2-reading-19',
    levelCode: 'A2',
    afterLessonId: 'a2-34-customs',
    title: 'Ein Jahr voller Feste',
    titleTranslation: 'سنة مليئة بالأعياد',
    text:
        'In der Familie von Leila und Jan gibt es viele Feste. Leila kommt aus '
        'Marokko, Jan aus Köln. Im Januar war die Geburt von ihrem ersten Kind, '
        'einer Tochter. Im Frühling hatten Jans Eltern ihren Hochzeitstag. Es '
        'war ein großes Jubiläum: dreißig Jahre verheiratet! Und im Sommer hat '
        'sich Jans Schwester verlobt. Die Verlobung war im Garten. Sie wollte '
        'sich verloben, bevor sie nach Amerika geht.\n\n'
        'Im September war dann die große Hochzeit von Jans Bruder. Das '
        'Brautpaar hatte eine Gästeliste mit 150 Namen. Alle Verwandten waren '
        'da: der Schwiegervater, die Schwiegermutter, der Schwager und die '
        'Schwägerin. Die Braut hat ein weißes Brautkleid getragen, der Bräutigam einen '
        'dunklen Anzug. Nach der Zeremonie in der Kirche sind alle in einen '
        'großen Saal gegangen. Es gab ein Buffet mit vielen Speisen. Ein Fotograf hat '
        'viele Bilder gemacht. Jan war der Trauzeuge. Er hat eine Rede '
        'gehalten. Dann wollten alle anstoßen. Am Ende musste Jan dem '
        'Brautpaar das Geschenk überreichen.\n\n'
        'Leila kennt die deutschen Bräuche jetzt gut. Im Februar ist Karneval. '
        'In Köln tragen alle ein Kostüm. Im November gehen die Kinder mit einer '
        'Laterne durch die Straßen. An Silvester gibt es ein großes Feuerwerk. '
        'Im Mai feiern alle den Muttertag. Im Herbst gibt es ein Volksfest mit '
        'einem Jahrmarkt. Jedes Mal ist es anders, und jedes Mal ist es '
        'festlich.\n\n'
        'Jan kennt auch die Sitte in Leilas Familie. Leilas Familie ist '
        'religiös. Im Ramadan fasten sie von morgens bis abends. Am Abend gibt '
        'es das Fastenbrechen. Vorher beten sie. Nach dem Gebet essen alle '
        'zusammen. Beim Opferfest gibt es Lamm, und die Kinder bekommen eine '
        'Süßigkeit nach der anderen. Jan liebt die Gastfreundschaft in Leilas '
        'Familie. Der Gastgeber und die Gastgeberin geben jedem Gast das beste '
        'Essen. Das ist ein schöner Brauch.\n\n'
        'Leila denkt gern an ihre Kindheit in Marokko. Dort gab es zu jedem Fest '
        'viele Gäste. Die Türen waren immer offen. In Deutschland ist das '
        'manchmal anders. Die Leute machen vorher einen Termin, auch für einen '
        'Besuch bei Freunden. Am Anfang war das komisch für Leila. Aber jetzt '
        'findet sie es praktisch.\n\n'
        'Im Dezember machen Leila und Jan eine Familienfeier für die ganze '
        'Verwandtschaft. Es gibt deutsche Plätzchen und marokkanische '
        'Süßigkeiten. Jans Mutter probiert alles. Leilas Vater sagt: „Zwei '
        'Kulturen, eine Familie.“ Alle stoßen an. Die kleine Tochter schläft '
        'friedlich. Sie hat das ganze Jahr verpasst, aber nächstes Jahr feiert '
        'sie mit.',
    questions: [
      ReadingTrueFalse(
        statement: 'Jans Eltern sind seit dreißig Jahren verheiratet.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Wer war der Trauzeuge?',
        options: ['der Bräutigam', 'Jan', 'Leilas Vater'],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was machen die Kinder im November?',
        options: [
          'Sie tragen ein Kostüm.',
          'Sie gehen mit einer Laterne durch die Straßen.',
          'Sie sehen ein Feuerwerk.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Leilas Familie ist nicht religiös.',
        answer: false,
      ),
    ],
  ),
  a2Reading70,
  ReadingPassage(
    id: 'a2-reading-20',
    levelCode: 'A2',
    afterLessonId: 'a2-35-future',
    title: 'Pläne für die Zukunft',
    titleTranslation: 'خطط للمستقبل',
    text:
        'Es ist der 31. Dezember. Karim sitzt mit seinen Freunden zusammen. '
        'Jeder erzählt von seinem Vorsatz für das neue Jahr. Was haben sie '
        'vor? Was wollen sie verwirklichen?\n\n'
        'Karim beginnt: „Ich habe eine große Absicht. Ich will mich '
        'selbstständig machen. Ich möchte eine eigene Firma gründen, ein '
        'kleines Unternehmen für Computer. Das ist eine große Herausforderung. '
        'Man muss sich entscheiden: Bleibe ich in meinem sicheren Job oder '
        'wage ich den Schritt? Ich habe lange nachgedacht. Heute will ich '
        'es beschließen: Ich mache es!“ Die Freunde sind überrascht. Seine '
        'Entscheidung ist mutig.\n\n'
        'Sara erzählt: „Ich will Karriere machen. Ich möchte eines Tages '
        'Chefin in meiner Firma sein. Das ist bestimmt nicht leicht, aber ich '
        'habe viel Hoffnung. Mein Plan ist: Ich mache eine Weiterbildung und '
        'lerne Englisch. Ich will mich nicht nur auf mein Glück verlassen.“\n\n'
        'Tom ist ruhig. Dann sagt er: „Ich weiß nicht, was ich vorhabe. Ich kann '
        'mich nicht entscheiden. Vielleicht reise ich irgendwann um die Welt. '
        'Wahrscheinlich bleibe ich aber hier.“ Alle lachen. Sara sagt: „Du '
        'musst dich entscheiden, Tom! Du kannst nicht immer nur träumen.“ Tom '
        'antwortet: „Doch. Träumen ist schön. Aber vielleicht mache ich '
        'trotzdem eine Veränderung: Ich lerne kochen.“\n\n'
        'Dann ist Lina dran. Sie studiert Medizin. „Mein Traum ist: Ich will '
        'Ärztin werden und in einem Krankenhaus in Afrika arbeiten. Das ist mein '
        'Ziel seit meiner Kindheit. Viele Leute sagen: Das ist zu gefährlich. '
        'Aber ich habe keine Angst. Ich will kranken Menschen ohne Arzt helfen.“ '
        'Karim sagt: „Das ist der schönste Plan. Wir glauben an dich.“\n\n'
        'Nadia ist schon älter. Sie sagt: „In fünf Jahren gehe ich in Rente. '
        'Dann habe ich endlich Zeit für meine Enkel. Kann man sich '
        'vorstellen, wie schön das ist? Jeden Tag sitze ich im Garten, und die '
        'Enkel spielen um mich herum.“ Die anderen lächeln. Tom sagt: „Das '
        'klingt wunderbar, Nadia. Vielleicht ist das der beste Plan von '
        'allen.“\n\n'
        'Um Mitternacht gibt es ein Feuerwerk. Alle stoßen an. Karim sagt: '
        '„Auf das neue Jahr! Hoffentlich können wir alle unsere Pläne '
        'verwirklichen.“ Sara antwortet: „Und wenn nicht, dann im nächsten '
        'Jahr!“ Alle lachen. Karim denkt an seine Pläne. Er ist nervös, aber '
        'auch froh. Ein neues Jahr ist immer eine Chance für einen Neuanfang. Später gehen alle nach Hause. Karim kann nicht schlafen. Er schreibt seine Pläne auf ein Blatt Papier: eine Firma gründen, mehr Sport machen, jeden Monat seine Eltern anrufen. Dann legt er das Papier auf den Schreibtisch. Morgen beginnt das neue Jahr, und er ist bereit.',
    questions: [
      ReadingChoice(
        question: 'Was will Karim gründen?',
        options: [
          'ein Restaurant',
          'ein kleines Unternehmen für Computer',
          'einen Sportverein',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Sara möchte eines Tages Chefin sein.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Tom hat schon einen klaren Plan.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wann geht Nadia in Rente?',
        options: ['nächstes Jahr', 'in fünf Jahren', 'in zehn Jahren'],
        answer: 1,
      ),
    ],
  ),
];
