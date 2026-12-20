import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 7 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam7 = LevelExam(
  id: 'b1-level-exam-7',
  levelCode: 'B1',
  number: 7,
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
              lessonId: B1Lesson.pastIrregular,
              question: 'Nach dem Fluch der Hexe ___ der Prinz ein Frosch.',
              options: ['geworden', 'werdete', 'wurde'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.timeClauses,
              question: '___ der Einreise muss man den Pass zeigen.',
              options: ['Bei', 'Nachdem', 'Bevor'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.passiveModal,
              question: 'Das Bußgeld muss bis Montag ___ werden.',
              options: ['bezahlen', 'zu bezahlen', 'bezahlt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.obwohl,
              question: '___ sie Schmerzen hatte, lief sie eine neue Bestzeit.',
              options: ['Trotzdem', 'Obwohl', 'Damit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.consequence,
              question: 'Man kann etwas für den Klimaschutz tun, ___ man weniger fliegt.',
              options: ['sodass', 'damit', 'indem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Er ist seiner Frau seit vierzig Jahren treu und denkt jeden Tag ___ sie.',
              options: ['für', 'an', 'auf'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.daWoCompounds,
              question:
                  'Das war eine Falschmeldung. Ich habe leider ___ geglaubt.',
              options: ['daran', 'darauf', 'woran'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.nounVerb,
              question: 'Der Verein hat einen Beschluss ___.',
              options: ['gestanden', 'gefasst', 'gespielt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.relativePrepositions,
              question: 'Das ist der Benutzername, ___ dem ich mich anmelde.',
              options: ['in', 'an', 'mit'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.wishes,
              question: 'Ich wünschte, mein Traumhaus ___ nicht so teuer.',
              options: ['hätte', 'wäre', 'ist'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.unrealConditions,
              question:
                  'Ohne die Feuerwehr ___ die Folgen viel schlimmer gewesen.',
              options: ['würden', 'hätten', 'wären'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.pastSubjunctive,
              question:
                  'Im Nachhinein ist klar: Wir ___ besser zu Hause geblieben.',
              options: ['wären', 'würden', 'hätten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.advice,
              question:
                  'An deiner ___ würde ich die Alternativen in Ruhe abwägen.',
              options: ['Platz', 'Ort', 'Stelle'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.assumptions,
              question:
                  'Der Fingerabdruck beweist es: Er ___ hier gewesen sein.',
              options: ['darf', 'muss', 'kann nicht'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.infinitive,
              question: 'Es macht den Kindern Spaß, mit dem Hund ___.',
              options: ['zu kuscheln', 'gekuschelt', 'kuscheln'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Frag den ___ am Schalter, der hilft dir weiter!',
              options: ['Beamte', 'Beamten', 'Beamter'],
              answer: 1,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g17',
              lessonId: B1Lesson.pastRegular,
              question: 'Er war früher mein Kollege. Ein anderes Wort für „früher“ ist hier: …',
              options: ['ehemalig', 'geheim', 'täglich'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.pastPerfect,
              question: 'Das Auto fährt nicht mehr. Man muss es …',
              options: ['verschütten', 'abschleppen', 'tapezieren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.pastMixed,
              question:
                  'Etwas finden, was vorher noch niemand kannte, heißt: es …',
              options: ['bewerten', 'verstecken', 'entdecken'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.genitivePrepositions,
              question: 'Worauf rutschen Autos im Winter leicht?',
              options: ['auf Sand', 'auf Glatteis', 'auf Gras'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.jeDesto,
              question: 'Essen mit allem, was der Körper braucht, ist …',
              options: ['abgelegen', 'launisch', 'ausgewogen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.participles,
              question: 'Ein Essen kochen und fertig machen heißt: es …',
              options: ['zubereiten', 'reklamieren', 'abgießen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.compounds,
              question:
                  'Ich suche noch eine ___ nach Kiel. Wer fährt am Freitag?',
              options: ['Ladestation', 'Mitfahrgelegenheit', 'Fahrbahn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.nounFormation,
              question: 'Nach der Flut war die ___ im Dorf groß, alle halfen einander.',
              options: ['Solidarität', 'Einsamkeit', 'Minderheit'],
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
              heading: 'Das Geheimnis im Klavier',
              body: 'Elsa Behn, 81, erzählt: „Mein Großvater war Komponist, aber er war nie berühmt. Mit meiner Großmutter verband ihn eine große Zuneigung. Im Krieg war er Soldat und schrieb ihr jede Woche einen Brief. Als er Witwer wurde, sprach er kaum noch von ihr. Nach seinem Tod bekam ich sein Klavier. Letztes Jahr wurde es repariert, und da machte der Techniker eine Entdeckung: Im Klavier lagen achtzig Briefe und ein Lied für meine Großmutter! Ein kleiner Verlag hat daraus ein Buch gemacht. Das Kapitel über den Krieg ist traurig, aber das Lied am Ende macht glücklich.“',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.genitive,
              statement: 'Elsa und der Komponist sind verwandt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.nDeclension,
              statement: 'Im Krieg arbeitete der Großvater als Arzt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.relativeGenitive,
              statement: 'Aus den Briefen wurde ein Buch.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Altes Kraftwerk, neue Ideen',
              body: 'Das Kraftwerk von Lohburg wird nicht zerstört. Das sagte Bürgermeisterin und Architektin Anke Thiel gestern, nachdem der Bürgermeister aus dem Nachbarort das Gegenteil behauptet hatte. Die Kohle war lange die wichtigste Energiequelle im ganzen Bundesland. Als das Werk 2019 schloss, war das für viele Familien eine Katastrophe. Die Einwohnerzahl sank in drei Jahren von 12.000 auf 9.000. Nun sollen in dem Gebäude Werkstätten für Künstler entstehen. Ein Nachbar wollte das verhindern und ging vor Gericht, aber er verlor. Im Mai beginnen die Arbeiten.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r4',
              lessonId: B1Lesson.reportedSpeech,
              question: 'Was sagte Anke Thiel?',
              options: [
                'Das Kraftwerk wird zerstört.',
                'Das Kraftwerk bleibt stehen.',
                'Das Kraftwerk öffnet wieder.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r5',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Wie viele Menschen leben jetzt ungefähr in Lohburg?',
              options: ['3.000', '12.000', '9.000'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.passivePast,
              question: 'Was passierte vor Gericht?',
              options: [
                'Die Stadt verlor.',
                'Der Nachbar hatte keinen Erfolg.',
                'Die Künstler mussten zahlen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.consequence,
              question: 'Was wurde in Lohburg früher gemacht?',
              options: ['Papier', 'Möbel aus Holz', 'Strom aus Kohle'],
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
              heading: 'Mitteilung an alle Mitarbeiter',
              body: 'Liebe Kolleginnen und Kollegen,\nam 1. September ziehen wir um. Unser neues Büro liegt im Vorort Weidenau. Viele haben gefragt, wie man dorthin kommt. Es gibt einen neuen Fahrradweg direkt am Fluss. Die S-Bahn fährt alle zehn Minuten. Ab August muss unsere neue Lieferadresse auf allen Bestellungen stehen! Letzten Monat gab es leider einen teuren Fehlkauf: hundert falsche Stühle. Fragen Sie bitte immer zuerst die Chefin. Wer nicht mit umziehen möchte, spricht bitte mit dem Betriebsrat. Die Kündigungsfrist beträgt drei Monate. Bitte bestätigen Sie, dass Sie diese Mitteilung gelesen haben.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B1Lesson.textConnectors,
              statement: 'Die Mitarbeiter sollen zeigen, dass sie die Mitteilung gelesen haben.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B1Lesson.adjectiveFormation,
              statement: 'Wer nicht umziehen will, muss sofort gehen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B1Lesson.relativeWoWas,
              statement: 'Das neue Büro liegt im Zentrum.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.ohneStatt,
              statement: 'Die Firma hat falsche Stühle gekauft.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Drei Schulen, drei Länder',
              body: 'Sami, 17, hat schon drei Schulsysteme kennengelernt. In seinem Herkunftsland trug er eine Schuluniform. „Das fand ich gut, denn niemand sah, wer reich war“, sagt er. In England musste er jede Woche eine Hausarbeit schreiben. Seit zwei Jahren lebt er in Dresden. Die Anpassung fiel ihm nicht schwer, weil ihm seine Klasse geholfen hat. „Die Lehrer hier mögen Ehrlichkeit: Wenn man etwas nicht versteht, darf man es sagen.“ Sami möchte nach dem Abitur Informatik studieren und danach noch einen Master machen. Nur das frühe Aufstehen findet er schrecklich.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B1Lesson.arguments,
              question: 'Warum war die Schuluniform für Sami gut?',
              options: [
                'Man sah nicht, wer Geld hatte.',
                'Sie war schön warm.',
                'Sie war sehr billig.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B1Lesson.purpose,
              question: 'Was musste Sami in England oft machen?',
              options: ['Sport treiben', 'Uniformen nähen', 'Texte schreiben'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B1Lesson.nounFormation,
              question: 'Was mögen die Lehrer in Dresden?',
              options: [
                'wenn man ehrlich ist',
                'wenn man reich ist',
                'wenn man still ist',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Laufen für den Spielplatz',
              body: 'Vor einem Jahr brannte unser Spielplatz ab. Der Verein „Kinderhand“ wollte sofort eine Sitzung einberufen. Dort entstand die Idee für unsere Spendenaktion: einen Lauf durch die ganze Stadt. Für jeden Kilometer bezahlen Spender zwei Euro. Besonders beeindruckt hat uns Frau Adam, 78. Sie hat Probleme mit dem Herzen und hatte vor dem Start ein bisschen Panik. Trotzdem konnte sie fünf Kilometer bewältigen! „Die Begegnung mit den Kindern war prägend für mich“, sagte sie danach. Zwei junge Leute, die im letzten Jahr ihre Ausbildung als Tischler beendet haben, bauen den neuen Spielplatz kostenlos. Wir danken allen für ihre Unterstützung.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r15',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Woher kommt das Geld für den Spielplatz?',
              options: ['von der Stadt', 'von den Eltern', 'von Spendern'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Wie fühlte sich Frau Adam vor dem Lauf?',
              options: [
                'Sie hatte Angst.',
                'Sie war wütend.',
                'Sie war gelangweilt.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.relativeDative,
              question: 'Was war für Frau Adam wichtig?',
              options: [
                'der Preis',
                'die schnelle Zeit',
                'das Treffen mit den Kindern',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Wer baut den neuen Spielplatz?',
              options: ['zwei Tischler', 'Frau Adam', 'die Kinder'],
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
                ListeningLine(
                  'Auf dem Klassentreffen habe ich einen ehemaligen Spielkameraden getroffen. Ich habe ihn kaum erkannt!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastRegular,
                question: 'Wen hat die Person getroffen?',
                options: [
                  'den Chef',
                  'einen Freund aus der Kindheit',
                  'einen Lehrer',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie geht das Märchen weiter?'),
                ListeningLine(
                  'Ein Kuss muss sein, dann kann der Frosch sich verwandeln.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.pastIrregular,
                question: 'Was braucht der Frosch?',
                options: ['einen Kuss', 'ein Schloss', 'Wasser'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei dem Sturz von der Leiter hat er sich den Arm gebrochen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.pastPerfect,
                question: 'Was ist passiert?',
                options: [
                  'Er hat sich geschnitten.',
                  'Ein Auto hat ihn verletzt.',
                  'Er ist von der Leiter gefallen.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wegen einer Signalstörung hält dieser Zug heute nicht in Neustadt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.genitivePrepositions,
                question: 'Was sagt die Ansage?',
                options: [
                  'Der Zug hält nicht in Neustadt.',
                  'Der Zug fällt aus.',
                  'Der Zug fährt nur bis Neustadt.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie lange arbeiten Sie schon am Fließband?'),
                ListeningLine(
                  'Zwölf Jahre, erst in der Nacht, jetzt am Tag.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.passivePresent,
                question: 'Wann arbeitet die Person jetzt?',
                options: ['gar nicht mehr', 'in der Nacht', 'am Tag'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Werfen Sie die Tüte nicht weg, man kann sie wiederverwenden!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.passiveProcesses,
                question: 'Was soll man mit der Tüte machen?',
                options: [
                  'noch einmal benutzen',
                  'in den Müll werfen',
                  'verbrennen',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei der Meisterschaft im Juni war sie Dritte, letzte Woche in Rom Erste.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.obwohl,
                question: 'Wo hat sie gewonnen?',
                options: ['bei der Meisterschaft', 'nirgends', 'in Rom'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Künstlerin selbst ist heute Abend hier und zeigt Ihnen ihre Bilder.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.twoPartConnectors,
                question: 'Wer zeigt die Bilder?',
                options: ['der Direktor', 'die Künstlerin', 'niemand'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Aus welcher Quelle kommt die Nachricht?'),
                ListeningLine('Aus einer Zeitung in Zürich.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.daWoCompounds,
                question: 'Woher kommt die Nachricht?',
                options: [
                  'aus einer Zeitung',
                  'aus dem Radio',
                  'von einem Freund',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wie hoch ist die Ausbildungsvergütung bei euch?',
                ),
                ListeningLine('Im ersten Jahr neunhundert Euro.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: B1Lesson.sentenceStructure,
                question: 'Wie viel bekommt man im ersten Jahr?',
                options: ['90 Euro', '900 Euro', '1.900 Euro'],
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
                  'Ihr wichtigster Wesenszug ist die Geduld. Deshalb ist sie so eine gute Lehrerin.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B1Lesson.adjectiveEndings,
                statement: 'Die Frau ist geduldig.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Produktion wurde im Mai gestoppt, weil Teile fehlten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B1Lesson.passivePresent,
                statement: 'Im Mai wurde mehr produziert als sonst.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Regal ist schnell montiert, aber für die Fliesen brauche ich Hilfe.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B1Lesson.statePassive,
                statement: 'Für das Regal braucht die Person Hilfe.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Diese Teller sind aus Blättern gemacht und voll abbaubar.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.passiveProcesses,
                statement: 'Die Teller sind aus Plastik.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie hat den Master gemacht, um bessere Chancen zu haben.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.purpose,
                statement: 'Sie wollte mit dem Master ihre Chancen verbessern.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich kann keine Fotos mehr machen, der Speicher ist voll.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.relativePrepositions,
                statement: 'Auf dem Handy ist noch viel Platz.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das ist keine leichte Entscheidung. Du solltest die Vorteile und Nachteile abwägen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.advice,
                statement: 'Die Person soll gut nachdenken.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich kann nicht beweisen, dass er mein Rad genommen hat, aber ich bin mir fast sicher.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.assumptions,
                statement: 'Die Person hat einen Beweis.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
