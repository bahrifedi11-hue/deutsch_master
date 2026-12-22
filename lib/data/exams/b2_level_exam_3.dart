import '../../models/exam.dart';
import 'b2_lesson_ids.dart';

/// الامتحان الشامل 3 لمستوى B2. محتوى أصلي، والأسماء والأماكن خيالية.
const b2LevelExam3 = LevelExam(
  id: 'b2-level-exam-3',
  levelCode: 'B2',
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
              lessonId: B2Lesson.temporalClauses,
              question: '___ ich ihn besuche, kocht er für mich. Das macht er jedes Mal.',
              options: ['Bis', 'Sooft', 'Bevor'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B2Lesson.causalClauses,
              question: 'Er kennt die Gegend gut, er ist ___ hier geboren.',
              options: ['denn', 'weil', 'nämlich'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B2Lesson.concessiveConnectors,
              question: 'Die Werbung ist irreführend. ___ glauben ihr viele.',
              options: ['Deshalb', 'Dennoch', 'Nämlich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B2Lesson.lassenSich,
              question: 'Der Fehler in der Steuerung ist ___. Man kann ihn leicht reparieren.',
              options: ['beheben', 'behoben', 'behebbar'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B2Lesson.konjunktivOnePresent,
              question:
                  'Der Redakteur sagt, die Auflage ___ letztes Jahr gestiegen.',
              options: ['sei', 'habe', 'würde'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B2Lesson.reportedQuestions,
              question:
                  'Sie fragte, ob ich meinen Werdegang kurz beschreiben ___.',
              options: ['kannst', 'könne', 'gekonnt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B2Lesson.futureTwo,
              question: 'Bis Freitag ___ ich den Zeitplan geschrieben haben.',
              options: ['werde', 'bin', 'würden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B2Lesson.nominalCausal,
              question:
                  '___ die Kaufkraft ansteigt, geht es den Geschäften gut.',
              options: ['Weil', 'Wegen', 'Trotz'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B2Lesson.nominalConditional,
              question: '___ aller Warnungen ging er bei Sturm segeln.',
              options: ['Obwohl', 'Infolge', 'Ungeachtet'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B2Lesson.nounVerbTwo,
              question: 'Ich möchte ___ Ihr Schreiben vom 3. Mai Bezug nehmen.',
              options: ['auf', 'an', 'über'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B2Lesson.generalizingRelative,
              question: '___ alles wortwörtlich übersetzt, macht Fehler.',
              options: ['Wer', 'Wem', 'Wen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B2Lesson.prefixesBeEntEr,
              question: 'Bitte ___ Sie Ihre Meinung mit zwei Beispielen.',
              options: ['gründen', 'begründet', 'begründen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B2Lesson.reflexiveDative,
              question: 'Mein Erinnerungsvermögen ist gut. Ich kann ___ alle Namen merken.',
              options: ['mich', 'mir', 'mein'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B2Lesson.habenZuBrauchen,
              question: 'Das Feuer ist schon aus. Die Einsatzkräfte ___ nicht mehr zu kommen.',
              options: ['müssen', 'sollen', 'brauchen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B2Lesson.comparisons,
              question:
                  '___, wie das Wetter wird, essen wir drinnen oder draußen.',
              options: ['Umso', 'So wie', 'Je nachdem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B2Lesson.afterField,
              question: 'Sie singt besser ___ ihr Lehrer.',
              options: ['als', 'wie', 'so'],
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
              question: 'Eine Krankheit, die viele Jahre dauert, ist …',
              options: ['feierlich', 'chronisch', 'abstrakt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B2Lesson.unrealConsequence,
              question:
                  'Schnee, der plötzlich vom Berg ins Tal fällt, ist eine …',
              options: ['Lawine', 'Schlucht', 'Strömung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B2Lesson.functionsOfEs,
              question:
                  'Aus dem Berg kommen Feuer und Rauch. Der Berg ist ein …',
              options: ['Orkan', 'Hagel', 'Vulkan'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B2Lesson.adjectiveSuffixesTwo,
              question: 'Kein Tag ist wie der andere. Meine Arbeit ist …',
              options: ['fehlerhaft', 'abwechslungsreich', 'reiselustig'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B2Lesson.modalClauses,
              question: 'Trockener Reis wird jahrelang nicht schlecht. Er ist lange …',
              options: ['steuerbar', 'haltbar', 'vermeidbar'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B2Lesson.idioms,
              question: '„Willst du mich auf den Arm nehmen?“ heißt:',
              options: [
                'Willst du mich tragen?',
                'Machst du Spaß mit mir?',
                'Tut dir der Arm weh?',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B2Lesson.infinitivePerfectPassive,
              question: 'Wer nach einem Streit nicht mehr böse ist, kann dem anderen …',
              options: ['verzeihen', 'misslingen', 'leugnen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B2Lesson.nounsFromAdjectives,
              question: 'Wie viele Zentimeter misst der Schrank von links nach rechts? Man fragt nach der …',
              options: ['Tiefe', 'Höhe', 'Breite'],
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
              heading: 'Der Professor mit dem Koffer',
              body: 'Im Hotel „Seeblick“ war er bekannt: ein gebildeter Herr mit Brille, der von seiner Promotion über alte Karten erzählte und jeden mit Namen grüßte. Er bezahlte nie sofort. „Mein Verlag überweist das“, sagte er. Auf solche Männer kann jeder hereinfallen, meint die Direktorin heute. Als sie Geld verlangte, begann er zu leugnen, dass er überhaupt dort gewohnt habe. In seinem Koffer lagen nur Zeitungen. Gefragt, wer er wirklich sei, machte er eine müde Geste. Zu einer Anklage kam es nicht. Später stellte sich heraus: Er war Koch. Sein letztes Essen im Hotel, so sagt man, habe er selbst gekocht. Es sei ausgezeichnet gewesen.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B2Lesson.subjectiveSollenWollen,
              statement: 'Der Mann bezahlte seine Rechnungen immer gleich.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B2Lesson.konjunktivOnePast,
              statement: 'Er wollte nicht zugeben, dass er Gast im Hotel war.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B2Lesson.asIf,
              statement: 'Im Koffer waren keine Kleider.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B2Lesson.reportedSubstitutes,
              statement: 'In Wirklichkeit war er Professor.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Ein Tag ohne Ziel',
              body: 'Früher hatte ich für alles eine Liste. Heute fehlt mir manchmal der Schirm, aber nie die Gelassenheit. Der Grund ist mein Hund Bruno. Er will spazieren gehen, wenn die Dämmerung kommt, egal, was ich plane. Beim Joggen im Park gerate ich außer Atem, er nicht. Da bin ich fast neidisch. „Laufen ist kein Wettbewerb“, sagt meine Nachbarin, die mit neunzig noch rüstig ist und jeden Tag ihre Runde macht. Seitdem gehen wir zu dritt. Wir reden wenig. Ich war sehr gerührt, als sie neulich sagte: „Ihr zwei seid mein bester Termin.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B2Lesson.adversativeClauses,
              question: 'Was erfährt man über die Nachbarin?',
              options: [
                'Sie hat einen Hund.',
                'Sie ist alt, aber fit.',
                'Sie joggt schneller als alle.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B2Lesson.adjectivesCases,
              question: 'Wie reagierte die Person auf den Satz der Nachbarin?',
              options: [
                'Sie war beleidigt.',
                'Sie lachte laut.',
                'Sie freute sich sehr.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B2Lesson.concessiveConditional,
              question: 'Was hat der Hund verändert?',
              options: [
                'Die Person plant jetzt mehr.',
                'Das Leben der Person ist ruhiger.',
                'Die Person geht nicht mehr raus.',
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
              heading: 'Mehr Platz für alle',
              body: 'Die Stadt Grünau plant eine große Investition: Der alte Bahnhof soll ein Kulturhaus werden. Der Aufsichtsrat der Bahn hat schon zugestimmt. Es gibt aber auch Kritik. Eine Gruppe von Eltern fragt, warum das Geld nicht in Schulen fließt. Der Bürgermeister zeigt eine Statistik: Schon jetzt gibt die Stadt jeden dritten Euro für Bildung aus. Die Abnahme der Besucher macht ihm Sorgen: „Wir dürfen die Innenstadt nicht veröden lassen“, sagt er. Ein Abkommen zwischen Stadt und Bahn wird im Herbst unterschrieben. Danach können die Bürger ein Jahr lang Ideen für das Haus vorschlagen. Die Architektin, die sie dann prüft, ist namhaft. Als Ergänzung ist ein Café geplant. Wer helfen will, kann dem Verein „Gleis 1“ beitreten.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B2Lesson.extendedParticipleOne,
              statement: 'Aus dem Bahnhof soll ein Haus für Kultur werden.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B2Lesson.apposition,
              statement: 'Alle Bürger sind mit dem Plan zufrieden.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B2Lesson.describingGraphs,
              statement: 'Ein Drittel des Geldes geht heute an die Bildung.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B2Lesson.shorteningCompounds,
              statement: 'Das Abkommen ist schon unterschrieben.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Achtung, Kleingedrucktes!',
              body: 'Sie fliegen in den Urlaub und möchten Ihre Ausrüstung zum Tauchen mitnehmen? Achten Sie bei Koffern auf Langlebigkeit, und lesen Sie genau, was im Vertrag steht. Für teure Geräte müssen Fluglinien oft nicht haften. Bei Schäden gilt: Machen Sie noch am Flughafen Fotos und schreiben Sie innerhalb von sieben Tagen einen Beschwerdebrief. Je genauer, desto besser. Manchmal bietet die Fluglinie nur einen Gutschein an. Das ist unzumutbar, wenn Sie sofort Ersatz brauchen. Dann hilft eine Beratungsstelle. Für den Antragsteller ist das kostenlos.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B2Lesson.conditionalClauses,
              question: 'Was sagt der Text über teure Geräte?',
              options: [
                'Oft bezahlt die Fluglinie nichts.',
                'Man darf sie nicht mitnehmen.',
                'Sie sind immer versichert.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B2Lesson.formalComplaintTwo,
              question: 'Was soll man am Flughafen tun?',
              options: [
                'neue Geräte kaufen',
                'die Schäden fotografieren',
                'einen Gutschein verlangen',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B2Lesson.genitivePrepositionsTwo,
              question: 'Was kostet die Beratung?',
              options: ['sieben Euro', 'einen Gutschein', 'nichts'],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Wie wir morgen lernen',
              body: 'Schüler sollen sich im Unterricht nicht nur Zahlen merken, sondern Fragen stellen. Das ist die Hypothese von Professorin Lange. In ihrem Buch will sie erörtern, wie das gehen könnte. „Es ist leicht, einen Text zu lesen. Schwer ist es, ihn mit eigenen Worten zu erklären“, sagt sie. Die Übersetzung des Buches kommt im Mai. Auch Lehrer müssen sich fortbilden, meint sie, am besten gemeinsam.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r15',
              lessonId: B2Lesson.citingSources,
              question: 'Was ist für Frau Lange wichtig?',
              options: [
                'dass Schüler Fragen stellen',
                'dass Schüler viele Zahlen lernen',
                'dass Lehrer strenger sind',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r16',
              lessonId: B2Lesson.opinionEssay,
              question: 'Was findet sie schwierig?',
              options: [
                'etwas selbst zu erklären',
                'einen Text zu lesen',
                'ein Buch zu kaufen',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B2Lesson.registerSummary,
              question: 'Was sollen Lehrer tun?',
              options: [
                'weniger arbeiten',
                'Bücher übersetzen',
                'weiterlernen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B2Lesson.prefixesVariable,
              question: 'Was kommt im Mai?',
              options: [
                'das Buch in einer anderen Sprache',
                'ein neuer Film',
                'eine zweite Professorin',
              ],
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
                  'Prüfen Sie jedes Seil mit großer Sorgfalt. Ihr Leben hängt daran.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B2Lesson.seinZu,
                question: 'Wie soll man die Seile prüfen?',
                options: [
                  'möglichst schnell',
                  'nur einmal im Jahr',
                  'sehr genau',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist der Kurier schon da gewesen?'),
                ListeningLine(
                  'Ja, aber wir mussten noch Porto bezahlen: drei Euro.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B2Lesson.receivePassive,
                question: 'Was musste man bezahlen?',
                options: ['dreizehn Euro', 'gar nichts', 'drei Euro'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie war es gestern in der Altstadt?'),
                ListeningLine(
                  'Zu viel Trubel für mich! Aber die Stimmung war ausgelassen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B2Lesson.impersonalPassive,
                question: 'Wie war die Stimmung?',
                options: ['traurig', 'sehr fröhlich', 'langweilig'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Ausstellung zeigt den Herrscher einmal anders: als Vater, der Briefe an seine Kinder schreibt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B2Lesson.subjectivePast,
                question: 'Was sieht man in der Ausstellung?',
                options: [
                  'nur seine Kriege',
                  'die private Seite eines Herrschers',
                  'Briefe der Kinder an ihn',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In meiner alten Firma wollte mich niemand befördern. Also wurde ich Gründer.',
                ),
                ListeningLine(
                  'Dann ist es ja gut, dass du heute dein eigener Chef bist!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B2Lesson.nominalTemporal,
                question: 'Was macht der Mann heute beruflich?',
                options: [
                  'Er hat eine eigene Firma.',
                  'Er sucht eine Stelle.',
                  'Er ist im Ruhestand.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Alle nennen es ein Meisterwerk. Ich sehe nur einen blauen Punkt.',
                ),
                ListeningLine(
                  'Ich auch. Aber es ist ein sehr schöner blauer Punkt.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B2Lesson.extendedParticipleTwo,
                question: 'Worüber sprechen die beiden?',
                options: ['über ein Bild', 'über ein Kleid', 'über den Himmel'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Das macht 48 Euro.'),
                ListeningLine(
                  'Moment, da müssen Sie sich verrechnen. Zwei Kaffee und ein Kuchen?',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B2Lesson.prefixesVerZerMiss,
                question: 'Was meint der Gast?',
                options: [
                  'Der Kaffee war kalt.',
                  'Der Kuchen fehlt.',
                  'Die Summe stimmt nicht.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Verstehst du die Mundart hier?'),
                ListeningLine(
                  'Nur wenig. Aber das Geplauder auf dem Markt klingt schön.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B2Lesson.modalParticles,
                question: 'Was versteht die Person kaum?',
                options: [
                  'wie die Leute hier sprechen',
                  'die Schilder am Markt',
                  'das Radio',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Leider muss ich Ihnen eine Absage schicken. Die Stelle ist schon besetzt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B2Lesson.reportedQuestions,
                question: 'Was erfährt man?',
                options: [
                  'Man darf morgen anfangen.',
                  'Man bekommt die Stelle nicht.',
                  'Man muss einen Test machen.',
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
                ListeningLine('Woran liegt der Lärm?'),
                ListeningLine(
                  'Man kann ihn auf die Baustelle nebenan zurückführen. Mit dem Auto muss man sie umfahren.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B2Lesson.verbsPrepTwo,
                statement: 'Der Lärm kommt von einer Baustelle.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei uns gibt es keine feste Rollenverteilung. Wer Zeit hat, kocht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B2Lesson.middleField,
                statement: 'In dieser Familie kocht immer die Mutter.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Über Geld spricht man bei uns nicht. Das ist ein Tabu. Der Anstand verlangt es, sagt meine Mutter.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B2Lesson.negation,
                statement:
                    'Geld ist in der Familie ein normales Gesprächsthema.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Am Anfang war da noch ein Groll. Mein Anruf bei ihr hat mich viel Überwindung gekostet, aber jetzt sind wir wieder Freundinnen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B2Lesson.infinitivePerfectPassive,
                statement: 'Die beiden verstehen sich wieder.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Glaubst du, dass wir gewinnen?'),
                ListeningLine(
                  'Ich bin nicht pessimistisch, aber gegen dieses Team wird es schwer.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B2Lesson.foreignSuffixes,
                statement: 'Die Person ist sicher, dass sie gewinnen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Opa machte nach der Schule Zivildienst in einem Krankenhaus. Dort gab es ein Fußballteam: Ärzte gegen Patienten. Dieser Wettbewerb war nie ganz fair.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B2Lesson.afterField,
                statement: 'In Opas Krankenhaus wurde Fußball gespielt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Eine Zuhörerin fragt, ein Zuhörer antwortet, und der Redner schweigt?',
                ),
                ListeningLine(
                  'Ja, das nennt man ein gutes Gespräch!',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B2Lesson.presentations,
                statement: 'Der Redner spricht die ganze Zeit.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Seit dem Theaterkurs lebt mein Sohn auf Wolke sieben und hat mehr Selbstbewusstsein. Eine kleine Andeutung reicht, und er singt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B2Lesson.asIf,
                statement: 'Der Sohn ist sicherer geworden.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Niemand sagte etwas, als sie ein Mädchen mobben wollten. Nur Emil stand auf und setzte sich zu ihr.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B2Lesson.opinionEssay,
                statement: 'Emil half dem Mädchen.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
