import '../../models/exam.dart';
import 'b2_lesson_ids.dart';

/// الامتحان الشامل 8 لمستوى B2. محتوى أصلي، والأسماء والأماكن خيالية.
const b2LevelExam8 = LevelExam(
  id: 'b2-level-exam-8',
  levelCode: 'B2',
  number: 8,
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
              lessonId: B2Lesson.causalClauses,
              question: 'Die Lebensqualität ist hoch, ___ es viele Parks gibt.',
              options: ['damit', 'zumal', 'obwohl'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B2Lesson.adversativeClauses,
              question: 'Der Nachwuchs lernt schnell, ___ die Älteren mehr Zeit brauchen.',
              options: ['sondern', 'bevor', 'während'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B2Lesson.conditionalClauses,
              question: '___, du gewinnst im Lotto: Was machst du zuerst?',
              options: ['Es sei denn', 'Angenommen', 'Obwohl'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B2Lesson.seinZu,
              question: 'Auf dem Betriebsgelände ist immer Schutzkleidung ___.',
              options: ['getragen', 'tragen', 'zu tragen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B2Lesson.konjunktivOnePresent,
              question: 'Die Zeitung verkündet, der Minister ___ bald zurück.',
              options: ['trete', 'treten', 'getreten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B2Lesson.subjectiveSollenWollen,
              question: 'Er will niemanden betrügen und ist vertrauenswürdig. Er ___ das Geld nicht genommen haben.',
              options: ['kann', 'hat', 'ist'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B2Lesson.unrealConsequence,
              question: 'Der Verletzte lag zu tief, ___ dass man ihn sofort hätte bergen können.',
              options: ['so', 'ohne', 'als'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B2Lesson.nominalTemporal,
              question: '___ ihrer Amtszeit ließ sie drei Brücken bauen.',
              options: ['Als', 'Während', 'Nachdem'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B2Lesson.genitivePrepositionsTwo,
              question: '___ des Preises sind sich beide Seiten schon einig.',
              options: ['Mithilfe', 'Zwecks', 'Hinsichtlich'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B2Lesson.extendedParticipleTwo,
              question: 'Die frisch ___ Figuren darf man noch nicht berühren, sagt der Bildhauer.',
              options: ['gestrichenen', 'streichenden', 'gestrichen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B2Lesson.adjectivesCases,
              question: 'Ich bin es ___, früh aufzustehen.',
              options: ['gewohnt', 'gewöhnen', 'wohnen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B2Lesson.verbsPrepTwo,
              question: 'Aus Liebe zum Naturschutz fällt ihm der Verzicht ___ das Auto leicht.',
              options: ['über', 'für', 'auf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B2Lesson.middleField,
              question: 'Sie fährt ___ nach Köln.',
              options: [
                'mit dem Zug jeden Montag',
                'jeden Montag mit dem Zug',
                'nach jeden Montag',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B2Lesson.negation,
              question:
                  'Das ist ___ guter Tonfall. Etwas mehr Ruhe wäre angebracht!',
              options: ['nicht', 'kein', 'nichts'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B2Lesson.infinitivePerfectPassive,
              question: 'Er behauptet, von niemandem gesehen ___ zu sein.',
              options: ['geworden', 'werden', 'worden'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B2Lesson.comparisons,
              question:
                  'Das Hobby ist kostspielig. Die Geräte werden immer ___.',
              options: ['teurer', 'teuer', 'am teuersten'],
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
              lessonId: B2Lesson.passiveAllTenses,
              question:
                  'Der Arzt sagt, welche Krankheit man hat. Das ist die …',
              options: ['Empörung', 'Zielgruppe', 'Diagnose'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B2Lesson.reportedQuestions,
              question: 'Wie viel möchten Sie im Monat verdienen? Man fragt nach der …',
              options: [
                'Gehaltsvorstellung',
                'Prüfungsordnung',
                'Außenpolitik',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B2Lesson.prefixesBeEntEr,
              question: 'Einer Gefahr knapp davonkommen: Das heißt, ihr zu …',
              options: ['entkommen', 'entmutigen', 'begreifen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B2Lesson.prefixesVerZerMiss,
              question: 'Etwas wird leichter und klarer. Das ist eine …',
              options: ['Doppelbelastung', 'Vereinfachung', 'Sachbearbeitung'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B2Lesson.functionsOfEs,
              question:
                  'Es fallen kleine Eisstücke vom Himmel. Es beginnt zu …',
              options: ['musizieren', 'dolmetschen', 'hageln'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B2Lesson.nounsFromAdjectives,
              question: 'Er fliegt um die Erde und schickt Bilder vom Wetter. Es ist ein …',
              options: ['Schlachthof', 'Satellit', 'Griff'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B2Lesson.idioms,
              question:
                  '„Da muss man Schwein haben!“ bedeutet: Da braucht man …',
              options: ['Glück.', 'ein Tier.', 'viel Geld.'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B2Lesson.presentations,
              question: '„Eingehen auf“ eine Frage heißt: Man …',
              options: [
                'vergisst sie.',
                'stellt sie noch einmal.',
                'spricht genauer darüber.',
              ],
              answer: 2,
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
              heading: 'Der Mann, der Stühle rettet',
              body: 'In der Werkstatt von Leo Brandl hängen vierzig Stühle an der Decke. Ein Sammler ist er nicht, sagt er, sondern ein Arzt für Möbel. Eine Beschädigung sei fast immer vermeidbar, wenn man Holz richtig pflege. „Ein Stuhl ist eine Geduldsprobe. Wer nicht beharrlich ist, sollte lieber Suppe kochen.“ Anfangs wollten ihn viele entmutigen: Warum reparieren, wenn neue Stühle zwanzig Euro kosten? Doch es gab eine Marktlücke. Heute wartet man bei ihm sechs Monate. „Wohlstand heißt nicht, alles neu zu kaufen“, meint er. Einmal bekam er sogar Post aus einem Schloss. Seine eigene Küche hat übrigens nur einen Hocker, und der wackelt. „Beim Schuster“, zitiert er ein Sprichwort, „sind die Schuhe kaputt.“',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B2Lesson.concessiveConditional,
              statement: 'Brandl gab schnell auf, als andere ihn kritisierten.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B2Lesson.presentations,
              statement: 'Man muss lange auf einen reparierten Stuhl warten.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B2Lesson.generalizingRelative,
              statement: 'Zu Hause hat Brandl viele schöne Stühle.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B2Lesson.lassenSich,
              statement: 'Brandl meint, dass man Holz pflegen muss.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Allein mit drei',
              body: 'Seit dem Auszug ihres Mannes ist Rita alleinerziehend. Morgens Brote schmieren, dann ins Büro, abends Hausaufgaben: Diese Doppelbelastung kennen viele. In der Straße gibt es aber eine Lösung. Vier Familien haben sich zusammengetan wie eine Großfamilie. Die Zielsetzung: Niemand soll allein sein. Die Arbeitsteilung ist klar: Montags kocht Rita für alle, dienstags holt Nachbar Ali die Kinder ab. „Ich habe gelernt, um Hilfe zu bitten“, sagt sie, „das war am schwersten.“ Hinter der Idee steht eine Stiftung, die auch Spielzeug verleiht. Nur eines teilen die Familien nicht: das Rezept für Ritas Kartoffelsalat. Ihr Schweigen dazu ist legendär.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B2Lesson.middleField,
              question: 'Wer kocht am Montag?',
              options: ['Rita', 'Nachbar Ali', 'Ritas Mann'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B2Lesson.futureTwo,
              question: 'Wie helfen sich die Familien?',
              options: [
                'Sie bezahlen eine Köchin.',
                'Jeder übernimmt eine Aufgabe.',
                'Sie wohnen alle in einem Haus.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B2Lesson.apposition,
              question: 'Was bekommt man bei der Stiftung?',
              options: ['Rezepte', 'Spielzeug', 'Geld'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Streit um das Hallenbad',
              body: '„Unser Bad bleibt!“, steht auf einem Tuch am Rathaus. Die Stadt möchte das Hallenbad schließen, weil es zu teuer ist, es zu sanieren. Eine Bürgerinitiative sammelte in kurzer Zeit 6000 Unterschriften. Ihr Argument ist stichhaltig: Wo sollen die Kinder sonst schwimmen lernen? Mit viel Verhandlungsgeschick erreichte sie nun einen Kompromiss. Die neue Regel soll im Januar in Kraft treten: Das Bad öffnet an vier statt sieben Tagen, und Firmen aus der Stadt bezahlen das neue Dach. Kein Bürgermeister will sich gezwungen sehen, ein Bad zu schließen, auch dieser nicht: Bei der Feier schwamm er die erste Runde, im Anzug.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B2Lesson.extendedParticipleOne,
              statement: 'Die Bürger wollten das Bad behalten.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B2Lesson.nounVerbTwo,
              statement: 'Das Bad ist künftig jeden Tag offen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B2Lesson.opinionEssay,
              statement: 'Die Stadt bezahlt das Dach allein.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B2Lesson.formalComplaintTwo,
              statement: 'Der Bürgermeister trug beim Schwimmen einen Anzug.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Vorsicht, langer Vertrag!',
              body: 'Sie möchten ein Fitnessstudio beauftragen, Ihnen beim Abnehmen zu helfen? Achten Sie auf die Vertragslaufzeit! Der Zeitraum ist zu lang, wenn man nach zwei Monaten keine Lust mehr hat. Vergleichen Sie Preise: Durchschnittlich zahlt man 35 Euro im Monat. Fragen Sie nach einer Probewoche. Wer intelligent ist, liest den Vertrag zu Hause und nicht am Empfang. Und wenn man Sie drängt? Bleiben Sie ruhig und gehen Sie. Kein Angebot ist so gut, dass es morgen nicht mehr gilt.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B2Lesson.describingGraphs,
              question: 'Wie viel kostet ein Fitnessstudio meistens?',
              options: [
                'etwa 35 Euro im Monat',
                'etwa 200 Euro im Monat',
                '35 Euro für zwei Jahre',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B2Lesson.nominalCausal,
              question: 'Wo soll man den Vertrag lesen?',
              options: ['am Empfang', 'im Internet', 'zu Hause'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B2Lesson.temporalClauses,
              question: 'Welches Problem nennt der Text?',
              options: [
                'Es gibt zu wenige Studios.',
                'Die Geräte sind kaputt.',
                'Verträge dauern oft zu lange.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Wenn Kühe Musik hören',
              body: 'Kühe geben bei langsamer Musik mehr Milch. Das ist kein Witz, sondern ein Forschungsergebnis aus Leicester. Der Wissenschaftler spielte ihnen neun Wochen lang verschiedene Lieder vor. Auf schnelle Musik wollten die Tiere nicht reagieren. Ein Bauer aus Tirol hat das nachgemacht. Seine Kühe, sagt er, mögen am liebsten Walzer. Auf der Packung steht davon nichts. Das Lebensmittelgesetz verlangt es ja nicht.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r15',
              lessonId: B2Lesson.citingSources,
              question: 'Welche Musik hilft den Kühen?',
              options: ['ruhige Musik', 'laute Musik', 'schnelle Musik'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r16',
              lessonId: B2Lesson.foreignSuffixes,
              question: 'Was machten die Kühe bei schnellen Liedern?',
              options: [
                'Sie tanzten.',
                'nichts Besonderes',
                'Sie gaben mehr Milch.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B2Lesson.asIf,
              question: 'Was hat der Bauer in Tirol getan?',
              options: [
                'Er hat Kühe verkauft.',
                'Er hat es selbst ausprobiert.',
                'Er hat ein Lied geschrieben.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B2Lesson.modalClauses,
              question: 'Wie lange dauerte der Versuch?',
              options: ['neun Wochen', 'neun Tage', 'ein Jahr'],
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
                  'Das Urteil kommt am Freitag. Bis dahin sage ich kein Wort, auch nicht zu meiner Mutter.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B2Lesson.konjunktivOnePast,
                question: 'Was passiert am Freitag?',
                options: [
                  'Das Gericht entscheidet.',
                  'Die Mutter kommt zu Besuch.',
                  'Der Urlaub beginnt.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Kann ich dir etwas sagen, ohne dass du es weitererzählst?',
                ),
                ListeningLine(
                  'Mir schon. Aber hinter dir steht Tante Gerda.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B2Lesson.reportedSubstitutes,
                question: 'Was ist das Problem?',
                options: [
                  'Die Freundin hat keine Zeit.',
                  'Eine andere Person hört zu.',
                  'Tante Gerda ist krank.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Archäologin zeigte uns einen Kamm aus dem Altertum. Er sah aus wie meiner.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B2Lesson.subjectivePast,
                question: 'Was sah die Gruppe?',
                options: [
                  'einen neuen Kamm',
                  'einen sehr alten Kamm',
                  'ein altes Haus',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Unsere Zielgruppe sind Leute über siebzig.'),
                ListeningLine('Dann mach die Schrift größer!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B2Lesson.concessiveConnectors,
                question: 'Für wen ist das Produkt?',
                options: ['für Kinder', 'für Studenten', 'für ältere Menschen'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Sommer musizieren wir jeden Abend auf dem Balkon. Seitdem haben wir viele neue Freunde und zwei neue Feinde.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B2Lesson.impersonalPassive,
                question: 'Was macht die Person abends?',
                options: ['Sport', 'Ordnung', 'Musik'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Einsatz im Wald ist vorbei. Alle Feuerwehrleute sind gesund zurück.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B2Lesson.habenZuBrauchen,
                question: 'Was ist die gute Nachricht?',
                options: [
                  'Es hat geregnet.',
                  'Niemand wurde verletzt.',
                  'Der Wald ist größer geworden.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Die Burg soll sehenswert sein.'),
                ListeningLine(
                  'Ja, aber im August ist sie völlig überlaufen. Fahr im Oktober!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B2Lesson.adjectiveSuffixesTwo,
                question: 'Warum ist der Oktober besser?',
                options: [
                  'Es sind weniger Leute da.',
                  'Es ist wärmer.',
                  'Der Eintritt ist frei.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Mutter spricht nur Polnisch. Beim Arzt muss ich immer dolmetschen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B2Lesson.prefixesVariable,
                question: 'Was macht die Person beim Arzt?',
                options: [
                  'Sie übersetzt für ihre Mutter.',
                  'Sie holt Medikamente.',
                  'Sie lernt Polnisch.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Der Stil ist gut, aber wo ist das Fachwissen?'),
                ListeningLine(
                  'Fachwissen kann man sich aneignen, sagt mein Professor. Es kommt im zweiten Kapitel.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B2Lesson.registerSummary,
                question: 'Was fehlt am Anfang des Textes?',
                options: [
                  'schöne Sätze',
                  'ein Titel',
                  'genaue Informationen zum Fach',
                ],
                answer: 2,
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
                  'Unser Verein spielt nicht auf Spitzenniveau, aber den Preis für Fairness haben wir dreimal gewonnen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B2Lesson.afterField,
                statement: 'Der Verein ist für seine faire Spielweise bekannt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Die Fernbedienung ist weg!'),
                ListeningLine(
                  'Schau mal im Kühlschrank nach. Da war sie letztes Mal auch.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B2Lesson.receivePassive,
                statement: 'Die Fernbedienung lag schon einmal im Kühlschrank.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In der Schule habe ich Außenpolitik gewählt, weil der Lehrer so spannend erzählen konnte.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B2Lesson.shorteningCompounds,
                statement: 'Die Person mochte den Lehrer nicht.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Kannst du deinen Chef nachahmen?'),
                ListeningLine(
                  'Ja, aber nicht, wenn er hinter mir steht.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B2Lesson.modalParticles,
                statement: 'Die Person kann sprechen wie ihr Chef.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Man wollte ihn stationär aufnehmen. Aber stationär wollte er nicht bleiben, also ist er wieder zu Hause.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B2Lesson.passiveAllTenses,
                statement: 'Der Mann liegt im Krankenhaus.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In der neuen Prüfungsordnung steht, dass man die Prüfung dreimal wiederholen darf.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B2Lesson.nominalConditional,
                statement: 'Man hat nur einen Versuch.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mit einer Tasse Kaffee am Morgen will ich nicht reden, nur trinken.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B2Lesson.reflexiveDative,
                statement: 'Die Person ist am Morgen gern still.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Pack eine Jacke ein! Für heute Nachmittag ist ein Wetterumschwung angesagt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B2Lesson.functionsOfEs,
                statement: 'Das Wetter bleibt den ganzen Tag gleich.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für meinen Fehler möchte ich etwas wiedergutmachen. Darf ich euch zum Essen einladen?',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B2Lesson.reportedQuestions,
                statement: 'Die Person will einen Fehler gutmachen.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
