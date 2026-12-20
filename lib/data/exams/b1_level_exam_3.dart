import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 3 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam3 = LevelExam(
  id: 'b1-level-exam-3',
  levelCode: 'B1',
  number: 3,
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
              lessonId: B1Lesson.pastMixed,
              question: 'Im letzten Jahrhundert ___ man noch nicht, wie gefährlich Rauchen ist.',
              options: ['weiß', 'wusste', 'wisste'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.nDeclension,
              question: 'Wir haben ___ Kandidaten eingeladen, der uns am besten gefiel.',
              options: ['der', 'dem', 'den'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Von der Burg sieht man die Kuppel ___ Doms.',
              options: ['des', 'den', 'dem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.purpose,
              question: 'Wozu brauchst du das Buch? – ___ mich auf das Seminar vorzubereiten.',
              options: ['Damit', 'Um', 'Ohne'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.ohneStatt,
              question: 'Ohne Kassenbon können wir die Hose leider nicht ___.',
              options: ['umtauschen', 'umgetauscht', 'umzutauschen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.consequence,
              question: 'Er heizt so wenig, dass die Heizkosten niedrig ___.',
              options: ['geblieben', 'zu bleiben', 'bleiben'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Die Aufführung war ___ lang, aber sehr spannend.',
              options: ['zwar', 'entweder', 'weder'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.jeDesto,
              question: 'Je weniger Fett im Essen ist, desto ___ ist es.',
              options: ['kalorienarm', 'am kalorienärmsten', 'kalorienärmer'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Er hat sich ___ eine Kollegin verliebt.',
              options: ['auf', 'in', 'an'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.daWoCompounds,
              question: 'Das Interview war toll. Alle sprechen ___.',
              options: ['darüber', 'dafür', 'worüber'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Die Schüler waren sofort bereit ___ helfen.',
              options: ['um', 'zu', 'für'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.relativePrepositions,
              question: 'Wo ist die Festplatte, ___ der meine Fotos sind?',
              options: ['auf', 'mit', 'an'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Er hat gewonnen, ___ uns alle überrascht hat.',
              options: ['das', 'was', 'wo'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.advice,
              question: 'Wie wäre es mit ___ kurzen Auszeit?',
              options: ['einer', 'einem', 'eine'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.assumptions,
              question: 'Das Rätsel ___ nicht schwer sein, sogar kleine Kinder haben es gelöst.',
              options: ['ist', 'kann', 'hat'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.infinitive,
              question: 'Hast du Zeit, das Baby ___?',
              options: ['gewickelt', 'wickeln', 'zu wickeln'],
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
              lessonId: B1Lesson.passiveModal,
              question: 'Regeln soll man nicht brechen, sondern …',
              options: ['verpacken', 'einhalten', 'erben'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Ein schlimmer Traum in der Nacht ist ein …',
              options: ['Zufall', 'Traumberuf', 'Albtraum'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.wishes,
              question: 'Ein Hotel mit fünf Sternen ist meistens …',
              options: ['luxuriös', 'ungezogen', 'kalorienarm'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.participles,
              question:
                  'Kräuter mit dem Messer ganz klein schneiden heißt: sie …',
              options: ['umrühren', 'hacken', 'köcheln'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Er schaut ständig in den Spiegel. Er ist …',
              options: ['bescheiden', 'tapfer', 'eitel'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.nounFormation,
              question: 'Jeder darf sagen, was er denkt. Das nennt man …',
              options: ['Sicherheit', 'Meinungsfreiheit', 'Gleitzeit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.textConnectors,
              question:
                  'Wo stehen in einem Brief Name und Adresse des Absenders?',
              options: ['in der Grußformel', 'im Anhang', 'im Briefkopf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Wer hat seine Lehre schon beendet?',
              options: ['der Geselle', 'der Schüler', 'der Lehrling'],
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
              heading: 'Zwei Wochen mit dem Lastenrad',
              body: 'Familie Hoffmann hat zwei Wochen lang auf ihr Auto verzichtet. Jeden Morgen brachte der Vater die Kinder mit dem Lastenrad in die Kita. „Am Anfang war es komisch“, erzählt er. „Die Leute schauten uns an, und ich hatte starken Muskelkater. Man muss sich vorher dehnen!“ Nach einer Woche hatten sich alle daran gewöhnt. Die Kinder waren voller Begeisterung. Der Ausstoß von Kohlendioxid war in dieser Zeit viel kleiner. Ein Elektroauto wäre auch eine Möglichkeit, aber es ist der Familie zu teuer. Das Lastenrad wollen sie jetzt kaufen.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.compounds,
              statement:
                  'Die Familie fuhr zwei Wochen lang nicht mit dem Auto.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.infinitive,
              statement: 'Die Kinder gehen schon in die Grundschule.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.unrealConditions,
              statement: 'Die Familie möchte ein Elektroauto kaufen.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Neu in einem fremden Land',
              body: 'Als Reisende sieht man nur die schönen Seiten eines Landes. Wer bleibt, erlebt mehr. Die Autorin Nora Haddad beschreibt in ihrem Blog, wie sie in eine Stadt im Norden zog. Vieles war ihr am Anfang befremdlich: Warum grüßte sie niemand im Treppenhaus? „Ich dachte, die Leute sind misstrauisch. Das war ein Irrtum. Sie waren nur schüchtern.“ Sie lernte, sich anzupassen, ohne sich selbst zu verlieren. Ihre Empfehlung: Man soll Nachbarn einfach ansprechen. Heute ist ihr die neue Stadt vertraut, und sie mag die Atmosphäre in ihrer Straße. Der Platz vor ihrem Haus ist belebt, und jeder kennt sie. Nächstes Jahr muss sie wegen ihrer Arbeit leider Abschied nehmen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r4',
              lessonId: B1Lesson.timeClauses,
              question: 'Was war für Nora am Anfang schwer zu verstehen?',
              options: [
                'die Sprache der Kinder',
                'dass niemand sie grüßte',
                'der Weg zur Arbeit',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r5',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Wie waren die Nachbarn wirklich?',
              options: ['böse', 'misstrauisch', 'schüchtern'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Wie ist der Platz vor ihrem Haus?',
              options: [
                'Dort ist es immer leer.',
                'Dort sind viele Menschen.',
                'Dort stehen nur Autos.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.nounVerb,
              question: 'Warum geht Nora nächstes Jahr weg?',
              options: [
                'wegen der Arbeit',
                'wegen des Wetters',
                'wegen der Nachbarn',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Regeln für unser Haus',
              body: 'Liebe Mieterinnen und Mieter,\nbitte beachten Sie die folgenden Regeln. Nach 20 Uhr darf nicht mehr gebohrt werden. Farbe, Farbrollen und anderer Müll aus der Werkstatt gehören nicht in die Tonne vor dem Haus. Auf dem Hof dürfen Kinder bis 19 Uhr spielen. Zu Ihrer Sicherheit muss die Haustür nachts abgeschlossen sein. Fremde lassen Sie bitte nicht ins Haus. Letzte Woche wurde im Keller ein Fenster zerbrochen; der Sachschaden liegt bei 300 Euro. Wenn Sie etwas gesehen haben, freuen wir uns über eine Rückmeldung. Wir sind auch außerhalb der Bürozeiten erreichbar.\nIhre Hausverwaltung',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B1Lesson.statePassive,
              statement: 'Um 21 Uhr darf man noch bohren.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B1Lesson.passiveModal,
              statement: 'In diesem Haus gibt es Regeln für die Kinder.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B1Lesson.pastPerfect,
              statement: 'Im Keller ist etwas kaputtgegangen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.textConnectors,
              statement: 'Die Verwaltung möchte nicht angerufen werden.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Soll man von zu Hause arbeiten?',
              body: 'Anton: Ich arbeite seit zwei Jahren im Homeoffice. Zwar fehlen mir manchmal die Kollegen, aber ich spare jeden Tag zwei Stunden Fahrt.\nBeate: In meiner Firma gibt es Gleitzeit. Das reicht mir. Zu Hause kann ich nicht arbeiten, weil meine Kinder laut sind.\nCem: Ich leide darunter, immer allein zu sein. Anerkennung bekommt man nur, wenn der Chef sieht, was man macht. Mein Standpunkt ist klar: Büro!\nDoris: Cem argumentiert zu einfach. Man kann auch am Telefon loben. Außerdem verbraucht man zu Hause weniger Papier.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B1Lesson.adjectiveFormation,
              question: 'Was gefällt Anton am Homeoffice?',
              options: [
                'Er sieht die Kollegen oft.',
                'Er spart Zeit.',
                'Er verdient mehr.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B1Lesson.arguments,
              question: 'Wer ist gegen die Arbeit zu Hause?',
              options: ['Doris', 'Anton', 'Cem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B1Lesson.relativeDative,
              question: 'Was ist Cem wichtig?',
              options: [
                'dass er lange schlafen kann',
                'dass sein Chef seine Arbeit sieht',
                'dass er wenig Papier braucht',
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
              heading: 'Der Mann hinter dem Lautsprecher',
              body: 'Wer war der Erfinder dieses kleinen Lautsprechers, den heute jeder kennt? Es ist Emil Vogt, 1931 geboren. Er lernte als Lehrling in einer Radiowerkstatt und machte schnell Fortschritte. Später studierte er Physik; seine Firma baute er in der Garage seiner Eltern auf. Seine Lebenspartnerin Ruth, selbst Schriftstellerin, schrieb alle Texte für die Werbung. Reich wurden sie nicht: In einer Villa wollten beide nie wohnen, luxuriöse Dinge waren ihnen egal. „Wir hatten Glück“, sagte Emil. Seine Tochter wird einmal die Firma erben. Sie arbeitet dort schon seit zehn Jahren.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r15',
              lessonId: B1Lesson.pastMixed,
              question: 'Was machte Emil Vogt?',
              options: [
                'Er verkaufte Häuser.',
                'Er schrieb Romane.',
                'Er erfand einen Lautsprecher.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Was machte Ruth für die Firma?',
              options: [
                'Sie schrieb Texte.',
                'Sie baute die Geräte.',
                'Sie leitete die Werkstatt.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.wishes,
              question: 'Was war Emil und Ruth nicht wichtig?',
              options: ['Arbeit', 'Familie', 'Luxus'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.genitive,
              question: 'Wer bekommt später die Firma?',
              options: ['die Tochter', 'die Stadt', 'der Bruder'],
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
                ListeningLine('Warst du als Kind brav?'),
                ListeningLine(
                  'Nein, ziemlich ungezogen. Aber meine Mutter wollte mich nie bestrafen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastRegular,
                question: 'Wie war die Person als Kind?',
                options: ['brav', 'ängstlich', 'ungezogen'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich möchte die Prinzessin spielen!'),
                ListeningLine('Gut, dann bin ich die Hexe.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.pastIrregular,
                question: 'Was machen die Kinder?',
                options: [
                  'Sie spielen Theater.',
                  'Sie kochen.',
                  'Sie lesen Zeitung.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Außerhalb der Stadt darf man hier hundert fahren.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.genitivePrepositions,
                question: 'Wo darf man hundert fahren?',
                options: [
                  'in der ganzen Stadt',
                  'nur vor der Schule',
                  'nicht in der Stadt',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wen wählen Sie?'),
                ListeningLine(
                  'Die Kandidatin aus Köln. Sie spricht am klarsten.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.nDeclension,
                question: 'Warum wählt die Person diese Kandidatin?',
                options: [
                  'Sie spricht klar.',
                  'Sie ist bekannt.',
                  'Sie ist jung.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Opfer liegt noch im Krankenhaus, aber es geht ihm besser. Der Täter wurde nicht gefunden.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.passivePast,
                question: 'Wie geht es dem Opfer?',
                options: ['schlechter', 'unverändert', 'besser'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Auf diese Mehrwegflasche gibt es 15 Cent Pfand.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.passiveProcesses,
                question: 'Was bekommt man für die Flasche zurück?',
                options: ['nichts', '15 Cent', '50 Cent'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Welchen Studiengang hast du gewählt?'),
                ListeningLine(
                  'Chemie. Die Seminare sind klein, das gefällt mir.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.purpose,
                question: 'Was studiert die Person?',
                options: ['Medizin', 'Musik', 'Chemie'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Widerruf ist innerhalb von 14 Tagen möglich. Danach nehmen wir nichts zurück.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.ohneStatt,
                question: 'Wie lange kann man die Ware zurückgeben?',
                options: ['ein Jahr', 'zwei Wochen', 'einen Monat'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was ist dein Vater von Beruf?'),
                ListeningLine(
                  'Schriftsteller. Er hat schon zwölf Krimis geschrieben.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.relativeGenitive,
                question: 'Was macht der Vater?',
                options: [
                  'Er verkauft Bücher.',
                  'Er ist Polizist.',
                  'Er schreibt Bücher.',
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
                ListeningLine('Nach dem Sport solltest du dich dehnen.'),
                ListeningLine(
                  'Mache ich immer, trotzdem habe ich Muskelkater.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B1Lesson.obwohl,
                statement: 'Die zweite Person dehnt sich nie.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie lange dauert es noch?'),
                ListeningLine(
                  'Ich muss die Ware nur noch verpacken.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B1Lesson.passivePresent,
                statement: 'Die Ware ist schon verpackt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Suppe ist kalorienarm, denn sie wird ohne Sahne gekocht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B1Lesson.jeDesto,
                statement: 'In der Suppe ist keine Sahne.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wenn die Festplatte voll ist, kannst du die Fotos auf meinen Computer kopieren.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B1Lesson.relativePrepositions,
                statement:
                    'Die zwei können die Fotos an einem anderen Ort speichern.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich hätte den Zug nehmen sollen. Auf der Autobahn war ein langer Stau.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.pastSubjunctive,
                statement: 'Die Person ist mit dem Zug gefahren.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Es ist mir rätselhaft, wie er ohne Schlüssel in die Wohnung gekommen ist.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.assumptions,
                statement: 'Die Person versteht nicht, wie er hineinkam.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Reisende nach Salzburg müssen heute in München umsteigen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.adjectivalNouns,
                statement: 'Der Zug fährt direkt nach Salzburg.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In einer Demokratie kann jeder eine Partei gründen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.reportedSpeech,
                statement: 'In einer Demokratie darf man eine Partei gründen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Partei ist klein, aber wir hatten letztes Jahr viele neue Mitglieder.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.reportedSpeech,
                statement:
                    'Die Partei hat letztes Jahr viele Mitglieder verloren.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
