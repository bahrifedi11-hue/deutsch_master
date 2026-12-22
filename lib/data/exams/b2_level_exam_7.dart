import '../../models/exam.dart';
import 'b2_lesson_ids.dart';

/// الامتحان الشامل 7 لمستوى B2. محتوى أصلي، والأسماء والأماكن خيالية.
const b2LevelExam7 = LevelExam(
  id: 'b2-level-exam-7',
  levelCode: 'B2',
  number: 7,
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
              question:
                  '___ des Winters blieb die Hütte dauerhaft geschlossen.',
              options: ['Während', 'Bevor', 'Sobald'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B2Lesson.concessiveConnectors,
              question: 'Der Werbespot ist lustig. ___ kauft kaum jemand das Produkt.',
              options: ['Deshalb', 'Dennoch', 'Obwohl'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B2Lesson.conditionalClauses,
              question: 'Wir feiern draußen, ___, dass es nicht regnet.',
              options: ['vorausgesetzt', 'es sei denn', 'außer wenn'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B2Lesson.impersonalPassive,
              question: 'Auf dem Fest wurde bis zum Morgen ___.',
              options: ['tanzen', 'tanzend', 'getanzt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B2Lesson.receivePassive,
              question: 'Beim Kundendienst ___ sie das kaputte Gerät ersetzt.',
              options: ['wurde', 'war', 'bekam'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B2Lesson.reportedQuestions,
              question: 'Der Chef fragte, ___ ich schon einmal Probearbeit gemacht hätte.',
              options: ['dass', 'ob', 'wenn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B2Lesson.subjectiveSollenWollen,
              question: 'Der Betrüger ___ Arzt gewesen sein. Das sagte er selbst, um sich Vertrauen zu erschleichen.',
              options: ['kann', 'muss', 'will'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B2Lesson.futureTwo,
              question: 'In zehn Jahren ___ wir das alles vergessen haben.',
              options: ['werden', 'haben', 'sind'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B2Lesson.nominalTemporal,
              question:
                  '___ Amtsantritt der neuen Ministerin änderte sich vieles.',
              options: ['Nach dem', 'Nachdem', 'Nach den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B2Lesson.extendedParticipleOne,
              question: 'Die lange ___ Sanierung beginnt im Mai. Jeder Anwohner bekam einen Brief.',
              options: ['fordernde', 'gefordert', 'geforderte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B2Lesson.adjectivesCases,
              question: 'Alle waren empört ___ die hohen Preise.',
              options: ['auf', 'über', 'mit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B2Lesson.prefixesVerZerMiss,
              question: 'Ich habe den Satz falsch gelesen und alles ___.',
              options: ['zerstanden', 'entstanden', 'missverstanden'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B2Lesson.reflexiveDative,
              question: 'Man kann sich weigern, aber hilft das? Ich weigere ___ jedenfalls nicht.',
              options: ['mir', 'mich', 'sich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B2Lesson.negation,
              question: 'Ich habe ___ gesagt, dass das unangebracht ist, sondern nur, dass es mich stört.',
              options: ['nicht', 'kein', 'nichts'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B2Lesson.habenZuBrauchen,
              question: 'Früher ___ junge Männer wegen der Wehrpflicht zur Armee zu gehen.',
              options: ['waren', 'hatten', 'mussten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B2Lesson.modalClauses,
              question:
                  'Das Eis war ___ dünn, dass niemand darauf gehen durfte.',
              options: ['derart', 'sehr', 'zu'],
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
              question: 'Auch wenn man nur ambulant operiert wird, schläft man manchmal tief und spürt nichts. Das macht die …',
              options: ['Narkose', 'Reaktion', 'Dämmerung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B2Lesson.lassenSich,
              question: 'Eine Nachricht so schreiben, dass Fremde sie nicht lesen können: Das heißt, sie zu …',
              options: ['übertreiben', 'verschlüsseln', 'beherzigen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B2Lesson.nominalConditional,
              question: 'Ein Fach, das man zusätzlich zum Hauptfach studiert, ist ein …',
              options: ['Studienabschluss', 'Nebenfach', 'Wortlaut'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B2Lesson.prefixesVerZerMiss,
              question: 'Etwas einfacher machen: Das heißt, es zu …',
              options: ['koordinieren', 'auswerten', 'vereinfachen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B2Lesson.comparisons,
              question: 'In dieser Stadt sind die Mieten noch nicht zu hoch. Sie sind …',
              options: ['erschwinglich', 'hartnäckig', 'gewissenhaft'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B2Lesson.nounsFromAdjectives,
              question: 'Eine Frau, die ins Weltall fliegt, ist eine …',
              options: ['Dolmetscherin', 'Astronautin', 'Staatsanwältin'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B2Lesson.adjectiveSuffixesTwo,
              question:
                  'Zu viele Besucher auf einmal an einem Ort: Das nennt man …',
              options: ['Arbeitsschutz', 'Teamgeist', 'Massentourismus'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B2Lesson.idioms,
              question: 'Man bespricht etwas „unter vier Augen“. Das heißt: Man bespricht es …',
              options: ['mit vier Personen.', 'nur zu zweit.', 'ohne Licht.'],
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
              heading: 'Fünf Kinder, drei Nachnamen',
              body: 'Bei Familie Brandt-Oduya klingelt sonntags fünfmal der Wecker, denn jedes Kind steht zu einer anderen Zeit auf. In der Patchworkfamilie leben zwei Kinder von ihm, zwei von ihr und seit April die kleine Mina. Einen Generationenkonflikt gibt es hier jeden Tag dreimal. „Die Vereinbarkeit von Beruf und Familie ist für uns kein Wort, sondern ein Kalender an der Wand“, sagt Vater Femi. Streit gibt es auch, aber einmal in der Woche sitzen alle am Tisch. In dieser Gesprächsrunde darf jeder etwas zur Sprache bringen, und niemand darf lachen. Zuletzt ging es um die Frage, wer den Hund ausführt. Man musste lange verhandeln. Jetzt geht er mit allen, jeden Tag mit einem anderen.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B2Lesson.middleField,
              statement:
                  'In der Familie leben auch Kinder aus früheren Beziehungen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B2Lesson.reportedSubstitutes,
              statement: 'Am Sonntag stehen alle gleichzeitig auf.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B2Lesson.nounVerbTwo,
              statement:
                  'Einmal in der Woche spricht die ganze Familie miteinander.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B2Lesson.functionsOfEs,
              statement: 'Mit dem Hund geht immer dasselbe Kind.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Was die Katze im Netz verdient',
              body: 'Kann ein Hund lügen? Haben Tauben Humor? In einer neuen Studie geht es um die Intelligenz von Tieren. Zwei Jahre brauchte die Autorin, um alle Antworten auswerten zu können. Die Forscher der Zukunft, scherzt sie, würden über uns vor allem aus Katzenvideos lernen. Ihre These: Wir halten Tiere für klug, wenn sie uns ähnlich sind. Im Durchschnitt nannten die Befragten den Affen zuerst, die Krähe erst auf Platz sieben. Dabei löst sie Aufgaben, an denen Kinder scheitern. Glaubwürdig wird die Arbeit durch zwölf Jahre Beobachtung. Und wie sollte man Tiere halten? „Artgerecht“, sagt sie, „und das heißt oft: gar nicht.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B2Lesson.citingSources,
              question: 'Welches Tier nannten die Leute zuerst?',
              options: ['die Krähe', 'die Katze', 'den Affen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B2Lesson.opinionEssay,
              question: 'Was denkt die Autorin?',
              options: [
                'Wir finden Tiere klug, die uns ähnlich sind.',
                'Kinder sind klüger als alle Tiere.',
                'Tauben haben viel Humor.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B2Lesson.describingGraphs,
              question: 'Wie lange hat sie Tiere beobachtet?',
              options: ['sieben Jahre', 'zwölf Jahre', 'einen Sommer'],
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
              heading: 'Hinweise für Besucher der Werkstatt',
              body: 'Willkommen! Bitte lesen Sie diese Regeln zum Arbeitsschutz. Unsere Werkstatt repariert, was andere wegwerfen, denn wir wollen keine Wegwerfgesellschaft. Tragen Sie immer einen Helm. Essen und Trinken sind nur in der Kantine erlaubt. Bei jeder Zuwiderhandlung müssen wir Sie leider bitten, das Gelände zu verlassen. Fotos sind erlaubt, aber fragen Sie bitte vorher die Personen im Bild. Die Führung dauert neunzig Minuten. Anlässlich unseres Geburtstags ist sie heute kostenlos. Der Einlass kann nur mit Ausweis erfolgen. Einen Vordruck für Ihre Kritik oder Ihr Lob finden Sie am Ausgang. Klatsch über Kollegen hören Sie bei uns nicht. Unsere Abteilung „Neue Ideen“ zeigt Ihnen zum Schluss, was sie gerade baut: einen Rollstuhl, der Treppen steigen kann. Wir finden ihn sehr innovativ.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B2Lesson.seinZu,
              statement: 'In der ganzen Werkstatt darf man essen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B2Lesson.formalComplaintTwo,
              statement: 'Heute muss man für die Führung bezahlen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B2Lesson.genitivePrepositionsTwo,
              statement: 'Man kann seine Meinung aufschreiben.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B2Lesson.presentations,
              statement: 'Am Ende sieht man einen besonderen Rollstuhl.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Das Schiff im Feld',
              body: 'Als Bauer Krüger im Herbst sein Feld bearbeitete, stieß er auf Holz. Heute weiß man: Es ist ein Schiff, 900 Jahre alt. „Früher war hier ein See“, erklärt der Archäologe Jonas Wick. Die Bergung dauerte drei Monate, denn das Holz durfte nicht trocken werden. Über den Untergang des Schiffes weiß man wenig. Niemand konnte das schlechte Wetter vorhersagen, und vielleicht war das Schiff zu schwer, denn man fand über tausend Töpfe. Die Entstehung des Museums, das nun gebaut wird, verfolgt Krüger mit Freude: „Man hat mich für das Feld entschädigt. Und ich bin Ehrengast bei der Eröffnung.“ Nur eines wundert ihn: „Tausend Töpfe, aber kein einziger Löffel!“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B2Lesson.subjectivePast,
              question: 'Was fand der Bauer?',
              options: ['einen See', 'ein altes Haus', 'ein altes Schiff'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B2Lesson.unrealConsequence,
              question: 'Warum dauerte es so lange, das Schiff herauszuholen?',
              options: [
                'Es regnete drei Monate lang.',
                'Der Bauer war dagegen.',
                'Das Holz musste nass bleiben.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B2Lesson.prefixesBeEntEr,
              question: 'Was passiert jetzt?',
              options: [
                'Man baut ein Museum.',
                'Man baut einen neuen See.',
                'Man verkauft die Töpfe.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r15',
              lessonId: B2Lesson.apposition,
              question: 'Wie geht es dem Bauern damit?',
              options: [
                'Er ist enttäuscht.',
                'Er freut sich.',
                'Er will mehr Geld.',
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
              heading: 'Lernen mit Bildern',
              body: 'Der erste König hieß Otto? Dann stell dir ein Auto vor! So eine Eselsbrücke hilft beim Lernen. Unser Kurs „Kopf in Schwung“ zeigt zwanzig Methoden, mit denen Sie Texte schneller verstehen und wiedergeben können. Eine klare Gliederung macht jeden Text leichter. Auch die Allgemeinbildung wird besser, denn alle Beispiele kommen aus Geschichte, Kunst und Natur.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B2Lesson.nounsFromAdjectives,
              question: 'Für wen ist der Kurs?',
              options: [
                'für Autofahrer',
                'für Könige',
                'für alle, die besser lernen wollen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B2Lesson.registerSummary,
              question: 'Woher kommen die Beispiele?',
              options: [
                'nur aus der Technik',
                'aus verschiedenen Themen',
                'aus dem Alltag der Teilnehmer',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B2Lesson.foreignSuffixes,
              question: 'Was lernt man noch dabei?',
              options: [
                'etwas über Geschichte und Kunst',
                'Auto zu fahren',
                'Bilder zu malen',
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
                ListeningLine('Warum zieht ihr weg?'),
                ListeningLine(
                  'Die Infrastruktur ist zu schlecht. Kein Bus, kein Arzt, kein Internet.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B2Lesson.causalClauses,
                question: 'Was fehlt dem Ort?',
                options: [
                  'nur ein Kino',
                  'ruhige Straßen',
                  'fast alles Wichtige',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher dachte ich, die Kluft zwischen meinem Vater und mir sei riesig. Heute trage ich die gleichen Socken wie er.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B2Lesson.adversativeClauses,
                question: 'Was hat sich verändert?',
                options: [
                  'Der Sohn sieht den Vater nie mehr.',
                  'Der Vater kauft keine Socken mehr.',
                  'Der Sohn ist dem Vater ähnlicher geworden.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Staatsanwältin fragte dreimal nach der Uhrzeit. Der Zeuge antwortete dreimal: „Ich habe keine Uhr.“',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B2Lesson.konjunktivOnePast,
                question: 'Was sagt der Zeuge?',
                options: [
                  'Er weiß nicht, wie spät es war.',
                  'Er kam zu spät.',
                  'Er hat eine Uhr gestohlen.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Laden war immer voll, aber wirtschaftlich war er eine Katastrophe. Die Gäste haben nur Wasser bestellt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B2Lesson.nominalCausal,
                question: 'Warum verdiente der Laden wenig?',
                options: [
                  'Es kamen keine Gäste.',
                  'Die Gäste gaben kaum Geld aus.',
                  'Die Miete war zu hoch.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Vor dem Rathaus steht jetzt eine Skulptur aus einer privaten Sammlung.',
                ),
                ListeningLine(
                  'Ach, das ist Kunst? Ich habe mein Fahrrad daran angeschlossen!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B2Lesson.extendedParticipleTwo,
                question: 'Was hat die Person gemacht?',
                options: [
                  'Sie hat ein Fahrrad gekauft.',
                  'Sie hat etwas gestohlen.',
                  'Sie hat ihr Rad an ein Kunstwerk gestellt.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Seit einem Jahr kann ich auf Zucker verzichten.',
                ),
                ListeningLine('Und auf Schokolade?', voice: 1),
                ListeningLine('Fragen Sie etwas anderes!'),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B2Lesson.verbsPrepTwo,
                question: 'Was fällt der Person schwer?',
                options: [
                  'auf Salz zu achten',
                  'keine Schokolade zu essen',
                  'Fragen zu stellen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Dolmetscherin schwieg plötzlich. Der genaue Wortlaut des Witzes, sagte sie, sei nicht übersetzbar.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B2Lesson.prefixesVariable,
                question: 'Was konnte die Frau nicht übersetzen?',
                options: ['einen Witz', 'einen Brief', 'ein Lied'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Woher kommt Ihr Akzent?'),
                ListeningLine(
                  'Aus Innsbruck. Aber meine Kinder sagen, ich spreche wie im Fernsehen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B2Lesson.modalParticles,
                question: 'Woher kommt die Person?',
                options: ['aus Innsbruck', 'aus Hamburg', 'aus Brüssel'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Dank der Freizügigkeit konnte meine Tochter nach dem Studium einfach nach Lissabon ziehen, ohne ein Visum.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B2Lesson.shorteningCompounds,
                question: 'Was brauchte die Tochter nicht?',
                options: ['ein Visum', 'eine Wohnung', 'ein Studium'],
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
                  'In meinem Beruf muss man alles zweimal prüfen: Wasser, Luft und den Grad der Verschmutzung. Eine Messung ist keine Messung, sagt mein Chef immer.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B2Lesson.konjunktivOnePresent,
                statement: 'In diesem Beruf reicht es, einmal zu messen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Gefällt dir das Geschenk wirklich?'),
                ListeningLine('Ja, sehr!', voice: 1),
                ListeningLine(
                  'Du musst nicht lügen. Wer sich verstellen will, darf nicht rot werden!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B2Lesson.asIf,
                statement:
                    'Der Person gefällt das Geschenk wahrscheinlich nicht.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Opa sagte immer: „Rede weniger, hör mehr zu.“ Ich versuche, das zu beherzigen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B2Lesson.generalizingRelative,
                statement: 'Die Person findet den Rat gut.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir haben verloren, aber der Teamgeist war großartig. Alle haben bis zur letzten Minute gekämpft.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B2Lesson.afterField,
                statement: 'Die Mannschaft hat früh aufgegeben.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er hat jeden Tag gewissenhaft die Blumen gegossen. Leider waren sie aus Plastik.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B2Lesson.infinitivePerfectPassive,
                statement: 'Die Blumen waren nicht echt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach dem dritten Versuch wollte ich aufhören. Zum Glück gab es viel Ermutigung von meinen Freunden.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B2Lesson.concessiveConditional,
                statement: 'Die Freunde haben der Person Mut gemacht.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Fragen zur Belastbarkeit beantworte ich gern: Ich habe drei kleine Kinder und einen Hund.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B2Lesson.reportedQuestions,
                statement: 'Die Person hat keine Kinder.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In dem Vertrag steht eine Klausel, dass ich das Rad nicht im Regen fahren darf.',
                ),
                ListeningLine('Dann kauf es nicht!', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B2Lesson.conditionalClauses,
                statement: 'Der zweite Sprecher rät vom Kauf ab.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In unserem Dorf wird das Brauchtum noch gepflegt: Im Januar laufen alle rückwärts um die Kirche.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B2Lesson.impersonalPassive,
                statement: 'Das Dorf hat eine besondere Tradition.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
