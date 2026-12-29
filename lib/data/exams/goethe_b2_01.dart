import '../../models/exam.dart';

/// «امتحان تدريبي على شكل Goethe B2 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const goetheB2Exam01 = PracticeExam(
  id: 'goethe-b2-01',
  format: ExamFormat.goethe,
  levelCode: 'B2',
  number: 1,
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
              heading: 'Thema: Leben ohne festen Wohnsitz',
              body: 'Vier Personen berichten, wie es ist, dauerhaft unterwegs zu leben.',
            ),
            ReadingText(
              heading: 'a Henrike',
              body: 'Vor drei Jahren habe ich meine Wohnung gekündigt und bin in einen umgebauten Lieferwagen gezogen. Ausschlaggebend war nicht die Abenteuerlust, sondern schlicht die Miete, die mehr als die Hälfte meines Gehalts verschlungen hat. Als Übersetzerin brauche ich nur einen Laptop und eine stabile Verbindung. Letztere ist allerdings die größte Herausforderung: Ich habe schon auf Friedhöfen und in Schwimmbadcafés gearbeitet, weil es nur dort Empfang gab. Was mich überrascht hat: Einsam bin ich nie. An jedem Stellplatz trifft man Menschen, die einem ungefragt helfen. Einen Fernseher oder einen vollen Kleiderschrank vermisse ich nicht, wohl aber eine Badewanne im Winter.',
            ),
            ReadingText(
              heading: 'b Joris',
              body: 'Meine Freunde halten mich für einen Glückspilz, der ewig Ferien macht. Tatsächlich arbeite ich mehr als früher, nur eben am Strand von Portugal oder in einem Café in Tallinn. Ich programmiere, und meine Kunden wissen oft gar nicht, wo ich bin. Am Anfang fand ich das berauschend. Mittlerweile merke ich, dass Freundschaften unter der Entfernung leiden. Zum vierzigsten Geburtstag meines Bruders habe ich es nicht geschafft, das nagt bis heute an mir. Nächstes Jahr suche ich mir deshalb ein Zimmer in Kiel, als Basis, zu der ich zurückkehren kann.',
            ),
            ReadingText(
              heading: 'c Mechthild',
              body: 'Als mein Mann starb, war das Haus plötzlich viel zu groß. Meine Tochter hätte es gern gesehen, dass ich zu ihr ziehe. Stattdessen habe ich mit 67 ein Hausboot gekauft, ohne je eines gesteuert zu haben! Den Führerschein dafür habe ich im selben Frühjahr gemacht, als Älteste im Kurs. Natürlich gibt es Tage, an denen der Motor streikt und ich fluche. Aber ich habe gelernt, Dinge selbst zu reparieren, die früher immer mein Mann erledigt hat. Das hat mir ein Selbstvertrauen gegeben, das ich vorher nicht kannte. Im Winter liege ich fest in einem Hafen, wo mich meine Enkel besuchen.',
            ),
            ReadingText(
              heading: 'd Arvid',
              body: 'Wir sind zu viert unterwegs, zwei Erwachsene, zwei Schulkinder. Das setzt voraus, dass man die Behörden überzeugt, denn in Deutschland gilt Schulpflicht. Ein halbes Jahr lang haben wir Anträge geschrieben. Jetzt unterrichten wir die Kinder unterwegs selbst und schicken ihre Arbeiten an eine Fernschule. Kritik hören wir oft: Den Kindern fehlten Gleichaltrige. Da ist etwas dran, deshalb bleiben wir inzwischen immer mehrere Wochen an einem Ort. Finanziert haben wir das Ganze durch den Verkauf unseres Ladens. In zwei Jahren ist das Geld aufgebraucht, und dann sehen wir weiter.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l1',
              question: 'Wer musste vor der Abreise viel Papierkram erledigen?',
              letters: 'abcd',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l2',
              question: 'Wer hat sich aus finanziellen Gründen für diese Lebensform entschieden?',
              letters: 'abcd',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l3',
              question: 'Wer bereut es, ein Familienfest verpasst zu haben?',
              letters: 'abcd',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l4',
              question: 'Wer hat etwas gelernt, worum sich vorher jemand anders gekümmert hat?',
              letters: 'abcd',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l5',
              question: 'Wer plant, bald wieder einen festen Ort zu haben?',
              letters: 'abcd',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l6',
              question:
                  'Wer hat Schwierigkeiten, überall ins Internet zu kommen?',
              letters: 'abcd',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l7',
              question:
                  'Wer hat auf Kritik reagiert und seine Reiseweise geändert?',
              letters: 'abcd',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l8',
              question: 'Wer hat den Wunsch eines Kindes nicht erfüllt?',
              letters: 'abcd',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l9',
              question: 'Wer findet, dass andere ein falsches Bild von seinem Alltag haben?',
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
              heading: 'Warum wir vergessen',
              body: 'Wer kennt das nicht: Man geht in die Küche und weiß plötzlich nicht mehr, was man dort wollte. [1] Forscher sehen das anders. Für sie ist das Vergessen kein Fehler, sondern eine Leistung des Gehirns.\n\nJeden Tag strömen unzählige Eindrücke auf uns ein. [2] Deshalb sortiert das Gehirn aus, und zwar vor allem im Schlaf. Was selten gebraucht wird, verblasst; was mit starken Gefühlen verbunden ist, bleibt. [3] An das Mittagessen vom vorletzten Dienstag dagegen erinnert sich kaum jemand.\n\nWie wichtig dieser Vorgang ist, zeigen Menschen, die fast nichts vergessen können. [4] Viele von ihnen beschreiben ihre Erinnerungen als Last, weil alte Kränkungen so frisch bleiben wie am ersten Tag.\n\nBeim Lernen lässt sich dieses Wissen nutzen. Wer Vokabeln an einem einzigen Abend paukt, wird die meisten bald verlieren. [5] Mit jeder Wiederholung signalisiert man dem Gehirn, dass die Information gebraucht wird.\n\nUnd die Sache mit der Küche? Auch dafür gibt es eine Erklärung. [6] Es hilft, einfach zurückzugehen: Oft fällt einem dort wieder ein, was man holen wollte.',
            ),
            ReadingText(
              heading: 'Sätze',
              body: 'a Besser ist es, den Stoff auf mehrere Tage zu verteilen.\nb Würden wir sie alle speichern, könnten wir Wichtiges nicht mehr von Unwichtigem trennen.\nc Beim Wechsel in einen anderen Raum schließt das Gehirn offenbar mit der alten Situation ab.\nd Deshalb wissen die meisten noch genau, wo sie ihren ersten Kuss bekommen haben.\ne Schlaf wird in unserer Gesellschaft grundsätzlich überschätzt.\nf Viele ärgern sich dann über ihr schlechtes Gedächtnis.\ng Sie wissen noch Jahre später, was sie an einem beliebigen Tag getragen haben.\nh Aus diesem Grund sollte man in der Küche möglichst wenig essen.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l10',
              question: 'Lücke 1',
              letters: 'abcdefgh',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l11',
              question: 'Lücke 2',
              letters: 'abcdefgh',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l12',
              question: 'Lücke 3',
              letters: 'abcdefgh',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l13',
              question: 'Lücke 4',
              letters: 'abcdefgh',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l14',
              question: 'Lücke 5',
              letters: 'abcdefgh',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l15',
              question: 'Lücke 6',
              letters: 'abcdefgh',
              answer: 'c',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Der stille Boom der Leihräder',
              body: 'Als vor einigen Jahren tausende bunte Leihräder in den Städten auftauchten, war die Empörung groß. Räder lagen in Flüssen, blockierten Gehwege und wurden zum Symbol einer gescheiterten Idee. Die meisten Anbieter verschwanden so schnell, wie sie gekommen waren. Umso erstaunlicher ist, was sich seitdem fast unbemerkt entwickelt hat: In mehr als neunzig Kommunen gibt es heute Leihsysteme, die funktionieren, und die Zahl der Fahrten steigt jährlich.\n\nDer Unterschied liegt vor allem darin, wer dahintersteht. Waren es damals Investoren, die in erster Linie Nutzerdaten sammeln wollten, sind es heute meist die Verkehrsbetriebe selbst. Sie haben ein Interesse daran, dass die Räder gepflegt werden, denn sie sollen Busse und Bahnen ergänzen. In vielen Städten ist die erste halbe Stunde im Monatsticket enthalten. Entsprechend werden die Räder vor allem für den letzten Kilometer zwischen Haltestelle und Ziel genutzt.\n\nKritiker wenden ein, dass die Systeme ohne öffentliche Zuschüsse nicht überleben könnten. Das ist richtig, gilt allerdings für den Nahverkehr insgesamt. Schwerer wiegt ein anderer Einwand: In den Randbezirken, wo der Bus nur stündlich fährt, sucht man die Räder häufig vergeblich. Gerade dort wären sie am nützlichsten. Die Verkehrsplanerin Ulrike Stamm fordert deshalb, die Stationen nicht dort zu bauen, wo die Nachfrage schon da ist, sondern dort, wo sie entstehen soll.\n\nOb Leihräder tatsächlich Autofahrten ersetzen, ist umstritten. Befragungen zufolge wären die meisten Nutzer sonst zu Fuß gegangen oder mit der Bahn gefahren. Stamm hält solche Zahlen für zu kurz gegriffen: Wer im Alltag gut ohne Auto zurechtkomme, kaufe sich beim nächsten Mal vielleicht keines mehr. Belegen lasse sich das freilich erst in einigen Jahren.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l16',
              question: 'Was sagt der Text über die ersten Leihräder?',
              options: [
                'Sie wurden von den Städten verboten.',
                'Sie waren sofort beliebt.',
                'Sie verärgerten viele Menschen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l17',
              question: 'Die heutigen Systeme sind erfolgreicher, weil …',
              options: [
                'die Betreiber andere Ziele verfolgen.',
                'die Räder technisch besser sind.',
                'es weniger Räder gibt.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l18',
              question: 'Wofür werden die Räder hauptsächlich verwendet?',
              options: [
                'für Ausflüge am Wochenende',
                'für kurze Strecken zur oder von der Haltestelle',
                'für lange Wege zur Arbeit',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l19',
              question: 'Wie beurteilt der Autor den Vorwurf, dass Leihräder öffentliches Geld kosten?',
              options: [
                'Er stimmt ihm vollkommen zu.',
                'Er hält ihn für falsch.',
                'Er hält ihn für nicht besonders stark.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l20',
              question: 'Was verlangt Ulrike Stamm?',
              options: [
                'mehr Räder am Stadtrand',
                'höhere Preise im Zentrum',
                'weniger Busse in den Randbezirken',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l21',
              question: 'Was denkt Stamm über die Befragungen?',
              options: [
                'Sie beweisen den Erfolg der Räder.',
                'Sie berücksichtigen langfristige Folgen nicht.',
                'Sie wurden falsch ausgewertet.',
              ],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ التعليقات. أيّ عنوان يلخّص كل تعليق؟',
          texts: [
            ReadingText(
              heading:
                  'Thema: Sollten Unternehmen die Vier-Tage-Woche einführen?',
              body: 'Leserinnen und Leser äußern sich.',
            ),
            ReadingText(
              heading: 'Kommentar 1',
              body: 'In meiner Bäckerei stehen die Kunden an sechs Tagen vor der Tür. Wenn alle nur noch vier Tage arbeiten, brauche ich mehr Leute, und die finde ich schon jetzt nicht.',
            ),
            ReadingText(
              heading: 'Kommentar 2',
              body: 'Unsere Agentur hat es ausprobiert. Die Besprechungen sind kürzer geworden, niemand surft mehr nebenbei im Netz, und am Ende schaffen wir genauso viel wie vorher.',
            ),
            ReadingText(
              heading: 'Kommentar 3',
              body: 'Schön für die Leute im Büro! Als Pfleger kann ich nicht „effizienter“ mit Patienten reden. Am Ende gibt es zwei Klassen von Beschäftigten, und wir sind wieder die Dummen.',
            ),
            ReadingText(
              heading: 'Kommentar 4',
              body: 'Vier Tage zu zehn Stunden, das soll ein Fortschritt sein? Nach acht Stunden macht jeder Fehler. Wer so etwas vorschlägt, soll bitte auch die Unfälle bezahlen.',
            ),
            ReadingText(
              heading: 'Kommentar 5',
              body: 'Mein Mann und ich könnten uns endlich gerecht abwechseln. An seinem freien Tag wäre er für die Kinder zuständig, an meinem ich. Bisher hängt fast alles an mir.',
            ),
            ReadingText(
              heading: 'Kommentar 6',
              body: 'Warum muss es eigentlich für alle gleich sein? Der eine will mehr Geld, der andere mehr Zeit. Lasst die Leute doch selbst wählen!',
            ),
            ReadingText(
              heading: 'Aussagen',
              body: 'a Lange Arbeitstage gefährden die Sicherheit.\nb Man arbeitet konzentrierter und erreicht dasselbe.\nc Der Staat sollte die Löhne erhöhen.\nd Kleine Betriebe finden dafür nicht genug Personal.\ne Jeder sollte individuell entscheiden dürfen.\nf Familienarbeit ließe sich fairer verteilen.\ng Nicht alle Berufe könnten davon profitieren.\nh Freie Tage schaden dem Klima.',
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
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l24',
              question: 'Kommentar 3',
              letters: 'abcdefgh',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l25',
              question: 'Kommentar 4',
              letters: 'abcdefgh',
              answer: 'a',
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
              answer: 'e',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'ما موضوع كل فقرة؟ اختر العنوان المناسب.',
          texts: [
            ReadingText(
              heading: 'Nutzungsordnung der Gemeinschaftswerkstatt',
              body: 'Bitte lesen Sie die Regeln vor Ihrem ersten Besuch.',
            ),
            ReadingText(
              heading: '§ 1',
              body: 'Maschinen mit gelber Markierung dürfen ausschließlich von Personen bedient werden, die eine Einweisung erhalten und deren Teilnahme schriftlich bestätigt haben. Die Einweisung ist zwei Jahre gültig. Minderjährige arbeiten an diesen Geräten nur unter Aufsicht.',
            ),
            ReadingText(
              heading: '§ 2',
              body: 'Für Schäden, die durch unsachgemäßen Gebrauch entstehen, kommt die Person auf, die sie verursacht hat. Normaler Verschleiß geht zulasten des Vereins. Defekte sind umgehend im Werkstattbuch zu vermerken, auch wenn sie bereits vorhanden waren.',
            ),
            ReadingText(
              heading: '§ 3',
              body: 'Begonnene Arbeiten können bis zu vier Wochen im Regal am Eingang gelagert werden, sofern sie mit Namen und Datum gekennzeichnet sind. Nach Ablauf dieser Zeit behält sich der Verein vor, sie zu entsorgen.',
            ),
            ReadingText(
              heading: 'Überschriften',
              body: 'a Öffnungszeiten\nb Haftung\nc Mitgliedsbeiträge\nd Berechtigung zur Benutzung\ne Aufbewahrung\nf Verkauf von Werkstücken\ng Kündigung\nh Verhalten im Brandfall',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l28',
              question: '§ 1',
              letters: 'abcdefgh',
              answer: 'd',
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
              answer: 'e',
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
                ListeningLine(
                  'Hast du die Wohnung in der Uferstraße genommen?',
                ),
                ListeningLine(
                  'Fast. Der Makler wollte plötzlich, dass wir auch die Küche des Vormieters übernehmen, für viertausend Euro.',
                  voice: 1,
                ),
                ListeningLine('Das ist doch unverschämt!'),
                ListeningLine(
                  'Eben. Wir haben abgelehnt und schlafen jetzt noch zwei Monate bei meinen Schwiegereltern.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h1',
                statement: 'Die Familie wohnt inzwischen in der Uferstraße.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h2',
                  question: 'Warum kam der Vertrag nicht zustande?',
                  options: [
                    'wegen der Schwiegereltern',
                    'wegen der Lage',
                    'wegen einer zusätzlichen Forderung',
                  ],
                  answer: 2,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Und nun zu unserer Rubrik „Gewusst?“. Viele Verbraucher werfen Lebensmittel weg, sobald das Datum auf der Packung überschritten ist. Dabei handelt es sich um ein Mindesthaltbarkeitsdatum. Joghurt etwa ist häufig noch Wochen später genießbar. Verlassen Sie sich lieber auf Ihre Nase! Vorsicht gilt nur bei Hackfleisch und frischem Fisch.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h3',
                statement: 'Viele Lebensmittel sind länger essbar, als auf der Packung steht.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h4',
                  question: 'Was empfiehlt die Sprecherin?',
                  options: [
                    'an den Produkten zu riechen',
                    'keinen Fisch zu kaufen',
                    'das Datum genau zu beachten',
                  ],
                  answer: 0,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Tag, ich möchte diese Kopfhörer zurückgeben.',
                ),
                ListeningLine('Haben Sie den Kassenbon dabei?', voice: 1),
                ListeningLine('Ja, aber die Verpackung habe ich weggeworfen.'),
                ListeningLine(
                  'Dann kann ich Ihnen das Geld leider nicht auszahlen. Ich könnte Ihnen aber einen Gutschein über den vollen Betrag geben.',
                  voice: 1,
                ),
                ListeningLine('Na gut, den nehme ich.'),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                statement: 'Der Kunde hat den Kassenbon verloren.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h6',
                  question: 'Was bekommt der Kunde?',
                  options: ['sein Geld', 'einen Gutschein', 'neue Kopfhörer'],
                  answer: 1,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Liebe Kolleginnen und Kollegen, noch ein Hinweis zur Tagung morgen: Der Vortrag von Frau Professor Lenz wird vom Nachmittag auf neun Uhr dreißig vorgezogen, da sie früher abreisen muss. Die Arbeitsgruppen beginnen entsprechend später. Den aktualisierten Plan finden Sie ab heute Abend am Empfang.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                statement: 'Der Vortrag findet früher statt als geplant.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h8',
                  question: 'Was gibt es am Empfang?',
                  options: [
                    'das neue Programm',
                    'eine Liste der Teilnehmer',
                    'Karten für den Vortrag',
                  ],
                  answer: 0,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wie läuft es denn mit deinem Klavierunterricht?',
                ),
                ListeningLine(
                  'Ehrlich gesagt überlege ich, aufzuhören.',
                  voice: 1,
                ),
                ListeningLine('Ist die Lehrerin so streng?'),
                ListeningLine(
                  'Im Gegenteil, sie lobt mich für alles, auch wenn es schrecklich klingt. So komme ich doch nicht weiter!',
                  voice: 1,
                ),
                ListeningLine('Dann sag ihr das doch, bevor du kündigst.'),
                ListeningLine('Vermutlich hast du recht.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h9',
                statement: 'Der Mann findet seine Lehrerin zu streng.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h10',
                  question: 'Was rät ihm die Freundin?',
                  options: [
                    'die Lehrerin zu wechseln',
                    'mit der Lehrerin zu sprechen',
                    'mehr zu üben',
                  ],
                  answer: 1,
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
                  'Bei mir im Studio ist die Meeresbiologin Doktor Annika Thoms. Frau Thoms, Sie erforschen Seegras. Das klingt zunächst wenig aufregend.',
                ),
                ListeningLine(
                  'Das höre ich oft! Dabei speichert eine Seegraswiese deutlich mehr Kohlendioxid als ein Wald derselben Größe. Leider ist in der Ostsee seit hundert Jahren mehr als die Hälfte verschwunden.',
                  voice: 1,
                ),
                ListeningLine('Woran liegt das?'),
                ListeningLine(
                  'Hauptsächlich an der Landwirtschaft. Dünger gelangt über die Flüsse ins Meer, das Wasser wird trüb, und die Pflanzen bekommen zu wenig Licht.',
                  voice: 1,
                ),
                ListeningLine('Und Sie pflanzen nun neues Seegras.'),
                ListeningLine(
                  'Richtig, von Hand, unter Wasser. Anfangs waren das nur wir Wissenschaftler. Inzwischen bilden wir Hobbytaucher aus, sonst kämen wir nie auf die nötigen Mengen.',
                  voice: 1,
                ),
                ListeningLine('Klappt das mit Laien?'),
                ListeningLine(
                  'Erstaunlich gut. Ich war skeptisch und hatte befürchtet, dass mehr kaputtgeht als wächst. Aber die Leute sind äußerst sorgfältig.',
                  voice: 1,
                ),
                ListeningLine('Wächst alles an, was Sie pflanzen?'),
                ListeningLine(
                  'Nein. In einem Sommer mit extremer Hitze haben wir achtzig Prozent verloren. Das war bitter. Seitdem kreuzen wir Pflanzen aus wärmeren Regionen ein.',
                  voice: 1,
                ),
                ListeningLine('Was müsste die Politik tun?'),
                ListeningLine(
                  'Vor allem den Düngereinsatz begrenzen. Pflanzen allein ist, als würde man ein Boot ausschöpfen, ohne das Leck zu schließen.',
                  voice: 1,
                ),
                ListeningLine('Was treibt Sie persönlich an?'),
                ListeningLine(
                  'Ich bin an der Küste aufgewachsen und habe als Kind zwischen den Halmen Seepferdchen gesucht. Ich möchte, dass meine Tochter das auch einmal kann.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                question: 'Was ist laut Frau Thoms das Besondere am Seegras?',
                options: [
                  'Es wächst besonders schnell.',
                  'Es reinigt das Wasser.',
                  'Es bindet viel Kohlendioxid.',
                ],
                answer: 2,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h12',
                  question: 'Warum geht das Seegras zurück?',
                  options: [
                    'Es wird von Schiffen zerstört.',
                    'Es bekommt nicht genug Licht.',
                    'Es wird von Tieren gefressen.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h13',
                  question: 'Warum arbeitet das Projekt mit Hobbytauchern?',
                  options: [
                    'Allein könnten die Forscher nicht genug pflanzen.',
                    'Sie kosten weniger als Forscher.',
                    'Sie kennen die Ostsee besser.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h14',
                  question: 'Was hat Frau Thoms überrascht?',
                  options: [
                    'wie viele Leute mitmachen wollten',
                    'wie schnell die Pflanzen anwachsen',
                    'wie genau die Laien arbeiten',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h15',
                  question: 'Wie hat das Team auf den heißen Sommer reagiert?',
                  options: [
                    'Es nutzt widerstandsfähigere Pflanzen.',
                    'Es pflanzt nur noch im Winter.',
                    'Es hat das Projekt unterbrochen.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h16',
                  question: 'Was will sie mit dem Bild vom Boot sagen?',
                  options: [
                    'Man sollte das Pflanzen aufgeben.',
                    'Man braucht bessere Boote.',
                    'Man muss die Ursache bekämpfen.',
                  ],
                  answer: 2,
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
                  'Herzlich willkommen zu unserem Podcast „Streitbar“. Heute sprechen wir über Noten in der Schule. Zu Gast sind die Schulleiterin Bettina Kraus und der Bildungsforscher Tobias Edel. Frau Kraus, Ihre Schule hat die Noten bis zur achten Klasse abgeschafft.',
                ),
                ListeningLine(
                  'Ja, und die ersten Wochen waren chaotisch. Manche Eltern haben ihre Kinder sogar abgemeldet. Heute bekommen wir mehr Anmeldungen, als wir Plätze haben.',
                  voice: 1,
                ),
                ListeningLine(
                  'Mich wundert das nicht. Studien zeigen, dass schwache Schüler durch schlechte Noten eher entmutigt werden. Bei den starken macht es kaum einen Unterschied.',
                  voice: 2,
                ),
                ListeningLine(
                  'Mir haben Noten als Schülerin durchaus geholfen. Ich wusste wenigstens, woran ich war.',
                ),
                ListeningLine(
                  'Das sollen die Kinder ja weiterhin wissen. Wir schreiben ausführliche Berichte. Das bedeutet für mein Kollegium allerdings erheblich mehr Arbeit, das will ich nicht verschweigen.',
                  voice: 1,
                ),
                ListeningLine(
                  'Und genau darin liegt die Gefahr: Wenn Lehrkräfte dafür keine Zeit bekommen, bestehen die Berichte bald aus kopierten Sätzen. Dann ist mir eine ehrliche Vier lieber.',
                  voice: 2,
                ),
                ListeningLine('Überraschende Worte von Ihnen!'),
                ListeningLine(
                  'Ich bin nicht aus Prinzip gegen Noten, ich bin gegen Rückmeldungen, mit denen niemand etwas anfangen kann.',
                  voice: 2,
                ),
                ListeningLine(
                  'Unsere Schülerinnen und Schüler schätzen sich übrigens zuerst selbst ein, bevor sie unseren Bericht lesen. Meistens sind sie strenger als wir.',
                  voice: 1,
                ),
                ListeningLine(
                  'Das kann ich mir gut vorstellen. Was passiert, wenn ein Kind die Schule wechselt?',
                ),
                ListeningLine(
                  'Dann rechnen wir die Berichte in Noten um, zähneknirschend.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h17',
                question: 'Ohne Noten kamen am Ende mehr Kinder an die Schule.',
                options: ['Moderatorin', 'Frau Kraus', 'Herr Edel'],
                answer: 1,
                fixedOrder: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h18',
                  question:
                      'Schlechte Noten schaden vor allem den Schwächeren.',
                  options: ['Moderatorin', 'Frau Kraus', 'Herr Edel'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h19',
                  question: 'Noten gaben mir früher Orientierung.',
                  options: ['Moderatorin', 'Frau Kraus', 'Herr Edel'],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h20',
                  question: 'Berichte ohne Mühe sind schlimmer als Noten.',
                  options: ['Moderatorin', 'Frau Kraus', 'Herr Edel'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h21',
                  question: 'Die Umstellung kostet die Lehrkräfte viel Zeit.',
                  options: ['Moderatorin', 'Frau Kraus', 'Herr Edel'],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h22',
                  question: 'Kinder beurteilen sich selbst oft kritisch.',
                  options: ['Moderatorin', 'Frau Kraus', 'Herr Edel'],
                  answer: 1,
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
                  'Meine Damen und Herren, ich freue mich, dass Sie so zahlreich zu meinem Vortrag über die Geschichte des Kaffeehauses gekommen sind. Beginnen möchte ich mit einem Missverständnis. Häufig liest man, das erste Wiener Kaffeehaus sei von einem Spion gegründet worden, der dafür nach der Belagerung der Stadt Säcke voller Bohnen erhalten habe. Eine wunderbare Geschichte, nur leider ohne Beleg. Sicher ist, dass es in Venedig und London schon Jahrzehnte früher Kaffeehäuser gab. In London nannte man sie „Penny-Universitäten“, weil man für den Preis einer Tasse den ganzen Tag Zeitungen lesen und Gelehrten zuhören konnte. Den Herrschenden gefiel das nicht. Mehrere Könige versuchten, die Häuser zu schließen, weil sie dort politische Verschwörungen vermuteten. Genützt hat es wenig. Im neunzehnten Jahrhundert wurde das Kaffeehaus dann zum Wohnzimmer der Schriftsteller. Der Grund war oft ganz praktisch: Die eigenen Zimmer waren eng und kalt, im Kaffeehaus dagegen wurde geheizt. Manche ließen sich sogar ihre Post dorthin schicken. Frauen waren lange nur als Kassiererinnen geduldet, als Gäste erst ab der Mitte des Jahrhunderts, und auch dann zunächst nur in Begleitung. Nach dem Zweiten Weltkrieg kam die große Krise. Moderne Espressobars, in denen man im Stehen trank, passten besser in die eilige Zeit, und viele traditionelle Häuser mussten aufgeben. Und heute? Heute sitzen dort wieder Menschen stundenlang vor einer einzigen Tasse, statt mit der Zeitung eben mit dem Laptop. Die Wirte sind geteilter Meinung: Die einen freuen sich über junges Publikum, andere haben den Strom an den Tischen abgestellt. Ich persönlich sehe darin eine Rückkehr zu den Anfängen, denn gearbeitet wurde im Kaffeehaus schon immer.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h23',
                question: 'Was sagt der Redner über die Geschichte vom Spion?',
                options: [
                  'Sie spielt in Venedig.',
                  'Sie ist nicht bewiesen.',
                  'Sie ist weitgehend wahr.',
                ],
                answer: 1,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h24',
                  question:
                      'Warum hießen die Londoner Häuser „Penny-Universitäten“?',
                  options: [
                    'Dort trafen sich Studierende zum Lernen.',
                    'Sie gehörten einer Universität.',
                    'Man konnte dort billig Wissen erwerben.',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h25',
                  question: 'Warum wollten Könige die Häuser schließen?',
                  options: [
                    'Sie wollten Steuern einnehmen.',
                    'Sie hatten Angst vor politischen Plänen.',
                    'Sie hielten Kaffee für ungesund.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h26',
                  question: 'Warum saßen viele Schriftsteller im Kaffeehaus?',
                  options: [
                    'Es war dort warm.',
                    'Der Kaffee war gratis.',
                    'Sie bekamen dort Aufträge.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h27',
                  question: 'Was gilt für Frauen im 19. Jahrhundert?',
                  options: [
                    'Sie hatten eigene Kaffeehäuser.',
                    'Sie leiteten viele Häuser.',
                    'Sie durften anfangs nur dort arbeiten.',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h28',
                  question:
                      'Warum mussten nach dem Krieg viele Häuser schließen?',
                  options: [
                    'Die Gäste hatten weniger Zeit.',
                    'Die Mieten stiegen.',
                    'Es gab keinen Kaffee.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h29',
                  question: 'Wie reagieren die Wirte auf Gäste mit Laptop?',
                  options: [
                    'durchweg ablehnend',
                    'unterschiedlich',
                    'durchweg erfreut',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h30',
                  question: 'Wie beurteilt der Redner die heutige Situation?',
                  options: [
                    'Sie zerstört eine alte Kultur.',
                    'Sie wird bald vorbei sein.',
                    'Sie passt zur Tradition.',
                  ],
                  answer: 2,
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
          prompt: 'Sie schreiben einen Beitrag für ein Online-Forum zum Thema „Werbung für ungesunde Lebensmittel verbieten?“ (mindestens 150 Wörter).',
          points: [
            'Äußern Sie Ihre Meinung zu Werbung für ungesunde Lebensmittel.',
            'Begründen Sie, warum ein Verbot sinnvoll oder nicht sinnvoll ist.',
            'Nennen Sie andere Möglichkeiten, die Ernährung zu verbessern.',
            'Nennen Sie Nachteile dieser Möglichkeiten.',
          ],
          targetWords: 150,
          model: 'Kaum eine Kindersendung kommt heute ohne Werbung für Süßigkeiten, Limonade oder Chips aus. Ich halte das für problematisch, denn Kinder können Werbung oft noch nicht von Information unterscheiden.\n\nEin Verbot erscheint mir deshalb zumindest dort sinnvoll, wo sich die Werbung direkt an Kinder richtet. Wer jeden Tag sieht, wie Gleichaltrige lachend Schokolade essen, hält das irgendwann für normal. Ein vollständiges Verbot ginge mir dagegen zu weit, weil Erwachsene selbst entscheiden können, was sie kaufen.\n\nEs gibt auch andere Wege. Schulen könnten Kochen als festes Fach anbieten, sodass Kinder früh lernen, wie man einfache Gerichte zubereitet. Außerdem könnte der Staat Obst und Gemüse billiger machen.\n\nBeide Vorschläge haben allerdings Nachteile. Für den Unterricht fehlen Lehrkräfte und Küchen, und niedrigere Steuern kosten den Staat viel Geld, ohne dass man sicher sein kann, dass die Preise wirklich sinken.\n\nAlles in allem glaube ich, dass nur mehrere Maßnahmen zusammen etwas verändern. Wie seht ihr das?',
        ),
        WritingTask(
          id: 'w2',
          title: 'Aufgabe 2: Nachricht',
          instruction: 'اكتب رسالة رسمية، وتحدّث عن كل النقاط. لا تنسَ المخاطبة والخاتمة المناسبتين.',
          prompt: 'Sie machen ein Praktikum in einer Firma. Wegen eines wichtigen Termins an Ihrer Universität können Sie an einer Besprechung nicht teilnehmen, bei der Sie Ergebnisse vorstellen sollten. Schreiben Sie an Ihre Vorgesetzte, Frau Dr. Heller (mindestens 100 Wörter).',
          points: [
            'Beschreiben Sie Ihre Situation.',
            'Bitten Sie um Verständnis.',
            'Zeigen Sie Verständnis für die Schwierigkeiten.',
            'Machen Sie einen Vorschlag.',
          ],
          targetWords: 100,
          model: 'Sehr geehrte Frau Dr. Heller,\n\nich schreibe Ihnen wegen der Besprechung am kommenden Mittwoch, in der ich die Ergebnisse unserer Umfrage vorstellen sollte. Leider hat die Universität meine mündliche Prüfung kurzfristig auf denselben Vormittag gelegt, und ein anderer Termin ist erst im nächsten Semester möglich.\n\nIch bitte Sie daher um Verständnis, dass ich nicht teilnehmen kann. Mir ist bewusst, dass das Team die Zahlen dringend braucht und dass meine Absage die Planung erschwert. Das tut mir sehr leid.\n\nDamit keine Verzögerung entsteht, könnte ich Ihnen die Präsentation bereits am Montag schicken und Herrn Lorenz am Dienstag alles erklären. Alternativ wäre es möglich, dass ich die Ergebnisse am Mittwoch ab 14 Uhr selbst vortrage. Welche Lösung wäre Ihnen lieber?\n\nMit freundlichen Grüßen\nSonia Mekki',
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
          prompt: 'Thema: „Ehrenamtlich arbeiten“. Halten Sie einen Vortrag von etwa vier Minuten.',
          points: [
            'Beschreiben Sie verschiedene Formen der freiwilligen Arbeit.',
            'Beschreiben Sie eine Form genauer.',
            'Nennen Sie Vor- und Nachteile und bewerten Sie diese.',
          ],
          phrases: [
            'Ich habe meinen Vortrag wie folgt gegliedert: …',
            'Nicht zu unterschätzen ist …',
            'Wägt man die Argumente ab, …',
          ],
          model: [
            ListeningLine(
              'Sehr geehrte Damen und Herren, ich spreche heute über freiwillige Arbeit. Ich habe meinen Vortrag wie folgt gegliedert: Zuerst stelle ich verschiedene Formen vor, dann beschreibe ich eine davon genauer, und zum Schluss wäge ich Vor- und Nachteile ab. Viele Menschen engagieren sich im Sportverein, bei der Feuerwehr oder im Naturschutz. Andere helfen älteren Menschen beim Einkaufen oder übersetzen für Geflüchtete bei Behörden. Genauer eingehen möchte ich auf die Lesepatenschaft. Dabei besucht man einmal pro Woche eine Grundschule und liest mit einem einzelnen Kind. Eine Freundin von mir macht das seit zwei Jahren. Sie erzählt, dass ihr Patenkind anfangs kaum ein Wort gesagt hat und heute freiwillig in die Bibliothek geht. Der größte Vorteil liegt auf der Hand: Man bewirkt etwas, das man mit eigenen Augen sieht. Nicht zu unterschätzen ist auch, dass man selbst neue Kontakte knüpft und Erfahrungen sammelt, die bei Bewerbungen nützlich sind. Andererseits kostet ein Ehrenamt Zeit, und manche fühlen sich irgendwann überfordert. Kritisch sehe ich außerdem, wenn Freiwillige Aufgaben übernehmen, für die eigentlich bezahltes Personal nötig wäre. Wägt man die Argumente ab, überwiegen für mich dennoch die Vorteile, solange das Ehrenamt freiwillig bleibt und niemanden ersetzt. Vielen Dank für Ihre Aufmerksamkeit. Ich beantworte gern Ihre Fragen.',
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
          prompt: 'Diskutieren Sie mit Ihrer Partnerin die Frage: „Sollten Hausaufgaben abgeschafft werden?“',
          points: [
            'Tauschen Sie Ihren Standpunkt und Ihre Argumente aus.',
            'Reagieren Sie auf die Argumente der Partnerin.',
            'Fassen Sie am Ende zusammen: Sind Sie dafür oder dagegen?',
          ],
          phrases: [
            'Ich vertrete den Standpunkt, dass …',
            'Das leuchtet mir ein, allerdings …',
            'Können wir uns darauf einigen, dass …?',
          ],
          model: [
            ListeningLine(
              'Ich vertrete den Standpunkt, dass Hausaufgaben abgeschafft werden sollten. Sie benachteiligen Kinder, denen zu Hause niemand helfen kann.',
            ),
            ListeningLine(
              'Das leuchtet mir ein, allerdings lernt man durch Hausaufgaben, sich die Zeit selbst einzuteilen. Das braucht man später im Studium.',
              voice: 1,
            ),
            ListeningLine(
              'Das könnte man auch in der Schule üben, zum Beispiel in betreuten Lernzeiten am Nachmittag.',
            ),
            ListeningLine(
              'Dafür müssten die Schulen aber mehr Personal einstellen. Außerdem merken Eltern nur durch Hausaufgaben, womit ihr Kind Schwierigkeiten hat.',
              voice: 1,
            ),
            ListeningLine(
              'Da muss ich widersprechen. In vielen Familien führen sie vor allem zu Streit. Hast du das nie erlebt?',
            ),
            ListeningLine(
              'Doch, durchaus. Vielleicht liegt das Problem eher an der Menge.',
              voice: 1,
            ),
            ListeningLine(
              'Können wir uns darauf einigen, dass weniger Aufgaben sinnvoll wären, die dafür in der Schule besprochen werden?',
            ),
            ListeningLine(
              'Ja, damit wäre ich einverstanden. Ganz abschaffen würde ich sie nicht.',
              voice: 1,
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
