import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 7 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam7 = LevelExam(
  id: 'b1-level-exam-7',
  levelCode: 'B1',
  number: 7,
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
              lessonId: B1Lesson.pastIrregular,
              question: 'Nach dem Fluch der Hexe ___ der Prinz ein Frosch.',
              options: ['geworden', 'werdete', 'wurde'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.timeClauses,
              question: '___ der Einreise muss man den Pass zeigen.',
              options: ['Bei', 'Nachdem', 'Bevor'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.genitive,
              question:
                  'Der Witwer ist mit der Familie ___ Nachbarin verwandt.',
              options: ['meine', 'meinem', 'meiner'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.nDeclension,
              question: 'Im Park steht das Denkmal eines bekannten ___.',
              options: ['Komponist', 'Komponisten', 'Komponisters'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Im Krieg wurde ein großer Teil ___ Altstadt zerstört.',
              options: ['die', 'des', 'der'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.passivePast,
              question: 'Der Mann wurde vom Gericht zu zwei Jahren Haft ___.',
              options: ['verurteilte', 'verurteilt', 'verurteilen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.passiveModal,
              question: 'Das Bußgeld muss bis Montag ___ werden.',
              options: ['bezahlt', 'zu bezahlen', 'bezahlen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.statePassive,
              question:
                  'Im Bad ___ die neuen Fliesen schon montiert, es ist fertig.',
              options: ['werden', 'sind', 'haben'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.obwohl,
              question: '___ sie Schmerzen hatte, lief sie eine neue Bestzeit.',
              options: ['Damit', 'Trotzdem', 'Obwohl'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.ohneStatt,
              question: 'Viele klicken auf „Kaufen“, ___ die Lieferadresse zu prüfen.',
              options: ['indem', 'ohne', 'damit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.consequence,
              question: 'Man kann etwas für den Klimaschutz tun, ___ man weniger fliegt.',
              options: ['damit', 'sodass', 'indem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Der Künstler malt nicht nur Bilder, ___ schreibt auch Lieder.',
              options: ['sondern', 'oder', 'aber'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Er ist seiner Frau seit vierzig Jahren treu und denkt jeden Tag ___ sie.',
              options: ['auf', 'für', 'an'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Viele Menschen leiden im Flugzeug ___ Panik.',
              options: ['vor', 'unter', 'über'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.daWoCompounds,
              question:
                  'Das war eine Falschmeldung. Ich habe leider ___ geglaubt.',
              options: ['daran', 'darauf', 'woran'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Wir sind allen Spendern sehr dankbar ___ ihre Hilfe.',
              options: ['über', 'für', 'an'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: B1Lesson.nounVerb,
              question: 'Der Verein hat einen Beschluss ___.',
              options: ['gefasst', 'gespielt', 'gestanden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.relativeDative,
              question: 'Es waren Begegnungen, ___ ich viel verdanke.',
              options: ['die', 'denen', 'deren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.relativePrepositions,
              question: 'Das ist der Benutzername, ___ dem ich mich anmelde.',
              options: ['in', 'an', 'mit'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.relativeWoWas,
              question:
                  'Das Beste, ___ der Vorort zu bieten hat, ist die Ruhe.',
              options: ['wo', 'was', 'den'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.wishes,
              question: 'Ich wünschte, mein Traumhaus ___ nicht so teuer.',
              options: ['hätte', 'ist', 'wäre'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.unrealConditions,
              question:
                  'Ohne die Feuerwehr ___ die Folgen viel schlimmer gewesen.',
              options: ['wären', 'würden', 'hätten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.pastSubjunctive,
              question:
                  'Im Nachhinein ist klar: Wir ___ besser zu Hause geblieben.',
              options: ['würden', 'wären', 'hätten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.advice,
              question:
                  'An deiner ___ würde ich die Alternativen in Ruhe abwägen.',
              options: ['Stelle', 'Platz', 'Ort'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: B1Lesson.assumptions,
              question:
                  'Der Fingerabdruck beweist es: Er ___ hier gewesen sein.',
              options: ['kann nicht', 'muss', 'darf'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: B1Lesson.infinitive,
              question: 'Es macht den Kindern Spaß, mit dem Hund ___.',
              options: ['gekuschelt', 'kuscheln', 'zu kuscheln'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: B1Lesson.adjectiveFormation,
              question: 'In unserer Firma ist der Betriebsrat bei Problemen immer ___.',
              options: ['ansprechlos', 'ansprechbar', 'sprechig'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Frag den ___ am Schalter, der hilft dir weiter!',
              options: ['Beamter', 'Beamte', 'Beamten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: B1Lesson.arguments,
              question:
                  'Meiner Meinung nach ___ Schuluniformen eine gute Idee.',
              options: ['sind', 'die sind', 'sein'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: B1Lesson.reportedSpeech,
              question: 'Der Bürgermeister sagt, dass er nächstes Jahr ___.',
              options: ['tritt zurück', 'zurücktreten', 'zurücktritt'],
              answer: 2,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g31',
              lessonId: B1Lesson.pastRegular,
              question: 'Er war früher mein Kollege. Ein anderes Wort für „früher“ ist hier: …',
              options: ['ehemalig', 'geheim', 'täglich'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g32',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Er bleibt auch bei Stress immer ruhig. Er ist …',
              options: ['launisch', 'ängstlich', 'gelassen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g33',
              lessonId: B1Lesson.pastPerfect,
              question: 'Das Auto fährt nicht mehr. Man muss es …',
              options: ['abschleppen', 'tapezieren', 'verschütten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g34',
              lessonId: B1Lesson.pastMixed,
              question:
                  'Etwas finden, was vorher noch niemand kannte, heißt: es …',
              options: ['verstecken', 'bewerten', 'entdecken'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g35',
              lessonId: B1Lesson.genitivePrepositions,
              question: 'Worauf rutschen Autos im Winter leicht?',
              options: ['auf Glatteis', 'auf Gras', 'auf Sand'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g36',
              lessonId: B1Lesson.jeDesto,
              question: 'Essen mit allem, was der Körper braucht, ist …',
              options: ['launisch', 'ausgewogen', 'abgelegen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g37',
              lessonId: B1Lesson.participles,
              question: 'Ein Essen kochen und fertig machen heißt: es …',
              options: ['zubereiten', 'abgießen', 'reklamieren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g38',
              lessonId: B1Lesson.compounds,
              question:
                  'Ich suche noch eine ___ nach Kiel. Wer fährt am Freitag?',
              options: ['Fahrbahn', 'Ladestation', 'Mitfahrgelegenheit'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g39',
              lessonId: B1Lesson.nounFormation,
              question: 'Nach der Flut war die ___ im Dorf groß, alle halfen einander.',
              options: ['Solidarität', 'Minderheit', 'Einsamkeit'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g40',
              lessonId: B1Lesson.textConnectors,
              question: '„Wir haben Ihren Brief bekommen.“ Was macht die Firma mit diesem Satz?',
              options: [
                'Sie bestellt etwas.',
                'Sie lehnt etwas ab.',
                'Sie bestätigt etwas.',
              ],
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
              heading: 'Das Geheimnis im Klavier',
              body: 'Elsa Behn, 81, erzählt: „Mein Großvater war Komponist, aber er war nie berühmt. Mit meiner Großmutter verband ihn eine große Zuneigung. Im Krieg war er Soldat und schrieb ihr jede Woche einen Brief. Als er Witwer wurde, sprach er kaum noch von ihr. Nach seinem Tod bekam ich sein Klavier. Letztes Jahr wurde es repariert, und da machte der Techniker eine Entdeckung: Im Klavier lagen achtzig Briefe und ein Lied für meine Großmutter! Ein kleiner Verlag hat daraus ein Buch gemacht. Das Kapitel über den Krieg ist traurig, aber das Lied am Ende macht glücklich.“',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.genitive,
              statement: 'Elsa und der Komponist sind verwandt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.nDeclension,
              statement: 'Im Krieg arbeitete der Großvater als Arzt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.verbsPrepAcc,
              statement: 'Der Großvater liebte seine Frau sehr.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B1Lesson.pastMixed,
              statement:
                  'Elsa fand die Briefe selbst, als sie Klavier spielte.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: B1Lesson.relativeGenitive,
              statement: 'Aus den Briefen wurde ein Buch.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Altes Kraftwerk, neue Ideen',
              body: 'Das Kraftwerk von Lohburg wird nicht zerstört. Das sagte Bürgermeisterin und Architektin Anke Thiel gestern, nachdem der Bürgermeister aus dem Nachbarort das Gegenteil behauptet hatte. Die Kohle war lange die wichtigste Energiequelle im ganzen Bundesland. Als das Werk 2019 schloss, war das für viele Familien eine Katastrophe. Die Einwohnerzahl sank in drei Jahren von 12.000 auf 9.000. Nun sollen in dem Gebäude Werkstätten für Künstler entstehen. Ein Nachbar wollte das verhindern und ging vor Gericht, aber er verlor. Im Mai beginnen die Arbeiten.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.reportedSpeech,
              question: 'Was sagte Anke Thiel?',
              options: [
                'Das Kraftwerk bleibt stehen.',
                'Das Kraftwerk wird zerstört.',
                'Das Kraftwerk öffnet wieder.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.unrealConditions,
              question: 'Wie war das Ende des Kraftwerks für viele Familien?',
              options: ['eine gute Nachricht', 'nicht wichtig', 'sehr schlimm'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Wie viele Menschen leben jetzt ungefähr in Lohburg?',
              options: ['12.000', '9.000', '3.000'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: B1Lesson.passivePast,
              question: 'Was passierte vor Gericht?',
              options: [
                'Der Nachbar hatte keinen Erfolg.',
                'Die Stadt verlor.',
                'Die Künstler mussten zahlen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: B1Lesson.consequence,
              question: 'Was wurde in Lohburg früher gemacht?',
              options: ['Papier', 'Strom aus Kohle', 'Möbel aus Holz'],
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
              heading: 'Mitteilung an alle Mitarbeiter',
              body: 'Liebe Kolleginnen und Kollegen,\nam 1. September ziehen wir um. Unser neues Büro liegt im Vorort Weidenau. Viele haben gefragt, wie man dorthin kommt. Es gibt einen neuen Fahrradweg direkt am Fluss. Die S-Bahn fährt alle zehn Minuten. Ab August muss unsere neue Lieferadresse auf allen Bestellungen stehen! Letzten Monat gab es leider einen teuren Fehlkauf: hundert falsche Stühle. Fragen Sie bitte immer zuerst die Chefin. Wer nicht mit umziehen möchte, spricht bitte mit dem Betriebsrat. Die Kündigungsfrist beträgt drei Monate. Bitte bestätigen Sie, dass Sie diese Mitteilung gelesen haben.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.textConnectors,
              statement: 'Die Mitarbeiter sollen zeigen, dass sie die Mitteilung gelesen haben.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: B1Lesson.adjectiveFormation,
              statement: 'Wer nicht umziehen will, muss sofort gehen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: B1Lesson.compounds,
              statement: 'Man kann mit dem Rad zum neuen Büro fahren.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: B1Lesson.relativeWoWas,
              statement: 'Das neue Büro liegt im Zentrum.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: B1Lesson.ohneStatt,
              statement: 'Die Firma hat falsche Stühle gekauft.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Drei Schulen, drei Länder',
              body: 'Sami, 17, hat schon drei Schulsysteme kennengelernt. In seinem Herkunftsland trug er eine Schuluniform. „Das fand ich gut, denn niemand sah, wer reich war“, sagt er. In England musste er jede Woche eine Hausarbeit schreiben. Seit zwei Jahren lebt er in Dresden. Die Anpassung fiel ihm nicht schwer, weil ihm seine Klasse geholfen hat. „Die Lehrer hier mögen Ehrlichkeit: Wenn man etwas nicht versteht, darf man es sagen.“ Sami möchte nach dem Abitur Informatik studieren und danach noch einen Master machen. Nur das frühe Aufstehen findet er schrecklich.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.arguments,
              question: 'Warum war die Schuluniform für Sami gut?',
              options: [
                'Man sah nicht, wer Geld hatte.',
                'Sie war schön warm.',
                'Sie war sehr billig.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.purpose,
              question: 'Was musste Sami in England oft machen?',
              options: ['Uniformen nähen', 'Texte schreiben', 'Sport treiben'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Was lernt man über Samis Herkunftsland?',
              options: [
                'Dort war der Unterricht auf Englisch.',
                'Dort gab es keine Schule.',
                'Schüler trugen dort Uniformen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: B1Lesson.timeClauses,
              question: 'Warum war der Anfang in Dresden nicht schwer?',
              options: [
                'Er sprach schon Deutsch.',
                'Seine Klasse half ihm.',
                'Seine Eltern sind Lehrer.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: B1Lesson.nounFormation,
              question: 'Was mögen die Lehrer in Dresden?',
              options: [
                'wenn man reich ist',
                'wenn man still ist',
                'wenn man ehrlich ist',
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
              heading: 'Laufen für den Spielplatz',
              body: 'Vor einem Jahr brannte unser Spielplatz ab. Der Verein „Kinderhand“ wollte sofort eine Sitzung einberufen. Dort entstand die Idee für unsere Spendenaktion: einen Lauf durch die ganze Stadt. Für jeden Kilometer bezahlen Spender zwei Euro. Besonders beeindruckt hat uns Frau Adam, 78. Sie hat Probleme mit dem Herzen und hatte vor dem Start ein bisschen Panik. Trotzdem konnte sie fünf Kilometer bewältigen! „Die Begegnung mit den Kindern war prägend für mich“, sagte sie danach. Zwei junge Leute, die im letzten Jahr ihre Ausbildung als Tischler beendet haben, bauen den neuen Spielplatz kostenlos.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r21',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Woher kommt das Geld für den Spielplatz?',
              options: ['von Spendern', 'von der Stadt', 'von den Eltern'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r22',
              lessonId: B1Lesson.nounVerb,
              question: 'Was machte der Verein gleich nach dem Feuer?',
              options: [
                'Er löste sich auf.',
                'Er kaufte neue Spielgeräte.',
                'Er organisierte ein Treffen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r23',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Wie fühlte sich Frau Adam vor dem Lauf?',
              options: [
                'Sie war wütend.',
                'Sie hatte Angst.',
                'Sie war gelangweilt.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r24',
              lessonId: B1Lesson.relativeDative,
              question: 'Was war für Frau Adam wichtig?',
              options: [
                'das Treffen mit den Kindern',
                'die schnelle Zeit',
                'der Preis',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r25',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Wer baut den neuen Spielplatz?',
              options: ['Frau Adam', 'zwei Tischler', 'die Kinder'],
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
                  'Auf dem Klassentreffen habe ich einen ehemaligen Spielkameraden getroffen. Ich habe ihn kaum erkannt!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastRegular,
                question: 'Wen hat die Person getroffen?',
                options: [
                  'einen Freund aus der Kindheit',
                  'den Chef',
                  'einen Lehrer',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie geht das Märchen weiter?'),
                ListeningLine(
                  'Ein Kuss muss sein, dann kann der Frosch sich verwandeln.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.pastIrregular,
                question: 'Was braucht der Frosch?',
                options: ['ein Schloss', 'Wasser', 'einen Kuss'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei dem Sturz von der Leiter hat er sich den Arm gebrochen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.pastPerfect,
                question: 'Was ist passiert?',
                options: [
                  'Er ist von der Leiter gefallen.',
                  'Er hat sich geschnitten.',
                  'Ein Auto hat ihn verletzt.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wegen einer Signalstörung hält dieser Zug heute nicht in Neustadt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.genitivePrepositions,
                question: 'Was sagt die Ansage?',
                options: [
                  'Der Zug fährt nur bis Neustadt.',
                  'Der Zug hält nicht in Neustadt.',
                  'Der Zug fällt aus.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie lange arbeiten Sie schon am Fließband?'),
                ListeningLine(
                  'Zwölf Jahre, erst in der Nacht, jetzt am Tag.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.passivePresent,
                question: 'Wann arbeitet die Person jetzt?',
                options: ['am Tag', 'gar nicht mehr', 'in der Nacht'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Guten Tag, Kontrolle! Ihre Fahrkarten, bitte!'),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.passiveModal,
                question: 'Was möchte der Mann sehen?',
                options: ['das Gepäck', 'die Pässe', 'die Fahrkarten'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Werfen Sie die Tüte nicht weg, man kann sie wiederverwenden!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.passiveProcesses,
                question: 'Was soll man mit der Tüte machen?',
                options: [
                  'in den Müll werfen',
                  'noch einmal benutzen',
                  'verbrennen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei der Meisterschaft im Juni war sie Dritte, letzte Woche in Rom Erste.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.obwohl,
                question: 'Wo hat sie gewonnen?',
                options: ['in Rom', 'nirgends', 'bei der Meisterschaft'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Künstlerin selbst ist heute Abend hier und zeigt Ihnen ihre Bilder.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.twoPartConnectors,
                question: 'Wer zeigt die Bilder?',
                options: ['der Direktor', 'die Künstlerin', 'niemand'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Aus welcher Quelle kommt die Nachricht?'),
                ListeningLine('Aus einer Zeitung in Zürich.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: B1Lesson.daWoCompounds,
                question: 'Woher kommt die Nachricht?',
                options: [
                  'aus einer Zeitung',
                  'aus dem Radio',
                  'von einem Freund',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Womit nehme ich die Erbsen aus dem Wasser?'),
                ListeningLine('Nimm das Sieb, es hängt an der Wand.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                lessonId: B1Lesson.participles,
                question: 'Wo ist das Sieb?',
                options: ['im Schrank', 'im Wasser', 'an der Wand'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er ist nach zwei Bier mit dem Taxi gefahren. Das war vernünftig.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h12',
                lessonId: B1Lesson.pastSubjunctive,
                question: 'Wie kam der Mann nach Hause?',
                options: ['mit dem Taxi', 'mit dem eigenen Auto', 'zu Fuß'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wie hoch ist die Ausbildungsvergütung bei euch?',
                ),
                ListeningLine('Im ersten Jahr neunhundert Euro.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h13',
                lessonId: B1Lesson.sentenceStructure,
                question: 'Wie viel bekommt man im ersten Jahr?',
                options: ['90 Euro', '1.900 Euro', '900 Euro'],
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
                ListeningLine(
                  'Ihr wichtigster Wesenszug ist die Geduld. Deshalb ist sie so eine gute Lehrerin.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.adjectiveEndings,
                statement: 'Die Frau ist geduldig.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Produktion wurde im Mai gestoppt, weil Teile fehlten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.passivePresent,
                statement: 'Im Mai wurde mehr produziert als sonst.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Regal ist schnell montiert, aber für die Fliesen brauche ich Hilfe.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.statePassive,
                statement: 'Für das Regal braucht die Person Hilfe.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Diese Teller sind aus Blättern gemacht und voll abbaubar.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.passiveProcesses,
                statement: 'Die Teller sind aus Plastik.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie hat den Master gemacht, um bessere Chancen zu haben.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.purpose,
                statement: 'Sie wollte mit dem Master ihre Chancen verbessern.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nüsse mit Joghurt sind sehr sättigend. Danach brauche ich lange nichts mehr.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: B1Lesson.jeDesto,
                statement: 'Nüsse mit Joghurt machen die Person satt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich kann keine Fotos mehr machen, der Speicher ist voll.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: B1Lesson.relativePrepositions,
                statement: 'Auf dem Handy ist noch viel Platz.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin erst beim zweiten Kapitel, sag mir nicht, wie das Buch endet!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h21',
                lessonId: B1Lesson.relativeGenitive,
                statement: 'Die Person möchte das Ende jetzt wissen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Pilot ist mein Traumberuf, aber ich sehe leider nicht gut genug.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h22',
                lessonId: B1Lesson.wishes,
                statement: 'Die Person arbeitet als Pilot.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das ist keine leichte Entscheidung. Du solltest die Vorteile und Nachteile abwägen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h23',
                lessonId: B1Lesson.advice,
                statement: 'Die Person soll gut nachdenken.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich kann nicht beweisen, dass er mein Rad genommen hat, aber ich bin mir fast sicher.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h24',
                lessonId: B1Lesson.assumptions,
                statement: 'Die Person hat einen Beweis.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Tochter konnte ihren kleinen Bruder schnell trösten. Jetzt lacht er wieder.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h25',
                lessonId: B1Lesson.infinitive,
                statement: 'Der kleine Bruder weint immer noch.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
