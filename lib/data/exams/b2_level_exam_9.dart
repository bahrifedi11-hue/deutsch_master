import '../../models/exam.dart';
import 'b2_lesson_ids.dart';

/// الامتحان الشامل 9 لمستوى B2. محتوى أصلي، والأسماء والأماكن خيالية.
const b2LevelExam9 = LevelExam(
  id: 'b2-level-exam-9',
  levelCode: 'B2',
  number: 9,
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
              question: 'Diese Sitzung war Zeitverschwendung. ___ sie zu Ende war, gingen alle schnell weg.',
              options: ['Sobald', 'Bis', 'Bevor'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B2Lesson.concessiveConnectors,
              question:
                  'Werbung kann uns beeinflussen, ___ merken wir es oft nicht.',
              options: ['denn', 'sondern', 'allerdings'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B2Lesson.seinZu,
              question:
                  'Zur Unfallverhütung ist jeder Schaden unverzüglich ___.',
              options: ['gemeldet', 'melden', 'zu melden'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B2Lesson.lassenSich,
              question: 'Der Akku ist austauschbar, das heißt, er ___ sich leicht wechseln.',
              options: ['kann', 'lässt', 'ist'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B2Lesson.reportedSubstitutes,
              question: 'Sie sagte, man ___ sie nicht missverstehen.',
              options: ['sollen', 'gesollt', 'solle'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B2Lesson.asIf,
              question: 'Er lächelte, ___ er gar nicht traurig wäre.',
              options: ['als ob', 'damit', 'weil'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B2Lesson.nominalTemporal,
              question:
                  '___ ihrer Ernennung zur Direktorin feierte sie mit allen.',
              options: ['Nachdem', 'Nach', 'Als'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B2Lesson.genitivePrepositionsTwo,
              question: 'Das Konzert findet ___ kranker Kinder statt.',
              options: ['mangels', 'anstelle', 'zugunsten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B2Lesson.extendedParticipleOne,
              question: 'Die durch die Wohnungsnot ___ Verdrängung macht vielen Angst.',
              options: ['verursachte', 'verursachende', 'verursacht'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B2Lesson.apposition,
              question: 'Ich habe es mit Herrn Pohl, ___ Leiter des Museums, besprochen.',
              options: ['dem', 'der', 'den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B2Lesson.adjectivesCases,
              question: 'Viele alte Menschen sind ___ Hilfe angewiesen.',
              options: ['an', 'auf', 'für'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B2Lesson.verbsPrepTwo,
              question: 'Über viel Geld kann ich leider nicht ___.',
              options: ['fügen', 'verfügen', 'einfügen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B2Lesson.negation,
              question: 'Das ist keinesfalls normal. Ich habe so etwas noch ___ gesehen.',
              options: ['niemand', 'kein', 'nie'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B2Lesson.habenZuBrauchen,
              question: 'Der Katastrophenschutz ___ die Menschen zu warnen.',
              options: ['hat', 'ist', 'muss'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B2Lesson.concessiveConditional,
              question: '___ ihr auch macht, haltet zusammen!',
              options: ['Dass', 'Was', 'Ob'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B2Lesson.modalClauses,
              question: 'Man kann den Rücken entlasten, ___ man oft aufsteht.',
              options: ['ohne dass', 'indem', 'bevor'],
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
              lessonId: B2Lesson.conditionalClauses,
              question: 'Diese Versicherung zahlt, wenn man bei anderen etwas kaputt macht. Es ist die …',
              options: [
                'Vorsorgeuntersuchung',
                'Haftpflichtversicherung',
                'Regelstudienzeit',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B2Lesson.lassenSich,
              question: 'Einen Fehler oder einen Schaden wegmachen: Das heißt, ihn zu …',
              options: ['beheben', 'überspielen', 'diagnostizieren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B2Lesson.adversativeClauses,
              question: 'Wie alt werden die Menschen im Durchschnitt? Man fragt nach der …',
              options: ['Umlaufbahn', 'Nachfrage', 'Lebenserwartung'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B2Lesson.prefixesVerZerMiss,
              question: 'Die Lage wird schlechter. Sie wird sich also …',
              options: ['verschlechtern', 'verdoppeln', 'versöhnen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B2Lesson.functionsOfEs,
              question:
                  'Es ist heiß, und die Luft ist feucht. Das Wetter ist …',
              options: ['schwül', 'feierlich', 'umstritten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B2Lesson.subjectivePast,
              question: 'Dort liegt ein Toter unter der Erde. Es ist ein …',
              options: ['Wurf', 'Förderer', 'Grab'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B2Lesson.afterField,
              question: 'Er verdient sein Geld mit Tennis. Er ist …',
              options: ['Pauschaltourist', 'Profisportler', 'Hochstapler'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B2Lesson.idioms,
              question: '„Du musst Tomaten auf den Augen haben!“ sagt man, wenn jemand …',
              options: [
                'etwas nicht sieht.',
                'zu viel isst.',
                'schlecht kocht.',
              ],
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
              heading: 'Die Bäuerin und der Botschafter',
              body: 'Eigentlich wollte der Botschafter nur nach dem Weg fragen. Sein Auto stand im Schlamm, und es fiel Hagel. Bäuerin Grete Moser zog ihn mit dem Traktor heraus und setzte ihm eine Suppe vor. „Er hat drei Teller gegessen und nicht nach den Zutaten gefragt“, erzählt sie. Ein Jahr später bekam sie eine Einladung in die Hauptstadt. Dort trug sie ihre Gummistiefel, denn sie kam direkt vom Feld. Die beste Umgangsform, meint sie, sei Ehrlichkeit. Heute schreiben sie einander zu Weihnachten. Für den Hof hat sie über die Europäische Union Geld bekommen. „Damit hatte er aber nichts zu tun“, betont sie. „Das habe ich ganz allein beantragt.“',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B2Lesson.reflexiveDative,
              statement: 'Die beiden haben noch immer Kontakt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B2Lesson.shorteningCompounds,
              statement: 'Der Botschafter hat ihr das Geld besorgt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B2Lesson.comparisons,
              statement: 'Moser ging in schicken Schuhen in die Hauptstadt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B2Lesson.extendedParticipleTwo,
              statement: 'Dem Botschafter hat die Suppe geschmeckt.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Mein Leben als Tisch',
              body: 'Der Schauspieler Kai Lorenz spielt in seinem neuen Stück einen Tisch. Zwei Stunden bewegt er sich nicht. „Dafür braucht man Konzentration und Durchhaltevermögen“, sagt er. Die Aussage klingt wie ein Witz, ist aber ernst gemeint. Stilistisch ist das Stück einfach, aber umstritten: Die einen loben seine Kreativität, die anderen gehen nach zehn Minuten. Eine Zuschauerin wollte Kritik üben und legte ihm einen Zettel auf den Rücken: „Als Stuhl waren Sie besser.“ Den Zettel hat er behalten, und ein Museum möchte ihn ausstellen. Am Ende gibt es übrigens eine Überraschung, doch die verrät er nicht. Nur so viel: „Achten Sie auf die Lampe.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B2Lesson.konjunktivOnePast,
              question: 'Was ist an der Rolle schwer?',
              options: [
                'sich viel Text zu merken',
                'laut zu singen',
                'sich lange nicht zu bewegen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B2Lesson.nounVerbTwo,
              question: 'Was stand auf dem Zettel?',
              options: ['eine Kritik', 'eine Einladung', 'eine Telefonnummer'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B2Lesson.foreignSuffixes,
              question: 'Wie fanden die Zuschauer das Stück?',
              options: [
                'Alle waren begeistert.',
                'Alle gingen sofort weg.',
                'Sie waren verschiedener Meinung.',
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
              heading: 'Satt, aber nicht gesund',
              body: 'Wer viel isst, ist noch lange nicht gut ernährt. Ärzte sprechen auch in reichen Ländern von Mangelernährung. Besonders oft betrifft sie ältere Menschen, die allein leben. „Für mich allein kochen? Dazu fehlt mir die Motivation“, sagt Herr Adam, 79. Fertiggerichte haben einen Vorteil: Sie sind schnell warm. Aber oft steckt darin mehr als ein Zusatzstoff, und der Suchtfaktor von Zucker ist hoch. In seinem Haus gibt es nun jeden Donnerstag einen gemeinsamen Mittagstisch. Der Eintopf ist gut, das Preis-Leistungs-Verhältnis auch: Jeder zahlt zwei Euro. Und der Lernerfolg? „Ich kann jetzt Linsen“, sagt Herr Adam stolz.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B2Lesson.causalClauses,
              statement: 'Nur in armen Ländern essen Menschen nicht gesund.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B2Lesson.receivePassive,
              statement: 'Herr Adam kocht gern für sich allein.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B2Lesson.registerSummary,
              statement: 'Herr Adam kann heute ein Gericht mehr kochen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B2Lesson.opinionEssay,
              statement:
                  'Einmal in der Woche essen die Leute im Haus zusammen.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Was darf ein Preis kosten?',
              body: 'Sie haben angeblich ein Auto gewonnen, sollen aber zuerst 300 Euro bezahlen? Das ist eine Täuschung. Überweisen Sie nichts, und äußern Sie sich am Telefon nicht zu Ihrem Konto. Wer das Kleingedruckte liest, sieht oft: Es gibt gar keinen Preis. Haben Sie schon bezahlt, sollten Sie rechtliche Schritte prüfen lassen. Einen Überblick über Beratungsstellen finden Sie auf der Rückseite. Und bitte schämen Sie sich nicht: Das passiert auch klugen Leuten.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B2Lesson.subjectiveSollenWollen,
              question: 'Was soll man mit dem Geld machen?',
              options: [
                'es sofort bezahlen',
                'es in ein Auto stecken',
                'es nicht überweisen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B2Lesson.presentations,
              question: 'Was steht auf der Rückseite?',
              options: [
                'wer gewonnen hat',
                'wo man Hilfe bekommt',
                'wie man bezahlt',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B2Lesson.formalComplaintTwo,
              question: 'Was sagt der Text über die Opfer?',
              options: [
                'Sie sind selbst schuld.',
                'Es kann jedem passieren.',
                'Sie bekommen immer alles zurück.',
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
              heading: 'Festival ohne Strom',
              body: 'Seit 2015 gibt es auf der Insel Lenn ein Festival, bei dem nichts elektrisch ist. Keine Lautsprecher, kein Licht, kein Kaffee aus der Maschine. Der Applaus klingt feierlich wie in einer Kirche. Eingeladen sind nur Leute, die ihr Zelt selbst tragen können. Die Besucherzahl könnte sich verdoppeln, aber das will niemand. „Mehr Menschen, mehr Müll“, sagt die Leiterin.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r15',
              lessonId: B2Lesson.impersonalPassive,
              question: 'Was ist an dem Festival besonders?',
              options: [
                'Es gibt keinen Strom.',
                'Es gibt keine Musik.',
                'Es gibt kein Essen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r16',
              lessonId: B2Lesson.describingGraphs,
              question: 'Was will die Leiterin nicht?',
              options: [
                'dass man Kaffee trinkt',
                'dass mehr Leute kommen',
                'dass man im Zelt schläft',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B2Lesson.adjectiveSuffixesTwo,
              question: 'Was müssen die Besucher können?',
              options: ['ihr Zelt tragen', 'laut singen', 'ein Boot fahren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B2Lesson.nounsFromAdjectives,
              question: 'Was braucht dort niemand?',
              options: ['ein Zelt', 'eine Steckdose', 'Applaus'],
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
                ListeningLine('Arbeiten Sie gern im Team?'),
                ListeningLine(
                  'Ja, aber ich kann auch eigenständig arbeiten. Mein letzter Chef war drei Jahre im Ausland. Meine Zuverlässigkeit hat er am Telefon gelobt.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B2Lesson.reportedQuestions,
                question: 'Was kann die Person?',
                options: ['gut kochen', 'Sprachen lernen', 'allein arbeiten'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Wissenschaftlerin schläft im Zelt neben den Vögeln, damit sie um vier Uhr ihren Gesang aufnehmen kann.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B2Lesson.citingSources,
                question: 'Warum schläft sie im Zelt?',
                options: [
                  'Sie arbeitet früh am Morgen.',
                  'Sie hat keine Wohnung.',
                  'Sie macht Urlaub.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Du bist so zielstrebig!'),
                ListeningLine(
                  'Nein, ich habe nur Angst vor meiner Chefin. Sie will jede Idee sofort umsetzen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B2Lesson.futureTwo,
                question: 'Warum arbeitet die Person so schnell?',
                options: [
                  'wegen des Geldes',
                  'wegen der Chefin',
                  'aus Langeweile',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zum Glück fanden die Retter das Zelt noch in der Nacht. Bis zum Morgen hätten die drei dort erfrieren können.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B2Lesson.unrealConsequence,
                question: 'Was war die Gefahr?',
                options: ['der Hunger', 'das Feuer', 'die Kälte'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Regelstudienzeit beträgt sechs Semester. Ich bin im elften. Man soll ja nichts übertreiben.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B2Lesson.nominalConditional,
                question: 'Was sagt der Student?',
                options: [
                  'Er ist sehr schnell.',
                  'Er hat das Studium abgebrochen.',
                  'Er studiert länger als normal.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  '„Übermut tut selten gut“, sagte Oma und klebte ein Pflaster auf mein Knie.',
                ),
                ListeningLine(
                  'Eine alte Redensart! Sie hatte recht.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B2Lesson.generalizingRelative,
                question: 'Was ist wahrscheinlich passiert?',
                options: [
                  'Das Kind war krank.',
                  'Oma hat sich verletzt.',
                  'Das Kind ist gefallen.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mir fehlt das Wort. Es ist rund, man kann es umschreiben als „Teller mit Loch“.',
                ),
                ListeningLine('Ach, du meinst ein Sieb!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B2Lesson.prefixesVariable,
                question: 'Was sucht die Person?',
                options: ['einen Teller', 'einen Topf', 'ein Wort'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Beide Eltern haben das Sorgerecht. Wegen Wohnungsmangel leben sie noch unter einem Dach. Vor dem Gesetz sind sie gleichgestellt.',
                ),
                ListeningLine('Und wer bekommt den Hund?', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B2Lesson.middleField,
                question: 'Was ist noch offen?',
                options: [
                  'wo der Hund lebt',
                  'wo die Kinder lernen',
                  'wer das Haus kauft',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Und nun das Wichtigste: Zwischen Bahn und Lokführern gibt es eine Einigung. Morgen fahren alle Züge.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B2Lesson.konjunktivOnePresent,
                question: 'Was ist morgen?',
                options: [
                  'Es gibt keinen Streik.',
                  'Es fährt kein Zug.',
                  'Die Bahn wird teurer.',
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
                ListeningLine('Du sagst „August“ falsch.'),
                ListeningLine(
                  'Beim Monat liegt die Betonung hinten, beim Namen vorn. Mein Onkel heißt August.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B2Lesson.modalParticles,
                statement: 'Der Onkel heißt wie ein Monat.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Nachfrage ist so groß, dass wir jetzt auch nachts Brot backen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B2Lesson.nominalCausal,
                statement: 'Das Brot verkauft sich gut.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Arzt konnte nichts diagnostizieren. Er meinte, ich solle weniger arbeiten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B2Lesson.passiveAllTenses,
                statement: 'Der Arzt hat eine schwere Krankheit gefunden.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Als Wiedergutmachung hat er mein Fahrrad geputzt. Jetzt erkenne ich es nicht mehr!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B2Lesson.infinitivePerfectPassive,
                statement: 'Das Fahrrad war vorher schmutzig.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei der Ausgrabung haben wir drei Wochen lang nur Steine gefunden. Am letzten Tag kam dann der Goldring.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B2Lesson.prefixesBeEntEr,
                statement: 'Am Ende fand die Gruppe etwas Wertvolles.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich wollte das Rad versichern, aber der Preis war höher als der Preis des Rades.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B2Lesson.conditionalClauses,
                statement: 'Die Versicherung war sehr billig.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Spiel war fair, bis der Hund auf das Feld lief und den Ball fraß.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B2Lesson.afterField,
                statement: 'Ein Hund störte das Spiel.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Film ist lang, aber der Roman ist lesenswert. Ich habe ihn in einer Nacht gelesen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B2Lesson.idioms,
                statement: 'Die Person empfiehlt den Roman nicht.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Seit der Leinwand im Wohnzimmer gehen wir nie mehr ins Kino. Leider kommen jetzt alle Nachbarn zu uns.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B2Lesson.extendedParticipleOne,
                statement: 'Die Familie geht oft ins Kino.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
