import '../../models/exam.dart';
import 'c1_lesson_ids.dart';

/// الامتحان الشامل 7 لمستوى C1. محتوى أصلي، والأسماء والأماكن خيالية.
const c1LevelExam7 = LevelExam(
  id: 'c1-level-exam-7',
  levelCode: 'C1',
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
              lessonId: C1Lesson.insofarClauses,
              question: 'Er ist nur ___ schuld, als er die Tür nicht abgeschlossen hat.',
              options: ['insofern', 'inwiefern', 'sofern'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: C1Lesson.restrictiveConnectors,
              question: 'Wir können heute fahren, ___, der Zug ist pünktlich.',
              options: ['bezugnehmend', 'vorausgesetzt', 'ungeachtet'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: C1Lesson.zeroConditionalInversion,
              question: '___ euch auf eurer Reise immer gute Freunde begegnen!',
              options: ['Mögen', 'Möge', 'Mochten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: C1Lesson.textConnectors,
              question: 'Der Weg war lang und steil. ___ kamen alle gut gelaunt oben an.',
              options: ['Mithin', 'Sodass', 'Gleichwohl'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: C1Lesson.reportedSpeechMixed,
              question: 'Die Nachbarn sagten, sie ___ nichts gehört.',
              options: ['habe', 'seien', 'hätten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: C1Lesson.hedging,
              question:
                  'Er ist, ___ man so will, der heimliche Chef der Firma.',
              options: ['dass', 'wenn', 'ob'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: C1Lesson.nominalStyleComplex,
              question: 'Für ___ der Räume danken wir der Gemeinde.',
              options: [
                'bereitgestellt',
                'der Bereitstellung',
                'die Bereitstellung',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: '___ Paragraf 5 ist das Parken hier verboten.',
              options: ['Gemäß', 'Mangels', 'Binnen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: C1Lesson.multiPartAttributes,
              question: 'Der seit Monaten in der Garage ___ Wagen springt nicht mehr an.',
              options: ['stehende', 'gestandene', 'stehend'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Sie war den ganzen Tag nicht erreichbar, ___ ich mir Sorgen machte.',
              options: ['was', 'woran', 'weshalb'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: C1Lesson.rareRelatives,
              question:
                  'Die Leute, ___ Haus verkauft wurde, wohnen jetzt bei uns.',
              options: ['denen', 'deren', 'dessen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: C1Lesson.appositionComplex,
              question: 'Er zeigte uns den Garten, ___ ganzen Stolz.',
              options: ['seinem', 'sein', 'seinen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: C1Lesson.wordOrderEmphasis,
              question: '___ ich dir noch sagen wollte: Morgen kommt Oma.',
              options: ['Das', 'Was', 'Dass'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: C1Lesson.ellipsis,
              question: 'Der Haupt- und der ___ sind heute geschlossen.',
              options: ['Nebeneingang', 'Neben', 'Eingangs'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: C1Lesson.punctuation,
              question: 'Sie kam zu mir, ___ sich zu entschuldigen.',
              options: ['damit', 'um', 'ohne dass'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: C1Lesson.particlesAdvanced,
              question: 'Du hast ___ nicht etwa meinen Kuchen gegessen?',
              options: ['doch', 'denn', 'ruhig'],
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
              lessonId: C1Lesson.functionalVerbAdvanced,
              question: 'Er sagt, er habe das nie getan. Er will die Tat …',
              options: [
                'in Abrede stellen.',
                'sich zanken.',
                'aus der Haut fahren.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: C1Lesson.idiomsAdvanced,
              question: 'Mit einem Satz genau das Richtige sagen: Das heißt …',
              options: [
                'jemandem reinen Wein einschenken',
                'den Nagel auf den Kopf treffen',
                'sich reimen',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: C1Lesson.austrianSwissGerman,
              question: '„Zum Morgenessen gab es Erdäpfel“, erzählt ein Schweizer aus Wien. Was hat er gegessen?',
              options: ['Tomaten', 'Kartoffeln', 'Aprikosen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: C1Lesson.synonymsNuance,
              question: 'Sehr laut schreien, zum Beispiel vor Wut: Das heißt …',
              options: ['vermitteln', 'duften', 'brüllen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: C1Lesson.verbPrefixNuance,
              question: 'Die Schmerzen werden langsam schwächer. Bald sollten sie ganz …',
              options: ['abklingen.', 'herausragen.', 'duften.'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: C1Lesson.quotingSources,
              question: 'Wer fremde Texte als eigene ausgibt, begeht ein …',
              options: ['Äquivalent', 'Plagiat', 'Feuilleton'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: C1Lesson.creativeWriting,
              question:
                  'Es riecht feucht und alt, wie in einem Keller. Es riecht …',
              options: ['architektonisch', 'loyal', 'modrig'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: C1Lesson.filmTheatreReview,
              question: 'Der Film dauert vier Stunden, und fast nichts passiert. Er ist …',
              options: ['verständlich', 'langatmig', 'verwurzelt'],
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
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Die Kellertür',
              body: 'Beim Umbau einer Schule in Wiesenbrück fanden Arbeiter hinter einer Mauer einen Raum, den niemand kannte. Darin lagen Gitarren, Hefte und die handgeschriebene Partitur eines Liedes. Heute weiß man: In den Zeiten, als das Land geteilt war, traf sich hier eine Musikgruppe, deren Lieder verboten waren. Ihre Sängerin, eine Pionierin der Bewegung, lebt noch. „Unsere Formulierungen waren vorsichtig“, erzählt sie, „jede Metapher verstand das Publikum sofort.“ Die Restaurierung des Raumes dauert bis Herbst. Danach soll daraus eine kleine Gedenkstätte werden, keine prächtige, sondern eine, in der man auch Musik machen darf. „Zur Aufarbeitung gehört auch die Freude“, sagt die alte Dame, „sonst hört niemand zu.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r1',
              lessonId: C1Lesson.multiPartAttributes,
              question: 'Wie wurde der Raum entdeckt?',
              options: [
                'durch einen alten Plan',
                'durch einen Hinweis der Sängerin',
                'bei Bauarbeiten',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r2',
              lessonId: C1Lesson.pastTensesNarrative,
              question: 'Warum traf sich die Gruppe heimlich?',
              options: [
                'Ihre Musik war nicht erlaubt.',
                'Sie hatte keine Instrumente.',
                'Sie wollte nicht gestört werden.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r3',
              lessonId: C1Lesson.literaryAnalysis,
              question: 'Wie sagten die Musiker ihre Meinung?',
              options: ['in langen Reden', 'in Bildern', 'gar nicht'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r4',
              lessonId: C1Lesson.konjunktivOneWish,
              question: 'Was wünscht sich die Sängerin?',
              options: [
                'Der Raum soll geschlossen bleiben.',
                'Es soll dort ganz still sein.',
                'Man soll sich dort auch freuen können.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Wer versteht das Meer?',
              body: 'Seit dem Sommer liegt das Schiff „Aurora“ im Hafen von Nordersiel. Darauf arbeitet ein Team, das Fische zählt. Klingt langweilig? Keineswegs. Die Biologen befürchten nämlich, dass sich das Meer einem Kipppunkt nähert: Danach könnte sich eine ganze Gattung von Fischen nicht mehr erholen. Um das zu analysieren, haben sie eine Datenbank mit zwei Millionen Bildern angelegt. Bezahlt wird das Projekt durch Drittmittel. Der Forschungsstand ist bisher dünn. „Wir wissen mehr über den Mond als über das Meer vor unserer Tür“, sagt die Leiterin Dörte Hansen. Für den Ernstfall sei die Küste nicht gewappnet. Die Politik solle ihre Fischerei reformieren, bevor es zu spät sei.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r5',
              lessonId: C1Lesson.definingClassifying,
              statement: 'Das Team interessiert sich für Fische.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r6',
              lessonId: C1Lesson.causeEffectScience,
              statement:
                  'Dörte Hansen hält die Lage des Meeres für ungefährlich.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r7',
              lessonId: C1Lesson.academicStyle,
              statement: 'Über dieses Meer ist schon fast alles bekannt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r8',
              lessonId: C1Lesson.numbersDataLanguage,
              statement: 'Die Forscher haben sehr viele Bilder gesammelt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: C1Lesson.educationScienceSystem,
              statement: 'Das Geld für das Projekt kommt von außen.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Zwischen zwei Stühlen',
              body: 'Wenn Diplomatie einen Namen hätte, hieße sie vielleicht Amina Berger. Seit zwölf Jahren versucht sie zu vermitteln: zwischen Eltern und Schulen, Mietern und Hausbesitzern. „Man muss anpassungsfähig sein, aber nicht beliebig“, sagt sie. Interkulturell werde es interessant, wenn beide Seiten dasselbe Wort benutzen und etwas anderes meinen. Dafür gebe es oft kein Äquivalent, nur eine lange Paraphrase. Manchmal übersetzt sie simultan, denn sie kennt das Problem: Ihre Muttersprache ist eine Minderheitensprache. Einmal habe ein Vater geschwiegen, und die Lehrerin war beleidigt; für ihn aber war das Schweigen ein Zeichen von Respekt. Am Betriebsklima in ihrem kleinen Büro arbeitet sie ebenfalls: Freitags kochen alle zusammen. Zur Mitarbeiterführung hat sie nur einen Satz an die Wand gehängt: „Erst fragen, dann urteilen.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r10',
              lessonId: C1Lesson.konjunktivTwoPolite,
              question: 'Was ist die Aufgabe von Amina Berger?',
              options: [
                'Sie unterrichtet Kochen.',
                'Sie vermietet Wohnungen.',
                'Sie hilft bei Konflikten.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r11',
              lessonId: C1Lesson.cultureComparison,
              question: 'Was bedeutete das Schweigen des Vaters?',
              options: [
                'Er wollte höflich sein.',
                'Er war wütend.',
                'Er hatte nicht zugehört.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r12',
              lessonId: C1Lesson.mediationTranslation,
              question: 'Wann wird es laut Berger interessant?',
              options: [
                'wenn niemand spricht',
                'wenn ein Wort Verschiedenes bedeutet',
                'wenn alle Englisch reden',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: C1Lesson.politenessConflict,
              question: 'Was passiert freitags im Büro?',
              options: [
                'Das Büro bleibt geschlossen.',
                'Es gibt eine lange Sitzung.',
                'Das Team macht gemeinsam Essen.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Aus dem Feuilleton',
              body: 'Im kleinen Kabarett am Hafen tritt derzeit Rolf Zander auf. Die Überschrift des Abends lautet „Elefanten“, das Thema ist die Meinungsmache im Netz. Der Aufhänger: Wie wird aus einer Mücke ein Elefant? Dabei bekommt auch die Propaganda früherer Zeiten ihren Platz. Rhetorisch ist das brillant, auch scharfe Kritik bleibt charmant. Am Ende kann er sogar eine Diskussion im Saal moderieren. Eine Kritikerin nannte den Abend „herausragend“. Ich bin vorsichtiger. Zander plädiert für mehr Moral, erklärt aber zu viel. Ein guter Witz braucht keinen Trinkspruch danach. Trotzdem: Seine Schlagfertigkeit, wenn jemand aus dem Publikum ruft, ist wunderbar. Karten gibt es noch bis Mai.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r14',
              lessonId: C1Lesson.irony,
              statement: 'Man kann Rolf Zander auf einer Bühne sehen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: C1Lesson.euphemisms,
              statement: 'Zander spricht nur über die Gegenwart.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r16',
              lessonId: C1Lesson.collocations,
              statement: 'Die beiden Kritiker sind genau gleicher Meinung.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r17',
              lessonId: C1Lesson.freeSpeechDiscussion,
              statement: 'Der Autor lobt Zanders schnelle Antworten.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r18',
              lessonId: C1Lesson.longSentences,
              statement: 'Der Autor findet, dass Zander zu wenig erklärt.',
              answer: false,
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
                  'Der Abgeordnete hat gestern einen eigenen Gesetzentwurf vorgestellt. Er will, dass Kinder kostenlos Bus fahren.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: C1Lesson.politicalSystem,
                question: 'Was möchte der Politiker?',
                options: [
                  'neue Busse kaufen',
                  'freie Fahrt für Kinder',
                  'höhere Preise für alle',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Moin! Schönes Wetter heute.'),
                ListeningLine('Moin, ja, endlich mal kein Regen.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: C1Lesson.regionalSpoken,
                question: 'Wo findet das Gespräch wahrscheinlich statt?',
                options: ['in Norddeutschland', 'in Zürich', 'in Wien'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Jargon der Börse ist mir fremd. Was heißt denn „Bär“?',
                ),
                ListeningLine(
                  'Das bedeutet, dass die Preise fallen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: C1Lesson.registerYouthSlang,
                question: 'Worum geht es?',
                options: [
                  'um Tiere im Zoo',
                  'um den Wetterbericht',
                  'um besondere Wörter einer Branche',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach dem Anschlag haben alle Parteien den Terrorismus verurteilt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: C1Lesson.argumentativeText,
                question: 'Wie haben die Parteien reagiert?',
                options: [
                  'Sie haben geschwiegen.',
                  'Sie haben gestritten.',
                  'Sie waren sich einig.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Von der Erbschaft meiner Tante kaufe ich mir ein kleines Boot.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: C1Lesson.homonymsFalseFriends,
                question: 'Woher hat die Person das Geld?',
                options: [
                  'von einer verstorbenen Verwandten',
                  'aus einem Bankkredit',
                  'vom Lotto',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich kann das Paket für Sie abholen.'),
                ListeningLine(
                  'Gern, aber dann brauchen Sie eine Vollmacht von mir.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: C1Lesson.rareGenitivePrepositions,
                question: 'Was braucht die erste Person?',
                options: [
                  'einen größeren Wagen',
                  'eine schriftliche Erlaubnis',
                  'mehr Geld',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Manche fordern eine Impfpflicht für Pfleger. Andere sagen, das müsse jeder selbst entscheiden.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: C1Lesson.summarizingMultipleSources,
                question: 'Worüber sind die Leute uneinig?',
                options: [
                  'wie Pfleger bezahlt werden',
                  'wo man sich impfen lassen kann',
                  'ob man zur Impfung gezwungen werden darf',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Es darf nicht von der sozialen Herkunft abhängen, ob ein Kind studiert. Jede soziale Schicht hat das gleiche Recht auf Bildung.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: C1Lesson.textReference,
                question: 'Was fordert die Person?',
                options: [
                  'höhere Gebühren',
                  'gleiche Chancen für alle',
                  'weniger Studenten',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  '„Liebe“ und „Diebe“, das müsste sich reimen, oder?',
                ),
                ListeningLine(
                  'Ja, aber passt das in ein Hochzeitslied?',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: C1Lesson.poeticLanguage,
                question: 'Was meint die zweite Person?',
                options: [
                  'Das Wort passt nicht zum Anlass.',
                  'Die Wörter klingen verschieden.',
                  'Das Lied ist zu lang.',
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
                  'Teilhabe heißt, dass alle mitmachen können, auch wer wenig Geld hat.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: C1Lesson.letAlone,
                statement: 'Teilhabe bedeutet, dass nur Reiche mitmachen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Durch das neue Freihandelsabkommen fallen die Zölle weg, und Kaffee wird billiger.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: C1Lesson.genitiveAttributeChains,
                statement: 'Kaffee soll weniger kosten.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Man versteht kein Wort in diesem Vertrag! Und hier fehlt ein Anführungszeichen.',
                ),
                ListeningLine(
                  'Stimmt, verständlich ist das nicht. Ich rufe dort an.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: C1Lesson.verbOrNounBalance,
                statement: 'Der Vertrag ist leicht zu verstehen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Seit er Freiberufler ist, arbeitet er, wann er will, aber auch oft am Sonntag.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: C1Lesson.workCulture,
                statement: 'Der Mann arbeitet manchmal am Wochenende.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er ist sehr heimatverbunden. Trotzdem ging er nach der Ausbildung drei Jahre auf Wanderschaft, zu Fuß von Ort zu Ort.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: C1Lesson.participialClauses,
                statement: 'Der Mann blieb nach der Ausbildung zu Hause.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hat er eine Straftat begangen?'),
                ListeningLine('Nein, er hat nur falsch geparkt.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: C1Lesson.subjectiveModalityNuances,
                statement: 'Der Mann hat ein schweres Verbrechen begangen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In manchen Ländern ist Sterbehilfe erlaubt, in anderen verboten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: C1Lesson.hedging,
                statement: 'Die Regeln sind nicht überall gleich.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Deine Prämisse stimmt nicht: Nicht alle Vögel können fliegen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: C1Lesson.insofarClauses,
                statement: 'Die Person sagt, dass manche Vögel nicht fliegen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Grundgesetz steht, dass alle Menschen vor dem Gesetz gleich sind.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: C1Lesson.restrictiveConnectors,
                statement: 'Nach dem Grundgesetz haben alle die gleichen Rechte vor Gericht.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
