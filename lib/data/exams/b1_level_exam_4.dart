import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 4 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam4 = LevelExam(
  id: 'b1-level-exam-4',
  levelCode: 'B1',
  number: 4,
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
              question: 'Meine Lehrerin ___ mich oft, und über jedes Lob freute ich mich.',
              options: ['lobte', 'gelobt', 'lobt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.pastIrregular,
              question: 'Der Zauberer ___ aus dem Hut ein weißes Kaninchen.',
              options: ['ziehte', 'zog', 'gezogen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.pastMixed,
              question:
                  'Vor einem Jahrzehnt ___ sie eine kleine Firma in Bern.',
              options: ['gründete', 'gegründet', 'gründet'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.pastPerfect,
              question: 'Nachdem die Polizei mit allen gesprochen ___, kannte sie die Ursache.',
              options: ['hat', 'hatte', 'war'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.genitive,
              question: 'Im Stammbaum steht auch der Name ___ Urgroßmutter.',
              options: ['meiner', 'meinem', 'meine'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.nDeclension,
              question: 'Fragen wir doch einen ___, der sich damit auskennt!',
              options: ['Experte', 'Experten', 'Expertes'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Das ist die Ruine ___ alten Klosters.',
              options: ['einem', 'einen', 'eines'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.passivePresent,
              question: 'Die Rohstoffe ___ mit dem Schiff transportiert.',
              options: ['werden', 'haben', 'wird'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.passiveModal,
              question: 'Hier ___ nicht geparkt werden, das ist unzulässig.',
              options: ['hat', 'darf', 'ist'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.statePassive,
              question: 'Der Dübel sitzt fest, das Regal ___ montiert.',
              options: ['ist', 'hat', 'sind'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.obwohl,
              question: 'Sie hat den Pokal gewonnen, ___ sie vor dem Wettkampf krank war.',
              options: ['trotzdem', 'obwohl', 'damit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.ohneStatt,
              question: 'Er bekam die Erstattung, ___ den Kassenbon zu zeigen.',
              options: ['ohne', 'damit', 'um'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.consequence,
              question: 'Die Solaranlage produziert viel Strom, ___ wir kaum etwas bezahlen.',
              options: ['indem', 'sodass', 'ob'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Nicht nur die Schauspieler waren gut, sondern ___ die Musik.',
              options: ['auch', 'als', 'noch'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.jeDesto,
              question: 'Je mehr Eiweiß du isst, desto länger ___.',
              options: ['satt du bist', 'du bist satt', 'bist du satt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.daWoCompounds,
              question: 'Wovon handelt der Podcast? – Er handelt ___, wie man besser schläft.',
              options: ['darüber', 'davon', 'damit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Alle waren begeistert ___ ihrer Rede.',
              options: ['von', 'für', 'an'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.nounVerb,
              question: 'Er konnte seine Gefühle nicht gut zum Ausdruck ___.',
              options: ['stellen', 'machen', 'bringen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.relativeDative,
              question: 'Mein Gesprächspartner, ___ ich alles erklärt hatte, sagte kein Wort.',
              options: ['dem', 'den', 'der'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.relativeGenitive,
              question: 'Der Dichter, ___ Gedichte wir lesen, lebte in Weimar.',
              options: ['deren', 'denen', 'dessen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Das ist die Kneipe, ___ wir uns immer treffen.',
              options: ['wo', 'was', 'die'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.participles,
              question: 'Stell den Kuchen in den ___ Backofen!',
              options: ['vorgeheizter', 'vorheizenden', 'vorgeheizten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.pastSubjunctive,
              question: 'Rückblickend hätte ich mehr Sprachen lernen ___.',
              options: ['soll', 'sollen', 'gesollt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.advice,
              question: 'Es wäre besser, wenn du weniger arbeiten ___.',
              options: ['würdest', 'wirst', 'wurdest'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: B1Lesson.assumptions,
              question: 'Sie lächelt so. Sie ___ ein Geheimnis haben.',
              options: ['hat', 'muss', 'kann nicht'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: B1Lesson.infinitive,
              question: 'Ich habe vergessen, neue Windeln ___.',
              options: ['gekauft', 'kaufen', 'zu kaufen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: B1Lesson.compounds,
              question: '___ Autofahren hört sie immer Podcasts.',
              options: ['Vom', 'Beim', 'Am'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Wir haben eine neue ___ im Büro. Sie heißt Mina und lernt sehr schnell.',
              options: ['Auszubildende', 'Auszubildenden', 'Auszubildender'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: B1Lesson.arguments,
              question: 'Ich bin der ___, dass Schule Spaß machen soll.',
              options: ['Einwand', 'Vorteil', 'Ansicht'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Wenn sie sich weiterbilden will, ___ ihr die Firma den Kurs.',
              options: ['sie bezahlt', 'bezahlt', 'bezahlen'],
              answer: 1,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g31',
              lessonId: B1Lesson.timeClauses,
              question:
                  'In einer fremden Stadt den richtigen Weg finden heißt: …',
              options: [
                'sich zurechtfinden',
                'sich versöhnen',
                'sich anpassen',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g32',
              lessonId: B1Lesson.genitivePrepositions,
              question: 'Der Zug fährt heute gar nicht. Auf der Tafel steht: …',
              options: ['Ankunft', 'Umstieg', 'Ausfall'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g33',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Sie ist gern mit vielen Menschen zusammen. Sie ist …',
              options: ['gesellig', 'feige', 'misstrauisch'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g34',
              lessonId: B1Lesson.purpose,
              question:
                  'Was muss man tun, um an einer Universität zu studieren?',
              options: [
                'sich entspannen',
                'sich einschreiben',
                'sich umziehen',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g35',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Nach einem Streit wieder Freunde werden heißt: …',
              options: ['sich verlaufen', 'sich trennen', 'sich versöhnen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g36',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Ein anderes Wort für „Angst haben“ ist …',
              options: ['sich freuen', 'sich fürchten', 'sich beeilen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g37',
              lessonId: B1Lesson.passivePast,
              question:
                  'Ohne Erlaubnis in ein Haus gehen, um zu stehlen, heißt …',
              options: ['einziehen', 'einkaufen', 'einbrechen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g38',
              lessonId: B1Lesson.wishes,
              question: 'Das Gegenteil von Armut ist …',
              options: ['Reichtum', 'Freiheit', 'Treue'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g39',
              lessonId: B1Lesson.unrealConditions,
              question: 'Es hat monatelang nicht geregnet. Das ist eine …',
              options: ['Überschwemmung', 'Kontrolle', 'Dürre'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g40',
              lessonId: B1Lesson.adjectiveFormation,
              question: 'Weniger als diesen Lohn darf keine Firma zahlen. Das ist der …',
              options: ['Mindestlohn', 'Luxus', 'Zufall'],
              answer: 0,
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
              heading: 'Die Geschichte meiner Familie',
              body: 'Meine Familie war nie reich. In unserer Familie war Reichtum sogar ein schlechtes Wort, denn mein Urgroßvater verlor sein ganzes Geld beim Spielen. Meine Urgroßmutter aber war eine kluge Frau. In einer Epoche, in der nur wenige Frauen arbeiteten, eröffnete sie einen kleinen Laden. Viele Bekanntschaften, die sie dort machte, hielten ein Leben lang. Abends schrieb sie heimlich Gedichte, deren Themen oft traurig waren. Wir haben sie erst vor einem Jahr in einer alten Kiste gefunden. Wer alles zu unserer Familie gehört, zeigt ein Stammbaum an der Wand meines Vaters.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.genitive,
              statement: 'Der Urgroßvater war sehr sparsam.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.pastMixed,
              statement: 'Damals war es normal, dass Frauen arbeiteten.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.relativeDative,
              statement: 'In ihrem Laden lernte die Urgroßmutter viele Menschen kennen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B1Lesson.wishes,
              statement: 'Die Familie hatte immer viel Geld.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: B1Lesson.relativeGenitive,
              statement: 'Die Familie fand die Gedichte erst viel später.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Ein Abend, der zaubern kann',
              body: 'Am Samstag stand im Stadttheater „Der letzte Zauberer“ auf der Bühne. Es geht um einen alten Mann, der nicht mehr zaubern kann und deshalb in einer Kneipe arbeitet. Rolf Behrens spielt ihn als warmherzigen Menschen, den man sofort mag. Er ist überzeugend, auch wenn er gar nichts sagt. Das Programm des Theaters ist in diesem Jahr besonders vielfältig: Es gibt Stücke für Kinder, Komödien und sogar eine Oper. Nach zwei Stunden gab es langen Applaus. Nur der Stuhl war unbequem.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.pastIrregular,
              question: 'Was ist das Problem des alten Mannes?',
              options: [
                'Er ist sehr krank.',
                'Er hat kein Haus.',
                'Er kann nicht mehr zaubern.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Wo arbeitet der alte Mann im Stück?',
              options: [
                'in einer Kneipe',
                'in einem Theater',
                'in einer Schule',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Wie findet der Autor des Textes den Schauspieler?',
              options: ['zu laut', 'sehr gut', 'langweilig'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Wie ist der Mann, den Rolf Behrens spielt?',
              options: ['freundlich', 'gemein', 'launisch'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Was sagt der Text über das Programm?',
              options: [
                'Es gibt nur Komödien.',
                'Es ist nur für Kinder.',
                'Es gibt viele verschiedene Stücke.',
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
              heading: 'Wir suchen dich!',
              body: 'Du studierst und suchst einen Job für das Wochenende? Unser Copyshop neben der Universität braucht Hilfe. Du hilfst Kunden und deinen Kommilitonen, Dateien hochzuladen und zu drucken. Wir zahlen mehr als den Mindestlohn, und später ist eine Festanstellung möglich. Wichtig ist, dass du freundlich und pünktlich bist. Du kannst dich bei uns auch weiterbilden: Unser Chef hat letztes Jahr die Meisterprüfung gemacht und zeigt dir gern alles. Auch Auszubildende können sich melden. Schreib uns oder komm einfach vorbei!',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.purpose,
              statement: 'Der Job ist in der Nähe der Universität.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: B1Lesson.sentenceStructure,
              statement: 'Der Chef hat noch keine Prüfung gemacht.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: B1Lesson.adjectivalNouns,
              statement: 'Nur Studenten dürfen sich melden.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: B1Lesson.adjectiveFormation,
              statement: 'Man kann dort vielleicht später fest arbeiten.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: B1Lesson.relativePrepositions,
              statement: 'Der neue Mitarbeiter soll Computer reparieren.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Zu wenig Wasser, zu viel Wasser',
              body: 'Erst die Dürre im Frühling, dann die Überschwemmung im Juli: Für die Bauern in der Region Talheim war es ein schweres Jahr. Im Parlament wurde gestern darüber gesprochen, wie man ihnen helfen kann. Eine Expertin erklärte, dass solche Jahre häufiger werden. Viele Bürger wollen nun selbst etwas tun. In Talheim wurde aufgrund einer Idee von zwei Schülerinnen eine große Solaranlage auf der Schule gebaut. Auch die Windkraft soll stärker genutzt werden. Der Transport der Teile war nicht leicht, denn die Straße war nach der Überschwemmung noch gesperrt.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.unrealConditions,
              question: 'Wie war das Wetter in Talheim?',
              options: [
                'das ganze Jahr normal',
                'erst zu trocken, dann zu nass',
                'erst zu kalt, dann zu heiß',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.reportedSpeech,
              question: 'Worüber sprach das Parlament?',
              options: [
                'über neue Schulen',
                'über Ferien',
                'über Hilfe für die Bauern',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.consequence,
              question: 'Was ist jetzt auf der Schule?',
              options: ['ein Café', 'eine Solaranlage', 'ein Garten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: B1Lesson.genitivePrepositions,
              question: 'Wer hatte die Idee für die Solaranlage?',
              options: ['zwei Schülerinnen', 'eine Expertin', 'die Bauern'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: B1Lesson.passivePresent,
              question: 'Warum war der Transport schwer?',
              options: [
                'Es gab kein Auto.',
                'Eine Straße war gesperrt.',
                'Die Teile waren kaputt.',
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
              heading: 'Mein Anliegen',
              body: 'Sehr geehrte Damen und Herren,\nich habe bei Ihnen am 3. April einen Kinderwagen gekauft. Schon nach einer Woche war ein Rad kaputt. Ihre Mitarbeiterin am Telefon war mit meiner Frage leider überfordert. Deshalb schreibe ich Ihnen. Als Experte für Fahrräder weiß ich, dass man dieses Rad nicht reparieren kann. Ich möchte mein Rückgaberecht nutzen und bitte um die Erstattung des Preises. Die Rechnung finden Sie in der Anlage. Ich bin ein toleranter Mensch, aber drei Wochen ohne Antwort sind zu viel.\nMit freundlichen Grüßen\nPaul Ehlers',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r21',
              lessonId: B1Lesson.textConnectors,
              question: 'Was hat Herr Ehlers mitgeschickt?',
              options: ['das Rad', 'ein Foto', 'die Rechnung'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r22',
              lessonId: B1Lesson.ohneStatt,
              question: 'Was möchte Herr Ehlers?',
              options: ['ein neues Rad', 'sein Geld zurück', 'eine Reparatur'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r23',
              lessonId: B1Lesson.nDeclension,
              question: 'Warum weiß Herr Ehlers viel über Räder?',
              options: [
                'Er verkauft Kinderwagen.',
                'Er hat im Internet gelesen.',
                'Er kennt sich mit Fahrrädern aus.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r24',
              lessonId: B1Lesson.advice,
              question: 'Warum konnte die Mitarbeiterin nicht helfen?',
              options: [
                'Sie hatte den Brief verloren.',
                'Die Frage war zu schwer für sie.',
                'Sie war im Urlaub.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r25',
              lessonId: B1Lesson.nounFormation,
              question: 'Was findet Herr Ehlers nicht in Ordnung?',
              options: [
                'dass der Wagen zu teuer war',
                'dass die Farbe falsch ist',
                'dass er so lange warten musste',
              ],
              answer: 2,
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
                  'Mein Vater war streng. Für gute Noten gab es kein Lob, sondern nur ein kurzes Nicken.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastRegular,
                question: 'Was bekam die Person für gute Noten?',
                options: ['Geld', 'nur ein Nicken', 'ein Geschenk'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wer hatte Schuld an dem Unfall?'),
                ListeningLine(
                  'Niemand. Die Ursache war das Eis auf der Straße.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.pastPerfect,
                question: 'Warum passierte der Unfall?',
                options: [
                  'wegen des Eises',
                  'wegen eines Hundes',
                  'wegen des Fahrers',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Umstellung von der Schule auf die Arbeit war schwer. Ich musste plötzlich um fünf aufstehen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.timeClauses,
                question: 'Was war für die Person schwer?',
                options: [
                  'der weite Weg',
                  'das frühe Aufstehen',
                  'die Kollegen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In diesem Gebäude war früher ein Krankenhaus. Heute sind hier Büros.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.genitiveOrVon,
                question: 'Was ist heute in dem Gebäude?',
                options: ['ein Krankenhaus', 'Wohnungen', 'Büros'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei dem Einbruch in der Gartenstraße wurde nur ein Computer gestohlen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.passivePast,
                question: 'Was fehlt nach dem Einbruch?',
                options: ['ein Computer', 'ein Auto', 'Geld'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Gib mir mal den Schraubenzieher!'),
                ListeningLine('Welchen, den großen?', voice: 1),
                ListeningLine('Nein, den kleinen.'),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.statePassive,
                question: 'Was braucht die Person?',
                options: [
                  'einen Hammer',
                  'den großen Schraubenzieher',
                  'den kleinen Schraubenzieher',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Sperrmüll wird am Donnerstag abgeholt. Stellen Sie alte Möbel bitte erst am Abend vorher raus!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.passiveProcesses,
                question: 'Wann soll man die Möbel rausstellen?',
                options: [
                  'am Dienstag',
                  'am Mittwochabend',
                  'am Donnerstagabend',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie war der Wettkampf?'),
                ListeningLine(
                  'Ich bin Zweite geworden, aber mein Bruder hat den Pokal geholt.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.obwohl,
                question: 'Wer hat gewonnen?',
                options: ['der Bruder', 'niemand', 'die Frau'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie geht es dir nach der Trennung?'),
                ListeningLine(
                  'Besser. Ich treffe wieder mehr Freunde.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.verbsPrepAcc,
                question: 'Was macht die Person jetzt öfter?',
                options: [
                  'arbeiten',
                  'allein zu Hause bleiben',
                  'Freunde treffen',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Filme streamen wir nur noch am Wochenende. In der Woche bleibt der Fernseher aus.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: B1Lesson.daWoCompounds,
                question: 'Wann sieht die Familie Filme?',
                options: ['am Wochenende', 'jeden Abend', 'nie'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Vergiss nicht, die Fotos zu sichern, bevor du das Handy verkaufst!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                lessonId: B1Lesson.relativePrepositions,
                question: 'Was soll die Person zuerst tun?',
                options: [
                  'ein Handy kaufen',
                  'die Fotos speichern',
                  'das Handy verkaufen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Fehlt noch etwas?'),
                ListeningLine('Ja, eine Prise Salz.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h12',
                lessonId: B1Lesson.participles,
                question: 'Was kommt noch ins Essen?',
                options: ['ein bisschen Salz', 'viel Zucker', 'Wasser'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du eine Monatskarte?'),
                ListeningLine(
                  'Nein, ich fahre meistens mit dem Rad.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h13',
                lessonId: B1Lesson.compounds,
                question: 'Warum hat die Person keine Monatskarte?',
                options: [
                  'Die Karte ist zu teuer.',
                  'Sie fährt mit dem Rad.',
                  'Sie hat ein Auto.',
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
                ListeningLine('Ist das hier zulässig?'),
                ListeningLine(
                  'Ja, Hunde dürfen mitkommen, wenn sie an der Leine sind.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.passiveModal,
                statement: 'Hunde sind hier verboten.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir kaufen keine Einwegflaschen mehr, wir trinken Wasser aus der Leitung.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.passiveProcesses,
                statement: 'Die Familie kauft oft Einwegflaschen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nüsse sind zwar gesund, aber sehr kalorienreich.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.jeDesto,
                statement: 'Nüsse haben viele Kalorien.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Aus Furcht vor einem Gewitter sagten sie das Fest im Garten ab.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.verbsPrepDat,
                statement: 'Das Fest fand im Garten statt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Können wir unser Treffen verschieben? Mein Kind ist krank.',
                ),
                ListeningLine(
                  'Natürlich, ich habe Verständnis dafür.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.nounVerb,
                statement: 'Das Treffen findet später statt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Es war Schicksal! Ich nahm den falschen Bus und saß neben meiner späteren Frau.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: B1Lesson.pastSubjunctive,
                statement: 'Der Mann lernte seine Frau im Bus kennen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Ort der Feier ist noch geheim. Erst morgen bekommen alle eine Nachricht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: B1Lesson.assumptions,
                statement: 'Alle wissen schon, wo gefeiert wird.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Kannst du mir helfen, den Kinderwagen in den Bus zu heben?',
                ),
                ListeningLine('Klar!', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h21',
                lessonId: B1Lesson.infinitive,
                statement: 'Die zweite Person will nicht helfen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Toleranz heißt für mich, dass jeder leben kann, wie er möchte.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h22',
                lessonId: B1Lesson.nounFormation,
                statement: 'Die Person findet Toleranz wichtig.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich finde, wir sollten später anfangen.'),
                ListeningLine(
                  'Ich habe nur einen Einwand: Der letzte Bus fährt um zehn.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h23',
                lessonId: B1Lesson.arguments,
                statement: 'Die zweite Person denkt an den Bus.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Jeder Bürger über sechzehn darf bei uns in der Stadt mitentscheiden.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h24',
                lessonId: B1Lesson.reportedSpeech,
                statement: 'Nur Menschen über dreißig dürfen mitentscheiden.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Guten Tag, was ist Ihr Anliegen?'),
                ListeningLine('Ich möchte mein Auto anmelden.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h25',
                lessonId: B1Lesson.textConnectors,
                statement: 'Die Person möchte ein Auto kaufen.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
