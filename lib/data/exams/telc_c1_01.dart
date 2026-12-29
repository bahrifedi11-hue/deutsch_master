import '../../models/exam.dart';

/// «امتحان تدريبي على شكل telc C1 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const telcC1Exam01 = PracticeExam(
  id: 'telc-c1-01',
  format: ExamFormat.telc,
  levelCode: 'C1',
  number: 1,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 70),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction: 'في النص فراغات مرقّمة. أيّ جملة تناسب كل فراغ؟ تبقى جمل بلا استعمال.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Der Wert der Pause',
              body: 'In der Musik ist die Pause kein Loch, sondern ein Bestandteil des Stücks. Wer sie überspielt, zerstört den Rhythmus. [1] Dort gilt als fleißig, wer durcharbeitet, und als träge, wer aus dem Fenster schaut.\n\nDabei sind die Befunde der Arbeitswissenschaft eindeutig. Bereits nach neunzig Minuten lässt die Konzentration merklich nach. [2] Das Tückische daran ist, dass man den eigenen Leistungsabfall kaum bemerkt; man fühlt sich lediglich besonders beschäftigt.\n\nNicht jede Unterbrechung erfüllt allerdings ihren Zweck. Wer in der Pause Nachrichten liest, wechselt nur den Bildschirm. [3] Ein kurzer Gang ins Freie wirkt nachweislich stärker als eine halbe Stunde am Telefon.\n\nEinige Unternehmen haben daraus Konsequenzen gezogen und Ruheräume eingerichtet. Genutzt werden sie selten. [4] Solange Vorgesetzte selbst am Schreibtisch essen, bleibt das Sofa leer.\n\nHistorisch betrachtet ist die feste Mittagspause übrigens jung. [5] Erst mit der Fabrik entstand die Notwendigkeit, Arbeit und Erholung nach der Uhr zu trennen.\n\nVielleicht kehren wir im Zeitalter der Heimarbeit ein Stück weit zu den alten Verhältnissen zurück. [6] Es verlangt allerdings die Disziplin, nicht nur anzufangen, sondern auch aufzuhören.',
            ),
            ReadingText(
              heading: 'Sätze',
              body: 'a Das Gehirn muss dabei dieselbe Art von Arbeit verrichten wie zuvor.\nb Bauern und Handwerker richteten sich nach Licht, Wetter und Hunger.\nc Musiker verdienen im Durchschnitt weniger als Angestellte.\nd Wer dennoch weitermacht, braucht für dieselbe Aufgabe länger und macht mehr Fehler.\ne Niemand möchte derjenige sein, der dort gesehen wird.\nf Im Berufsleben scheint diese Einsicht noch nicht angekommen zu sein.\ng Das eröffnet die Freiheit, dem eigenen Takt zu folgen.\nh Aus diesem Grund wurden Kantinen mittlerweile abgeschafft.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l1',
              question: 'Lücke 1',
              letters: 'abcdefgh',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l2',
              question: 'Lücke 2',
              letters: 'abcdefgh',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l3',
              question: 'Lücke 3',
              letters: 'abcdefgh',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l4',
              question: 'Lücke 4',
              letters: 'abcdefgh',
              answer: 'e',
            ),
            LetterQuestion(
              id: 'l5',
              question: 'Lücke 5',
              letters: 'abcdefgh',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l6',
              question: 'Lücke 6',
              letters: 'abcdefgh',
              answer: 'g',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'في أيّ فقرة تجد هذه المعلومة؟ يمكن أن يتكرّر الحرف.',
          texts: [
            ReadingText(
              heading: 'Ein Studium, viele Wege: Erfahrungen mit dem Orientierungsjahr',
              body: 'Immer mehr Hochschulen bieten ein Jahr an, in dem man verschiedene Fächer kennenlernt, bevor man sich festlegt.',
            ),
            ReadingText(
              heading: 'a',
              body: 'Das Prinzip ist rasch erklärt. Zwei Semester lang besuchen die Teilnehmenden Veranstaltungen aus mindestens vier Fachrichtungen, dazu kommen Laborbesuche, Gespräche mit Berufstätigen und ein Praktikum von vier Wochen. Am Ende steht ein Zertifikat, kein Abschluss. Entstanden ist die Idee, als an der Hochschule Lünen jeder dritte Studienanfänger im Fach Maschinenbau schon vor der ersten Prüfung aufgab.',
            ),
            ReadingText(
              heading: 'b',
              body: 'Die Bilanz kann sich sehen lassen. Von denen, die nach dem Orientierungsjahr ein reguläres Studium aufnehmen, brechen nur noch neun Prozent ab. Freilich ist Vorsicht geboten: Wer sich freiwillig für ein solches Jahr entscheidet, gehört womöglich ohnehin zu den Nachdenklicheren. Eine echte Vergleichsgruppe fehlt bislang.',
            ),
            ReadingText(
              heading: 'c',
              body: 'Etwa ein Fünftel der Teilnehmenden studiert hinterher überhaupt nicht, sondern beginnt eine Lehre oder steigt direkt in einen Beruf ein. Programmleiterin Astrid Vogt wertet das ausdrücklich als Erfolg. Im Ministerium, das die Mittel bewilligt, sieht man es nüchterner; dort zählt, wie viele Studienplätze am Ende besetzt sind.',
            ),
            ReadingText(
              heading: 'd',
              body: 'Für Unmut sorgt die Frage der Finanzierung. Wer staatliche Unterstützung bezieht, hat darauf nur eine begrenzte Zahl von Semestern Anspruch, und das Orientierungsjahr wird in den meisten Bundesländern voll angerechnet. Ausgerechnet junge Leute aus ärmeren Familien, die von der Beratung am meisten profitieren würden, können sich das Jahr daher kaum leisten.',
            ),
            ReadingText(
              heading: 'e',
              body: 'Tarik Benali, 20, wollte Jurist werden, weil sein Onkel es ist. Nach drei Wochen im Hörsaal wusste er, dass ihn Paragrafen langweilen, und nach einem Nachmittag im Labor, dass er Chemie studieren wird. „Ohne dieses Jahr hätte ich das vielleicht mit dreißig gemerkt“, sagt er. Bereut habe er die Zeit keine Sekunde.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l7',
              question: 'In welchem Abschnitt wird der Anlass für die Einrichtung genannt?',
              letters: 'abcde',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l8',
              question: 'In welchem Abschnitt wird die Aussagekraft von Zahlen eingeschränkt?',
              letters: 'abcde',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l9',
              question: 'In welchem Abschnitt geht es um eine soziale Ungerechtigkeit?',
              letters: 'abcde',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l10',
              question: 'In welchem Abschnitt werden Ergebnisse unterschiedlich bewertet?',
              letters: 'abcde',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l11',
              question: 'In welchem Abschnitt wird beschrieben, wie das Jahr aufgebaut ist?',
              letters: 'abcde',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l12',
              question: 'In welchem Abschnitt ändert jemand einen von der Familie beeinflussten Plan?',
              letters: 'abcde',
              answer: 'e',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'هل الجملة صحيحة، أم خاطئة، أم غير موجودة في النص؟ السؤال الأخير عن العنوان المناسب.',
          texts: [
            ReadingText(
              heading: 'Text',
              body: 'Wer an Island denkt, denkt an Vulkane, vielleicht an Pferde, kaum jedoch an Bananen. Dennoch gedeihen sie dort, in Gewächshäusern, die mit heißem Wasser aus der Tiefe beheizt werden. Die Anlage in der Nähe von Hveragerði gehört einer Landwirtschaftsschule und gilt als eine der nördlichsten Bananenpflanzungen der Welt.\n\nEntstanden ist sie in den vierziger Jahren. Während des Krieges waren Importe knapp, und die Regierung hoffte, das Land könne sich mit Obst selbst versorgen. Für kurze Zeit schien die Rechnung aufzugehen. Als jedoch in den fünfziger Jahren die Zölle auf eingeführte Früchte wegfielen, war die heimische Banane auf einen Schlag viel zu teuer. Eine isländische Pflanze braucht wegen des Lichtmangels bis zu zwei Jahre, bis sie Früchte trägt, in Ecuador genügen wenige Monate.\n\nHeute darf die Schule ihre Ernte nicht verkaufen, da sie mit öffentlichen Mitteln arbeitet. Die rund eine Tonne, die jährlich anfällt, essen Studierende, Angestellte und Gäste. Der Nutzen liegt woanders. Weil die Pflanzen seit Jahrzehnten von anderen Beständen isoliert sind, blieben sie von Krankheiten verschont, die in den großen Anbauländern ganze Ernten vernichten. Forschende aus mehreren Ländern interessieren sich deshalb für das isländische Erbgut.\n\nIm Internet kursiert hartnäckig die Behauptung, Island sei der größte Bananenproduzent Europas. Das ist Unsinn; allein auf den Kanarischen Inseln wird ein Vieltausendfaches geerntet. Die Gärtnerin Hildur Magnúsdóttir hat aufgehört, solche Nachrichten zu berichtigen. „Die Leute wollen die Geschichte glauben“, sagt sie, „und ehrlich gesagt ist sie ja auch schöner als die Wahrheit.“ Dass die Wahrheit, nämlich ein Dschungel am Polarkreis, der niemandem Geld einbringt und trotzdem gepflegt wird, mindestens ebenso schön ist, fügt sie erst auf Nachfrage hinzu.\n\nIm Winter brennen in den Häusern täglich siebzehn Stunden lang Lampen. Von der Straße aus sieht man das Leuchten kilometerweit, und mancher Reisende hält es für Polarlicht.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l13',
              question: 'Die Gewächshäuser werden mit Erdwärme geheizt.',
              options: ['richtig', 'falsch', 'nicht im Text'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l14',
              question: 'Die Anlage ist ein Privatunternehmen.',
              options: ['richtig', 'falsch', 'nicht im Text'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l15',
              question: 'Die Idee stammt von einem Landwirt aus Ecuador.',
              options: ['richtig', 'falsch', 'nicht im Text'],
              answer: 2,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l16',
              question: 'Anfangs sollte die Abhängigkeit vom Ausland verringert werden.',
              options: ['richtig', 'falsch', 'nicht im Text'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l17',
              question: 'Billige Importe machten den Anbau unwirtschaftlich.',
              options: ['richtig', 'falsch', 'nicht im Text'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l18',
              question: 'In Island tragen Bananenpflanzen schneller Früchte als in Ecuador.',
              options: ['richtig', 'falsch', 'nicht im Text'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l19',
              question: 'Die Bananen werden auf dem Markt verkauft.',
              options: ['richtig', 'falsch', 'nicht im Text'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l20',
              question: 'Isländische Bananen enthalten mehr Vitamine.',
              options: ['richtig', 'falsch', 'nicht im Text'],
              answer: 2,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l21',
              question: 'Die Pflanzen sind für die Wissenschaft wertvoll, weil sie gesund geblieben sind.',
              options: ['richtig', 'falsch', 'nicht im Text'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l22',
              question:
                  'Die Kanarischen Inseln ernten weit mehr Bananen als Island.',
              options: ['richtig', 'falsch', 'nicht im Text'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l23',
              question: 'Der Strom für die Lampen ist in den letzten Jahren teurer geworden.',
              options: ['richtig', 'falsch', 'nicht im Text'],
              answer: 2,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l24',
              question: 'Welcher Titel passt am besten?',
              options: [
                'Island erobert den Bananenmarkt',
                'Bananen im Norden: nutzlos und kostbar',
                'Warum tropische Früchte immer teurer werden',
              ],
              answer: 1,
              fixedOrder: true,
            ),
          ],
        ),
      ],
    ),
    GrammarSection(
      timeLimit: Duration(minutes: 20),
      parts: [
        QuestionPart(
          title: 'Sprachbausteine',
          instruction: 'أكمل الفراغات المرقّمة في النص. اختر a أو b أو c أو d.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Was Handtaschen über Menschen verraten',
              body: 'Fast jeder trägt täglich eine Tasche mit sich, und doch hat sich die Forschung mit deren Inhalt lange Zeit kaum [1]. Die Anthropologin Celia Voss wollte dem [2] und bat hundert Freiwillige, ihre Taschen vor laufender Kamera auszuleeren. Dass so viele [3] bereit waren, überraschte sie selbst.\n\n[4] die Teilnehmenden zunächst vor allem Praktisches erwähnten, kamen sie bald auf Persönliches zu sprechen. Zwischen Schlüsseln und Taschentüchern tauchten Dinge auf, [5] Zweck sich nicht sofort erschloss: ein Milchzahn, ein Stein, eine Fahrkarte aus dem Jahr 1998. Auf die Frage, [6] sie diese aufbewahrten, fiel vielen [7] eine Antwort ein.\n\nVoss deutet die Tasche als tragbares Zuhause. [8] unsicherer eine Umgebung empfunden wird, desto mehr nehme man mit. Menschen, die beruflich viel reisen, kämen [9] mit erstaunlich wenig aus. Von einer allgemeinen Regel will sie [10] nicht sprechen, [11] fehle es an vergleichbaren Daten.\n\nAuffällig ist der Unterschied zwischen den Generationen. Jüngere hätten [12] Bargeld noch Papier bei sich, dafür fast immer ein Ladekabel. Ginge es verloren, [13] viele das als schlimmer als den Verlust des Ausweises. Ältere dagegen führen gern Vorräte mit, sei es [14] Form von Bonbons, sei es als gefaltete Einkaufstüte.\n\nKritik blieb nicht [15]. Wer wisse, dass er gefilmt wird, räume vorher auf, hieß es. Voss lässt diesen Einwand [16], hält ihn aber für zweitrangig: Auch was jemand entfernt, sage etwas [17]. Einige hätten ihr im Nachhinein gestanden, etwas [18] zu haben.\n\nDie Ergebnisse sollen demnächst in einer Ausstellung [19] werden. Besucher sind [20], ihre eigene Tasche mitzubringen. [21] sie auspacken, bleibt ihnen überlassen. Voss selbst hat es [22] getan. Zum Vorschein kam unter anderem ein Teelöffel, für den sie bis heute keine Erklärung hat.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'g1',
              question: 'hat sich die Forschung mit deren Inhalt kaum ___',
              options: ['interessiert', 'eingegangen', 'beschäftigt', 'bemüht'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              question: 'wollte dem ___',
              options: ['entgehen', 'verbessern', 'beheben', 'abhelfen'],
              answer: 3,
            ),
            ChoiceQuestion(
              id: 'g3',
              question: 'Dass so viele ___ bereit waren',
              options: ['dazu', 'daran', 'darauf', 'davon'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              question: '___ die Teilnehmenden zunächst vor allem Praktisches erwähnten',
              options: ['Seitdem', 'Während', 'Sobald', 'Sofern'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              question: 'Dinge, ___ Zweck sich nicht sofort erschloss',
              options: ['dessen', 'die', 'deren', 'denen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              question: 'Auf die Frage, ___ sie diese aufbewahrten',
              options: ['wodurch', 'worüber', 'woran', 'weshalb'],
              answer: 3,
            ),
            ChoiceQuestion(
              id: 'g7',
              question: 'fiel vielen ___ eine Antwort ein',
              options: [
                'erst nach längerem Zögern',
                'schon längst nie',
                'erst seit',
                'nur bis',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              question:
                  '___ unsicherer eine Umgebung empfunden wird, desto mehr …',
              options: ['So', 'Je', 'Umso', 'Wie'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              question: 'kämen ___ mit erstaunlich wenig aus',
              options: ['zumal', 'indem', 'hingegen', 'sowohl'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              question:
                  'Von einer allgemeinen Regel will sie ___ nicht sprechen',
              options: ['weder', 'obwohl', 'sondern', 'jedoch'],
              answer: 3,
            ),
            ChoiceQuestion(
              id: 'g11',
              question: '___ fehle es an vergleichbaren Daten',
              options: ['dadurch', 'dafür', 'darüber', 'davon'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              question: 'hätten ___ Bargeld noch Papier bei sich',
              options: ['weder', 'nicht nur', 'entweder', 'sowohl'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              question:
                  '___ viele das als schlimmer als den Verlust des Ausweises',
              options: ['empfindet', 'empfinden', 'empfunden', 'empfänden'],
              answer: 3,
            ),
            ChoiceQuestion(
              id: 'g14',
              question: 'sei es ___ Form von Bonbons',
              options: ['mit', 'zur', 'in', 'auf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              question: 'Kritik blieb nicht ___.',
              options: ['ab', 'aus', 'übrig', 'zurück'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              question: 'Voss lässt diesen Einwand ___',
              options: ['gelten', 'sein', 'fallen', 'kommen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g17',
              question: 'Auch was jemand entfernt, sage etwas ___.',
              options: ['an', 'ein', 'vor', 'aus'],
              answer: 3,
            ),
            ChoiceQuestion(
              id: 'g18',
              question: 'gestanden, etwas ___ zu haben',
              options: [
                'geschwiegen',
                'schweigend',
                'verschwiegen',
                'verschweigen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              question:
                  'Die Ergebnisse sollen in einer Ausstellung ___ werden.',
              options: [
                'vorstellen',
                'präsentiert',
                'gezeigt haben',
                'präsentieren',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              question: 'Besucher sind ___, ihre eigene Tasche mitzubringen.',
              options: ['eingeladen', 'verpflichten', 'bitten', 'erlaubt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              question: '___ sie auspacken, bleibt ihnen überlassen.',
              options: ['Dass', 'Falls', 'Ob', 'Wenn'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              question: 'Voss selbst hat es ___ getan.',
              options: ['demnächst', 'künftig', 'niemals', 'bereits'],
              answer: 3,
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
          instruction: 'ستسمع آراء عدّة أشخاص. اختر الجملة المناسبة لكل شخص. تبقى جملتان بلا استعمال.',
          maxPlays: 1,
          texts: [
            ReadingText(
              heading: 'Aussagen zum Thema „Fernbeziehung“',
              body: 'a Die Entfernung hat uns gezwungen, besser miteinander zu reden.\nb Am Ende hat uns die Entfernung getrennt.\nc Ich genieße es, die Woche über für mich zu sein.\nd Die Reisekosten sind ein ernstes Problem.\ne Wir haben uns im Internet kennengelernt.\nf Seit wir zusammenwohnen, streiten wir häufiger.\ng Für unser Kind ist die Situation schwierig.\nh Beruflicher Erfolg war mir wichtiger.\ni Meine Familie versteht unser Modell nicht.\nj Wir haben ein festes Datum, ab dem wir zusammenleben.',
            ),
          ],
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Freund lebt in Kopenhagen, ich in Ulm. Was uns fehlt, ist weniger die Zuneigung als das Geld. Zwei Zugfahrten im Monat, und von meinem Lohn ist kaum noch etwas übrig. Neulich mussten wir ein Treffen verschieben, weil meine Waschmaschine kaputtging.',
                ),
              ],
              question: LetterQuestion(
                id: 'h1',
                question: 'Person 1',
                letters: 'abcdefghij',
                answer: 'd',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher haben wir abends nebeneinander auf dem Sofa gesessen und geschwiegen. Jetzt haben wir nur das Telefon, und da kann man nicht schweigen. Ich weiß heute mehr über meine Frau als in den zehn Jahren davor.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h2',
                question: 'Person 2',
                letters: 'abcdefghij',
                answer: 'a',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Drei Jahre ging es gut. Dann merkte ich, dass ich ihm gar nicht mehr erzählen wollte, wie mein Tag war. Es war zu umständlich, alles zu erklären. Wir sind im Guten auseinandergegangen, aber ohne die achthundert Kilometer wären wir vermutlich noch ein Paar.',
                ),
              ],
              question: LetterQuestion(
                id: 'h3',
                question: 'Person 3',
                letters: 'abcdefghij',
                answer: 'b',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Mutter fragt jedes Mal, wann wir endlich vernünftig werden. Verheiratet sein und getrennt wohnen, das passt nicht in ihr Weltbild. Meine Tanten tuscheln sogar, wir lebten in Scheidung. Dabei sind wir glücklicher als manche von ihnen.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h4',
                question: 'Person 4',
                letters: 'abcdefghij',
                answer: 'i',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich gebe es ungern zu, weil es herzlos klingt: Montag bis Freitag habe ich die Wohnung für mich, lese bis zwei Uhr nachts und esse Brot zum Abendessen. Wenn er am Freitag klingelt, freue ich mich ehrlich. Aber am Sonntagabend eben auch.',
                ),
              ],
              question: LetterQuestion(
                id: 'h5',
                question: 'Person 5',
                letters: 'abcdefghij',
                answer: 'c',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir haben sieben Jahre auf den Tag gewartet, an dem ich zu ihr ziehe. Und was machen wir? Wir diskutieren über Handtücher! Am Wochenende hat man sich zusammengerissen, jetzt sieht man alles. Ich hoffe, das legt sich.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h6',
                question: 'Person 6',
                letters: 'abcdefghij',
                answer: 'f',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Als das Angebot aus Singapur kam, hatte ich eine Woche Zeit. Er hat gesagt, er halte mich nicht auf, und ich bin gegangen. Heute leite ich dort ein Labor. Ob es die richtige Entscheidung war? Für die Arbeit ganz sicher.',
                ),
              ],
              question: LetterQuestion(
                id: 'h7',
                question: 'Person 7',
                letters: 'abcdefghij',
                answer: 'h',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Den Kalender haben wir in der Küche hängen, jeder in seiner. Am ersten März läuft ihr Vertrag aus, dann kommt der Umzugswagen. Ohne dieses Ziel vor Augen hätte ich das nicht durchgehalten. Jetzt zähle ich die Wochen.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h8',
                question: 'Person 8',
                letters: 'abcdefghij',
                answer: 'j',
              ),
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
                  'Herzlich willkommen bei „Forschung aktuell“. Mein Gast ist Professor Emil Harder, der sich mit Warteschlangen befasst. Herr Harder, haben Sie heute schon gewartet?',
                ),
                ListeningLine(
                  'An der Pforte Ihres Funkhauses, elf Minuten. Ich habe es genossen.',
                  voice: 1,
                ),
                ListeningLine('Wie kommt man auf dieses Thema?'),
                ListeningLine(
                  'Ich bin eigentlich Mathematiker und sollte für einen Flughafen berechnen, wie viele Schalter nötig sind. Die Formel stimmte, die Passagiere waren trotzdem wütend. Da habe ich begriffen, dass gefühlte Zeit etwas anderes ist als gemessene.',
                  voice: 1,
                ),
                ListeningLine('Was hat der Flughafen dann gemacht?'),
                ListeningLine(
                  'Etwas Verblüffendes: Man hat die Gepäckausgabe weiter weg verlegt. Die Leute liefen länger und standen kürzer, die Beschwerden gingen drastisch zurück.',
                  voice: 1,
                ),
                ListeningLine('Das ist ja Betrug!'),
                ListeningLine(
                  'Sagen wir, es ist Psychologie. Beschäftigte Zeit vergeht schneller als leere.',
                  voice: 1,
                ),
                ListeningLine('Warum ärgern uns Schlangen überhaupt so?'),
                ListeningLine(
                  'Es ist weniger die Dauer als die Ungerechtigkeit. Wenn die Reihe nebenan schneller vorankommt oder sich jemand vordrängelt, kocht das Blut. Eine einzige gemeinsame Schlange für alle Schalter wird deshalb als angenehmer empfunden, obwohl sie länger aussieht.',
                  voice: 1,
                ),
                ListeningLine('Stehen andere Kulturen anders an?'),
                ListeningLine(
                  'Vorsicht mit Klischees. Entscheidend ist nach unseren Daten eher, ob man darauf vertraut, dass am Ende genug da ist. Wo Mangel herrscht, drängelt man, egal in welchem Land.',
                  voice: 1,
                ),
                ListeningLine('In vielen Ämtern zieht man inzwischen Nummern.'),
                ListeningLine(
                  'Ein Segen, vor allem für Ältere, die nicht lange stehen können. Allerdings geht dabei etwas verloren: das Gespräch mit dem Vordermann. In einer unserer Befragungen haben erstaunlich viele angegeben, in einer Schlange jemanden kennengelernt zu haben.',
                  voice: 1,
                ),
                ListeningLine(
                  'Sollte man Vorrang kaufen dürfen, wie in Freizeitparks?',
                ),
                ListeningLine(
                  'Rechtlich ist das zulässig. Ich persönlich finde es bedenklich, weil die Schlange einer der letzten Orte ist, an denen alle gleich sind.',
                  voice: 1,
                ),
                ListeningLine('Welchen Rat geben Sie Unternehmen?'),
                ListeningLine(
                  'Sagen Sie den Leuten, wie lange es dauert, und schlagen Sie ein paar Minuten auf. Wer mit zwanzig rechnet und nach fünfzehn drankommt, geht zufrieden nach Hause.',
                  voice: 1,
                ),
                ListeningLine('Und welchen Rat geben Sie den Wartenden?'),
                ListeningLine(
                  'Stellen Sie sich nicht dauernd um. Statistisch gewinnt man nichts, und man regt sich doppelt auf.',
                  voice: 1,
                ),
                ListeningLine('Woran arbeiten Sie gerade?'),
                ListeningLine(
                  'An Telefonwarteschleifen. Musik, so viel kann ich verraten, macht es häufig schlimmer.',
                  voice: 1,
                ),
                ListeningLine(
                  'Vielen Dank fürs Kommen, und verzeihen Sie die elf Minuten!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                question: 'Wie kam Herr Harder zu seinem Forschungsgebiet?',
                options: [
                  'durch ein persönliches Erlebnis im Supermarkt',
                  'durch einen Auftrag',
                  'durch einen Kollegen',
                ],
                answer: 1,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h10',
                  question: 'Was veränderte der Flughafen?',
                  options: [
                    'den Weg zum Gepäck',
                    'die Zahl der Schalter',
                    'die Abflugzeiten',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h11',
                  question: 'Welche Wirkung hatte das?',
                  options: [
                    'Die Kosten stiegen.',
                    'Weniger Passagiere beschwerten sich.',
                    'Das Gepäck kam schneller an.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h12',
                  question:
                      'Was macht Schlangen laut Harder besonders ärgerlich?',
                  options: [
                    'das Gefühl, benachteiligt zu werden',
                    'die schlechte Luft',
                    'die tatsächliche Wartezeit',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h13',
                  question: 'Welche Form der Schlange kommt besser an?',
                  options: [
                    'mehrere kurze Reihen',
                    'eine Reihe pro Altersgruppe',
                    'eine Reihe für alle Schalter',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h14',
                  question: 'Wovon hängt es ab, ob Menschen drängeln?',
                  options: [
                    'vom Alter',
                    'vom Vertrauen, etwas abzubekommen',
                    'von der Nationalität',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h15',
                  question: 'Was bedauert er bei Nummernsystemen?',
                  options: [
                    'den Verlust von Kontakten',
                    'die Nachteile für Ältere',
                    'die hohen Kosten',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h16',
                  question: 'Wie steht er zum bezahlten Vorrang?',
                  options: [
                    'Er möchte ihn gesetzlich verbieten.',
                    'Er hält ihn für sinnvoll.',
                    'Er lehnt ihn aus Gründen der Gleichheit ab.',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h17',
                  question: 'Was empfiehlt er Unternehmen?',
                  options: [
                    'eine eher zu lange Wartezeit anzukündigen',
                    'kostenlose Getränke anzubieten',
                    'die Wartezeit zu verschweigen',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h18',
                  question: 'Was sagt er über den Wechsel der Schlange?',
                  options: [
                    'Er ist unhöflich.',
                    'Er spart meist einige Minuten.',
                    'Er bringt keinen Vorteil.',
                  ],
                  answer: 2,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 3',
          instruction: 'ستسمع محاضرة. أكمل الملاحظات بكلمة أو كلمتين أو برقم.',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Tag, meine Damen und Herren. In meinem Vortrag geht es um die Geschichte des Fahrrads, genauer gesagt um seine gesellschaftlichen Folgen. Im Jahr achtzehnhundertsiebzehn stellte ein Beamter in Mannheim seine Laufmaschine vor, ein Rad aus Holz, noch ohne Pedale. Ein möglicher Auslöser war die Missernte des Vorjahres: Hafer war knapp, und viele Pferde verhungerten. Man suchte also nach einem Fortbewegungsmittel, das kein Futter braucht. Die Städte reagierten zunächst mit Verboten, denn die Fahrer benutzten die Gehwege und gefährdeten Fußgänger. Es folgte das Hochrad, schnell, aber gefährlich und vor allem teuer; ein Arbeiter hätte dafür etwa ein halbes Jahr arbeiten müssen. Es blieb ein Spielzeug wohlhabender junger Männer. Der Durchbruch gelang erst mit zwei Erfindungen: der Kette, die es erlaubte, beide Räder gleich groß zu bauen, und dem Luftreifen, den ein Tierarzt für das Dreirad seines Sohnes entwickelte. Nun begann die eigentliche Revolution. Arbeiter konnten weiter entfernt von der Fabrik wohnen, wo die Mieten niedriger waren. Auf dem Land heiratete man plötzlich über die Dorfgrenzen hinaus; Genetiker haben das tatsächlich nachgewiesen. Besonders tiefgreifend waren die Folgen für die Frauen. Sie konnten sich ohne Begleitung bewegen, und der lange Rock wich der Hose. Ärzte warnten damals ernsthaft vor einer angeblichen Krankheit, dem sogenannten Fahrradgesicht. Auch der Straßenbau verdankt dem Rad mehr als dem Auto: Es waren Radvereine, die als Erste glatte Straßen forderten. Im zwanzigsten Jahrhundert geriet das Fahrrad in Vergessenheit, bis die Ölkrise der siebziger Jahre ihm neuen Schwung gab. In den Niederlanden protestierten damals vor allem Eltern, weil jährlich Hunderte Kinder im Verkehr ums Leben kamen. Das dortige Radwegenetz ist also nicht naturgegeben, es wurde erstritten. Heute erleben wir durch den Elektromotor den nächsten Umbruch. Er macht aus einem Gerät für das flache Land eines für die Berge und aus einem für die Jugend eines für jedes Alter. Ich danke Ihnen.',
                ),
              ],
              question: TextQuestion(
                id: 'h19',
                question: 'Vorstellung der Laufmaschine im Jahr ___',
                accepted: ['1817', 'achtzehnhundertsiebzehn'],
              ),
              more: [
                TextQuestion(
                  id: 'h20',
                  question: 'Material des ersten Rades: ___',
                  accepted: ['Holz', 'aus Holz'],
                ),
                TextQuestion(
                  id: 'h21',
                  question: 'Möglicher Auslöser: schlechte ___ im Jahr davor',
                  accepted: ['Ernte', 'Missernte'],
                ),
                TextQuestion(
                  id: 'h22',
                  question: 'Grund für Verbote: Gefahr für ___',
                  accepted: ['Fußgänger', 'die Fußgänger'],
                ),
                TextQuestion(
                  id: 'h23',
                  question: 'Hochrad: Preis entsprach etwa ___ Arbeit',
                  accepted: [
                    'einem halben Jahr',
                    'ein halbes Jahr',
                    'einem halben Jahr Arbeit',
                    '6 Monaten',
                    'sechs Monaten',
                    '6 Monate',
                    'sechs Monate',
                  ],
                ),
                TextQuestion(
                  id: 'h24',
                  question: 'Beruf des Erfinders des Luftreifens: ___',
                  accepted: ['Tierarzt'],
                ),
                TextQuestion(
                  id: 'h25',
                  question: 'Vorteil für Arbeiter: niedrigere ___ außerhalb',
                  accepted: ['Mieten', 'Miete'],
                ),
                TextQuestion(
                  id: 'h26',
                  question: 'Kleidung der Frauen: statt des Rocks die ___',
                  accepted: ['Hose', 'Hosen'],
                ),
                TextQuestion(
                  id: 'h27',
                  question: 'Neuer Aufschwung in den 70er-Jahren durch die ___',
                  accepted: ['Ölkrise'],
                ),
                TextQuestion(
                  id: 'h28',
                  question: 'Heutiger Umbruch durch den ___',
                  accepted: ['Elektromotor', 'E-Motor', 'Motor'],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    WritingSection(
      timeLimit: Duration(minutes: 70),
      tasks: [
        WritingTask(
          id: 'w1',
          title: 'Erörterung',
          instruction: 'اختر موضوعاً واحداً، واكتب نصّاً حجاجياً: مقدّمة، وحجج مع أمثلة، وخاتمة.',
          prompt: 'Wählen Sie eines der beiden Themen (mindestens 350 Wörter).\n\nThema 1: „Universitäten sollten Vorlesungen nur noch online anbieten.“\n\nThema 2: „Reisen bildet“: Gilt dieser Satz im Zeitalter des Massentourismus noch?',
          points: [
            'Einleitung mit Bezug zur aktuellen Diskussion',
            'Argumente dafür und dagegen',
            'Beispiele, auch aus Ihrem Heimatland',
            'Eigene Stellungnahme und Schluss',
          ],
          targetWords: 350,
          model: 'Thema 2\n\n„Reisen bildet“, heißt es seit Jahrhunderten, und wer wollte widersprechen? Früher brachen junge Adlige zu monatelangen Fahrten auf, um Sprachen und Sitten kennenzulernen. Heute kostet ein Flug ans Mittelmeer mitunter weniger als die Fahrt zum Flughafen. Es stellt sich daher die Frage, ob der alte Satz noch Gültigkeit besitzt.\n\nAuf den ersten Blick spricht vieles dagegen. In meiner Heimat Tunesien verbringen zahlreiche Gäste zwei Wochen in Hotelanlagen, die ebenso gut anderswo stehen könnten. Sie essen, was sie kennen, und sprechen Einheimische vor allem an, um ein Getränk zu bestellen. Mein Onkel, der dreißig Jahre lang in einem solchen Hotel gearbeitet hat, erzählt gern von einem Ehepaar, das am Abreisetag wissen wollte, wie die Hauptstadt heiße. Hinzu kommt, dass der Tourismus oft gerade das zerstört, was er zeigen möchte: Altstädte verwandeln sich in Kulissen, und die Bewohner ziehen weg, weil sie die Mieten nicht mehr bezahlen können.\n\nDennoch wäre es überheblich, den Massentourismus pauschal zu verurteilen. Erstens ermöglicht er Menschen das Reisen, die es sich früher niemals hätten leisten können. Bildung war lange ein Vorrecht der Wohlhabenden, und wer über billige Flüge spottet, sollte das bedenken. Zweitens genügt manchmal eine kleine Begegnung, um ein Vorurteil ins Wanken zu bringen. Eine deutsche Freundin von mir war zunächst nur wegen des Strandes gekommen. Als sie sich verlief, lud eine Familie sie zum Essen ein. Heute lernt sie Arabisch.\n\nEntscheidend scheint mir deshalb weniger zu sein, wie weit oder wie teuer man reist, als vielmehr, mit welcher Haltung. Wer neugierig ist, lernt bereits im Nachbardorf etwas; wer nur Bestätigung sucht, kommt auch von einer Weltreise unverändert zurück. Bildung geschieht nicht von selbst, sondern erst dort, wo man bereit ist, sich irritieren zu lassen.\n\nZusammenfassend lässt sich sagen: Reisen bildet nicht automatisch, es kann bilden. Reiseveranstalter könnten dazu beitragen, indem sie Begegnungen statt bloßer Besichtigungen anbieten und einen Teil des Gewinns vor Ort lassen. Die eigentliche Verantwortung liegt aber bei den Reisenden selbst. Vielleicht müsste der Satz künftig lauten: Reisen bildet, sofern man zuhört.',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 20),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Teil 1A: Präsentation',
          instruction: 'قدّم عرضاً قصيراً، وتحدّث عن كل النقاط بالترتيب.',
          prompt: 'Halten Sie eine kurze Präsentation (etwa drei Minuten) zum Thema „Ein Gegenstand, der die Welt verändert hat“.',
          points: [
            'Einleitung',
            'Geschichte und Bedeutung des Gegenstandes',
            'Positive und negative Folgen',
            'Schluss',
          ],
          phrases: [
            'Auf den ersten Blick wirkt … unscheinbar, doch …',
            'Dies hatte zur Folge, dass …',
            'Damit komme ich zum Schluss.',
          ],
          model: [
            ListeningLine(
              'Sehr geehrte Damen und Herren, wenn von großen Erfindungen die Rede ist, denken die meisten an die Dampfmaschine oder den Computer. Ich möchte über etwas sprechen, das auf den ersten Blick unscheinbar wirkt: den Container. Bis in die fünfziger Jahre wurden Schiffe von Hand beladen, Sack für Sack. Das dauerte oft länger als die Überfahrt selbst. Dann kam ein amerikanischer Spediteur auf den Gedanken, Waren in einheitliche Kisten zu packen, die vom Lastwagen direkt aufs Schiff gehoben werden. Dies hatte zur Folge, dass der Transport so billig wurde, dass er im Preis kaum noch eine Rolle spielt. Eine Jeans kann heute in vier Ländern gefertigt werden, bevor sie bei uns im Regal liegt. Für die Verbraucher bedeutet das niedrige Preise, für viele Regionen Arbeitsplätze. Die Kehrseite darf man nicht verschweigen. In den Häfen verloren Zehntausende ihre Arbeit, und der Schiffsverkehr belastet das Klima erheblich. Außerdem hat uns die Pandemie gezeigt, wie verletzlich ein System ist, in dem alles unterwegs und nichts auf Lager ist. Damit komme ich zum Schluss. Der Container hat die Welt nicht lauter, sondern leiser verändert als andere Erfindungen, und gerade deshalb wird er unterschätzt. Vielen Dank.',
            ),
          ],
          checklist: [
            'بدأتُ بالموضوع وهيكل العرض، وختمتُ بشكر.',
            'تحدّثتُ عن كل النقاط بالترتيب.',
            'ذكرتُ إيجابيات وسلبيات.',
            'قلتُ رأيي بوضوح.',
            'استعملتُ روابط مثل [[außerdem]] و[[deshalb]] و[[obwohl]].',
          ],
          answerTime: Duration(seconds: 210),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Teil 1B: Zusammenfassen und nachfragen',
          instruction:
              'لخّص العرض الذي سمعته في جمل قليلة، ثم اطرح سؤالين عنه.',
          prompt: 'Fassen Sie die Präsentation Ihrer Partnerin zusammen und stellen Sie Fragen. (Üben Sie mit der Musterantwort aus Teil 1A.)',
          points: [
            'Thema und Hauptgedanke',
            'Wichtigste Punkte',
            'Zwei Fragen',
          ],
          phrases: [
            'In der Präsentation ging es um …',
            'Hervorgehoben wurde, dass …',
            'Mich würde interessieren, inwiefern …',
          ],
          model: [
            ListeningLine(
              'In der Präsentation ging es um den Container und seine Bedeutung für den Welthandel. Zunächst wurde geschildert, wie mühsam das Beladen von Schiffen früher war. Hervorgehoben wurde, dass erst die einheitliche Größe den Transport so günstig gemacht hat, dass Waren heute in mehreren Ländern hergestellt werden. Als Nachteile wurden der Verlust von Arbeitsplätzen in den Häfen, die Belastung des Klimas und die Anfälligkeit der Lieferketten genannt. Mich würde interessieren, inwiefern sich Unternehmen seit der Pandemie umgestellt haben. Außerdem frage ich mich, ob es umweltfreundlichere Schiffe bereits gibt oder ob das noch Zukunftsmusik ist.',
            ),
          ],
          checklist: [
            'ذكرتُ الموضوع والفكرة الأساسية.',
            'لخّصتُ بكلماتي، بلا رأيي.',
            'طرحتُ سؤالين مفتوحين.',
          ],
          answerTime: Duration(seconds: 120),
        ),
        SpeakingTask(
          id: 's3',
          title: 'Teil 2: Diskussion',
          instruction: 'ناقش السؤال: رأيك، والأسباب، والردّ على الرأي الآخر.',
          prompt: 'Diskutieren Sie das Zitat: „Wer immer erreichbar ist, ist nirgends ganz anwesend.“',
          points: [
            'Wie verstehen Sie das Zitat?',
            'Inwieweit stimmen Sie zu?',
            'Begründen Sie mit Beispielen.',
            'Reagieren Sie auf andere Meinungen.',
          ],
          phrases: [
            'Ich verstehe das Zitat so, dass …',
            'Diese Sichtweise greift meines Erachtens zu kurz, …',
            'Darin stimme ich Ihnen zu, wenngleich …',
          ],
          model: [
            ListeningLine(
              'Ich verstehe das Zitat so, dass unsere Aufmerksamkeit begrenzt ist. Wer beim Abendessen auf eine Nachricht wartet, sitzt zwar am Tisch, ist aber mit den Gedanken woanders.',
            ),
            ListeningLine(
              'Diese Sichtweise greift meines Erachtens zu kurz. Mein Vater lebt allein und ist krank. Gerade weil ich erreichbar bin, kann ich einen Abend mit Freunden überhaupt genießen.',
              voice: 1,
            ),
            ListeningLine(
              'Das ist ein schönes Gegenbeispiel. Trotzdem gibt es doch einen Unterschied zwischen einem Notfall und zwanzig belanglosen Nachrichten.',
            ),
            ListeningLine(
              'Darin stimme ich Ihnen zu, wenngleich ich die Schuld nicht beim Gerät suchen würde. Auch früher waren Menschen abwesend, sie lasen eben Zeitung.',
              voice: 1,
            ),
            ListeningLine(
              'Eine Zeitung vibriert allerdings nicht. Die Programme sind so gestaltet, dass sie uns unterbrechen, daran verdient jemand.',
            ),
            ListeningLine(
              'Da ist etwas dran. Vielleicht müsste man das Zitat ergänzen: Wer für alle immer erreichbar ist, ist nirgends ganz anwesend.',
              voice: 1,
            ),
            ListeningLine(
              'Mit dieser Fassung könnte ich leben. Für wenige Menschen erreichbar zu sein, ist Fürsorge, für alle erreichbar zu sein, ist Zerstreuung.',
            ),
            ListeningLine('Das haben Sie treffend zusammengefasst.', voice: 1),
          ],
          checklist: [
            'قلتُ رأيي وبرّرتُه بحجّتين.',
            'رددتُ على حجّة مخالفة بلطف.',
            'استعملتُ عبارات النقاش، مثل [[Da bin ich anderer Meinung]].',
            'لخّصتُ النتيجة في النهاية.',
          ],
          answerTime: Duration(seconds: 210),
        ),
      ],
    ),
  ],
);
