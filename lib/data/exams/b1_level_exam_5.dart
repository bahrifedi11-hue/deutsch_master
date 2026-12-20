import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 5 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam5 = LevelExam(
  id: 'b1-level-exam-5',
  levelCode: 'B1',
  number: 5,
  sections: [
    GrammarSection(
      timeLimit: Duration(minutes: 26, seconds: 40),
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
              lessonId: B1Lesson.pastMixed,
              question:
                  'Sie ___ das Manuskript mit und veröffentlichte es später.',
              options: ['bracht', 'brachte', 'bringte'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.timeClauses,
              question:
                  '___ ich hier wohne, ist mir die Stadt vertraut geworden.',
              options: ['Bis', 'Bevor', 'Seitdem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.genitive,
              question: 'Im Testament ___ Tante stand eine Überraschung.',
              options: ['meine', 'meiner', 'meinem'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.nDeclension,
              question:
                  'Er hat lange mit einem ___ über seine Probleme gesprochen.',
              options: ['Psychologen', 'Psychologe', 'Psychologes'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.passivePresent,
              question: 'Das Lager ist voll, hier ___ jeden Tag tausend Pakete gepackt.',
              options: ['wird', 'sind', 'werden'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.passivePast,
              question: 'Die Einbrecher wurden ___ einer Nachbarin gesehen.',
              options: ['mit', 'von', 'durch'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.passiveModal,
              question: 'Das Gesetz muss geändert ___.',
              options: ['werden', 'wird', 'worden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.statePassive,
              question:
                  'Das Holz ist schon ___, du brauchst die Säge nicht mehr.',
              options: ['sägen', 'sägte', 'gesägt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.purpose,
              question:
                  'Sie bekommt ein Stipendium, ___ sie nicht arbeiten muss.',
              options: ['damit', 'um', 'ohne'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.ohneStatt,
              question: 'Er unterschrieb den Kaufvertrag, ___ ihn zu lesen.',
              options: ['damit', 'ohne', 'obwohl'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Weder die Schauspielerin ___ das Publikum merkte den Fehler.',
              options: ['noch', 'oder', 'und'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.jeDesto,
              question:
                  '___ später ich esse, desto größer wird mein Heißhunger.',
              options: ['Wie', 'Desto', 'Je'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Der Arzt warnte ihn ___ zu viel Stress.',
              options: ['gegen', 'vor', 'über'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.daWoCompounds,
              question: 'Ich habe einen Beitrag gepostet, aber niemand hat ___ geantwortet.',
              options: ['worauf', 'davon', 'darauf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Sie ist stolz ___ ihre Schwester, die sich für Tiere engagiert.',
              options: ['für', 'auf', 'über'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: B1Lesson.nounVerb,
              question: 'Für das Kindergeld müssen Sie einen Antrag ___.',
              options: ['machen lassen', 'nehmen', 'stellen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.relativePrepositions,
              question: 'Das ist die Datei, ___ die ich den ganzen Tag gewartet habe.',
              options: ['auf', 'für', 'mit'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.relativeGenitive,
              question:
                  'Der Roman, ___ Hauptfigur ein Hund ist, hat mir gefallen.',
              options: ['deren', 'dem', 'dessen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.relativeWoWas,
              question:
                  'Das multikulturelle Stadtleben ist etwas, ___ ich vermisse.',
              options: ['was', 'wo', 'den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.participles,
              question:
                  'Vorsicht mit dem ___ Wasser, wenn du die Nudeln abgießt!',
              options: ['gekochten', 'kochende', 'kochenden'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.unrealConditions,
              question: 'Wenn das Eis nicht ___ würde, würde der Meeresspiegel nicht steigen.',
              options: ['geschmolzen', 'schmelzen', 'schmilzt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.pastSubjunctive,
              question: 'Ich mache mir Vorwürfe. Ich ___ früher kommen sollen.',
              options: ['wäre', 'würde', 'hätte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.advice,
              question: 'Ihr ___ zu einer Beratungsstelle gehen, dort hilft man euch.',
              options: ['könntet', 'konntet', 'könnten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: B1Lesson.assumptions,
              question: 'Die Polizei fand eine Spur. Der Dieb ___ durch den Garten gekommen sein.',
              options: ['hätte', 'könnte', 'darf'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: B1Lesson.infinitive,
              question: 'Der Vater lässt das Baby das Fläschchen allein ___.',
              options: ['halten', 'zu halten', 'gehalten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: B1Lesson.adjectiveFormation,
              question:
                  'Sein Zeitvertrag wurde nicht verlängert. Jetzt ist er ___.',
              options: ['unarbeit', 'arbeitslos', 'arbeitsbar'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Die ___ kennen hier jeden Weg, frag einfach einen von ihnen!',
              options: ['Einheimisches', 'Einheimischer', 'Einheimischen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: B1Lesson.reportedSpeech,
              question:
                  'Die Bürgerin wollte wissen, ___ die Abstimmung geheim ist.',
              options: ['ob', 'dass', 'was'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Da er qualifiziert ist, ___ er schnell eine Stelle.',
              options: ['gefunden', 'er fand', 'fand'],
              answer: 2,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g31',
              lessonId: B1Lesson.pastPerfect,
              question: 'Wenn niemand bremst, werden die zwei Autos …',
              options: ['verschütten', 'zusammenstoßen', 'schmelzen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g32',
              lessonId: B1Lesson.genitivePrepositions,
              question: 'Sturm, Blitz und sehr starker Regen: Das ist ein …',
              options: ['Gletscher', 'Zufall', 'Unwetter'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g33',
              lessonId: B1Lesson.consequence,
              question: 'Energie aus Sonne und Wind ist …',
              options: ['erneuerbar', 'verdächtig', 'mangelhaft'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g34',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Manchmal hat man in einer Ehe Angst, dass der Partner jemand anderen liebt. Das ist …',
              options: ['Treue', 'Zuneigung', 'Eifersucht'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g35',
              lessonId: B1Lesson.relativeDative,
              question: 'Meine Nachbarin hat mir sehr geholfen. Ich bin ihr …',
              options: ['dankbar', 'nachtragend', 'böse'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g36',
              lessonId: B1Lesson.nounFormation,
              question: 'Andere Menschen und ihre Meinung achten heißt: sie …',
              options: ['bedrohen', 'widerlegen', 'respektieren'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g37',
              lessonId: B1Lesson.obwohl,
              question:
                  'Keine Mannschaft hat gewonnen. Das Spiel endete mit einem …',
              options: ['Wettkampf', 'Unentschieden', 'Pokal'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g38',
              lessonId: B1Lesson.textConnectors,
              question: '„Bitte antworten Sie umgehend!“ bedeutet:',
              options: [
                'Sie müssen nicht antworten.',
                'Antworten Sie nächsten Monat!',
                'Antworten Sie sofort!',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g39',
              lessonId: B1Lesson.arguments,
              question: 'Er hat gezeigt, dass die Behauptung falsch ist. Er hat sie …',
              options: ['bestätigt', 'widerlegt', 'befürwortet'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g40',
              lessonId: B1Lesson.compounds,
              question: 'Bus, Bahn und Straßenbahn sind …',
              options: ['Monatskarten', 'Fahrbahnen', 'Verkehrsmittel'],
              answer: 2,
            ),
          ],
        ),
      ],
    ),
    ReadingSection(
      timeLimit: Duration(minutes: 16, seconds: 40),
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
              lessonId: B1Lesson.adjectiveEndings,
              statement: 'Der Nachbar fand das bemalte Tor genauso lustig wie die Kinder.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B1Lesson.timeClauses,
              statement:
                  'Das Leben in der Stadt war am Anfang neu für die Person.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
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
              id: 'r6',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Wo beginnt der Rundgang?',
              options: ['am Bahnhof', 'am Brunnen', 'am Gefängnis'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Was kann man in der Schmiede machen?',
              options: ['selbst arbeiten', 'etwas essen', 'Werkzeuge kaufen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: B1Lesson.passiveModal,
              question: 'Was ist am 12. Mai?',
              options: [
                'Der Eintritt ist frei.',
                'Es gibt keinen Rundgang.',
                'Der Rundgang beginnt später.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: B1Lesson.compounds,
              question: 'Warum soll man nicht mit dem Auto kommen?',
              options: [
                'Es gibt wenige Parkplätze.',
                'Das Parken ist sehr teuer.',
                'Die Straße ist gesperrt.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Wer muss für den Rundgang nichts bezahlen?',
              options: [
                'alle Touristen',
                'nur Kinder',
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
              id: 'r11',
              lessonId: B1Lesson.infinitive,
              statement: 'Timo blieb ein Jahr zu Hause.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: B1Lesson.adjectiveFormation,
              statement:
                  'Durch die Elternzeit hatten die Kollegen weniger Arbeit.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: B1Lesson.nounFormation,
              statement: 'Der Chef von Timo fand die Entscheidung schlecht.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: B1Lesson.advice,
              statement:
                  'Die ersten Monate zu Hause waren für Timo anstrengend.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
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
              id: 'r16',
              lessonId: B1Lesson.pastMixed,
              question: 'Was hat Hanna Korte bekommen?',
              options: ['eine Rolle', 'eine Auszeichnung', 'eine neue Wohnung'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Was ist das Problem des Mannes im Film?',
              options: [
                'Er ist einsam.',
                'Er ist arbeitslos.',
                'Er ist eifersüchtig.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Wie reagierte das Publikum am Ende?',
              options: [
                'Es klatschte lange.',
                'Es ging schnell nach Hause.',
                'Es lachte laut.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: B1Lesson.nounVerb,
              question: 'Was sagt Korte zur Kritik am Ende des Films?',
              options: [
                'Sie findet sie richtig.',
                'Sie ändert das Ende.',
                'Sie möchte nichts dazu sagen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: B1Lesson.relativeGenitive,
              question: 'Wovon handelt der nächste Film?',
              options: [
                'von einem Löwen',
                'von einer Lehrerin',
                'von einem Mann',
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
              heading: 'Diskussion: Müssen Pakete sein?',
              body: 'Auf unserer Seite ging es letzte Woche um Pakete. Viele Läden liefern versandkostenfrei, und der Umstieg auf das Einkaufen im Internet fällt leicht. Aber woher kommt die Ware? Oft ist es Massenproduktion, und die Verpackung landet im Restmüll oder im Container für Papier. Leserin Vera schreibt: „Wir sollten alle den Verbrauch senken.“ Leser Malte meint: „Das ist nur eine Behauptung. Ein Paketauto fährt für hundert Leute, das spart Energie.“ Einig sind sich beide nur in einem Punkt: Der Strom für die Lager müsste aus erneuerbarer Energie kommen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r21',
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
              id: 'r22',
              lessonId: B1Lesson.passivePresent,
              question: 'Wie wird die Ware oft hergestellt?',
              options: [
                'von Leserinnen',
                'in großen Mengen',
                'nur mit der Hand',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r23',
              lessonId: B1Lesson.passiveProcesses,
              question: 'Wohin kommt die Verpackung oft?',
              options: ['zurück zum Laden', 'in das Lager', 'in den Müll'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r24',
              lessonId: B1Lesson.arguments,
              question: 'Was denkt Malte?',
              options: [
                'Ein Paketauto spart Energie.',
                'Läden sind zu teuer.',
                'Pakete sind immer schlecht.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r25',
              lessonId: B1Lesson.consequence,
              question: 'Was finden beide richtig?',
              options: [
                'höhere Preise für Pakete',
                'erneuerbare Energie für die Lager',
                'weniger Läden in der Stadt',
              ],
              answer: 1,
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
                options: ['die Großmutter', 'der Nachbar', 'die Kinder'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Restmüll wird diese Woche erst am Freitag abgeholt, weil am Donnerstag Feiertag ist.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.passiveProcesses,
                question: 'Wann kommt die Müllabfuhr?',
                options: ['am Freitag', 'am Donnerstag', 'gar nicht'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Schneewittchen wohnte bei den Zwergen im Wald. Wie viele waren es, Oma?',
                ),
                ListeningLine('Sieben!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.pastIrregular,
                question: 'Worüber sprechen die beiden?',
                options: [
                  'über den Urlaub',
                  'über ein Märchen',
                  'über ihre Wohnung',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Auto vor uns musste plötzlich bremsen. Zum Glück ist nichts passiert.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.pastPerfect,
                question: 'Was passierte?',
                options: [
                  'Ein Mann wurde verletzt.',
                  'Zwei Autos stießen zusammen.',
                  'Es gab keinen Unfall.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Haus ist seit hundert Jahren im Besitz unserer Familie. Wir wollen es nicht verkaufen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.genitive,
                question: 'Was will die Familie mit dem Haus machen?',
                options: [
                  'Sie will es abreißen.',
                  'Sie will es behalten.',
                  'Sie will es verkaufen.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wegen des Unwetters wurden alle Flüge gestrichen. Bitte gehen Sie zu unserem Schalter!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.genitivePrepositions,
                question: 'Was sollen die Reisenden tun?',
                options: [
                  'ins Flugzeug steigen',
                  'nach Hause fahren',
                  'zum Schalter gehen',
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
                id: 'h7',
                lessonId: B1Lesson.nDeclension,
                question: 'Wer hilft der Person?',
                options: ['eine Psychologin', 'ein Lehrer', 'eine Freundin'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach langen Ermittlungen wurde der Dieb gestern in Hamburg gefunden.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.passivePast,
                question: 'Wo war der Dieb?',
                options: ['in Berlin', 'in Hamburg', 'im Ausland'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Womit machst du das Rohr auf?'),
                ListeningLine('Mit der Zange dort.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.statePassive,
                question: 'Was nimmt die Person?',
                options: ['eine Zange', 'eine Säge', 'einen Bohrer'],
                answer: 0,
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
                id: 'h10',
                lessonId: B1Lesson.obwohl,
                question: 'Wie endete das Spiel?',
                options: [
                  'Die Mannschaft hat verloren.',
                  'Die Mannschaft hat gewonnen.',
                  'unentschieden',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Hörsaal 3 ist heute geschlossen. Die Vorlesung findet im Raum 12 statt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                lessonId: B1Lesson.purpose,
                question: 'Wo ist die Vorlesung?',
                options: ['im Hörsaal 3', 'im Raum 12', 'Sie fällt aus.'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich koche heute vegan, also ohne Käse und Eier.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h12',
                lessonId: B1Lesson.jeDesto,
                question: 'Was ist nicht im Essen?',
                options: ['Käse', 'Gemüse', 'Salz'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Frau Simon ist sehr engagiert. Jeden Samstag hilft sie im Tierheim.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h13',
                lessonId: B1Lesson.adjectivesPrep,
                question: 'Was macht Frau Simon am Samstag?',
                options: [
                  'Sie geht einkaufen.',
                  'Sie hilft Tieren.',
                  'Sie schläft lange.',
                ],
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
                ListeningLine('Was hat dir am Stadtrundgang gefallen?'),
                ListeningLine('Das historische Rathaus.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.genitiveOrVon,
                statement: 'Die Person fand das Rathaus gut.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Es gibt eine Warnung vor Sturm. Bleiben Sie heute Abend zu Hause!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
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
                id: 'h16',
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
                id: 'h17',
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
                id: 'h18',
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
                id: 'h19',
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
                id: 'h20',
                lessonId: B1Lesson.wishes,
                statement:
                    'Die Person darf bei der Arbeit alles selbst entscheiden.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In den Bergen schmilzt der Schnee dieses Jahr schon im Februar.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h21',
                lessonId: B1Lesson.unrealConditions,
                statement: 'Der Schnee verschwindet sehr früh.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Niemand kann dir etwas vorwerfen. Du hast alles versucht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h22',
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
                id: 'h23',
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
                id: 'h24',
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
                id: 'h25',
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
