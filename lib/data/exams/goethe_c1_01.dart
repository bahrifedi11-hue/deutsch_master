import '../../models/exam.dart';

/// «امتحان تدريبي على شكل Goethe C1 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const goetheC1Exam01 = PracticeExam(
  id: 'goethe-c1-01',
  format: ExamFormat.goethe,
  levelCode: 'C1',
  number: 1,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 65),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction: 'أكمل الفراغات المرقّمة في النص. اختر a أو b أو c أو d.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Die Rückkehr der Stille',
              body: 'Wer in einer Großstadt lebt, nimmt den Lärm oft gar nicht mehr [1]. Erst im Urlaub, wenn nachts kein Motor heult, fällt auf, unter welcher Anspannung man sonst steht. Mediziner weisen seit Langem darauf [2], dass dauerhafter Lärm den Blutdruck erhöht, und zwar auch dann, wenn die Betroffenen angeben, sich längst daran gewöhnt zu haben.\n\nEinige Städte ziehen daraus nun Konsequenzen und weisen sogenannte Ruheinseln [3]. Dabei handelt es sich [4] um große Parks als vielmehr um kleine Innenhöfe, Friedhöfe oder Plätze, die sich mit geringem Aufwand schützen lassen. Den Ausschlag gibt nicht [5] der gemessene Schallpegel: Auch ein plätschernder Brunnen erreicht beachtliche Werte, wird aber als wohltuend empfunden.\n\nKritiker halten das Konzept für reine Kosmetik. Statt einzelne Oasen zu schaffen, müsse man das Übel an der [6] packen und den Verkehr verringern. Die Befürworter räumen das durchaus [7], geben jedoch zu bedenken, dass sich ein Innenhof in wenigen Wochen umgestalten lässt, eine Verkehrspolitik hingegen erst in Jahrzehnten. [8], so ihr Argument, sei eine kleine Verbesserung heute besser als eine große, die nie kommt.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l1',
              question: 'nimmt den Lärm oft gar nicht mehr ___',
              options: ['hin', 'fest', 'auf', 'wahr'],
              answer: 3,
            ),
            ChoiceQuestion(
              id: 'l2',
              question: 'Mediziner weisen seit Langem darauf ___',
              options: ['ab', 'an', 'hin', 'zu'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l3',
              question: 'Städte weisen sogenannte Ruheinseln ___',
              options: ['vor', 'aus', 'nach', 'ein'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l4',
              question: 'Dabei handelt es sich ___ um große Parks als vielmehr um kleine Innenhöfe',
              options: ['weniger', 'seltener', 'mehr', 'kaum'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l5',
              question:
                  'Den Ausschlag gibt nicht ___ der gemessene Schallpegel',
              options: ['selbst', 'nur noch', 'bereits', 'allein'],
              answer: 3,
            ),
            ChoiceQuestion(
              id: 'l6',
              question: 'das Übel an der ___ packen',
              options: ['Spitze', 'Quelle', 'Wurzel', 'Basis'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l7',
              question: 'Die Befürworter räumen das durchaus ___',
              options: ['aus', 'ein', 'weg', 'auf'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l8',
              question:
                  '___, so ihr Argument, sei eine kleine Verbesserung besser …',
              options: ['Ohnehin', 'Vorhin', 'Vergebens', 'Nirgends'],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Vom Nutzen des Zweifels',
              body: 'In kaum einer Branche ist die Bereitschaft, Fehler einzugestehen, so ausgeprägt wie in der Luftfahrt. Nach jedem noch so geringfügigen Zwischenfall können Pilotinnen und Piloten anonym Bericht erstatten, ohne Sanktionen fürchten zu müssen. Dass Fliegen heute zu den sichersten Arten der Fortbewegung zählt, ist nicht zuletzt dieser Praxis zu verdanken. Umso bemerkenswerter ist, wie schwer sich andere Bereiche damit tun, sie zu übernehmen.\n\nDie Soziologin Friederike Aigner hat drei Jahre lang untersucht, wie in Krankenhäusern über Fehler gesprochen wird. Ihr Befund fällt ernüchternd aus. Zwar verfügen inzwischen fast alle Häuser über ein Meldesystem, genutzt wird es aber überwiegend von Pflegekräften, kaum von Ärzten. Aigner führt das weniger auf persönliche Eitelkeit zurück als auf eine Ausbildung, in der Unsicherheit als Makel gilt. Wer als junge Assistenzärztin zugibt, etwas nicht zu wissen, gefährdet ihrer Beobachtung nach den Ruf, auf den sie für ihre Karriere angewiesen ist.\n\nEs wäre allerdings ein Irrtum, die Lösung in einer bloßen Kopie des Cockpits zu suchen. Ein Flug folgt einem festgelegten Ablauf, eine Erkrankung nicht. Checklisten, die vor dem Start Leben retten, können am Krankenbett sogar schaden, wenn sie das Nachdenken ersetzen. Aigner berichtet von einer Station, auf der jedes Formular gewissenhaft ausgefüllt war, während niemandem auffiel, dass eine Patientin die verordneten Tabletten gar nicht schlucken konnte.\n\nWas sich hingegen übertragen lasse, sei eine Haltung. In Teams, in denen die Leitung regelmäßig von eigenen Fehlern erzählt, wird nachweislich mehr gemeldet, und zwar nicht, weil dort mehr schiefginge. Aigner nennt das „vorgelebten Zweifel“. Er koste nichts, verlange aber Überwindung, gerade von denjenigen, die in der Hierarchie am weitesten oben stehen.\n\nSkeptiker befürchten, dass Patienten das Vertrauen verlieren, wenn Ärzte ihre Unsicherheit offenlegen. Die wenigen vorhandenen Studien deuten auf das Gegenteil hin: Wer erfährt, warum etwas schiefgegangen ist und welche Lehren daraus gezogen wurden, klagt seltener als jemand, dem man ausweicht. Ob sich dieses Ergebnis verallgemeinern lässt, bleibt offen, denn untersucht wurden bislang nur leichtere Fälle. Ein Argument für das Schweigen lässt sich daraus freilich nicht ableiten.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l9',
              question: 'Warum ist Fliegen laut Text so sicher?',
              options: [
                'Weil Fehler streng bestraft werden.',
                'Weil Piloten länger ausgebildet werden.',
                'Weil man offen mit Fehlern umgeht.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'Was stellte Aigner über die Meldesysteme fest?',
              options: [
                'Sie sind zu kompliziert.',
                'Eine Berufsgruppe benutzt sie kaum.',
                'Sie fehlen in den meisten Häusern.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l11',
              question: 'Womit erklärt Aigner das Verhalten der Ärzte?',
              options: [
                'mit ihrer beruflichen Prägung',
                'mit ihrem Zeitmangel',
                'mit ihrem Charakter',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l12',
              question: 'Was soll das Beispiel der Patientin zeigen?',
              options: [
                'Man braucht mehr Checklisten.',
                'Pflegekräfte arbeiten ungenau.',
                'Formulare garantieren keine gute Behandlung.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l13',
              question: 'Warum werden in manchen Teams mehr Fehler gemeldet?',
              options: [
                'Vorgesetzte sprechen über eigene Fehler.',
                'Die Meldungen werden bezahlt.',
                'Es passieren dort mehr Fehler.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l14',
              question: 'Was sagen die Studien über Patienten?',
              options: [
                'Offenheit zerstört das Vertrauen.',
                'Erklärungen verringern die Zahl der Klagen.',
                'Die Mehrheit will nichts über Fehler wissen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l15',
              question: 'Wie bewertet der Autor die Studien?',
              options: [
                'Er hält sie für wertlos.',
                'Er sieht darin einen endgültigen Beweis.',
                'Er weist auf ihre begrenzte Aussagekraft hin.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'في النص فراغات مرقّمة. أيّ جملة تناسب كل فراغ؟ تبقى جمل بلا استعمال.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Warum wir Dinge behalten, die wir nicht brauchen',
              body: 'Im Keller meiner Tante steht ein Karton mit der Aufschrift „Schnüre, zu kurz zum Verwenden“. [1] Dabei ist er nur ein besonders ehrliches Beispiel für ein Verhalten, das fast alle kennen. In einem durchschnittlichen Haushalt, so schätzt man, befinden sich rund zehntausend Gegenstände. [2]\n\nPsychologen erklären das unter anderem mit dem sogenannten Besitzeffekt. In einem klassischen Versuch schenkte man der Hälfte der Teilnehmenden eine Tasse und fragte sie anschließend, zu welchem Preis sie sie verkaufen würden. [3] Offenbar genügen wenige Minuten, um aus einer beliebigen Tasse die eigene zu machen.\n\nHinzu kommt die Furcht vor der Zukunft. Man könnte das Ladegerät ja doch noch einmal brauchen. [4] Wer Mangel erlebt hat, wirft bekanntlich besonders ungern etwas weg, und diese Vorsicht wird mitunter über Generationen weitergegeben.\n\nIn den letzten Jahren hat sich daraus ein regelrechter Markt entwickelt. Ratgeber versprechen, dass mit dem Kleiderschrank auch das Leben in Ordnung komme. [5] Untersuchungen dazu gibt es kaum, und wo es sie gibt, sind die Effekte bescheiden.\n\nInteressanter ist die Frage, was geschieht, wenn Menschen ausmisten müssen, etwa nach einem Todesfall. [6] Eine Trauerbegleiterin, mit der ich gesprochen habe, rät deshalb, ein Jahr zu warten. Manche fotografieren die Dinge, bevor sie sie weggeben. [7]\n\nMeine Tante hat ihren Karton übrigens im vergangenen Winter geöffnet, um einen Drachen für ihren Enkel zu bauen. [8] Er hängt seitdem über ihrem Küchentisch, und niemand wagt es mehr, über Schnüre zu lachen.',
            ),
            ReadingText(
              heading: 'Sätze',
              body: 'a Sie verlangten im Schnitt doppelt so viel, wie die anderen zu zahlen bereit waren.\nb Aneinandergeknotet reichten die Reste genau für den Schwanz.\nc Benutzt wird davon regelmäßig nur ein Bruchteil.\nd Ob das zutrifft, ist wissenschaftlich allerdings schwach belegt.\ne Die Farbe der Tasse spielte dabei eine entscheidende Rolle.\nf Die Familie macht sich seit Jahren darüber lustig.\ng So bleibt die Erinnerung, während der Platz frei wird.\nh Dann wird jeder Pullover zu einer Entscheidung über die Vergangenheit.\ni Dass es zu einem längst entsorgten Telefon gehört, ändert daran wenig.\nj Aus diesem Grund sind Keller in Neubauten heute meist kleiner.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l16',
              question: 'Lücke 1',
              letters: 'abcdefghij',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l17',
              question: 'Lücke 2',
              letters: 'abcdefghij',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l18',
              question: 'Lücke 3',
              letters: 'abcdefghij',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l19',
              question: 'Lücke 4',
              letters: 'abcdefghij',
              answer: 'i',
            ),
            LetterQuestion(
              id: 'l20',
              question: 'Lücke 5',
              letters: 'abcdefghij',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l21',
              question: 'Lücke 6',
              letters: 'abcdefghij',
              answer: 'h',
            ),
            LetterQuestion(
              id: 'l22',
              question: 'Lücke 7',
              letters: 'abcdefghij',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l23',
              question: 'Lücke 8',
              letters: 'abcdefghij',
              answer: 'b',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction:
              'في أيّ نص تجد هذه المعلومة؟ إذا لم تكن في أيّ نص، اختر 0.',
          texts: [
            ReadingText(
              heading: 'Thema: Übersetzen im Zeitalter der Maschinen',
              body: 'Vier Fachleute nehmen Stellung.',
            ),
            ReadingText(
              heading: 'a Regula Imhof, Literaturübersetzerin',
              body: 'Eine Maschine liefert mir in Sekunden einen Rohtext, der auf den ersten Blick beeindruckt. Auf den zweiten merkt man, dass jeder Autor plötzlich gleich klingt. Ironie, Rhythmus, ein absichtlich schiefes Bild: All das wird geglättet. Die Nachbearbeitung kostet mich deshalb mehr Zeit als eine eigene Übersetzung. Dass Verlage dafür nur noch das halbe Honorar anbieten, halte ich für kurzsichtig, denn die Leser werden es merken.',
            ),
            ReadingText(
              heading: 'b Ferdinand Löw, Leiter eines Übersetzungsbüros',
              body: 'Neun von zehn Aufträgen sind heute Bedienungsanleitungen und Verträge. Da arbeiten wir selbstverständlich mit Software, alles andere wäre unwirtschaftlich. Meine Angestellten prüfen und verantworten die Ergebnisse. Entlassen habe ich niemanden, im Gegenteil: Weil Übersetzen billiger geworden ist, lassen die Kunden Texte übersetzen, auf die sie früher verzichtet hätten.',
            ),
            ReadingText(
              heading: 'c Dr. Samira Toumi, Dolmetscherin im Krankenhaus',
              body: 'Wenn eine Mutter erfährt, dass ihr Kind schwer krank ist, geht es nicht um Wörter allein. Ich sehe, ob jemand nickt, ohne verstanden zu haben. Neulich hatte ein Programm „nüchtern“ mit „nicht betrunken“ wiedergegeben, die Operation musste verschoben werden. Trotzdem bin ich froh, wenn nachts um drei wenigstens ein Gerät da ist und nicht gar niemand.',
            ),
            ReadingText(
              heading: 'd Prof. Ansgar Riedl, Sprachwissenschaftler',
              body: 'Die Programme sind so gut, wie die Daten, mit denen sie trainiert werden. Für Englisch oder Spanisch gibt es davon mehr als genug, für die meisten der rund siebentausend Sprachen fast nichts. Wer eine kleine Sprache spricht, wird künftig noch stärker gezwungen sein, auf eine große auszuweichen. Diese Folge wird in der Debatte erstaunlich selten erwähnt.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l24',
              question:
                  'Der technische Fortschritt hat zu mehr Nachfrage geführt.',
              letters: 'abcd0',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l25',
              question: 'Eine falsche Übersetzung hatte praktische Folgen.',
              letters: 'abcd0',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l26',
              question: 'Nicht alle Sprachgemeinschaften profitieren in gleichem Maß.',
              letters: 'abcd0',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l27',
              question:
                  'Junge Menschen sollten den Beruf nicht mehr ergreifen.',
              letters: 'abcd0',
              answer: '0',
            ),
            LetterQuestion(
              id: 'l28',
              question: 'Maschinen nehmen Texten ihren persönlichen Stil.',
              letters: 'abcd0',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l29',
              question: 'Im Notfall ist Technik besser als keine Hilfe.',
              letters: 'abcd0',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l30',
              question: 'Die Bezahlung hat sich verschlechtert.',
              letters: 'abcd0',
              answer: 'a',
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
          instruction: 'ستسمع بودكاست. أيّ شخص يقول هذا؟',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Willkommen zu „Alltagsforschung“. Unser Thema ist das Pendeln. Ich spreche mit Corinna Behr, die täglich drei Stunden unterwegs ist, und mit dem Verkehrspsychologen Hannes Lutz. Frau Behr, warum tun Sie sich das an?',
                ),
                ListeningLine(
                  'Das werde ich oft gefragt! Mein Mann hat den Hof seiner Eltern übernommen, den kann man schlecht in die Stadt verlegen. Und ich hänge an meiner Stelle im Labor.',
                  voice: 1,
                ),
                ListeningLine(
                  'Das ist typisch: Pendler unterschätzen selten die Strecke, sondern den Preis, den sie dafür zahlen. Man rechnet Benzin und Fahrkarten zusammen, aber nicht die Abende, an denen man zu müde für Freunde ist.',
                  voice: 2,
                ),
                ListeningLine(
                  'Ich wohne sieben Minuten vom Studio entfernt und muss gestehen, dass mir der Übergang manchmal fehlt. Ich komme zu Hause an und bin innerlich noch bei der Sendung.',
                ),
                ListeningLine(
                  'Das bestätigen Untersuchungen. Ein Arbeitsweg von etwa einer Viertelstunde wird als angenehmer empfunden als gar keiner.',
                  voice: 2,
                ),
                ListeningLine(
                  'Bei mir ist es die Zugfahrt am Abend. Da höre ich Musik, und wenn ich aussteige, ist der Arbeitstag wirklich vorbei. Mit dem Auto wäre das undenkbar, das habe ich einen Winter lang versucht.',
                  voice: 1,
                ),
                ListeningLine('Und wenn der Zug ausfällt?'),
                ListeningLine(
                  'Dann ärgere ich mich furchtbar, vor allem, wenn niemand sagt, was los ist.',
                  voice: 1,
                ),
                ListeningLine(
                  'Genau das ist entscheidend: Nicht die Verspätung selbst erzeugt Stress, sondern das Gefühl, ausgeliefert zu sein. Zehn Minuten Stau, die man erwartet, verkraftet man besser als fünf unerwartete.',
                  voice: 2,
                ),
                ListeningLine(
                  'Was raten Sie Menschen, die vor der Entscheidung stehen?',
                ),
                ListeningLine(
                  'Fahren Sie die Strecke eine Woche lang zur Probe, und zwar im November.',
                  voice: 2,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                question: 'Private Gründe verhindern einen Umzug.',
                options: ['Moderatorin', 'Frau Behr', 'Herr Lutz'],
                answer: 1,
                fixedOrder: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h2',
                  question: 'Viele berücksichtigen nicht, was sie an Lebensqualität verlieren.',
                  options: ['Moderatorin', 'Frau Behr', 'Herr Lutz'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h3',
                  question: 'Ein kurzer Weg macht es mir schwer, abzuschalten.',
                  options: ['Moderatorin', 'Frau Behr', 'Herr Lutz'],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h4',
                  question:
                      'Der Heimweg hilft mir, die Arbeit hinter mir zu lassen.',
                  options: ['Moderatorin', 'Frau Behr', 'Herr Lutz'],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h5',
                  question: 'Was man vorhersehen kann, belastet weniger.',
                  options: ['Moderatorin', 'Frau Behr', 'Herr Lutz'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h6',
                  question: 'Man sollte den Weg vorher testen.',
                  options: ['Moderatorin', 'Frau Behr', 'Herr Lutz'],
                  answer: 2,
                  fixedOrder: true,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'ستسمع مقابلة. هل الجملة صحيحة، أم خاطئة، أم لا يقول النص شيئاً عنها؟',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Heute bei uns: die Glaziologin Doktor Mirjam Stadler, die Gletscher in den Alpen vermisst. Frau Stadler, Sie waren gerade zwei Wochen am Berg. Wie sieht es dort aus?',
                ),
                ListeningLine(
                  'Deprimierend, um ehrlich zu sein. An einer Stelle, an der wir vor zwölf Jahren eine vier Meter lange Stange ins Eis gebohrt hatten, lag sie jetzt frei auf dem Geröll.',
                  voice: 1,
                ),
                ListeningLine('Wie misst man so etwas? Mit Satelliten?'),
                ListeningLine(
                  'Auch. Aber Satelliten zeigen vor allem die Fläche, nicht zuverlässig die Dicke. Dafür brauchen wir nach wie vor Bohrer, Schaufel und gute Knie.',
                  voice: 1,
                ),
                ListeningLine(
                  'Warum sollte es jemanden in Hamburg kümmern, wenn ein Gletscher verschwindet?',
                ),
                ListeningLine(
                  'Weil Gletscher Wasserspeicher sind. In trockenen Sommern stammt ein erheblicher Teil des Rheinwassers aus der Schmelze. Fehlt es, fahren weniger Schiffe, und das spürt man auch im Norden.',
                  voice: 1,
                ),
                ListeningLine(
                  'Manche Skigebiete decken ihre Gletscher im Sommer mit Tüchern ab. Hilft das?',
                ),
                ListeningLine(
                  'Örtlich ja, man rettet damit bis zu sechzig Prozent des Eises, das sonst schmelzen würde. Einen ganzen Gletscher so zu schützen, würde Milliarden kosten. Es ist ein Pflaster, keine Therapie.',
                  voice: 1,
                ),
                ListeningLine('Finden Sie im Eis manchmal Unerwartetes?'),
                ListeningLine(
                  'Ständig. Alte Skier, ein Teil eines Flugzeugs, einmal einen Lederschuh, der über tausend Jahre alt war. Der steht jetzt im Museum in Chur.',
                  voice: 1,
                ),
                ListeningLine('Werden Sie angefeindet?'),
                ListeningLine(
                  'Es kommen E-Mails, ja. Eine Zeit lang habe ich auf jede geantwortet, inzwischen nur noch auf die, in denen eine echte Frage steht.',
                  voice: 1,
                ),
                ListeningLine('Haben Sie Hoffnung?'),
                ListeningLine(
                  'Die kleinen Gletscher sind verloren, da mache ich niemandem etwas vor. Bei den großen haben wir noch Einfluss darauf, wie viel übrig bleibt. Und das ist ein Unterschied, für den es sich lohnt, nasse Füße zu bekommen.',
                  voice: 1,
                ),
                ListeningLine('Nehmen Sie auch Laien mit?'),
                ListeningLine(
                  'Einmal im Jahr eine Schulklasse. Die Kinder dürfen selbst messen, und danach muss ich ihnen nichts mehr erklären.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                question: 'Die Messstange war von Eis befreit.',
                options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
                answer: 0,
                fixedOrder: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h8',
                  question: 'Satelliten machen die Arbeit vor Ort überflüssig.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h9',
                  question: 'Frau Stadler ist in Hamburg aufgewachsen.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h10',
                  question:
                      'Der Rückgang der Gletscher beeinflusst die Schifffahrt.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h11',
                  question: 'Das Abdecken mit Tüchern ist für ganze Gletscher sinnvoll.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h12',
                  question: 'Den Lederschuh hat eine Schulklasse entdeckt.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h13',
                  question: 'Frau Stadler beantwortet jede Nachricht, die sie bekommt.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h14',
                  question: 'Bei großen Gletschern kann man das Ausmaß noch beeinflussen.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h15',
                  question: 'Die Schule bezahlt die Fahrt zum Gletscher.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 2,
                  fixedOrder: true,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 3',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Abend zur Diskussion „Brauchen wir ein Pflichtjahr für alle?“. Ich begrüße die Politikerin Gesine Harms und den Studierendenvertreter Leander Pohl. Frau Harms, Sie fordern ein Jahr Dienst für die Gesellschaft.',
                ),
                ListeningLine(
                  'Ja, weil junge Menschen sonst kaum noch aus ihrer eigenen Blase herauskommen. Wer ein Jahr im Pflegeheim oder bei der Feuerwehr war, sieht das Land mit anderen Augen.',
                  voice: 1,
                ),
                ListeningLine(
                  'Das klingt schön. Nur würden Sie nicht wagen, dasselbe von Fünfzigjährigen zu verlangen. Nach der Pandemie und angesichts der Klimakrise wird schon wieder den Jungen etwas abverlangt.',
                  voice: 2,
                ),
                ListeningLine(
                  'Den Punkt nehme ich ernst. Deshalb schlage ich vor, dass man den Dienst irgendwann im Leben leisten kann, auch mit sechzig.',
                  voice: 1,
                ),
                ListeningLine('Das ist neu. In Ihrem Papier stand das nicht.'),
                ListeningLine(
                  'Ich habe dazugelernt, das soll in der Politik ja vorkommen.',
                  voice: 1,
                ),
                ListeningLine(
                  'Bleibt das Problem, dass Zwang und Engagement sich ausschließen. In den Freiwilligendiensten gibt es heute mehr Bewerber als Plätze! Bauen Sie doch erst einmal diese aus, und bezahlen Sie die Leute so, dass sie davon Miete zahlen können.',
                  voice: 2,
                ),
                ListeningLine('Wie viel bekommt man denn derzeit?'),
                ListeningLine(
                  'Vierhundert Euro, wenn man Glück hat. Das können sich nur diejenigen leisten, die bei den Eltern wohnen.',
                  voice: 2,
                ),
                ListeningLine(
                  'Da bin ich ganz bei Ihnen, das Geld reicht nicht. Aber freiwillig melden sich vor allem Abiturienten. Mir geht es gerade um die anderen.',
                  voice: 1,
                ),
                ListeningLine(
                  'Und was sagen die Heime? Meine Schwester ist Pflegerin. Sie befürchtet, dass sie ständig unmotivierte Achtzehnjährige einarbeiten muss, statt sich um die Bewohner zu kümmern.',
                  voice: 2,
                ),
                ListeningLine(
                  'Das wäre fatal, dafür müsste es eigene Betreuer geben. Ich will den Fachkräften nichts aufbürden.',
                  voice: 1,
                ),
                ListeningLine('Das alles kostet Milliarden.'),
                ListeningLine(
                  'Richtig, und ich werde nicht behaupten, dass sich das von selbst rechnet. Es ist eine Investition in den Zusammenhalt.',
                  voice: 1,
                ),
                ListeningLine(
                  'Wenn es um Zusammenhalt geht, fangen Sie bei den Schulen an. Dort werden die Kinder mit zehn Jahren getrennt, und später wundert man sich.',
                  voice: 2,
                ),
                ListeningLine(
                  'Ein eigenes Thema, das wir gern einmal aufgreifen. Ich danke Ihnen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h16',
                question: 'Was erhofft sich Frau Harms vom Pflichtjahr?',
                options: [
                  'bessere Schulnoten',
                  'Einblicke in andere Lebenswelten',
                  'billige Arbeitskräfte',
                ],
                answer: 1,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h17',
                  question: 'Was stört Herrn Pohl an der Idee?',
                  options: [
                    'dass nur Junge betroffen wären',
                    'dass sie zu spät kommt',
                    'dass es zu wenige Heime gibt',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h18',
                  question: 'Wie reagiert Frau Harms auf seine Kritik?',
                  options: [
                    'Sie weist die Kritik zurück.',
                    'Sie hat ihren Vorschlag angepasst.',
                    'Sie zieht den Vorschlag zurück.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h19',
                  question:
                      'Was fordert Herr Pohl für die Freiwilligendienste?',
                  options: [
                    'strengere Auswahl',
                    'kürzere Dauer',
                    'mehr Plätze und mehr Geld',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h20',
                  question: 'In welchem Punkt sind sich beide einig?',
                  options: [
                    'Die Bezahlung ist zu niedrig.',
                    'Zwang ist notwendig.',
                    'Es melden sich zu viele Abiturienten.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h21',
                  question: 'Wovor hat Herrn Pohls Schwester Angst?',
                  options: [
                    'vor weniger Lohn',
                    'vor zusätzlicher Belastung',
                    'vor dem Verlust ihrer Stelle',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h22',
                  question: 'Was sagt Frau Harms über die Kosten?',
                  options: [
                    'Sie seien hoch, aber gerechtfertigt.',
                    'Sie würden bald wieder eingenommen.',
                    'Sie seien niedriger als gedacht.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h23',
                  question: 'Wo müsste man laut Herrn Pohl zuerst ansetzen?',
                  options: [
                    'bei der Feuerwehr',
                    'in den Pflegeheimen',
                    'im Schulsystem',
                  ],
                  answer: 2,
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
                  'Sehr geehrte Damen und Herren, ich darf Sie zur heutigen Vorlesung über die Geschichte der Landkarte begrüßen. Karten gelten gemeinhin als objektiv. Man fragt sie nach dem Weg, nicht nach ihrer Meinung. Genau diese Vorstellung möchte ich heute erschüttern. Jede Karte ist eine Auswahl, und jede Auswahl folgt einem Interesse. Beginnen wir mit der wohl bekanntesten Weltkarte, die im sechzehnten Jahrhundert für die Seefahrt entworfen wurde. Sie bildet Winkel korrekt ab, was für das Steuern eines Schiffes unerlässlich war. Der Preis dafür ist, dass Flächen in der Nähe der Pole gewaltig aufgebläht erscheinen. Grönland wirkt so groß wie Afrika, das in Wirklichkeit vierzehnmal größer ist. Dem Kartografen daraus einen Vorwurf zu machen, wäre allerdings ungerecht: Er wollte Seeleuten helfen, nicht Schulkindern die Welt erklären. Problematisch wurde es erst, als man die Karte zweckentfremdet in Klassenzimmer hängte. Ein zweites Beispiel: leere Flächen. Auf europäischen Karten des neunzehnten Jahrhunderts erscheint das Innere Afrikas häufig weiß. Bewohnt war es selbstverständlich trotzdem. Bemerkenswert ist, dass auf älteren Karten dort noch Reiche und Städte eingezeichnet waren. Man hat sie entfernt, weil sie nicht von Europäern vermessen worden waren. Die Leere war also nicht der Ausgangspunkt, sie wurde hergestellt, und sie ließ sich hervorragend als Einladung verstehen. Drittens die Gegenwart. Die Karte auf Ihrem Telefon zeigt Ihnen Restaurants, aber womöglich nicht das Obdachlosenheim nebenan. Was erscheint, hängt davon ab, wer bezahlt und wonach Sie früher gesucht haben. Zwei Personen, die am selben Ort stehen, sehen mitunter verschiedene Karten. Das gab es in der gesamten Geschichte noch nie. Lassen Sie mich mit einer erfreulichen Entwicklung schließen. In vielen Ländern zeichnen Freiwillige inzwischen eigene Karten, etwa von Siedlungen, die auf amtlichen Plänen fehlen. Nach Erdbeben haben Rettungskräfte damit nachweislich schneller zu den Verschütteten gefunden. Eine Karte kann also Menschen verschwinden lassen, sie kann sie aber auch sichtbar machen. Für die kommende Woche bitte ich Sie, eine Karte Ihres Heimatortes aus dem Gedächtnis zu zeichnen. Achten Sie darauf, was Sie weglassen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h24',
                question: 'Welche Ansicht will die Dozentin widerlegen?',
                options: [
                  'dass Karten neutral sind',
                  'dass Karten veraltet sind',
                  'dass Karten kompliziert sind',
                ],
                answer: 0,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h25',
                  question:
                      'Wozu diente die Weltkarte aus dem 16. Jahrhundert?',
                  options: [
                    'zur Berechnung von Flächen',
                    'zur Navigation auf See',
                    'zum Unterricht in der Schule',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h26',
                  question: 'Was meint sie zur Kritik am Kartografen?',
                  options: [
                    'Sie kommt zu spät.',
                    'Sie ist berechtigt.',
                    'Sie trifft den Falschen.',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h27',
                  question: 'Warum waren Teile Afrikas auf den Karten weiß?',
                  options: [
                    'Die Farbe war zu teuer.',
                    'Vorhandenes Wissen wurde gestrichen.',
                    'Dort lebte niemand.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h28',
                  question: 'Was ist an digitalen Karten neu?',
                  options: [
                    'Sie zeigen jedes Gebäude.',
                    'Sie enthalten keine Fehler.',
                    'Sie sind nicht für alle gleich.',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h29',
                  question: 'Was leisten die Karten der Freiwilligen?',
                  options: [
                    'Sie können Leben retten.',
                    'Sie bringen den Bewohnern Geld ein.',
                    'Sie ersetzen die amtlichen Pläne.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h30',
                  question: 'Welche Aufgabe bekommen die Studierenden?',
                  options: [
                    'ihren Heimatort zu vermessen',
                    'alte Karten zu vergleichen',
                    'eine eigene Karte zu entwerfen',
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
          title: 'Aufgabe 1: Diskussionsbeitrag',
          instruction: 'اكتب رأيك في الموضوع، مع الأسباب.',
          prompt: 'In einem Internetforum wird über das Thema „Selbstoptimierung: Müssen wir ständig besser werden?“ diskutiert. Schreiben Sie einen Beitrag (circa 230 Wörter).',
          points: [
            'Beschreiben Sie, wie sich der Wunsch nach Selbstverbesserung im Alltag zeigt.',
            'Erläutern Sie mögliche Ursachen.',
            'Wägen Sie Chancen und Gefahren ab.',
            'Nehmen Sie Stellung und machen Sie einen Vorschlag.',
          ],
          targetWords: 230,
          model: 'Schritte zählen, Schlaf messen, morgens um fünf aufstehen, um vor der Arbeit noch zu meditieren: Wer sich in meinem Bekanntenkreis umhört, könnte meinen, der Mensch sei ein Projekt, das niemals fertig wird.\n\nDie Ursachen dafür liegen meines Erachtens auf mehreren Ebenen. Zum einen ist die Arbeitswelt unsicherer geworden; wer sich nicht fortbildet, fürchtet, ersetzt zu werden. Zum anderen führen uns soziale Netzwerke pausenlos Menschen vor, die scheinbar mühelos schlank, erfolgreich und ausgeglichen sind. Nicht zuletzt verdient eine ganze Industrie daran, dass wir uns für unzulänglich halten.\n\nGrundsätzlich spricht nichts dagegen, an sich zu arbeiten. Ohne den Ehrgeiz, besser zu werden, hätte ich weder Deutsch gelernt noch das Rauchen aufgegeben. Gefährlich wird es jedoch, wenn jede Tätigkeit einen Nutzen haben muss. Eine Freundin von mir hat das Klavierspielen aufgegeben, weil ihre App ihr mitteilte, sie mache keine Fortschritte. Dass sie jeden Abend Freude daran hatte, tauchte in der Statistik nicht auf.\n\nIch plädiere deshalb für eine einfache Regel: Man sollte mindestens eine Sache regelmäßig tun, in der man schlecht ist und schlecht bleiben darf. Bei mir ist es das Singen. Meine Nachbarn mögen das bedauern, mir aber erinnert es jede Woche daran, dass mein Wert nicht von meiner Leistung abhängt. Auch Schulen und Betriebe könnten dazu beitragen, indem sie Pausen nicht als verlorene Zeit behandeln.\n\nWie haltet ihr es damit? Gibt es etwas, das ihr mit Vergnügen schlecht macht?',
        ),
        WritingTask(
          id: 'w2',
          title: 'Aufgabe 2: Nachricht',
          instruction: 'اكتب رسالة رسمية، وتحدّث عن كل النقاط. لا تنسَ المخاطبة والخاتمة المناسبتين.',
          prompt: 'Sie sind Mitglied in einem Sprachverein und hatten zugesagt, beim Sommerfest einen Vortrag zu halten. Aus beruflichen Gründen müssen Sie nun absagen. Schreiben Sie an die Vorsitzende, Frau Dr. Bergmann (circa 120 Wörter).',
          points: [
            'Erklären Sie, was passiert ist.',
            'Drücken Sie Ihr Bedauern aus.',
            'Machen Sie einen Vorschlag für einen Ersatz.',
            'Bieten Sie Ihre Hilfe in anderer Form an.',
          ],
          targetWords: 120,
          model: 'Sehr geehrte Frau Dr. Bergmann,\n\nvor einigen Wochen hatte ich zugesagt, beim Sommerfest über arabische Lehnwörter im Deutschen zu sprechen. Zu meinem großen Bedauern muss ich diese Zusage nun zurückziehen: Mein Arbeitgeber schickt mich kurzfristig zu einer Messe nach Basel, und eine Vertretung ließ sich trotz aller Bemühungen nicht finden.\n\nMir ist bewusst, dass das Programm bereits gedruckt wird, und es ist mir ausgesprochen unangenehm, Ihnen Umstände zu bereiten. Ich habe daher mit meiner Kollegin Ines Ferchichi gesprochen, die zu einem verwandten Thema promoviert. Sie wäre gern bereit, den Vortrag zu übernehmen, und könnte sich morgen bei Ihnen melden.\n\nSelbstverständlich stelle ich ihr meine Folien zur Verfügung. Darüber hinaus würde ich gern beim Herbstfest einspringen, falls Sie dort noch jemanden suchen.\n\nMit freundlichen Grüßen\nYassine Dridi',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 20),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Teil 1: Vortrag halten',
          instruction: 'قدّم عرضاً قصيراً، وتحدّث عن كل النقاط بالترتيب.',
          prompt: 'Thema: „Kulturelle Bildung: Luxus oder Notwendigkeit?“ Halten Sie einen Vortrag von etwa fünf Minuten.',
          points: [
            'Erläutern Sie, was Sie unter kultureller Bildung verstehen.',
            'Nennen Sie Beispiele aus einem Land, das Sie kennen.',
            'Wägen Sie Argumente dafür und dagegen ab.',
            'Beziehen Sie Stellung.',
          ],
          phrases: [
            'Unter … verstehe ich …',
            'Dem steht entgegen, dass …',
            'Abschließend möchte ich festhalten, dass …',
          ],
          model: [
            ListeningLine(
              'Sehr geehrte Damen und Herren, ist kulturelle Bildung ein Luxus, den man sich in guten Zeiten gönnt, oder eine Notwendigkeit? Unter kultureller Bildung verstehe ich nicht nur den Besuch von Museen, sondern jede Gelegenheit, selbst etwas zu gestalten: Theater spielen, ein Instrument lernen, einen Film drehen. Lassen Sie mich mit einem Beispiel aus Tunesien beginnen. In meiner Heimatstadt gab es ein Kulturhaus, in dem Jugendliche für wenig Geld Theater spielen konnten. Ein Nachbarsjunge, der in der Schule kaum den Mund aufmachte, stand dort plötzlich vor zweihundert Leuten auf der Bühne. Als das Haus aus Kostengründen geschlossen wurde, sagte die Verwaltung, es sei ja nur ein Freizeitangebot gewesen. Damit sind wir beim wichtigsten Gegenargument: Wo es an Lehrern und Ärzten fehlt, erscheint Geld für Kunst schwer zu rechtfertigen. Dem steht entgegen, dass die Summen vergleichsweise gering sind, die Folgen des Sparens aber erst Jahre später sichtbar werden. Wer als Kind nie gelernt hat, sich auszudrücken und andere Sichtweisen auszuhalten, tut sich auch in Beruf und Politik schwer. Allerdings darf man kulturelle Bildung nicht überfrachten. Sie ist keine Medizin gegen alle sozialen Probleme, und sie braucht keine Rechtfertigung durch bessere Mathematiknoten. Abschließend möchte ich festhalten, dass ich sie für eine Notwendigkeit halte, gerade weil ihr Nutzen sich nicht messen lässt. Eine Gesellschaft, die nur fördert, was sich rechnet, verarmt auf andere Weise. Ich danke Ihnen für Ihre Aufmerksamkeit und freue mich auf Ihre Fragen.',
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
          prompt: 'Diskutieren Sie mit Ihrer Partnerin: „Sollte Arbeitgebern verboten werden, Angestellte nach Feierabend zu kontaktieren?“',
          points: [
            'Vertreten Sie Ihren Standpunkt.',
            'Gehen Sie auf die Argumente der Partnerin ein.',
            'Suchen Sie nach einer Lösung, der beide zustimmen können.',
          ],
          phrases: [
            'Ich gebe zu bedenken, dass …',
            'Das ist ein berechtigter Einwand, gleichwohl …',
            'Ließe sich nicht ein Mittelweg finden?',
          ],
          model: [
            ListeningLine(
              'Ich halte ein solches Verbot für überfällig. Wer abends ständig mit einer Nachricht rechnen muss, erholt sich nicht, selbst wenn das Telefon stumm bleibt.',
            ),
            ListeningLine(
              'Das ist ein berechtigter Einwand, gleichwohl frage ich mich, wie das in der Praxis funktionieren soll. In internationalen Teams ist immer irgendwo Feierabend.',
              voice: 1,
            ),
            ListeningLine(
              'Niemand verlangt, dass alles stillsteht. Man könnte Nachrichten so einstellen, dass sie erst am nächsten Morgen zugestellt werden.',
            ),
            ListeningLine(
              'Ich gebe zu bedenken, dass viele Eltern die Freiheit schätzen, nachmittags bei den Kindern zu sein und abends weiterzuarbeiten. Ein starres Verbot nähme ihnen diese Möglichkeit.',
              voice: 1,
            ),
            ListeningLine(
              'Da haben Sie recht, daran hatte ich nicht gedacht. Mir geht es allerdings nicht um diejenigen, die freiwillig arbeiten, sondern um die Erwartung, dass alle antworten.',
            ),
            ListeningLine(
              'Ließe sich nicht ein Mittelweg finden? Man darf schreiben, aber niemand darf benachteiligt werden, wenn er erst am nächsten Tag reagiert.',
              voice: 1,
            ),
            ListeningLine(
              'Darauf könnten wir uns verständigen, sofern das schriftlich im Vertrag steht. Sonst bleibt es ein leeres Versprechen.',
            ),
            ListeningLine(
              'Einverstanden. Ein Recht auf Nichterreichbarkeit also statt eines Verbots.',
              voice: 1,
            ),
          ],
          checklist: [
            'قلتُ رأيي وبرّرتُه بحجّتين.',
            'رددتُ على حجّة مخالفة بلطف.',
            'استعملتُ عبارات النقاش، مثل [[Da bin ich anderer Meinung]].',
            'لخّصتُ النتيجة في النهاية.',
          ],
          answerTime: Duration(seconds: 240),
        ),
      ],
    ),
  ],
);
