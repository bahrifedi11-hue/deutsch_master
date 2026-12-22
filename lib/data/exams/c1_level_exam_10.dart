import '../../models/exam.dart';
import 'c1_lesson_ids.dart';

/// الامتحان الشامل 10 لمستوى C1. محتوى أصلي، والأسماء والأماكن خيالية.
const c1LevelExam10 = LevelExam(
  id: 'c1-level-exam-10',
  levelCode: 'C1',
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
              lessonId: C1Lesson.insofarClauses,
              question:
                  'Seine Erklärung ist ___, auch wenn sie seltsam klingt.',
              options: ['Plausibilität', 'plausibel', 'plausible'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: C1Lesson.zeroConditionalInversion,
              question: '___ es auch noch so spät, ruf mich bitte an!',
              options: ['Seien', 'Sei', 'Hat'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: C1Lesson.textConnectors,
              question: 'Das Hotel war laut, ___ war das Zimmer schmutzig.',
              options: ['überdies', 'sodass', 'hingegen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: C1Lesson.konjunktivOneWish,
              question: 'Hebt die Gläser! Wir wollen das Brautpaar ___ lassen.',
              options: ['hochlebt', 'hochgelebt', 'hochleben'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: C1Lesson.subjectiveModalityNuances,
              question: 'Die Sonne dreht sich nur ___ um die Erde.',
              options: ['anscheinend', 'scheinbar', 'offenbar'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: C1Lesson.nominalStyleComplex,
              question: 'Kannst du bis morgen drei Zelte ___?',
              options: ['Beschaffung', 'beschafft', 'beschaffen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: '___ Artikel 3 sind alle Bürger gleich.',
              options: ['Binnen', 'Samt', 'Laut'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: C1Lesson.functionalVerbAdvanced,
              question:
                  'Der Vorschlag wird bei den Bauern sicher auf Ablehnung ___.',
              options: ['stoßen', 'treten', 'setzen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: C1Lesson.multiPartAttributes,
              question: 'Alle an dem Projekt ___ Firmen haben unterschrieben.',
              options: ['beteiligenden', 'beteiligten', 'beteiligt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Es gibt vieles, ___ ich dir noch zeigen möchte.',
              options: ['das', 'welches', 'was'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: C1Lesson.rareRelatives,
              question: 'Mein Bruder und ich haben ___ Lehrer wie früher unsere Mutter.',
              options: ['denselben', 'derselbe', 'dieselbe'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: C1Lesson.participialClauses,
              question:
                  '___ von einer kleinen Verspätung, war die Reise perfekt.',
              options: ['Abgesehen', 'Absehend', 'Absehen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: C1Lesson.appositionComplex,
              question: 'Ich traf Ina, ___ Schwester meines besten Freundes.',
              options: ['der', 'den', 'die'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: C1Lesson.wordOrderEmphasis,
              question: '___ nächsten Sommer fahren wir wieder ans Meer.',
              options: ['Am', 'Im', 'Um'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: C1Lesson.ellipsis,
              question: 'Ihr trinkt Wasser, wir ___.',
              options: ['Saft', 'des Safts', 'dem Saft'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: C1Lesson.longSentences,
              question: 'Er behauptet, dass er, seit er denken kann, nie krank gewesen ___.',
              options: ['seien', 'hat', 'sei'],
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
              lessonId: C1Lesson.idiomsAdvanced,
              question: 'Nach der dritten Niederlage gab die Trainerin auf. Sie wollte …',
              options: [
                'den Ton angeben.',
                'das Handtuch werfen.',
                'Verdacht schöpfen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: C1Lesson.particlesAdvanced,
              question:
                  'Ihm gefällt nie etwas, er kritisiert alles. Er ist ein …',
              options: ['Unterhändler', 'Populist', 'Nörgler'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: C1Lesson.causeEffectScience,
              question: 'Holz, Kohle und Gas kann man verbrennen. Jedes davon ist ein …',
              options: ['Brennstoff', 'Bühnenbild', 'Versmaß'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: C1Lesson.austrianSwissGerman,
              question: '„Heuer war der Winter mild“, sagt man in Salzburg. Wann war das?',
              options: ['gestern', 'in diesem Jahr', 'vor zehn Jahren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: C1Lesson.irony,
              question: '„Es ist etwas frisch“, sagt er bei minus zwanzig Grad. Das ist eine …',
              options: ['Wortmeldung', 'Eskalation', 'Untertreibung'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: C1Lesson.creativeWriting,
              question:
                  'In der Bar brennt nur eine kleine Lampe. Es ist dort …',
              options: ['schummrig', 'virtuos', 'hierarchisch'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: C1Lesson.definingClassifying,
              question: 'Schlangen und Krokodile sind …',
              options: ['Säugetiere', 'Reptilien', 'Stipendiaten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: C1Lesson.synonymsNuance,
              question:
                  'Er sah den Gast von Kopf bis Fuß genau an. Er wollte ihn …',
              options: ['mustern', 'lektorieren', 'würdigen'],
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
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Eine Uhr für die Ewigkeit',
              body: 'Mitten in Bad Rothen steht ein Bauwerk, das man leicht übersieht: ein Turm, kaum höher als ein Baum. Er ist denkmalgeschützt, weil sich in ihm eine Uhr befindet, die von einer kleinen Dampfmaschine angetrieben wird. Die Philosophin Greta Amann hat darüber ein Buch geschrieben. Für sie steckt in dem Turm eine starke Symbolik: Eine gute Idee kann nur langsam heranreifen, und oft erkennt man ihren Wert erst spät. Der Erfinder, ein Schneider ohne Schule, wollte der Stadt etwas hinterlassen. Sein Lebenswerk wurde zu seiner Zeit verlacht. Heute kommen Gäste aus der ganzen Welt, um ihn zu würdigen. Danach sitzen sie im Wirtshaus gegenüber und bestellen Kuchen mit Schlagobers, denn der Wirt stammt aus Wien.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r1',
              lessonId: C1Lesson.multiPartAttributes,
              question: 'Was ist das Besondere an dem Turm?',
              options: [
                'die Uhr in seinem Inneren',
                'seine Höhe',
                'seine Farbe',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r2',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Womit wird die Uhr bewegt?',
              options: ['mit Dampf', 'mit Wasser', 'mit der Hand'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r3',
              lessonId: C1Lesson.verbPrefixNuance,
              question: 'Was dachten die Leute früher über den Erfinder?',
              options: [
                'Sie bewunderten ihn.',
                'Sie kannten ihn nicht.',
                'Sie nahmen ihn nicht ernst.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r4',
              lessonId: C1Lesson.regionalSpoken,
              question: 'Wo essen die Besucher Kuchen?',
              options: ['im Turm', 'in einem Gasthaus', 'bei Greta Amann'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Wie krank macht der Boulevard?',
              body: 'Früher hieß „Boulevard“ einfach eine breite Straße. Heute meint man damit Zeitungen mit großen Bildern. Machen sie uns ängstlicher? Eine Studie, die in einer Fachzeitschrift erschien, sagt: tendenziell ja. Jede Versuchsperson las zwei Wochen lang täglich dieselbe Zeitung. Die Ergebnisse beruhen auf annähernd 600 Fragebögen. Der Mittelwert der Angst stieg bei Lesern lauter Schlagzeilen deutlich, bei den anderen kaum. Aufsehenerregend ist das nicht, eher logisch: Wer jeden Tag plakativ vom Verbrechen liest, entwickelt Misstrauen. Die Autoren klassifizieren die Texte in vier Gruppen. Nach Abwägung aller Daten raten sie nicht zum Verzicht, sondern zur Mischung.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r5',
              lessonId: C1Lesson.academicStyle,
              statement:
                  'Die Teilnehmer lasen zwei Wochen lang jeden Tag Zeitung.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r6',
              lessonId: C1Lesson.numbersDataLanguage,
              statement: 'An der Studie nahmen genau 60 Personen teil.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r7',
              lessonId: C1Lesson.collocations,
              statement:
                  'Wer oft von Verbrechen liest, vertraut anderen weniger.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r8',
              lessonId: C1Lesson.argumentativeText,
              statement:
                  'Die Autoren empfehlen, gar keine Zeitung mehr zu lesen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: C1Lesson.reportedSpeechMixed,
              statement:
                  'Das Wort „Boulevard“ hatte früher eine andere Bedeutung.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Eine Stimme für den Norden',
              body: 'Als die Komponistin Marit Solberg das erste Mal vor einem Orchester stand, war sie elf. Heute spielt man ihre Werke von Oslo bis Tokio. Ihre neue Oper handelt von einem Diktator, der das Singen verbietet. Das Bühnenbild besteht aus Eis, das während der drei Stunden schmilzt. Virtuos wechselt die Musik zwischen Schlaflied und Marsch. Klischeehaft findet Solberg es, wenn man sie „Stimme des Nordens“ nennt. „Meine Identität ist kein Ort“, sagt sie. Als Stipendiatin lebte sie in Rom, dort lernte sie, laut zu sein. Kollegen loben ihr Charisma. Sie selbst beteuert, sie sei nur stur: „Sonst hätte ich nach der ersten Kritik aufgehört, und die war nicht taktvoll.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r10',
              lessonId: C1Lesson.filmTheatreReview,
              question: 'Woraus ist die Dekoration auf der Bühne?',
              options: ['aus Holz', 'aus gefrorenem Wasser', 'aus Papier'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r11',
              lessonId: C1Lesson.pastTensesNarrative,
              question: 'Was darf man in der Oper nicht mehr tun?',
              options: ['schlafen', 'singen', 'reisen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r12',
              lessonId: C1Lesson.rareRelatives,
              question: 'Was gefällt Marit Solberg nicht?',
              options: [
                'dass man ihre Werke in Tokio spielt',
                'dass sie in Rom leben musste',
                'dass man sie auf ihre Herkunft reduziert',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: C1Lesson.educationScienceSystem,
              question: 'Womit wurde ihr Aufenthalt in Rom vermutlich bezahlt?',
              options: [
                'mit einem Bankkredit',
                'mit dem Verkauf der Oper',
                'mit einem Stipendium',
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
              heading: 'Mitteilung an alle Beschäftigten',
              body: 'Liebe Kolleginnen und Kollegen, der Strukturwandel und der Wertewandel machen auch vor unserem Werk nicht halt. Die geplante Auslagerung der Küche an eine andere Firma hat zu vielen Fragen geführt. Wir nehmen jede Wortmeldung aus der Versammlung ernst. Der neue Vertragspartner übernimmt alle Mitarbeiter, Letzteres war uns besonders wichtig. Laut Paragraf 4 des Vertrags bleiben die Löhne zwei Jahre gleich. Wer Fragen hat, kommt bitte in die Sprechzeit am Mittwoch. Sie bekommen zeitnah auch eine kürzere Fassung. Die Leichte Sprache soll allen helfen, die lange Texte anstrengend finden. Ihre Geschäftsleitung',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r14',
              lessonId: C1Lesson.workCulture,
              statement: 'In der Firma verändert sich vieles.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: C1Lesson.genitiveAttributeChains,
              statement:
                  'Die Küche wird künftig von einer anderen Firma betrieben.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r16',
              lessonId: C1Lesson.textReference,
              statement: 'Die Küchenmitarbeiter verlieren ihre Arbeit.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r17',
              lessonId: C1Lesson.restrictiveConnectors,
              statement: 'Der Vertrag sagt nichts über die Löhne.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r18',
              lessonId: C1Lesson.verbOrNounBalance,
              statement: 'Es wird einen leicht verständlichen Text geben.',
              answer: true,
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
                  'Die Wahlbeteiligung war so niedrig wie nie. Nur die Hälfte ging wählen. Der neue Nationalrat trifft sich im Oktober.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: C1Lesson.politicalSystem,
                question: 'Was war bei der Wahl das Problem?',
                options: [
                  'Es gab keine Kandidaten.',
                  'Viele Menschen haben nicht gewählt.',
                  'Das Ergebnis war falsch.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  '„Resilient“ ist auch so ein Modewort. In zwei Jahren sagt das keiner mehr.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: C1Lesson.registerYouthSlang,
                question: 'Was glaubt die Person?',
                options: [
                  'Das Wort verschwindet bald wieder.',
                  'Das Wort ist sehr alt.',
                  'Das Wort steht nicht im Wörterbuch.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Kannst du bitte auf die Rechtschreibung achten?',
                ),
                ListeningLine(
                  'Klar. Soll ich den ganzen Text lektorieren?',
                  voice: 1,
                ),
                ListeningLine('Nein, nur die erste Seite.'),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: C1Lesson.punctuation,
                question: 'Was soll die zweite Person tun?',
                options: [
                  'eine Seite korrigieren',
                  'das ganze Buch lesen',
                  'einen Text schreiben',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Inhaltsverzeichnis sagt Seite neunzig, aber das Kapitel beginnt auf Seite hundert.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: C1Lesson.quotingSources,
                question: 'Was stimmt nicht?',
                options: [
                  'der Name des Autors',
                  'der Preis',
                  'eine Seitenzahl',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Erreger wird durch Mücken übertragen. Schlafen Sie deshalb unter einem Netz.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: C1Lesson.summarizingMultipleSources,
                question: 'Wovor soll das Netz schützen?',
                options: ['vor der Sonne', 'vor Insekten', 'vor Kälte'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Fahndung nach dem Bankräuber läuft. Er trug eine gelbe Hose und fuhr mit dem Fahrrad davon.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: C1Lesson.subjectiveModalityNuances,
                question: 'Wie ist der Täter geflohen?',
                options: ['zu Fuß', 'auf zwei Rädern', 'mit dem Bus'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Versmaß stimmt nicht, in der dritten Zeile fehlt eine Silbe.',
                ),
                ListeningLine(
                  'Ach, bei einem Geburtstagsgedicht merkt das doch niemand.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: C1Lesson.poeticLanguage,
                question: 'Was denkt die zweite Person über den Fehler?',
                options: [
                  'Er ist nicht schlimm.',
                  'Er muss sofort korrigiert werden.',
                  'Er ist peinlich.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Unterhändler sprach drei Stunden mit beiden Seiten und verhinderte so eine Eskalation.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: C1Lesson.konjunktivTwoPolite,
                question: 'Was hat der Mann erreicht?',
                options: [
                  'Der Streit begann erst richtig.',
                  'Eine Seite ging nach Hause.',
                  'Der Streit wurde nicht größer.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Diese Redewendung kenne ich nicht: „Da steppt der Bär.“',
                ),
                ListeningLine(
                  'Das heißt, dass auf einer Party viel los ist.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: C1Lesson.literaryAnalysis,
                question: 'Was bedeutet der Satz?',
                options: [
                  'Es ist gefährlich.',
                  'Es ist sehr lustig und voll.',
                  'Es ist langweilig.',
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
                  'Bei uns ist es unüblich, Blumen mit Papier zu überreichen.',
                ),
                ListeningLine('Danke für den Hinweis!', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: C1Lesson.cultureComparison,
                statement: 'Man nimmt das Papier vor dem Schenken ab.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er ist ein Populist, sagen die einen. Er spricht nur klar, sagen die anderen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: C1Lesson.euphemisms,
                statement: 'Alle haben die gleiche Meinung über den Mann.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ohne Grundsicherung könnte meine Nachbarin ihre Miete nicht zahlen. Sie ist 80 und hat nur eine kleine Rente.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: C1Lesson.letAlone,
                statement: 'Die Nachbarin braucht finanzielle Hilfe.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Erbgut von Mensch und Schimpanse ist fast gleich.',
                ),
                ListeningLine('Das erklärt meinen Bruder!', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: C1Lesson.hedging,
                statement: 'Die zweite Person macht einen Witz.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Kinder, bitte nicht schwätzen! Der Film fängt an.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: C1Lesson.freeSpeechDiscussion,
                statement: 'Die Kinder sollen ruhig sein.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Bild lässt sich nicht einfach ins Arabische übertragen, dort denkt man bei „Eule“ an etwas anderes.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: C1Lesson.mediationTranslation,
                statement: 'Die Eule bedeutet überall dasselbe.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Seit der Revolution leben die Leute dort freier. Zufrieden sind sie trotzdem nicht, denn das Dasein ist teuer geworden.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: C1Lesson.longSentences,
                statement: 'Das Leben kostet die Leute dort heute mehr.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hier ist nichts hierarchisch: Die Chefin kocht den Kaffee, und der Azubi leitet die Sitzung.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: C1Lesson.politenessConflict,
                statement: 'In dieser Firma gibt es strenge Rangordnungen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wer die Scheibe zerbrochen hat, soll sie bezahlen. Aber alle beteuern, dass sie es nicht waren, und der Verursacher hat sich noch nicht gemeldet.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: C1Lesson.homonymsFalseFriends,
                statement: 'Man weiß schon, wer die Scheibe zerbrochen hat.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
