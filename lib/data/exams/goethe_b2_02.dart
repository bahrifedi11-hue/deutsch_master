import '../../models/exam.dart';

/// «امتحان تدريبي على شكل Goethe B2 – رقم 2».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const goetheB2Exam02 = PracticeExam(
  id: 'goethe-b2-02',
  format: ExamFormat.goethe,
  levelCode: 'B2',
  number: 2,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 65),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction:
              'أربعة أشخاص يكتبون عن الموضوع نفسه. من ينطبق عليه السؤال؟',
          texts: [
            ReadingText(
              heading: 'Thema: Berufswechsel mit über vierzig',
              body: 'Vier Personen erzählen, warum sie noch einmal von vorn angefangen haben.',
            ),
            ReadingText(
              heading: 'a Volker',
              body: 'Zweiundzwanzig Jahre lang habe ich Versicherungen verkauft, und zwar erfolgreich. Dann wurde unsere Filiale geschlossen, und man bot mir eine Stelle dreihundert Kilometer entfernt an. Ich habe die Abfindung genommen und mich an der Pflegeschule beworben, mit 46! Meine Mitschüler hätten meine Kinder sein können. Beim Lernen musste ich doppelt so viel Zeit investieren wie sie, dafür hatte ich keine Scheu vor schwierigen Gesprächen. Finanziell war es ein tiefer Einschnitt; das Auto haben wir verkauft. Trotzdem gehe ich heute abends mit dem Gefühl nach Hause, gebraucht worden zu sein.',
            ),
            ReadingText(
              heading: 'b Roswitha',
              body: 'Eigentlich hatte ich nie vor zu wechseln. Ich war Lehrerin aus Überzeugung, bis meine Stimme nicht mehr mitmachte. Drei Operationen, danach war klar: Vor einer Klasse zu stehen ist vorbei. Ein halbes Jahr war ich wie gelähmt. Dass ich heute Stadtpläne für Blinde entwerfe, verdanke ich einem Zeitungsartikel, den mir mein Bruder geschickt hat. Meine Erfahrung mit Lernmaterial kommt mir dabei zugute. Was mir fehlt, ist der Lärm auf dem Flur, wer hätte das gedacht! Alle paar Monate besuche ich deshalb mein altes Kollegium.',
            ),
            ReadingText(
              heading: 'c Emre',
              body: 'Ich habe zehn Jahre neben meinem Bürojob Brot gebacken, erst für mich, dann für das halbe Haus. Irgendwann sagte meine Frau, entweder machst du das jetzt richtig, oder ich will wieder eine Küche ohne Mehlstaub. Also habe ich es zunächst mit zwei Tagen pro Woche probiert und die Stelle erst aufgegeben, als das Geschäft lief. Diese Vorsicht kann ich jedem empfehlen. Unterschätzt habe ich den Papierkram: Ich verbringe mehr Zeit mit Formularen als am Ofen. Urlaub hatte ich seit der Eröffnung keinen, und das macht mir allmählich Sorgen.',
            ),
            ReadingText(
              heading: 'd Cordula',
              body: 'Als Managerin hatte ich ein Büro mit Blick über die Stadt und sah meine Töchter nur schlafend. Der Zusammenbruch kam an einem ganz normalen Montag. In der Klinik fragte mich eine Ärztin, was ich als Kind gern gemacht hätte. Die Antwort war: Uhren zerlegen. Heute repariere ich sie in einem Raum, der kleiner ist als mein früherer Schreibtisch. Meine ehemaligen Kollegen halten mich für verrückt, einige beneiden mich aber heimlich. Ich verdiene ein Drittel, und es reicht. Bereut habe ich nur, dass ich nicht früher auf meinen Körper gehört habe.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l1',
              question: 'Wer hat den alten Beruf nur schrittweise aufgegeben?',
              letters: 'abcd',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l2',
              question: 'Wer hat durch jemanden aus der Familie von der neuen Tätigkeit erfahren?',
              letters: 'abcd',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l3',
              question: 'Wer hatte beim Lernen mehr Mühe als die anderen?',
              letters: 'abcd',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l4',
              question: 'Wer hat durch die Frage einer fremden Person etwas Wichtiges erkannt?',
              letters: 'abcd',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l5',
              question: 'Wer ärgert sich über die Bürokratie?',
              letters: 'abcd',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l6',
              question:
                  'Wer hat eine Stelle in einer anderen Gegend abgelehnt?',
              letters: 'abcd',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l7',
              question:
                  'Wer kann Kenntnisse aus dem früheren Beruf weiter nutzen?',
              letters: 'abcd',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l8',
              question: 'Wer sah die eigenen Kinder früher kaum?',
              letters: 'abcd',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l9',
              question:
                  'Wer vermisst etwas, das früher zum Arbeitsalltag gehörte?',
              letters: 'abcd',
              answer: 'b',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'في النص فراغات مرقّمة. أيّ جملة تناسب كل فراغ؟ تبقى جمل بلا استعمال.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Die Rückkehr der Straßenbahn',
              body: 'In den sechziger Jahren galt sie als Relikt: Eine Stadt nach der anderen riss ihre Schienen heraus, um Platz für Autos zu schaffen. [1] Heute wird vielerorts darüber nachgedacht, die Gleise wieder zu verlegen.\n\nDie Gründe liegen auf der Hand. Ein Zug ersetzt mehrere Busse und kommt mit weniger Personal aus. [2] Hinzu kommt ein psychologischer Effekt: Schienen vermitteln Verlässlichkeit. Eine Buslinie kann über Nacht gestrichen werden, eine Bahnstrecke nicht. [3]\n\nEinfach ist der Neubau trotzdem nicht. Von der ersten Idee bis zur Eröffnung vergehen oft fünfzehn Jahre. [4] Während der Bauzeit bleiben zudem die Kunden aus, was vor allem kleinen Läden zusetzt. In Wiesental etwa klagten elf Händler gemeinsam gegen die Stadt.\n\nDass es auch anders geht, zeigt das Beispiel Karstadt am See. [5] Bei wöchentlichen Treffen konnten sie Fragen stellen und die Lage der Haltestellen mitbestimmen. Die Linie wurde ein halbes Jahr früher fertig als geplant.\n\nOb sich die Rückkehr lohnt, hängt letztlich davon ab, wie dicht ein Gebiet besiedelt ist. [6] Dort bleibt der Bus die vernünftigere Lösung.',
            ),
            ReadingText(
              heading: 'Sätze',
              body: 'a Wohnungen und Geschäfte entstehen deshalb bevorzugt in der Nähe von Haltestellen.\nb Dort wurden die Anwohner von Beginn an einbezogen.\nc Angesichts fehlender Fahrer ist das ein gewichtiges Argument.\nd In dieser Zeit ändern sich Mehrheiten im Stadtrat und nicht selten auch die Kosten.\ne Seitdem fahren dort nur noch Pferdekutschen.\nf Wo nur wenige Menschen wohnen, fahren die Bahnen halb leer durch die Landschaft.\ng Man hielt das für den Fortschritt.\nh Viele Fahrgäste bevorzugen allerdings Sitzplätze am Fenster.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l10',
              question: 'Lücke 1',
              letters: 'abcdefgh',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l11',
              question: 'Lücke 2',
              letters: 'abcdefgh',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l12',
              question: 'Lücke 3',
              letters: 'abcdefgh',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l13',
              question: 'Lücke 4',
              letters: 'abcdefgh',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l14',
              question: 'Lücke 5',
              letters: 'abcdefgh',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l15',
              question: 'Lücke 6',
              letters: 'abcdefgh',
              answer: 'f',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Wenn das Dorf zum Hotel wird',
              body: 'Sankt Vigil im Winkel war vor zwanzig Jahren ein sterbender Ort. Die Schule hatte geschlossen, jedes dritte Haus stand leer. Einen Investor, der ein großes Hotel am Hang bauen wollte, schickten die Bewohner nach langen Debatten wieder fort. Stattdessen setzten sie eine Idee um, die aus Italien stammt: das verstreute Hotel. Die Zimmer liegen nicht in einem Gebäude, sondern in renovierten Häusern im ganzen Ort; die Rezeption befindet sich in der alten Post, gefrühstückt wird im Gasthaus.\n\nDer Erfolg hat selbst die Befürworter überrascht. Inzwischen sind die Betten an zweihundert Tagen im Jahr belegt, der Bäcker hat wieder geöffnet, und elf junge Familien sind zurückgekehrt. Dass die Schule erneut einen Lehrer bekam, wertet Bürgermeisterin Hildegard Aumann als wichtigsten Gewinn: „Ein Dorf ohne Kinder ist ein Museum.“\n\nDoch es gibt auch Schattenseiten. Je beliebter der Ort wird, desto teurer werden die Häuser. Zwei Einheimische, die bauen wollten, mussten ins Nachbartal ausweichen. Die Gemeinde hat daraufhin beschlossen, dass höchstens ein Viertel der Gebäude an Gäste vermietet werden darf. Einige Eigentümer sehen darin einen unzulässigen Eingriff und prüfen eine Klage.\n\nLässt sich das Modell übertragen? Tourismusforscher Lukas Greif ist zurückhaltend. Die meisten Gemeinden, die ihn um Rat fragten, brächten zwar schöne Häuser mit, aber keine Menschen, die sich über Jahre ehrenamtlich engagierten. Genau daran sei das Projekt anderswo gescheitert, nicht etwa am Geld. In Sankt Vigil hätten zwölf Bewohner drei Jahre lang jedes Wochenende gearbeitet, ehe der erste Gast kam. „So etwas kann man nicht kaufen“, sagt Greif.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l16',
              question: 'Wie reagierte das Dorf auf den Investor?',
              options: [
                'Es lehnte seinen Plan ab.',
                'Es bat ihn um ein kleineres Hotel.',
                'Es verkaufte ihm die leeren Häuser.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l17',
              question: 'Was ist das Besondere am Hotel?',
              options: [
                'Es liegt in der alten Schule.',
                'Es wurde von Italienern gebaut.',
                'Es ist auf mehrere Gebäude verteilt.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l18',
              question: 'Was hält die Bürgermeisterin für besonders wichtig?',
              options: [
                'dass der Bäcker offen hat',
                'dass es wieder Unterricht gibt',
                'dass viele Gäste kommen',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l19',
              question: 'Warum gibt es jetzt eine Obergrenze?',
              options: [
                'Wohnraum für Einheimische wurde knapp.',
                'Die Eigentümer verlangten sie.',
                'Die Gäste waren zu laut.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l20',
              question: 'Woran fehlt es laut Greif in anderen Orten?',
              options: [
                'an geeigneten Gebäuden',
                'an engagierten Bewohnern',
                'an finanziellen Mitteln',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l21',
              question: 'Welche Haltung hat der Autor zum Projekt?',
              options: [
                'Er rät davon ab.',
                'Er wirbt für einen Besuch.',
                'Er zeigt Erfolge und Probleme.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ التعليقات. أيّ عنوان يلخّص كل تعليق؟',
          texts: [
            ReadingText(
              heading:
                  'Thema: Sollte der öffentliche Nahverkehr kostenlos sein?',
              body: 'Leserinnen und Leser äußern sich.',
            ),
            ReadingText(
              heading: 'Kommentar 1',
              body: 'Umsonst gibt es nichts. Am Ende zahlen wir alle über die Steuern, auch der Bauer, bei dem der nächste Bus zwölf Kilometer entfernt hält. Gerecht ist das nicht.',
            ),
            ReadingText(
              heading: 'Kommentar 2',
              body: 'Morgens stehe ich schon jetzt eingequetscht zwischen Rucksäcken. Bevor man noch mehr Leute anlockt, müssten erst einmal zusätzliche Züge fahren.',
            ),
            ReadingText(
              heading: 'Kommentar 3',
              body: 'Meine Rente reicht gerade für das Nötigste. Wegen des Fahrpreises besuche ich meine Schwester nur einmal im Monat. Für Menschen wie mich wäre das ein Stück Freiheit.',
            ),
            ReadingText(
              heading: 'Kommentar 4',
              body: 'Was nichts kostet, wird nicht geschätzt. In unserer Partnerstadt hat man es versucht, und nach kurzer Zeit waren die Sitze zerschnitten und die Wagen voller Müll.',
            ),
            ReadingText(
              heading: 'Kommentar 5',
              body: 'Kein Automat, keine Kontrollen, kein Tarifdschungel mit sieben Zonen! Allein was man an Verwaltung einspart, würde einen Teil der Kosten decken.',
            ),
            ReadingText(
              heading: 'Kommentar 6',
              body: 'Autofahrer steigen nicht um, weil es billig ist, sondern wenn es schneller geht. Studien belegen, dass kostenlose Busse vor allem Fußgänger und Radfahrer anlocken.',
            ),
            ReadingText(
              heading: 'Aussagen',
              body: 'a Das Angebot muss zuerst ausgebaut werden.\nb Der Preis bringt niemanden dazu, das Auto stehen zu lassen.\nc Ärmere Menschen könnten mehr am Leben teilnehmen.\nd Die Landbevölkerung bezahlt mit, ohne etwas davon zu haben.\ne Die Fahrer sollten besser verdienen.\nf Man würde Bürokratie abbauen.\ng Kostenloses wird schlecht behandelt.\nh Touristen würden das System ausnutzen.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l22',
              question: 'Kommentar 1',
              letters: 'abcdefgh',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l23',
              question: 'Kommentar 2',
              letters: 'abcdefgh',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l24',
              question: 'Kommentar 3',
              letters: 'abcdefgh',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l25',
              question: 'Kommentar 4',
              letters: 'abcdefgh',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l26',
              question: 'Kommentar 5',
              letters: 'abcdefgh',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l27',
              question: 'Kommentar 6',
              letters: 'abcdefgh',
              answer: 'b',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'ما موضوع كل فقرة؟ اختر العنوان المناسب.',
          texts: [
            ReadingText(
              heading: 'Teilnahmebedingungen der Sommerakademie',
              body: 'Auszug aus den Bedingungen.',
            ),
            ReadingText(
              heading: '§ 1',
              body: 'Mit der Bestätigung per E-Mail kommt der Vertrag zustande. Der Platz ist jedoch erst gesichert, wenn die Anzahlung von 20 Prozent eingegangen ist. Geht sie nicht innerhalb von zehn Tagen ein, wird der Platz an die nächste Person auf der Warteliste vergeben.',
            ),
            ReadingText(
              heading: '§ 2',
              body: 'Treten Sie bis sechs Wochen vor Beginn zurück, erstatten wir den vollen Betrag abzüglich 30 Euro. Danach fallen 50 Prozent der Gebühr an, es sei denn, Sie benennen eine Ersatzperson, die die Voraussetzungen erfüllt.',
            ),
            ReadingText(
              heading: '§ 3',
              body: 'Während der Akademie entstehen Aufnahmen für unsere Internetseite. Sollten Sie nicht abgebildet werden wollen, teilen Sie uns dies bitte am ersten Tag mit; Sie erhalten dann ein farbiges Namensschild, das unser Team erkennt.',
            ),
            ReadingText(
              heading: 'Überschriften',
              body: 'a Unterkunft und Verpflegung\nb Absage durch Teilnehmende\nc Zertifikate\nd Fotos und Datenschutz\ne Verbindliche Anmeldung\nf Versicherung\ng Programmänderungen\nh Hausordnung',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l28',
              question: '§ 1',
              letters: 'abcdefgh',
              answer: 'e',
            ),
            LetterQuestion(
              id: 'l29',
              question: '§ 2',
              letters: 'abcdefgh',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l30',
              question: '§ 3',
              letters: 'abcdefgh',
              answer: 'd',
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
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine('Du wolltest doch heute zum Elternabend?'),
                ListeningLine(
                  'Der wurde verschoben. Die Klassenlehrerin hat sich beim Skifahren die Schulter gebrochen.',
                  voice: 1,
                ),
                ListeningLine('Oh nein! Wer unterrichtet denn jetzt?'),
                ListeningLine(
                  'Der Direktor persönlich. Die Kinder sind begeistert, weil er so viele Witze erzählt.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h1',
                statement: 'Die Lehrerin fehlt wegen einer Fortbildung.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h2',
                  question: 'Wie finden die Kinder die Vertretung?',
                  options: ['langweilig', 'unterhaltsam', 'streng'],
                  answer: 1,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Achtung, eine Verbraucherinformation: Die Firma Lumina ruft ihre Tischlampe „Stella“ zurück. Bei einigen Geräten kann das Kabel überhitzen. Kunden werden gebeten, die Lampe nicht mehr zu benutzen und sie im Geschäft abzugeben. Der Kaufpreis wird erstattet, auch ohne Rechnung.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h3',
                statement: 'Von der Lampe geht eine Gefahr aus.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h4',
                  question: 'Was sollen Kunden tun?',
                  options: [
                    'die Lampe zurückbringen',
                    'die Rechnung einschicken',
                    'das Kabel austauschen',
                  ],
                  answer: 0,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine('Personalabteilung, Sommerfeld?'),
                ListeningLine(
                  'Guten Tag, hier Nowicki. Ich hatte mich auf die Stelle im Lager beworben und wollte fragen, ob es schon eine Entscheidung gibt.',
                  voice: 1,
                ),
                ListeningLine(
                  'Die Stelle im Lager ist leider vergeben. Aber Ihre Unterlagen haben uns gefallen. Könnten Sie sich vorstellen, im Kundendienst zu arbeiten?',
                ),
                ListeningLine('Durchaus.', voice: 1),
                ListeningLine('Dann kommen Sie doch am Montag vorbei.'),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                statement: 'Herr Nowicki bekommt die Stelle im Lager.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h6',
                  question: 'Was wird ihm angeboten?',
                  options: [
                    'eine Stelle als Fahrer',
                    'ein Praktikum',
                    'ein Gespräch über eine andere Stelle',
                  ],
                  answer: 2,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Willkommen zu den Nachrichten aus der Region. Der Streit um den alten Wasserturm ist beigelegt. Er wird weder abgerissen noch verkauft, sondern der Kletterverein darf ihn dreißig Jahre lang nutzen. Im Gegenzug übernimmt der Verein die Sanierung der Fassade.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                statement: 'Der Turm bleibt stehen.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h8',
                  question: 'Was macht der Kletterverein?',
                  options: [
                    'Er kauft den Turm.',
                    'Er kümmert sich um die Außenwand.',
                    'Er baut einen neuen Turm.',
                  ],
                  answer: 1,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine('Und, wie fandest du das Stück?'),
                ListeningLine(
                  'Die Schauspieler waren großartig, vor allem die Hauptdarstellerin. Aber warum musste das drei Stunden dauern?',
                  voice: 1,
                ),
                ListeningLine(
                  'Mich hat eher gestört, dass man hinten kaum etwas verstanden hat.',
                ),
                ListeningLine(
                  'Ja, das auch. In der Pause sind etliche gegangen.',
                  voice: 1,
                ),
                ListeningLine('Wir haben wenigstens durchgehalten!'),
              ],
              question: TrueFalseQuestion(
                id: 'h9',
                statement:
                    'Die beiden haben das Theater in der Pause verlassen.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h10',
                  question: 'Was hat beide gestört?',
                  options: ['die Schauspieler', 'der Preis', 'die Akustik'],
                  answer: 2,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Heute zu Gast: Jasper Holm, der in Städten nach essbaren Pflanzen sucht und Führungen anbietet. Herr Holm, kann man in der Stadt wirklich Essen finden?',
                ),
                ListeningLine(
                  'Mehr, als man denkt. Bärlauch im Park, Nüsse an der Straße, Kräuter zwischen Pflastersteinen.',
                  voice: 1,
                ),
                ListeningLine('Wie sind Sie darauf gekommen?'),
                ListeningLine(
                  'Durch meine Großmutter. Für sie war das nach dem Krieg keine Mode, sondern Notwendigkeit. Als sie starb, habe ich ihr Notizbuch geerbt.',
                  voice: 1,
                ),
                ListeningLine(
                  'Sind Pflanzen neben der Straße nicht voller Schadstoffe?',
                ),
                ListeningLine(
                  'An stark befahrenen Straßen würde ich nichts pflücken. Aber Untersuchungen zeigen, dass Früchte am Baum oft weniger belastet sind als gedacht. Gründlich waschen sollte man trotzdem.',
                  voice: 1,
                ),
                ListeningLine('Wer kommt zu Ihren Führungen?'),
                ListeningLine(
                  'Früher überwiegend Rentner. Seit einiger Zeit sind es junge Leute, die genug haben von in Plastik verpackten Salaten.',
                  voice: 1,
                ),
                ListeningLine('Gab es schon gefährliche Verwechslungen?'),
                ListeningLine(
                  'Bei mir nicht. Aber Bärlauch sieht giftigen Maiglöckchen zum Verwechseln ähnlich. Mein Grundsatz lautet: Was ich nicht hundertprozentig kenne, bleibt stehen. Apps vertraue ich da nicht.',
                  voice: 1,
                ),
                ListeningLine('Darf man denn überall pflücken?'),
                ListeningLine(
                  'Kleine Mengen für den Eigenbedarf sind meist erlaubt. In Naturschutzgebieten ist es verboten, und dass man nicht in fremde Gärten steigt, versteht sich von selbst.',
                  voice: 1,
                ),
                ListeningLine('Leben Sie davon?'),
                ListeningLine(
                  'Von den Führungen allein nicht. Drei Tage pro Woche arbeite ich in einem Buchladen. Das ist mir ganz recht, sonst würde aus der Freude eine Pflicht.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                question: 'Wodurch wurde Herrn Holms Interesse geweckt?',
                options: [
                  'durch eine Verwandte',
                  'durch einen Modetrend',
                  'durch sein Studium',
                ],
                answer: 0,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h12',
                  question: 'Was sagt er über Schadstoffe?',
                  options: [
                    'Waschen ist überflüssig.',
                    'Das Problem wird teilweise überschätzt.',
                    'Stadtpflanzen sollte man nie essen.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h13',
                  question: 'Wie hat sich sein Publikum verändert?',
                  options: [
                    'Es ist kleiner geworden.',
                    'Es ist älter geworden.',
                    'Es ist jünger geworden.',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h14',
                  question: 'Was ist sein wichtigster Rat?',
                  options: [
                    'nur sicher bekannte Pflanzen zu nehmen',
                    'eine App zu benutzen',
                    'keinen Bärlauch zu essen',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h15',
                  question: 'Wo ist das Sammeln nicht erlaubt?',
                  options: [
                    'an kleinen Straßen',
                    'in geschützten Gebieten',
                    'in allen Parks',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h16',
                  question: 'Warum arbeitet er auch im Buchladen?',
                  options: [
                    'Das Geld reicht sonst nicht, und er behält den Spaß.',
                    'Er schreibt ein Buch über Pflanzen.',
                    'Er möchte die Führungen bald aufgeben.',
                  ],
                  answer: 0,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 3',
          instruction: 'ستسمع نقاشاً. من قال هذا؟',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo und willkommen bei „Zur Sache“. Kameras an öffentlichen Plätzen, ja oder nein? Das diskutiere ich mit der Anwältin Sabine Roth und dem Polizisten Uwe Brandt. Herr Brandt, was bringen Kameras?',
                ),
                ListeningLine(
                  'Sie verhindern nicht jede Tat, da mache ich mir nichts vor. Aber sie helfen uns enorm, Täter zu finden.',
                  voice: 2,
                ),
                ListeningLine(
                  'Dafür werden allerdings tausende Unschuldige gefilmt. Wer nichts getan hat, hat ein Recht darauf, unbeobachtet zu bleiben.',
                  voice: 1,
                ),
                ListeningLine(
                  'Mir ist, ehrlich gesagt, nachts am Bahnhof wohler, wenn ich eine Kamera sehe.',
                ),
                ListeningLine(
                  'Das Gefühl kann ich nachvollziehen, aber es täuscht. Eine Kamera eilt Ihnen nicht zu Hilfe. Mehr Licht und Menschen vor Ort wären wirksamer.',
                  voice: 1,
                ),
                ListeningLine(
                  'Mehr Personal hätte ich auch gern! Nur finden wir keine Bewerber.',
                  voice: 2,
                ),
                ListeningLine('Was geschieht eigentlich mit den Aufnahmen?'),
                ListeningLine(
                  'Bei uns werden sie nach zweiundsiebzig Stunden gelöscht, sofern nichts passiert ist.',
                  voice: 2,
                ),
                ListeningLine(
                  'Auf dem Papier. Ich hatte einen Mandanten, dessen Bilder nach zwei Monaten noch vorhanden waren. Wer kontrolliert das?',
                  voice: 1,
                ),
                ListeningLine(
                  'So etwas darf nicht vorkommen, da gebe ich Ihnen recht. Eine unabhängige Stelle, die das prüft, würde ich begrüßen.',
                  voice: 2,
                ),
                ListeningLine(
                  'Könnten Sie, Frau Roth, unter dieser Bedingung zustimmen?',
                ),
                ListeningLine(
                  'An einzelnen Orten mit nachweislich vielen Straftaten, ja, und zeitlich begrenzt. Flächendeckend niemals.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h17',
                question: 'Kameras sind nützlich, um Verbrechen aufzuklären.',
                options: ['Moderator', 'Frau Roth', 'Herr Brandt'],
                answer: 2,
                fixedOrder: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h18',
                  question: 'Kameras geben mir ein Gefühl von Sicherheit.',
                  options: ['Moderator', 'Frau Roth', 'Herr Brandt'],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h19',
                  question: 'Bessere Beleuchtung hilft mehr als Kameras.',
                  options: ['Moderator', 'Frau Roth', 'Herr Brandt'],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h20',
                  question: 'Es fehlt an Menschen, die diesen Beruf ergreifen wollen.',
                  options: ['Moderator', 'Frau Roth', 'Herr Brandt'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h21',
                  question: 'Ich kenne einen Fall, in dem die Regeln verletzt wurden.',
                  options: ['Moderator', 'Frau Roth', 'Herr Brandt'],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h22',
                  question: 'Eine externe Kontrolle wäre gut.',
                  options: ['Moderator', 'Frau Roth', 'Herr Brandt'],
                  answer: 2,
                  fixedOrder: true,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 4',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Abend, meine Damen und Herren. Mein Thema heute ist die Langeweile, und ich hoffe, dass Sie sie in der nächsten Viertelstunde nicht am eigenen Leib erfahren. Langeweile hat einen schlechten Ruf. Schon mittelalterliche Mönche fürchteten sie als eine Art Dämon, der sie mittags vom Gebet abhielt. Heute vertreiben wir sie meist innerhalb von Sekunden, indem wir zum Telefon greifen. In einem viel zitierten Experiment sollten Versuchspersonen eine Viertelstunde lang allein in einem leeren Raum sitzen. Das Einzige, was sie tun konnten, war, sich selbst einen leichten Stromschlag zu geben. Zwei Drittel der Männer und ein Viertel der Frauen drückten tatsächlich auf den Knopf, lieber Schmerz als gar nichts! Dabei ist Langeweile nützlich. Sie meldet uns, dass das, was wir gerade tun, keine Bedeutung für uns hat. Insofern gleicht sie dem Hunger: unangenehm, aber sinnvoll. In einer anderen Studie mussten Teilnehmer zunächst Nummern aus einem Telefonbuch abschreiben. Anschließend hatten sie deutlich originellere Ideen als eine Vergleichsgruppe, die sofort beginnen durfte. Offenbar fängt der Geist an zu wandern, wenn er unterfordert ist. Bedeutet das, wir sollten Kinder sich selbst überlassen? In Maßen, ja. Viele Eltern füllen den Nachmittag ihrer Kinder lückenlos mit Kursen, aus Angst, etwas zu versäumen. Kinder aber, die nie Leerlauf haben, lernen nicht, sich selbst zu beschäftigen. Unterscheiden muss man allerdings zwischen der vorübergehenden Langeweile und einer dauerhaften inneren Leere. Letztere kann auf eine Depression hinweisen und gehört in ärztliche Hände. Zum Schluss ein praktischer Vorschlag: Lassen Sie das Telefon auf dem Heimweg einmal in der Tasche. Schauen Sie aus dem Fenster, und warten Sie ab, was geschieht. Vielleicht nichts. Vielleicht aber auch Ihre beste Idee der Woche.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h23',
                question: 'Was sagt die Rednerin über die Mönche?',
                options: [
                  'Sie kannten keine Langeweile.',
                  'Sie suchten die Langeweile.',
                  'Sie sahen Langeweile als Gefahr.',
                ],
                answer: 2,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h24',
                  question: 'Was zeigte das Experiment im leeren Raum?',
                  options: [
                    'Stromschläge fördern die Konzentration.',
                    'Viele ertragen Nichtstun kaum.',
                    'Frauen langweilen sich schneller.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h25',
                  question: 'Warum vergleicht sie Langeweile mit Hunger?',
                  options: [
                    'Beides kann man nicht kontrollieren.',
                    'Beides tritt gleichzeitig auf.',
                    'Beides ist ein hilfreiches Signal.',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h26',
                  question: 'Was passierte nach dem Abschreiben der Nummern?',
                  options: [
                    'Die Teilnehmer waren kreativer.',
                    'Die Teilnehmer schliefen ein.',
                    'Die Teilnehmer machten mehr Fehler.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h27',
                  question: 'Was kritisiert sie an manchen Eltern?',
                  options: [
                    'Sie kümmern sich zu wenig.',
                    'Sie planen zu viele Aktivitäten.',
                    'Sie erlauben zu viel Fernsehen.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h28',
                  question: 'Was lernen Kinder durch freie Zeit?',
                  options: [
                    'sich allein zu beschäftigen',
                    'mit anderen zu streiten',
                    'besser zu schlafen',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h29',
                  question: 'Wann sollte man Hilfe suchen?',
                  options: [
                    'wenn man keine Ideen hat',
                    'wenn man sich beim Arbeiten langweilt',
                    'wenn das Gefühl nicht mehr verschwindet',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h30',
                  question: 'Welchen Rat gibt sie zum Schluss?',
                  options: [
                    'unterwegs auf das Handy zu verzichten',
                    'zu Fuß nach Hause zu gehen',
                    'jede Woche Ideen aufzuschreiben',
                  ],
                  answer: 0,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    WritingSection(
      timeLimit: Duration(minutes: 75),
      tasks: [
        WritingTask(
          id: 'w1',
          title: 'Aufgabe 1: Forumsbeitrag',
          instruction: 'اكتب رأيك في الموضوع، مع الأسباب.',
          prompt: 'Sie schreiben einen Beitrag für ein Online-Forum zum Thema „Billige Kleidung: Darf man das noch kaufen?“ (mindestens 150 Wörter).',
          points: [
            'Äußern Sie Ihre Meinung zu sehr billiger Kleidung.',
            'Begründen Sie, warum so viele Menschen sie kaufen.',
            'Nennen Sie andere Möglichkeiten, sich günstig zu kleiden.',
            'Nennen Sie Vorteile dieser Möglichkeiten.',
          ],
          targetWords: 150,
          model: 'Ein T-Shirt für drei Euro: Da freut man sich zunächst, doch irgendjemand bezahlt den wahren Preis. Meistens sind es die Näherinnen, die für wenig Geld zwölf Stunden am Tag arbeiten, und die Umwelt, die durch Farben und lange Transporte belastet wird.\n\nTrotzdem möchte ich niemanden verurteilen. Wer wenig verdient oder drei Kinder hat, die ständig wachsen, hat oft keine Wahl. Außerdem wechselt die Mode heute so schnell, dass besonders Jugendliche unter Druck stehen, immer etwas Neues zu tragen.\n\nEs gibt jedoch Alternativen. Ich selbst kaufe seit zwei Jahren fast nur noch gebrauchte Kleidung, entweder im Secondhandladen oder über das Internet. Einmal im Jahr organisiere ich mit Freundinnen einen Tauschabend, bei dem jede mitbringt, was sie nicht mehr anzieht.\n\nDer Vorteil liegt auf der Hand: Man spart Geld, die Sachen werden länger genutzt, und man findet Stücke, die sonst niemand hat. Nebenbei macht so ein Abend auch noch viel mehr Spaß als das Gedränge im Kaufhaus.\n\nWas sind eure Erfahrungen?',
        ),
        WritingTask(
          id: 'w2',
          title: 'Aufgabe 2: Nachricht',
          instruction: 'اكتب رسالة رسمية، وتحدّث عن كل النقاط. لا تنسَ المخاطبة والخاتمة المناسبتين.',
          prompt: 'Sie arbeiten in einem Hotel. Eine Kollegin ist krank geworden, und Sie sollen ihre Schichten am Wochenende übernehmen. Sie haben aber eine Prüfung zu schreiben. Schreiben Sie an Ihren Vorgesetzten, Herrn Falkner (mindestens 100 Wörter).',
          points: [
            'Zeigen Sie Verständnis für die Situation.',
            'Erklären Sie, warum Sie nicht arbeiten können.',
            'Bitten Sie um Verständnis.',
            'Schlagen Sie eine Lösung vor.',
          ],
          targetWords: 100,
          model: 'Sehr geehrter Herr Falkner,\n\nich habe erfahren, dass Frau Seifert erkrankt ist und Sie dringend jemanden für das Wochenende suchen. Mir ist klar, dass das Haus wegen der Messe ausgebucht ist und die Lage für Sie nicht einfach ist.\n\nLeider kann ich die beiden Schichten nicht übernehmen, da ich am Montag um acht Uhr meine Abschlussprüfung an der Hotelfachschule habe. Die letzten zwei Tage brauche ich unbedingt zum Lernen. Ich hoffe sehr auf Ihr Verständnis.\n\nUm das Team trotzdem zu unterstützen, könnte ich am Freitag vier Stunden länger bleiben und ab Dienstag alle Frühschichten von Frau Seifert machen. Außerdem hat mir Herr Danić gesagt, dass er am Samstag einspringen würde. Wäre Ihnen damit geholfen?\n\nMit freundlichen Grüßen\nNabil Othmani',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 15),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Teil 1: Vortrag halten',
          instruction: 'قدّم عرضاً قصيراً، وتحدّث عن كل النقاط بالترتيب.',
          prompt: 'Thema: „Wohnformen im Alter“. Halten Sie einen Vortrag von etwa vier Minuten.',
          points: [
            'Beschreiben Sie verschiedene Wohnformen.',
            'Beschreiben Sie eine Wohnform genauer.',
            'Nennen Sie Vor- und Nachteile und bewerten Sie diese.',
          ],
          phrases: [
            'Zunächst gebe ich einen Überblick über …',
            'Als Beispiel möchte ich … anführen.',
            'Mein Fazit lautet: …',
          ],
          model: [
            ListeningLine(
              'Guten Tag, das Thema meines Vortrags sind Wohnformen im Alter. Zunächst gebe ich einen Überblick, danach gehe ich auf eine Form genauer ein, und am Ende bewerte ich sie. Die meisten älteren Menschen möchten in ihrer eigenen Wohnung bleiben, oft mit Unterstützung eines Pflegedienstes. Andere ziehen zu ihren Kindern oder in ein Seniorenheim. Immer häufiger entstehen auch Hausgemeinschaften, in denen Jung und Alt zusammenleben. Als Beispiel möchte ich ein solches Mehrgenerationenhaus anführen, das ich in Freiburg besucht habe. Dort hat jede Partei eine eigene Wohnung, aber es gibt eine gemeinsame Küche und einen Garten. Eine siebzigjährige Bewohnerin holt die Kinder der Nachbarn vom Kindergarten ab, und dafür erledigt deren Vater ihre schweren Einkäufe. Der Vorteil ist offensichtlich: Niemand vereinsamt, und Hilfe ist immer in der Nähe. Allerdings muss man Kompromisse schließen, etwa wenn die Kinder mittags laut sind. Schwierig wird es außerdem, wenn jemand rund um die Uhr gepflegt werden muss; das können Nachbarn nicht leisten. In meinem Heimatland Tunesien ist es noch üblich, dass die Großeltern bei der Familie leben, doch in den Städten wird das wegen der kleinen Wohnungen schwieriger. Mein Fazit lautet: Solche Hausgemeinschaften sind eine wunderbare Ergänzung, aber kein Ersatz für gute Pflege. Vielen Dank für Ihre Aufmerksamkeit.',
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
          id: 's2',
          title: 'Teil 2: Diskussion führen',
          instruction: 'ناقش السؤال: رأيك، والأسباب، والردّ على الرأي الآخر.',
          prompt: 'Diskutieren Sie mit Ihrem Partner die Frage: „Sollte das Studium für alle verpflichtend ein Auslandssemester enthalten?“',
          points: [
            'Tauschen Sie Ihren Standpunkt und Ihre Argumente aus.',
            'Reagieren Sie auf die Argumente des Partners.',
            'Fassen Sie am Ende zusammen: Sind Sie dafür oder dagegen?',
          ],
          phrases: [
            'Dafür spricht vor allem, dass …',
            'Das mag sein, aber …',
            'Unterm Strich bin ich …',
          ],
          model: [
            ListeningLine(
              'Ich finde die Idee gut. Dafür spricht vor allem, dass man selbstständiger wird und eine Sprache viel schneller lernt.',
            ),
            ListeningLine(
              'Das mag sein, aber eine Pflicht halte ich für ungerecht. Viele Studierende müssen nebenbei arbeiten oder haben Kinder.',
              voice: 1,
            ),
            ListeningLine('Man könnte ihnen ein Stipendium geben.'),
            ListeningLine(
              'Und wer kümmert sich um die Kinder? Es gibt Situationen, die man nicht mit Geld lösen kann.',
              voice: 1,
            ),
            ListeningLine(
              'Da hast du einen Punkt. Trotzdem würden ohne Pflicht wieder nur diejenigen gehen, die ohnehin reiche Eltern haben.',
            ),
            ListeningLine(
              'Dann sollte man die Hürden abbauen, statt alle zu zwingen. Ein kürzerer Aufenthalt von vier Wochen wäre auch schon wertvoll.',
              voice: 1,
            ),
            ListeningLine('Das wäre ein guter Kompromiss.'),
            ListeningLine(
              'Also halten wir fest: Wir sind beide für mehr Austausch.',
              voice: 1,
            ),
            ListeningLine(
              'Genau. Unterm Strich bin ich aber jetzt auch gegen eine Pflicht, solange nicht alle dieselben Chancen haben.',
            ),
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
