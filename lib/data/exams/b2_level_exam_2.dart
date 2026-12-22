import '../../models/exam.dart';
import 'b2_lesson_ids.dart';

/// الامتحان الشامل 2 لمستوى B2. محتوى أصلي، والأسماء والأماكن خيالية.
const b2LevelExam2 = LevelExam(
  id: 'b2-level-exam-2',
  levelCode: 'B2',
  number: 2,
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
              lessonId: B2Lesson.temporalClauses,
              question: '___ der Regen anhält, bleiben wir in der Hütte.',
              options: ['Solange', 'Nachdem', 'Bevor'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B2Lesson.concessiveConnectors,
              question: 'Wir müssten für das Produkt mehr werben. ___ fehlt uns dafür das Geld.',
              options: ['Allerdings', 'Deshalb', 'Obwohl'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B2Lesson.passiveAllTenses,
              question: 'Der Befund ist dem Patienten gestern mitgeteilt ___.',
              options: ['geworden', 'worden', 'werden'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B2Lesson.lassenSich,
              question: 'Die Heizung lässt sich mit dem Handy ___.',
              options: ['zu steuern', 'gesteuert', 'steuern'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B2Lesson.konjunktivOnePast,
              question: 'Der Angeklagte behauptete, er ___ zu Hause gewesen.',
              options: ['habe', 'werde', 'sei'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B2Lesson.subjectiveSollenWollen,
              question: 'Er ___ ein Prinz sein. Das erzählt er selbst allen, aber es ist nur seine Masche.',
              options: ['muss', 'soll', 'will'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B2Lesson.asIf,
              question: 'Sie schien zu zögern, als ob sie Angst ___.',
              options: ['hätte', 'hat', 'haben'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B2Lesson.nominalTemporal,
              question:
                  '___ der Gründung der Firma arbeitete sie als Lehrerin.',
              options: ['Bevor', 'Vor', 'Ehe'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B2Lesson.extendedParticipleTwo,
              question: 'Die am Hafen ___ Häuser sehen sehr malerisch aus.',
              options: ['gestandenen', 'stehenden', 'stehend'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B2Lesson.apposition,
              question:
                  'Herr Seidel, der neue ___, ist in der Firma sehr angesehen.',
              options: ['Vorstands', 'Vorstände', 'Vorstand'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B2Lesson.prefixesBeEntEr,
              question: 'Kannst du bitte meine Frage ___?',
              options: ['antworten', 'beantworten', 'verantworten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B2Lesson.functionsOfEs,
              question: '___ gab ein Erdbeben, aber niemand wurde verletzt.',
              options: ['Es', 'Er', 'Man'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B2Lesson.infinitivePerfectPassive,
              question: 'Er hat Angst, bei der Beförderung vergessen zu ___.',
              options: ['haben', 'werden', 'worden'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B2Lesson.habenZuBrauchen,
              question: 'Der Arzt ist zum Schweigen ___.',
              options: ['verpflichtet', 'verpflichten', 'verpflichtend'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B2Lesson.middleField,
              question: 'Das Adoptivkind wollte das alte Foto sehen. Die Mutter hat ___ gezeigt.',
              options: ['ihm es', 'es ihm', 'es ihn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B2Lesson.modalClauses,
              question: 'Man bleibt länger gesund, ___ man sich viel bewegt.',
              options: ['ohne dass', 'obwohl', 'indem'],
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
              lessonId: B2Lesson.afterField,
              question: 'Die Anhänger waren enttäuscht: Der Sportler hatte verbotene Mittel genommen. Er war …',
              options: ['gedopt', 'gerührt', 'ambulant'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B2Lesson.prefixesVerZerMiss,
              question: 'Das alte Schloss hat kein Dach mehr und beginnt zu …',
              options: ['genesen', 'zerfallen', 'promovieren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B2Lesson.foreignSuffixes,
              question:
                  'Er glaubt immer, dass alles schlecht endet. Das nennt man …',
              options: ['Pessimismus', 'Motivation', 'Teamgeist'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B2Lesson.nounsFromAdjectives,
              question: 'Wie viele Meter sind es bis zum Boden des Sees? Man fragt nach der …',
              options: ['Höhe', 'Breite', 'Tiefe'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B2Lesson.idioms,
              question: '„Ich werde bald die Nase voll haben“ bedeutet: Ich habe bald …',
              options: [
                'eine Erkältung.',
                'großen Hunger.',
                'keine Geduld mehr.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B2Lesson.reflexiveDative,
              question:
                  'Was braucht man, um sich viele Namen zu merken? Ein gutes …',
              options: ['Geständnis', 'Porto', 'Gedächtnis'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B2Lesson.receivePassive,
              question: 'Einen Brief mit Briefmarken bekleben: Das heißt …',
              options: ['befragen', 'frankieren', 'ansteigen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B2Lesson.adversativeClauses,
              question: 'Im Alter zu wenig Geld zum Leben haben: Das ist …',
              options: ['Ruhestand', 'Altersarmut', 'Lebenserwartung'],
              answer: 1,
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
              heading: 'Allein durch das Eis',
              body: 'Die Expedition sollte achtzig Tage dauern. Nach zwölf Tagen war der halbe Proviant weg, weil ein Eisbär nachts das Zelt besucht hatte. „Ich habe laut gesungen, bis er ging“, erzählt Katrin Moll. Aufgeben kam für sie trotzdem nie in Frage. Eine gute Vorbereitung sei wichtig, sagt sie, aber man müsse auch Angst überwinden können. Das Wetter konnte sie oft nur schwer abschätzen. Im Funkgerät hörte sie jeden Abend die Stimme ihrer Mutter. Das war ihr größter Trost. Eine Sanitäterin wartete am Ziel mit heißem Tee. Seit dieser Entdeckungsreise hält Moll Vorträge in Schulen. Lampenfieber hat sie dabei nie, sagt sie: „Kinder sind viel netter als Eisbären.“',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B2Lesson.unrealConsequence,
              statement: 'Der Eisbär fraß die Hälfte des Essens.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B2Lesson.futureTwo,
              statement: 'Moll wollte nach zwölf Tagen nach Hause.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B2Lesson.concessiveConditional,
              statement: 'Moll hörte unterwegs die Stimme ihrer Mutter.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B2Lesson.presentations,
              statement: 'Vor Schulklassen ist Moll sehr nervös.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Was die Leute wirklich essen',
              body: 'Für eine Umfrage wollte ein Verein 2000 Personen befragen. Das Diagramm zeigt das Ergebnis: Nur vier von zehn kochen jeden Tag selbst. Die Zunahme bei Fertigessen ist deutlich. Viele sagen, ihr Alltag sei zu hektisch. Außerdem achten wenige auf die Verpackung. Dort steht, welches Konservierungsmittel im Essen ist. Ein überraschendes Ergebnis: Jüngere kochen häufiger als ihre Eltern. „Das hat mit den vielen Kochvideos zu tun“, vermutet die Leiterin der Umfrage.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B2Lesson.citingSources,
              question: 'Was zeigt die Umfrage?',
              options: [
                'Weniger als die Hälfte kocht täglich.',
                'Alle kochen jeden Tag.',
                'Niemand kauft Fertigessen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B2Lesson.describingGraphs,
              question: 'Was wird immer mehr gekauft?',
              options: ['Kochbücher', 'frisches Gemüse', 'fertiges Essen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B2Lesson.modalParticles,
              question: 'Wer kocht öfter?',
              options: ['die Jüngeren', 'die Eltern', 'beide gleich oft'],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Zu viel des Guten',
              body: 'Unser Viertel war ruhig. Dann kam der Zuzug aus der Innenstadt, und mit ihm kamen Cafés, Fahrräder und Musik bis Mitternacht. Der Andrang auf jede freie Wohnung ist heute riesig, der Anstieg der Mieten auch. Ich gebe zu: Es ist schöner als früher. Aber wenn man reich sein muss, um hier zu leben, ist etwas falsch. Investieren ist gut, Nachsicht mit den alten Mietern ist besser. Wem Menschen egal sind, der sollte nicht vermieten. Mein Nachbar sagte sinngemäß: Der Lärm um Mitternacht ist eine Zumutung, aber Gleichgültigkeit macht eine Stadt kaputt, zumal eine so kleine. In der Straßenzeitung „Die Laterne“ habe ich dazu einen Leitartikel geschrieben. Die Redaktion bekam danach über hundert Briefe.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r8',
              lessonId: B2Lesson.causalClauses,
              question: 'Was hat sich im Viertel verändert?',
              options: [
                'Viele Cafés haben geschlossen.',
                'Niemand will mehr dort wohnen.',
                'Es ist lauter und teurer geworden.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: B2Lesson.konjunktivOnePresent,
              question: 'Was hat der Autor gemacht?',
              options: [
                'Er hat einen Artikel geschrieben.',
                'Er hat ein Café eröffnet.',
                'Er hat hundert Briefe verschickt.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: B2Lesson.generalizingRelative,
              question: 'Was wünscht er sich von Vermietern?',
              options: [
                'mehr Musik am Abend',
                'höhere Mieten',
                'mehr Verständnis für alte Mieter',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r11',
              lessonId: B2Lesson.adjectivesCases,
              question: 'Was findet der Autor schlimm?',
              options: [
                'wenn man Fahrrad fährt',
                'wenn einem die anderen egal sind',
                'wenn Häuser schön sind',
              ],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Einladung zur Diskussion',
              body: '„Lebenslang lernen: Pflicht oder Freude?“ Darüber sprechen am 9. Oktober um 19 Uhr vier Gäste im Rathaus. Die Verwaltung bittet um Anmeldung bis zum 1. Oktober. Nach der Erörterung kann man bei einem Glas Saft miteinander plaudern. Auch Fragen, die Ihnen vielleicht peinlich sind, sind willkommen: Man kann sie auf Zettel schreiben. Man kann sich entschließen, spät zu promovieren oder mit sechzig ein Handwerk zu lernen. Dafür gibt es Tipps, und man darf gleich einen Lernplan erstellen. Die Vereinigung „Neustart“ hat einen Infotisch zum Beitragssatz der Krankenversicherung im Studium.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r12',
              lessonId: B2Lesson.registerSummary,
              statement: 'Bei der Diskussion geht es um das Lernen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: B2Lesson.genitivePrepositionsTwo,
              statement: 'Man muss sich nicht anmelden.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: B2Lesson.nominalConditional,
              statement: 'Wer später im Leben studieren will, bekommt Rat.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: B2Lesson.shorteningCompounds,
              statement: 'Fragen darf man nur laut stellen.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Post von der Bank?',
              body: 'Sie haben eine E-Mail bekommen, in der Ihre Bank um Ihr Passwort bittet? Es ist sinnvoll, sie sofort zu löschen. Keine Bank fragt danach. Die Betrüger wollen Ihnen nur Angst machen. Wenn Sie etwas angeklickt haben, sollten Sie Ihr Passwort ändern und Ihre Karte sperren lassen. Und noch ein Tipp: Reden Sie darüber! Cybermobbing und Betrug im Netz haben eines gemeinsam: Wer schweigt, bleibt allein.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B2Lesson.opinionEssay,
              question: 'Was soll man mit der E-Mail machen?',
              options: [
                'das Passwort schicken',
                'Freunden weiterleiten',
                'nicht antworten und löschen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B2Lesson.conditionalClauses,
              question: 'Man hat etwas angeklickt. Was hilft?',
              options: [
                'die Karte sperren lassen',
                'den Computer verkaufen',
                'eine Woche warten',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B2Lesson.formalComplaintTwo,
              question: 'Was rät der Text am Ende?',
              options: [
                'niemandem etwas zu sagen',
                'mit anderen darüber zu sprechen',
                'das Internet nicht zu benutzen',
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
                ListeningLine('Und, wie war das Gespräch?'),
                ListeningLine(
                  'Gut! Gestern kam die Zusage. Ich fange im März an.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B2Lesson.reportedQuestions,
                question: 'Was ist passiert?',
                options: [
                  'Die Person hat die Stelle bekommen.',
                  'Die Person hat gekündigt.',
                  'Die Person wartet noch auf Antwort.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unsere Firma hatte ein schweres Jahr: Der Binnenmarkt war schwach, und der Verlust lag bei zwei Millionen Euro.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B2Lesson.nominalCausal,
                question: 'Wie war das Jahr für die Firma?',
                options: ['schlecht', 'normal', 'sehr gut'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wer hat Schuld an dem Unfall?'),
                ListeningLine(
                  'Der Fahrer. Er hat beim Fahren telefoniert. Das war fahrlässig.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B2Lesson.seinZu,
                question: 'Was hat der Fahrer falsch gemacht?',
                options: [
                  'Er hat geschlafen.',
                  'Er ist zu langsam gefahren.',
                  'Er hat telefoniert.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Warum kommt ihr so spät?'),
                ListeningLine(
                  'Tut uns leid! Sich verfahren ist hier ganz leicht. Alle Straßen sehen gleich aus.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B2Lesson.prefixesVerZerMiss,
                question: 'Warum sind die Gäste spät?',
                options: [
                  'Das Auto war kaputt.',
                  'Sie haben den Weg nicht gefunden.',
                  'Sie haben zu lange geschlafen.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie war euer Urlaub?'),
                ListeningLine(
                  'Sehr ereignisreich! Am ersten Tag habe ich meinen Pass verloren, am zweiten einen Zahn.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B2Lesson.adjectiveSuffixesTwo,
                question: 'Was hat die Person verloren?',
                options: [
                  'das Geld und die Schlüssel',
                  'den Pass und einen Zahn',
                  'nur den Pass',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ältere Autos neigen dazu, bei Kälte nicht zu starten. Lassen Sie Ihre Batterie vor dem Winter prüfen!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B2Lesson.verbsPrepTwo,
                question: 'Was soll man vor dem Winter tun?',
                options: [
                  'ein neues Auto kaufen',
                  'nur noch Bus fahren',
                  'die Batterie prüfen lassen',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Warum ist die Werkstatt geschlossen?'),
                ListeningLine(
                  'Wir wollen die Arbeit automatisieren und kaufen eine Maschine. Ich wollte schon letztes Jahr investieren, aber da fehlte das Geld.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B2Lesson.extendedParticipleOne,
                question: 'Was braucht die Werkstatt?',
                options: ['eine Maschine', 'mehr Kunden', 'einen Mechaniker'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Auf dem dritten Festwagen steht unser Bürgermeister und wirft Bonbons. Vorsicht, liebe Kinder!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B2Lesson.impersonalPassive,
                question: 'Wo ist der Bürgermeister?',
                options: ['auf einem Wagen', 'im Rathaus', 'auf einer Bühne'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Sind die Schuhe wirklich ihr Geld wert?'),
                ListeningLine(
                  'Ja, sie sind sehr langlebig. Meine trage ich seit neun Jahren.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B2Lesson.comparisons,
                question: 'Was ist gut an den Schuhen?',
                options: [
                  'Sie sind billig.',
                  'Man kann sie lange tragen.',
                  'Sie sind besonders leicht.',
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
                  'Die Zustellung Ihres Briefes dauert innerhalb der Stadt einen Tag, ins Ausland etwa eine Woche.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B2Lesson.receivePassive,
                statement: 'Ein Brief ins Ausland dauert länger.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Heute geht es im Museum um die Antike: Was aßen die Menschen vor zweitausend Jahren?',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B2Lesson.subjectivePast,
                statement: 'Im Museum geht es um das Essen von heute.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist etwas mit deiner Schwester?'),
                ListeningLine(
                  'Sie wollte etwas andeuten, aber dann kam Papa herein.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B2Lesson.reportedSubstitutes,
                statement: 'Die Schwester hat alles genau erklärt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du das Buch schon gelesen?'),
                ListeningLine(
                  'Nein, ich wollte es nur kurz durchblättern. Die Bilder sind schön, aber der Text ist langweilig.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B2Lesson.prefixesVariable,
                statement: 'Die Person hat nicht das ganze Buch gelesen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Würdest du mit einer Gruppe verreisen?'),
                ListeningLine(
                  'Niemals! Hemmungslos feiern und Lieder im Bus singen, das ist nichts für mich.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B2Lesson.negation,
                statement: 'Die Person reist gern in einer Gruppe.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mit dieser Idee wird die junge Forscherin viel Anerkennung finden.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B2Lesson.nounVerbTwo,
                statement: 'Die Idee der Forscherin ist gut.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ihr streitet ja immer noch!'),
                ListeningLine(
                  'Jeder wartet, dass der andere zuerst einlenkt.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B2Lesson.infinitivePerfectPassive,
                statement: 'Der Streit ist vorbei.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Am Anfang saßen alle stumm am Tisch. Aber Leos Witz konnte das Eis brechen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B2Lesson.idioms,
                statement: 'Nach Leos Witz war die Stimmung besser.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich verstehe deinen Opa kaum.'),
                ListeningLine(
                  'Er spricht eben Dialekt. Mit seiner Gestik erklärt er dir alles.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B2Lesson.modalParticles,
                statement: 'Der Opa spricht wie ein Nachrichtensprecher.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
