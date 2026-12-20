import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 9 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam9 = LevelExam(
  id: 'b1-level-exam-9',
  levelCode: 'B1',
  number: 9,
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
              lessonId: B1Lesson.pastRegular,
              question: 'Die Großeltern ___ uns sehr, jeden Tag gab es Kuchen.',
              options: ['verwöhnten', 'verwöhnen', 'verwöhnt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.pastIrregular,
              question:
                  'Der Held ___ in der Nacht aus dem Turm und lief nach Hause.',
              options: ['geflohen', 'floh', 'fliehte'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.pastMixed,
              question: 'Der junge Musiker ___ genau, was er wollte. Alle fanden ihn genial.',
              options: ['wusste', 'gewusst', 'wisste'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.genitivePrepositions,
              question:
                  'Die Sperrung dauert voraussichtlich ___ ganzen Sommer.',
              options: ['des', 'den', 'der'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.nDeclension,
              question: 'Auf dem Bild sieht man einen Bauern mit einem ___.',
              options: ['Löwens', 'Löwe', 'Löwen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.genitiveOrVon,
              question:
                  'Die Gedenktafel an der Wand ___ Hauses wurde restauriert.',
              options: ['des', 'der', 'dem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.passivePresent,
              question: 'Die meisten Autos ___ ins Ausland exportiert.',
              options: ['wird', 'werden', 'haben'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.passivePast,
              question: 'Er kam wegen Diebstahls ___ Gefängnis.',
              options: ['ins', 'zum', 'im'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.passiveProcesses,
              question: 'Wertstoffe ___ sortiert werden, sonst kann man sie nicht wiederverwenden.',
              options: ['haben', 'muss', 'müssen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.purpose,
              question:
                  'Man braucht gute Noten, ___ eine Zulassung zu bekommen.',
              options: ['damit', 'um', 'ohne'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.consequence,
              question: 'Wir senken den Energieverbrauch, ___ wir die Wände isolieren und die Heizkörper nachts ausschalten.',
              options: ['damit', 'sodass', 'indem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.jeDesto,
              question:
                  'Je kleiner die Portion ist, ___ Nährstoffe bekommt man.',
              options: ['desto wenig', 'desto weniger', 'je weniger'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Bei Liebeskummer hilft es, ___ Freunden zu sprechen.',
              options: ['mit', 'auf', 'an'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.daWoCompounds,
              question:
                  '___ hängt die Reichweite eines Beitrags ab? – Vom Thema.',
              options: ['Woran', 'Davon', 'Wovon'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.adjectivesPrep,
              question:
                  'Viele Menschen sind heute ___ Unterstützung angewiesen.',
              options: ['auf', 'für', 'an'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.nounVerb,
              question: 'Die Sitzung wurde vertagt, weil drei Personen nicht zur Verfügung ___ konnten.',
              options: ['machen', 'nehmen', 'stehen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: B1Lesson.relativeDative,
              question:
                  'Sie war eine Wegbegleiterin, ___ ich viel gelernt habe.',
              options: ['der', 'von der', 'von dem'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.relativePrepositions,
              question: 'Die Software, ___ der wir arbeiten, zeigt ständig eine Fehlermeldung.',
              options: ['für', 'auf', 'mit'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.relativeGenitive,
              question: 'Der Autor, ___ Bestseller in zwanzig Sprachen übersetzt wurde, kommt zur Lesung.',
              options: ['dessen', 'den', 'deren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.relativeWoWas,
              question: 'In dem Dorf, ___ ich aufgewachsen bin, war das Leben eine Idylle.',
              options: ['den', 'wo', 'was'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.participles,
              question: 'Den Teig mit dem Nudelholz ausrollen und mit ___ Nüssen bestreuen!',
              options: ['gehackten', 'hackenden', 'gehackte'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.unrealConditions,
              question:
                  'Wenn niemand mehr Auto fahren ___, wäre die Luft besser.',
              options: ['wird', 'würde', 'wurde'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.pastSubjunctive,
              question: 'Ich ___ nie so viel Geld riskiert wie du damals.',
              options: ['hätte', 'würde', 'wäre'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.assumptions,
              question: 'Der Mann war es nicht. Er hat ein Alibi, er ___ es nicht gewesen sein.',
              options: ['darf', 'kann', 'muss'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: B1Lesson.infinitive,
              question: 'Die Erzieherin hilft den Kindern, die Jacken ___.',
              options: ['zu anziehen', 'anziehend', 'anzuziehen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: B1Lesson.nounFormation,
              question: 'Die ___ der Mitglieder war für den Vorschlag, nur zwei waren dagegen.',
              options: ['Mehrheit', 'Krankheit', 'Minderheit'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: B1Lesson.adjectiveFormation,
              question:
                  'Wie viel verdienst du ___ im Monat, also nach den Steuern?',
              options: ['brutto', 'täglich', 'netto'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: B1Lesson.arguments,
              question: 'Ich finde es gut, ___ die Schule den Plan ablehnt.',
              options: ['dass', 'was', 'ob'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: B1Lesson.reportedSpeech,
              question: 'Laut dem Minister ___ sich das Wahlrecht bald ändern.',
              options: ['sollt', 'sollst', 'soll'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Nachdem er die Umschulung beendet hatte, ___ er als Fachmann für Heizungen.',
              options: ['arbeitete', 'er arbeitete', 'arbeiten'],
              answer: 0,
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
              question: 'Vorsicht mit dem Glas! Es kann leicht …',
              options: ['schmelzen', 'zerbrechen', 'stolpern'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g32',
              lessonId: B1Lesson.timeClauses,
              question: 'Auch an ein kaltes Klima kann man …',
              options: ['sich verlaufen', 'sich beschweren', 'sich gewöhnen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g33',
              lessonId: B1Lesson.statePassive,
              question: 'Bevor man die Wohnung verlässt, soll man die Tür …',
              options: ['abschließen', 'lackieren', 'ausbessern'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g34',
              lessonId: B1Lesson.obwohl,
              question: 'Nicht aufgeben, auch wenn es schwer ist, heißt …',
              options: ['absagen', 'ausrutschen', 'durchhalten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g35',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Viele Menschen aus anderen Ländern ziehen in ein Land. Das nennt man …',
              options: ['Zuwanderung', 'Kündigung', 'Abstammung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g36',
              lessonId: B1Lesson.genitive,
              question: 'Ein alter Ring, der schon der Urgroßmutter gehörte, ist ein …',
              options: ['Fehlkauf', 'Erbstück', 'Denkmal'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g37',
              lessonId: B1Lesson.compounds,
              question:
                  'Das Auto hinter mir ist schneller als ich. Es will mich …',
              options: ['überholen', 'bremsen', 'aufladen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g38',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Eine Oper wird zum ersten Mal gezeigt. Das ist die …',
              options: ['Bühne', 'Pause', 'Premiere'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g39',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Man erlebt etwas Gefährliches und fürchtet es. Man fühlt sich …',
              options: ['ängstlich', 'gelassen', 'stolz'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g40',
              lessonId: B1Lesson.advice,
              question: 'Man arbeitet zu viel und kann irgendwann nicht mehr. Diese Krankheit heißt …',
              options: ['Allergie', 'Grippe', 'Burnout'],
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
              heading: 'Ein Bauer und sein Löwe',
              body: 'Kein Märchen, sondern wahr: Auf dem Hof von Bauer Henning lebte fünf Jahre lang ein Löwe. Ein Zirkus hatte das kranke Tier einfach zurückgelassen. Henning gab ihm Milch und Fleisch und baute ihm ein großes Gehege. Einmal konnte der Löwe fliehen, aber er kam am Abend müde zurück. Für die Kinder im Dorf war Henning ein Held. Eine Professorin der Universität kam jede Woche mit ihren Studenten, um das Tier zu beobachten. Beim jährlichen Dorflauf trug Henning ein Löwenkostüm, obwohl es sehr heiß war, und er hielt bis zum Ziel durch. Henning interessiert sich auch für seine Abstammung: Seine Vorfahren waren Zirkusleute!',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.pastIrregular,
              statement: 'Der Löwe lief weg und kam nie wieder.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.nDeclension,
              statement: 'Der Löwe gehörte früher zu einem Zirkus.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.purpose,
              statement: 'Studenten kamen auf den Hof, um etwas zu lernen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B1Lesson.obwohl,
              statement: 'Henning musste beim Lauf aufgeben.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: B1Lesson.genitive,
              statement: 'In Hennings Familie gab es früher Zirkusleute.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Unsere Tipps für das Wochenende',
              body: 'Samstag: Im Stadttheater hat das Theaterstück „Die letzte Straßenbahn“ Premiere. Es gibt nur noch wenige Karten.\nSamstagabend: Lesung mit Viktor Hansen. Sein neues Buch war schon in der ersten Woche ein Bestseller. Wer ihn mag, bekommt dort auch ein Autogramm.\nSonntag: Im Museum sehen Sie, welche Leistung Frauen in der Technik gezeigt haben. Die Reichweite der Ausstellung ist groß: Sie war schon in sechs Ländern.\nFür alle, die am Sonntag lieber faulenzen: Unser Podcast „Kultur auf dem Sofa“ ist kostenlos, ein Abonnement ist nicht nötig.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Was kann man am Samstag im Theater sehen?',
              options: ['ein neues Stück', 'eine alte Oper', 'einen Film'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.relativeGenitive,
              question: 'Was macht Viktor Hansen am Samstagabend?',
              options: [
                'Er spielt im Theater.',
                'Er verkauft Bilder.',
                'Er liest aus seinem Buch vor.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: B1Lesson.pastMixed,
              question: 'Worum geht es im Museum?',
              options: [
                'um Bücher',
                'um Frauen und Technik',
                'um alte Straßenbahnen',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: B1Lesson.daWoCompounds,
              question: 'Was braucht man für den Podcast?',
              options: ['nichts', 'eine Karte', 'ein Abonnement'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: B1Lesson.wishes,
              question: 'Für wen ist der Podcast besonders gut?',
              options: [
                'für Leute, die reisen',
                'für Leute, die zu Hause nichts tun wollen',
                'für Leute, die Sport machen',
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
              heading: 'Protokoll der Sitzung vom 5. Juni',
              body: 'Die Sitzung begann um 18 Uhr. Herr Kamp berichtete über die neue Software. Bei zwei Mitgliedern kam eine Fehlermeldung. Er kümmert sich darum. Dann ging es um die neuen Stühle: Ein Stuhl hat einen Mangel, das Holz ist gebrochen. Die Firma muss ihn gesetzlich innerhalb von zwei Jahren ersetzen, das ist unser Recht. Frau Otto möchte als Vorsitzende zurücktreten, weil sie wegzieht. Über eine neue Vorsitzende wollen wir heute noch nicht entscheiden. Dieser Punkt wird vertagt. Alle Mitglieder haben im September Wahlrecht, auch die neuen.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.nounVerb,
              statement:
                  'Über die neue Vorsitzende wurde noch nicht entschieden.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: B1Lesson.relativePrepositions,
              statement: 'Die Software funktioniert bei allen ohne Probleme.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: B1Lesson.ohneStatt,
              statement: 'Ein neuer Stuhl ist kaputt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: B1Lesson.passiveModal,
              statement: 'Der Verein muss den kaputten Stuhl selbst bezahlen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: B1Lesson.reportedSpeech,
              statement: 'Neue Mitglieder dürfen im September nicht wählen.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Neuanfang mit vierzig',
              body: 'Henrik Laube war Manager. Beruflich lief alles gut, er verdiente viel und fuhr jeden Tag achtzig Kilometer. Die Müdigkeit wurde immer größer. Dann kam das Burnout. „Ich konnte mich auch im Urlaub nicht mehr erholen“, sagt er. Seine Ärztin riet ihm zu einer langen Pause. Danach machte er eine Umschulung zum Gärtner. Jetzt pflanzt er mit Kollegen aus acht Ländern Bäume. „Durch die Zuwanderung haben wir endlich genug Leute im Team. Die meisten haben wie ich einen Migrationshintergrund.“ Ein Pendler ist er nicht mehr: Er wohnt fünf Minuten vom Betrieb. Er verdient nur noch die Hälfte, aber er schläft wieder gut.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.advice,
              question: 'Was war Henriks Problem?',
              options: [
                'Er war völlig erschöpft.',
                'Er mochte seine Ärztin nicht.',
                'Er verdiente zu wenig.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Was ist Henrik jetzt?',
              options: ['Manager', 'Fahrer', 'Gärtner'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.adjectiveFormation,
              question: 'Was hat sich für Henrik verändert?',
              options: [
                'Er bekommt weniger Geld.',
                'Er arbeitet allein.',
                'Er hat mehr Stress.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Woher kommen seine Kollegen?',
              options: [
                'alle aus demselben Dorf',
                'aus verschiedenen Ländern',
                'aus seiner alten Firma',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Wie ist sein Weg zur Arbeit?',
              options: ['achtzig Kilometer lang', 'gefährlich', 'kurz'],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Leserbrief: Mehr Platz für alle',
              body: 'Zu Ihrem Artikel „Autos raus?“ möchte ich etwas sagen. Ich befürworte die Idee, eine Fahrbahn der Hauptstraße für Räder zu öffnen. Einerseits fahren dann weniger Autos, andererseits wird die Straße sicherer. Gestern wollte mich ein Lkw überholen, und ich bin fast gestürzt! Unsere Stadt lebt von ihrer Vielfalt: Hier gibt es Junge und Alte, Läden und Schulen. Alle brauchen Platz. Auch der Energieverbrauch sinkt, wenn mehr Menschen Rad fahren. Zusammenfassend kann man sagen: Der Plan ist gut, aber er kommt zu spät.\nRenate Fink',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r21',
              lessonId: B1Lesson.compounds,
              question: 'Was ist Frau Fink gestern fast passiert?',
              options: [
                'ein Sturz mit dem Rad',
                'ein Streit mit einem Fahrer',
                'ein Unfall mit dem eigenen Auto',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r22',
              lessonId: B1Lesson.arguments,
              question: 'Was denkt Frau Fink über den Plan?',
              options: [
                'Der Plan ist ihr egal.',
                'Sie ist dafür.',
                'Sie ist dagegen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r23',
              lessonId: B1Lesson.nounFormation,
              question: 'Was gefällt ihr an der Stadt?',
              options: [
                'dass sie klein ist',
                'dass alle Auto fahren',
                'dass es viel Verschiedenes gibt',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r24',
              lessonId: B1Lesson.textConnectors,
              question: 'Was macht sie im letzten Satz?',
              options: [
                'Sie sagt noch einmal kurz ihre Meinung.',
                'Sie stellt eine Frage.',
                'Sie bedankt sich für eine Einladung.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r25',
              lessonId: B1Lesson.consequence,
              question: 'Welchen Vorteil nennt sie noch?',
              options: [
                'Die Läden verdienen mehr.',
                'Man braucht weniger Energie.',
                'Man spart Zeit.',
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
                ListeningLine(
                  'In der Puppenstube meiner Tante gab es sogar kleine Lampen, die man anschalten konnte.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastRegular,
                question: 'Was war das Besondere an der Puppenstube?',
                options: [
                  'Sie war aus Glas.',
                  'Sie war sehr groß.',
                  'Sie hatte Licht.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Oh nein, jetzt habe ich den Kaffee verschüttet!',
                ),
                ListeningLine('Kein Problem, hier ist ein Tuch.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.pastPerfect,
                question: 'Was ist passiert?',
                options: [
                  'Das Tuch ist weg.',
                  'Der Kaffee ist nicht mehr in der Tasse.',
                  'Der Kaffee ist zu heiß.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Anfangs konnte ich hier nicht schlafen. Jetzt höre ich die Züge gar nicht mehr.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.timeClauses,
                question: 'Was störte die Person am Anfang?',
                options: ['die Züge', 'das Licht', 'die Nachbarn'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Brücke ist voraussichtlich bis Montag gesperrt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.genitivePrepositions,
                question: 'Bis wann kann man wahrscheinlich nicht über die Brücke fahren?',
                options: ['bis heute Abend', 'bis Montag', 'bis Freitag'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Beim Frühstück ist mein Mann immer launisch. Nach dem ersten Kaffee lacht er wieder.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.adjectiveEndings,
                question: 'Wann hat der Mann gute Laune?',
                options: ['nie', 'vor dem Frühstück', 'nach dem Kaffee'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Warum steht hier so ein Gerüst?'),
                ListeningLine('Man will die Kirche restaurieren.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.genitiveOrVon,
                question: 'Was wird mit der Kirche gemacht?',
                options: [
                  'Sie wird geschlossen und abgerissen.',
                  'Sie wird renoviert.',
                  'Sie wird verkauft.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wohin exportieren Sie Ihre Maschinen?'),
                ListeningLine('Vor allem nach Asien.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.passivePresent,
                question: 'Wo werden die Maschinen verkauft?',
                options: [
                  'vor allem in Asien',
                  'nur in Deutschland',
                  'vor allem in Afrika',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Zug nach Leipzig wurden letzte Woche drei Diebstähle gemeldet. Bitte achten Sie auf Ihr Gepäck!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.passivePast,
                question: 'Worauf soll man achten?',
                options: [
                  'auf den Anschluss',
                  'auf die Koffer',
                  'auf die Fahrkarte',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist das Bad schon erledigt?'),
                ListeningLine('Ja, jetzt fehlt nur noch der Flur.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.statePassive,
                question: 'Was muss noch gemacht werden?',
                options: ['der Flur', 'das Bad', 'die Küche'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Plastik kommt in die gelbe Tonne, die anderen Wertstoffe bringen Sie bitte zum Hof.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: B1Lesson.passiveProcesses,
                question: 'Was kommt in die gelbe Tonne?',
                options: ['Glas', 'Papier', 'Plastik'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Möchten Sie eine große oder eine kleine Portion?',
                ),
                ListeningLine(
                  'Eine kleine, ich habe schon gegessen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                lessonId: B1Lesson.jeDesto,
                question: 'Warum nimmt die Person eine kleine Portion?',
                options: [
                  'Sie mag das Essen nicht.',
                  'Sie hat nicht viel Hunger.',
                  'Sie hat wenig Geld.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('War das eine ernste Beziehung?'),
                ListeningLine(
                  'Nein, nur eine kurze Romanze im Urlaub.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h12',
                lessonId: B1Lesson.verbsPrepAcc,
                question: 'Wo haben sich die zwei kennengelernt?',
                options: ['im Büro', 'in der Schule', 'im Urlaub'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wie kann er sich leisten, jedes Jahr nach Japan zu fliegen?',
                ),
                ListeningLine('Er spart das ganze Jahr dafür.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h13',
                lessonId: B1Lesson.wishes,
                question: 'Wie bezahlt der Mann seine Reisen?',
                options: [
                  'Er spart lange.',
                  'Er hat im Lotto gewonnen.',
                  'Seine Eltern bezahlen sie.',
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
                ListeningLine('Hat man das Recht, hier zu fotografieren?'),
                ListeningLine('Ja, aber ohne Blitz.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.passiveModal,
                statement: 'Fotografieren ist hier ganz verboten.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für die kleinen Vögel ist die Katze eine echte Bedrohung.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.verbsPrepDat,
                statement: 'Die Katze ist für die Vögel gefährlich.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Sohn ist so stur: Wenn er Nein sagt, bleibt es dabei.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.adjectiveEndings,
                statement: 'Der Sohn ändert seine Meinung leicht.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Essen im Haus der Hoffnung ist für alle kostenlos, die bedürftig sind.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.adjectivesPrep,
                statement: 'Arme Menschen bekommen hier etwas zu essen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Auf den Künstler hatte vor allem Afrika einen großen Einfluss.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.relativeDative,
                statement: 'Afrika war für den Künstler wichtig.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Den Kuchen am Ende mit Zucker bestreuen, fertig!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: B1Lesson.participles,
                statement: 'Der Zucker kommt ganz am Anfang dazu.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Beim Thema Nachhaltigkeit denken alle an Plastik. Aber auch das Artensterben geht uns an.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: B1Lesson.unrealConditions,
                statement: 'Die Person spricht über die Umwelt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Reise nach Peru war der Wendepunkt. Danach habe ich meinen Job gekündigt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h21',
                lessonId: B1Lesson.pastSubjunctive,
                statement: 'Nach der Reise blieb alles wie vorher.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Gerät war mangelhaft, deshalb habe ich mein Geld zurückbekommen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h22',
                lessonId: B1Lesson.ohneStatt,
                statement: 'Die Person hat ihr Geld wieder.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Brille kann doch nicht einfach verschwinden!',
                ),
                ListeningLine('Sie ist auf deinem Kopf.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h23',
                lessonId: B1Lesson.assumptions,
                statement: 'Die Brille ist wirklich weg.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In der Krabbelgruppe sind acht Babys und ihre Eltern.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h24',
                lessonId: B1Lesson.infinitive,
                statement: 'In der Gruppe sind nur die Eltern.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Abschließend möchte ich mich bei allen bedanken, die heute gekommen sind.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h25',
                lessonId: B1Lesson.textConnectors,
                statement: 'Die Person beginnt ihre Rede.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
