import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 6 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam6 = LevelExam(
  id: 'b1-level-exam-6',
  levelCode: 'B1',
  number: 6,
  sections: [
    GrammarSection(
      timeLimit: Duration(minutes: 16),
      parts: [
        QuestionPart(
          title: 'Teil 1 · Grammatik',
          instruction: 'اختر الكلمة المناسبة للفراغ.',
          questions: [
            ChoiceQuestion(
              id: 'g1',
              lessonId: B1Lesson.pastRegular,
              question: 'Auf dem alten Spielplatz ___ es eine Schaukel und zwei Bänke.',
              options: ['gibte', 'gegeben', 'gab'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.pastIrregular,
              question: 'Die gute Fee ___ dem Mädchen gegen den Drachen.',
              options: ['half', 'helfte', 'hilfte'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.pastMixed,
              question: 'Die Forscherin ___ das Labor um sechs Uhr und machte das Licht an.',
              options: ['betretete', 'betreten', 'betrat'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.genitive,
              question: 'Die Witwe ___ alten Besitzers wohnt noch im Haus.',
              options: ['des', 'dem', 'den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.nDeclension,
              question: 'Das Haus wurde von einem bekannten ___ geplant.',
              options: ['Architekt', 'Architekts', 'Architekten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.passivePresent,
              question: 'Beim Hersteller ___ das Holz zu Möbeln verarbeitet.',
              options: ['werden', 'wird', 'hat'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.twoPartConnectors,
              question:
                  'Das Museum zeigt ___ alte Gemälde als auch moderne Kunst.',
              options: ['weder', 'entweder', 'sowohl'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.daWoCompounds,
              question: '___ hast du für den Artikel recherchiert? – Über alte Berufe.',
              options: ['Wofür', 'Worüber', 'Darüber'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.nounVerb,
              question: 'Der Chef wollte auf die Entscheidung Einfluss ___.',
              options: ['machen', 'stehen', 'nehmen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.relativePrepositions,
              question: 'Das Programm, ___ das ich mich interessiere, kann man kostenlos installieren.',
              options: ['für', 'mit', 'an'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.relativeGenitive,
              question: 'Der Verlag suchte eine Leserin, ___ Hobby Reisen ist.',
              options: ['die', 'dessen', 'deren'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Wir wohnen dort, ___ die Stadt aufhört.',
              options: ['wo', 'wer', 'was'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.advice,
              question:
                  'Ich hätte einen Vorschlag: Wir ___ das Treffen verschieben.',
              options: ['konnten', 'gekonnt', 'könnten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.compounds,
              question: '___ Radfahren auf dem Gehweg ist nicht erlaubt.',
              options: ['Die', 'Das', 'Der'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.reportedSpeech,
              question:
                  '___ einer Umfrage ist die Mehrheit für den neuen Park.',
              options: ['Dass', 'Ob', 'Laut'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.sentenceStructure,
              question: 'In der Werkstatt fehlt seit Monaten ___.',
              options: ['eine Fachkraft', 'einen Fachkraft', 'einer Fachkraft'],
              answer: 0,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g17',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Jemanden sehr vermissen heißt auch: …',
              options: ['sich irren', 'sich dehnen', 'sich sehnen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.statePassive,
              question: 'Wo kauft man Farbe, Holz und Schrauben?',
              options: ['in der Apotheke', 'im Baumarkt', 'im Hörsaal'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.obwohl,
              question: 'Wer leitet ein Fußballspiel?',
              options: ['der Schiedsrichter', 'der Dozent', 'der Gegner'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.pastSubjunctive,
              question: 'Etwas vorher fühlen, ohne es genau zu wissen, heißt …',
              options: ['sortieren', 'ahnen', 'bereuen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.nounFormation,
              question: 'Eine feste Meinung über Menschen, die man gar nicht kennt, ist ein …',
              options: ['Kompromiss', 'Beweis', 'Vorurteil'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.adjectiveFormation,
              question:
                  'Die Firma kann diesen Mitarbeiter nicht entlassen. Er ist …',
              options: ['unkündbar', 'arbeitslos', 'erreichbar'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.unrealConditions,
              question: 'Eine sehr große Masse aus Eis in den Bergen ist ein …',
              options: ['Waldbrand', 'Brunnen', 'Gletscher'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.textConnectors,
              question: 'Das Formular liegt im selben Umschlag wie der Brief. Es ist …',
              options: ['beiliegend', 'erschöpft', 'abgelegen'],
              answer: 0,
            ),
          ],
        ),
      ],
    ),
    ReadingSection(
      timeLimit: Duration(minutes: 12),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Professor Amadis Roth: Ein Leben für Holz',
              body: 'Amadis Roth wollte schon als Kind Häuser bauen. Nach dem Bachelor in Physik wurde er Forscher und suchte nach einem Material, das so stark ist wie Beton, aber leichter. Auf einem Kongress lernte er die Architektin Lea Sommer kennen. Sie wurde seine Mentorin und zeigte ihm, was man mit Holz alles machen kann. 2015 bauten sie zusammen das erste Hochhaus aus Holz. Auf die vielen kritischen Kommentare antwortete Roth ruhig: „Holz brennt langsamer, als man denkt.“ Heute leitet er ein Institut. Sein größtes Problem ist der Fachkräftemangel: „Wir haben genug Holz, aber zu wenige Menschen, die damit bauen können.“',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.pastMixed,
              statement: 'Roth suchte ein leichteres Material als Beton.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.relativeDative,
              statement: 'Roth hat Lea Sommer viel beigebracht, sie war seine Schülerin.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.sentenceStructure,
              statement: 'Es gibt genug Leute, die mit Holz bauen können.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Eine Nacht im Zug',
              body: 'Reutlingen. Dreihundert Reisende mussten die Nacht auf Freitag in einem Zug verbringen. Starker Schneefall hatte die Strecke blockiert. Um ein Uhr kam es beinahe zu einem Zusammenstoß mit einem Baum, der auf den Gleisen lag. Der Lokführer bremste rechtzeitig. Niemand wurde verletzt. Erst im August hatte eine Hitzewelle dieselbe Strecke beschädigt. In der Nacht verschwand außerdem ein Koffer. Zunächst glaubte man an einen Diebstahl. Die Polizei wollte schon einen jungen Mann festnehmen, der sich verdächtig verhielt. Dann fand eine Schülerin den Koffer unter einem Sitz.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r4',
              lessonId: B1Lesson.genitivePrepositions,
              question: 'Warum stand der Zug in der Nacht?',
              options: [
                'Es war zu heiß.',
                'Es lag zu viel Schnee.',
                'Der Lokführer war krank.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r5',
              lessonId: B1Lesson.pastPerfect,
              question: 'Was machte der Lokführer?',
              options: [
                'Er fuhr gegen einen Baum.',
                'Er verließ den Zug.',
                'Er hielt früh genug an.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.passivePast,
              question: 'Was machte die Polizei mit dem jungen Mann?',
              options: [
                'Sie brachte ihn ins Gefängnis.',
                'Sie nahm ihn am Ende nicht fest.',
                'Sie gab ihm den Koffer.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.assumptions,
              question: 'Was war wirklich mit dem Koffer passiert?',
              options: [
                'Er war im falschen Zug.',
                'Jemand hatte ihn gestohlen.',
                'Er lag unter einem Sitz.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Zu verkaufen: Bauernhaus bei Lindau',
              body: 'Der Besitzer verkauft ein altes Bauernhaus, das zum Teil noch aus dem Mittelalter ist. Es liegt abgelegen zwischen Wald und Wiesen, der nächste Nachbar wohnt einen Kilometer entfernt. Wer das städtische Leben liebt, ist hier falsch. Wer aber Ruhe sucht, wird glücklich. Früher lebte hier eine Witwe mit zwölf Katzen. Das Wahrzeichen des Hofes ist ein kleiner Turm. Mit dem Auto braucht man nach Lindau zwanzig Minuten, im Berufsverkehr etwas länger. In den letzten Jahren war das Haus ein Heim für Geflüchtete. Es ist deshalb in gutem Zustand.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B1Lesson.relativeWoWas,
              statement: 'Das Haus liegt mitten in der Stadt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B1Lesson.genitiveOrVon,
              statement: 'Zum Hof gehört ein kleiner Turm.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B1Lesson.genitive,
              statement:
                  'Früher wohnte hier eine Frau, deren Mann gestorben war.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.adjectivalNouns,
              statement: 'In dem Haus haben Geflüchtete gewohnt.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Forum: Was esst ihr anders als früher?',
              body: 'Mira: Früher habe ich nie gefrühstückt. Nun koche ich morgens Haferbrei. Er muss zehn Minuten köcheln, das ist alles.\nGoran: Ich bin kritischer geworden. Ich lese vor jedem Kauf die Bewertungen. Leider sind viele falsch!\nNele: Meine Essgewohnheiten haben sich völlig verändert. Statt Fleisch esse ich Hülsenfrüchte, also Bohnen und Linsen. Die Zubereitung dauert länger, aber ich fühle mich besser. Mein Magen ist empfindlich.\nUwe: Bei uns gibt es jeden Tag Streit: Die Kinder wollen Nudeln, meine Frau Salat. Unser Kompromiss: Nudelsalat!',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B1Lesson.jeDesto,
              question: 'Was isst Nele oft?',
              options: ['Haferbrei', 'Bohnen und Linsen', 'Fleisch'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B1Lesson.ohneStatt,
              question: 'Was macht Goran, bevor er etwas kauft?',
              options: [
                'Er vergleicht Geschäfte.',
                'Er fragt seine Frau.',
                'Er liest Bewertungen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B1Lesson.arguments,
              question: 'Wie löst die Familie von Uwe ihr Problem?',
              options: [
                'Alle essen Nudelsalat.',
                'Es gibt nur noch Salat.',
                'Jeder kocht allein.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r15',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Was schreibt Nele über ihren Magen?',
              options: [
                'Er ist sehr stark.',
                'Er ist empfindlich.',
                'Er tut nie weh.',
              ],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Ihre Heizung',
              body: 'Sehr geehrter Herr Maurer,\nvielen Dank für Ihren Anruf. Wie besprochen, schicken wir Ihnen das beiliegende Angebot für eine Wärmepumpe. Sie arbeitet sehr effizient, auch im Winter. Sie sagten, dass Sie Heimwerker sind und vieles selbst machen möchten. Das Gerät dürfen aber nur unsere Techniker anschließen. Für den Service schließen wir einen Vertrag, der jedes Jahr kündbar ist. In den ersten drei Jahren können Sie unsere Hilfe kostenlos in Anspruch nehmen. An wen können Sie sich wenden? An mich persönlich!\nMit freundlichen Grüßen\nKatja Wolf',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.adjectiveFormation,
              question: 'Wie oft kann man den Vertrag kündigen?',
              options: ['einmal im Jahr', 'nie', 'jeden Monat'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.consequence,
              question: 'Was ist gut an der Wärmepumpe?',
              options: [
                'Sie kostet nichts.',
                'Sie braucht wenig Energie.',
                'Sie ist sehr klein.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.nounVerb,
              question: 'Was ist drei Jahre lang kostenlos?',
              options: ['der Service', 'das Gerät', 'der Strom'],
              answer: 0,
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة.',
          items: [
            ListeningItem(
              lines: [
                ListeningLine('Was hat dich als Kind geprägt?'),
                ListeningLine(
                  'Meine Großmutter. Sie konnte mich mit ihrer Ruhe wirklich prägen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastRegular,
                question: 'Wer war für die Person sehr wichtig?',
                options: ['die Schwester', 'die Großmutter', 'der Lehrer'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Am Anfang verstand ich im Büro kein Wort, aber allmählich wird es besser.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.timeClauses,
                question: 'Wie geht es der Person jetzt?',
                options: [
                  'Sie versteht langsam mehr.',
                  'Sie versteht nichts.',
                  'Sie sucht eine neue Arbeit.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('In diesem Betrieb ist ein Helm vorgeschrieben.'),
                ListeningLine('Oh, ich hole meinen aus dem Auto.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.passiveModal,
                question: 'Was fehlt der Person?',
                options: ['die Brille', 'der Schlüssel', 'der Helm'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wer bezahlt die Entsorgung der alten Waschmaschine?',
                ),
                ListeningLine('Wir nehmen sie kostenlos mit.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.passiveProcesses,
                question: 'Was kostet es, wenn die Maschine abgeholt wird?',
                options: ['zwanzig Euro', 'nichts', 'fünfzig Euro'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir wollten nach dem Gewitter noch einmal antreten, aber der Schiedsrichter hat Nein gesagt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.obwohl,
                question: 'Was passierte nach dem Gewitter?',
                options: [
                  'Der Schiedsrichter wurde gewechselt.',
                  'Das Spiel begann.',
                  'Das Spiel ging nicht weiter.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du den Bachelor schon?'),
                ListeningLine(
                  'Nein, mir fehlt noch eine Prüfung im Herbst.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.purpose,
                question: 'Was muss die Person noch machen?',
                options: ['eine Prüfung', 'ein Praktikum', 'eine Reise'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ohne Zweifel ist Nina die beste Spielerin im Team.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.verbsPrepDat,
                question: 'Was sagt die Person über Nina?',
                options: [
                  'Sie spielt noch nicht lange.',
                  'Niemand spielt besser als sie.',
                  'Sie spielt schlecht.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Warum ist der Computer so langsam?'),
                ListeningLine(
                  'Er macht gerade ein Update. Das dauert zehn Minuten.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.relativePrepositions,
                question: 'Was soll man tun?',
                options: [
                  'zehn Minuten warten',
                  'den Computer ausschalten',
                  'einen neuen Computer kaufen',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was machen wir am Sonntag?'),
                ListeningLine(
                  'Ich würde vorschlagen, wir gehen ins Schwimmbad.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.advice,
                question: 'Was möchte die Person am Sonntag machen?',
                options: ['wandern', 'schwimmen', 'schlafen'],
                answer: 1,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'استمع، ثم اختر: هل الجملة صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Eine Suppe aus Hülsenfrüchten macht lange satt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B1Lesson.jeDesto,
                statement: 'Nach dieser Suppe hat man schnell wieder Hunger.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unser Verein ist gemeinnützig. Wir verdienen kein Geld damit.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B1Lesson.adjectivesPrep,
                statement: 'Der Verein will viel Geld verdienen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für sein Engagement im Krankenhaus bekam mein Onkel einen Preis.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B1Lesson.adjectivesPrep,
                statement: 'Der Onkel hat im Krankenhaus geholfen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Zubereitung ist ganz leicht, das schaffst du in zwanzig Minuten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B1Lesson.participles,
                statement: 'Das Essen ist schnell fertig.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Kinder brauchen nicht viel Spielzeug. Ein Karton und ein bisschen Fantasie reichen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.wishes,
                statement:
                    'Nach Meinung der Person brauchen Kinder viel Spielzeug.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er hat die Arbeit einfach nicht gemacht. Jetzt muss er mit den Konsequenzen leben.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.pastSubjunctive,
                statement: 'Er hat seine Arbeit pünktlich gemacht.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Das Kindergeld kommt immer am Ende des Monats.'),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.infinitive,
                statement: 'Man bekommt das Geld am Monatsanfang.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Kurs über Menschenrechte hat mir die Augen geöffnet. Ich wusste vorher sehr wenig.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.nounFormation,
                statement: 'Die Person hat im Kurs viel gelernt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Opposition ist gegen das neue Gesetz und will nicht darüber abstimmen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.reportedSpeech,
                statement: 'Der Opposition gefällt das Gesetz.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
