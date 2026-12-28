import '../../models/reading.dart';

/// نصوص B2 القصيرة (تعليقات، أخبار، قواعد، رسائل… كيف قراءة امتحان B2): مع
/// الـ20 الأوائل في `b2_readings.dart`، نص لكل نهار من الـ98 متاع المستوى
/// (`docs/daily_content_plan.md`). محتوى أصلي، والأسماء والأماكن خيالية.

const b2Reading21 = ReadingPassage(
  id: 'b2-reading-21',
  levelCode: 'B2',
  afterLessonId: 'b2-01-temporal-clauses',
  title: 'Die Fünf-Minuten-Lüge',
  titleTranslation: 'كذبة الخمس دقائق',
  text:
      'Forum „Zeit und Alltag“\n\n'
      'Nele: Sobald meine Schwester schreibt, sie sei „in fünf Minuten da“, koche ich mir einen Kaffee. '
      'Ich weiß ja, dass ich ihn in Ruhe austrinken kann.\n\n'
      'Marek: Solange niemand auf dich wartet, ist das lustig. '
      'Ich leite einen Chor. '
      'Sooft einer zu spät kommt, fangen vierzig Leute noch einmal an.\n\n'
      'Nele: Hast du mit ihm gesprochen?\n\n'
      'Marek: Ja. '
      'Seitdem verspätet er sich nicht mehr, denn ich habe ihm eine andere Uhrzeit genannt. '
      'Alle singen ab sieben, er glaubt, es gehe um Viertel vor sieben los. '
      'Bitte verratet ihn nicht!',
  questions: [
    ReadingChoice(
      question: 'Was macht Nele, wenn ihre Schwester sich ankündigt?',
      options: [
        'Sie geht ihr entgegen.',
        'Sie nimmt sich noch Zeit für sich.',
        'Sie beschwert sich bei ihr.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie hat Marek sein Problem gelöst?',
      options: [
        'Er hat den Sänger ausgeschlossen.',
        'Er beginnt die Probe später.',
        'Er hat dem Sänger eine frühere Zeit gesagt.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Der Sänger weiß, dass die anderen später kommen sollen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Marek hält Unpünktlichkeit in einer Gruppe für ein größeres Problem.',
      answer: true,
    ),
  ],
);

const b2Reading22 = ReadingPassage(
  id: 'b2-reading-22',
  levelCode: 'B2',
  afterLessonId: 'b2-01-temporal-clauses',
  title: 'Zwei Wochen ohne Kalender',
  titleTranslation: 'أسبوعان بلا تقويم',
  text:
      'Unsere Reporterin Greta Lohse hat zwei Wochen lang keinen Termin aufgeschrieben. '
      '„Anfangs war ich hektisch wie nie“, erzählt sie. '
      '„Zeitgleich klingelten das Telefon und die Tür, und ich hatte beides vergessen.“\n\n'
      'In der zweiten Woche änderte sich ihr Rhythmus. '
      'Sie schob weniger auf, weil jede Aufgabe sonst verloren gegangen wäre. '
      'Was wirklich wichtig war, behielt sie ohnehin im Kopf.\n\n'
      'Dauerhaft empfiehlt sie den Versuch trotzdem nicht: „Den Geburtstag meiner Tante habe ich verpasst. '
      'Sie spricht vorübergehend nicht mit mir.“ '
      'Geblieben ist ihr eine Regel: Mehr als drei Termine pro Tag trägt sie nicht mehr ein.',
  questions: [
    ReadingChoice(
      question: 'Was passierte in der zweiten Woche?',
      options: [
        'Greta vergaß noch mehr.',
        'Greta erledigte vieles sofort.',
        'Greta kaufte einen neuen Kalender.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welche Folge hatte der Versuch in der Familie?',
      options: [
        'Eine Verwandte ist beleidigt.',
        'Die Tante schenkte ihr einen Kalender.',
        'Alle machten mit.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Greta rät allen, für immer auf den Kalender zu verzichten.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Heute begrenzt sie die Zahl ihrer Termine.',
      answer: true,
    ),
  ],
);

const b2Reading23 = ReadingPassage(
  id: 'b2-reading-23',
  levelCode: 'B2',
  afterLessonId: 'b2-02-causal-clauses',
  title: 'Willkommensgeld für Weidenau',
  titleTranslation: 'مال ترحيب في بلدة فايدناو',
  text:
      'Der kleine Ort Weidenau zahlt jeder Familie, die sich dort niederlässt, zehntausend Euro. '
      'Damit reagiert die Gemeinde auf die Abwanderung der letzten Jahre.\n\n'
      'Die Bedingungen: Die Familie muss mindestens acht Jahre bleiben und ein leeres Haus renovieren. '
      'Neue Häuser am Ortsrand werden nicht unterstützt, zumal im Zentrum einundzwanzig Gebäude leer stehen.\n\n'
      'Bisher sind elf Familien gekommen. '
      '„Das Geld war nicht der Grund“, sagt Pinar Aksoy, die aus einem Ballungsraum hierhergezogen ist. '
      '„Entscheidend war das schnelle Internet, denn mein Mann und ich arbeiten von zu Hause.“ '
      'Der Kindergarten, der schließen sollte, hat inzwischen eine Warteliste.',
  questions: [
    ReadingChoice(
      question: 'Wofür gibt es das Geld?',
      options: [
        'für den Bau neuer Häuser am Rand',
        'für das Renovieren alter Häuser im Ort',
        'für ein neues Geschäft',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was war für Familie Aksoy am wichtigsten?',
      options: [
        'die zehntausend Euro',
        'der Kindergarten',
        'eine gute Internetverbindung',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement:
          'Wer das Geld bekommt, darf nach zwei Jahren wieder wegziehen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Im Kindergarten gibt es heute mehr Anmeldungen als Plätze.',
      answer: true,
    ),
  ],
);

const b2Reading24 = ReadingPassage(
  id: 'b2-reading-24',
  levelCode: 'B2',
  afterLessonId: 'b2-02-causal-clauses',
  title: 'Leserbrief: Bitte kein Museum',
  titleTranslation: 'رسالة قارئ: لا نريد متحفاً',
  text:
      'Zu Ihrem Artikel „Die schönsten Dörfer des Nordens“\n\n'
      'Sehr geehrte Damen und Herren,\n\n'
      'Ihre Fotos sind wunderbar. '
      'Nur ein Detail fehlt: die Menschen. '
      'Ich lebe seit vierundsechzig Jahren in einem dieser Dörfer. '
      'Im Sommer fotografieren Gäste meine Haustür, im Winter brennt in unserer Straße in drei von neunzehn Häusern Licht.\n\n'
      'Die übrigen gehören Leuten aus der Stadt, die zwei Wochen im Jahr kommen. '
      'Die Lebensqualität misst man aber nicht an Blumenkästen, sondern daran, ob man nachts um drei jemanden wecken kann.\n\n'
      'Schreiben Sie doch einmal über Dörfer, die weniger schön sind und in denen noch ein Fußballverein existiert.\n\n'
      'Theda Brinkhoff',
  questions: [
    ReadingChoice(
      question: 'Was kritisiert Frau Brinkhoff an dem Artikel?',
      options: [
        'Die Fotos sind schlecht.',
        'Er zeigt nicht, dass kaum noch jemand dort lebt.',
        'Er nennt den falschen Ort.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum ist es im Winter dunkel?',
      options: [
        'Die Straßenlampen sind kaputt.',
        'Die Bewohner sparen Strom.',
        'Viele Häuser sind nur Ferienhäuser.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement:
          'Für die Schreiberin ist es wichtig, dass Nachbarn helfen können.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement:
          'Sie möchte, dass die Zeitung nur über schöne Dörfer schreibt.',
      answer: false,
    ),
  ],
);

const b2Reading25 = ReadingPassage(
  id: 'b2-reading-25',
  levelCode: 'B2',
  afterLessonId: 'b2-03-concessive-connectors',
  title: 'Neun von zehn Zahnärzten',
  titleTranslation: 'تسعة من عشرة أطباء أسنان',
  text:
      '„Neun von zehn Zahnärzten empfehlen Weißblitz!“ '
      'Der Werbespot läuft jeden Abend. '
      'Eine Leserin wollte wissen, wer diese Zahnärzte sind, und schrieb dem Hersteller.\n\n'
      'Die Antwort kam nach fünf Wochen. '
      'Befragt worden waren tatsächlich zehn Personen, allerdings auf einer Feier der Firma. '
      'Die Frage lautete: „Würden Sie Ihren Patienten empfehlen, sich die Zähne zu putzen?“ '
      'Neun sagten Ja. '
      'Der zehnte war der Fotograf.\n\n'
      'Verboten ist so etwas nicht unbedingt, irreführend jedoch schon. '
      'Eine Verbraucherzentrale hat dem Unternehmen nun geschrieben. '
      'Der neue Slogan heißt: „Weißblitz. '
      'Putzen müssen Sie selbst.“',
  questions: [
    ReadingChoice(
      question: 'Wo wurden die zehn Personen gefragt?',
      options: [
        'in ihren Praxen',
        'auf einem Fest des Herstellers',
        'im Fernsehstudio',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was war an der Frage das Problem?',
      options: [
        'Sie betraf nicht das Produkt.',
        'Sie war zu lang.',
        'Niemand hat sie verstanden.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Alle zehn Personen waren Zahnärzte.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Nach der Kritik hat die Firma ihren Satz geändert.',
      answer: true,
    ),
  ],
);

const b2Reading26 = ReadingPassage(
  id: 'b2-reading-26',
  levelCode: 'B2',
  afterLessonId: 'b2-03-concessive-connectors',
  title: 'Leise verkaufen',
  titleTranslation: 'البيع بهدوء',
  text:
      'Im Schaufenster von Familie Oduya hängt kein einziges Plakat. '
      '„Bei uns wird nicht geschrien“, sagt Joy Oduya, die in Bremen Küchenmesser verkauft.\n\n'
      'Dennoch ist der Laden immer voll. '
      'Das Geheimnis liegt auf einem Tisch neben der Kasse: drei Messer, ein Brett und ein Berg Tomaten. '
      'Wer will, darf schneiden. '
      'Danach diskutieren völlig fremde Leute über Suppen.\n\n'
      'Eine Agentur bot ihr einmal eine große Werbekampagne an. '
      'Joy rechnete nach und lehnte ab. '
      '„Für das Geld bekomme ich achthundert Kilo Tomaten.“ '
      'Am Abend kocht ihr Bruder daraus Soße. '
      'Die wird inzwischen auch verkauft.',
  questions: [
    ReadingChoice(
      question: 'Was macht den Laden besonders?',
      options: [
        'die günstigen Preise',
        'Man kann die Ware dort ausprobieren.',
        'die vielen Plakate',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum hat Joy die Werbekampagne abgelehnt?',
      options: [
        'Sie kannte die Agentur nicht.',
        'Ihr Bruder war dagegen.',
        'Sie wollte das Geld lieber anders ausgeben.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Aus den geschnittenen Tomaten entsteht ein weiteres Produkt.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'In dem Geschäft kommen Kunden kaum miteinander ins Gespräch.',
      answer: false,
    ),
  ],
);

const b2Reading27 = ReadingPassage(
  id: 'b2-reading-27',
  levelCode: 'B2',
  afterLessonId: 'b2-04-adversative-clauses',
  title: 'Tausche Zimmer gegen Einkaufen',
  titleTranslation: 'غرفة مقابل المشتريات',
  text:
      'In Göttingen wohnen dreiundsechzig Studierende bei älteren Menschen. '
      'Miete zahlen sie nicht. '
      'Pro Quadratmeter helfen sie eine Stunde im Monat.\n\n'
      'Herr Lindqvist, 84, war skeptisch: „Ich bin rüstig und brauche keine Pflege.“ '
      'Im Gegensatz zu ihm fand seine Tochter die Idee sofort gut. '
      'Nun wohnt Efe bei ihm, der Physik studiert.\n\n'
      'Die Wertvorstellungen der beiden passen nicht immer zusammen. '
      'Herr Lindqvist frühstückt um sechs, Efe geht um drei ins Bett. '
      '„Manchmal treffen wir uns fast“, sagt Efe. '
      'Dafür löst der eine nun am Computer, was der andere nicht versteht, wohingegen Efe endlich bügeln kann.',
  questions: [
    ReadingChoice(
      question: 'Womit bezahlen die Studierenden?',
      options: [
        'mit Arbeitsstunden',
        'mit einem kleinen Betrag pro Quadratmeter',
        'mit Nachhilfe an der Universität',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was hat Efe gelernt?',
      options: [
        'früh aufzustehen',
        'seine Kleidung zu bügeln',
        'Computer zu reparieren',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Herr Lindqvist war von Anfang an begeistert.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die beiden haben sehr unterschiedliche Tageszeiten.',
      answer: true,
    ),
  ],
);

const b2Reading28 = ReadingPassage(
  id: 'b2-reading-28',
  levelCode: 'B2',
  afterLessonId: 'b2-04-adversative-clauses',
  title: 'Was mit siebzig noch geht',
  titleTranslation: 'ما يمكن في السبعين',
  text:
      'Umfrage: Was hat sich im Ruhestand geändert?\n\n'
      'Irmgard, 71: Früher habe ich vom Reisen geträumt. '
      'Heute hüte ich dreimal pro Woche meine Enkel und träume vom Schlafen.\n\n'
      'Bodo, 69: Ich habe eine Band gegründet. '
      'Wir heißen „Die Zugabe“. '
      'Unser Nachwuchs am Schlagzeug ist zweiundsechzig.\n\n'
      'Safiye, 74: Ich arbeite weiter, zwei Tage in der Bäckerei. '
      'Nicht weil es mir Spaß macht, sondern weil die Rente nicht reicht. '
      'Altersarmut sieht man uns nicht an, wir kämmen uns nämlich.\n\n'
      'Wilfried, 70: Ich habe endlich Schwimmen gelernt. '
      'Mein Lehrer war neunzehn und sehr streng.',
  questions: [
    ReadingChoice(
      question: 'Wer arbeitet aus finanzieller Not?',
      options: ['Irmgard', 'Safiye', 'Wilfried'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was meint Safiye mit ihrem letzten Satz?',
      options: [
        'Man bemerkt ihre Armut von außen nicht.',
        'Sie geht oft zum Friseur.',
        'Alte Menschen sind eitel.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Irmgard hat jetzt viel Zeit zum Reisen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Wilfried konnte früher nicht schwimmen.',
      answer: true,
    ),
  ],
);

const b2Reading29 = ReadingPassage(
  id: 'b2-reading-29',
  levelCode: 'B2',
  afterLessonId: 'b2-05-conditional-clauses',
  title: 'Wer zahlt für das Klavier?',
  titleTranslation: 'من يدفع ثمن البيانو؟',
  text:
      'Frage an unsere Expertin: Ich habe einer Freundin beim Umzug geholfen. '
      'Dabei ist mir ihr altes Klavier die Treppe hinuntergerutscht. '
      'Muss ich zahlen? '
      'Bernd K.\n\n'
      'Dr. '
      'Annika Roos: Sofern Sie nicht grob unvorsichtig waren, haften Sie bei einer Gefälligkeit unter Freunden meistens nicht. '
      'Anders sieht es aus, wenn Sie etwa Alkohol getrunken hatten.\n\n'
      'Viele private Haftpflichtversicherungen übernehmen solche Schäden inzwischen trotzdem, vorausgesetzt, die Klausel steht im Vertrag. '
      'Lesen Sie also das Kleingedruckte.\n\n'
      'Ihre Freundin sollte den Schaden sofort fotografieren. '
      'Und beim nächsten Umzug: Lassen Sie Profis das Klavier tragen, es sei denn, Sie möchten viele Freunde verlieren.',
  questions: [
    ReadingChoice(
      question: 'Wann müsste Bernd auf jeden Fall mit Problemen rechnen?',
      options: [
        'wenn er kein Geld bekommen hat',
        'wenn er sehr unvorsichtig war',
        'wenn das Klavier alt war',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was rät die Expertin der Freundin?',
      options: [
        'einen Anwalt zu suchen',
        'das Klavier zu verkaufen',
        'den Schaden zu dokumentieren',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Manche Versicherungen zahlen auch, wenn man Freunden hilft.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement:
          'Die Expertin findet, dass man ein Klavier selbst tragen sollte.',
      answer: false,
    ),
  ],
);

const b2Reading30 = ReadingPassage(
  id: 'b2-reading-30',
  levelCode: 'B2',
  afterLessonId: 'b2-05-conditional-clauses',
  title: 'Regeln für den Werkzeugverleih',
  titleTranslation: 'قواعد إعارة الأدوات',
  text:
      'Leihladen „Bohrwerk“: So funktioniert es\n\n'
      'Mitglieder dürfen bis zu drei Geräte gleichzeitig ausleihen, höchstens jedoch für zehn Tage. '
      'Angenommen, Sie brauchen ein Gerät länger, rufen Sie uns vor Ablauf an. '
      'Sonst berechnen wir zwei Euro pro Tag.\n\n'
      'Wer ein Gerät schmutzig zurückbringt, reinigt es bitte vor Ort. '
      'Für normale Abnutzung müssen Sie nicht haften, für verlorene Teile schon.\n\n'
      'Maschinen mit rotem Punkt geben wir ausschließlich nach einer kurzen Einführung heraus. '
      'Sie findet samstags um elf Uhr statt und ist kostenlos.\n\n'
      'Die Vertragslaufzeit der Mitgliedschaft beträgt ein Jahr. '
      'Danach endet sie automatisch, eine Kündigung ist nicht nötig.',
  questions: [
    ReadingChoice(
      question: 'Was sollte man tun, wenn man ein Gerät länger braucht?',
      options: [
        'zwei Euro in den Laden bringen',
        'sich rechtzeitig telefonisch melden',
        'ein anderes Gerät zurückgeben',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was gilt für Geräte mit rotem Punkt?',
      options: [
        'Sie kosten extra.',
        'Sie sind defekt.',
        'Man muss vorher etwas lernen.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Wer etwas verliert, muss dafür bezahlen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Mitgliedschaft verlängert sich von selbst.',
      answer: false,
    ),
  ],
);

const b2Reading31 = ReadingPassage(
  id: 'b2-reading-31',
  levelCode: 'B2',
  afterLessonId: 'b2-06-passive-all-tenses',
  title: 'Die Musik im Operationssaal',
  titleTranslation: 'الموسيقى في غرفة العمليات',
  text:
      'Vor einem Eingriff werden Patienten in der Klinik Sonnwald neuerdings gefragt, welche Musik sie hören möchten. '
      'Die Idee stammt von der Pflegerin Oksana Hrytsenko.\n\n'
      'Bei einer Untersuchung wurde festgestellt, dass Kranke, die vor der Narkose Musik gehört hatten, ruhiger waren und weniger Medikamente benötigten. '
      'Gewünscht wird am häufigsten Klassik, dicht gefolgt von Hardrock.\n\n'
      'Nur einmal musste abgelehnt werden: Ein Patient wollte das Lied hören, bei dem seine Freundin ihn verlassen hatte. '
      '„Ihr Blutdruck war dagegen“, erklärte ihm die Ärztin. '
      'Schließlich einigte man sich auf Meeresrauschen. '
      'Der Mann schlief ein, bevor die erste Welle zu Ende war.',
  questions: [
    ReadingChoice(
      question: 'Welche Wirkung hatte die Musik?',
      options: [
        'Die Operationen dauerten kürzer.',
        'Die Patienten brauchten weniger Medikamente.',
        'Die Patienten schliefen länger.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum wurde ein Wunsch abgelehnt?',
      options: [
        'Das Lied war zu laut.',
        'Die Klinik hatte es nicht.',
        'Es regte den Patienten zu sehr auf.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Hardrock wird fast nie gewünscht.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Idee hatte eine Pflegekraft.',
      answer: true,
    ),
  ],
);

const b2Reading32 = ReadingPassage(
  id: 'b2-reading-32',
  levelCode: 'B2',
  afterLessonId: 'b2-06-passive-all-tenses',
  title: 'Befund: gesund, aber einsam',
  titleTranslation: 'النتيجة: سليم لكن وحيد',
  text:
      'In meine Praxis kommt seit drei Jahren jeden Montag Frau Tietze. '
      'Sie wird untersucht, der Befund ist immer gut, und dann erzählt sie zwölf Minuten von ihrem verstorbenen Mann.\n\n'
      'Bezahlt werden mir diese zwölf Minuten nicht. '
      'Früher hat mich das geärgert. '
      'Heute steht montags neben ihrem Namen ein kleines Kreuz im Kalender: keine Eile.\n\n'
      'Letzten Monat fehlte sie. '
      'Ich rief an. '
      'Sie hatte eine Tanzgruppe gefunden. '
      '„Montags geht es jetzt leider nicht mehr“, sagte sie fast entschuldigend.\n\n'
      'Ich habe selten eine Genesung erlebt, über die ich mich mehr gefreut habe. '
      'Und ehrlich gesagt: Der Montag ist seitdem etwas leer.\n\n'
      'Dr. '
      'Falko Reimers, Hausarzt',
  questions: [
    ReadingChoice(
      question: 'Warum kam Frau Tietze eigentlich in die Praxis?',
      options: [
        'Sie hatte chronische Schmerzen.',
        'Sie brauchte Rezepte.',
        'Sie suchte jemanden zum Reden.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Weshalb kommt sie nicht mehr?',
      options: [
        'Sie hat montags etwas anderes vor.',
        'Sie ist umgezogen.',
        'Der Arzt war unfreundlich.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Arzt hat das Gespräch extra berechnet.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Er vermisst die Besuche ein bisschen.',
      answer: true,
    ),
  ],
);

const b2Reading33 = ReadingPassage(
  id: 'b2-reading-33',
  levelCode: 'B2',
  afterLessonId: 'b2-07-sein-zu',
  title: 'Hausordnung im Kletterpark',
  titleTranslation: 'نظام حديقة التسلّق',
  text:
      'Willkommen im Kletterpark Eichhorn! '
      'Für Ihre Sicherheit sind folgende Punkte unbedingt zu beachten:\n\n'
      'Helm und Gurt sind während des gesamten Aufenthalts zu tragen. '
      'Schmuck ist vor dem Klettern abzulegen, lange Haare sind zusammenzubinden.\n\n'
      'Den Anweisungen unserer Trainer ist unverzüglich zu folgen. '
      'Kinder unter zehn Jahren sind von einem Erwachsenen zu beaufsichtigen, der selbst mitklettert.\n\n'
      'Bei Gewitter ist der Park sofort zu verlassen. '
      'Der Eintritt wird in diesem Fall nicht erstattet, Sie erhalten jedoch eine Karte für einen anderen Tag.\n\n'
      'Verlorene Handys sind übrigens selten zu retten: Unter dem dritten Baum fließt ein Bach.',
  questions: [
    ReadingChoice(
      question: 'Was gilt für ein achtjähriges Kind?',
      options: [
        'Es darf nicht klettern.',
        'Ein Erwachsener muss mit ihm klettern.',
        'Es braucht keinen Helm.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was passiert, wenn es donnert und blitzt?',
      options: [
        'Man bekommt sein Geld zurück.',
        'Man wartet unter einem Baum.',
        'Man darf an einem anderen Tag wiederkommen.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Ketten und Ringe darf man beim Klettern nicht tragen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Den Helm braucht man nur auf den hohen Strecken.',
      answer: false,
    ),
  ],
);

const b2Reading34 = ReadingPassage(
  id: 'b2-reading-34',
  levelCode: 'B2',
  afterLessonId: 'b2-07-sein-zu',
  title: 'Der leiseste Alarm der Stadt',
  titleTranslation: 'أهدأ إنذار في المدينة',
  text:
      'Eigentlich sollte es eine gewöhnliche Übung werden. '
      'Um zehn Uhr war das Gebäude der Firma Kordes zu verlassen, und zwar innerhalb von vier Minuten.\n\n'
      'Um zehn Uhr fünf saßen noch neunundzwanzig Angestellte an ihren Schreibtischen. '
      'Sie hatten den Alarm für den neuen Klingelton des Chefs gehalten.\n\n'
      'Der Notausgang im zweiten Stock war zwar offen, dahinter stand aber ein Weihnachtsbaum. '
      'Den Feuerlöscher fand man schließlich als Garderobe benutzt.\n\n'
      '„Fahrlässig“, sagt Brandschützerin Wiebke Thoms, „aber wenigstens ehrlich.“ '
      'Nächsten Monat wird die Übung wiederholt, mit einem lauteren Signal. '
      'Der Termin ist geheim zu halten. '
      'Seit gestern hängt er in der Kantine.',
  questions: [
    ReadingChoice(
      question: 'Warum blieben so viele sitzen?',
      options: [
        'Sie hatten zu viel Arbeit.',
        'Sie erkannten das Signal nicht.',
        'Sie fanden den Ausgang nicht.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was war im zweiten Stock falsch?',
      options: [
        'Die Tür war abgeschlossen.',
        'Es gab keinen Feuerlöscher.',
        'Etwas versperrte den Weg.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die nächste Übung bleibt wirklich geheim.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Frau Thoms ist für den Schutz vor Feuer zuständig.',
      answer: true,
    ),
  ],
);

const b2Reading35 = ReadingPassage(
  id: 'b2-reading-35',
  levelCode: 'B2',
  afterLessonId: 'b2-08-lassen-sich',
  title: 'Der Kühlschrank weiß alles',
  titleTranslation: 'الثلاجة تعرف كل شيء',
  text:
      'Mein neuer Kühlschrank ist vernetzt. '
      'Per Handy lässt sich nachsehen, ob noch Milch da ist. '
      'Leider lässt sich das von allen vier Familienmitgliedern nachsehen.\n\n'
      'Seit zwei Wochen bekomme ich deshalb Nachrichten. '
      '„Papa, wer hat um 23.48 Uhr den Käsekuchen gegessen?“ '
      'Der Sensor in der Tür merkt sich jede Öffnung. '
      'Leugnen ist zwecklos.\n\n'
      'Meine Frau findet das Gerät großartig. '
      'Ich finde, dass Datenschutz auch in der Küche gelten sollte. '
      'In den Einstellungen habe ich lange gesucht, ob sich die Nachtfunktion abschalten lässt. '
      'Das geht. '
      'Allerdings erhalten dann alle eine Meldung: „Papa hat die Nachtfunktion ausgeschaltet.“',
  questions: [
    ReadingChoice(
      question: 'Woher weiß die Familie, wer am Kühlschrank war?',
      options: [
        'Der Nachbar hat es erzählt.',
        'Der Vater hat es zugegeben.',
        'Das Gerät speichert, wann die Tür aufgeht.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was passiert, wenn der Vater die Funktion ausschaltet?',
      options: [
        'Die anderen erfahren davon.',
        'Der Kühlschrank wird warm.',
        'Nichts, niemand merkt es.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Frau möchte den Kühlschrank zurückgeben.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Vater isst nachts heimlich.',
      answer: true,
    ),
  ],
);

const b2Reading36 = ReadingPassage(
  id: 'b2-reading-36',
  levelCode: 'B2',
  afterLessonId: 'b2-08-lassen-sich',
  title: 'Reparieren statt fluchen',
  titleTranslation: 'الإصلاح بدل الشتم',
  text:
      'Tipps von Technikerin Fatou Sané\n\n'
      'Neun von zehn Störungen lassen sich ohne Werkzeug beheben. '
      'Schalten Sie das Gerät aus, warten Sie dreißig Sekunden, schalten Sie es wieder ein. '
      'Klingt banal, hilft fast immer.\n\n'
      'Prüfen Sie dann die Batterien der Fernbedienung. '
      'Sie glauben nicht, wie viele Fernseher deswegen verkauft werden.\n\n'
      'Ändern Sie nie zwei Einstellungen auf einmal, sonst ist nicht feststellbar, welche geholfen hat.\n\n'
      'Schreiben Sie sich Fehlermeldungen wörtlich auf. '
      '„Da stand etwas Englisches“ '
      'ist für uns schwer auswertbar.\n\n'
      'Und schließlich: Wenn etwas riecht oder raucht, ziehen Sie den Stecker und rufen Sie an. '
      'Mut ist hier vermeidbar.',
  questions: [
    ReadingChoice(
      question: 'Warum soll man nur eine Sache auf einmal ändern?',
      options: [
        'Damit man weiß, was gewirkt hat.',
        'Damit das Gerät nicht heiß wird.',
        'Damit es schneller geht.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was soll man bei Rauch tun?',
      options: [
        'das Gerät neu starten',
        'den Strom trennen und Hilfe holen',
        'die Batterien wechseln',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Laut Fatou Sané werden manche Fernseher unnötig ersetzt.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Fehlermeldungen soll man nur ungefähr beschreiben.',
      answer: false,
    ),
  ],
);

const b2Reading37 = ReadingPassage(
  id: 'b2-reading-37',
  levelCode: 'B2',
  afterLessonId: 'b2-09-impersonal-passive',
  title: 'Heute wird rückwärts gefeiert',
  titleTranslation: 'اليوم نحتفل بالمقلوب',
  text:
      'In Obertal wird jedes Jahr im März der Winter verabschiedet, und zwar rückwärts. '
      'Es wird mit dem Aufräumen begonnen und mit der Begrüßung aufgehört.\n\n'
      'Beim Umzug wird rückwärts gegangen, was bei Musikern mit großen Instrumenten für ausgelassene Szenen sorgt. '
      'Gegessen wird zuerst die Nachspeise. '
      'Um Mitternacht wird dann einander „Guten Abend, schön, dass ihr da seid!“ '
      'gewünscht.\n\n'
      'Woher das Brauchtum stammt, weiß niemand genau. '
      'Die beliebteste Erklärung: Ein Bürgermeister las einmal das Programm falsch herum vor und wollte es nicht zugeben. '
      'Seitdem wird in Obertal nichts mehr korrigiert.',
  questions: [
    ReadingChoice(
      question: 'Womit beginnt das Fest?',
      options: ['mit dem Essen', 'mit dem Saubermachen', 'mit der Begrüßung'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie soll der Brauch entstanden sein?',
      options: [
        'durch den Fehler eines Bürgermeisters',
        'durch einen langen Winter',
        'durch eine Wette der Musiker',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Man weiß sicher, woher der Brauch kommt.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Beim Umzug laufen die Leute nicht vorwärts.',
      answer: true,
    ),
  ],
);

const b2Reading38 = ReadingPassage(
  id: 'b2-reading-38',
  levelCode: 'B2',
  afterLessonId: 'b2-09-impersonal-passive',
  title: 'Hinter der Bühne',
  titleTranslation: 'خلف المسرح',
  text:
      'Beim Festival „Klangufer“ '
      'arbeiten zweihundert Helfer. '
      'Drei erzählen.\n\n'
      'Tarek: Ich stehe am Eingang. '
      'Der Andrang ist riesig, trotzdem wird kaum geschimpft. '
      'Nur einmal wollte jemand mit einem Kanu herein.\n\n'
      'Louisa: Ich bringe den Künstlern Wasser. '
      'Vor dem Auftritt wird bei manchen gebetet, bei manchen gegähnt. '
      'Eine berühmte Sängerin strickt.\n\n'
      'Henk: Ich sammle ab vier Uhr früh Müll ein. '
      'Gefunden wurden dieses Jahr: ein Gebiss, sechs Schuhe, alle links, und ein Heiratsantrag auf einer Serviette. '
      'Den habe ich der Veranstalterin gegeben. '
      'Über Lautsprecher wurde die Frau gesucht. '
      'Sie hat Ja gesagt, zwei Tage zu spät.',
  questions: [
    ReadingChoice(
      question: 'Was macht eine berühmte Sängerin vor dem Konzert?',
      options: [
        'Sie betet.',
        'Sie macht eine Handarbeit.',
        'Sie trinkt nur Wasser.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was geschah mit der Serviette?',
      options: [
        'Henk warf sie weg.',
        'Man fand den Besitzer nicht.',
        'Die Nachricht erreichte die richtige Person doch noch.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Am Eingang gibt es ständig Streit.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Henk beginnt seine Arbeit sehr früh.',
      answer: true,
    ),
  ],
);

const b2Reading39 = ReadingPassage(
  id: 'b2-reading-39',
  levelCode: 'B2',
  afterLessonId: 'b2-10-receive-passive',
  title: 'Das Paket bei Nummer sieben',
  titleTranslation: 'الطرد عند رقم سبعة',
  text:
      'Aushang im Treppenhaus\n\n'
      'Liebe Nachbarn,\n\n'
      'ich arbeite von zu Hause und bekomme deshalb jeden Tag eure Pakete ausgehändigt. '
      'Am Dienstag waren es siebzehn. '
      'Mein Flur ist kein Flur mehr, sondern ein Lager.\n\n'
      'Ab nächster Woche gilt: Abgeholt wird zwischen 18 und 19 Uhr. '
      'Wer sein Paket nach drei Tagen noch nicht geholt hat, bekommt es nicht mehr so einfach. '
      'Das Entgelt beträgt dann ein Stück Kuchen, selbst gebacken.\n\n'
      'Dem Herrn aus dem vierten Stock: Ihr Paket tickt. '
      'Ich nehme an, es ist eine Uhr.\n\n'
      'Der Kurier lässt übrigens grüßen. '
      'Wir duzen uns inzwischen.\n\n'
      'Femke Janssen, Wohnung 7',
  questions: [
    ReadingChoice(
      question: 'Warum landen alle Pakete bei Femke?',
      options: [
        'Sie arbeitet bei der Post.',
        'Sie ist tagsüber zu Hause.',
        'Ihr Flur ist besonders groß.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was verlangt sie, wenn jemand zu lange wartet?',
      options: [
        'etwas Gebackenes',
        'zwei Euro',
        'eine schriftliche Entschuldigung',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Man kann die Pakete jederzeit abholen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Femke kennt den Kurier mittlerweile gut.',
      answer: true,
    ),
  ],
);

const b2Reading40 = ReadingPassage(
  id: 'b2-reading-40',
  levelCode: 'B2',
  afterLessonId: 'b2-10-receive-passive',
  title: 'Der Brief, der neun Jahre brauchte',
  titleTranslation: 'الرسالة التي احتاجت تسع سنوات',
  text:
      'Im August bekam Emre Yildiz einen Brief zugestellt, den seine Schulfreundin Alma vor neun Jahren abgeschickt hatte. '
      'Der Umschlag war hinter einen Schrank in der Sortierhalle gerutscht. '
      'Entdeckt wurde er erst beim Umbau.\n\n'
      '„Ich ziehe nach Lissabon. '
      'Wenn du mich besuchen willst, schreib bis Freitag“, stand darin. '
      'Emre hatte damals geglaubt, sie sei ohne Abschied gegangen.\n\n'
      'Er antwortete trotzdem, fast fünfhundert Freitage zu spät. '
      'Alma wohnt inzwischen in Ulm, vierzig Minuten von ihm entfernt.\n\n'
      'Die Post entschuldigte sich und bot an, das Porto zu erstatten: neunundfünfzig Cent. '
      'Emre ließ sich das Geld auszahlen. '
      'Es hängt jetzt gerahmt im Flur.',
  questions: [
    ReadingChoice(
      question: 'Warum kam der Brief so spät?',
      options: [
        'Die Adresse war falsch.',
        'Er lag unbemerkt hinter einem Möbelstück.',
        'Alma hatte keine Briefmarke benutzt.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hatte Emre geglaubt?',
      options: [
        'dass Alma sich nicht verabschiedet hatte',
        'dass Alma ihn besuchen wollte',
        'dass Alma in Ulm lebte',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Emre hat das Geld der Post ausgegeben.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Alma lebt heute nicht mehr in Portugal.',
      answer: true,
    ),
  ],
);

const b2Reading41 = ReadingPassage(
  id: 'b2-reading-41',
  levelCode: 'B2',
  afterLessonId: 'b2-11-konjunktiv-one-present',
  title: 'Die Zeitung der Klasse 8b',
  titleTranslation: 'جريدة الصفّ الثامن',
  text:
      '„Der Schulleiter esse heimlich in der Pizzeria gegenüber.“ '
      'Mit dieser Meldung begann die erste Ausgabe des „Pausenblatts“. '
      'Der Schulleiter nahm es mit Humor. '
      'Er sagte, die Meldung sei richtig, das Wort „heimlich“ '
      'aber nicht: Er sitze immer am Fenster.\n\n'
      'Seither prüft die Redaktion jede Äußerung doppelt. '
      'Chefredakteurin Leyla, 14, erklärt, Glaubwürdigkeit sei wichtiger als eine hohe Auflage. '
      'Die liegt bei hundertzwanzig Stück.\n\n'
      'In der nächsten Nummer solle es um kaputte Toiletten gehen. '
      'Man habe alle elf persönlich getestet, versichert Leyla. '
      'Der Schulleiter wolle sich dazu äußern. '
      'Vermutlich beim Mittagessen.',
  questions: [
    ReadingChoice(
      question: 'Was stimmte an der ersten Meldung nicht?',
      options: [
        'Der Schulleiter war nie dort.',
        'Es war keine Pizzeria.',
        'Er ging nicht heimlich hin.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was ist Leyla am wichtigsten?',
      options: [
        'möglichst viele Leser zu haben',
        'dass man der Zeitung glauben kann',
        'lustige Meldungen zu drucken',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Der Schulleiter hat die Zeitung verboten.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Das nächste Thema ist der Zustand der Toiletten.',
      answer: true,
    ),
  ],
);

const b2Reading42 = ReadingPassage(
  id: 'b2-reading-42',
  levelCode: 'B2',
  afterLessonId: 'b2-11-konjunktiv-one-present',
  title: 'Soll man Kommentare schließen?',
  titleTranslation: 'هل نغلق التعليقات؟',
  text:
      'Drei Meinungen aus unserer Redaktion\n\n'
      'Korrespondentin Vera Holl sagt, sie lese die Kommentare unter ihren Artikeln nicht mehr. '
      'Von hundert seien neunzig Beleidigungen, und die übrigen zehn finde man nicht.\n\n'
      'Redakteur Issa Camara widerspricht. '
      'Gerade aus einem Kommentar habe er seine beste Geschichte: Ein Leser habe berichtet, dass die Brücke in seinem Ort Risse habe. '
      'Die Stadt habe es drei Jahre lang gewusst.\n\n'
      'Volontärin Mia Zech schlägt einen Mittelweg vor. '
      'Wer kommentieren wolle, solle vorher zwei Fragen zum Inhalt beantworten. '
      'Dann werde klar, wer den Artikel überhaupt gelesen habe. '
      'Sie schätzt, es bleibe etwa ein Drittel übrig.',
  questions: [
    ReadingChoice(
      question: 'Warum hält Issa Camara Kommentare für nützlich?',
      options: [
        'Er bekam dadurch einen wichtigen Hinweis.',
        'Sie erhöhen die Auflage.',
        'Er mag lange Diskussionen.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was möchte Mia Zech?',
      options: [
        'Kommentare ganz verbieten',
        'nur Abonnenten kommentieren lassen',
        'prüfen, ob jemand den Text gelesen hat',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Vera Holl findet die meisten Kommentare beleidigend.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Stadt wusste nichts von den Rissen in der Brücke.',
      answer: false,
    ),
  ],
);

const b2Reading43 = ReadingPassage(
  id: 'b2-reading-43',
  levelCode: 'B2',
  afterLessonId: 'b2-12-konjunktiv-one-past',
  title: 'Der Zeuge mit dem Schnabel',
  titleTranslation: 'الشاهد صاحب المنقار',
  text:
      'Vor dem Amtsgericht wurde gestern über den Diebstahl eines Fahrrads verhandelt. '
      'Der Angeklagte sagte, er habe die Straße noch nie betreten.\n\n'
      'Eine Nachbarin berichtete jedoch, ihr Papagei rufe seit jenem Abend ununterbrochen: „Mist, das Schloss!“ '
      'Diesen Satz habe er vorher nicht gekannt. '
      'Der Verteidiger erklärte, ein Vogel habe keine Aussage zu machen.\n\n'
      'Die Richterin fragte daraufhin den Angeklagten, was er zu dem Schloss sagen könne. '
      'Er habe es gar nicht aufbekommen, antwortete dieser, bevor sein Anwalt ihn unterbrechen konnte. '
      'Das Geständnis wurde notiert. '
      'Der Papagei war nicht erschienen, er habe Schnupfen gehabt, hieß es.',
  questions: [
    ReadingChoice(
      question: 'Was behauptete der Angeklagte zuerst?',
      options: [
        'Er habe das Fahrrad gekauft.',
        'Er sei nie in dieser Straße gewesen.',
        'Er kenne den Papagei.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wodurch verriet er sich?',
      options: [
        'durch eine Antwort über das Schloss',
        'durch einen Brief',
        'durch die Aussage seines Anwalts',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Papagei wurde im Saal befragt.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Vogel rief einen Satz, den er früher nicht konnte.',
      answer: true,
    ),
  ],
);

const b2Reading44 = ReadingPassage(
  id: 'b2-reading-44',
  levelCode: 'B2',
  afterLessonId: 'b2-12-konjunktiv-one-past',
  title: 'Freispruch nach elf Jahren',
  titleTranslation: 'براءة بعد إحدى عشرة سنة',
  text:
      'Elf Jahre lang habe er gesagt, er sei unschuldig, erzählt Rolf Mahnke. '
      'Geglaubt habe ihm nur seine Schwester. '
      'Sie habe jede Woche geschrieben und jede Akte gelesen.\n\n'
      'Dabei sei ihr aufgefallen, dass ein Zeuge das Auto als blau beschrieben habe, während es auf den Fotos grün sei. '
      'Der Staatsanwalt habe das damals für unwichtig gehalten. '
      'Ein neuer Gutachter habe dann bewiesen, dass der Zeuge gar keine Farben unterscheiden könne.\n\n'
      'Letzte Woche wurde Mahnke freigesprochen. '
      'Auf die Frage, was er zuerst getan habe, sagte er, er sei barfuß über eine Wiese gegangen. '
      'Wütend sei er nicht mehr. '
      'Dafür habe ihm die Kraft gefehlt.',
  questions: [
    ReadingChoice(
      question: 'Wer entdeckte den Widerspruch in den Akten?',
      options: ['der Staatsanwalt', 'ein Journalist', 'die Schwester'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was stellte sich über den Zeugen heraus?',
      options: [
        'Er konnte Farben nicht erkennen.',
        'Er hatte absichtlich gelogen.',
        'Er war nicht am Tatort.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Mahnke ist heute noch sehr zornig.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Das Auto war auf den Bildern grün.',
      answer: true,
    ),
  ],
);

const b2Reading45 = ReadingPassage(
  id: 'b2-reading-45',
  levelCode: 'B2',
  afterLessonId: 'b2-13-reported-questions',
  title: 'Die Frage nach der Farbe',
  titleTranslation: 'سؤال اللون',
  text:
      'Aus dem Alltag einer Personalerin\n\n'
      'Ich frage Bewerber nicht mehr, wo sie sich in fünf Jahren sehen. '
      'Alle antworten: „Auf Ihrem Stuhl.“ '
      'Früher war das mutig, heute ist es auswendig gelernt.\n\n'
      'Stattdessen frage ich, wann sie zuletzt ihre Meinung geändert haben. '
      'Dann wird es still. '
      'Eine Kandidatin wollte wissen, ob ich das ernst meine. '
      'Danach erzählte sie, warum sie nach neun Jahren als Köchin Informatik gelernt habe.\n\n'
      'Ob jemand belastbar ist, erfahre ich ebenfalls nicht durch Fragen. '
      'Ich bitte darum, mir etwas zu erklären, wovon ich keine Ahnung habe. '
      'Die Köchin erklärte mir Soßen. '
      'Sie bekam die Zusage.',
  questions: [
    ReadingChoice(
      question: 'Warum stellt sie die alte Frage nicht mehr?',
      options: [
        'Sie ist verboten.',
        'Niemand versteht sie.',
        'Die Antworten sind immer gleich.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Wie prüft sie Bewerber heute?',
      options: [
        'mit einem Test am Computer',
        'Sie lässt sich etwas erklären.',
        'Sie ruft frühere Chefs an.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Kandidatin arbeitete früher in einer Küche.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Kandidatin wurde abgelehnt.',
      answer: false,
    ),
  ],
);

const b2Reading46 = ReadingPassage(
  id: 'b2-reading-46',
  levelCode: 'B2',
  afterLessonId: 'b2-13-reported-questions',
  title: 'Probetag mit Hindernissen',
  titleTranslation: 'يوم تجريبي مع عقبات',
  text:
      'Liebe Tilda,\n\n'
      'du wolltest wissen, wie meine Probearbeit gelaufen ist. '
      'Setz dich.\n\n'
      'Zuerst fragte mich eine Dame, ob ich der Neue sei. '
      'Ich nickte. '
      'Sie zeigte mir alles, auch, wo die Tiere schlafen. '
      'Ich fragte mich, wozu ein Steuerbüro Tiere brauche, wollte aber aufgeschlossen wirken.\n\n'
      'Nach zwei Stunden hatte ich drei Kaninchen gewaschen. '
      'Dann wollte jemand wissen, warum ich eine Krawatte trage. '
      'Das Tierheim war im Erdgeschoss. '
      'Das Büro im ersten Stock wartete seit neun.\n\n'
      'Dort fragten sie, ob ich mit schwierigen Situationen umgehen könne. '
      'Ich zeigte auf meine Hose. '
      'Ich fange am Ersten an. '
      'Samstags bin ich jetzt trotzdem bei den Kaninchen.\n\n'
      'Dein Ruben',
  questions: [
    ReadingChoice(
      question: 'Was war Rubens Fehler?',
      options: [
        'Er kam am falschen Tag.',
        'Er war im falschen Stockwerk.',
        'Er hatte die Krawatte vergessen.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie ging der Tag aus?',
      options: [
        'Er bekam die Stelle im Steuerbüro.',
        'Er wurde weggeschickt.',
        'Er arbeitet nur noch im Tierheim.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Ruben hilft jetzt auch freiwillig bei den Tieren.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Er merkte sofort, dass etwas nicht stimmte.',
      answer: false,
    ),
  ],
);

const b2Reading47 = ReadingPassage(
  id: 'b2-reading-47',
  levelCode: 'B2',
  afterLessonId: 'b2-14-reported-substitutes',
  title: 'Im Büro sagt man …',
  titleTranslation: 'يقال في المكتب …',
  text:
      'Am Montag munkelte man in der Buchhaltung, der Chef gehe. '
      'Am Dienstag wusste die Kantine, er wandere nach Kanada aus. '
      'Am Mittwoch sammelte jemand Geld für ein Geschenk.\n\n'
      'Am Donnerstag rief Herr Osterkamp alle zusammen. '
      'Er wolle etwas klarstellen, sagte er. '
      'Er habe am Freitag lediglich seinen Schreibtisch aufgeräumt, weil er eine Maus vermute. '
      'Mehr sei nicht passiert.\n\n'
      'Es folgte ein langes Schweigen. '
      'Dann überreichte ihm die Praktikantin einen Koffer, eine Mütze und einen Reiseführer über Kanada. '
      'Herr Osterkamp war sichtlich gerührt. '
      'Im Mai fliegt er hin, für zwei Wochen.',
  questions: [
    ReadingChoice(
      question: 'Wodurch entstand das Gerücht?',
      options: [
        'Der Chef räumte seinen Tisch auf.',
        'Der Chef erzählte von Kanada.',
        'Die Praktikantin kaufte einen Koffer.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie endet die Geschichte?',
      options: [
        'Herr Osterkamp kündigt.',
        'Er macht Urlaub in Kanada.',
        'Er gibt das Geschenk zurück.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Mitarbeiter hatten Geld gesammelt.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Herr Osterkamp hatte die Maus gefangen.',
      answer: false,
    ),
  ],
);

const b2Reading48 = ReadingPassage(
  id: 'b2-reading-48',
  levelCode: 'B2',
  afterLessonId: 'b2-14-reported-substitutes',
  title: 'Wie man ein Geheimnis behält',
  titleTranslation: 'كيف تحفظ سراً',
  text:
      'Leser fragen, Psychologin Ines Mertz antwortet\n\n'
      'Eine Kollegin hat mir etwas Privates anvertraut. '
      'Nun fragt mich ständig jemand danach. '
      'Soll ich lügen?\n\n'
      'Nein, das müssen Sie nicht. '
      'Sagen Sie ruhig: „Dazu möchte ich nichts sagen.“ '
      'Wer sagt, er wisse von nichts, wird später leicht für unehrlich gehalten.\n\n'
      'Vermeiden Sie auch jede Andeutung. '
      'Ein Satz wie „Wenn du wüsstest!“ '
      'ist schon halb verraten. '
      'Und verschweigen Sie Ihrer Kollegin nicht, dass gefragt wird. '
      'So kann sie selbst entscheiden, ob sie etwas erzählt.\n\n'
      'Klatsch lebt davon, dass jemand antwortet. '
      'Wechseln Sie das Thema. '
      'Das Wetter ist langweilig, aber zuverlässig.',
  questions: [
    ReadingChoice(
      question: 'Was soll die Person den Neugierigen sagen?',
      options: [
        'dass sie nichts weiß',
        'dass sie nicht darüber sprechen will',
        'dass sie später alles erzählt',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was soll sie ihrer Kollegin mitteilen?',
      options: [
        'dass andere sich dafür interessieren',
        'dass sie alles verraten hat',
        'dass sie die Firma verlassen will',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Schon eine kleine Andeutung kann zu viel sein.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Frau Mertz empfiehlt eine Notlüge.',
      answer: false,
    ),
  ],
);

const b2Reading49 = ReadingPassage(
  id: 'b2-reading-49',
  levelCode: 'B2',
  afterLessonId: 'b2-15-citing-sources',
  title: 'Kluge Köpfe schlafen länger?',
  titleTranslation: 'هل ينام الأذكياء أكثر؟',
  text:
      '„Wer lange schläft, ist klüger!“ '
      'So stand es gestern in mehreren Zeitungen. '
      'Wir haben uns die Studie angesehen.\n\n'
      'Laut Angaben der Wissenschaftler wurden neunzehn Studierende befragt, alle aus demselben Wohnheim. '
      'Eine so kleine Stichprobe erlaubt kaum allgemeine Aussagen.\n\n'
      'Außerdem zeigt die Auswertung nur, dass die Langschläfer bessere Noten hatten. '
      'Ob der Schlaf die Ursache war, wurde nicht nachgewiesen. '
      'Vielleicht schlafen gute Studierende einfach ruhiger.\n\n'
      'Der Autorin zufolge war der Titel ohnehin ein Missverständnis. '
      '„Unsere eigentliche Erkenntnis war, dass das Wohnheim zu laut ist“, sagt sie. '
      '„Das hat aber keine Zeitung gedruckt.“',
  questions: [
    ReadingChoice(
      question: 'Was wird an der Studie kritisiert?',
      options: [
        'Sie ist zu alt.',
        'Es nahmen zu wenige Menschen teil.',
        'Sie wurde im Labor gemacht.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was war das eigentliche Ergebnis?',
      options: [
        'Im Wohnheim gibt es zu viel Lärm.',
        'Kluge Menschen schlafen mehr.',
        'Studierende gehen zu spät ins Bett.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Forscher haben bewiesen, dass Schlaf klug macht.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Zeitungen haben ein wichtiges Ergebnis weggelassen.',
      answer: true,
    ),
  ],
);

const b2Reading50 = ReadingPassage(
  id: 'b2-reading-50',
  levelCode: 'B2',
  afterLessonId: 'b2-15-citing-sources',
  title: 'Zählen Sie mit!',
  titleTranslation: 'شاركونا العدّ!',
  text:
      'Aufruf des Instituts für Stadtnatur: Wie viele Igel leben bei uns?\n\n'
      'Für unsere Studie brauchen wir Ihre Hilfe. '
      'Beobachten Sie zwischen dem 1. '
      'und dem 14. '
      'Juni jeden Abend eine halbe Stunde lang Ihren Garten oder Hof und notieren Sie, was Sie sehen.\n\n'
      'Wichtig: Auch null Igel sind eine Angabe! '
      'Im letzten Jahr meldeten sich fast nur Leute, die welche entdeckt hatten. '
      'Die Zahl war deshalb viel zu hoch.\n\n'
      'Bitte füttern Sie die Tiere nicht, sonst verändern Sie das Ergebnis. '
      'Die Auswertung veröffentlichen wir im Herbst. '
      'Unter allen Teilnehmenden verlosen wir ein Fernglas und einen Schlafsack. '
      'Letzterer ist nicht für Igel gedacht.',
  questions: [
    ReadingChoice(
      question: 'Was war im letzten Jahr das Problem?',
      options: [
        'Wer keine Igel sah, meldete sich nicht.',
        'Es gab zu wenige Igel.',
        'Die Leute zählten zu spät am Abend.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was darf man während der Zählung nicht tun?',
      options: ['im Hof stehen', 'Notizen machen', 'den Tieren Futter geben'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Man soll auch schreiben, wenn man kein Tier gesehen hat.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Ergebnisse erscheinen schon im Juni.',
      answer: false,
    ),
  ],
);

const b2Reading51 = ReadingPassage(
  id: 'b2-reading-51',
  levelCode: 'B2',
  afterLessonId: 'b2-16-subjective-sollen-wollen',
  title: 'Der Prinz mit dem Leihwagen',
  titleTranslation: 'الأمير صاحب السيارة المستأجرة',
  text:
      'Er soll aus einer alten Adelsfamilie stammen, drei Schlösser besitzen und Pferde züchten. '
      'So stellte sich „Prinz Leopold“ '
      'in einem Hotel an der Küste vor. '
      'Bezahlen wollte er am Ende der Woche.\n\n'
      'Misstrauisch wurde nur der Koch. '
      'Der Mann habe Fischmesser und Buttermesser verwechselt, sagt er. '
      'Außerdem wolle er in Oxford studiert haben, habe die Stadt aber nach Schottland verlegt.\n\n'
      'Die Polizei fand heraus, dass der Hochstapler eigentlich Uwe heißt und Teppiche verkauft. '
      'Vier Hotels sollen auf seine Masche hereingefallen sein. '
      'Das Hotel hat aus der Sache gelernt: Bezahlt wird jetzt bei der Ankunft, auch von echten Prinzen.',
  questions: [
    ReadingChoice(
      question: 'Wem fiel der Betrüger auf?',
      options: ['der Polizei', 'dem Koch', 'der Chefin des Hotels'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hat sich im Hotel geändert?',
      options: [
        'Gäste zahlen sofort.',
        'Prinzen dürfen nicht mehr kommen.',
        'Es gibt keinen Fisch mehr.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Mann behauptete, in Oxford gewesen zu sein.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Er hatte nur ein einziges Hotel getäuscht.',
      answer: false,
    ),
  ],
);

const b2Reading52 = ReadingPassage(
  id: 'b2-reading-52',
  levelCode: 'B2',
  afterLessonId: 'b2-16-subjective-sollen-wollen',
  title: 'Achtung: falscher Enkel am Telefon',
  titleTranslation: 'انتبهوا: حفيد مزيّف على الهاتف',
  text:
      'Hinweis Ihrer Polizei\n\n'
      'In unserem Stadtteil sollen in den letzten Tagen wieder Betrüger angerufen haben. '
      'Sie wollen Verwandte in Not sein: „Oma, ich hatte einen Unfall und brauche sofort Geld!“\n\n'
      'So schützen Sie sich:\n\n'
      'Fragen Sie nach etwas, was nur Ihre Familie weiß. '
      'Nennen Sie selbst nie einen Namen. '
      'Legen Sie auf und rufen Sie Ihren Verwandten unter der Nummer an, die Sie kennen.\n\n'
      'Übergeben Sie niemals Geld an Fremde, auch wenn diese vertrauenswürdig aussehen.\n\n'
      'Hereinfallen kann jeder. '
      'Schämen Sie sich nicht und erstatten Sie Anzeige. '
      'Frau K., 88, hat es anders gelöst: Sie hielt den Anrufer hin, bis wir da waren.',
  questions: [
    ReadingChoice(
      question: 'Was soll man nach dem Anruf tun?',
      options: [
        'die Nummer des Anrufers wählen',
        'den echten Verwandten selbst anrufen',
        'Geld bereitlegen',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hat Frau K. gemacht?',
      options: [
        'Sie sprach so lange mit dem Mann, bis die Polizei kam.',
        'Sie legte sofort auf.',
        'Sie gab ihm eine kleine Summe.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Man soll dem Anrufer zuerst den Namen des Enkels sagen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Auch wer betrogen wurde, soll zur Polizei gehen.',
      answer: true,
    ),
  ],
);

const b2Reading53 = ReadingPassage(
  id: 'b2-reading-53',
  levelCode: 'B2',
  afterLessonId: 'b2-17-subjective-past',
  title: 'Das Spielzeug aus dem Brunnen',
  titleTranslation: 'اللعبة التي وُجدت في البئر',
  text:
      'Bei einer Ausgrabung in Niederaltau hat ein Team um die Archäologin Dr. '
      'Selma Barth ein kleines Pferd aus Ton gefunden. '
      'Es lag in einem Brunnen und dürfte etwa 1900 Jahre alt sein.\n\n'
      '„Ein Kind muss es verloren haben“, sagt Barth. '
      '„Oder ein Geschwisterkind hat es hineingeworfen, auch das kommt in den besten Familien vor.“ '
      'Ein Bein fehlt. '
      'Es kann schon damals abgebrochen sein, denn jemand hatte versucht, es zu kleben.\n\n'
      'Schwerter und Münzen habe sie viele ausgegraben, erzählt die Forscherin. '
      'Dieser Fund aber habe das ganze Team still werden lassen. '
      'Für das fehlende Bein wird weitergesucht.',
  questions: [
    ReadingChoice(
      question: 'Woraus schließt man, dass das Bein früh abbrach?',
      options: [
        'Es gibt Spuren einer Reparatur.',
        'Man fand es daneben.',
        'Der Ton ist sehr weich.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie reagierte das Team?',
      options: [
        'Es war enttäuscht.',
        'Es war berührt.',
        'Es stritt über das Alter.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Das Pferd wurde in einem Grab entdeckt.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Man weiß nicht sicher, wie das Pferd in den Brunnen kam.',
      answer: true,
    ),
  ],
);

const b2Reading54 = ReadingPassage(
  id: 'b2-reading-54',
  levelCode: 'B2',
  afterLessonId: 'b2-18-future-two',
  title: 'Bis Freitag wird es fertig sein',
  titleTranslation: 'سيكون جاهزاً قبل الجمعة',
  text:
      'Protokoll der Projektgruppe „Radweg“\n\n'
      'Die Vorbereitung ist weitgehend abgeschlossen. '
      'Bis Ende März werden wir alle Schilder bestellt haben. '
      'Der Aufwand ist größer als gedacht, weil der Weg über drei Gemeinden führt.\n\n'
      'Rückschlag: Das Budget reicht nicht für die Brücke. '
      'Herr Alami schlägt vor, dort vorläufig eine Fähre einzusetzen. '
      'Er kenne jemanden mit einem Boot.\n\n'
      'Arbeitsteilung: Frau Kranz koordiniert die Gemeinden, Herr Alami das Boot, Tim den Kaffee.\n\n'
      'Bis zur nächsten Sitzung wird Tim den Schlüssel für den Raum gefunden haben. '
      'Diese Sitzung fand auf dem Parkplatz statt. '
      'Beginn: 18 Uhr, Ende: als es regnete.',
  questions: [
    ReadingChoice(
      question: 'Warum ist die Planung aufwendig?',
      options: [
        'Es fehlen Schilder.',
        'Mehrere Gemeinden sind beteiligt.',
        'Der Raum ist zu klein.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Womit will man das Problem am Fluss lösen?',
      options: [
        'mit einem Boot',
        'mit einer billigeren Brücke',
        'mit einem längeren Weg',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Gruppe konnte nicht in ihren Raum.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Das Geld genügt für alle Pläne.',
      answer: false,
    ),
  ],
);

const b2Reading55 = ReadingPassage(
  id: 'b2-reading-55',
  levelCode: 'B2',
  afterLessonId: 'b2-18-future-two',
  title: 'Mein Plan für ein leichteres Leben',
  titleTranslation: 'خطتي لحياة أخفّ',
  text:
      'Januar: In zwölf Monaten werde ich jeden Schrank geleert haben. '
      'Zeitplan steht, Kartons stehen auch.\n\n'
      'März: Meilenstein erreicht, die Küche ist fertig. '
      'Drei Dosenöffner gefunden und keine einzige Dose.\n\n'
      'Mai: Rückschlag. '
      'Meine Mutter hat gehört, dass ich Platz habe, und mir ihr Sofa geschickt.\n\n'
      'August: Beim Umsetzen des Plans auf Liebesbriefe gestoßen. '
      'Einen Tag gelesen, zwei Tage geweint, nichts weggeworfen.\n\n'
      'November: Ein Mann hat siebzehn Kartons abgeholt. '
      'Zum Schluss fragte er, ob er das Sofa auch haben könne. '
      'Ich hätte ihn fast umarmt.\n\n'
      'Dezember: Die Wohnung wirkt riesig. '
      'Mutter fragt, wo das Sofa sei. '
      'Ich werde es ihr erklärt haben, bevor ihr das lest. '
      'Hoffentlich.',
  questions: [
    ReadingChoice(
      question: 'Was unterbrach die Arbeit im August?',
      options: ['eine Krankheit', 'alte Briefe', 'ein Besuch der Mutter'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wovor hat die Person am Ende etwas Angst?',
      options: [
        'vor der leeren Wohnung',
        'vor dem Gespräch mit der Mutter',
        'vor den vielen Kartons',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Das Sofa steht noch in der Wohnung.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Briefe hat die Person behalten.',
      answer: true,
    ),
  ],
);

const b2Reading56 = ReadingPassage(
  id: 'b2-reading-56',
  levelCode: 'B2',
  afterLessonId: 'b2-19-as-if',
  title: 'Als wäre nichts gewesen',
  titleTranslation: 'كأنّ شيئاً لم يكن',
  text:
      'Meine Katze kann keine Fehler zugeben. '
      'Rutscht sie vom Regal, setzt sie sich hin und putzt sich, als hätte sie genau dort landen wollen.\n\n'
      'Neulich habe ich das im Büro ausprobiert. '
      'Ich stolperte vor der gesamten Abteilung über ein Kabel. '
      'Statt zu erröten, blieb ich auf dem Boden sitzen und betrachtete den Teppich, als ob ich ihn prüfen müsste. '
      'Ein Kollege nickte respektvoll.\n\n'
      'Blickkontakt habe ich vermieden, das macht die Katze auch. '
      'Nach einer Minute stand ich langsam auf und ging. '
      'Seitdem soll ich angeblich für Teppiche zuständig sein. '
      'Gestern kam die erste Anfrage.',
  questions: [
    ReadingChoice(
      question: 'Was macht die Katze, wenn sie fällt?',
      options: [
        'Sie versteckt sich.',
        'Sie tut, als wäre es Absicht.',
        'Sie sucht Hilfe.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welche Folge hatte der Sturz im Büro?',
      options: [
        'Alle lachten laut.',
        'Das Kabel wurde entfernt.',
        'Man hält die Person für eine Teppichfachkraft.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die Person ahmte das Verhalten ihrer Katze nach.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Sie sah den Kollegen lange in die Augen.',
      answer: false,
    ),
  ],
);

const b2Reading57 = ReadingPassage(
  id: 'b2-reading-57',
  levelCode: 'B2',
  afterLessonId: 'b2-19-as-if',
  title: 'Was Hände verraten',
  titleTranslation: 'ما تكشفه الأيدي',
  text:
      'Schauspiellehrer Nikolai Brandl im Kurzinterview\n\n'
      'Woran erkennt man, dass sich jemand verstellt?\n\n'
      'Selten am Gesicht. '
      'Ihre Mimik kontrollieren die meisten recht gut. '
      'Aber die Hände! '
      'Wer so tut, als wäre er entspannt, weiß plötzlich nicht mehr, wohin damit.\n\n'
      'Hilft Übung?\n\n'
      'Ja. '
      'Meine Schüler sollen eine Tasse Tee trinken, als hätten sie gerade im Lotto gewonnen und dürften es niemandem sagen. '
      'Danach verstehen sie, was Haltung bedeutet.\n\n'
      'Und Sie selbst? '
      'Merkt man Ihnen etwas an?\n\n'
      'Meine Tochter merkt alles. '
      'Wenn ich zögere, bevor ich ihr Bild lobe, malt sie ein neues. '
      'Mittlerweile haben wir vierhundert.',
  questions: [
    ReadingChoice(
      question: 'Was verrät laut Brandl am meisten?',
      options: ['die Stimme', 'der Mund', 'die Hände'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Wozu dient die Übung mit dem Tee?',
      options: [
        'Man soll ein Gefühl verbergen.',
        'Man soll langsamer trinken.',
        'Man soll laut lachen.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Tochter spürt, wenn dem Vater ein Bild nicht gefällt.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Brandl findet, dass die meisten ihr Gesicht nicht kontrollieren können.',
      answer: false,
    ),
  ],
);

const b2Reading58 = ReadingPassage(
  id: 'b2-reading-58',
  levelCode: 'B2',
  afterLessonId: 'b2-20-unreal-consequence',
  title: 'Beinahe auf dem Gipfel',
  titleTranslation: 'كدنا نبلغ القمّة',
  text:
      'Hätte Jonas nicht seine Brille verloren, wären wir oben angekommen. '
      'So aber saßen wir auf 2900 Metern und suchten.\n\n'
      'Die Ausrüstung war gut, der Proviant reichlich, das Wetter perfekt. '
      'Beinahe hätte ich gesagt: Geh ohne Brille weiter. '
      'Aber vor uns lag die schmale Stelle über der Schlucht, und Jonas hielt mich für einen Felsen.\n\n'
      'Also kehrten wir um. '
      'Zwei Stunden später löste sich genau oberhalb jener Stelle eine Lawine. '
      'Wir hörten sie nur.\n\n'
      'Die Brille fanden wir am Abend. '
      'Sie steckte in seiner Mütze. '
      'Jonas hat sie einrahmen lassen, und kein Bergsteiger, den ich kenne, würde darüber lachen.',
  questions: [
    ReadingChoice(
      question: 'Warum gingen die beiden nicht weiter?',
      options: [
        'Das Essen war aus.',
        'Jonas sah zu schlecht.',
        'Das Wetter wurde schlecht.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum ist die Brille heute so wertvoll?',
      options: [
        'Sie war sehr teuer.',
        'Weil sie fehlte, blieben beide wohl am Leben.',
        'Sie gehörte einem berühmten Bergsteiger.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Brille war in die Schlucht gefallen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement:
          'Die Lawine kam an der Stelle herunter, die sie überqueren wollten.',
      answer: true,
    ),
  ],
);

const b2Reading59 = ReadingPassage(
  id: 'b2-reading-59',
  levelCode: 'B2',
  afterLessonId: 'b2-20-unreal-consequence',
  title: 'Gerettet von einer Ente',
  titleTranslation: 'أنقذتهم بطّة',
  text:
      'Fast wäre der Sonntagsausflug von Familie Petrow böse ausgegangen. '
      'Ihr Schlauchboot trieb gegen 15 Uhr in die starke Strömung hinter der Brücke. '
      'Die Paddel hatten sie beim Picknick vergessen.\n\n'
      'Eine Spaziergängerin wurde aufmerksam, weil eine Ente ungewöhnlich laut schrie. '
      'Hätte das Tier nicht solchen Lärm gemacht, hätte sie nicht zum Fluss geschaut.\n\n'
      'Die Bergung gelang zwei Anglern mit einem Seil. '
      'Verletzt wurde niemand. '
      'Der achtjährige Sohn bestand darauf, sich bei der Ente zu bedanken. '
      'Diese war jedoch beinahe ebenso schnell verschwunden wie das restliche Brot im Boot.',
  questions: [
    ReadingChoice(
      question: 'Was fehlte der Familie im Boot?',
      options: ['die Schwimmwesten', 'die Paddel', 'das Brot'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wer zog das Boot an Land?',
      options: [
        'die Spaziergängerin',
        'die Feuerwehr',
        'zwei Männer, die gerade angelten',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Ohne die Ente hätte die Frau das Boot nicht bemerkt.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Der Sohn hatte sich verletzt.', answer: false),
  ],
);

const b2Reading60 = ReadingPassage(
  id: 'b2-reading-60',
  levelCode: 'B2',
  afterLessonId: 'b2-21-nominal-causal',
  title: 'Warum die Brezel teurer wird',
  titleTranslation: 'لماذا يغلو ثمن البريتسل',
  text:
      'Fragen an Bäckermeisterin Rosl Huber\n\n'
      'Eine Brezel kostet bei Ihnen jetzt 1,40 Euro. '
      'Warum?\n\n'
      'Wegen des Anstiegs der Strompreise. '
      'Mein Ofen kennt keinen Feierabend. '
      'Dazu kommen Butter und Löhne. '
      'Infolge der Inflation müssen auch meine Leute mehr verdienen, sonst backen sie bald woanders.\n\n'
      'Ist die Nachfrage gesunken?\n\n'
      'Kaum. '
      'Der Umsatz ist sogar leicht gestiegen, der Gewinn dagegen nicht. '
      'Das verwechseln viele.\n\n'
      'Und die Konkurrenz im Supermarkt?\n\n'
      'Die verkauft drei Stück für einen Euro. '
      'Ich habe eine probiert und danach aus Mitleid eine meiner eigenen gegessen.\n\n'
      'Wird es nächstes Jahr noch teurer?\n\n'
      'Fragen Sie meinen Ofen.',
  questions: [
    ReadingChoice(
      question: 'Warum bezahlt Frau Huber höhere Löhne?',
      options: [
        'Sie möchte ihre Mitarbeiter behalten.',
        'Der Umsatz hat sich verdoppelt.',
        'Es gibt ein neues Gesetz.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was sagt sie über Umsatz und Gewinn?',
      options: [
        'Beide sind gesunken.',
        'Sie verkauft mehr, verdient aber nicht mehr.',
        'Beide sind gleich gestiegen.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Seit der Erhöhung kommen viel weniger Kunden.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Brezeln aus dem Supermarkt schmecken ihr nicht.',
      answer: true,
    ),
  ],
);

const b2Reading61 = ReadingPassage(
  id: 'b2-reading-61',
  levelCode: 'B2',
  afterLessonId: 'b2-22-nominal-temporal',
  title: 'Der Bürgermeister räumt sein Büro',
  titleTranslation: 'رئيس البلدية يخلي مكتبه',
  text:
      'Nach vierundzwanzig Jahren im Amt hat Hubert Zangl gestern seinen Rücktritt erklärt. '
      'Bei seinem Amtsantritt war er mit achtundzwanzig der jüngste Bürgermeister des Landes gewesen.\n\n'
      'Vor der Übergabe an seine Nachfolgerin Deniz Aydin führte er sie durch das Rathaus. '
      '„Diese Tür klemmt seit meiner Ernennung“, sagte er. '
      '„Ich habe während der gesamten Amtszeit versucht, sie reparieren zu lassen.“\n\n'
      'Aydin zog einen Schraubenzieher aus der Tasche. '
      'Nach zwei Minuten ging die Tür auf. '
      'Dahinter lag ein Besprechungsraum, den niemand kannte, mit Kaffeegeschirr von 1987.\n\n'
      'Zangl will nun Bienen züchten. '
      'Seine Laufbahn in der Politik sei beendet, versicherte er. '
      'Den Schraubenzieher bekam er geschenkt.',
  questions: [
    ReadingChoice(
      question: 'Was erfuhr man über die Tür?',
      options: [
        'Sie war all die Jahre kaputt.',
        'Sie führte auf die Straße.',
        'Zangl hatte den Schlüssel verloren.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was hat Zangl künftig vor?',
      options: [
        'wieder zu kandidieren',
        'sich um Bienen zu kümmern',
        'im Rathaus zu helfen',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die neue Bürgermeisterin öffnete die Tür selbst.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Zangl war beim Beginn seiner Amtszeit schon über vierzig.',
      answer: false,
    ),
  ],
);

const b2Reading62 = ReadingPassage(
  id: 'b2-reading-62',
  levelCode: 'B2',
  afterLessonId: 'b2-22-nominal-temporal',
  title: 'Aus dem Schuppen in die Welt',
  titleTranslation: 'من الكوخ إلى العالم',
  text:
      'Kurz nach der Gründung ihrer Firma hatten Ayla und Stig genau zwei Kunden: ihre Mütter. '
      'Die beiden bauten Fahrradanhänger für Hunde. '
      'Heute beschäftigen sie vierundvierzig Leute.\n\n'
      'Vor drei Jahren kam ein Angebot. '
      'Ein Konzern wollte den Betrieb kaufen. '
      'Bis zur Unterschrift fehlten nur noch Minuten, erzählt Ayla. '
      'Dann fragte Stig, was nach der Übernahme aus der Werkstatt werde. '
      '„Die brauchen wir nicht“, lautete die Antwort. '
      'Die beiden standen auf und gingen.\n\n'
      'Vor jeder Beförderung wird bei ihnen übrigens der Bürohund gefragt. '
      'Wen er nicht mag, der bekommt trotzdem eine Chance, aber einen anderen Schreibtisch.',
  questions: [
    ReadingChoice(
      question: 'Warum haben die beiden nicht verkauft?',
      options: [
        'Der Preis war zu niedrig.',
        'Die Werkstatt sollte geschlossen werden.',
        'Ihre Mütter waren dagegen.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was stellt die Firma her?',
      options: [
        'kleine Wagen für Fahrräder',
        'Futter für Hunde',
        'Möbel für Büros',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die ersten Kunden waren Verwandte.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Wen der Hund nicht mag, der wird entlassen.',
      answer: false,
    ),
  ],
);

const b2Reading63 = ReadingPassage(
  id: 'b2-reading-63',
  levelCode: 'B2',
  afterLessonId: 'b2-23-nominal-conditional',
  title: 'Studieren mit einundachtzig',
  titleTranslation: 'الدراسة في الحادية والثمانين',
  text:
      'Bei der Immatrikulation hielt man Margarete Sobek für die Großmutter einer Studentin. '
      '„Nein, ich bin die Neue“, sagte sie. '
      'Das ist fünf Jahre her.\n\n'
      'Ungeachtet mancher Zweifel in ihrer Familie schloss sie ihr Geschichtsstudium fast in der Regelstudienzeit ab. '
      'In ihrer Abschlussarbeit ging es um Schulen in den fünfziger Jahren. '
      '„Praktisch, wenn man dabei war“, sagt sie.\n\n'
      'Im Seminar korrigierte sie einmal den Dozenten. '
      'Das Bild in seinem Buch zeige keineswegs Hamburg, sondern ihre Straße in Lübeck. '
      'Links sehe man ihren Bruder.\n\n'
      'Jetzt möchte sie promovieren. '
      'Bei erfolgreichem Verlauf wäre sie mit sechsundachtzig fertig. '
      '„Älter werde ich sowieso.“',
  questions: [
    ReadingChoice(
      question: 'Was passierte bei der Anmeldung an der Universität?',
      options: [
        'Man lehnte sie ab.',
        'Man verwechselte sie mit der Verwandten einer Studentin.',
        'Sie hatte ihre Papiere vergessen.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Woher wusste sie, dass der Dozent sich irrte?',
      options: [
        'Sie erkannte ihre eigene Straße.',
        'Sie hatte das Buch geschrieben.',
        'Ihr Bruder hatte es ihr erzählt.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Alle in der Familie glaubten sofort an sie.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Sie will an der Universität weitermachen.',
      answer: true,
    ),
  ],
);

const b2Reading64 = ReadingPassage(
  id: 'b2-reading-64',
  levelCode: 'B2',
  afterLessonId: 'b2-24-genitive-prepositions-two',
  title: 'Antrag auf einen Antrag',
  titleTranslation: 'طلب للحصول على طلب',
  text:
      'Anlässlich seines vierzigsten Geburtstags wollte Milan Krause auf der Wiese hinter seinem Haus grillen. '
      'Die Verwaltung schickte ihm auf seine Anfrage drei Vordrucke.\n\n'
      'Angesichts der Frage nach „Art und Menge des Rauchs“ '
      'rief er an. '
      'Man verwies ihn an das Umweltamt, dieses an das Gartenamt. '
      'Mithilfe einer freundlichen Dame fand er schließlich heraus: Für Grillen im Kreis der Familie braucht man gar keine Genehmigung.\n\n'
      'Anstelle einer Entschuldigung erhielt er eine Rechnung über fünfzehn Euro, „Prüfung eines nicht erforderlichen Antrags“. '
      'Milan bezahlte. '
      'Zur Feier lud er das ganze Amt ein. '
      'Neun kamen, zwei brachten Salat mit.',
  questions: [
    ReadingChoice(
      question: 'Was stellte sich am Ende heraus?',
      options: [
        'Grillen ist auf der Wiese verboten.',
        'Er hätte gar nicht fragen müssen.',
        'Er hatte die falsche Adresse.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wofür musste er bezahlen?',
      options: [
        'für den unnötigen Antrag',
        'für den Rauch',
        'für die Nutzung der Wiese',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Milan reagierte mit Humor.', answer: true),
    ReadingTrueFalse(
      statement: 'Das Amt entschuldigte sich schriftlich.',
      answer: false,
    ),
  ],
);

const b2Reading65 = ReadingPassage(
  id: 'b2-reading-65',
  levelCode: 'B2',
  afterLessonId: 'b2-24-genitive-prepositions-two',
  title: 'Bitte in einfachen Worten',
  titleTranslation: 'بكلمات بسيطة من فضلكم',
  text:
      'Zugunsten ihrer Bürger will die Stadt Ahrfeld auf komplizierte Amtssprache verzichten. '
      'Anhand von hundert alten Briefen zeigte eine Arbeitsgruppe, was schiefläuft.\n\n'
      'Vorher: „Mangels Vorlage der erforderlichen Unterlagen kann hinsichtlich Ihres Begehrens derzeit keine Entscheidung ergehen.“\n\n'
      'Nachher: „Uns fehlt noch Ihr Mietvertrag. '
      'Bitte schicken Sie ihn, dann entscheiden wir sofort.“\n\n'
      'Seitdem rufen vierzig Prozent weniger Leute an. '
      'Manche Angestellte mussten sich allerdings umgewöhnen. '
      '„Mein erster einfacher Brief kam mir nackt vor“, gibt Herr Pohl aus der Sachbearbeitung zu. '
      'Letzte Woche bekam er zum ersten Mal in dreißig Jahren Post von einem Antragsteller, in der nur ein Wort stand: „Danke.“',
  questions: [
    ReadingChoice(
      question: 'Welche Wirkung haben die neuen Briefe?',
      options: [
        'Die Leute müssen seltener nachfragen.',
        'Es werden mehr Briefe geschrieben.',
        'Entscheidungen dauern länger.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie ging es Herrn Pohl am Anfang?',
      options: [
        'Er war sofort begeistert.',
        'Die neue Sprache war ihm fremd.',
        'Er weigerte sich.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Im Beispiel fehlte der Behörde der Mietvertrag.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Herr Pohl bekam schon oft Dankesbriefe.',
      answer: false,
    ),
  ],
);

const b2Reading66 = ReadingPassage(
  id: 'b2-reading-66',
  levelCode: 'B2',
  afterLessonId: 'b2-25-noun-verb-two',
  title: 'Der Waffelfrieden',
  titleTranslation: 'سلام الوافل',
  text:
      'Zwei Waffelstände, ein Platz: Seit Jahren übten Greta Mühl und Ivo Sander öffentlich Kritik aneinander. '
      'Seine Waffeln seien Pappe, ihre schmeckten nach Seife.\n\n'
      'Als sich die Kunden beschwerten, nahm die Marktleiterin Bezug auf die Platzordnung und drohte, Maßnahmen zu ergreifen. '
      'Beide standen nun unter Druck.\n\n'
      'Man traf sich auf neutralem Boden, bei Pommes. '
      'Greta brachte zur Sprache, was sie wirklich ärgerte: Ivo hatte sie vor elf Jahren nicht gegrüßt. '
      'Er hatte seine Brille nicht aufgehabt.\n\n'
      'Die Einigung trat am Samstag in Kraft. '
      'Er bäckt süß, sie salzig. '
      'In Betracht gezogen wird sogar ein gemeinsamer Stand. '
      'Über den Namen wird noch verhandelt.',
  questions: [
    ReadingChoice(
      question: 'Was war der wahre Grund für den Streit?',
      options: [
        'der Geschmack der Waffeln',
        'ein fehlender Gruß',
        'der Preis des Standplatzes',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Worauf haben sich die beiden geeinigt?',
      options: [
        'Einer verlässt den Markt.',
        'Sie wechseln sich jede Woche ab.',
        'Jeder verkauft eine andere Sorte.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Ivo hatte Greta damals absichtlich ignoriert.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Möglicherweise arbeiten sie bald zusammen.',
      answer: true,
    ),
  ],
);

const b2Reading67 = ReadingPassage(
  id: 'b2-reading-67',
  levelCode: 'B2',
  afterLessonId: 'b2-26-extended-participle-one',
  title: 'Das Haus, das niemand will',
  titleTranslation: 'البيت الذي لا يريده أحد',
  text:
      'Das seit neun Jahren leer stehende Haus in der Gerberstraße soll abgerissen werden. '
      'An seiner Stelle plant ein Investor ein Hotel mit begrüntem Dach.\n\n'
      'Die Anwohner haben eine Bürgerinitiative gegründet. '
      'Sie fordern die Sanierung des 1908 gebauten Hauses und bezahlbare Wohnungen. '
      '„Bei der herrschenden Wohnungsnot brauchen wir keine Hotelbetten“, sagt Sprecherin Jale Demirci.\n\n'
      'Der Investor nennt die Pläne der Gruppe unrealistisch. '
      'Allein der im Keller entdeckte Schimmel koste ein Vermögen.\n\n'
      'Überraschend meldete sich gestern eine dritte Stimme: Im Dach nisten geschützte Fledermäuse. '
      'Bis Oktober darf niemand bauen, weder Hotel noch Wohnungen. '
      'Miete zahlen die Tiere nicht.',
  questions: [
    ReadingChoice(
      question: 'Was wünscht sich die Bürgerinitiative?',
      options: [
        'ein Hotel mit Garten',
        'günstige Wohnungen im alten Haus',
        'einen Park',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Weshalb steht das Projekt vorerst still?',
      options: [
        'Das Geld fehlt.',
        'Der Keller ist voll Wasser.',
        'Geschützte Tiere leben im Haus.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Der Investor hält eine Renovierung für zu teuer.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Im Haus wohnen seit neun Jahren Familien.',
      answer: false,
    ),
  ],
);

const b2Reading68 = ReadingPassage(
  id: 'b2-reading-68',
  levelCode: 'B2',
  afterLessonId: 'b2-27-extended-participle-two',
  title: 'Der Hausmeister und das Meisterwerk',
  titleTranslation: 'عامل الصيانة والتحفة الفنية',
  text:
      'Bei der gut besuchten Vernissage der Galerie Nordlicht standen viele Gäste lange vor einem an der Wand lehnenden Besen. '
      '„Ein mutiger Kommentar zur Arbeit“, meinte ein Sammler. '
      'Eine Kunstliebhaberin wollte den Preis wissen.\n\n'
      'Der Besen gehörte dem Hausmeister. '
      'Dieser holte ihn gegen 21 Uhr ab, um eine zerbrochene Vase aufzukehren. '
      'Die im Raum wartenden Gäste applaudierten.\n\n'
      'Die Vase allerdings war tatsächlich ein Ausstellungsstück gewesen. '
      'Die Künstlerin blieb gelassen: Ihre Skulptur heiße „Vergänglichkeit“ '
      'und sei nun endlich fertig.\n\n'
      'Die in einer Schüssel gesammelten Scherben wurden noch am selben Abend verkauft. '
      'Der Besen ist weiterhin im Dienst.',
  questions: [
    ReadingChoice(
      question: 'Was hielten die Gäste für Kunst?',
      options: [
        'ein Werkzeug des Hausmeisters',
        'eine leere Wand',
        'eine Schüssel mit Obst',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie reagierte die Künstlerin auf den Schaden?',
      options: [
        'Sie verlangte Geld.',
        'Sie verließ den Raum.',
        'Sie fand das Werk dadurch vollendet.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die Scherben fanden einen Käufer.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Der Sammler kaufte den Besen.', answer: false),
  ],
);

const b2Reading69 = ReadingPassage(
  id: 'b2-reading-69',
  levelCode: 'B2',
  afterLessonId: 'b2-27-extended-participle-two',
  title: 'Sonntags kostenlos',
  titleTranslation: 'مجاناً يوم الأحد',
  text:
      'Kunsthaus Birkenfeld: Informationen für Besucher\n\n'
      'Unsere neu geordnete Dauerausstellung zeigt achtzig Bilder aus vier Jahrhunderten. '
      'Die im Erdgeschoss ausgestellten Werke dürfen fotografiert werden, jedoch ohne Blitz.\n\n'
      'Jeden ersten Sonntag im Monat ist der Eintritt frei. '
      'An diesen Tagen empfehlen wir allen Ruhe suchenden Gästen einen Besuch nach 16 Uhr.\n\n'
      'Für Kinder liegt an der Kasse ein liebevoll gestaltetes Heft bereit: Darin gilt es, auf den Bildern elf versteckte Hunde zu finden. '
      'Erwachsene dürfen mitspielen. '
      'Der bisherige Rekord liegt bei neun.\n\n'
      'Wegen einer verspäteten Lieferung bleibt der Raum mit abstrakter Malerei bis zum 8. '
      'Mai geschlossen.',
  questions: [
    ReadingChoice(
      question: 'Wann ist es am kostenlosen Sonntag ruhiger?',
      options: ['am Vormittag', 'am späten Nachmittag', 'über Mittag'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was sucht man mit dem Heft?',
      options: [
        'Tiere auf den Gemälden',
        'die Namen der Maler',
        'den Weg zum Ausgang',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Im Erdgeschoss ist Fotografieren mit Blitz erlaubt.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Bis jetzt hat noch niemand alle elf Hunde gefunden.',
      answer: true,
    ),
  ],
);

const b2Reading70 = ReadingPassage(
  id: 'b2-reading-70',
  levelCode: 'B2',
  afterLessonId: 'b2-28-generalizing-relative',
  title: 'Was Opa immer sagte',
  titleTranslation: 'ما كان جدّي يقوله دائماً',
  text:
      '„Wer den ganzen Tag redet, hört nichts Neues.“ '
      'Wer meinen Großvater kannte, kennt auch diesen Satz. '
      'Er war wortkarg und trotzdem voller Sprichwörter.\n\n'
      'Manche hatte er selbst erfunden. '
      '„Wo Rauch ist, da ist Tante Hilde“, zum Beispiel. '
      'Was das bedeutete, begriff nur, wer einmal von ihr zum Essen eingeladen worden war.\n\n'
      'Nach seinem Tod fanden wir ein Heft. '
      'Darin stand alles, was er für weise hielt, sauber nummeriert. '
      'Unter Nummer 200 hatte er notiert: „Wer das hier liest, soll nicht traurig sein, sondern den Zaun streichen.“\n\n'
      'Wir haben beides getan, in dieser Reihenfolge und dann gleichzeitig.',
  questions: [
    ReadingChoice(
      question: 'Was bedeutet der Satz über Tante Hilde?',
      options: [
        'Sie rauchte zu viel.',
        'Sie konnte nicht gut kochen.',
        'Sie erzählte gern.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hatte der Großvater aufgeschrieben?',
      options: ['Rezepte', 'seine Schulden', 'Sätze, die er klug fand'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Der Großvater redete ohne Pause.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Familie hat den Zaun gestrichen.',
      answer: true,
    ),
  ],
);

const b2Reading71 = ReadingPassage(
  id: 'b2-reading-71',
  levelCode: 'B2',
  afterLessonId: 'b2-29-apposition',
  title: 'Fünfzig Tonnen Glück',
  titleTranslation: 'خمسون طناً من السعادة',
  text:
      'Halina Dabrowski, Leiterin der Tafel in Neustadt, erhält den diesjährigen Bürgerpreis. '
      'Mit ihr, einer ehemaligen Lkw-Fahrerin, freuen sich hundertzehn Helfer.\n\n'
      'Die Stiftung „Miteinander“, wichtigster Förderer des Projekts, lobte ihre Ausdauer. '
      'Als der Vorstand eines Supermarkts die Zusammenarbeit ablehnte, parkte sie ihren Lkw drei Tage lang vor dessen Büro. '
      'Am vierten Tag brachte er ihr Kaffee und einen Vertrag.\n\n'
      'Fünfzig Tonnen Lebensmittel verteilt die Gruppe jeden Monat. '
      'Bei der Feier im Rathaus, einem Gebäude mit berühmt schlechter Küche, brachte die Preisträgerin das Büfett selbst mit. '
      'Übrig blieb nichts, so war es schließlich gedacht.',
  questions: [
    ReadingChoice(
      question: 'Wie überzeugte Frau Dabrowski den Supermarkt?',
      options: [
        'Sie schrieb an die Presse.',
        'Sie wartete lange vor dem Büro.',
        'Sie ging zur Polizei.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Welchen Beruf hatte sie früher?',
      options: [
        'Sie fuhr Lastwagen.',
        'Sie leitete einen Supermarkt.',
        'Sie war Köchin.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Eine Stiftung unterstützt die Tafel.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Das Essen für die Feier kam aus der Küche des Rathauses.',
      answer: false,
    ),
  ],
);

const b2Reading72 = ReadingPassage(
  id: 'b2-reading-72',
  levelCode: 'B2',
  afterLessonId: 'b2-30-adjectives-cases',
  title: 'Brief an den Neid',
  titleTranslation: 'رسالة إلى الحسد',
  text:
      'Lieber Neid,\n\n'
      'wir kennen uns seit der zweiten Klasse, als Paula den roten Roller bekam. '
      'Seitdem bist du mir treu.\n\n'
      'Du warst dabei, als mein Bruder befördert wurde und als meine Nachbarin ohne Diät schlank blieb. '
      'Du siehst mir inzwischen sogar ähnlich. '
      'Peinlich ist mir das, und ich schäme mich, wenn du auf Hochzeiten mitkommst.\n\n'
      'Letzte Woche hat mir Paula erzählt, sie sei immer neidisch auf mich gewesen, wegen meiner lauten, chaotischen Familie. '
      'Ich war gerührt und ziemlich sprachlos.\n\n'
      'Vielleicht bist du gar nicht so schlau, wie du tust. '
      'Ich wäre dir dankbar, wenn du in Zukunft vorher anriefst.\n\n'
      'Deine Rike',
  questions: [
    ReadingChoice(
      question: 'Was erfuhr Rike von Paula?',
      options: [
        'dass Paula keinen Roller hatte',
        'dass Paula sie selbst beneidet hatte',
        'dass Paula befördert wurde',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie wirkt das auf Rike?',
      options: [
        'Sie ist empört.',
        'Es ist ihr gleichgültig.',
        'Sie denkt neu über ihr Gefühl nach.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Rike spricht den Neid wie eine Person an.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Rikes Familie war früher sehr ruhig.',
      answer: false,
    ),
  ],
);

const b2Reading73 = ReadingPassage(
  id: 'b2-reading-73',
  levelCode: 'B2',
  afterLessonId: 'b2-31-prefixes-be-ent-er',
  title: 'Eine Behörde für Ausreden',
  titleTranslation: 'دائرة للأعذار',
  text:
      'In Hintertupfing ist etwas Neues entstanden: ein Büro, in dem man Ausreden erwerben kann. '
      'Für vier Euro erstellt Künstler Balthasar Kern eine persönliche Begründung, mit Stempel.\n\n'
      '„Ich konnte die Mail nicht beantworten, weil mein Nachbar Trompete lernt“ '
      'gehört zu den einfachen Fällen. '
      'Für verpasste Hochzeitstage verlangt er das Doppelte. '
      'Die Bearbeitung dauert zehn Minuten.\n\n'
      'Kern will damit niemanden zum Lügen verführen. '
      '„Wer meine Ausrede liest, lacht, und wer lacht, kann nicht schimpfen. '
      'Das entlastet beide.“\n\n'
      'Dem Finanzamt konnte allerdings auch er nicht entkommen. '
      'Seine eigene Begründung wurde dort zwar gelobt, bewirkt hat sie nichts.',
  questions: [
    ReadingChoice(
      question: 'Was kann man bei Herrn Kern bekommen?',
      options: [
        'Hilfe bei der Steuer',
        'lustige schriftliche Entschuldigungen',
        'Trompetenunterricht',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was möchte er erreichen?',
      options: [
        'dass die Leute weniger verärgert sind',
        'dass mehr gelogen wird',
        'dass Behörden schneller arbeiten',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Nicht alle Ausreden kosten gleich viel.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Das Finanzamt akzeptierte seine Ausrede.',
      answer: false,
    ),
  ],
);

const b2Reading74 = ReadingPassage(
  id: 'b2-reading-74',
  levelCode: 'B2',
  afterLessonId: 'b2-32-prefixes-ver-zer-miss',
  title: 'Verkocht, verlaufen, verliebt',
  titleTranslation: 'طبخ محروق وطريق ضائع وحبّ',
  text:
      'Eigentlich wollte ich Lina zum Essen einladen. '
      'Misslungen ist mir zuerst der Reis, dann das Fleisch. '
      'Gegen sieben sah die Küche aus wie nach einem Sturm.\n\n'
      'Also reservierte ich im Restaurant, verlas mich aber bei der Adresse. '
      'Wir haben uns total verfahren und standen schließlich vor einem Friedhof. '
      '„Interessante Wahl“, sagte Lina.\n\n'
      'Vor Nervosität versprach ich mich und nannte sie „Lena“. '
      'Der Versprecher verschlechterte die Lage deutlich. '
      'Dann zerriss auch noch die Papiertüte mit dem Dessert.\n\n'
      'Wir aßen den Kuchen mit den Händen auf einer Bank. '
      'Das ist sechs Jahre her. '
      'Unseren Hochzeitstag feiern wir immer dort, neben dem Friedhof, mit Reis. '
      'Verkocht, versteht sich.',
  questions: [
    ReadingChoice(
      question: 'Warum kamen sie nicht im Restaurant an?',
      options: [
        'Es war geschlossen.',
        'Er hatte die Adresse falsch gelesen.',
        'Lina wollte lieber nach Hause.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie ging die Beziehung weiter?',
      options: [
        'Sie haben geheiratet.',
        'Sie sahen sich nie wieder.',
        'Sie blieben nur Freunde.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Er sprach Lina mit einem falschen Namen an.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Das Essen zu Hause war hervorragend.',
      answer: false,
    ),
  ],
);

const b2Reading75 = ReadingPassage(
  id: 'b2-reading-75',
  levelCode: 'B2',
  afterLessonId: 'b2-32-prefixes-ver-zer-miss',
  title: 'Weniger ist mehr Text',
  titleTranslation: 'الأقلّ نصّ أكثر',
  text:
      'Schreibtipps von Journalistin Karla Voss\n\n'
      'Verkürzen Sie jeden Satz einmal. '
      'Dann noch einmal. '
      'Was danach zerfällt, war vorher schon schwach.\n\n'
      'Vereinfachung ist keine Verschlechterung. '
      '„Er ging“ '
      'schlägt „Er begab sich zu Fuß auf den Weg“.\n\n'
      'Missachten Sie ruhig die Regeln aus der Schule. '
      'Man darf Wörter wiederholen. '
      'Besser zweimal „Hund“ '
      'als einmal „der treue Vierbeiner“.\n\n'
      'Lesen Sie laut. '
      'Wo Sie sich versprechen, stimmt meistens der Satz nicht, nicht Ihre Zunge.\n\n'
      'Zerreißen Sie Texte erst am nächsten Morgen. '
      'Nachts missbraucht die strenge Stimme im Kopf ihre Macht.\n\n'
      'Und rechnen Sie Zeit für Pausen ein. '
      'Diesen Text habe ich um die Hälfte gekürzt. '
      'Die andere Hälfte war übrigens über meinen Hund.',
  questions: [
    ReadingChoice(
      question: 'Was empfiehlt Karla Voss bei Wortwiederholungen?',
      options: [
        'Man soll sie ruhig zulassen.',
        'Man soll sie immer vermeiden.',
        'Man soll Fremdwörter nehmen.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wozu soll man laut lesen?',
      options: [
        'um die Aussprache zu üben',
        'um schlechte Sätze zu finden',
        'um das Publikum zu testen',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Einen Text soll man am besten nachts wegwerfen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Kurze Sätze findet sie besser als umständliche.',
      answer: true,
    ),
  ],
);

const b2Reading76 = ReadingPassage(
  id: 'b2-reading-76',
  levelCode: 'B2',
  afterLessonId: 'b2-33-prefixes-variable',
  title: 'Die Übersetzerin und der Frosch',
  titleTranslation: 'المترجمة والضفدع',
  text:
      'Auf Französisch hat man eine Katze im Hals, auf Deutsch einen Frosch. '
      'Für die Übersetzerin Jeanne Moulin ist das Alltag. '
      '„Der Wortlaut ist selten das Problem“, sagt sie. '
      '„Schwierig sind die Tiere.“\n\n'
      'Kürzlich übersetzte sie einen Krimi, in dem genau dieser Ausdruck wichtig war, denn der Täter hasst Katzen. '
      'Eine Umschreibung hätte die Szene zerstört. '
      'Drei Tage lang blätterte sie Lexika durch.\n\n'
      'Schließlich rief sie den Autor an. '
      'Er überlegte kurz und machte den Täter zum Froschhasser. '
      'Die Dolmetscherin bei der Lesung musste lachen: In ihrer Sprache steckt dort gar kein Tier, sondern ein Kloß.',
  questions: [
    ReadingChoice(
      question: 'Warum konnte Frau Moulin nicht einfach „Frosch“ schreiben?',
      options: [
        'Der Verlag verbot es.',
        'Die Katze war für die Handlung wichtig.',
        'Deutsche kennen den Ausdruck nicht.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie wurde das Problem gelöst?',
      options: [
        'mit einer Erklärung am Rand',
        'Die Szene fiel weg.',
        'Der Autor änderte die Geschichte.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die Übersetzerin suchte mehrere Tage nach einer Lösung.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'In allen Sprachen kommt an dieser Stelle ein Tier vor.',
      answer: false,
    ),
  ],
);

const b2Reading77 = ReadingPassage(
  id: 'b2-reading-77',
  levelCode: 'B2',
  afterLessonId: 'b2-33-prefixes-variable',
  title: 'Zu Hause in drei Sprachen',
  titleTranslation: 'في البيت بثلاث لغات',
  text:
      'Bei uns wird Tamil geschimpft, Deutsch gerechnet und Englisch ferngesehen. '
      'Mehrsprachigkeit klingt nach Klugheit. '
      'Meistens bedeutet sie, dass man in keiner Sprache das Wort für „Schneebesen“ '
      'kennt.\n\n'
      'Als Kind musste ich beim Arzt für meine Mutter dolmetschen. '
      'Einmal ließ ich absichtlich weg, dass Süßigkeiten verboten seien. '
      'Der Arzt sprach dann leider auch den Kalender an der Wand an: Dort hingen Zahnbilder.\n\n'
      'Heute bin ich froh über die ständige Unterbrechung im Kopf. '
      'Witze überfliege ich zuerst auf Deutsch, dann umschreibe ich sie für meine Eltern. '
      'Wenn meine Mutter lacht, obwohl der Witz unübersetzbar ist, weiß ich: Sie lacht über mich.\n\n'
      'Dinesh, 31',
  questions: [
    ReadingChoice(
      question: 'Was hat Dinesh als Kind beim Arzt getan?',
      options: [
        'Er übersetzte nicht alles.',
        'Er weigerte sich zu sprechen.',
        'Er schenkte dem Arzt Süßigkeiten.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie sieht er seine Sprachen heute?',
      options: [
        'Er schämt sich dafür.',
        'Er empfindet sie als Gewinn.',
        'Er möchte nur noch Deutsch sprechen.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Manche Alltagswörter fehlen ihm in allen Sprachen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Seine Mutter versteht jeden deutschen Witz.',
      answer: false,
    ),
  ],
);

const b2Reading78 = ReadingPassage(
  id: 'b2-reading-78',
  levelCode: 'B2',
  afterLessonId: 'b2-34-verbs-prep-two',
  title: 'Ein Dorf ohne Laubbläser',
  titleTranslation: 'قرية بلا نافخات أوراق',
  text:
      'Seit Oktober verzichtet die Gemeinde Lindach auf Laubbläser. '
      'Zum Naturschutz hat das mehr beigetragen als erwartet: Unter den liegen gebliebenen Blättern überwintern Igel und Käfer.\n\n'
      'Auch auf die Menschen wirkt sich die Ruhe aus. '
      '„Man hört plötzlich, worüber die Nachbarn streiten“, sagt Bäcker Nuri Tekin.\n\n'
      'Nicht alle sind begeistert. '
      'Herr Vogt, der über drei solcher Geräte verfügt, neigt zu der Ansicht, Ordnung sei wichtiger als Käfer. '
      'Die Bürgermeisterin schlug ihm einen Rechen vor. '
      'Er befasst sich nun mit der Technik.\n\n'
      'Den Rückgang der Rückenschmerzen im Dorf führt der Arzt übrigens nicht auf das Verbot zurück. '
      'Im Gegenteil: Er hat jetzt mehr Arbeit.',
  questions: [
    ReadingChoice(
      question: 'Welchen Vorteil hat das Verbot für Tiere?',
      options: [
        'Sie bekommen mehr Futter.',
        'Sie finden im Laub Schutz.',
        'Sie werden nicht mehr gejagt.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was erfährt man über Rückenschmerzen?',
      options: [
        'Sie kommen jetzt häufiger vor.',
        'Sie sind verschwunden.',
        'Sie entstehen durch den Lärm.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Herr Vogt besitzt mehrere Laubbläser.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Alle Bewohner sind mit der Entscheidung zufrieden.',
      answer: false,
    ),
  ],
);

const b2Reading79 = ReadingPassage(
  id: 'b2-reading-79',
  levelCode: 'B2',
  afterLessonId: 'b2-35-reflexive-dative',
  title: 'Der Mann mit den Eselsbrücken',
  titleTranslation: 'رجل حيل الحفظ',
  text:
      'Willi Hasse kann sich vierhundert Namen merken, aber nicht, wo sein Auto steht. '
      'Der Gedächtnistrainer besucht Schulen und Altenheime.\n\n'
      '„Vergesslichkeit ist meistens fehlende Konzentration“, sagt er. '
      'Wer sich etwas einprägen wolle, solle sich ein verrücktes Bild ausdenken. '
      'Eine Frau Baumgarten stelle er sich mit Äpfeln an den Ohren vor. '
      'Das dürfe man ihr nur nicht erzählen.\n\n'
      'Im Altenheim lernen die Bewohner voneinander. '
      'Eine Dame hat sich vorgenommen, jede Woche ein Gedicht zu lernen. '
      'Mit siebenundneunzig kennt sie inzwischen achtzig.\n\n'
      'Und das Auto? '
      'Dafür hat Hasse keine Eselsbrücke, sondern eine Frau. '
      'Sie weigert sich allerdings seit Kurzem.',
  questions: [
    ReadingChoice(
      question: 'Wie merkt sich Willi Hasse Namen?',
      options: [
        'Er schreibt sie auf.',
        'Er wiederholt sie laut.',
        'Er denkt sich seltsame Bilder aus.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was vergisst er selbst oft?',
      options: ['wo er geparkt hat', 'die Namen der Schüler', 'seine Termine'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Eine alte Bewohnerin lernt regelmäßig Gedichte.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Seine Frau hilft ihm noch immer gern beim Suchen.',
      answer: false,
    ),
  ],
);

const b2Reading80 = ReadingPassage(
  id: 'b2-reading-80',
  levelCode: 'B2',
  afterLessonId: 'b2-36-functions-of-es',
  title: 'Es knistert über dem Feld',
  titleTranslation: 'طقطقة فوق الحقل',
  text:
      'Es war so schwül, dass die Kühe seufzten. '
      'Gegen sechs begann es im Westen zu donnern, und die Luftfeuchtigkeit klebte uns die Hemden an den Rücken.\n\n'
      '„Es gibt keinen Regen“, sagte mein Onkel, der seit fünfzig Jahren das Wetter vorhersagt. '
      'Seine Vorhersage beruht auf seinem linken Knie.\n\n'
      'In der Dämmerung kam der Wetterumschwung. '
      'Es hagelte Körner, groß wie Walnüsse. '
      'Wir rannten in die Scheune, der Onkel zuletzt, denn er wollte nicht rennen, wo es doch gar nicht regnete.\n\n'
      '„Hagel“, erklärte er später mit einer Beule auf der Stirn, „ist kein Regen.“ '
      'Es half nichts, ihm zu widersprechen. '
      'Rein sprachlich hatte er recht.',
  questions: [
    ReadingChoice(
      question: 'Worauf verlässt sich der Onkel beim Wetter?',
      options: ['auf das Radio', 'auf sein Knie', 'auf die Kühe'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum lief der Onkel nicht schnell?',
      options: [
        'Er war zu müde.',
        'Er suchte die Kühe.',
        'Er wollte seinen Irrtum nicht zugeben.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Der Onkel wurde vom Hagel getroffen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'An dem Abend war es kühl und trocken.',
      answer: false,
    ),
  ],
);

const b2Reading81 = ReadingPassage(
  id: 'b2-reading-81',
  levelCode: 'B2',
  afterLessonId: 'b2-37-middle-field',
  title: 'Sieben am Frühstückstisch',
  titleTranslation: 'سبعة حول مائدة الإفطار',
  text:
      'Forum „Familie heute“\n\n'
      'Katrin: Wir sind eine Patchworkfamilie mit fünf Kindern. '
      'Mein Mann hat drei mitgebracht, ich zwei. '
      'An der Kühlschranktür hängt ein Haushaltsplan, den niemand freiwillig liest.\n\n'
      'Samuel: Wie regelt ihr die Rollenverteilung?\n\n'
      'Katrin: Mein Mann kocht, ich repariere. '
      'Seine Mutter hat das anfangs jedem heimlich erklärt, als sei es eine Krankheit.\n\n'
      'Samuel: Ich bin alleinerziehend und beneide euch um das Chaos.\n\n'
      'Katrin: Komm sonntags vorbei, ein achter fällt nicht auf. '
      'Mein Jüngster hat neulich in der Schule gesagt, er habe zwei halbe und zwei ganze Geschwister, macht zusammen drei. '
      'In Mathe hatte er recht. '
      'Geborgen fühlt er sich trotzdem bei vieren.',
  questions: [
    ReadingChoice(
      question: 'Wie teilen Katrin und ihr Mann die Arbeit?',
      options: [
        'Er ist für das Essen zuständig, sie für Reparaturen.',
        'Sie macht alles allein.',
        'Die Kinder kochen.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was bietet Katrin Samuel an?',
      options: [
        'ihren Haushaltsplan',
        'einen Besuch am Wochenende',
        'Hilfe in Mathematik',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Samuel lebt mit einer neuen Partnerin zusammen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Schwiegermutter fand die Aufteilung zuerst seltsam.',
      answer: true,
    ),
  ],
);

const b2Reading82 = ReadingPassage(
  id: 'b2-reading-82',
  levelCode: 'B2',
  afterLessonId: 'b2-38-after-field',
  title: 'Die schlechteste Mannschaft der Liga',
  titleTranslation: 'أسوأ فريق في الدوري',
  text:
      'Seit drei Jahren hat der FC Moosbach kein Spiel gewonnen, und trotzdem kommen zu jedem Heimspiel mehr Anhänger als zum Tabellenersten.\n\n'
      '„Wir sind jedem Gegner unterlegen, außer beim Singen“, sagt Torwart Pit. '
      'An Ehrgeiz fehle es nicht, eher an Kondition. '
      'Die Hälfte der Mannschaft arbeitet nachts in der Molkerei.\n\n'
      'Letzten Sonntag stand es kurz vor Schluss 0 : 0. '
      'Der Schiedsrichter gab Moosbach einen Elfmeter, der keiner war. '
      'Pit ging hin und sagte es ihm.\n\n'
      'Verloren haben sie 0 : 1, gefeiert wurde bis Mitternacht, gemeinsam mit den Gästen. '
      'Der Verband hat dem Verein jetzt einen Preis für Fairness verliehen. '
      'Es ist der erste Pokal im Schrank.',
  questions: [
    ReadingChoice(
      question: 'Was tat Pit beim Elfmeter?',
      options: [
        'Er schoss ihn daneben.',
        'Er gab zu, dass die Entscheidung falsch war.',
        'Er stritt mit dem Gegner.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wofür bekam der Verein einen Preis?',
      options: [
        'für die meisten Tore',
        'für das beste Publikum',
        'für sein faires Verhalten',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Moosbach hat viele treue Fans.', answer: true),
    ReadingTrueFalse(
      statement: 'Das Spiel am Sonntag endete ohne Tore.',
      answer: false,
    ),
  ],
);

const b2Reading83 = ReadingPassage(
  id: 'b2-reading-83',
  levelCode: 'B2',
  afterLessonId: 'b2-39-negation',
  title: 'Darf man das fragen?',
  titleTranslation: 'هل يجوز هذا السؤال؟',
  text:
      'Leserin Anouk möchte wissen: Ist es unangebracht, nach dem Gehalt zu fragen?\n\n'
      'Unsere Benimm-Expertin antwortet: Keineswegs in jedem Fall. '
      'In Deutschland gilt das Thema zwar noch als Tabu, unter Kollegen kann ein ehrliches Gespräch aber durchaus nützlich sein. '
      'Wer nie darüber spricht, erfährt auch niemals, dass er zu wenig verdient.\n\n'
      'Fragen Sie jedoch nicht beim ersten Treffen und keinesfalls vor anderen. '
      'Beginnen Sie mit Ihrem eigenen Verdienst. '
      'Das nimmt dem Gegenüber die Hemmung.\n\n'
      'Verpönt bleibt hingegen die Frage nach dem Gewicht. '
      'Auch hier gibt es eine Umgangsform, die immer passt: Fragen Sie nirgendwo danach, nicht einmal beim Arzt. '
      'Der hat eine Waage.',
  questions: [
    ReadingChoice(
      question: 'Wie soll man das Thema Gehalt beginnen?',
      options: [
        'vor der ganzen Gruppe',
        'mit einer Entschuldigung',
        'mit Informationen über sich selbst',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Welchen Vorteil hat es, über Geld zu reden?',
      options: [
        'Man merkt, ob man gerecht bezahlt wird.',
        'Man findet leichter Freunde.',
        'Man wirkt erfolgreicher.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement:
          'Die Expertin hält Gespräche über das Gehalt immer für falsch.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Nach dem Gewicht soll man nicht fragen.',
      answer: true,
    ),
  ],
);

const b2Reading84 = ReadingPassage(
  id: 'b2-reading-84',
  levelCode: 'B2',
  afterLessonId: 'b2-40-modal-particles',
  title: 'Moin, sagt der Roboter',
  titleTranslation: 'الروبوت يقول «مُوين»',
  text:
      'Im Krankenhaus von Leer begrüßt seit Kurzem ein Roboter die Patienten, und zwar auf Platt. '
      '„Der spricht halt wie wir“, sagt Patientin Theda Harms. '
      '„Dem erzähl ich sogar vom Blutdruck.“\n\n'
      'Programmiert hat ihn Studentin Yuki Sato, die selbst erst seit vier Jahren Deutsch spricht. '
      'Die Hochsprache sei ihr leichter gefallen, gibt sie zu. '
      '„Bei der Mundart musste ich eben sehr viel Tee trinken.“ '
      'Wochenlang saß sie bei alten Leuten in der Küche und nahm deren Geplauder auf.\n\n'
      'Nur mit dem Tonfall hapert es noch: Der Roboter betont jeden Satz wie eine Frage. '
      'In Ostfriesland stört das niemanden. '
      'Man antwortet ihm einfach mit „Jo“.',
  questions: [
    ReadingChoice(
      question: 'Wie hat Yuki Sato den Dialekt gelernt?',
      options: [
        'an der Universität',
        'bei Besuchen älterer Menschen',
        'mit einem Roboter',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was klappt beim Roboter noch nicht?',
      options: ['die Betonung', 'die Begrüßung', 'der Wortschatz'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Frau Harms fühlt sich mit dem Roboter wohl.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Yuki fand Hochdeutsch schwieriger als den Dialekt.',
      answer: false,
    ),
  ],
);

const b2Reading85 = ReadingPassage(
  id: 'b2-reading-85',
  levelCode: 'B2',
  afterLessonId: 'b2-41-infinitive-perfect-passive',
  title: 'Eine Entschuldigung nach dreißig Jahren',
  titleTranslation: 'اعتذار بعد ثلاثين سنة',
  text:
      'Lieber Konrad,\n\n'
      'ich behaupte seit 1994, dein Fahrrad gestohlen gefunden zu haben, ohne Vorderrad, im Kanal. '
      'In Wahrheit war ich damit gegen den Kiosk gefahren und wollte nicht erwischt worden sein.\n\n'
      'Mein Gewissen meldet sich jedes Mal, wenn ich eine Klingel höre. '
      'Du lebst in einer Stadt voller Radfahrer, ich inzwischen auch. '
      'Es ist unerträglich.\n\n'
      'Ich habe lange gebraucht, um mich zu diesem Brief zu entschließen. '
      'Verzeihung kann man nicht verlangen, aber vielleicht darf ich etwas wiedergutmachen: Vor deiner Haustür steht ein neues Rad. '
      'Rot, wie damals.\n\n'
      'Aufrichtig, dein Ferdi\n\n'
      'PS: Bitte schließ es ab. '
      'In dieser Straße wird geklaut.',
  questions: [
    ReadingChoice(
      question: 'Was war 1994 wirklich passiert?',
      options: [
        'Das Rad wurde gestohlen.',
        'Ferdi hatte einen Unfall damit.',
        'Konrad verlor den Schlüssel.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was macht Ferdi, um die Sache in Ordnung zu bringen?',
      options: [
        'Er schickt Geld.',
        'Er lädt Konrad ein.',
        'Er schenkt ihm ein Fahrrad.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Ferdi hat jahrelang gelogen.', answer: true),
    ReadingTrueFalse(
      statement: 'Ferdi verlangt, dass Konrad ihm verzeiht.',
      answer: false,
    ),
  ],
);

const b2Reading86 = ReadingPassage(
  id: 'b2-reading-86',
  levelCode: 'B2',
  afterLessonId: 'b2-42-haben-zu-brauchen',
  title: 'Vierzehn Stunden Sandsäcke',
  titleTranslation: 'أربع عشرة ساعة من أكياس الرمل',
  text:
      'Als der Fluss stieg, meldeten sich in Rothau über Nacht sechshundert Freiwillige. '
      '„Wir hatten jeden zu evakuieren, der am Ufer wohnt“, berichtet Einsatzleiterin Meike Dorn vom Katastrophenschutz.\n\n'
      'Ausbildung brauchte niemand mitzubringen, nur Handschuhe. '
      'Sanitäter Farid verteilte Pflaster und Suppe, in dieser Reihenfolge.\n\n'
      'Schwierig war nur Herr Ott, 91. '
      'Er habe schon drei Hochwasser überlebt und brauche sich von niemandem retten zu lassen. '
      'Erst als seine Hühner im Boot saßen, stieg auch er ein.\n\n'
      'Am Morgen sank das Wasser. '
      'Neunzehn Keller wurden nass, verletzt wurde keiner. '
      'Die Hühner haben an diesem Tag acht Eier gelegt. '
      'Die Einsatzkräfte bekamen Rührei.',
  questions: [
    ReadingChoice(
      question: 'Warum verließ Herr Ott schließlich sein Haus?',
      options: [
        'Das Wasser stand in der Küche.',
        'Farid überredete ihn.',
        'Seine Tiere waren schon im Boot.',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was mussten Helfer mitbringen?',
      options: ['eine Ausbildung', 'etwas für die Hände', 'eigenes Essen'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Bei dem Hochwasser gab es viele Verletzte.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Mehrere Hundert Menschen halfen mit.',
      answer: true,
    ),
  ],
);

const b2Reading87 = ReadingPassage(
  id: 'b2-reading-87',
  levelCode: 'B2',
  afterLessonId: 'b2-43-comparisons',
  title: 'Der teuerste billige Schirm',
  titleTranslation: 'أغلى مظلّة رخيصة',
  text:
      'Verbrauchertipp: Kaufen Sie weniger, dafür besser\n\n'
      'Mein erster Regenschirm kostete fünf Euro und hielt einen Nachmittag. '
      'In zehn Jahren habe ich siebenundzwanzig solcher Schirme gekauft, macht hundertfünfunddreißig Euro. '
      'Ein hochwertiger wäre erschwinglicher gewesen.\n\n'
      'Je nachdem, wie oft man ein Produkt braucht, lohnt sich ein höherer Preis. '
      'Bei Schuhen, Matratzen und Pfannen zählt Langlebigkeit, bei einem Faschingshut eher nicht.\n\n'
      'Vertrauen Sie nicht jedem Gütesiegel. '
      'Manche verleiht sich der Hersteller selbst. '
      'Fragen Sie lieber, ob es Ersatzteile gibt.\n\n'
      'Den hochwertigen Schirm habe ich mir inzwischen geleistet. '
      'Umso ärgerlicher, dass er seit Dienstag in der Straßenbahn Linie 4 liegt.',
  questions: [
    ReadingChoice(
      question: 'Warum war der billige Schirm eigentlich teuer?',
      options: [
        'Die Reparatur kostete viel.',
        'Man musste ihn ständig neu kaufen.',
        'Er hatte ein falsches Siegel.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Woran erkennt man laut Text gute Ware?',
      options: [
        'Man kann einzelne Teile ersetzen.',
        'Sie trägt mehrere Siegel.',
        'Sie ist immer die teuerste.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Autor hat seinen guten Schirm verloren.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Bei jedem Produkt soll man das teuerste nehmen.',
      answer: false,
    ),
  ],
);

const b2Reading88 = ReadingPassage(
  id: 'b2-reading-88',
  levelCode: 'B2',
  afterLessonId: 'b2-45-modal-clauses',
  title: 'Was steckt in der Erdbeere?',
  titleTranslation: 'ماذا في الفراولة؟',
  text:
      'Ein Becher Erdbeerjoghurt enthält oft nicht mehr als eine halbe Erdbeere. '
      'Den Rest erledigen Farbstoff und Aroma, ohne dass es dem Käufer auffällt.\n\n'
      'Die Klasse 9a aus Fulda hat zwölf Sorten untersucht. '
      'Dadurch, dass die Zutatenliste nach Menge geordnet sein muss, lässt sich viel erkennen: Steht Zucker vor den Früchten, ist mehr davon drin.\n\n'
      'Haltbar machen Joghurt übrigens vor allem Kühlung und Sauberkeit, Konservierungsmittel fanden die Schüler selten.\n\n'
      'Anstatt dass sie nur schimpften, stellten sie eine eigene Sorte her: Joghurt, Erdbeeren, fertig. '
      'Die Farbe war derart blass, dass die Lehrer nach dem Geschmack fragten. '
      '„Erdbeere“, sagten die Schüler. '
      '„So sieht sie aus.“',
  questions: [
    ReadingChoice(
      question: 'Was verrät die Reihenfolge auf der Zutatenliste?',
      options: [
        'den Preis der Zutaten',
        'die Herkunft',
        'wovon am meisten enthalten ist',
      ],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Was wunderte die Lehrer am Joghurt der Schüler?',
      options: [
        'Er war kaum gefärbt.',
        'Er war zu süß.',
        'Er war nicht haltbar.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement:
          'Die Schüler fanden in fast allen Sorten Konservierungsmittel.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'In manchen Bechern ist kaum Obst.',
      answer: true,
    ),
  ],
);

const b2Reading89 = ReadingPassage(
  id: 'b2-reading-89',
  levelCode: 'B2',
  afterLessonId: 'b2-46-nouns-from-adjectives',
  title: 'Socken in der Schwerelosigkeit',
  titleTranslation: 'جوارب بلا وزن',
  text:
      'Kinder fragen eine Astronautin\n\n'
      'Wie schlaft ihr im Weltall?\n\n'
      'Im Schlafsack, an die Wand gebunden. '
      'Sonst wacht man in einer anderen Höhe auf, als man eingeschlafen ist.\n\n'
      'Wird Wäsche gewaschen?\n\n'
      'Nein. '
      'In der Umlaufbahn gibt es keine Waschmaschine. '
      'Die Socken tragen wir eine Woche, dann kommen sie in einen Behälter, der später verglüht. '
      'Manche Sternschnuppe ist also vielleicht eine Socke.\n\n'
      'Was fehlt am meisten?\n\n'
      'Der Wind. '
      'Und Brot, denn Krümel schweben überall hinein. '
      'Wir essen Fladen.\n\n'
      'Und nach der Rückkehr?\n\n'
      'Da habe ich eine Tasse in der Luft losgelassen, weil ich die Schwerkraft vergessen hatte. '
      'Es war die Lieblingstasse meines Mannes.',
  questions: [
    ReadingChoice(
      question: 'Was geschieht mit den alten Socken?',
      options: [
        'Sie werden auf der Erde gewaschen.',
        'Sie verbrennen auf dem Weg nach unten.',
        'Sie bleiben im Satelliten.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum gibt es kein normales Brot?',
      options: [
        'Die Krümel verteilen sich in der Luft.',
        'Es wird zu schnell hart.',
        'Es schmeckt dort nicht.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Zu Hause fiel ihr eine Tasse herunter.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Im Weltall schläft man ohne Befestigung.',
      answer: false,
    ),
  ],
);

const b2Reading90 = ReadingPassage(
  id: 'b2-reading-90',
  levelCode: 'B2',
  afterLessonId: 'b2-47-foreign-suffixes',
  title: 'Zwei Brüder, ein Glas',
  titleTranslation: 'أخوان وكأس واحدة',
  text:
      'Für meinen Bruder Arne ist das Glas halb leer und vermutlich vergiftet. '
      'Ich nenne ihn einen Pessimisten, er nennt sich „gut informiert“.\n\n'
      'Als wir gemeinsam ein Café eröffneten, sorgte ich für Optimismus und Kreativität, er für Versicherungen. '
      'Meine Reaktion auf den ersten Regensommer: Das wird schon! '
      'Seine: ein Zelt, bestellt im Januar.\n\n'
      'Ohne mich gäbe es das Café nicht, ohne ihn gäbe es das Café nicht mehr. '
      'Seine Motivation, sagt Arne, sei die Angst.\n\n'
      'Kürzlich hatten wir das beste Jahr überhaupt. '
      '„Ab jetzt geht es abwärts“, meinte er und lächelte dabei. '
      'So glücklich habe ich ihn selten gesehen.',
  questions: [
    ReadingChoice(
      question: 'Wie half Arne dem Café im Regensommer?',
      options: [
        'Er suchte einen neuen Koch.',
        'Er hatte rechtzeitig ein Zelt besorgt.',
        'Er senkte die Preise.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was denkt der Autor über die Zusammenarbeit?',
      options: [
        'Beide werden gebraucht.',
        'Arne sollte lieber gehen.',
        'Er selbst macht die ganze Arbeit.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Das Café läuft im Moment schlecht.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Arne plant gern für schwierige Zeiten.',
      answer: true,
    ),
  ],
);

const b2Reading91 = ReadingPassage(
  id: 'b2-reading-91',
  levelCode: 'B2',
  afterLessonId: 'b2-48-adjective-suffixes-two',
  title: 'Bitte nicht weitersagen',
  titleTranslation: 'رجاءً لا تخبروا أحداً',
  text:
      'Reisetipp der Woche: der See, dessen Namen wir nicht nennen\n\n'
      'Er ist sehenswert, sein Wasser klar, das Ufer unberührt. '
      'Letztes Jahr stand das in einem Reiseführer unter „Geheimtipp“. '
      'Danach war er überlaufen.\n\n'
      'Die Einheimischen reagierten ideenreich. '
      'Sie drehten zuerst das Schild um. '
      'Wer ihm folgte, erkundete stundenlang ein abwechslungsreiches Gewerbegebiet.\n\n'
      'Inzwischen gibt es eine sinnvollere Lösung: Achtzig Personen pro Tag, Anmeldung per Postkarte. '
      'Handschriftlich! '
      '„Das hält neunzig Prozent ab“, sagt der Förster.\n\n'
      'Empfehlenswert ist übrigens auch das Gewerbegebiet. '
      'In der Kantine der Schraubenfabrik gibt es donnerstags großartige Knödel. '
      'Das sagen Sie bitte ebenfalls niemandem.',
  questions: [
    ReadingChoice(
      question: 'Wodurch kamen plötzlich so viele Besucher?',
      options: [
        'durch einen Hinweis in einem Buch',
        'durch ein neues Schild',
        'durch die gute Kantine',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie wird die Zahl der Gäste jetzt begrenzt?',
      options: [
        'mit hohen Eintrittspreisen',
        'mit einer Anmeldung per Post',
        'mit einem Zaun',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement:
          'Die Bewohner hatten Touristen in die falsche Richtung geschickt.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der Artikel verrät, wie der See heißt.',
      answer: false,
    ),
  ],
);

const b2Reading92 = ReadingPassage(
  id: 'b2-reading-92',
  levelCode: 'B2',
  afterLessonId: 'b2-49-shortening-compounds',
  title: 'Frühstück in zwei Staaten',
  titleTranslation: 'إفطار في دولتين',
  text:
      'Das Haus von Familie Wouters steht genau auf einer Grenze. '
      'Die Küche liegt in Belgien, das Schlafzimmer in den Niederlanden. '
      '„Ich reise jeden Morgen aus, um Kaffee zu trinken“, sagt Els Wouters.\n\n'
      'Früher, vor der Freizügigkeit, war das weniger lustig. '
      'Ihr Großvater musste einmal einem Zollbeamten erklären, warum er Butter vom Tisch ins Bett getragen habe.\n\n'
      'Heute gelten in der EU offene Grenzen, und bezahlt wird in beiden Mitgliedsstaaten mit derselben Währung. '
      'Kompliziert bleibt nur die Müllabfuhr: Zwei Gemeinden, zwei Tonnen, zwei Kalender.\n\n'
      'Zu welchem Land man gehört, entscheidet die Haustür. '
      'Els hat zwei. '
      'Wenn das Finanzamt klingelt, öffnet sie keine davon.',
  questions: [
    ReadingChoice(
      question: 'Was war früher schwierig?',
      options: [
        'Es gab keinen Strom.',
        'Beamte kontrollierten den Transport von Waren.',
        'Man durfte nicht umziehen.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was ist heute noch umständlich?',
      options: [
        'die Entsorgung des Mülls',
        'der Einkauf',
        'der Weg zur Arbeit',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'In den beiden Ländern braucht man verschiedenes Geld.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement:
          'Die Küche und das Schlafzimmer liegen in verschiedenen Ländern.',
      answer: true,
    ),
  ],
);

const b2Reading93 = ReadingPassage(
  id: 'b2-reading-93',
  levelCode: 'B2',
  afterLessonId: 'b2-50-idioms',
  title: 'Tomaten auf den Augen',
  titleTranslation: 'طماطم على العيون',
  text:
      'Mein Gastbruder Lars wollte mir helfen, Deutsch zu lernen, und redete deshalb nur in Redensarten.\n\n'
      'Vor meiner Prüfung sagte er, er drücke mir die Daumen. '
      'Ich hielt ihm meine hin. '
      'Als das Grillfest ins Wasser fiel, suchte ich nach dem Fluss. '
      'Und als seine Mutter meinte, ich hätte wohl Tomaten auf den Augen, ging ich mich waschen.\n\n'
      'Irgendwann hatte ich die Nase voll. '
      'Ich erzählte Lars auf Portugiesisch, er solle „Affen kämmen gehen“. '
      'Er fiel aus allen Wolken und fragte, wo die Affen seien.\n\n'
      'Damit war das Eis gebrochen. '
      'Heute führen wir ein gemeinsames Heft. '
      'Nummer eins: Tomaten. '
      'Nummer zwei: Affen.\n\n'
      'Rafael, Austauschschüler',
  questions: [
    ReadingChoice(
      question: 'Warum hatte Rafael Schwierigkeiten?',
      options: [
        'Lars sprach zu schnell.',
        'Er verstand die Ausdrücke wörtlich.',
        'Er mochte keine Tomaten.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie veränderte sich die Situation?',
      options: [
        'Lars erlebte dasselbe mit einem portugiesischen Ausdruck.',
        'Rafael zog aus.',
        'Die Mutter verbot die Redensarten.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die beiden sammeln jetzt zusammen Ausdrücke.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Das Grillfest fand am Fluss statt.',
      answer: false,
    ),
  ],
);

const b2Reading94 = ReadingPassage(
  id: 'b2-reading-94',
  levelCode: 'B2',
  afterLessonId: 'b2-51-describing-graphs',
  title: 'Der Kuchen in der Grafik',
  titleTranslation: 'الكعكة في الرسم البياني',
  text:
      'Eine Schülerin hat ein Jahr lang gemessen, wie ihre Familie die Zeit am Esstisch verbringt. '
      'Das Kreisdiagramm hängt nun im Rathaus.\n\n'
      'Durchschnittlich sitzen die vier 51 Minuten täglich zusammen. '
      'Den größten Anteil macht das Essen aus, 38 Prozent. '
      'Auf Platz zwei folgt mit 27 Prozent die Frage, wer abräumt.\n\n'
      'Auffällig ist die Zunahme der Gespräche im März. '
      'Damals war der Router kaputt. '
      'Die Redezeit verdoppelte sich, danach schrumpfte sie wieder.\n\n'
      'Seitdem schaltet der Vater jeden Mittwoch das WLAN aus. '
      'Die Statistik veranschauliche einen klaren Zusammenhang, sagt er. '
      'Seine Kinder erstellen gerade eine neue Grafik: „Entwicklung der Beliebtheit unseres Vaters, nur mittwochs“.',
  questions: [
    ReadingChoice(
      question: 'Warum wurde im März mehr gesprochen?',
      options: [
        'Es waren Ferien.',
        'Das Internet funktionierte nicht.',
        'Die Großeltern waren da.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hat der Vater daraus gelernt?',
      options: [
        'Er sorgt einmal pro Woche für eine Pause vom Netz.',
        'Er räumt jetzt selbst ab.',
        'Er kaufte einen neuen Tisch.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Mehr als die Hälfte der Zeit wird gegessen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Den Kindern gefällt die neue Regel nicht besonders.',
      answer: true,
    ),
  ],
);

const b2Reading95 = ReadingPassage(
  id: 'b2-reading-95',
  levelCode: 'B2',
  afterLessonId: 'b2-52-opinion-essay',
  title: 'Fotos von mir? Bitte fragen!',
  titleTranslation: 'صوري؟ اسألوني أولاً!',
  text:
      'Leserbrief von Tom, 13\n\n'
      'Meine Mutter ist zwar keine Influencerin, aber sie postet alles. '
      'Mein erster Zahn, mein erster Topf, meine Zahnspange: Zweihundert Leute haben es gesehen, bevor ich lesen konnte.\n\n'
      'Wenn Erwachsene einwenden, das sei doch süß, ist das kein stichhaltiges Argument. '
      'Privatsphäre haben auch Kinder. '
      'Außerdem warnen sie uns ständig vor Cybermobbing und liefern dann selbst das Material.\n\n'
      'Ich habe mit meiner Mutter einen Vertrag gemacht. '
      'Ohne Erlaubnis kein Bild. '
      'Dafür halte ich meine Bildschirmzeit ein.\n\n'
      'Zur Probe habe ich ein Foto von ihr hochgeladen, morgens, vor dem Kaffee. '
      'Es war vier Minuten online. '
      'Seitdem hält sie sich an die Regel.',
  questions: [
    ReadingChoice(
      question: 'Was ärgert Tom?',
      options: [
        'Seine Mutter veröffentlicht Bilder ohne seine Erlaubnis.',
        'Er darf kein Handy haben.',
        'Seine Freunde mobben ihn.',
      ],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wie überzeugte er seine Mutter endgültig?',
      options: [
        'mit einem langen Brief',
        'mit einem Verbot',
        'mit einem unvorteilhaften Foto von ihr',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Tom verspricht seinerseits, nicht zu lange online zu sein.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Er findet, dass kleine Kinder keine Privatsphäre brauchen.',
      answer: false,
    ),
  ],
);

const b2Reading96 = ReadingPassage(
  id: 'b2-reading-96',
  levelCode: 'B2',
  afterLessonId: 'b2-53-formal-complaint-two',
  title: 'Beschwerde Nummer vierundzwanzig',
  titleTranslation: 'الشكوى رقم أربع وعشرين',
  text:
      'Sehr geehrte Hausverwaltung,\n\n'
      'seit dem 3. '
      'Januar beanstande ich, dass der Aufzug nur nach oben fährt. '
      'Eine Nachbesserung ist bis heute nicht erfolgt.\n\n'
      'Ich wohne im sechsten Stock und bin achtundsiebzig. '
      'Hinauf komme ich also, hinunter nur mit guten Freunden. '
      'Diesen Zustand halte ich für unzumutbar.\n\n'
      'Sollte der Aufzug bis zum 15. '
      'Februar nicht in beide Richtungen fahren, sehe ich mich gezwungen, die Miete zu mindern und rechtliche Schritte einzuleiten. '
      'Meine Nichte ist Rechtsanwältin. '
      'Sie kommt sonntags, falls sie hinaufkommt, was ja funktioniert.\n\n'
      'Zum Beweis lade ich Sie zum Kaffee ein. '
      'Bringen Sie bequeme Schuhe für den Rückweg mit.\n\n'
      'Hochachtungsvoll\n\n'
      'Gertrud Appel',
  questions: [
    ReadingChoice(
      question: 'Was bemängelt Frau Appel?',
      options: [
        'den Lärm im Haus',
        'dass der Aufzug nicht abwärts fährt',
        'die Höhe der Miete',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Womit droht sie?',
      options: [
        'auszuziehen',
        'die Zeitung zu informieren',
        'weniger Miete zu zahlen',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Frau Appel schreibt zum ersten Mal wegen des Problems.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Eine Verwandte könnte ihr juristisch helfen.',
      answer: true,
    ),
  ],
);

const b2Reading97 = ReadingPassage(
  id: 'b2-reading-97',
  levelCode: 'B2',
  afterLessonId: 'b2-54-presentations',
  title: 'Rettung durch Folie sieben',
  titleTranslation: 'الشريحة السابعة أنقذتني',
  text:
      'Mein Vortrag über Marktlücken gliederte sich in drei Teile: Einleitung, Panik, Schluss.\n\n'
      'Nach dem ersten Satz fiel mir eine Stichwortkarte herunter, danach alle anderen. '
      'Das Lampenfieber hatte meine Hände in Flossen verwandelt. '
      'Dreiundneunzig Zuhörer sahen zu.\n\n'
      'Ich klickte einfach weiter. '
      'Auf Folie sieben erschien statt des Diagramms ein Bild meines Hundes mit Sonnenbrille. '
      'Eine Sekunde Stille, dann lachte der ganze Saal. '
      'Plötzlich konnte ich frei sprechen.\n\n'
      'In der Pause kam eine Frau von einem Start-up zu mir. '
      'An meine Zahlen erinnerte sie sich nicht, an den Hund schon. '
      'Sie entwickelt Brillen für Tiere. '
      'Eine echte Marktlücke, wie sie fand. '
      'Der Hund hat jetzt einen Vertrag.',
  questions: [
    ReadingChoice(
      question: 'Was half gegen das Lampenfieber?',
      options: [
        'die Stichwortkarten',
        'ein falsches Bild, über das alle lachten',
        'eine kurze Pause',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum interessierte sich die Frau für den Vortrag?',
      options: [
        'Der Hund passte zu ihrem Geschäft.',
        'Sie brauchte die Zahlen.',
        'Sie suchte eine Assistentin.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Vortrag begann ohne jede Störung.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Hund arbeitet nun für das Start-up.',
      answer: true,
    ),
  ],
);

const b2Reading98 = ReadingPassage(
  id: 'b2-reading-98',
  levelCode: 'B2',
  afterLessonId: 'b2-55-register-summary',
  title: 'Der längste Bildungsweg',
  titleTranslation: 'أطول طريق تعليمي',
  text:
      'Zusammenfassung unseres Podiums „Lernen ohne Ende“\n\n'
      'Auf der Bühne saßen eine Professorin, ein Fliesenleger und eine Schülerin. '
      'Einig war man sich, dass Lernen lebenslang dauert, uneinig, ob das eine Drohung sei.\n\n'
      'Die Professorin sprach gehoben über Allgemeinbildung. '
      'Der Fliesenleger gab ihren Beitrag so wieder: „Man soll neugierig bleiben.“ '
      'Stilistisch sei das kürzer, inhaltlich vollständig, räumte sie ein.\n\n'
      'Er selbst bilde sich jeden Winter fort: Italienisch, Buchführung, zuletzt Ballett. '
      'Fachwissen halte die Fliesen an der Wand, alles andere halte ihn wach.\n\n'
      'Das letzte Wort hatte die Schülerin. '
      'Sie wollte wissen, ob man für lebenslanges Lernen auch lebenslang Ferien bekomme. '
      'Langer Applaus.',
  questions: [
    ReadingChoice(
      question:
          'Wie fand die Professorin die Zusammenfassung des Fliesenlegers?',
      options: ['falsch', 'kurz, aber richtig', 'unhöflich'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum besucht der Fliesenleger Kurse?',
      options: [
        'Sein Chef verlangt es.',
        'Er möchte den Beruf wechseln.',
        'Er möchte geistig lebendig bleiben.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Alle drei sahen im lebenslangen Lernen nur Vorteile.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Schülerin brachte das Publikum zum Klatschen.',
      answer: true,
    ),
  ],
);
