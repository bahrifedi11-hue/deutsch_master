import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 10 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam10 = LevelExam(
  id: 'b1-level-exam-10',
  levelCode: 'B1',
  number: 10,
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
              question:
                  'Auf dem ehemaligen Schulhof ___ damals zwei große Bäume.',
              options: ['standen', 'gestanden', 'stehten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.genitive,
              question: '___ Schlüssel liegt hier auf dem Tisch? – Das ist Pauls Schlüssel.',
              options: ['Wem', 'Wer', 'Wessen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.passivePast,
              question: 'Der Fall ist noch nicht aufgeklärt ___.',
              options: ['worden', 'geworden', 'werden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.obwohl,
              question:
                  'Er will den Lauf durchhalten, ___ er Schmerzen im Knie hat.',
              options: ['trotzdem', 'obwohl', 'damit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.ohneStatt,
              question: 'Wir sollten weniger kaufen, ___ ständig über den Konsum zu reden.',
              options: ['statt', 'damit', 'um'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.consequence,
              question: 'Es war sehr neblig, ___ man kaum die Straße sah.',
              options: ['indem', 'sodass', 'damit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Nach dem langen Streit wollten sie sich versöhnen und baten einander ___ Verzeihung.',
              options: ['um', 'für', 'an'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.daWoCompounds,
              question:
                  'Hast du die E-Mail gesehen? Ich warte seit gestern ___.',
              options: ['worauf', 'darauf', 'dafür'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Die Gruppe ist stolz ___ ihre erste Spendenaktion.',
              options: ['für', 'mit', 'auf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.nounVerb,
              question: 'Wer regelmäßig übt, wird schnell Fortschritte ___.',
              options: ['nehmen', 'machen', 'bringen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.relativePrepositions,
              question: 'Der Drucker, ___ dem ich mein Handy verbinden will, ist aus.',
              options: ['für', 'an', 'mit'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Das ist das Schönste, ___ ich am Landleben kenne.',
              options: ['was', 'wo', 'welche'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.adjectiveFormation,
              question: 'Wer seinen Job verliert, ist zuerst oft ___.',
              options: ['hilfbar', 'hilflos', 'unhilf'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.compounds,
              question: 'Die Abgaswerte stimmen nicht. ___ Messen gab es einen Fehler.',
              options: ['Beim', 'Im', 'Vom'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.arguments,
              question: 'Einerseits will er abnehmen, andererseits ___ er jeden Tag Torte.',
              options: ['er isst', 'isst', 'essen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Weil ihr eine wichtige Kompetenz fehlte, ___ sie einen Kurs.',
              options: ['machte', 'gemacht', 'sie machte'],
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
              lessonId: B1Lesson.timeClauses,
              question:
                  'In einem neuen Land langsam ein Zuhause finden heißt: …',
              options: ['sich verspäten', 'sich beschweren', 'sich einleben'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Ein altes Gebäude, das für die Geschichte wichtig ist, ist …',
              options: ['historisch', 'sättigend', 'launisch'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'In seinem Zimmer findet man nichts, alles liegt auf dem Boden. Er ist …',
              options: ['aufmerksam', 'chaotisch', 'pünktlich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.statePassive,
              question: 'Womit macht man eine zerbrochene Tasse wieder ganz?',
              options: ['mit Kleber', 'mit einer Säge', 'mit Seife'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.nounFormation,
              question: 'Sie akzeptiert, dass andere Menschen anders leben. Sie ist …',
              options: ['eitel', 'nachtragend', 'tolerant'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.wishes,
              question: 'Viel Geld aus einem Glücksspiel ist ein …',
              options: ['Lottogewinn', 'Mindestlohn', 'Stipendium'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.pastSubjunctive,
              question:
                  'Er hat etwas Böses getan, und es tut ihm leid. Er zeigt …',
              options: ['Applaus', 'Treue', 'Reue'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.passivePresent,
              question: 'Was bedeutet „die Fertigung der Autoteile“?',
              options: [
                'die Teile reparieren',
                'die Teile herstellen',
                'die Teile verkaufen',
              ],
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
              heading: 'Meine besten Freunde',
              body: 'Ich bin eher zurückhaltend, aber meine Freunde sind ganz anders. Lisa ist gesellig und chaotisch: Sie kennt die halbe Stadt, aber ihren Schlüssel findet sie nie. Im Café will sie mit jedem flirten. Ben ist bescheiden, obwohl er viel kann. Er arbeitet im Altenheim, weil er sich engagieren möchte. Letztes Jahr war er völlig am Ende; es war die Überforderung. Zum Glück konnte er sich erholen. Und dann ist da noch Omar. Er ist humorvoll, warmherzig und nur ein bisschen eitel. Als er neu hier war, konnte er sich schlecht zurechtfinden. Wir haben ihm geholfen, sich einzuleben und sich nicht nur anzupassen. Heute ist er der Tapferste von uns: Er hat gerade eine eigene Firma gegründet!',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.adjectiveEndings,
              statement: 'Lisa ist sehr ordentlich.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.adjectivesPrep,
              statement: 'Ben tut etwas für alte Menschen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.advice,
              statement:
                  'Ben geht es heute noch genauso schlecht wie letztes Jahr.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Unwetter im Süden',
              body: 'Ein schweres Unwetter hat am Sonntag den Süden getroffen. In Bergheim zerstörte der Sturm das Dach eines historischen Gebäudes. Auf der nassen Straße konnten viele Fahrer nicht mehr bremsen; mehrere Autos sind zusammengestoßen. Elf Fahrzeuge musste man abschleppen. Wegen des Ausfalls der Signale war eine Weiterfahrt der Züge bis zum Abend nicht möglich; überall kam es zu Verzögerungen. In der Nacht wollten Unbekannte das Chaos nutzen und in zwei Geschäfte einbrechen, aber eine Anwohnerin rief die Polizei. Sie muss nun ermitteln, wer die Täter waren. Die Stadt bittet alle, heute auf das Auto zu verzichten und den Nahverkehr zu benutzen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r4',
              lessonId: B1Lesson.genitivePrepositions,
              question: 'Warum konnten die Züge nicht weiterfahren?',
              options: [
                'Die Signale funktionierten nicht.',
                'Die Züge waren voll.',
                'Die Lokführer waren krank.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r5',
              lessonId: B1Lesson.pastPerfect,
              question: 'Was passierte auf der Straße?',
              options: [
                'Ein Baum fiel auf ein Haus.',
                'Mehrere Autos hatten einen Unfall.',
                'Alle Autos hielten rechtzeitig.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Was ging in Bergheim kaputt?',
              options: [
                'das Dach eines alten Hauses',
                'der Bahnhof',
                'eine Brücke',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.passivePast,
              question: 'Warum hatten die Diebe keinen Erfolg?',
              options: [
                'Der Sturm war zu stark.',
                'Eine Frau rief die Polizei.',
                'Die Geschäfte waren leer.',
              ],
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
              heading: 'Kochen mit Freude',
              body: 'Sie möchten gesünder essen und keine Fertiggerichte mehr kaufen? In unserem Kurs lernen Sie, ausgewogene Gerichte zuzubereiten. Sie brauchen nur Lust und eine Schürze. Wir zeigen Ihnen, wie man Kräuter hackt, welches Gewürz zu Fisch passt und warum der Schneebesen nicht in die beschichtete Pfanne gehört. Unsere Küche ist frisch renoviert. Nach dem Kurs können Sie Ihre Fotos auf unsere Seite hochladen. Und weil man beim Kochen lange steht, zeigt Ihnen Trainerin Jo am Ende Übungen, damit sich Rücken und Beine dehnen. Der Kurs dauert vier Abende und kostet 80 Euro.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B1Lesson.participles,
              statement: 'Im Kurs wird auch über Gewürze gesprochen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B1Lesson.jeDesto,
              statement: 'Im Kurs kocht man vor allem Fertiggerichte.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B1Lesson.statePassive,
              statement: 'Die Küche muss noch renoviert werden.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Vom Dorf in die Großstadt',
              body: 'Der Historiker Aron Fels wird bald ein Buch über die Einwanderung in unsere Stadt veröffentlichen. Er selbst ist auf einem Bauernhof groß geworden. „Ich mochte das Landleben, aber mit zwanzig wollte ich weg. Ich mag es multikulturell und städtisch. Auch die Anonymität gefällt mir: Niemand fragt, warum ich um zwei Uhr nachts nach Hause komme.“ Zwei Jahre musste er pendeln, dann fand er eine Wohnung. Sein Mentor an der Universität war für ihn ein beeindruckender Wegbegleiter. „Er hat mir gezeigt, dass man jeden Mitmenschen respektieren muss“, sagt Fels. „Das bewundere ich bis heute.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r11',
              lessonId: B1Lesson.pastMixed,
              question: 'Was macht Aron Fels bald?',
              options: [
                'Er kauft einen Bauernhof.',
                'Er geht in Rente.',
                'Sein Buch erscheint.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r12',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Was gefällt ihm in der Großstadt?',
              options: [
                'dass ihn nicht jeder kennt',
                'dass er viele Tiere sieht',
                'dass es dort still ist',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Worüber schreibt er?',
              options: [
                'über Tiere auf dem Land',
                'über das Wetter',
                'über Menschen, die in die Stadt gekommen sind',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B1Lesson.relativeDative,
              question: 'Wer war für ihn sehr wichtig?',
              options: ['sein Nachbar', 'sein Mentor', 'seine Tante'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Ihre Bewerbung',
              body: 'Sehr geehrter Herr Amari,\nvielen Dank für Ihre Bewerbung um einen Ausbildungsplatz in unserer Firma. Wir bauen Anlagen für erneuerbare Energie, die ohne Öl und Gas arbeiten. Ihre Noten in Mathematik haben uns überzeugt. Bevor wir einen Vertrag abschließen können, möchten wir Sie gern kennenlernen. Bitte kommen Sie am 4. Mai um 9 Uhr zu uns. Sie schreiben, dass Sie sich auch an der Hochschule einschreiben möchten. Das ist kein Problem, darüber können wir sprechen. Wichtig: In der Werkstatt muss man Schuhe aus Leder tragen, sonst ist das ein Verstoß gegen unsere Regeln.\nMit freundlichen Grüßen\nDr. Ina Kolb',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r15',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Worum hat sich Herr Amari beworben?',
              options: [
                'um eine Wohnung',
                'um ein Stipendium',
                'um einen Ausbildungsplatz',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.purpose,
              question: 'Was möchte Herr Amari außerdem?',
              options: [
                'studieren',
                'ins Ausland gehen',
                'in der Schule bleiben',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.passiveModal,
              question: 'Was ist in der Werkstatt Pflicht?',
              options: ['eine Brille', 'ein Helm', 'Schuhe aus Leder'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.textConnectors,
              question: 'Warum schreibt Frau Kolb?',
              options: [
                'Sie beschwert sich.',
                'Sie lädt Herrn Amari zu einem Gespräch ein.',
                'Sie lehnt die Bewerbung ab.',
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
                ListeningLine('Warum weint der Drache in dem Buch?'),
                ListeningLine('Weil niemand mit ihm spielen will.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastIrregular,
                question: 'Was ist das Problem des Drachen?',
                options: ['Er ist allein.', 'Er hat Hunger.', 'Er ist krank.'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Besitzen Sie ein Auto?'),
                ListeningLine(
                  'Nein, aber ich kann das von meiner Schwester nehmen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.genitive,
                question: 'Wem gehört das Auto?',
                options: ['einem Freund', 'der Person selbst', 'der Schwester'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Neffe ist jetzt Soldat. Seine Mutter macht sich Sorgen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.nDeclension,
                question: 'Wer macht sich Sorgen?',
                options: ['der Neffe', 'die Mutter', 'der Vater'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wohin mit dem alten Sofa?'),
                ListeningLine(
                  'Ruf beim Sperrmüll an, die kommen kostenlos.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.passiveProcesses,
                question: 'Was soll die Person tun?',
                options: [
                  'das Sofa verbrennen',
                  'das Sofa verkaufen',
                  'anrufen',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Möchtest du lieber ins Kino oder ins Theater?'),
                ListeningLine(
                  'Weder noch, ich bleibe heute zu Hause.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.twoPartConnectors,
                question: 'Was macht die zweite Person heute?',
                options: [
                  'Sie bleibt zu Hause.',
                  'Sie geht ins Theater.',
                  'Sie geht ins Kino.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hattest du wieder einen Albtraum?'),
                ListeningLine(
                  'Ja, ich bin im Traum von einem Dach gefallen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.verbsPrepDat,
                question: 'Was ist passiert?',
                options: [
                  'Die Person ist vom Dach gefallen.',
                  'Die Person hat schlecht geträumt.',
                  'Die Person konnte nicht einschlafen.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bitte haben Sie Verständnis dafür, dass wir heute früher schließen. Wir müssen Verständnis haben, sagt auch der Chef, denn zwei Kollegen sind krank.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.nounVerb,
                question: 'Warum schließt das Geschäft früher?',
                options: [
                  'Zwei Kollegen sind krank.',
                  'Der Chef macht Urlaub.',
                  'Es ist Feiertag.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wovon handelt der Krimi?'),
                ListeningLine(
                  'Von einer Köchin, deren Mann plötzlich verschwindet.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.relativeGenitive,
                question: 'Wer verschwindet im Krimi?',
                options: ['ein Detektiv', 'der Mann der Köchin', 'die Köchin'],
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
                  'Alte Handys gehören nicht in den Restmüll, denn in ihnen stecken wertvolle Rohstoffe.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h9',
                lessonId: B1Lesson.passiveProcesses,
                statement: 'Alte Handys darf man in den Restmüll werfen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Gedicht, das du mir geschickt hast, habe ich sofort auswendig gelernt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B1Lesson.relativeGenitive,
                statement: 'Der Person gefällt das Gedicht.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wenn es nicht so heiß wäre, würde ich joggen gehen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B1Lesson.unrealConditions,
                statement: 'Die Person geht jetzt joggen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Paket ist nicht da. Es wird wohl erst morgen kommen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B1Lesson.assumptions,
                statement: 'Das Paket kommt wahrscheinlich morgen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'An dieser Geschichte muss man zweifeln. Er kann nicht an zwei Orten gleichzeitig gewesen sein.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B1Lesson.assumptions,
                statement: 'Die Person glaubt die Geschichte.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Du brauchst das Baby nicht zu wecken, die Windel ist noch trocken.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.infinitive,
                statement: 'Man soll das Baby wecken.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich höre die Kinder lachen. Sie haben bestimmt Spaß.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.infinitive,
                statement: 'Den Kindern geht es gut.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Am Freitag arbeite ich von zu Hause, dann bin ich nur per E-Mail erreichbar.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.adjectiveFormation,
                statement: 'Am Freitag kann man die Person nicht anrufen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Deine Argumente sind gut, aber sie überzeugen mich nicht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.arguments,
                statement: 'Die Person hat ihre Meinung geändert.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Kollegin fragt, ob Sie am Montag Zeit haben.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.reportedSpeech,
                statement: 'Die Kollegin möchte wissen, ob Montag passt.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
