import '../../models/exam.dart';

/// «امتحان تدريبي على شكل ÖSD B2 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const osdB2Exam01 = PracticeExam(
  id: 'osd-b2-01',
  format: ExamFormat.osd,
  levelCode: 'B2',
  number: 1,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 90),
      parts: [
        ReadingPart(
          title: 'Aufgabe 1',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Die Bibliothek der Dinge',
              body: 'Eine Bohrmaschine wird im Laufe ihres Lebens durchschnittlich dreizehn Minuten benutzt. Diese Zahl, deren Herkunft niemand so genau kennt, hat die Grazerin Magdalena Holzer nicht mehr losgelassen. Vor fünf Jahren eröffnete sie in einem ehemaligen Schuhgeschäft einen Laden, in dem man nichts kaufen kann: Gegen einen Jahresbeitrag von sechzig Euro leiht man sich, was man braucht, vom Raclettegerät bis zum Zelt.\n\nDie ersten Monate waren ernüchternd. Die Leute brachten kistenweise Kram vorbei, den sie loswerden wollten, aber kaum jemand lieh etwas aus. „Wir waren eine Müllhalde mit Öffnungszeiten“, erinnert sich Holzer. Erst als sie begann, Spenden abzulehnen, und nur noch annahm, was sie selbst gern benutzt hätte, änderte sich das. Heute zählt der Laden 1.400 Mitglieder.\n\nDass die Geräte beschädigt zurückkommen, passiert seltener als befürchtet. Holzer erklärt das mit der persönlichen Beziehung: Wer an der Theke ein Gespräch führt, geht sorgfältiger mit den Dingen um als jemand, der bei einem anonymen Konzern mietet. Aus diesem Grund hat sie auch das Angebot eines Unternehmens ausgeschlagen, das die Ausleihe über Automaten abwickeln wollte.\n\nVom Beitrag allein lässt sich der Laden freilich nicht betreiben. Die Stadt übernimmt die Miete, vorerst bis Ende des nächsten Jahres. Danach muss neu verhandelt werden. Holzer bleibt gelassen. Sie hat ausrechnen lassen, wie viel Abfall durch den Laden vermieden wird, und legt die Zahlen gern jedem Politiker vor. Dass ihre Idee inzwischen in vier anderen Städten nachgeahmt wird, betrachtet sie nicht als Konkurrenz: „Ideen sind das Einzige, was mehr wird, wenn man es verleiht.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l1',
              question: 'Was brachte Frau Holzer auf ihre Idee?',
              options: [
                'dass Werkzeug sehr teuer ist',
                'dass sie ein leeres Geschäft besaß',
                'wie selten manche Geräte gebraucht werden',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l2',
              question: 'Warum lief der Laden zu Beginn schlecht?',
              options: [
                'Das Angebot war nicht attraktiv genug.',
                'Der Beitrag war zu hoch.',
                'Es gab zu wenige Spenden.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l3',
              question:
                  'Warum gehen die Mitglieder vorsichtig mit den Dingen um?',
              options: [
                'weil die Geräte sehr alt sind',
                'weil sie die Menschen im Laden kennen',
                'weil sie sonst eine Strafe zahlen',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l4',
              question: 'Wie steht es um die Finanzierung?',
              options: [
                'Sie ist nur für begrenzte Zeit gesichert.',
                'Ein Unternehmen bezahlt die Miete.',
                'Der Laden trägt sich selbst.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l5',
              question: 'Wie reagiert Holzer auf Nachahmer?',
              options: [
                'Sie verlangt Geld von ihnen.',
                'Sie macht sich Sorgen.',
                'Sie freut sich darüber.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 2',
          instruction: 'اقرأ النصوص والعناوين. أيّ عنوان يناسب كل نص؟',
          texts: [
            ReadingText(
              heading: 'Überschriften',
              body: 'a Schüler retten Buslinie\nb Gemeinde schafft Schulbus ab\nc Schlafen im Baumhaus verboten\nd Hotelzimmer in luftiger Höhe\ne Brot vom Vortag sehr gefragt\nf Bäckereien werfen immer mehr weg\ng Archäologen enttäuscht\nh Sensation unter dem Parkplatz\ni Hund findet Weg nach Hause\nj Tierheim sucht Pflegefamilien',
            ),
            ReadingText(
              heading: 'Text 1',
              body: 'Eigentlich sollte im Zentrum von Aulendorf nur eine Tiefgarage entstehen. Beim Graben stießen die Arbeiter jedoch auf Mauern eines römischen Bades, dessen Boden mit gut erhaltenen Bildern geschmückt ist. Fachleute sprechen vom bedeutendsten Fund der letzten dreißig Jahre. Die Garage wird nun anderswo gebaut.',
            ),
            ReadingText(
              heading: 'Text 2',
              body: 'Weil zu wenige Fahrgäste mitfuhren, sollte die Linie 14 eingestellt werden. Drei Mädchen aus der siebten Klasse sammelten daraufhin nicht nur Unterschriften, sondern überredeten auch zwei Firmen, ihren Angestellten Monatskarten zu schenken. Seither ist der Bus wieder gut besetzt.',
            ),
            ReadingText(
              heading: 'Text 3',
              body: 'Sieben Monate nachdem er bei einem Gewitter davongelaufen war, saß Bello plötzlich vor der Tür seiner Familie. Zwischen dem Ort seines Verschwindens und seinem Zuhause liegen 210 Kilometer. Der Tierarzt stellte fest, dass er zwar mager, sonst aber gesund ist.',
            ),
            ReadingText(
              heading: 'Text 4',
              body: 'Kurz vor Ladenschluss waren die Regale früher voll und die Kübel auch. Die Bäckerei Rosner verkauft übrig gebliebenes Gebäck nun am nächsten Morgen zum halben Preis, und um acht Uhr ist meist schon alles weg. Andere Betriebe wollen nachziehen.',
            ),
            ReadingText(
              heading: 'Text 5',
              body: 'Zwischen den Kronen alter Eichen, zwölf Meter über dem Boden, können Gäste seit Mai übernachten. Fließendes Wasser gibt es, einen Fernseher nicht. Trotz der stolzen Preise sind die sechs Häuschen bis in den Herbst ausgebucht.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l6',
              question: 'Text 1',
              letters: 'abcdefghij',
              answer: 'h',
            ),
            LetterQuestion(
              id: 'l7',
              question: 'Text 2',
              letters: 'abcdefghij',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l8',
              question: 'Text 3',
              letters: 'abcdefghij',
              answer: 'i',
            ),
            LetterQuestion(
              id: 'l9',
              question: 'Text 4',
              letters: 'abcdefghij',
              answer: 'e',
            ),
            LetterQuestion(
              id: 'l10',
              question: 'Text 5',
              letters: 'abcdefghij',
              answer: 'd',
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 3',
          instruction: 'في النص كلمات ناقصة الآخر. اكتب الكلمة كاملة.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Warum Lachen verbindet',
              body: 'Kinder lachen angeblich bis zu vierhundert Mal am Tag, Erwachsene höchstens zwanzig Mal. Ob diese Zahlen stimmen, ist umstritten. Sicher ist, da_ [1] Lachen eine wich_ [2] Aufgabe im Zusammenleben erfüllt. Wir lachen näm_ [3] dreißigmal häufiger, wenn wir in Gesell_ [4] sind, als wenn wir allein vor dem Fernseher sit_ [5].\n\nDabei geht es überraschend sel_ [6] um Witze. Meistens lachen wir über ganz gewöhn_ [7] Sätze, etwa „Bis spä_ [8]“ oder „Da bist du ja!“. Damit zei_ [9] wir unserem Gegen_ [10], dass wir es mögen. Auch Tiere kennen dieses Verhal_ [11]: Ratten geben beim Kitzeln hohe Töne von sich, die der Mensch nicht hö_ [12] kann.\n\nGesund ist Lachen ohne_ [13]. Der Körper baut Stress ab, und die Musk_ [14] entspannen sich. In einem Versuch ertru_ [15] Personen, die vorher eine Komödie gesehen hatten, Schmer_ [16] deutlich länger als an_ [17], die eine Sendung über Golf ange_ [18] hatten. Man sollte sich also ruhig jeden Tag etwas Zeit neh_ [19], um mit Freunden zu la_ [20].',
            ),
          ],
          questions: [
            TextQuestion(
              id: 'l11',
              question: 'Sicher ist, da_ …',
              accepted: ['dass'],
            ),
            TextQuestion(
              id: 'l12',
              question: 'eine wich_ Aufgabe',
              accepted: ['wichtige'],
            ),
            TextQuestion(
              id: 'l13',
              question: 'Wir lachen näm_ dreißigmal häufiger',
              accepted: ['nämlich'],
            ),
            TextQuestion(
              id: 'l14',
              question: 'in Gesell_',
              accepted: ['Gesellschaft'],
            ),
            TextQuestion(
              id: 'l15',
              question: 'allein vor dem Fernseher sit_',
              accepted: ['sitzen'],
            ),
            TextQuestion(
              id: 'l16',
              question: 'überraschend sel_ um Witze',
              accepted: ['selten'],
            ),
            TextQuestion(
              id: 'l17',
              question: 'ganz gewöhn_ Sätze',
              accepted: ['gewöhnliche'],
            ),
            TextQuestion(
              id: 'l18',
              question: '„Bis spä_“',
              accepted: ['später'],
            ),
            TextQuestion(
              id: 'l19',
              question: 'Damit zei_ wir',
              accepted: ['zeigen'],
            ),
            TextQuestion(
              id: 'l20',
              question: 'unserem Gegen_',
              accepted: ['Gegenüber'],
            ),
            TextQuestion(
              id: 'l21',
              question: 'dieses Verhal_',
              accepted: ['Verhalten'],
            ),
            TextQuestion(
              id: 'l22',
              question: 'die der Mensch nicht hö_ kann',
              accepted: ['hören'],
            ),
            TextQuestion(
              id: 'l23',
              question: 'Gesund ist Lachen ohne_',
              accepted: ['ohnehin', 'ohnedies'],
            ),
            TextQuestion(
              id: 'l24',
              question: 'die Musk_ entspannen sich',
              accepted: ['Muskeln'],
            ),
            TextQuestion(
              id: 'l25',
              question: 'In einem Versuch ertru_ Personen …',
              accepted: ['ertrugen'],
            ),
            TextQuestion(
              id: 'l26',
              question: 'Schmer_ deutlich länger',
              accepted: ['Schmerzen'],
            ),
            TextQuestion(
              id: 'l27',
              question: 'länger als an_',
              accepted: ['andere'],
            ),
            TextQuestion(
              id: 'l28',
              question: 'eine Sendung ange_ hatten',
              accepted: ['angesehen', 'angeschaut'],
            ),
            TextQuestion(
              id: 'l29',
              question: 'etwas Zeit neh_',
              accepted: ['nehmen'],
            ),
            TextQuestion(
              id: 'l30',
              question: 'mit Freunden zu la_',
              accepted: ['lachen'],
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 4',
          instruction: 'اكتب كلمة واحدة في كل فراغ.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Leserbrief: Bitte mehr Bänke!',
              body: 'Mit großem Interesse habe ich Ihren Artikel [1] die Umgestaltung des Hauptplatzes gelesen. Endlich verschwinden die Autos, [2] freue ich mich sehr. Eines hat die Stadt aber offenbar vergessen: Menschen, [3] nicht lange stehen können.\n\nIch bin 78 Jahre alt und gehe jeden Tag spazieren, [4] ich seit einer Operation Schmerzen im Knie habe. Früher gab es alle fünfzig Meter eine Bank. Heute muss ich entweder ins Café gehen [5] mich auf eine Stiege setzen. Im Café wird erwartet, [6] man etwas bestellt, und das kann sich nicht jeder leisten.\n\nIch bitte die Verantwortlichen daher, [7] überdenken, was ein Platz eigentlich sein soll. [8] nur Geschäfte und Lokale davon profitieren, haben wir nichts gewonnen. Eine Bank kostet weniger [9] ein einziger der neuen Blumentröge. Ich hoffe [10] eine Antwort und verbleibe mit freundlichen Grüßen, Edeltraud Mayrhofer',
            ),
          ],
          questions: [
            TextQuestion(
              id: 'l31',
              question: 'Ihren Artikel ___ die Umgestaltung',
              accepted: ['über', 'zu', 'um'],
            ),
            TextQuestion(
              id: 'l32',
              question: '___ freue ich mich sehr',
              accepted: ['darüber'],
            ),
            TextQuestion(
              id: 'l33',
              question: 'Menschen, ___ nicht lange stehen können',
              accepted: ['die', 'welche'],
            ),
            TextQuestion(
              id: 'l34',
              question: '___ ich seit einer Operation Schmerzen im Knie habe',
              accepted: ['obwohl', 'obgleich'],
            ),
            TextQuestion(
              id: 'l35',
              question:
                  'entweder ins Café gehen ___ mich auf eine Stiege setzen',
              accepted: ['oder'],
            ),
            TextQuestion(
              id: 'l36',
              question: 'Im Café wird erwartet, ___ man etwas bestellt',
              accepted: ['dass'],
            ),
            TextQuestion(
              id: 'l37',
              question: 'Ich bitte die Verantwortlichen, ___ überdenken',
              accepted: ['zu'],
            ),
            TextQuestion(
              id: 'l38',
              question: '___ nur Geschäfte und Lokale davon profitieren',
              accepted: ['wenn', 'falls'],
            ),
            TextQuestion(
              id: 'l39',
              question: 'Eine Bank kostet weniger ___ ein Blumentrog',
              accepted: ['als'],
            ),
            TextQuestion(
              id: 'l40',
              question: 'Ich hoffe ___ eine Antwort',
              accepted: ['auf'],
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      timeLimit: Duration(minutes: 30),
      parts: [
        ListeningPart(
          title: 'Aufgabe 1',
          instruction: 'استمع. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Willkommen bei „Kultur am Nachmittag“. Zu Gast ist die Geigenbauerin Leonore Frey aus Mittenwald. Frau Frey, wie lange brauchen Sie für eine Geige?',
                ),
                ListeningLine(
                  'Rund zweihundert Stunden, verteilt auf mehrere Monate, denn der Lack muss immer wieder trocknen.',
                  voice: 1,
                ),
                ListeningLine(
                  'Haben Sie den Beruf von Ihrem Vater übernommen?',
                ),
                ListeningLine(
                  'Nein, mein Vater war Busfahrer und völlig unmusikalisch. Mit zwölf habe ich eine kaputte Geige auf dem Flohmarkt gefunden und wollte wissen, warum sie nicht klingt.',
                  voice: 1,
                ),
                ListeningLine('Spielen Sie selbst?'),
                ListeningLine(
                  'Gut genug, um ein Instrument zu prüfen, aber ein Konzert möchte ich niemandem zumuten.',
                  voice: 1,
                ),
                ListeningLine('Woher kommt Ihr Holz?'),
                ListeningLine(
                  'Aus den Bergen, von Bäumen, die langsam gewachsen sind. Durch die milderen Winter wachsen sie aber schneller, und das Holz wird weicher. Das bereitet unserer ganzen Branche Kopfzerbrechen.',
                  voice: 1,
                ),
                ListeningLine(
                  'Alte italienische Geigen kosten Millionen. Sind sie wirklich besser?',
                ),
                ListeningLine(
                  'In Blindtests konnten selbst berühmte Solisten sie nicht zuverlässig von modernen unterscheiden. Viele zogen sogar die neuen vor. Das hört man im Handel natürlich ungern.',
                  voice: 1,
                ),
                ListeningLine('Wer kauft Ihre Instrumente?'),
                ListeningLine(
                  'Hauptsächlich Orchestermusiker. Sammler lehne ich ab, eine Geige, die im Tresor liegt, stirbt. Studierenden gebe ich manchmal eine Geige gegen eine kleine Monatsrate.',
                  voice: 1,
                ),
                ListeningLine('Machen Ihnen Fabriken Konkurrenz?'),
                ListeningLine(
                  'Bei den billigen Schülergeigen schon, dieses Geschäft habe ich aufgegeben. Dafür habe ich mehr Reparaturen als je zuvor.',
                  voice: 1,
                ),
                ListeningLine('Bilden Sie aus?'),
                ListeningLine(
                  'Im Moment zwei junge Frauen. Vor dreißig Jahren war ich in meiner Klasse das einzige Mädchen, heute sind es mehr als die Hälfte.',
                  voice: 1,
                ),
                ListeningLine('Und Ihr größter Wunsch?'),
                ListeningLine(
                  'Einmal unerkannt in einem Konzert sitzen und hören, wie jemand auf meiner Geige spielt.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h1',
                statement: 'Frau Frey baut eine Geige in zweihundert Tagen.',
                answer: false,
              ),
              more: [
                TrueFalseQuestion(
                  id: 'h2',
                  statement: 'Ihr Vater hat ihr den Beruf beigebracht.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h3',
                  statement: 'Durch einen Zufallsfund kam sie zu ihrem Beruf.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h4',
                  statement: 'Sie gibt regelmäßig Konzerte.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h5',
                  statement: 'Das wärmere Klima verändert das Holz.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h6',
                  statement:
                      'Bei Tests erkannten Profis alte Geigen nicht immer.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h7',
                  statement: 'Sie verkauft gern an Sammler.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h8',
                  statement: 'Studierende können ihre Geige in Raten bezahlen.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h9',
                  statement: 'Sie bekommt kaum noch Reparaturaufträge.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h10',
                  statement: 'Heute lernen mehr Frauen den Beruf als früher.',
                  answer: true,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Aufgabe 2',
          instruction: 'استمع واكتب المعلومة الناقصة: كلمة أو رقماً.',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Reiseagentur Bergwind, Sie sprechen mit Lukas Egger, was kann ich für Sie tun?',
                ),
                ListeningLine(
                  'Grüß Gott, Marlene Danner hier. Ich suche für unseren Betriebsausflug ein Quartier.',
                  voice: 1,
                ),
                ListeningLine('Sehr gern. Für wie viele Personen?'),
                ListeningLine('Wir sind vierundzwanzig.', voice: 1),
                ListeningLine('Und wann möchten Sie fahren?'),
                ListeningLine(
                  'Im September, am liebsten vom neunzehnten bis zum einundzwanzigsten.',
                  voice: 1,
                ),
                ListeningLine(
                  'Da hätte ich den Gasthof Sonnblick in Rauris. Der hat noch Platz, allerdings nur Doppelzimmer.',
                ),
                ListeningLine('Das passt. Was kostet das?', voice: 1),
                ListeningLine(
                  'Achtundsechzig Euro pro Person und Nacht, mit Halbpension.',
                ),
                ListeningLine(
                  'Gut. Zwei Kolleginnen essen kein Fleisch, und einer verträgt keine Nüsse.',
                  voice: 1,
                ),
                ListeningLine('Das notiere ich. Wie reisen Sie an?'),
                ListeningLine(
                  'Mit dem Bus, wir mieten einen. Gibt es dort einen Parkplatz?',
                  voice: 1,
                ),
                ListeningLine(
                  'Ja, hinter dem Haus. Möchten Sie auch ein Programm?',
                ),
                ListeningLine(
                  'Am Samstag hätten wir gern eine geführte Wanderung, und falls es regnet, etwas anderes.',
                  voice: 1,
                ),
                ListeningLine(
                  'Bei schlechtem Wetter empfehle ich das Goldgräbermuseum.',
                ),
                ListeningLine(
                  'Wunderbar. Bis wann muss ich mich entscheiden?',
                  voice: 1,
                ),
                ListeningLine(
                  'Ich kann die Zimmer bis Freitag freihalten. Danach brauche ich eine Anzahlung von zwanzig Prozent.',
                ),
                ListeningLine(
                  'Alles klar. Schicken Sie mir das Angebot bitte an danner@holzbau.example.',
                  voice: 1,
                ),
                ListeningLine('Mache ich noch heute.'),
              ],
              question: TextQuestion(
                id: 'h11',
                question: 'Name der Kundin: Marlene ___',
                accepted: ['Danner'],
              ),
              more: [
                TextQuestion(
                  id: 'h12',
                  question: 'Zahl der Personen: ___',
                  accepted: ['24', 'vierundzwanzig', '24 Personen'],
                ),
                TextQuestion(
                  id: 'h13',
                  question: 'Termin: 19. bis ___ September',
                  accepted: ['21.', '21', '21. September', 'einundzwanzigsten'],
                ),
                TextQuestion(
                  id: 'h14',
                  question: 'Unterkunft: Gasthof ___',
                  accepted: ['Sonnblick'],
                ),
                TextQuestion(
                  id: 'h15',
                  question: 'Zimmer: nur ___',
                  accepted: ['Doppelzimmer'],
                ),
                TextQuestion(
                  id: 'h16',
                  question: 'Preis pro Person und Nacht: ___ Euro',
                  accepted: ['68', 'achtundsechzig', '68 Euro'],
                ),
                TextQuestion(
                  id: 'h17',
                  question: 'Allergie: eine Person verträgt keine ___',
                  accepted: ['Nüsse', 'Nüssen'],
                ),
                TextQuestion(
                  id: 'h18',
                  question: 'Anreise mit ___',
                  accepted: ['Bus', 'dem Bus', 'einem Bus'],
                ),
                TextQuestion(
                  id: 'h19',
                  question: 'Programm bei Regen: ___',
                  accepted: [
                    'Goldgräbermuseum',
                    'Museum',
                    'das Goldgräbermuseum',
                  ],
                ),
                TextQuestion(
                  id: 'h20',
                  question: 'Zimmer reserviert bis: ___',
                  accepted: ['Freitag', 'bis Freitag'],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    WritingSection(
      timeLimit: Duration(minutes: 90),
      tasks: [
        WritingTask(
          id: 'w1',
          title: 'Aufgabe 1',
          instruction: 'اكتب رسالة رسمية، وتحدّث عن كل النقاط. لا تنسَ المخاطبة والخاتمة المناسبتين.',
          prompt: 'Sie haben im Internet einen Schreibtisch bestellt. Er kam drei Wochen zu spät, eine Lade ist beschädigt, und beim Kundendienst hebt niemand ab. Schreiben Sie eine Beschwerde an die Firma „Wohnzauber“ (circa 120 Wörter).',
          points: [
            'Grund Ihres Schreibens',
            'Beschreibung der Mängel',
            'Ihre Erfahrungen mit dem Kundendienst',
            'Ihre Forderung mit Frist',
          ],
          targetWords: 120,
          model: 'Sehr geehrte Damen und Herren,\n\nam 2. März habe ich bei Ihnen den Schreibtisch „Nordlicht“ (Bestellnummer 40718) bestellt. Laut Ihrer Bestätigung sollte er innerhalb einer Woche geliefert werden. Tatsächlich kam er erst drei Wochen später an, ohne dass ich über die Verzögerung informiert worden wäre.\n\nBeim Auspacken musste ich außerdem feststellen, dass eine der beiden Laden gebrochen ist und sich nicht schließen lässt. Fotos des Schadens finden Sie im Anhang.\n\nSeit fünf Tagen versuche ich vergeblich, Ihren Kundendienst zu erreichen. Entweder ist besetzt, oder die Verbindung wird nach einigen Minuten unterbrochen.\n\nIch fordere Sie daher auf, mir bis zum 15. April kostenlos eine neue Lade zu schicken und mir für die Verspätung einen angemessenen Preisnachlass zu gewähren. Andernfalls trete ich vom Kauf zurück.\n\nMit freundlichen Grüßen\nRim Bouaziz',
        ),
        WritingTask(
          id: 'w2',
          title: 'Aufgabe 2',
          instruction: 'اكتب رأيك في الموضوع، مع الأسباب.',
          prompt: 'In einer Zeitschrift lesen Sie: „Kinder sollten erst mit vierzehn Jahren ein Smartphone bekommen.“ Schreiben Sie Ihre Meinung an die Redaktion (circa 120 Wörter).',
          points: [
            'Ihre Haltung zu dieser Forderung',
            'Argumente mit Beispielen',
            'Ein Gegenargument',
            'Ihr Vorschlag',
          ],
          targetWords: 120,
          model: 'Sehr geehrte Redaktion,\n\ndie Forderung, Kindern erst mit vierzehn ein Smartphone zu geben, klingt vernünftig, geht aber meines Erachtens an der Wirklichkeit vorbei.\n\nNatürlich gibt es gute Gründe für Vorsicht. Meine zwölfjährige Nichte schläft schlecht, seit sie abends im Bett Nachrichten liest, und in ihrer Klasse wurden Fotos ohne Erlaubnis verschickt.\n\nAndererseits organisieren sich heute selbst Sportvereine über Gruppen am Handy. Wer keines hat, erfährt nicht, wann das Training ausfällt, und wird leicht zum Außenseiter. Ein Verbot verschiebt das Problem außerdem nur: Auch mit vierzehn weiß man nicht automatisch, wie man damit umgeht.\n\nIch schlage deshalb vor, mit einem einfachen Telefon zu beginnen und die Funktionen Schritt für Schritt zu erweitern. Entscheidend ist, dass Eltern sich dafür interessieren und selbst ein Vorbild sind.\n\nMit freundlichen Grüßen\nSkander Ferjani',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 20),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Aufgabe 1: Interview',
          instruction: 'العب الدور في الموقف. تكلّم بالدورين إذا كنت وحدك.',
          prompt: 'Sie bewerben sich um einen Platz in einem Freiwilligenprojekt in Österreich. Die Leiterin führt mit Ihnen ein Gespräch.',
          points: [
            'Motivation',
            'Erfahrungen und Stärken',
            'Erwartungen',
            'Eigene Fragen',
          ],
          phrases: [
            'Mich reizt an dem Projekt, dass …',
            'Zu meinen Stärken gehört …',
            'Mich würde noch interessieren, …',
          ],
          model: [
            ListeningLine(
              'Guten Tag, schön, dass Sie da sind. Warum möchten Sie bei uns mitarbeiten?',
              voice: 1,
            ),
            ListeningLine(
              'Guten Tag! Mich reizt an dem Projekt, dass man mit den Händen arbeitet und gleichzeitig etwas für die Natur tut. Ich komme aus einer Großstadt, da fehlt mir das.',
            ),
            ListeningLine('Haben Sie schon Erfahrung?', voice: 1),
            ListeningLine(
              'Ja, ich habe zwei Sommer lang geholfen, Strände von Müll zu befreien. Zu meinen Stärken gehört, dass ich auch bei Regen gute Laune behalte.',
            ),
            ListeningLine(
              'Das werden Sie brauchen! Was erwarten Sie von uns?',
              voice: 1,
            ),
            ListeningLine(
              'Ich möchte gern mehr über den Wald lernen und mein Deutsch verbessern. Mich würde noch interessieren, wie die Freiwilligen untergebracht sind.',
            ),
            ListeningLine(
              'In Zweibettzimmern, mit Gemeinschaftsküche.',
              voice: 1,
            ),
            ListeningLine('Das klingt gut. Vielen Dank für das Gespräch!'),
          ],
          checklist: [
            'بدأتُ بتحيّة وختمتُ بشكر.',
            'قلتُ ماذا أريد بوضوح.',
            'سألتُ عن السعر أو الوقت أو المكان.',
          ],
          answerTime: Duration(seconds: 150),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Aufgabe 2: Ein Bild beschreiben und interpretieren',
          instruction:
              'صف الصورة الموصوفة، ثم فسّرها: ماذا تقول عن الموضوع، وما رأيك؟',
          prompt: 'Das Bild: Eine Familie sitzt beim Abendessen. Der Vater telefoniert, die Mutter schaut auf ein Tablet, der Sohn trägt Kopfhörer. Nur die Großmutter blickt in die Runde.',
          points: [
            'Was sehen Sie?',
            'Was könnte das Bild ausdrücken?',
            'Wie ist Ihre Meinung dazu?',
          ],
          phrases: [
            'Im Vordergrund erkennt man …',
            'Es könnte sein, dass …',
            'Das Bild soll wohl zeigen, …',
          ],
          model: [
            ListeningLine(
              'Auf dem Bild sieht man eine Familie beim Abendessen. Der Tisch ist schön gedeckt, aber fast niemand achtet auf das Essen. Der Vater telefoniert, die Mutter schaut auf ein Tablet, und der Sohn hat Kopfhörer auf. Nur die Großmutter hebt den Kopf und sieht die anderen an. Es könnte sein, dass sie gerade etwas gefragt und keine Antwort bekommen hat. Das Bild soll wohl zeigen, dass man zusammen am Tisch sitzen und trotzdem allein sein kann. Ich finde die Darstellung etwas übertrieben, doch in meiner eigenen Familie kenne ich solche Momente durchaus. Wir haben deshalb vereinbart, dass die Handys beim Essen im Flur liegen. Seitdem dauern unsere Mahlzeiten doppelt so lange, und wir lachen mehr.',
            ),
          ],
          checklist: [
            'وصفتُ الصورة قبل أن أفسّرها.',
            'ربطتُها بالموضوع وبتجربة أعرفها.',
            'عبّرتُ عن الاحتمال: [[vermutlich]]، [[es könnte sein, dass …]]',
          ],
          answerTime: Duration(seconds: 150),
        ),
        SpeakingTask(
          id: 's3',
          title: 'Aufgabe 3: Diskussion',
          instruction: 'ناقش السؤال: رأيك، والأسباب، والردّ على الرأي الآخر.',
          prompt: 'Diskutieren Sie die Aussage: „Tiere gehören nicht in den Zoo.“ Vertreten Sie einen Standpunkt.',
          points: [
            'Standpunkt',
            'Argumente und Beispiele',
            'Reaktion auf Gegenargumente',
            'Schluss',
          ],
          phrases: [
            'Man darf nicht vergessen, dass …',
            'Ihr Argument überzeugt mich nicht ganz, denn …',
            'Ich bleibe dabei, dass …',
          ],
          model: [
            ListeningLine(
              'Ich bin der Ansicht, dass wilde Tiere nicht in den Zoo gehören. Ein Tiger, der in der Natur riesige Strecken zurücklegt, wird hinter Gittern krank.',
            ),
            ListeningLine(
              'Man darf aber nicht vergessen, dass manche Arten nur noch leben, weil Zoos sie gezüchtet haben.',
              voice: 1,
            ),
            ListeningLine(
              'Das betrifft doch nur wenige Tiere. Die meisten werden gezeigt, weil Besucher sie sehen wollen.',
            ),
            ListeningLine(
              'Und ist das so schlimm? Kinder, die einen Elefanten gesehen haben, interessieren sich später eher für Naturschutz.',
              voice: 1,
            ),
            ListeningLine(
              'Ihr Argument überzeugt mich nicht ganz, denn dafür gibt es heute hervorragende Filme.',
            ),
            ListeningLine(
              'Ein Film riecht nicht und schaut nicht zurück! Aber ich gebe zu, dass viele Gehege zu klein sind.',
              voice: 1,
            ),
            ListeningLine(
              'Dann könnten wir uns vielleicht darauf einigen, dass Zoos weniger Arten halten und ihnen mehr Platz geben sollten.',
            ),
            ListeningLine('Ja, das wäre ein vernünftiger Weg.', voice: 1),
          ],
          checklist: [
            'قلتُ رأيي وبرّرتُه بحجّتين.',
            'رددتُ على حجّة مخالفة بلطف.',
            'استعملتُ عبارات النقاش، مثل [[Da bin ich anderer Meinung]].',
            'لخّصتُ النتيجة في النهاية.',
          ],
          answerTime: Duration(seconds: 180),
        ),
      ],
    ),
  ],
);
