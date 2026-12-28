import '../../models/reading.dart';
import 'a1_short_readings.dart';

/// نصوص القراءة لمستوى A1 بترتيب الدروس: 20 نص طويل من الأقصر للأطول، وبيناتهم
/// الـ36 القصار متاع كل نهار (`a1_short_readings.dart`).
/// محتوى أصلي، والأسماء والأماكن خيالية.
const a1Readings = <ReadingPassage>[
  ReadingPassage(
    id: 'a1-reading-01',
    levelCode: 'A1',
    afterLessonId: 'a1-02-present-regular',
    title: 'Rechnen mit dem Großvater',
    titleTranslation: 'الحساب مع الجدّ',
    text:
        'Lea ist acht Jahre alt. Heute besucht sie ihren Großvater. Er erklärt '
        'ihr Zahlen. „Wir üben zusammen“, sagt er. „Wie viel ist dreißig plus '
        'vierzig?“ Lea rechnet und sagt: „Siebzig!“ – „Genau! Und neunzig minus '
        'sechzig?“ – „Dreißig.“ – „Und zehn mal fünf?“ – „Fünfzig!“\n\n'
        'Dann zeigt der Großvater ein Foto. Er erzählt: „Ich reise gern. Bis '
        'achtzig möchte ich tausend Städte sehen!“ Lea glaubt das nicht. Sie lacht: „Und dann eine '
        'Million?“ Der Großvater hat hundert Euro. „Die Hälfte ist für dich. '
        'Ein Euro hat hundert Cent. Wie viele Cent sind fünfzig Euro?“ Lea '
        'sucht und findet das Ergebnis. Das ist ungefähr eine große Menge! Den '
        'Rest legt der Großvater auf den Tisch.\n\n'
        'Dann putzen sie zusammen. Sie holen Wasser und stellen Blumen auf den '
        'Tisch. Lea malt, und der Großvater baut ein kleines Haus für die '
        'Katze. Am Abend tanzen sie. Dann weint Lea ein bisschen, denn sie muss '
        'gehen. Der Großvater sagt: „Ich brauche nur eins: Komm bald wieder! '
        'Ich warte und hoffe, zu hundert Prozent. Ich wünsche dir alles Gute.“',
    questions: [
      ReadingChoice(
        question: 'Wie viel ist dreißig plus vierzig?',
        options: ['sechzig', 'siebzig', 'achtzig'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Der Großvater reist nicht gern.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Was baut der Großvater?',
        options: ['ein Haus für die Katze', 'einen Tisch', 'ein Auto'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Am Abend tanzen Lea und der Großvater.',
        answer: true,
      ),
    ],
  ),
  ReadingPassage(
    id: 'a1-reading-02',
    levelCode: 'A1',
    afterLessonId: 'a1-04-word-order',
    title: 'Ein Samstag im Garten',
    titleTranslation: 'سبت في الحديقة',
    text:
        'Am Samstag treffen wir uns bei Mia im Garten: Mia, Jonas und ich. '
        'Zuerst backen wir Brot. Mia sagt: „Ich empfehle frische Milch und viel '
        'Wasser.“ Wir messen alles genau. Dann waschen wir die Äpfel. Danach '
        'spielen wir Ball. Wir werfen und fangen, und wir laufen überall hin. '
        'Leider fallen wir oft. Aber das ist nicht schlimm, denn wir lachen '
        'immer wieder.\n\n'
        'Später kommt Mias Bruder. Er will den Ball stehlen! Wir halten den '
        'Ball und lassen ihn nicht los. Wir wissen: Natürlich schlagen wir nicht, '
        'sondern wir raten: „Wer bekommt den Ball?“ Jonas weiß es: „Wir geben '
        'ihn dem Bruder, dann helfen wir dir beim Brot.“ Also nehmen wir das '
        'Brot und tragen es ins Haus. Dort sehen wir: Es ist schon fertig!\n\n'
        'Vielleicht brechen wir das Brot zu schnell, denn es ist noch '
        'sehr heiß. Endlich essen wir. Zum Beispiel essen wir Brot mit Käse '
        'oder mit Tomaten. Zuletzt sagen wir: „Bald treffen wir uns wieder.“ '
        'Ich weiß: Ich werde den Tag nicht vergessen. Ich gehe sofort nach '
        'Hause, aber gleich will ich Mia schreiben.',
    questions: [
      ReadingChoice(
        question: 'Was backen die Freunde zuerst?',
        options: ['Brot', 'Kekse', 'Pizza'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Mias Bruder will den Ball nehmen.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Womit essen sie das Brot?',
        options: ['mit Butter', 'mit Käse oder Tomaten', 'mit Marmelade'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Das Brot ist am Ende noch nicht fertig.',
        answer: false,
      ),
    ],
  ),
  ReadingPassage(
    id: 'a1-reading-03',
    levelCode: 'A1',
    afterLessonId: 'a1-06-articles',
    title: 'Im Deutschkurs und zu Hause',
    titleTranslation: 'في درس الألمانية وفي البيت',
    text:
        'Montag im Deutschkurs. Die Lehrerin, Frau Sommer, schreibt ein Wort '
        'an die Tafel: „Wohnung“. „Was bedeutet das?“, fragt sie. Ahmed nimmt '
        'sein Wörterbuch aus dem Rucksack und sucht. Dann buchstabiert er das '
        'Wort langsam: W-O-H-N-U-N-G.\n\n'
        'Heute machen wir eine Übung. Auf Seite zwölf ist eine Aufgabe: Wir '
        'ergänzen jeden Satz, und dann sollen wir die richtige Antwort '
        'ankreuzen. Ich habe ein Heft, einen Kugelschreiber und einen '
        'Bleistift. Ich schreibe leise. Habe ich keinen Fehler? Doch, ich habe '
        'zwei! Frau Sommer sagt: „Das macht nichts. Wir wiederholen das.“ Dann '
        'machen wir Pause. Die Hausaufgabe: Wir schreiben auf Papier über '
        'unsere Wohnung. Nächste Woche ist eine Prüfung.\n\n'
        'Meine Wohnung ist klein. Im Zimmer stehen ein Sofa, ein Sessel und ein '
        'Regal. Unter dem Tisch liegt ein Teppich. Über dem Sofa hängt ein '
        'Bild, und neben dem Schrank ist ein Spiegel. Auf dem Tisch stehen eine '
        'Vase mit Blumen, eine Kerze und eine Lampe. Auf dem Sofa liegen ein '
        'Kissen und eine Decke. Ich habe auch einen Kühlschrank, einen Herd und '
        'eine Waschmaschine. Einen Fernseher habe ich nicht, aber ein Radio, '
        'einen Computer und ein Telefon. Meine Kamera und mein Koffer sind im '
        'Schrank. Ich finde jede Sache schnell.',
    questions: [
      ReadingChoice(
        question: 'Welches Wort schreibt Frau Sommer an die Tafel?',
        options: ['Wohnung', 'Prüfung', 'Sofa'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Die Prüfung ist nächste Woche.',
        answer: true,
      ),
      ReadingTrueFalse(
        statement: 'Die Person hat einen Fernseher.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wo sind die Kamera und der Koffer?',
        options: ['im Regal', 'unter dem Tisch', 'im Schrank'],
        answer: 2,
      ),
    ],
  ),
  ReadingPassage(
    id: 'a1-reading-04',
    levelCode: 'A1',
    afterLessonId: 'a1-07-plural',
    title: 'Ein Koffer für den Winter',
    titleTranslation: 'حقيبة للشتاء',
    text:
        'Nora fährt im Dezember zu ihrer Tante. Die Tante wohnt in einem Dorf '
        'in Österreich, und dort ist es im Winter sehr kalt. Was braucht Nora? '
        'Sie packt ihre Kleidung in den Koffer: zwei Hosen, eine Jeans, drei '
        'T-Shirts, ein Hemd und eine Bluse. Es ist kalt, also nimmt sie einen '
        'dicken Pullover, einen Mantel und eine Jacke. Einen Rock? Nein, sie '
        'trägt lieber Hosen.\n\n'
        'Dann die Schuhe: ein Paar Stiefel und ein Paar Schuhe für das Haus. '
        'Eine Socke allein ist nicht genug, sie braucht viele Socken. Für den '
        'Kopf nimmt sie eine Mütze, keinen Hut. Dazu kommen ein Schal und zwei '
        'Handschuhe. Ihre Brille legt sie in die Tasche. Ihr Bruder sagt: „Nimm '
        'auch den Regenschirm mit!“\n\n'
        'Und der Gürtel? Er passt nicht mehr. Nora hat jetzt eine andere '
        'Größe. Ihr Vater gibt ihr noch etwas: einen Anzug für den Cousin. Der '
        'Cousin hat im Januar Geburtstag, und der Anzug ist für ihn. Jetzt '
        'ist der Koffer sehr voll. Nora lacht: „Ich fahre nur zwei Wochen, '
        'nicht zwei Jahre!“ Aber ihre Mutter sagt: „Im Winter braucht man '
        'immer viel Kleidung. Und eine Jacke mehr ist besser als eine Jacke zu wenig.“ Also nimmt Nora noch einen Pullover mit.',
    questions: [
      ReadingChoice(
        question: 'Wohin fährt Nora?',
        options: ['zu ihrer Tante', 'zu ihrem Cousin', 'ans Meer'],
        answer: 0,
      ),
      ReadingTrueFalse(statement: 'Nora nimmt einen Rock mit.', answer: false),
      ReadingChoice(
        question: 'Was nimmt Nora für den Kopf?',
        options: ['einen Hut', 'einen Schal', 'eine Mütze'],
        answer: 2,
      ),
      ReadingTrueFalse(statement: 'Der Gürtel passt nicht mehr.', answer: true),
    ],
  ),
  a1Reading21,
  a1Reading22,
  ReadingPassage(
    id: 'a1-reading-05',
    levelCode: 'A1',
    afterLessonId: 'a1-09-accusative',
    title: 'Ein Paket für Tunis',
    titleTranslation: 'طرد إلى تونس',
    text:
        'Herr Demir geht zur Post. Er möchte ein Paket an seine Schwester in '
        'Tunis schicken. Im Paket sind viele Sachen: ein Buch, ein Handy, '
        'ganz modern, und ein Kleid. Das Kleid ist nicht teuer, sondern billig, aber '
        'es ist toll. Das Handy ist nicht kaputt, es ist neu.\n\n'
        'Die Frau von der Post muss das Paket wiegen. Es ist sehr schwer, viel '
        'zu schwer! Das Paket ist ein großes Ding. Ein Päckchen ist leicht, aber ein Paket nicht. Herr Demir '
        'schreibt den Empfänger und den Absender auf das Paket. Wichtig sind '
        'die Hausnummer und die Postleitzahl. Die Frau fragt: „Wen kennen Sie '
        'in Tunis?“ – „Meine Schwester.“\n\n'
        'Dann kauft er eine Briefmarke und einen Umschlag. Er schreibt auch '
        'einen Brief und eine Postkarte. Er muss die Briefmarke auf den '
        'Umschlag kleben. Der Briefkasten vor der Post ist voll, also muss er '
        'den Brief drinnen abgeben. Sein Freund bestellt alles online und '
        'lässt es liefern. Aber Herr Demir sagt: „Ich bekomme gern Briefe. Es '
        'gibt nichts Besseres.“ Er möchte den Brief nicht verlieren.\n\n'
        'Der Weg nach Hause ist langweilig, die Straße ist breit und schmutzig. '
        'Aber die Sonne ist schön. Zu Hause ist es sauber. Der Tisch ist leer. '
        'Herr Demir ist dünn und nicht dick, aber er hat Hunger. Das Sofa ist '
        'bequem, die Hose ist eng und zu kurz. Das Haus gegenüber ist hoch und '
        'hässlich, aber praktisch. Und das ist interessant: Morgen bekommt '
        'seine Schwester das Paket.',
    questions: [
      ReadingChoice(
        question: 'Wohin schickt Herr Demir das Paket?',
        options: ['nach Berlin', 'nach Tunis', 'nach Kairo'],
        answer: 1,
      ),
      ReadingTrueFalse(statement: 'Das Paket ist sehr leicht.', answer: false),
      ReadingTrueFalse(
        statement: 'Herr Demir kauft eine Briefmarke und einen Umschlag.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Warum gibt Herr Demir den Brief drinnen ab?',
        options: [
          'Der Briefkasten ist voll.',
          'Der Brief ist zu schwer.',
          'Die Post ist geschlossen.',
        ],
        answer: 0,
      ),
    ],
  ),
  a1Reading23,
  a1Reading24,
  ReadingPassage(
    id: 'a1-reading-06',
    levelCode: 'A1',
    afterLessonId: 'a1-11-negation',
    title: 'Die Einladung',
    titleTranslation: 'الدعوة',
    text:
        'Sara und Tom möchten heiraten. Sie lieben sich seit drei Jahren. Ihre '
        'Beziehung ist sehr gut. Im Juni ist die Hochzeit, und vorher machen '
        'sie eine Party. Sara schreibt eine Einladung an jeden Gast. Sie will '
        'alle einladen: einen Kollegen, eine Kollegin, einen Bekannten aus dem '
        'Kurs und eine Gruppe Freunde. Ihr Partner Tom fragt: „Und deine '
        'Partnerin aus dem Sport?“ – „Natürlich!“ Es sind dreißig Leute, '
        'vielleicht auch mehr. Sara schreibt jede Einladung selbst und schickt sie mit der Post an jeden Gast.\n\n'
        'Tom hat ein Problem. Er hat einen Freund in Kanada und vermisst ihn '
        'sehr. „Kennen wir eine Lösung? Er hat nicht genug Geld für den '
        'Weg.“ Sara hat eine Idee: „Wir laden ihn ein, und wir bezahlen für '
        'ihn. Ein Besuch zu zweit macht Spaß!“ Aber Tom hat noch eine Sorge: '
        '„Er kommt vielleicht allein. Niemand kennt ihn. Er möchte niemand '
        'kennenlernen.“ – „Das stimmt nicht! Jemand muss ihm nur etwas '
        'zeigen. Das ist egal.“\n\n'
        'Sara hat viele Pläne, aber wenig Zeit. Sie hat noch nicht alles '
        'fertig. Ihr Wunsch: Alles soll schön sein. Tom hat keine Lust auf eine '
        'Party mit hundert Leuten, er sagt: „Ich habe keine Ahnung von Partys. Ich brauche nur '
        'dich, sonst nichts.“ Sara lacht: „Das ist dein Glück. Für uns ist es '
        'die erste Party. Für euch ist es eine Party, für uns ist es ein großer '
        'Tag.“ Und Toms Freund? Er schreibt: „Ich komme! Ich vermisse euch '
        'nicht mehr.“',
    questions: [
      ReadingChoice(
        question: 'Wann ist die Hochzeit?',
        options: ['im Mai', 'im Juni', 'im Juli'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Toms Freund hat viel Geld für den Weg.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wer bezahlt für Toms Freund?',
        options: ['seine Eltern', 'Sara und Tom', 'niemand'],
        answer: 1,
      ),
      ReadingTrueFalse(statement: 'Toms Freund kommt zur Party.', answer: true),
    ],
  ),
  a1Reading25,
  a1Reading26,
  a1Reading27,
  ReadingPassage(
    id: 'a1-reading-07',
    levelCode: 'A1',
    afterLessonId: 'a1-13-time',
    title: 'Ein Formular am Morgen',
    titleTranslation: 'استمارة في الصباح',
    text:
        'Nadia ist neu in der Stadt. Sie muss eine Anmeldung machen, und '
        'zwar am Dienstag um halb neun am Vormittag. Ihr Wecker klingelt '
        'um sechs. Sie will pünktlich sein, denn eine Verspätung ist nicht gut. '
        'Der Weg dauert eine Stunde, ab acht Uhr ist alles offen.\n\n'
        'Um Viertel nach acht ist sie da, also fünfzehn Minuten vor halb neun. '
        'Ein Mann gibt ihr ein Formular. Sie muss es ausfüllen. Vorname: '
        'Nadia. Nachname: Ben Salah. Geburtsdatum: 3. März. Geburtsort: Sfax. '
        'Alter: 24. Familienstand: ledig, nicht verheiratet und nicht '
        'geschieden. Männlich oder weiblich? Weiblich. Staatsangehörigkeit: '
        'tunesisch. Wohnort: Lindenfeld. Dann schreibt sie noch ihre E-Mail '
        'auf das Formular.\n\n'
        'Der Mann fragt: „Haben Sie Ihre Papiere? Ihren Ausweis oder Ihren '
        'Pass?“ Nadia hat ihren Pass und ihr Visum. „Bitte unterschreiben Sie '
        'hier.“ Ihre Unterschrift ist schön. Der Mann sagt: „Unser Computer '
        'ist langsam, das kann eine Sekunde dauern … oder eine Minute.“\n\n'
        'Die Dauer ist dann kurz: zwanzig Minuten. Am Mittag ist sie wieder '
        'zu Hause. Ihre Freundin fragt: „Wie ist euer Morgen?“ Am Nachmittag '
        'arbeitet Nadia von zwei bis sechs. Abends kocht sie, und um '
        'Mitternacht schläft sie. Wie spät ist es? Die Uhrzeit ist egal, morgens '
        'ist Nadia immer müde. Nadia ist froh, jetzt ist alles fertig. Sie ruft ihre Mutter in Sfax an und erzählt alles. Die Mutter fragt: „Und, bist du pünktlich?“ – „Natürlich, fünfzehn Minuten zu früh!“ Ihre Mutter lacht: „Das ist meine Tochter!“ Und morgen? Morgen ist ein neuer Tag.',
    questions: [
      ReadingChoice(
        question: 'Wann muss Nadia da sein?',
        options: ['um halb acht', 'um halb neun', 'um neun'],
        answer: 1,
      ),
      ReadingTrueFalse(statement: 'Nadia ist verheiratet.', answer: false),
      ReadingChoice(
        question: 'Wie lange dauert alles am Ende?',
        options: ['zwanzig Minuten', 'eine Stunde', 'eine Minute'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Nadia hat ihren Pass und ihr Visum dabei.',
        answer: true,
      ),
    ],
  ),
  a1Reading28,
  ReadingPassage(
    id: 'a1-reading-08',
    levelCode: 'A1',
    afterLessonId: 'a1-14-separable-verbs',
    title: 'Mein Tagesablauf',
    titleTranslation: 'يومي',
    text:
        'Ich heiße Karim, und das ist mein Alltag. Mein Tagesablauf ist immer '
        'gleich. Um sechs Uhr muss ich aufwachen, aber ich möchte nicht '
        'aufstehen. Mein Wecker ist laut. Ich muss ihn ausschalten. Dann gehe '
        'ich ins Zimmer und will duschen. Um halb sieben möchte ich '
        'frühstücken, aber ich habe wenig Zeit. Ich trinke nur Milch.\n\n'
        'Um sieben muss ich losgehen. Ich mache die Tür zu, aber ich muss sie '
        'wieder aufmachen: Wo ist mein Schlüssel? Ah, hier! Ich muss die Tür '
        'gut zumachen. Um acht soll der Kurs anfangen. Wir lernen bis zwölf, '
        'dann wollen wir aufhören.\n\n'
        'Am Nachmittag muss ich einkaufen: Brot, Käse und Äpfel. Dann muss ich '
        'meine Tochter von der Schule abholen. Zu Hause will sie ihre Mutter '
        'anrufen. Wir müssen das Zimmer aufräumen und das Abendbrot '
        'vorbereiten. Meine Frau sagt: „Ich muss um sechs zurückkommen.“\n\n'
        'Am Abend wollen wir fernsehen. Ich möchte den Fernseher einschalten, '
        'aber meine Tochter will lieber ein Buch lesen. Am Samstag wollen wir '
        'ausgehen. Ein Freund will auch mitkommen. Wir essen zusammen und '
        'lachen viel. Um zehn will ich einschlafen, aber ich denke noch an den '
        'Kurs. Dann ist es Mitternacht, und morgen muss ich wieder um sechs '
        'aufstehen. Das ist mein Alltag, und ich finde ihn schön. Manchmal ist er langweilig, aber meistens nicht. Am Sonntag muss ich nicht früh aufwachen. Dann schlafe ich bis neun, und meine Tochter bringt mir Milch und Brot mit Käse. Das ist der schönste Tag der Woche.',
    questions: [
      ReadingChoice(
        question: 'Was trinkt Karim am Morgen?',
        options: ['Milch', 'Wasser', 'nichts'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Karim findet seinen Schlüssel nicht.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wen holt Karim am Nachmittag ab?',
        options: ['seine Frau', 'einen Freund', 'seine Tochter'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Am Samstag will ein Freund mitkommen.',
        answer: true,
      ),
    ],
  ),
  a1Reading29,
  a1Reading30,
  a1Reading31,
  ReadingPassage(
    id: 'a1-reading-09',
    levelCode: 'A1',
    afterLessonId: 'a1-16-modal-verbs-1',
    title: 'Ein neuer Plan im Herbst',
    titleTranslation: 'خطة جديدة في الخريف',
    text:
        'Es ist Anfang September, und bald kommt der Herbst. Die Ferien sind '
        'zu Ende. Lukas schaut in seinen Kalender und denkt: „Ich möchte etwas '
        'Neues lernen. Aber was?“ Er kann ein bisschen Gitarre spielen, aber '
        'nicht perfekt. Klavier kann er gar nicht spielen. Seine Schwester '
        'Hanna kann sehr gut zeichnen, nähen und stricken. Lukas sagt: „Das ist '
        'keine Fähigkeit für mich.“\n\n'
        'Lukas kann programmieren und ein bisschen übersetzen, aus dem '
        'Englischen ins Deutsche. Aber er will lieber Sport machen. Kann er '
        'schwimmen? Ja, und ziemlich schnell. Kann er reiten? Nein, noch nie. '
        'Das will er probieren! Ein Instrument lernen? Vielleicht später. Einen '
        'Führerschein hat er auch noch nicht. Den möchten seine Eltern '
        'bezahlen. Das ist der nächste Plan.\n\n'
        'Lukas ruft in einer Reitschule an. Er will einen Termin vereinbaren. '
        'Die Frau sagt: „Unsere Sprechstunde ist täglich von neun bis zwölf. '
        'Der erste Termin ist am Montag, der zweite am Mittwoch. Passt das?“ – '
        '„Am Montag kann ich nicht, das ist ein Feiertag.“ – „Dann können wir '
        'den Termin verschieben. Der dritte Termin ist Mitte Oktober.“ – „Das '
        'ist zu spät. Ich möchte lieber übermorgen kommen.“ – „Gut, übermorgen '
        'um zehn. Das ist die letzte freie Zeit in dieser Woche.“\n\n'
        'Hanna macht seit vorgestern einen Kurs zum Nähen. Sie lacht: „Schreib '
        'das Datum in den Kalender! Und bitte nicht wieder absagen!“ Lukas '
        'schreibt es auf. Einmal in der Woche will er jetzt reiten, besonders '
        'am Wochenende. Er ist sehr froh. Hanna fragt: „Und was wollen wir am Sonntag machen? Zusammen schwimmen?“',
    questions: [
      ReadingTrueFalse(
        statement: 'Lukas kann sehr gut Klavier spielen.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Was will Lukas probieren?',
        options: ['reiten', 'nähen', 'zeichnen'],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Warum kann Lukas am Montag nicht?',
        options: [
          'Er hat einen Kurs.',
          'Es ist ein Feiertag.',
          'Er ist krank.',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Lukas kommt übermorgen um zehn.',
        answer: true,
      ),
    ],
  ),
  a1Reading32,
  a1Reading33,
  a1Reading34,
  ReadingPassage(
    id: 'a1-reading-10',
    levelCode: 'A1',
    afterLessonId: 'a1-18-weather',
    title: 'Ein Tag beim Amt',
    titleTranslation: 'يوم في الإدارة',
    text:
        'Heute muss Amira zum Amt. Sie will einen neuen Pass beantragen. Am '
        'Morgen hört sie den Wetterbericht im Radio: „Heute ist es bewölkt und '
        'windig. Die Temperatur liegt bei fünf Grad. Am Nachmittag soll es '
        'regnen, vielleicht gibt es auch ein Gewitter. In der Nacht kann es '
        'schneien.“ Amira mag diese Jahreszeit nicht, denn sie friert schnell. '
        'Draußen ist Nebel, und der Wind ist kalt.\n\n'
        'Vor der Behörde steht ein Schild: „Öffnungszeiten: Montag bis Freitag '
        'von acht bis zwölf. Am Samstag geschlossen.“ Heute ist Dienstag, also '
        'ist das Amt geöffnet. Am Eingang steht ein Mann und raucht. Aber hier '
        'ist Rauchen verboten! Ein anderes Schild sagt: „Parken ist hier nicht '
        'erlaubt.“\n\n'
        'Drinnen gibt es Regeln: Man muss eine Nummer nehmen, und die Leute '
        'sollen leise sein. Bitte Ruhe! Hier dürfen die Leute nicht laut telefonieren. Die '
        'Wartezeit ist lang, fast eine Stunde. Dann ist Amira am Schalter drei. '
        'Die Frau dort sagt: „Sie müssen zuerst den Antrag ausfüllen. Die '
        'Gebühr ist siebzig Euro.“ Amira füllt alles aus und unterschreibt.\n\n'
        'Am Ausgang sieht sie: Die Sonne scheint! Jetzt ist es sonnig und warm, '
        'fast heiß. Der Regen ist vorbei. Die Straße ist noch nass, aber bald '
        'ist sie trocken. Amira denkt: „Das Klima hier ist komisch. Am Morgen '
        'ist es kühl, am Mittag warm. So ist das Wetter in Deutschland!“ Und '
        'der Wetterbericht? Er ist heute ganz falsch. Am Abend erzählt Amira alles ihrem Mann. Er sagt: „Morgen soll es wieder kalt sein. Nimm eine warme Jacke mit!“ Amira lacht: „Wer weiß? Vielleicht scheint morgen die Sonne.“',
    questions: [
      ReadingChoice(
        question: 'Was will Amira beim Amt beantragen?',
        options: ['einen Pass', 'ein Visum', 'eine Wohnung'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Am Samstag ist das Amt geöffnet.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wie viel kostet die Gebühr?',
        options: ['siebzehn Euro', 'siebzig Euro', 'siebzig Cent'],
        answer: 1,
      ),
      ReadingTrueFalse(statement: 'Am Ende scheint die Sonne.', answer: true),
    ],
  ),
  a1Reading35,
  a1Reading36,
  a1Reading37,
  ReadingPassage(
    id: 'a1-reading-11',
    levelCode: 'A1',
    afterLessonId: 'a1-20-restaurant',
    title: 'Familie Nasser isst gern',
    titleTranslation: 'عائلة ناصر تحبّ الأكل',
    text:
        'Familie Nasser isst gern und viel. Zum Frühstück gibt es immer '
        'Brötchen mit Butter und Marmelade, ein Ei und Obst. Der Vater trinkt '
        'Kaffee mit Zucker, die Mutter trinkt Tee, und die Kinder trinken Saft. '
        'Zum Mittagessen gibt es oft Reis mit Gemüse oder Nudeln mit Hähnchen. '
        'Schweinefleisch essen sie nicht. Zum Abendessen gibt es nur eine Suppe '
        'und einen Salat mit etwas Salz.\n\n'
        'Die Tochter, Rania, ist vegetarisch. Sie isst kein Fleisch, auch kein '
        'Rindfleisch. Am liebsten isst sie Kartoffeln. Ihr Bruder Ali lacht: '
        '„Wir mögen alles, aber Rania mag nur Kartoffeln!“\n\n'
        'Am Samstag gehen sie in ein Restaurant. Der Kellner bringt die '
        'Speisekarte. Als Vorspeise nehmen die Eltern eine Suppe. Als '
        'Hauptspeise nimmt der Vater Hähnchen mit Reis. Es ist sehr scharf! '
        'Rania nimmt Gemüse mit Kartoffeln. Als Getränk möchten alle Wasser, '
        'ein großes Glas. Ali hat keine Gabel und kein Messer, nur einen '
        'Löffel. Die Kellnerin bringt schnell einen Teller, eine Gabel und ein '
        'Messer.\n\n'
        'Und zum Nachtisch? Es gibt Obst mit Sahne. Das ist sehr süß. Danach '
        'sind alle satt. Der Vater fragt nach der Rechnung und gibt der '
        'Kellnerin Trinkgeld. Dann gehen sie noch in ein Café. Die Mutter '
        'trinkt eine Tasse Kaffee, der Vater ein Glas Tee. Die Kinder sagen: '
        '„Wir können nichts mehr essen. Wir sind so satt!“ Am Abend sagt Ali '
        'aber: „Ich habe Hunger. Gibt es noch eine Suppe?“ Die Mutter lacht und macht ihm ein Brötchen mit Butter. Ali isst es schnell. Dann sagt er: „Jetzt bin ich wirklich satt. Gute Nacht!“ Und morgen? Morgen gibt es wieder Frühstück.',
    questions: [
      ReadingChoice(
        question: 'Was trinkt die Mutter zum Frühstück?',
        options: ['Kaffee', 'Saft', 'Tee'],
        answer: 2,
      ),
      ReadingTrueFalse(statement: 'Rania isst gern Fleisch.', answer: false),
      ReadingChoice(
        question: 'Was nimmt der Vater als Hauptspeise?',
        options: [
          'Gemüse mit Kartoffeln',
          'Hähnchen mit Reis',
          'Nudeln mit Hähnchen',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Der Vater gibt der Kellnerin Trinkgeld.',
        answer: true,
      ),
    ],
  ),
  a1Reading38,
  a1Reading39,
  ReadingPassage(
    id: 'a1-reading-12',
    levelCode: 'A1',
    afterLessonId: 'a1-21-shopping',
    title: 'Einkaufen am Samstag',
    titleTranslation: 'التسوّق يوم السبت',
    text:
        'Jeden Samstag geht Frau Yilmaz einkaufen. Zuerst geht sie auf den '
        'Markt. Dort ist das Obst frisch, und der Preis ist gut. Sie kauft ein '
        'Kilo Tomaten, zwei Kilo Kartoffeln und 500 Gramm Äpfel. Ein Mann auf '
        'dem Markt ruft: „Heute habe ich ein Angebot: drei Stück Salat für zwei '
        'Euro!“ Frau Yilmaz nimmt drei.\n\n'
        'Dann geht sie in die Bäckerei und kauft Brot und sechs Brötchen. In '
        'der Metzgerei kauft sie Hähnchen für das Mittagessen. Im Supermarkt '
        'braucht sie noch einen Liter Milch, eine Flasche Saft, eine Packung '
        'Reis und eine Dose Tomaten. An der Kasse warten viele Kunden. Eine '
        'Kundin vor ihr hat keine Tüte und muss eine kaufen. Frau Yilmaz hat '
        'immer eine Tüte dabei. Sie möchte bar bezahlen, aber sie hat nicht '
        'genug Geld. Zum Glück hat sie ihre Kreditkarte.\n\n'
        'Danach geht sie in ein Geschäft für Kleidung. Sie fragt: „Ist dieser '
        'Mantel auch im Angebot?“ – „Ja, er kostet nur fünfzig Euro.“ Sie '
        'möchte den Mantel anprobieren. Er ist zu eng für sie, aber er passt '
        'vielleicht ihrer Tochter. Sie kauft ihn.\n\n'
        'Zu Hause probiert die Tochter den Mantel. Er passt, aber sie sagt: '
        '„Die Farbe mag ich nicht. Grau ist langweilig!“ Also muss Frau Yilmaz '
        'den Mantel am Montag umtauschen. Die Frau im Geschäft ist sehr nett. '
        'Sie sagt: „Kein Problem. Wir haben den Mantel auch in Blau und in '
        'Rot.“ Die Tochter nimmt den roten Mantel und ist glücklich. Und Frau '
        'Yilmaz? Sie ist müde. Einkaufen ist schön, aber anstrengend. Am Abend kocht sie Hähnchen mit Kartoffeln und Salat. Die ganze Familie sitzt am Tisch. Alle sagen: „Danke, Mama!“',
    questions: [
      ReadingChoice(
        question: 'Was ist heute auf dem Markt im Angebot?',
        options: ['Äpfel', 'Salat', 'Kartoffeln'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Frau Yilmaz bezahlt im Supermarkt bar.',
        answer: false,
      ),
      ReadingTrueFalse(
        statement: 'Der Mantel ist zu eng für Frau Yilmaz.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Welche Farbe nimmt die Tochter am Ende?',
        options: ['Grau', 'Blau', 'Rot'],
        answer: 2,
      ),
    ],
  ),
  a1Reading40,
  a1Reading41,
  a1Reading42,
  ReadingPassage(
    id: 'a1-reading-13',
    levelCode: 'A1',
    afterLessonId: 'a1-23-imperative',
    title: 'Eine Wohnung im Zentrum',
    titleTranslation: 'شقّة في وسط المدينة',
    text:
        'Malik will umziehen. Er liest eine Anzeige: „Wohnung zu mieten, 60 '
        'Quadratmeter, im dritten Stock, mit Aufzug und Balkon. Küche, Bad, '
        'Wohnzimmer, Schlafzimmer und Kinderzimmer. Möbliert. Miete: 650 Euro '
        'plus Nebenkosten. Die Wohnung ist ruhig und gemütlich und nicht weit '
        'vom Zentrum.“ Das ist perfekt für Malik und seine Familie. Er ruft die '
        'Vermieterin an.\n\n'
        'Frau Hoffmann erklärt ihm den Weg: „Kommen Sie heute um fünf. Nehmen '
        'Sie den Bus bis zur Haltestelle Rathaus. Gehen Sie dann über die '
        'Brücke und die Straße entlang bis zur Kreuzung. An der Ampel müssen '
        'Sie links abbiegen. Überqueren Sie dann den Platz. Das Haus ist an der '
        'Ecke, gegenüber vom Park, zwischen der Kirche und der Moschee.“\n\n'
        'Malik nimmt seinen Stadtplan mit. Er fährt mit dem Bus in Richtung '
        'Zentrum. Neben der Haltestelle ist eine Bibliothek, und ein Museum ist '
        'auch nicht weit. Leider findet er die Kreuzung nicht. Er fragt einen '
        'Mann von der Polizei. Der Mann sagt: „Gehen Sie geradeaus, dann sehen '
        'Sie die Ampel.“\n\n'
        'Um fünf ist Malik pünktlich da. Der Vermieter, Herr Hoffmann, zeigt '
        'ihm alles. Im Flur ist viel Platz für Schuhe. Die Treppe ist sauber, '
        'und im Keller gibt es Platz für Fahrräder. Das Wohnzimmer ist hell, '
        'und vom Balkon sieht man den Park. Malik sagt: „Hier möchte ich '
        'wohnen!“ Frau Hoffmann lacht: „Gut, dann können Sie am ersten März '
        'einziehen.“ Malik ruft sofort seine Frau an: „Wir haben eine '
        'Wohnung!“ Die Kinder sind froh, denn sie haben jetzt ein Kinderzimmer. Der Sohn sagt: „Und der Park ist gleich gegenüber! Da können wir jeden Tag spielen.“ Malik lacht. Er ist auch froh: Die Miete ist nicht zu teuer, und die Wohnung ist schön.',
    questions: [
      ReadingTrueFalse(
        statement: 'Die Wohnung hat keinen Balkon.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wo ist das Haus?',
        options: [
          'neben dem Rathaus',
          'gegenüber vom Park',
          'hinter der Bibliothek',
        ],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Wen fragt Malik nach dem Weg?',
        options: [
          'einen Mann von der Polizei',
          'die Vermieterin',
          'seine Frau',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Malik kann am ersten März einziehen.',
        answer: true,
      ),
    ],
  ),
  a1Reading43,
  a1Reading44,
  a1Reading45,
  ReadingPassage(
    id: 'a1-reading-14',
    levelCode: 'A1',
    afterLessonId: 'a1-25-work',
    title: 'Im Zug zur Arbeit',
    titleTranslation: 'في القطار إلى العمل',
    text:
        'Jeden Morgen um sieben steht Jana am Bahnhof auf Gleis vier. Sie hat '
        'eine Fahrkarte für den ganzen Monat. Sie schaut auf den Fahrplan: Die '
        'Abfahrt ist um 7:12, die Ankunft in der Stadt um 7:40. Leider gibt es '
        'keine gute Verbindung, der Zug fährt nicht direkt. Sie muss einmal umsteigen, von der S-Bahn in '
        'die U-Bahn. Manchmal nimmt sie auch die Straßenbahn. Ein Taxi ist zu '
        'teuer.\n\n'
        'Auf dem Bahnsteig trifft sie immer die gleichen Leute. Herr Braun ist '
        'Ingenieur bei einer großen Firma. Seine Frau ist auch Ingenieurin. '
        'Tim ist Krankenpfleger im Krankenhaus, seine Freundin Krankenpflegerin. '
        'Frau Lenz ist Verkäuferin in einem Geschäft für Schuhe, und ihr Mann '
        'ist Verkäufer im Supermarkt. Ein junger Mann macht eine Ausbildung als '
        'Koch, seine Schwester ist schon Köchin. Murat ist Fahrer, er fährt '
        'einen Bus. Sein Bruder ist Friseur, und sein Vater ist Mechaniker. Er '
        'repariert jedes Motorrad.\n\n'
        'Jana arbeitet in einem Büro. Ihr Beruf ist schön, und sie verdient '
        'gut. Ihre Chefin ist nett, aber der Chef von Herrn Braun ist streng. '
        'Jana arbeitet Vollzeit, Tim nur Teilzeit, denn er studiert noch. Frau '
        'Lenz ist bald arbeitslos, denn ihr Geschäft ist ab Mai '
        'geschlossen. Sie sucht eine neue Arbeit.\n\n'
        'Heute ist der Zug spät. Jana will die U-Bahn nicht verpassen. Sie '
        'muss schnell einsteigen und am Zentrum aussteigen. Dann muss der Zug '
        'abfahren, und um acht will sie im Büro ankommen. Am Wochenende macht '
        'sie etwas anderes: Sie fährt mit dem Schiff ans Meer oder fliegt '
        'mit dem Flugzeug zu ihrer Familie. Einfach oder hin und zurück? '
        'Natürlich hin und zurück! Ihre Mutter kocht dann immer etwas Gutes, und Jana bleibt zwei Tage. Am Montag fährt sie wieder zur Arbeit, und alles beginnt von vorn.',
    questions: [
      ReadingChoice(
        question: 'Wo muss Jana umsteigen?',
        options: [
          'von der S-Bahn in die U-Bahn',
          'vom Bus in die Straßenbahn',
          'vom Taxi in den Zug',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(statement: 'Murat ist Mechaniker.', answer: false),
      ReadingChoice(
        question: 'Warum arbeitet Tim nur Teilzeit?',
        options: ['Er ist krank.', 'Er studiert noch.', 'Er hat Kinder.'],
        answer: 1,
      ),
      ReadingTrueFalse(statement: 'Jana arbeitet in einem Büro.', answer: true),
    ],
  ),
  a1Reading46,
  a1Reading47,
  ReadingPassage(
    id: 'a1-reading-15',
    levelCode: 'A1',
    afterLessonId: 'a1-27-doctor',
    title: 'Ein Morgen in der Praxis',
    titleTranslation: 'صباح في العيادة',
    text:
        'Yusuf fühlt sich seit drei Tagen nicht gut. Er hat Kopfschmerzen und '
        'Fieber, und der Hals tut weh. Auch der Rücken und die Schulter können '
        'sehr wehtun. Er hat Husten und Schnupfen, und seine Nase ist rot. Ist '
        'das nur eine Erkältung oder schon eine Grippe? Er ruft in der Praxis '
        'an und bekommt einen Termin für zehn Uhr.\n\n'
        'Im Wartezimmer sitzen viele Leute. Eine Frau hat Bauchschmerzen, ein '
        'Kind hat etwas im Auge, und ein Mann hat Schmerzen im Knie und im '
        'Bein. Ein junger Mann hält seine Hand: Ein Finger ist ganz blau. An '
        'der Anmeldung fragt die Frau: „Haben Sie Ihre Versicherungskarte '
        'dabei?“ Yusuf hat alles von seiner Krankenversicherung dabei.\n\n'
        'Dann kommt die Ärztin, Frau Dr. Wolf. Ihr Haar ist blond, und sie hat ein '
        'freundliches Gesicht. Sie will ihn untersuchen. „Öffnen Sie bitte den '
        'Mund!“ Sie schaut in den Hals und in die Ohren. Dann hört sie das Herz '
        'und fragt: „Haben Sie auch Bauchschmerzen?“ – „Nein, der Bauch ist '
        'okay.“ Seine Haut ist heiß, sein Körper ist schwach, er ist nicht stark '
        'wie sonst. Die Ärztin sagt: „Das ist eine Grippe. Ich muss Ihnen ein '
        'Medikament verschreiben. Hier ist das Rezept. Nehmen Sie die Tablette '
        'dreimal am Tag. Und Sie brauchen eine Krankmeldung für die Arbeit. '
        'Bleiben Sie eine Woche zu Hause.“\n\n'
        'Am Ende fragt Yusuf noch: „Und mein Zahn? Er tut auch ein bisschen '
        'weh.“ Die Ärztin lacht: „Dafür müssen Sie zum Zahnarzt gehen. Aber das '
        'ist kein Notfall.“ Yusuf geht langsam nach Hause. Am Arm trägt er die '
        'Tasche mit dem Medikament, und sein Fuß ist kalt. Seine '
        'Nachbarin sieht ihn und sagt: „Oh, Sie sind krank? Gute Besserung!“ '
        'Yusuf lächelt. Morgen geht es ihm vielleicht schon besser.',
    questions: [
      ReadingChoice(
        question: 'Seit wann fühlt sich Yusuf nicht gut?',
        options: ['seit gestern', 'seit drei Tagen', 'seit einer Woche'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Yusuf hat eine Erkältung, keine Grippe.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Wie oft soll Yusuf die Tablette nehmen?',
        options: ['einmal am Tag', 'zweimal am Tag', 'dreimal am Tag'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Für den Zahn muss Yusuf zum Zahnarzt gehen.',
        answer: true,
      ),
    ],
  ),
  a1Reading48,
  ReadingPassage(
    id: 'a1-reading-16',
    levelCode: 'A1',
    afterLessonId: 'a1-28-hobbies',
    title: 'Was machst du in deiner Freizeit?',
    titleTranslation: 'ماذا تفعل في وقت فراغك؟',
    text:
        'In unserem Deutschkurs sprechen wir heute über Freizeit. Die '
        'Lehrerin fragt jeden: „Was ist dein Hobby? Was machst du gern?“\n\n'
        'Leon sagt: „Ich spiele in einem Verein. Unsere Mannschaft ist '
        'nicht schlecht. Am Samstag ist ein wichtiges Spiel, und wir wollen '
        'gewinnen! Am Morgen gehe ich oft joggen, manchmal mit meinem Hund.“\n\n'
        'Fatima erzählt: „Ich bin gern draußen. Ich kann stundenlang '
        'wandern. Ich nehme immer meine Kamera mit, denn ich möchte alles '
        'fotografieren: Blumen, Bäume, den Himmel. Mein Vater geht am Sonntag '
        'angeln. Das finde ich langweilig. Ich gehe lieber spazieren gehen …“ '
        'Alle lachen. Die Lehrerin sagt: „Man sagt nur: Ich gehe spazieren. '
        'Aber man kann sagen: Ich möchte spazieren gehen.“\n\n'
        'Paul hört gern Musik. Er spielt Gitarre und geht manchmal in ein '
        'Konzert. Ins Kino geht er selten, denn es ist teuer. Ins Theater geht '
        'er nie. „Theater ist nichts für mich“, sagt er. Seine Freundin aber '
        'liebt Theater und jede Ausstellung im Museum.\n\n'
        'Mira sagt: „Ich habe keine Zeit für Hobbys. Ich arbeite Vollzeit und '
        'habe zwei Kinder.“ Die Lehrerin fragt: „Und am Wochenende?“ – „Am '
        'Wochenende möchte ich mit den Kindern Rad fahren. Das ist mein '
        'Hobby: Zeit mit meiner Familie!“\n\n'
        'Zum Schluss fragt Leon die Lehrerin: „Und Sie? Was machen Sie gern?“ '
        'Frau Lang lacht: „Ich lese gern, ich koche gern, und ich höre gern '
        'Musik. Aber am liebsten lerne ich neue Sprachen. Ich spreche schon '
        'Englisch und Französisch, und jetzt lerne ich Arabisch. Das ist sehr '
        'schwer!“ Alle sind überrascht. Die Lehrerin lernt auch! '
        'Am Ende gibt sie eine Hausaufgabe: „Schreibt einen kurzen Text über euer Hobby. Wie oft macht ihr es? Mit wem? Und warum macht ihr es gern?“ Leon sagt: „Kein Problem! Über meinen Verein kann ich viel schreiben!“',
    questions: [
      ReadingChoice(
        question: 'Wo spielt Leon?',
        options: ['im Theater', 'in einem Verein', 'im Kino'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Fatima geht gern mit ihrem Vater angeln.',
        answer: false,
      ),
      ReadingTrueFalse(statement: 'Paul geht selten ins Kino.', answer: true),
      ReadingChoice(
        question: 'Welche Sprache lernt die Lehrerin jetzt?',
        options: ['Englisch', 'Französisch', 'Arabisch'],
        answer: 2,
      ),
    ],
  ),
  a1Reading49,
  a1Reading50,
  ReadingPassage(
    id: 'a1-reading-17',
    levelCode: 'A1',
    afterLessonId: 'a1-30-celebrations',
    title: 'Eine Überraschung für Rosa',
    titleTranslation: 'مفاجأة للجدّة',
    text:
        'Bald hat Großmutter Rosa Geburtstag. Sie wird achtzig! Ihre Enkelin Lina '
        'möchte eine Feier machen, aber Rosa soll nichts wissen. Es soll eine '
        'Überraschung sein. Lina schickt allen eine Nachricht mit ihrem Handy: '
        '„Wir feiern am Samstag um drei bei Tante Eva. Bitte bringt etwas zu '
        'essen mit. Und kein Wort zu Rosa!“\n\n'
        'Ihr Onkel in Kanada hat kein Handy, nur einen Laptop. Lina schreibt '
        'ihm eine E-Mail: „Sehr geehrte Damen und Herren …“ – nein, das ist '
        'falsch! Das schreibt man an eine Firma. Sie löscht den Satz und '
        'schreibt: „Lieber Onkel Ali, kannst du am Samstag online sein? Dann '
        'kannst du Rosa gratulieren.“ Zum Spaß schreibt sie am Ende: „Mit '
        'freundlichen Grüßen, Lina“.\n\n'
        'Dann will sie Tante Eva anrufen, aber die Leitung ist besetzt. Ein '
        'Moment später klingelt ihr Telefon. Es ist ein Anruf von Eva: „Ich '
        'kann dich nicht erreichen! Bitte ruf mich nicht so oft an, mein Akku '
        'ist fast leer. Ich muss das Handy laden. Mein Ladegerät ist im Auto.“ '
        'Lina lacht: „Okay, ich kann dich später zurückrufen.“\n\n'
        'Lina sucht im Internet eine Webseite mit Ideen. Sie muss ein Passwort '
        'eingeben. Dann kann sie eine App herunterladen und Bilder für die '
        'Dekoration speichern und drucken. Sie kauft Luftballons in allen '
        'Farben. Tante Eva backt einen Kuchen und eine große Torte. Jeder bringt '
        'ein Geschenk mit. Großvater Hans will Rosa Blumen schenken.\n\n'
        'Am Samstag sind alle da. Rosa kommt rein, und alle singen ein Lied. '
        'Dann rufen sie: „Herzlichen Glückwunsch!“ und „Alles Gute!“ Rosa ist '
        'sehr froh. Onkel Ali ist auf dem Tablet und sagt: „Herzliche '
        'Glückwünsche aus Kanada!“ Rosa erzählt: „Feste sind eine schöne '
        'Tradition. Bei uns gibt es viele: Silvester und Neujahr, Ostern und '
        'Weihnachten. Unsere Nachbarn feiern Ramadan, das Zuckerfest und das '
        'Opferfest. Und heute feiern wir mich!“ Alle lachen. Dann senden sie '
        'Onkel Ali ein Foto von der Torte.',
    questions: [
      ReadingChoice(
        question: 'Wie alt wird Großmutter Rosa?',
        options: ['siebzig', 'achtzig', 'neunzig'],
        answer: 1,
      ),
      ReadingTrueFalse(statement: 'Rosa weiß von der Feier.', answer: false),
      ReadingChoice(
        question: 'Warum soll Lina Tante Eva nicht so oft anrufen?',
        options: [
          'Ihr Akku ist fast leer.',
          'Sie hat keine Zeit.',
          'Sie ist im Kino.',
        ],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Onkel Ali ist auf dem Tablet dabei.',
        answer: true,
      ),
    ],
  ),
  a1Reading51,
  a1Reading52,
  a1Reading53,
  ReadingPassage(
    id: 'a1-reading-18',
    levelCode: 'A1',
    afterLessonId: 'a1-32-perfect-regular',
    title: 'Vor dem Urlaub',
    titleTranslation: 'قبل العطلة',
    text:
        'Familie Schuster plant eine Reise. Im Sommer wollen sie Urlaub machen, '
        'aber nicht im Ausland. Sie wollen an einen See in den Bergen fahren. '
        'Der Vater hat im Internet ein Hotel gesucht. Leider ist es zu teuer. '
        'Eine Jugendherberge? Zu laut. Dann hat er eine kleine Pension gefunden. '
        'Ein Doppelzimmer für die Eltern und ein Einzelzimmer für die Tochter, '
        'Frühstück inklusive. Die Übernachtung kostet sechzig Euro pro Person. '
        'Er möchte sofort buchen. Er hat bei der Rezeption angerufen und die '
        'Zimmer reserviert.\n\n'
        'Die Tochter, Emma, hat eine Landkarte gekauft. Sie zeigt den Berg und '
        'den Strand am See. „Gibt es dort Sehenswürdigkeiten?“, fragt sie. Der '
        'Vater sagt: „Ja, eine alte Kirche. Die wollen wir besichtigen. Im '
        'Sommer kommt jeder Tourist dorthin.“ Die Grenze zur Schweiz ist nah, '
        'aber sie brauchen keinen Pass.\n\n'
        'Vor dem Urlaub gibt es viel im Haushalt zu tun. Die Mutter sagt: „Wir '
        'müssen alles erledigen, sonst finden wir nach dem Urlaub nur Dreck!“ '
        'Emma soll das Geschirr spülen und den Müll wegbringen. Der Vater will '
        'die Wäsche bügeln und das Fahrrad reparieren. Wo ist das Werkzeug? Im '
        'Keller. Der Sohn soll staubsaugen. Aber der Staubsauger ist kaputt! '
        'Also nimmt er den Besen. Die Mutter will jede Pflanze gießen und die '
        'Katze füttern. Die Nachbarin hilft auch: Sie bringt einen Eimer '
        'Wasser für die Blumen im Garten. Danke für die Hilfe!\n\n'
        'Am Abend sagt die Mutter: „Jetzt ist alles in Ordnung. Wir haben alles '
        'sauber gemacht.“ Der Vater lacht: „Ich habe den Keller nicht sauber '
        'machen können. Aber das ist egal. Unser Haus ist ordentlich, und wir '
        'sind fertig.“ Dann müssen sie noch packen. Das Gepäck ist schwer: drei '
        'Koffer und zwei Rucksäcke. Emma fragt: „Brauchen wir wirklich drei '
        'Koffer für eine Woche?“ Die Mutter sagt: „Natürlich! Im Urlaub weiß '
        'man nie, was man braucht.“ Morgen um sechs fahren sie los. Emma ist so froh, sie kann in der Nacht kaum schlafen.',
    questions: [
      ReadingChoice(
        question: 'Wo übernachtet Familie Schuster?',
        options: [
          'in einem Hotel',
          'in einer Pension',
          'in einer Jugendherberge',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Die Familie macht Urlaub im Ausland.',
        answer: false,
      ),
      ReadingChoice(
        question: 'Was muss Emma machen?',
        options: [
          'die Wäsche bügeln',
          'staubsaugen',
          'das Geschirr spülen und den Müll wegbringen',
        ],
        answer: 2,
      ),
      ReadingTrueFalse(statement: 'Der Staubsauger ist kaputt.', answer: true),
    ],
  ),
  a1Reading54,
  a1Reading55,
  ReadingPassage(
    id: 'a1-reading-19',
    levelCode: 'A1',
    afterLessonId: 'a1-34-perfect-sein',
    title: 'Ein Ausflug mit Abenteuer',
    titleTranslation: 'رحلة فيها مغامرة',
    text:
        'Neulich hat die Kinder von Frau Weber einen Ausflug gemacht. Vorher haben alle '
        'gesagt: „Wir möchten etwas erleben!“ Zuerst sind sie in den Zoo '
        'gegangen. Dort gibt es viele Tiere: einen Vogel aus Afrika, ein Pferd '
        'und sogar eine Kuh. Dann sind sie mit dem Bus zu einem Bauernhof '
        'gefahren. Der Bauernhof liegt mitten in der Natur, zwischen einem Wald, '
        'einem Fluss und einem großen Feld. Dort haben sie ein Picknick '
        'gemacht. Danach haben sie eine Wanderung gemacht, bis zu einer kleinen '
        'Insel im Fluss. Die Aussicht ist wunderbar.\n\n'
        'Plötzlich ist etwas passiert. Der Junge Max will auf einen Baum '
        'steigen. Er will von dort ins Wasser springen. Aber er rutscht und '
        'stürzt. Seine Freunde rennen zu ihm. Es ist ein Unfall! Max ist verletzt, er hat eine '
        'Verletzung am Bein. Die Lehrerin ruft den Notruf an. Ein Mann vom '
        'Bauernhof ist der Zeuge. Er erklärt alles am Telefon. Bald kommt ein '
        'Krankenwagen. Auch die Feuerwehr kommt, denn Max kann nicht allein '
        'gehen. Die Männer von der Feuerwehr retten ihn und tragen ihn zum '
        'Auto.\n\n'
        'Max muss im Krankenhaus bleiben, nur eine Nacht. Zum Glück ist es '
        'nicht schlimm. Niemand muss an so einem Tag sterben, sagt der Arzt '
        'und lacht. Max ist froh. Er erzählt: „Ich bin am Flughafen von Tunis '
        'geboren, im Auto von meinem Vater! Ich mag Abenteuer.“\n\n'
        'Vor zwei Tagen hat Max den Kindern seine Geschichte erzählt. Er will '
        'später Pilot werden. „Ich möchte fliegen. Ein Flugzeug muss starten '
        'und landen, und das will ich lernen.“ Die Lehrerin sagt: „Du musst '
        'aber zuerst wachsen, Max!“ Und noch eine Geschichte: Auf dem '
        'Bauernhof ist am gleichen Tag ein Dieb gekommen. Er will ein Fahrrad '
        'stehlen. Aber der Hund vom Bauernhof sieht ihn. Das ist wirklich '
        'ein Tag mit vielen Erlebnissen. Ein Erlebnis für jeden! Am nächsten Tag besuchen die Kinder Max im Krankenhaus. Sie bringen ihm Bilder vom Ausflug mit. Max lacht: „Nächstes Mal komme ich wieder mit. Aber ich steige nie wieder auf einen Baum!“',
    questions: [
      ReadingChoice(
        question: 'Wohin sind die Kinder zuerst gegangen?',
        options: ['in den Zoo', 'auf den Bauernhof', 'in den Wald'],
        answer: 0,
      ),
      ReadingTrueFalse(statement: 'Max ist vom Baum gestürzt.', answer: true),
      ReadingChoice(
        question: 'Wie lange muss Max im Krankenhaus bleiben?',
        options: ['eine Woche', 'zwei Tage', 'eine Nacht'],
        answer: 2,
      ),
      ReadingTrueFalse(
        statement: 'Max möchte später Arzt werden.',
        answer: false,
      ),
    ],
  ),
  a1Reading56,
  ReadingPassage(
    id: 'a1-reading-20',
    levelCode: 'A1',
    afterLessonId: 'a1-35-past-sein-haben',
    title: 'Mein Lebenslauf',
    titleTranslation: 'سيرتي الذاتية',
    text:
        'Ich heiße Samira Haddad und bin dreißig Jahre alt. Ich schreibe eine '
        'Bewerbung für eine Stelle als Krankenpflegerin. Dafür brauche ich '
        'einen Lebenslauf. Ich muss an die Vergangenheit denken, an meine '
        'Kindheit und meine Jugend.\n\n'
        'Ich bin in Sousse geboren, einer Stadt am Meer in Tunesien. Damals war '
        'unser Haus klein, aber wir hatten einen großen Garten. Früher war ich '
        'sehr schüchtern. In der Grundschule hatte ich nur eine Freundin, '
        'Salma. Sie war immer an meiner Seite. Das ist eine schöne Erinnerung. '
        'Dann bin ich auf das Gymnasium gegangen. Mein Zeugnis war gut, '
        'besonders in Biologie. Schon damals hatte ich ein Ziel: '
        'Menschen helfen.\n\n'
        'Nach dem Gymnasium hatte ich einen Traum: ein Studium an der '
        'Universität. Mein Studium war schwer, aber interessant. '
        'Meinen Abschluss habe ich mit 24 gemacht. Dann habe ich ein Praktikum '
        'in einem Krankenhaus in Tunis gemacht. Das war meine erste Erfahrung '
        'im Beruf. Die Arbeit war hart, aber ich war glücklich. Die Kollegen '
        'waren nett, und ich hatte immer viel zu tun.\n\n'
        'Vor drei Jahren bin ich nach Deutschland gekommen. Am Anfang war alles '
        'neu: die Sprache, das Wetter, das Essen. Ich hatte oft Angst. Aber '
        'ich habe jeden Tag Deutsch gelernt. Jetzt kann ich schon gut sprechen '
        'und schreiben.\n\n'
        'Zuerst habe ich in einem Café gearbeitet, denn mein Abschluss aus Tunesien war hier noch nicht anerkannt. Das war keine leichte Zeit. Aber meine Kollegen im Café waren sehr nett, und mein Deutsch war jeden Tag besser. Am Abend hatte ich einen Kurs. Dort habe ich viele Freunde gefunden. Heute habe ich alle Papiere, und meine Erfahrung aus Tunis ist hier wichtig.\n\n'
        'Und die Zukunft? Ich möchte in einem Krankenhaus arbeiten und später '
        'vielleicht eine eigene Familie haben. Mein Leben hier ist manchmal '
        'schwer, aber ich bin froh. Meine Mutter sagt am Telefon: „Du warst '
        'immer stark, Samira. Du schaffst das!“ Ich lese meinen Lebenslauf noch '
        'einmal. Alles ist richtig. Ich schicke die Bewerbung ab und warte. '
        'Vielleicht bekomme ich bald eine Antwort. Ich hoffe es sehr.',
    questions: [
      ReadingChoice(
        question: 'Für welche Stelle schreibt Samira eine Bewerbung?',
        options: ['als Lehrerin', 'als Krankenpflegerin', 'als Ärztin'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Als Kind war Samira sehr schüchtern.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Wo hat Samira ihr Praktikum gemacht?',
        options: [
          'in einer Schule in Sousse',
          'in einem Krankenhaus in Tunis',
          'in einer Praxis in Deutschland',
        ],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Samira ist vor fünf Jahren nach Deutschland gekommen.',
        answer: false,
      ),
    ],
  ),
];
