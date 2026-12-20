import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 1 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam = LevelExam(
  id: 'b1-level-exam',
  levelCode: 'B1',
  number: 1,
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
              lessonId: B1Lesson.timeClauses,
              question: '___ sie gegessen hatten, gingen sie spazieren.',
              options: ['Bevor', 'Nachdem', 'Bis'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.genitivePrepositions,
              question: '___ des Regens haben wir draußen gegessen.',
              options: ['Statt', 'Wegen', 'Trotz'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.nDeclension,
              question: 'Kennst du den ___ aus der Botschaft?',
              options: ['Diplomat', 'Diplomaten', 'Diplomats'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.passivePast,
              question: 'Die Reportage ___ letzte Woche im Fernsehen gezeigt.',
              options: ['wurde', 'hat', 'wird'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.passiveModal,
              question: 'Die Vorschrift muss von allen beachtet ___.',
              options: ['wird', 'werden', 'worden'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.passiveProcesses,
              question: 'Zuerst wird das Altpapier gesammelt, ___ wird es zur Fabrik gebracht.',
              options: ['danach', 'bevor', 'während'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.obwohl,
              question: '___ mir jeder Muskel wehtut, gehe ich heute wieder zum Training.',
              options: ['Trotzdem', 'Obwohl', 'Weil'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.consequence,
              question:
                  'Der Film war so langweilig, ___ viele eingeschlafen sind.',
              options: ['dass', 'ob', 'indem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Er wartet seit Wochen ___ eine Antwort auf seinen Heiratsantrag.',
              options: ['an', 'auf', 'über'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Die Teilnahme hängt ___ deinem Alter ab.',
              options: ['von', 'auf', 'mit'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Meine Schwester ist sehr interessiert ___ Kunst.',
              options: ['für', 'an', 'auf'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.nounVerb,
              question: 'Für Gäste ___ hier drei Zimmer zur Verfügung.',
              options: ['nehmen', 'machen', 'stehen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Mein Lieblingsort ist ein kleiner See, ___ man gut baden kann.',
              options: ['wo', 'wer', 'was'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.unrealConditions,
              question: 'Wenn es mehr ___ würde, gäbe es weniger Waldbrände.',
              options: ['geregnet', 'regnet', 'regnen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.infinitive,
              question: 'Es ist nicht leicht, drei kleine Kinder ___.',
              options: ['betreuen', 'zu betreuen', 'betreut'],
              answer: 1,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Er redet wenig und steht nicht gern im Mittelpunkt. Er ist …',
              options: ['gesellig', 'launisch', 'zurückhaltend'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: B1Lesson.passivePresent,
              question: 'Etwas in einer Fabrik bauen heißt: es …',
              options: ['herstellen', 'entsorgen', 'bestellen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.wishes,
              question: 'Eine lange Reise durch viele Länder und Kontinente ist eine …',
              options: ['Sitzung', 'Fahrgemeinschaft', 'Weltreise'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.jeDesto,
              question: 'Brot, Nudeln und Reis enthalten viele …',
              options: ['Medaillen', 'Kohlenhydrate', 'Dübel'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.genitive,
              question: 'Meine Urgroßeltern und alle, die vor ihnen lebten, sind meine …',
              options: ['Vorfahren', 'Nachkommen', 'Kollegen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.nounFormation,
              question: 'Alle Menschen sollen die gleichen Chancen haben. Das ist eine Frage der …',
              options: ['Vielfalt', 'Ehrlichkeit', 'Gerechtigkeit'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.compounds,
              question: 'Busse und Straßenbahnen in der Stadt gehören zum …',
              options: ['Fernverkehr', 'Nahverkehr', 'Schwimmbad'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.textConnectors,
              question: 'In welchem Teil eines Briefes steht das Thema?',
              options: ['in der Unterschrift', 'in der Anrede', 'im Betreff'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Wer zeigt den Lehrlingen in einer Firma den Beruf?',
              options: ['die Ausbilderin', 'die Patientin', 'die Kundin'],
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
              heading: 'Früher und heute',
              body: 'Jonas Weber erzählt: „Meine schönste Kindheitserinnerung ist der Sommer bei meiner Großmutter. Sie las uns jeden Abend ein Märchen vor. Unsere Vorfahren hatten in ihrem Dorf eine kleine Bäckerei. Nach dem Tod meines Großvaters führte meine Großmutter sie allein weiter. In der Pubertät wollte ich dann nicht mehr aufs Dorf. Ich fand es dort langweilig, und das bereue ich heute. Seitdem die Bäckerei geschlossen ist, sieht die Straße traurig aus. Wenn ich ein Vermögen hätte, würde ich das Haus kaufen und renovieren.“',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.pastRegular,
              statement: 'In seiner Kindheit verbrachte Jonas Zeit bei seiner Großmutter.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.genitive,
              statement: 'Die Familie von Jonas hatte früher eine Bäckerei.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.pastSubjunctive,
              statement: 'Jonas ist froh, dass er als Jugendlicher nicht mehr aufs Dorf fuhr.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B1Lesson.wishes,
              statement: 'Jonas hat das Haus der Großmutter schon gekauft.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Waldbrand bei Grünfeld',
              body: 'Grünfeld. Wegen der Trockenheit brach am Samstag ein Waldbrand aus. Die Feuerwehr brauchte zwölf Stunden, um ihn zu löschen. Nach einer Meldung der Polizei wurde niemand verletzt. Wie das Feuer entstand, ist noch nicht klar. Die Polizei vermutet, dass jemand im Wald geraucht hat, obwohl dort seit Juni ein Rauchverbot gilt. „Das ist bis jetzt aber nur eine Vermutung“, sagte ein Sprecher. Viele Einwohner sind besorgt. In einer Pressemitteilung schreibt die Stadt, auch die Klimakrise könnte eine Rolle spielen. Ein Politiker forderte mehr Geld für die Feuerwehr.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B1Lesson.unrealConditions,
              question: 'Warum brannte der Wald?',
              options: [
                'Es gab ein Gewitter.',
                'Die Feuerwehr machte eine Übung.',
                'Es war sehr trocken.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.passivePast,
              question: 'Was meldete die Polizei?',
              options: [
                'Es gab keine Verletzten.',
                'Zwölf Personen wurden verletzt.',
                'Ein Haus wurde zerstört.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.assumptions,
              question: 'Was glaubt die Polizei?',
              options: [
                'Ein Auto hat gebrannt.',
                'Jemand hat im Wald geraucht.',
                'Kinder haben gespielt.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: B1Lesson.reportedSpeech,
              question: 'Was möchte der Politiker?',
              options: [
                'neue Straßen',
                'weniger Touristen im Wald',
                'mehr Geld für die Feuerwehr',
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
              heading: 'Wer hat Lust auf unseren Kochabend?',
              body: 'Für unseren Kochabend am 14. März suchen wir noch Teilnehmer. Willkommen sind Erwachsene und Jugendliche ab 14 Jahren. Wir dünsten Gemüse, würzen Soßen und backen Brot. Je mehr Leute kommen, desto lustiger wird es! Gekocht wird vegetarisch, es gibt also weder Fleisch noch Fisch. Küche und Geräte werden zur Verfügung stehen, aber bitte bringt einen Behälter mit, damit ihr Reste mitnehmen könnt. Das Altglas nehmen wir am Ende gemeinsam mit. Für die kleinen Kinder gibt es eine Betreuung im Nebenraum. Anmeldung bis 10. März.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B1Lesson.participles,
              statement: 'Es wird nur kalt gegessen, niemand kocht.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B1Lesson.twoPartConnectors,
              statement: 'An diesem Abend gibt es ein Gericht mit Fisch.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.purpose,
              statement: 'Die Teilnehmer sollen einen Behälter für die Reste mitbringen.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Sehr geehrte Frau Brandt',
              body: 'Sehr geehrte Frau Brandt,\nvor zwei Wochen habe ich bei Ihnen einen Kopfhörer bestellt. Ich bin leider nicht zufrieden. Er ist so leise, dass ich fast nichts höre. In der Werbung stand, dass bei der Herstellung nur gute Teile verwendet werden. Das kann ich nicht glauben. Ich habe schon dreimal angerufen, aber Ihr Büro war nicht erreichbar. Als Verbraucher habe ich das Recht, mein Geld zurückzubekommen. Einerseits gefällt mir die Farbe, andererseits kann ich mit dem Gerät nichts anfangen. Ich warte auf Ihre Antwort bis zum 1. Mai.\nMit freundlichen Grüßen\nTarek Nassar',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B1Lesson.textConnectors,
              question: 'Wie ist dieser Brief geschrieben?',
              options: ['formell', 'lustig', 'privat'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B1Lesson.ohneStatt,
              question: 'Was möchte Herr Nassar?',
              options: [
                'einen zweiten Kopfhörer',
                'sein Geld',
                'eine andere Farbe',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B1Lesson.adjectiveFormation,
              question: 'Was passierte, als Herr Nassar anrief?',
              options: [
                'Die Nummer war falsch.',
                'Frau Brandt war unfreundlich.',
                'Niemand war erreichbar.',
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
              heading: 'Ein Vorbild für viele',
              body: 'Die Diplomatin Elif Arslan ist für viele junge Leute ein Vorbild. Sie kommt aus einer kleinen Heimatstadt am Fluss, wo ihr Vater als Ausbilder in einer Werkstatt arbeitete. In der Schule war sie ehrgeizig und fleißig, aber auch hilfsbereit. Später lebte sie in fünf verschiedenen Ländern. Mit ihrem Mann, dessen Beruf in Wien war, führte sie viele Jahre eine Fernbeziehung. „Wir waren nie abhängig voneinander“, sagt sie, „aber wir haben jeden Tag telefoniert.“ In ihrem neuen Buch schreibt sie darüber, wie sich unsere Gesellschaft verändert.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r15',
              lessonId: B1Lesson.nDeclension,
              question: 'Was ist Elif Arslan von Beruf?',
              options: ['Ärztin', 'Diplomatin', 'Ausbilderin'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.relativeDative,
              question: 'Was denken viele junge Leute über sie?',
              options: [
                'Sie möchten so sein wie sie.',
                'Sie haben Angst vor ihr.',
                'Sie finden sie langweilig.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Wie lebten sie und ihr Mann viele Jahre?',
              options: [
                'bei ihren Eltern',
                'an verschiedenen Orten',
                'in derselben Wohnung',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.relativeGenitive,
              question: 'Wer arbeitete in Wien?',
              options: ['ihr Mann', 'ihr Vater', 'ihr Sohn'],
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
                ListeningLine('Was lesen wir heute Abend?'),
                ListeningLine(
                  'Das Märchen vom König, der nicht schlafen konnte.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastIrregular,
                question: 'Was machen die beiden am Abend?',
                options: [
                  'Sie gehen schlafen.',
                  'Sie sehen einen Film.',
                  'Sie lesen ein Märchen.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Buch ist eine Biografie. Es erzählt das Leben einer Sängerin von der Geburt bis zu ihrem Tod.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.pastMixed,
                question: 'Wovon handelt das Buch?',
                options: [
                  'von der Arbeit eines Arztes',
                  'vom Leben einer Sängerin',
                  'von einer Reise',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was ist denn mit deinem Knie passiert?'),
                ListeningLine(
                  'Ein kleines Missgeschick. Ich bin über die Katze gestolpert.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.pastPerfect,
                question: 'Warum tut das Knie weh?',
                options: [
                  'Die Person hat zu viel trainiert.',
                  'Die Katze hat gebissen.',
                  'Die Person ist gestolpert.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wegen eines Unfalls fährt die U-Bahn heute nur bis zum Rathaus.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.genitivePrepositions,
                question: 'Warum fährt die U-Bahn nicht weiter?',
                options: [
                  'Es gab einen Unfall.',
                  'Es liegt Schnee.',
                  'Die Fahrer haben Pause.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Treffen wir uns am Denkmal?'),
                ListeningLine(
                  'Ja, um drei. Danach zeige ich dir die alte Mauer.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.genitiveOrVon,
                question: 'Wo treffen sich die beiden?',
                options: ['am Bahnhof', 'am Denkmal', 'an der Mauer'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hier werden jeden Tag fünfhundert Fahrräder hergestellt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.passivePresent,
                question: 'Wo sind wir?',
                options: [
                  'in einer Fabrik',
                  'in einem Museum',
                  'in einer Schule',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Bist du mit der Küche fertig?'),
                ListeningLine(
                  'Fast. Ich muss noch eine Wand spachteln, dann wird gestrichen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.statePassive,
                question: 'Was macht die Person als Nächstes?',
                options: [
                  'Sie kauft Farbe.',
                  'Sie kocht das Essen.',
                  'Sie spachtelt eine Wand.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin ein bisschen besorgt. Lena hat sich seit gestern nicht gemeldet.',
                ),
                ListeningLine('Keine Angst, ihr Handy ist kaputt.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.verbsPrepDat,
                question: 'Warum hat Lena nicht angerufen?',
                options: [
                  'Sie ist im Krankenhaus.',
                  'Ihr Handy funktioniert nicht.',
                  'Sie ist böse.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Radio sprechen wir heute darüber, wie viel Schlaf ein Mensch braucht.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.daWoCompounds,
                question: 'Was ist das Thema der Sendung?',
                options: ['Ernährung', 'Sport', 'Schlaf'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Mein Internet geht nicht.'),
                ListeningLine(
                  'Schalten Sie den Router aus und nach einer Minute wieder an!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: B1Lesson.relativePrepositions,
                question: 'Was soll der Kunde tun?',
                options: [
                  'morgen wieder anrufen',
                  'den Router neu starten',
                  'einen neuen Computer kaufen',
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
                ListeningLine(
                  'Obwohl der Film sehr lang war, hat er mir gut gefallen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B1Lesson.obwohl,
                statement: 'Der Person hat der Film nicht gefallen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Je älter ich werde, desto weniger Schlaf brauche ich.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B1Lesson.jeDesto,
                statement: 'Die Person schläft heute weniger als früher.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Interessierst du dich für Politik?'),
                ListeningLine('Ich bin eher an Musik interessiert.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B1Lesson.adjectivesPrep,
                statement: 'Die zweite Person mag Musik lieber als Politik.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Arzt sagt, meine Kopfschmerzen kommen von der Erschöpfung. Ich sollte mehr schlafen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.advice,
                statement: 'Der Arzt empfiehlt mehr Schlaf.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Schaffen wir das bis Montag?'),
                ListeningLine('Ja, das ist machbar.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.adjectiveFormation,
                statement: 'Die Arbeit kann bis Montag fertig sein.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Eintritt kostet für Erwachsene acht Euro, Jugendliche zahlen die Hälfte.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.adjectivalNouns,
                statement: 'Jugendliche zahlen vier Euro.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Einerseits ist die Wohnung schön, andererseits liegt sie weit draußen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.arguments,
                statement: 'Die Wohnung liegt im Zentrum.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Ausbilder, der schon dreißig Jahre im Betrieb ist, erklärt alles sehr gut.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.sentenceStructure,
                statement: 'Der Ausbilder ist neu im Betrieb.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
