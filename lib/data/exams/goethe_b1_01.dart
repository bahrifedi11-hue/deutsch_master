import '../../models/exam.dart';

/// «امتحان تدريبي على شكل Goethe B1 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const goetheB1Exam01 = PracticeExam(
  id: 'goethe-b1-01',
  format: ExamFormat.goethe,
  levelCode: 'B1',
  number: 1,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 65),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction: 'اقرأ. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          texts: [
            ReadingText(
              heading: 'Blog: Mein erstes Mal auf der Alm',
              body: 'Hallo zusammen,\n\nviele von euch haben gefragt, wo ich im Sommer war. Die Antwort: auf einer Alm, 1.700 Meter hoch, ohne Internet! Eine Bekannte hatte mir erzählt, dass dort jedes Jahr Helfer gesucht werden. Eigentlich wollte ich mit meinem Bruder fahren, aber er hatte sich kurz vorher den Fuß gebrochen. Also bin ich allein losgefahren.\n\nDie Bäuerin, Frau Tauber, hat mich am Bahnhof abgeholt. Schon auf der Fahrt hat sie mir erklärt, was zu tun ist: Kühe holen, Käse machen, Zäune reparieren. In der ersten Nacht konnte ich nicht schlafen. Nicht weil es laut war, sondern weil es so still war!\n\nNach drei Tagen tat mir alles weh, und ich habe ernsthaft überlegt, wieder nach Hause zu fahren. Zum Glück hat mich Frau Taubers Enkel zum Lachen gebracht. Er ist neun und weiß mehr über Tiere als mein Biologielehrer.\n\nDas Beste war der Käse. Ich habe gelernt, wie man ihn macht, und durfte am Ende einen ganzen mitnehmen. Geld habe ich keines bekommen, nur Essen und ein Bett. Trotzdem fahre ich nächstes Jahr wieder hin, diesmal hoffentlich mit meinem Bruder.\n\nEure Lotte',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'l1',
              statement: 'Lotte wollte von Anfang an allein fahren.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l2',
              statement: 'Eine Bekannte hat Lotte von der Alm erzählt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l3',
              statement: 'In der ersten Nacht war es Lotte zu laut.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l4',
              statement: 'Lotte wollte nach kurzer Zeit die Alm verlassen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l5',
              statement: 'Lotte hat für ihre Arbeit Geld verdient.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l6',
              statement: 'Lotte möchte wieder auf der Alm arbeiten.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Text 1: Nachts im Museum',
              body: 'Das Naturmuseum in Waldstadt bietet seit Januar etwas Neues an: Einmal im Monat dürfen zwanzig Kinder dort übernachten. Mit Taschenlampen suchen sie nach Spuren von Dinosauriern, hören Geschichten und schlafen dann zwischen den Tieren. „Wir wollten Familien erreichen, die sonst nie ins Museum gehen“, sagt Direktorin Heike Pfaff. Das hat funktioniert: Mehr als die Hälfte der Kinder war vorher noch nie da. Weil die Nächte bis Oktober ausgebucht sind, sucht das Museum jetzt junge Leute, die bei der Betreuung helfen. Eltern dürfen übrigens nicht mitkommen. „Sie wären nur nervös“, lacht Pfaff.',
            ),
            ReadingText(
              heading: 'Text 2: Der Bus, der auf Wunsch kommt',
              body: 'In vielen Dörfern fährt der Bus nur morgens und mittags, wenn die Schulkinder unterwegs sind. Im Landkreis Hohenfeld gibt es jetzt eine andere Lösung. Wer fahren möchte, bestellt per Telefon oder App einen kleinen Bus. Ein Computer rechnet aus, welche Fahrgäste zusammen fahren können. Man wartet höchstens dreißig Minuten und bezahlt so viel wie für eine normale Busfahrt. Vor allem ältere Menschen sind begeistert. Die Taxifahrer protestieren dagegen: Sie haben weniger Kunden. Der Landkreis will das Projekt zwei Jahre testen und danach entscheiden, ob es weitergeht.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l7',
              question: 'In Text 1 geht es um …',
              options: [
                'eine Ausstellung über die Nacht.',
                'Probleme eines Museums.',
                'ein neues Angebot für Kinder.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Viele Kinder, die mitmachen, …',
              options: [
                'kommen mit ihren Eltern.',
                'besuchen das Museum zum ersten Mal.',
                'haben schon oft dort übernachtet.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l9',
              question: 'Das Museum braucht …',
              options: [
                'Personen, die auf die Kinder aufpassen.',
                'mehr Kinder, die teilnehmen.',
                'Geld für neue Tiere.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'In Text 2 geht es darum, …',
              options: [
                'dass Schulbusse zu voll sind.',
                'wie Menschen auf dem Land mobil sein können.',
                'warum Busfahrer fehlen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l11',
              question: 'Der bestellte Bus …',
              options: [
                'fährt nur morgens und mittags.',
                'ist nur für ältere Menschen.',
                'kostet nicht mehr als ein normaler Bus.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l12',
              question: 'Die Taxifahrer sind unzufrieden, weil …',
              options: [
                'sie jetzt weniger verdienen.',
                'sie die Busse fahren müssen.',
                'das Projekt nur zwei Jahre dauert.',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ المواقف والإعلانات. أيّ إعلان يناسب كل موقف؟ إذا لم تجد إعلاناً مناسباً، اختر 0.',
          texts: [
            ReadingText(
              heading: 'a',
              body: 'Bergschule Gipfelglück: Kletterkurse für Anfänger, Wochenende, Ausrüstung inklusive.',
            ),
            ReadingText(
              heading: 'b',
              body: 'Schwarzwaldhof: Ferien auf dem Bauernhof, Reiten für Kinder, Haustiere bitte zu Hause lassen.',
            ),
            ReadingText(
              heading: 'c',
              body: 'Radreisen Kette: Zehn Tage an der Donau, Hotels gebucht, wir transportieren Ihr Gepäck.',
            ),
            ReadingText(
              heading: 'd',
              body: 'Campingplatz Seeblick: Zelt oder Wohnwagen, Hunde erlaubt, direkt am Wasser.',
            ),
            ReadingText(
              heading: 'e',
              body: 'Städtereise Prag: drei Tage mit dem Bus, deutsche Stadtführung, ab 189 €.',
            ),
            ReadingText(
              heading: 'f',
              body: 'Wellnesshotel Quelle: Massage, Sauna, Ruhe. Gäste ab 16 Jahren.',
            ),
            ReadingText(
              heading: 'g',
              body: 'Sprachferien Malta: Englisch lernen und baden, für Jugendliche von 13 bis 17.',
            ),
            ReadingText(
              heading: 'h',
              body: 'Freiwillig helfen: vier Wochen Naturschutz in Rumänien, Unterkunft kostenlos.',
            ),
            ReadingText(
              heading: 'i',
              body: 'Last-Minute-Flüge: Restplätze ab Frankfurt, Abflug in den nächsten 48 Stunden.',
            ),
            ReadingText(
              heading: 'j',
              body: 'Kochreise Toskana: eine Woche italienische Küche lernen, kleine Gruppe, Weinprobe.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l13',
              question: 'Jana hat viel Stress und möchte sich in einem Hotel ohne kleine Kinder ausruhen.',
              letters: 'abcdefghij0',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l14',
              question: 'Herr und Frau Kolb möchten lange Rad fahren, aber keine schweren Taschen tragen.',
              letters: 'abcdefghij0',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l15',
              question: 'Tims Tochter ist fünfzehn. Sie soll in den Ferien ihr Englisch verbessern.',
              letters: 'abcdefghij0',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l16',
              question: 'Familie Reuter reist mit ihrem Hund und möchte am See übernachten.',
              letters: 'abcdefghij0',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l17',
              question: 'Milo möchte im Ausland etwas Sinnvolles tun und wenig Geld ausgeben.',
              letters: 'abcdefghij0',
              answer: 'h',
            ),
            LetterQuestion(
              id: 'l18',
              question: 'Sabrina möchte in den Alpen Ski fahren lernen.',
              letters: 'abcdefghij0',
              answer: '0',
            ),
            LetterQuestion(
              id: 'l19',
              question:
                  'Nico kocht gern und möchte im Urlaub mehr darüber lernen.',
              letters: 'abcdefghij0',
              answer: 'j',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction:
              'اقرأ التعليقات. هل صاحب التعليق موافق؟ اختر Ja أو Nein.',
          texts: [
            ReadingText(
              heading: 'Thema: Handyverbot im Restaurant?',
              body: 'Ein Café in Mainz verbietet seinen Gästen, am Tisch das Handy zu benutzen. Leserinnen und Leser schreiben ihre Meinung: Ist ein Handyverbot im Restaurant richtig?',
            ),
            ReadingText(
              heading: 'Alva, 23',
              body: 'Ich bezahle für mein Essen, also entscheide ich auch, was ich am Tisch mache. Wenn mir jemand Regeln gibt wie in der Schule, gehe ich eben woandershin.',
            ),
            ReadingText(
              heading: 'Bernd, 61',
              body: 'Früher hat man beim Essen geredet. Heute sehe ich Familien, bei denen jeder auf seinen Bildschirm schaut. Endlich tut mal jemand etwas dagegen!',
            ),
            ReadingText(
              heading: 'Cem, 35',
              body: 'Als Kellner erlebe ich täglich, dass das Essen kalt wird, weil es erst fotografiert werden muss. Von mir aus könnten alle Restaurants dem Beispiel folgen.',
            ),
            ReadingText(
              heading: 'Dörte, 44',
              body: 'Meine Mutter ist krank, und ich muss immer erreichbar sein. An Menschen wie mich denkt so ein Wirt nicht. Bitten kann man die Gäste, verbieten nicht.',
            ),
            ReadingText(
              heading: 'Emin, 19',
              body: 'Meine Freunde haben gelacht, als ich vorgeschlagen habe, dort zu essen. Aber der Abend war toll! Man merkt erst ohne Handy, wie oft man es sonst in der Hand hat. Weiter so!',
            ),
            ReadingText(
              heading: 'Frauke, 52',
              body: 'Laute Telefongespräche stören mich auch. Aber wer still eine Nachricht liest, tut niemandem weh. Ein Verbot geht mir deshalb zu weit.',
            ),
            ReadingText(
              heading: 'Gero, 38',
              body: 'Rauchen durfte man früher auch überall. Heute findet jeder das Verbot normal. Genauso wird es mit den Handys sein, und das ist gut so.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l20',
              question: 'Findet Alva das Verbot richtig?',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l21',
              question: 'Findet Bernd das Verbot richtig?',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l22',
              question: 'Findet Cem das Verbot richtig?',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l23',
              question: 'Findet Dörte das Verbot richtig?',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l24',
              question: 'Findet Emin das Verbot richtig?',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l25',
              question: 'Findet Frauke das Verbot richtig?',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l26',
              question: 'Findet Gero das Verbot richtig?',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Hausordnung Studentenwohnheim Birkenallee',
              body: 'Ruhe: Zwischen 22 und 7 Uhr sowie sonntags ganztägig darf kein Lärm gemacht werden. Feste im Gemeinschaftsraum melden Sie bitte eine Woche vorher bei der Hausverwaltung an.\n\nKüche: Jede Etage teilt sich eine Küche. Der Putzplan hängt an der Tür. Wer nicht putzt, zahlt 20 Euro. Lebensmittel im Kühlschrank müssen mit dem Namen beschriftet sein, sonst werden sie freitags entsorgt.\n\nBesuch: Gäste dürfen höchstens drei Nächte hintereinander bleiben. Für längere Besuche steht ein Gästezimmer zur Verfügung (15 Euro pro Nacht).\n\nFahrräder: Fahrräder gehören in den Keller, nicht ins Treppenhaus. Den Schlüssel bekommen Sie beim Hausmeister gegen 10 Euro Pfand.\n\nAuszug: Kündigen Sie Ihr Zimmer spätestens drei Monate vorher schriftlich.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l27',
              question: 'Wer im Gemeinschaftsraum feiern will, …',
              options: [
                'muss 20 Euro bezahlen.',
                'muss bis 20 Uhr fertig sein.',
                'muss vorher Bescheid sagen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l28',
              question: 'Lebensmittel ohne Namen …',
              options: [
                'gehören der ganzen Etage.',
                'werden einmal pro Woche weggeworfen.',
                'darf jeder essen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l29',
              question: 'Wenn ein Freund eine Woche bleiben möchte, …',
              options: [
                'kann er im Gästezimmer schlafen.',
                'ist das im eigenen Zimmer erlaubt.',
                'ist das im Wohnheim verboten.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l30',
              question: 'Für den Kellerschlüssel …',
              options: [
                'bezahlt man jeden Monat.',
                'braucht man eine schriftliche Kündigung.',
                'muss man Geld hinterlegen.',
              ],
              answer: 2,
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      timeLimit: Duration(minutes: 40),
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'ستسمع عدّة نصوص. أجب عن سؤالين لكل نص: صحيح أو خاطئ، ثم a أو b أو c.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Tag, Frau Lindner, hier spricht Osterkamp von der Bibliothek. Sie haben den Reiseführer über Portugal reserviert. Er ist jetzt da. Wir heben ihn bis Freitag für Sie auf. Bringen Sie bitte Ihren neuen Ausweis mit, der alte gilt nämlich seit Januar nicht mehr.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h1',
                statement: 'Frau Lindner kann ein Buch abholen.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h2',
                  question: 'Was soll sie mitbringen?',
                  options: ['Geld', 'ihren neuen Ausweis', 'das alte Buch'],
                  answer: 1,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Und nun zum Wetter. Nach den heißen Tagen wird es endlich kühler. Heute Abend ziehen von Westen Gewitter auf, örtlich kann es hageln. Stellen Sie Ihr Auto wenn möglich in die Garage. Morgen dann trocken bei zweiundzwanzig Grad.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h3',
                statement: 'Es wird in den nächsten Stunden heißer.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h4',
                  question: 'Was rät der Sprecher?',
                  options: [
                    'das Auto zu schützen',
                    'viel zu trinken',
                    'zu Hause zu bleiben',
                  ],
                  answer: 0,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Liebe Kundinnen und Kunden, bitte beachten Sie: Unsere Rolltreppen werden heute gewartet. Um in die oberen Etagen zu kommen, nutzen Sie bitte die Aufzüge hinter der Schmuckabteilung. Als Entschuldigung erhalten Sie heute in unserem Café jede Tasse Kaffee zum halben Preis.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                statement: 'Die Rolltreppen kann man heute nicht benutzen.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h6',
                  question: 'Was bekommen die Kunden heute?',
                  options: [
                    'ein kostenloses Getränk',
                    'billigeren Kaffee',
                    'Rabatt auf Schmuck',
                  ],
                  answer: 1,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Timo, hier ist Wiebke. Du, ich habe ein Problem mit Samstag. Mein Chef hat mich gebeten, für eine Kollegin einzuspringen. Das Konzert schaffe ich deshalb nicht. Hättest du vielleicht jemanden, der meine Karte möchte? Sonst verkaufe ich sie im Internet.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                statement: 'Wiebke ist am Samstag krank.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h8',
                  question: 'Was möchte Wiebke wissen?',
                  options: [
                    'wann das Konzert beginnt',
                    'ob Timo für sie arbeitet',
                    'ob jemand ihre Karte nimmt',
                  ],
                  answer: 2,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie hören den Veranstaltungstipp. Am Wochenende feiert der Botanische Garten seinen hundertsten Geburtstag. Der Eintritt ist an beiden Tagen frei. Höhepunkt ist die Nachtführung am Samstag. Dafür müssen Sie sich aber im Internet anmelden, denn es gibt nur vierzig Plätze.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h9',
                statement: 'Der Botanische Garten kostet am Wochenende keinen Eintritt.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h10',
                  question: 'Was gilt für die Nachtführung?',
                  options: [
                    'Man muss sich anmelden.',
                    'Sie kostet vierzig Euro.',
                    'Sie findet am Sonntag statt.',
                  ],
                  answer: 0,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Herzlich willkommen in der Schokoladenfabrik Hollmann! Mein Name ist Carla Neumann, und ich begleite Sie heute durch das Haus. Die Fabrik wurde 1898 von zwei Schwestern gegründet, das war damals sehr ungewöhnlich. Ihre Männer durften zwar mitarbeiten, aber die Entscheidungen trafen die Schwestern. Wir beginnen im Erdgeschoss mit einem kurzen Film. Danach sehen Sie in der Halle, wie die Schokolade gemacht wird. Bitte ziehen Sie dort die weißen Mäntel und Hauben an, und fassen Sie nichts an. Fotografieren dürfen Sie überall, nur in der Halle nicht, denn unsere Rezepte sollen geheim bleiben. Am Schluss gehen wir in die Probierküche. Dort gießen Sie Ihre eigene Tafel. Sie muss dann eine halbe Stunde kalt werden. In dieser Zeit können Sie unseren Laden besuchen. Wer eine Nussallergie hat, meldet sich bitte jetzt gleich bei mir.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                question: 'Wer hat die Fabrik gegründet?',
                options: ['zwei Brüder', 'ein Ehepaar', 'zwei Frauen'],
                answer: 2,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h12',
                  question: 'Womit beginnt die Führung?',
                  options: [
                    'mit einem Film',
                    'mit der Probierküche',
                    'mit der Halle',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h13',
                  question: 'Wo darf man keine Fotos machen?',
                  options: ['im Laden', 'in der Halle', 'im Erdgeschoss'],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h14',
                  question: 'Was machen die Gäste am Schluss?',
                  options: [
                    'Sie stellen selbst Schokolade her.',
                    'Sie treffen die Besitzer.',
                    'Sie kaufen Rezepte.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h15',
                  question: 'Wer soll mit Frau Neumann sprechen?',
                  options: [
                    'wer etwas kaufen möchte',
                    'wer keine Zeit hat',
                    'wer bestimmte Dinge nicht essen darf',
                  ],
                  answer: 2,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 3',
          instruction: 'استمع. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mensch, Anton! Dich habe ich ja ewig nicht gesehen. Wohnst du nicht mehr in der Südstadt?',
                ),
                ListeningLine(
                  'Nein, Paula, wir sind im März aufs Dorf gezogen. Die Wohnung wurde mit dem Baby zu klein.',
                  voice: 1,
                ),
                ListeningLine(
                  'Ach, stimmt, ihr habt ja eine Tochter bekommen! Herzlichen Glückwunsch! Und, vermisst du die Stadt?',
                ),
                ListeningLine(
                  'Am Anfang schon. Abends ist dort wirklich nichts los. Aber wir haben einen Garten, und die Nachbarn bringen uns ständig Gemüse.',
                  voice: 1,
                ),
                ListeningLine(
                  'Und die Arbeit? Du bist doch noch in der Klinik?',
                ),
                ListeningLine(
                  'Ja, drei Tage pro Woche. Ich fahre fünfzig Minuten mit dem Zug. Das stört mich nicht, da kann ich endlich mal lesen.',
                  voice: 1,
                ),
                ListeningLine('Und deine Frau?'),
                ListeningLine(
                  'Svenja hat im Dorf eine Praxis übernommen. Der alte Arzt wollte schon lange aufhören.',
                  voice: 1,
                ),
                ListeningLine(
                  'Dann seid ihr ja richtig angekommen. Bei mir gibt es auch etwas Neues: Ich mache mich selbstständig!',
                ),
                ListeningLine('Echt? Mit deinen Möbeln?', voice: 1),
                ListeningLine(
                  'Genau. Ich habe eine Werkstatt gemietet, aber noch keine Maschinen. Die Bank überlegt noch, ob sie mir Geld leiht.',
                ),
                ListeningLine(
                  'Ich drücke dir die Daumen. Wir brauchen übrigens einen großen Esstisch.',
                  voice: 1,
                ),
                ListeningLine(
                  'Dann bist du mein erster Kunde! Komm doch am Sonntag vorbei, dann zeige ich dir ein paar Zeichnungen.',
                ),
                ListeningLine(
                  'Sonntag kommen meine Eltern. Aber am Montag habe ich frei.',
                  voice: 1,
                ),
                ListeningLine('Abgemacht, Montag!'),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                statement: 'Anton ist wegen der größeren Familie umgezogen.',
                answer: true,
              ),
              more: [
                TrueFalseQuestion(
                  id: 'h17',
                  statement:
                      'Im Dorf hat Anton noch keinen Kontakt zu Nachbarn.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h18',
                  statement: 'Der lange Weg zur Arbeit ärgert Anton.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h19',
                  statement: 'Antons Frau arbeitet im Dorf.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h20',
                  statement: 'Paula hat ihre Maschinen schon gekauft.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h21',
                  statement: 'Anton möchte bei Paula einen Tisch bestellen.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h22',
                  statement: 'Die beiden treffen sich am Sonntag.',
                  answer: false,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 4',
          instruction: 'ستسمع نقاشاً. من قال هذا؟',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Abend und willkommen bei „Diskussion am Mittwoch“. Unser Thema: Sollen Kinder Taschengeld bekommen? Bei mir sind die Lehrerin Frau Dahl und der Vater Herr Özkan. Frau Dahl, was meinen Sie?',
                ),
                ListeningLine(
                  'Unbedingt, und zwar ab der ersten Klasse. Nur wer eigenes Geld hat, lernt, damit umzugehen.',
                  voice: 1,
                ),
                ListeningLine(
                  'Mit sechs? Da kennen viele Kinder die Zahlen noch gar nicht richtig. Meine Söhne haben mit zehn das erste Mal Geld bekommen.',
                  voice: 2,
                ),
                ListeningLine(
                  'Ich habe als Kind mein ganzes Taschengeld für Sammelkarten ausgegeben und es nie bereut. Darf man denn bestimmen, was gekauft wird?',
                ),
                ListeningLine(
                  'Nein, das müssen die Kinder selbst entscheiden. Fehler gehören dazu.',
                  voice: 1,
                ),
                ListeningLine(
                  'Da sind wir uns einig. Mein Ältester hat einmal alles für ein Spielzeug ausgegeben, das nach einem Tag kaputt war. Das vergisst er nie.',
                  voice: 2,
                ),
                ListeningLine('Und Geld für gute Noten?'),
                ListeningLine(
                  'Bei uns gibt es das. Eine kleine Belohnung motiviert.',
                  voice: 2,
                ),
                ListeningLine(
                  'Das sehe ich in der Schule ganz anders. Dann lernen die Kinder nur noch für Geld und verlieren die Freude.',
                  voice: 1,
                ),
                ListeningLine('Und wie ist es mit Hilfe im Haushalt?'),
                ListeningLine(
                  'Dafür bezahle ich nichts. Den Tisch zu decken ist selbstverständlich.',
                  voice: 2,
                ),
                ListeningLine(
                  'Richtig, sonst fragt am Ende jeder: Was bekomme ich dafür? Problematisch finde ich übrigens, dass manche Familien sich Taschengeld gar nicht leisten können. Darüber sollte man in der Klasse sensibel sprechen.',
                  voice: 1,
                ),
                ListeningLine('Ein wichtiger Punkt. Vielen Dank Ihnen beiden!'),
              ],
              question: ChoiceQuestion(
                id: 'h23',
                question: 'Kinder sollten schon mit dem Schulanfang Taschengeld bekommen.',
                options: ['Moderatorin', 'Frau Dahl', 'Herr Özkan'],
                answer: 1,
                fixedOrder: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h24',
                  question:
                      'Sehr junge Kinder können mit Geld noch nichts anfangen.',
                  options: ['Moderatorin', 'Frau Dahl', 'Herr Özkan'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h25',
                  question:
                      'Als Kind habe ich mein Geld für Karten ausgegeben.',
                  options: ['Moderatorin', 'Frau Dahl', 'Herr Özkan'],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h26',
                  question: 'Mein Kind hat aus einem schlechten Kauf gelernt.',
                  options: ['Moderatorin', 'Frau Dahl', 'Herr Özkan'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h27',
                  question: 'Geld für gute Noten ist sinnvoll.',
                  options: ['Moderatorin', 'Frau Dahl', 'Herr Özkan'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h28',
                  question: 'Belohnungen nehmen Kindern den Spaß am Lernen.',
                  options: ['Moderatorin', 'Frau Dahl', 'Herr Özkan'],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h29',
                  question:
                      'Für Hilfe zu Hause gebe ich meinen Kindern kein Geld.',
                  options: ['Moderatorin', 'Frau Dahl', 'Herr Özkan'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h30',
                  question: 'Man muss auch an Familien mit wenig Geld denken.',
                  options: ['Moderatorin', 'Frau Dahl', 'Herr Özkan'],
                  answer: 1,
                  fixedOrder: true,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    WritingSection(
      timeLimit: Duration(minutes: 60),
      tasks: [
        WritingTask(
          id: 'w1',
          title: 'Aufgabe 1',
          instruction: 'اكتب نصّاً قصيراً، وتحدّث عن النقاط الثلاث.',
          prompt: 'Sie haben am letzten Wochenende einen Ausflug mit dem Zug gemacht. Eine Freundin konnte nicht mitkommen, weil sie arbeiten musste. Schreiben Sie ihr eine E-Mail (circa 80 Wörter).',
          points: [
            'Beschreiben Sie: Wohin sind Sie gefahren, und wie war es?',
            'Begründen Sie: Was hat Ihnen am besten gefallen und warum?',
            'Machen Sie einen Vorschlag für ein Treffen.',
          ],
          targetWords: 80,
          model: 'Liebe Hanna,\n\nschade, dass du am Wochenende arbeiten musstest! Wir sind mit dem Zug nach Bamberg gefahren. Die Fahrt hat nur zwei Stunden gedauert, und das Wetter war herrlich. Zuerst haben wir die Altstadt besichtigt, danach sind wir am Fluss spazieren gegangen.\n\nAm besten hat mir ein kleines Café in einer alten Mühle gefallen, weil man dort direkt am Wasser sitzt. Der Kuchen war auch lecker!\n\nHast du am Donnerstagabend Zeit? Dann könnten wir zusammen kochen, und ich zeige dir die Fotos.\n\nLiebe Grüße\nSelma',
        ),
        WritingTask(
          id: 'w2',
          title: 'Aufgabe 2',
          instruction: 'اكتب رأيك في الموضوع، مع الأسباب.',
          prompt: 'Sie haben im Fernsehen eine Sendung zum Thema „Einkaufen im Internet oder im Geschäft?“ gesehen. Schreiben Sie nun Ihre Meinung ins Online-Gästebuch der Sendung (circa 80 Wörter).',
          points: [
            'Ihre Meinung',
            'Ihre Gründe',
            'Ein Beispiel aus Ihrem Leben',
          ],
          targetWords: 80,
          model: 'Ich finde das Thema sehr interessant. Meiner Meinung nach hat beides Vorteile. Im Internet ist die Auswahl größer, und man spart Zeit. Trotzdem kaufe ich Kleidung lieber im Geschäft, weil ich sie dort anprobieren kann. Letztes Jahr habe ich Schuhe online bestellt. Sie waren zu klein, und ich musste zweimal zur Post gehen.\n\nAußerdem denke ich an die Geschäfte in unserer Stadt. Wenn alle nur noch online einkaufen, müssen sie schließen. Das wäre sehr schade, denn dann ist die Innenstadt leer.',
        ),
        WritingTask(
          id: 'w3',
          title: 'Aufgabe 3',
          instruction: 'اكتب رسالة رسمية، وتحدّث عن كل النقاط. لا تنسَ المخاطبة والخاتمة المناسبتين.',
          prompt: 'Ihre Kursleiterin, Frau Brückner, hat Sie zu einem Gespräch über Ihre Prüfung eingeladen. Zu dem Termin können Sie aber nicht kommen. Schreiben Sie an Frau Brückner (circa 40 Wörter).',
          points: [
            'Entschuldigen Sie sich höflich.',
            'Berichten Sie, warum Sie nicht kommen können.',
          ],
          targetWords: 40,
          model: 'Sehr geehrte Frau Brückner,\n\nvielen Dank für die Einladung zum Gespräch. Leider kann ich am Dienstag nicht kommen, weil ich einen wichtigen Termin beim Ausländeramt habe. Ich bitte um Entschuldigung. Könnten wir uns vielleicht am Mittwoch treffen?\n\nMit freundlichen Grüßen\nAnas Belhadj',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 15),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Teil 1: Gemeinsam etwas planen',
          instruction: 'خطّط مع شريكك. اقترح، وردّ على الاقتراح، ثم اتّفقا. تكلّم بالدورين إذا كنت وحدك.',
          prompt: 'Eine Freundin aus Ihrem Kurs liegt im Krankenhaus. Sie möchten sie zusammen besuchen und ihr etwas mitbringen. Planen Sie den Besuch.',
          points: [
            'Wann besuchen Sie sie?',
            'Wie kommen Sie hin?',
            'Was bringen Sie mit?',
            'Wie können Sie danach helfen?',
          ],
          phrases: [
            'Wir könnten doch …',
            'Das ist eine gute Idee, aber …',
            'Ich bin dafür, dass …',
          ],
          model: [
            ListeningLine(
              'Hast du gehört, dass Mira im Krankenhaus liegt? Wir könnten sie doch zusammen besuchen.',
            ),
            ListeningLine(
              'Ja, gern. Wie wäre es mit Samstagnachmittag?',
              voice: 1,
            ),
            ListeningLine(
              'Am Samstag bekommt sie sicher viel Besuch. Ich bin dafür, dass wir am Donnerstag nach dem Kurs gehen.',
            ),
            ListeningLine('Einverstanden. Fahren wir mit dem Bus?', voice: 1),
            ListeningLine(
              'Ja, die Linie sieben hält direkt vor der Klinik. Was bringen wir mit? Blumen?',
            ),
            ListeningLine(
              'Blumen sind auf manchen Stationen nicht erlaubt. Ich würde lieber ein Buch und Obst mitnehmen.',
              voice: 1,
            ),
            ListeningLine(
              'Gute Idee. Und vielleicht eine Karte, auf der alle aus dem Kurs unterschreiben.',
            ),
            ListeningLine(
              'Super! Und wie können wir ihr später helfen?',
              voice: 1,
            ),
            ListeningLine(
              'Wir könnten für sie einkaufen und ihr die Hausaufgaben erklären.',
            ),
            ListeningLine(
              'Genau. Dann besorge ich das Buch, und du kümmerst dich um die Karte.',
              voice: 1,
            ),
            ListeningLine('Abgemacht!'),
          ],
          checklist: [
            'قدّمتُ اقتراحين على الأقلّ.',
            'رددتُ على اقتراح شريكي وذكرتُ السبب.',
            'تحدّثنا عن كل النقاط.',
            'اتّفقنا في النهاية على قرار واضح.',
          ],
          answerTime: Duration(seconds: 180),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Teil 2: Ein Thema präsentieren',
          instruction: 'قدّم عرضاً قصيراً، وتحدّث عن كل النقاط بالترتيب.',
          prompt: 'Thema: „Brauchen Kinder ein Haustier?“ Präsentieren Sie das Thema mit fünf Folien.',
          points: [
            'Thema und Inhalt vorstellen',
            'Eigene Erfahrungen',
            'Situation in Ihrem Heimatland',
            'Vor- und Nachteile, eigene Meinung',
            'Schluss und Dank',
          ],
          phrases: [
            'In meiner Präsentation geht es um …',
            'In meinem Heimatland ist es üblich, dass …',
            'Ein Vorteil ist, dass … Dagegen spricht, dass …',
          ],
          model: [
            ListeningLine(
              'Guten Tag, in meiner Präsentation geht es um die Frage, ob Kinder ein Haustier brauchen. Zuerst erzähle ich von meinen Erfahrungen, dann von meinem Heimatland, danach spreche ich über Vor- und Nachteile, und am Ende sage ich meine Meinung. Als Kind hatte ich eine Katze. Ich habe sie jeden Tag gefüttert, und wenn ich traurig war, hat sie sich zu mir gelegt. In Tunesien leben viele Katzen auf der Straße. Auf dem Land haben die Familien oft Hunde oder Hühner, aber in den Stadtwohnungen sind Haustiere eher selten. Ein Vorteil ist, dass Kinder lernen, Verantwortung zu übernehmen. Außerdem sind sie nie allein. Dagegen spricht, dass Tiere Geld kosten und im Urlaub ein Problem sind. Oft müssen am Ende die Eltern die Arbeit machen. Ich finde, ein Haustier ist schön, aber nur, wenn die ganze Familie es will. Damit bin ich am Ende. Vielen Dank fürs Zuhören! Haben Sie Fragen?',
            ),
          ],
          checklist: [
            'بدأتُ بالموضوع وهيكل العرض، وختمتُ بشكر.',
            'تحدّثتُ عن كل النقاط بالترتيب.',
            'ذكرتُ إيجابيات وسلبيات.',
            'قلتُ رأيي بوضوح.',
            'استعملتُ روابط مثل [[außerdem]] و[[deshalb]] و[[obwohl]].',
          ],
          answerTime: Duration(seconds: 240),
        ),
        SpeakingTask(
          id: 's3',
          title: 'Teil 3: Über ein Thema sprechen',
          instruction:
              'بعد العرض: أجب عن أسئلة شريكك، ثم علّق على عرضه واطرح سؤالاً.',
          prompt: 'Ihre Partnerin hat über „Haustiere“ gesprochen. Geben Sie eine Rückmeldung und stellen Sie eine Frage. Antworten Sie dann auf eine Frage zu Ihrer Präsentation.',
          points: [
            'Rückmeldung geben',
            'Frage stellen',
            'Auf eine Frage antworten',
          ],
          phrases: [
            'Mir hat besonders gut gefallen, dass …',
            'Ich würde gern noch wissen, …',
            'Das ist eine gute Frage. …',
          ],
          model: [
            ListeningLine(
              'Vielen Dank für deine Präsentation. Mir hat besonders gut gefallen, dass du von deiner Katze erzählt hast. Ich würde gern noch wissen, ab welchem Alter ein Kind sich um ein Tier kümmern kann.',
            ),
            ListeningLine(
              'Das ist eine gute Frage. Ich denke, ab acht Jahren kann ein Kind ein Tier füttern. Trotzdem sollten die Eltern immer kontrollieren, ob alles in Ordnung ist.',
              voice: 1,
            ),
            ListeningLine('Danke, das sehe ich genauso.'),
          ],
          checklist: [
            'قلتُ شيئاً إيجابياً عن العرض.',
            'طرحتُ سؤالاً مفتوحاً.',
            'أجبتُ عن سؤال شريكي بأكثر من جملة.',
          ],
          answerTime: Duration(seconds: 90),
        ),
      ],
    ),
  ],
);
