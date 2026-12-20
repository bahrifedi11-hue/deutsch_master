import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 5 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam5 = LevelExam(
  id: 'b1-level-exam-5',
  levelCode: 'B1',
  number: 5,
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
              question: 'Der Riese ___ so laut, dass alle Zwerge aufwachten.',
              options: ['gerufen', 'rufte', 'rief'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.genitive,
              question: 'Im Testament ___ Tante stand eine Überraschung.',
              options: ['meinem', 'meiner', 'meine'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.nDeclension,
              question:
                  'Er hat lange mit einem ___ über seine Probleme gesprochen.',
              options: ['Psychologes', 'Psychologe', 'Psychologen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.statePassive,
              question:
                  'Das Holz ist schon ___, du brauchst die Säge nicht mehr.',
              options: ['sägen', 'gesägt', 'sägte'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.ohneStatt,
              question: 'Er unterschrieb den Kaufvertrag, ___ ihn zu lesen.',
              options: ['ohne', 'damit', 'obwohl'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Weder die Schauspielerin ___ das Publikum merkte den Fehler.',
              options: ['oder', 'und', 'noch'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.jeDesto,
              question:
                  '___ später ich esse, desto größer wird mein Heißhunger.',
              options: ['Wie', 'Je', 'Desto'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.daWoCompounds,
              question: 'Ich habe einen Beitrag gepostet, aber niemand hat ___ geantwortet.',
              options: ['darauf', 'davon', 'worauf'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.nounVerb,
              question: 'Für das Kindergeld müssen Sie einen Antrag ___.',
              options: ['machen lassen', 'nehmen', 'stellen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.unrealConditions,
              question: 'Wenn das Eis nicht ___ würde, würde der Meeresspiegel nicht steigen.',
              options: ['schmelzen', 'schmilzt', 'geschmolzen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.pastSubjunctive,
              question: 'Ich mache mir Vorwürfe. Ich ___ früher kommen sollen.',
              options: ['wäre', 'hätte', 'würde'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.advice,
              question: 'Ihr ___ zu einer Beratungsstelle gehen, dort hilft man euch.',
              options: ['könntet', 'konntet', 'könnten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.infinitive,
              question: 'Der Vater lässt das Baby das Fläschchen allein ___.',
              options: ['gehalten', 'zu halten', 'halten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.adjectiveFormation,
              question:
                  'Sein Zeitvertrag wurde nicht verlängert. Jetzt ist er ___.',
              options: ['unarbeit', 'arbeitslos', 'arbeitsbar'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.reportedSpeech,
              question:
                  'Die Bürgerin wollte wissen, ___ die Abstimmung geheim ist.',
              options: ['dass', 'was', 'ob'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Da er qualifiziert ist, ___ er schnell eine Stelle.',
              options: ['er fand', 'fand', 'gefunden'],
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
              lessonId: B1Lesson.pastPerfect,
              question: 'Wenn niemand bremst, werden die zwei Autos …',
              options: ['schmelzen', 'verschütten', 'zusammenstoßen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.genitivePrepositions,
              question: 'Sturm, Blitz und sehr starker Regen: Das ist ein …',
              options: ['Unwetter', 'Gletscher', 'Zufall'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.consequence,
              question: 'Energie aus Sonne und Wind ist …',
              options: ['mangelhaft', 'verdächtig', 'erneuerbar'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Manchmal hat man in einer Ehe Angst, dass der Partner jemand anderen liebt. Das ist …',
              options: ['Eifersucht', 'Treue', 'Zuneigung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.relativeDative,
              question: 'Meine Nachbarin hat mir sehr geholfen. Ich bin ihr …',
              options: ['böse', 'nachtragend', 'dankbar'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.nounFormation,
              question: 'Andere Menschen und ihre Meinung achten heißt: sie …',
              options: ['bedrohen', 'respektieren', 'widerlegen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.textConnectors,
              question: '„Bitte antworten Sie umgehend!“ bedeutet:',
              options: [
                'Antworten Sie nächsten Monat!',
                'Sie müssen nicht antworten.',
                'Antworten Sie sofort!',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.arguments,
              question: 'Er hat gezeigt, dass die Behauptung falsch ist. Er hat sie …',
              options: ['widerlegt', 'bestätigt', 'befürwortet'],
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
              heading: 'Streiche im Dorf',
              body: 'Als Kinder waren mein Bruder und ich nicht immer brav. Unsere Streiche waren im ganzen Dorf bekannt. Einmal nahmen wir heimlich die Schuhe unseres Opas und stellten sie auf das Dach. Opa suchte eine Stunde. Er war aber ein humorvoller Mann und lachte am Ende selbst. Ein anderes Mal malten wir dem Nachbarn ein Gesicht auf das Garagentor. Das war nicht so lustig, denn er stellte uns zur Rede, und wir mussten alles putzen. Heute lebe ich in der Stadt. Das Leben dort war am Anfang ungewohnt, weil mich niemand kannte. An die Freiheit meiner Kindheit denke ich gern zurück. Wir waren sorgenfrei.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.pastRegular,
              statement:
                  'Die Kinder stellten die Schuhe des Opas auf das Dach.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.adjectiveEndings,
              statement: 'Der Opa war danach lange böse.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.timeClauses,
              statement:
                  'Das Leben in der Stadt war am Anfang neu für die Person.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B1Lesson.wishes,
              statement: 'Die Person denkt nicht gern an die Kindheit.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Stadtrundgang durch Altfurt',
              body: 'Entdecken Sie das historische Altfurt zu Fuß! Unser Stadtrundgang beginnt jeden Samstag um 10 Uhr am Brunnen vor dem Rathaus. Sie sehen das alte Gefängnis und hören, wie 1890 zwei Einbrecher auf der Flucht im Schnee Spuren hinterließen. Auch das Handwerk hat hier eine lange Geschichte: In der Schmiede darf man selbst mit Zange und Hammer arbeiten. Wegen einer Verpflichtung unserer Führerin fällt der Rundgang am 12. Mai aus. Bitte kommen Sie mit einem öffentlichen Verkehrsmittel, denn Parkplätze gibt es kaum. Einheimische und Obdachlose zahlen nichts.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Wo beginnt der Rundgang?',
              options: ['am Bahnhof', 'am Brunnen', 'am Gefängnis'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.passiveModal,
              question: 'Was ist am 12. Mai?',
              options: [
                'Es gibt keinen Rundgang.',
                'Der Rundgang beginnt später.',
                'Der Eintritt ist frei.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.compounds,
              question: 'Warum soll man nicht mit dem Auto kommen?',
              options: [
                'Das Parken ist sehr teuer.',
                'Es gibt wenige Parkplätze.',
                'Die Straße ist gesperrt.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Wer muss für den Rundgang nichts bezahlen?',
              options: [
                'nur Kinder',
                'alle Touristen',
                'Leute, die im Ort wohnen',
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
              heading: 'Vätermonate',
              body: 'Ich heiße Timo, bin 33 und habe gerade ein Jahr Elternzeit genommen. In meiner Firma war das neu. Ein Kollege warf mir vor, dass nun alle mehr arbeiten müssen. Natürlich gab es Mehrarbeit. Aber mein Chef zeigte Respekt für meine Entscheidung. Zu Hause war der Druck am Anfang groß: kochen, waschen, trösten, und das mit wenig Schlaf. Nach drei Monaten lief es besser. Heute empfinde ich nur Dankbarkeit für diese Zeit. Meine Tochter und ich sind ein Team. Und der Kollege? Er nimmt ab Mai selbst Elternzeit!',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B1Lesson.infinitive,
              statement: 'Timo blieb ein Jahr zu Hause.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B1Lesson.nounFormation,
              statement: 'Der Chef von Timo fand die Entscheidung schlecht.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.advice,
              statement:
                  'Die ersten Monate zu Hause waren für Timo anstrengend.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: B1Lesson.relativeDative,
              statement: 'Timo ist froh über die Zeit mit seiner Tochter.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Preis für jungen Film',
              body: 'Die Regisseurin Hanna Korte hat für ihren ersten Film eine Auszeichnung bekommen. Die Handlung ist einfach: Eine Psychologin findet heraus, dass ihr Mann krank vor Eifersucht ist. Er liest ihre Nachrichten und folgt ihr sogar in den Hörsaal, in dem sie unterrichtet. Je mehr sie ihn beruhigen will, desto schlimmer wird es. Das Publikum war nach der Vorstellung erst ganz still, dann klatschte es zehn Minuten. Korte selbst will zu der Kritik an ihrem dunklen Ende nicht Stellung nehmen. „Jeder soll selbst nachdenken“, sagt sie. Ihr nächster Film wird ein Kinderfilm über einen veganen Löwen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r13',
              lessonId: B1Lesson.pastMixed,
              question: 'Was hat Hanna Korte bekommen?',
              options: ['eine Auszeichnung', 'eine neue Wohnung', 'eine Rolle'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Wie reagierte das Publikum am Ende?',
              options: [
                'Es lachte laut.',
                'Es ging schnell nach Hause.',
                'Es klatschte lange.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r15',
              lessonId: B1Lesson.relativeGenitive,
              question: 'Wovon handelt der nächste Film?',
              options: [
                'von einem Mann',
                'von einem Löwen',
                'von einer Lehrerin',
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
              heading: 'Diskussion: Müssen Pakete sein?',
              body: 'Auf unserer Seite ging es letzte Woche um Pakete. Viele Läden liefern versandkostenfrei, und der Umstieg auf das Einkaufen im Internet fällt leicht. Aber woher kommt die Ware? Oft ist es Massenproduktion, und die Verpackung landet im Restmüll oder im Container für Papier. Leserin Vera schreibt: „Wir sollten alle den Verbrauch senken.“ Leser Malte meint: „Das ist nur eine Behauptung. Ein Paketauto fährt für hundert Leute, das spart Energie.“ Einig sind sich beide nur in einem Punkt: Der Strom für die Lager müsste aus erneuerbarer Energie kommen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.ohneStatt,
              question: 'Was kosten die Pakete bei vielen Läden?',
              options: [
                'Der Versand kostet fünf Euro.',
                'Man zahlt doppelt.',
                'Der Versand kostet nichts.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.passivePresent,
              question: 'Wie wird die Ware oft hergestellt?',
              options: [
                'in großen Mengen',
                'von Leserinnen',
                'nur mit der Hand',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.passiveProcesses,
              question: 'Wohin kommt die Verpackung oft?',
              options: ['in das Lager', 'zurück zum Laden', 'in den Müll'],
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
                ListeningLine('Wer hat das Salz in meinen Kaffee getan?'),
                ListeningLine('Das war ein Streich von den Kindern!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastRegular,
                question: 'Wer hat das Salz in den Kaffee getan?',
                options: ['die Kinder', 'der Nachbar', 'die Großmutter'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Haus ist seit hundert Jahren im Besitz unserer Familie. Wir wollen es nicht verkaufen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.genitive,
                question: 'Was will die Familie mit dem Haus machen?',
                options: [
                  'Sie will es abreißen.',
                  'Sie will es verkaufen.',
                  'Sie will es behalten.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich mache seit März eine Therapie bei einer Psychologin. Es geht mir viel besser.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.nDeclension,
                question: 'Wer hilft der Person?',
                options: ['eine Freundin', 'eine Psychologin', 'ein Lehrer'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach langen Ermittlungen wurde der Dieb gestern in Hamburg gefunden.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.passivePast,
                question: 'Wo war der Dieb?',
                options: ['im Ausland', 'in Berlin', 'in Hamburg'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wer hat gewonnen?'),
                ListeningLine(
                  'Keiner, zwei zu zwei. Aber nächste Woche werden wir siegen!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.obwohl,
                question: 'Wie endete das Spiel?',
                options: [
                  'Die Mannschaft hat gewonnen.',
                  'unentschieden',
                  'Die Mannschaft hat verloren.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Hörsaal 3 ist heute geschlossen. Die Vorlesung findet im Raum 12 statt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.purpose,
                question: 'Wo ist die Vorlesung?',
                options: ['im Hörsaal 3', 'Sie fällt aus.', 'im Raum 12'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich koche heute vegan, also ohne Käse und Eier.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.jeDesto,
                question: 'Was ist nicht im Essen?',
                options: ['Salz', 'Käse', 'Gemüse'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Frau Simon ist sehr engagiert. Jeden Samstag hilft sie im Tierheim.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.adjectivesPrep,
                question: 'Was macht Frau Simon am Samstag?',
                options: [
                  'Sie hilft Tieren.',
                  'Sie schläft lange.',
                  'Sie geht einkaufen.',
                ],
                answer: 0,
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
                  'Es gibt eine Warnung vor Sturm. Bleiben Sie heute Abend zu Hause!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h9',
                lessonId: B1Lesson.verbsPrepDat,
                statement: 'Man soll am Abend ausgehen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich lese viele Kommentare, aber selbst poste ich nie etwas.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B1Lesson.daWoCompounds,
                statement: 'Die Person schreibt oft im Internet.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hast du den Drucker mit dem Computer verbunden?',
                ),
                ListeningLine('Ja, aber er druckt trotzdem nicht.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B1Lesson.relativePrepositions,
                statement: 'Der Drucker funktioniert.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Stadtleben ist mir zu laut. Ich ziehe aufs Land.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B1Lesson.relativeWoWas,
                statement: 'Die Person möchte in der Stadt bleiben.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Den Ofen auf 180 Grad vorheizen und das Brot eine Stunde backen!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B1Lesson.participles,
                statement: 'Das Brot bleibt eine Stunde im Ofen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich wünschte, ich hätte mehr Freiheit in meinem Beruf. Mein Chef kontrolliert alles.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.wishes,
                statement:
                    'Die Person darf bei der Arbeit alles selbst entscheiden.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Niemand kann dir etwas vorwerfen. Du hast alles versucht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.pastSubjunctive,
                statement: 'Die Person hat nichts getan.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Polizei hat einen Verdacht, aber noch keinen Beweis.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.assumptions,
                statement: 'Die Polizei ist noch nicht sicher.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei der Abstimmung waren zwanzig dafür und nur drei dagegen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.reportedSpeech,
                statement: 'Die meisten waren dafür.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie haben leider nicht fristgerecht gekündigt. Der Vertrag läuft noch ein Jahr.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.textConnectors,
                statement: 'Der Vertrag endet sofort.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
