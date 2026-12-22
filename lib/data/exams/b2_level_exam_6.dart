import '../../models/exam.dart';
import 'b2_lesson_ids.dart';

/// الامتحان الشامل 6 لمستوى B2. محتوى أصلي، والأسماء والأماكن خيالية.
const b2LevelExam6 = LevelExam(
  id: 'b2-level-exam-6',
  levelCode: 'B2',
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
              lessonId: B2Lesson.adversativeClauses,
              question:
                  'Im Gegensatz ___ ihrem Bruder ist sie sehr ordentlich.',
              options: ['von', 'zu', 'mit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B2Lesson.conditionalClauses,
              question: 'Wir gehen zu Fuß, es ___ denn, es regnet.',
              options: ['ist', 'wäre', 'sei'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B2Lesson.passiveAllTenses,
              question: 'Der Eingriff blieb ohne Nebenwirkung. Er ___ von zwei Ärzten durchgeführt.',
              options: ['war', 'hat', 'wurde'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B2Lesson.konjunktivOnePresent,
              question: 'Der Minister betonte, die Glaubwürdigkeit der Presse ___ wichtig.',
              options: ['sei', 'seien', 'sind'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B2Lesson.subjectiveSollenWollen,
              question: 'Mein Bruder ___ das nicht getan haben! Er würde nie Papiere fälschen, und jeder Betrug ist ihm fremd.',
              options: ['hat', 'ist', 'kann'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B2Lesson.asIf,
              question: 'Er begann zu nicken, ___ er alles verstanden hätte.',
              options: ['damit', 'als ob', 'obwohl'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B2Lesson.nominalTemporal,
              question: '___ dem Umzug wollte sie das Amt von ihrem Vorgänger übernehmen.',
              options: ['Nach', 'Nachdem', 'Bevor'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B2Lesson.genitivePrepositionsTwo,
              question: 'Der Dolmetscher war krank. ___ einer App konnten wir uns trotzdem verstehen.',
              options: ['Trotz', 'Mithilfe', 'Anstelle'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B2Lesson.extendedParticipleOne,
              question: 'Das von vielen ___ Bauvorhaben wird jetzt gestoppt.',
              options: ['kritisierende', 'kritisierte', 'kritisiert'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B2Lesson.generalizingRelative,
              question: '___ seine Fehler zugibt, ist einsichtig.',
              options: ['Wer', 'Wem', 'Wessen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B2Lesson.adjectivesCases,
              question: 'Das ist ___ peinlich! Wer so etwas sagt, sollte sich schämen.',
              options: ['mich', 'ich', 'mir'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B2Lesson.reflexiveDative,
              question: 'Man sollte sich vornehmen, was man auch schafft. Ich nehme ___ nur eine Sache vor.',
              options: ['mir', 'mich', 'meiner'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B2Lesson.functionsOfEs,
              question: '___ beginnt schon zu dämmern. Wir sollten das Licht anmachen.',
              options: ['Es', 'Er', 'Man'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B2Lesson.infinitivePerfectPassive,
              question: 'Er hat ein schlechtes Gewissen, weil er glaubt, sie verletzt zu ___.',
              options: ['haben', 'sein', 'werden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B2Lesson.modalClauses,
              question: '___ dass du dich beschwerst, solltest du helfen.',
              options: ['Indem', 'Anstatt', 'Ohne'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B2Lesson.concessiveConditional,
              question:
                  'Der Trainer möchte uns ermutigen, ___ wir oft verlieren.',
              options: ['damit', 'bevor', 'auch wenn'],
              answer: 2,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g17',
              lessonId: B2Lesson.temporalClauses,
              question: 'Die Straße ist nur zwei Tage gesperrt, also nur …',
              options: ['vorübergehend', 'dauerhaft', 'traditionell'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B2Lesson.reportedQuestions,
              question: 'Wer auch bei viel Stress gut arbeitet, ist …',
              options: ['verpönt', 'minderwertig', 'belastbar'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B2Lesson.nominalCausal,
              question:
                  'Firmen, Geld, Handel und Arbeit: Das alles gehört zur …',
              options: ['Hochsprache', 'Exmatrikulation', 'Wirtschaft'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B2Lesson.prefixesVerZerMiss,
              question: 'Eine Regel kennen und trotzdem nicht beachten: Das heißt, sie zu …',
              options: ['verkürzen', 'missachten', 'einprägen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B2Lesson.afterField,
              question: 'Sie will immer die Beste sein und trainiert hart. Sie hat großen …',
              options: ['Ehrgeiz', 'Anteil', 'Datenschutz'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B2Lesson.comparisons,
              question: 'Beide Produkte sind gleich gut. Sie sind …',
              options: ['aufwendig', 'gleichwertig', 'reiselustig'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B2Lesson.foreignSuffixes,
              question: 'Wer nur an sich selbst denkt, ist ein …',
              options: ['Optimist', 'Astronaut', 'Egoist'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B2Lesson.idioms,
              question: '„Er wird kalte Füße bekommen“ bedeutet: Er wird …',
              options: [
                'krank werden.',
                'im Schnee laufen.',
                'Angst bekommen.',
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
              heading: 'Nachts im Tal',
              body: 'Um drei Uhr nachts klopfte es an allen Türen. Der Bach war über das Ufer getreten, und man wollte das Dorf evakuieren. Die Bundeswehr kam mit großen Fahrzeugen und sollte die Leute anweisen, sofort einzusteigen, denn auf der Straße stand das Wasser schon einen Meter hoch. Die Vorhersage hatte nur von leichtem Regen gesprochen. „Meine Mutter ist 91 und wollte ihre Katze nicht zurücklassen“, erzählt der Bäcker. „Ein junger Soldat nahm die Katze unter die Jacke und meine Mutter auf den Arm.“ Verletzt wurde niemand. Die Auswirkung auf das Dorf war trotzdem groß: Die Hälfte der Häuser musste renoviert werden. Der Soldat kommt noch heute jedes Jahr zu Besuch. Die Katze erkennt ihn sofort.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B2Lesson.habenZuBrauchen,
              statement: 'Die Menschen mussten nachts ihre Häuser verlassen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B2Lesson.verbsPrepTwo,
              statement: 'Viele Häuser waren nach dem Wasser beschädigt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B2Lesson.causalClauses,
              statement: 'Die Mutter des Bäckers musste ohne ihre Katze gehen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B2Lesson.seinZu,
              statement: 'Der Soldat hat das Dorf nie wieder besucht.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Klettern statt Klagen',
              body: 'Mit neun fiel Alma Reuter von einem Baum, mit neunzehn stand sie auf einem Gipfel in 4000 Metern Höhe. „Mein Großvater war Bergsteiger. Er hat mir gezeigt, dass Hartnäckigkeit wichtiger ist als Kraft“, sagt die Preisträgerin des Alpenpreises. Der Preisträger des letzten Jahres war übrigens er. Heute bringt sie Kindern aus bildungsfernen Familien das Klettern bei. Bildungsfern, sagt sie, sei aber ein dummes Wort: „Diese Kinder können sich nach einem Tag jeden Griff an der Wand merken.“ Den Beruf zu wechseln, will sie nicht in Betracht ziehen. Ihr nächstes Ziel? „Ich will endlich mein Studium zu Ende bringen“, sagt sie, „das ist der schwerste Berg.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B2Lesson.apposition,
              question: 'Wer bekam den Preis im letzten Jahr?',
              options: ['ihr Großvater', 'Alma selbst', 'eines der Kinder'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B2Lesson.unrealConsequence,
              question: 'Was ist beim Klettern nach Meinung des Großvaters am wichtigsten?',
              options: [
                'dass man stark ist',
                'dass man nicht aufgibt',
                'dass man jung ist',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B2Lesson.nounVerbTwo,
              question: 'Was möchte Alma als Nächstes tun?',
              options: [
                'auf einen höheren Berg steigen',
                'ein Buch schreiben',
                'ihr Studium beenden',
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
              heading: 'Wie viel Fleisch muss sein?',
              body: 'Der Anteil der Menschen, die kein Fleisch essen, steigt. Viele nennen die Massentierhaltung als Grund. Andere wollen umweltbewusst leben. Für unsere Zeitung haben wir 1200 Leser gefragt. Die Auswertung zeigt: Vor allem Jüngere haben ihr Verhalten geändert. Daraus könnte man schlussfolgern, dass Fleisch bald verpönt sein wird. Doch so einfach ist es nicht. Fast alle Befragten sagen, dass sie an Festtagen gern einen Braten essen. Eine Angabe hat uns überrascht: Jeder Zehnte isst heimlich Wurst, obwohl er sich Vegetarier nennt. Traditionell ist wohl nicht nur das Essen, sondern auch die Ausrede.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B2Lesson.citingSources,
              statement: 'Die Zeitung hat 1200 Leute befragt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B2Lesson.describingGraphs,
              statement: 'Immer weniger Menschen verzichten auf Fleisch.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B2Lesson.opinionEssay,
              statement: 'An Festtagen will fast niemand Fleisch essen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B2Lesson.negation,
              statement: 'Manche Vegetarier essen heimlich Wurst.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Zimmer frei im Studentendorf',
              body: 'Wir vermieten ab Oktober 40 Zimmer für 290 Euro im Monat. Heizung und Internet sind dabei. Hinter dem Haus entsteht gerade ein Garten. Ihre Versicherung muss Schäden am Zimmer abdecken. Die Studiengebühr müssen Sie natürlich extra bezahlen. Es gilt die Mietpreisbremse: Mehr als hier steht, darf niemand verlangen. Bitte beachten Sie: Nach der Exmatrikulation dürfen Sie noch drei Monate bleiben. Wer Schäden meldet, bekommt schnell Hilfe. Ein Dienstleister aus der Nachbarschaft kommt meistens am selben Tag. Haustiere sind leider nicht erlaubt, auch keine kleinen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B2Lesson.nominalConditional,
              question: 'Wie lange darf man nach dem Studium bleiben?',
              options: ['gar nicht', 'drei Monate', 'ein ganzes Jahr'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B2Lesson.receivePassive,
              question: 'Was passiert, wenn etwas kaputt ist?',
              options: [
                'Der Mieter muss es selbst reparieren.',
                'Es wird schnell repariert.',
                'Man bekommt ein anderes Zimmer.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B2Lesson.prefixesBeEntEr,
              question: 'Was ist im Preis enthalten?',
              options: ['Heizung und Internet', 'das Studium', 'ein Parkplatz'],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Wenn der Bildschirm dunkel bleibt',
              body: 'Eine Woche ohne Handy: Das hat die Klasse 9b ausprobiert. Die Bildschirmzeit lag vorher bei fünf Stunden am Tag. Die Lehrerin sollte das Projekt am Ende kurz zusammenfassen, aber die Schüler wollten selbst erzählen. „Am ersten Tag wusste ich nicht, wohin mit meinen Händen“, sagt Emre. Im Bus begann er dann, mit einem alten Mann Schach zu spielen, auf Russisch und Türkisch. Mehrsprachigkeit hilft eben überall. Auch in der Kindererziehung könnte so eine Woche helfen, meint die Lehrerin: „Die Eltern wollten allerdings nicht mitmachen.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r15',
              lessonId: B2Lesson.registerSummary,
              question: 'Wer erzählte am Ende von dem Projekt?',
              options: ['die Schüler', 'die Eltern', 'der alte Mann'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r16',
              lessonId: B2Lesson.lassenSich,
              question: 'Was machte Emre im Bus?',
              options: [
                'Er spielte mit einem Mann.',
                'Er schlief.',
                'Er schrieb Nachrichten.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B2Lesson.middleField,
              question: 'Was sagt die Lehrerin über die Eltern?',
              options: [
                'Sie waren gegen das Projekt.',
                'Sie spielten gern Schach.',
                'Sie gaben ihr Handy nicht weg.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B2Lesson.prefixesVariable,
              question: 'In welcher Klasse war das Projekt?',
              options: ['in der fünften', 'in der ersten', 'in der neunten'],
              answer: 2,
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
                ListeningLine('Unsere neue Werbekampagne ist fertig.'),
                ListeningLine(
                  'Schön! Aber bei der Kaufentscheidung zählt für die Kunden nur der Preis.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B2Lesson.concessiveConnectors,
                question: 'Was ist den Kunden am wichtigsten?',
                options: [
                  'wer dafür wirbt',
                  'was etwas kostet',
                  'wie es aussieht',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Verhandlung beginnt um neun. Der Staatsanwalt ist schon da, aber der Angeklagte steht noch im Stau.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B2Lesson.konjunktivOnePast,
                question: 'Wer fehlt noch?',
                options: ['der Richter', 'der Angeklagte', 'der Staatsanwalt'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hör auf zu tratschen! Der Ruf unserer Nachbarin ist sowieso schon schlecht.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B2Lesson.reportedSubstitutes,
                question: 'Was soll die Person nicht mehr tun?',
                options: [
                  'über die Nachbarin reden',
                  'die Nachbarin besuchen',
                  'laut Musik hören',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach der Eroberung der Burg baute der neue Herr zuerst eine Küche. Hunger hatten nämlich alle.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B2Lesson.subjectivePast,
                question: 'Was wurde zuerst gebaut?',
                options: ['ein Turm', 'eine Küche', 'eine Mauer'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Der Kuchen sieht toll aus!'),
                ListeningLine(
                  'Er war auch sehr aufwendig. Ich stand vier Stunden in der Küche.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B2Lesson.futureTwo,
                question: 'Was erfährt man über den Kuchen?',
                options: [
                  'Er war sehr billig.',
                  'Er ist gekauft.',
                  'Er hat viel Arbeit gemacht.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Mann ist ein großer Kunstliebhaber. Er weint vor jedem Bild.',
                ),
                ListeningLine(
                  'Meiner auch, wenn er die Preise sieht.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B2Lesson.extendedParticipleTwo,
                question: 'Warum weint der zweite Mann?',
                options: [
                  'Die Bilder sind so schön.',
                  'Die Bilder sind so teuer.',
                  'Er ist krank.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Achtung, Autofahrer: Am Grenzübergang Mittental warten Sie zurzeit neunzig Minuten.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B2Lesson.shorteningCompounds,
                question: 'Was ist das Problem?',
                options: [
                  'Die Straße ist glatt.',
                  'Die Grenze ist geschlossen.',
                  'Man muss lange warten.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Tag, ich habe eine Beanstandung. Der Tisch wackelt immer noch.',
                ),
                ListeningLine(
                  'Das tut mir leid. Sie haben ein Recht auf Nachbesserung. Wir kommen morgen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B2Lesson.formalComplaintTwo,
                question: 'Was passiert morgen?',
                options: [
                  'Der Kunde bekommt sein Geld zurück.',
                  'Der Tisch wird repariert.',
                  'Der Kunde kauft einen neuen Tisch.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Rede über Innovation wird sich gliedern wie eine gute Mahlzeit: Vorspeise, Hauptspeise und etwas Süßes zum Schluss.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B2Lesson.presentations,
                question: 'Wie viele Teile hat die Rede?',
                options: ['zwei', 'vier', 'drei'],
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
                  'Oma spricht Dialekt, der Lehrer Hochsprache, das Amt Amtssprache. Und mein Sohn? Der versteht alle drei.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B2Lesson.modalParticles,
                statement: 'Der Sohn versteht nur Hochsprache.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Beim ersten Sprung vom Turm habe ich geschrien. Beim zweiten auch.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B2Lesson.nounsFromAdjectives,
                statement: 'Beim zweiten Mal war die Person ganz still.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Eltern sind sehr reiselustig. Sie waren dieses Jahr erst zweimal zu Hause.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B2Lesson.adjectiveSuffixesTwo,
                statement: 'Die Eltern sind oft unterwegs.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für die Aufführung sucht das Dorf noch zwei Könige und einen Esel. Der Esel muss nicht singen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B2Lesson.impersonalPassive,
                statement: 'Der Esel soll auch singen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bitte klingeln Sie zweimal. Der Hund bellt nur beim ersten Mal.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B2Lesson.receivePassive,
                statement: 'Beim ersten Klingeln bellt der Hund.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Viele Firmen wollen sich niederlassen, wo Fachkräfte wohnen, also meistens in einem Ballungsraum.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B2Lesson.causalClauses,
                statement: 'Viele Firmen gehen am liebsten aufs Land.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Plakat hat mir gefallen, aber ich weiß bis heute nicht, wofür es war.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B2Lesson.concessiveConnectors,
                statement: 'Die Person hat die Werbung nicht verstanden.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Kindern den Mund zu verbieten, ist nicht mehr zeitgemäß. Bei uns dürfen sie mitreden.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B2Lesson.adversativeClauses,
                statement:
                    'In dieser Familie dürfen Kinder ihre Meinung sagen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Neu im Studio ist heute Herr Lang, ein Quereinsteiger. Früher war er Pilot, jetzt liest er die Nachrichten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B2Lesson.konjunktivOnePresent,
                statement: 'Herr Lang war schon immer beim Radio.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
