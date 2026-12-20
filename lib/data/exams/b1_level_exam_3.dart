import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 3 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam3 = LevelExam(
  id: 'b1-level-exam-3',
  levelCode: 'B1',
  number: 3,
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
              question:
                  'Der Lehrer ___ uns nie, auch wenn wir ungezogen waren.',
              options: ['gestraft', 'bestrafte', 'bestraft'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.pastIrregular,
              question: 'Die Hexe ___ in einem Haus aus Holz und Stein.',
              options: ['schlafte', 'schlaf', 'schlief'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.pastMixed,
              question: 'Im letzten Jahrhundert ___ man noch nicht, wie gefährlich Rauchen ist.',
              options: ['wusste', 'weiß', 'wisste'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.pastPerfect,
              question:
                  'Nachdem die Zeugin alles erzählt ___, durfte sie gehen.',
              options: ['war', 'hatte', 'hätte'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.genitive,
              question: 'Das ist der alte Schreibtisch ___ Urgroßvaters.',
              options: ['unseres', 'unser', 'unserem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.genitivePrepositions,
              question: 'Bitte bezahlen Sie die Rechnung ___ von zwei Wochen.',
              options: ['trotz', 'außerhalb', 'innerhalb'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.nDeclension,
              question: 'Wir haben ___ Kandidaten eingeladen, der uns am besten gefiel.',
              options: ['den', 'der', 'dem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Von der Burg sieht man die Kuppel ___ Doms.',
              options: ['dem', 'den', 'des'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.passivePresent,
              question: 'Die Waren ___ zuerst verpackt und dann verkauft.',
              options: ['sind geworden', 'werden', 'wird'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.passivePast,
              question: 'Der Täter ist schnell gefunden ___.',
              options: ['worden', 'werden', 'geworden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.statePassive,
              question: 'Vorsicht! Die Wand ___ frisch gestrichen.',
              options: ['hat', 'ist', 'sind'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.passiveProcesses,
              question:
                  'Die Flasche wird im Laden ___, und man bekommt das Pfand.',
              options: ['zurückgegeben', 'zurückgab', 'zurückgeben'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.purpose,
              question: 'Wozu brauchst du das Buch? – ___ mich auf das Seminar vorzubereiten.',
              options: ['Damit', 'Um', 'Ohne'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.ohneStatt,
              question: 'Ohne Kassenbon können wir die Hose leider nicht ___.',
              options: ['umtauschen', 'umgetauscht', 'umzutauschen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.consequence,
              question: 'Er heizt so wenig, dass die Heizkosten niedrig ___.',
              options: ['geblieben', 'bleiben', 'zu bleiben'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Die Aufführung war ___ lang, aber sehr spannend.',
              options: ['weder', 'entweder', 'zwar'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: B1Lesson.jeDesto,
              question: 'Je weniger Fett im Essen ist, desto ___ ist es.',
              options: ['kalorienarm', 'kalorienärmer', 'am kalorienärmsten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Er hat sich ___ eine Kollegin verliebt.',
              options: ['auf', 'an', 'in'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.daWoCompounds,
              question: 'Das Interview war toll. Alle sprechen ___.',
              options: ['darüber', 'worüber', 'dafür'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Die Schüler waren sofort bereit ___ helfen.',
              options: ['um', 'zu', 'für'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.nounVerb,
              question: 'In kurzer Zeit hat Karim große Fortschritte ___.',
              options: ['gestellt', 'genommen', 'gemacht'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.relativePrepositions,
              question: 'Wo ist die Festplatte, ___ der meine Fotos sind?',
              options: ['mit', 'auf', 'an'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.relativeGenitive,
              question: 'Die Autorin, ___ Bücher ich alle gelesen habe, liest heute hier.',
              options: ['dessen', 'denen', 'deren'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Er hat gewonnen, ___ uns alle überrascht hat.',
              options: ['was', 'wo', 'das'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: B1Lesson.unrealConditions,
              question:
                  '___ ich ein Elektroauto, würde ich weniger Benzin brauchen.',
              options: ['Wenn', 'Hätte', 'Habe'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: B1Lesson.pastSubjunctive,
              question: 'Ohne diesen Zufall ___ wir uns nie kennengelernt.',
              options: ['würden', 'wären', 'hätten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: B1Lesson.advice,
              question: 'Wie wäre es mit ___ kurzen Auszeit?',
              options: ['eine', 'einer', 'einem'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: B1Lesson.assumptions,
              question: 'Das Rätsel ___ nicht schwer sein, sogar kleine Kinder haben es gelöst.',
              options: ['kann', 'ist', 'hat'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: B1Lesson.infinitive,
              question: 'Hast du Zeit, das Baby ___?',
              options: ['wickeln', 'zu wickeln', 'gewickelt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: B1Lesson.adjectiveFormation,
              question: 'Arbeiten von zu Hause ist heute leicht ___.',
              options: ['gemachbar', 'machlos', 'machbar'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g31',
              lessonId: B1Lesson.compounds,
              question: '___ Radfahren sollte man einen Helm tragen.',
              options: ['Vom', 'Beim', 'Zum'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g32',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Im Zug habe ich mit einem ___ gesprochen.',
              options: ['Fremde', 'Fremder', 'Fremden'],
              answer: 2,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g33',
              lessonId: B1Lesson.passiveModal,
              question: 'Regeln soll man nicht brechen, sondern …',
              options: ['einhalten', 'verpacken', 'erben'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g34',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Ein schlimmer Traum in der Nacht ist ein …',
              options: ['Traumberuf', 'Zufall', 'Albtraum'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g35',
              lessonId: B1Lesson.wishes,
              question: 'Ein Hotel mit fünf Sternen ist meistens …',
              options: ['luxuriös', 'kalorienarm', 'ungezogen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g36',
              lessonId: B1Lesson.participles,
              question:
                  'Kräuter mit dem Messer ganz klein schneiden heißt: sie …',
              options: ['köcheln', 'umrühren', 'hacken'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g37',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Er schaut ständig in den Spiegel. Er ist …',
              options: ['eitel', 'bescheiden', 'tapfer'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g38',
              lessonId: B1Lesson.nounFormation,
              question: 'Jeder darf sagen, was er denkt. Das nennt man …',
              options: ['Gleitzeit', 'Sicherheit', 'Meinungsfreiheit'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g39',
              lessonId: B1Lesson.textConnectors,
              question:
                  'Wo stehen in einem Brief Name und Adresse des Absenders?',
              options: ['im Briefkopf', 'im Anhang', 'in der Grußformel'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g40',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Wer hat seine Lehre schon beendet?',
              options: ['der Lehrling', 'der Schüler', 'der Geselle'],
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
              heading: 'Zwei Wochen mit dem Lastenrad',
              body: 'Familie Hoffmann hat zwei Wochen lang auf ihr Auto verzichtet. Jeden Morgen brachte der Vater die Kinder mit dem Lastenrad in die Kita. „Am Anfang war es komisch“, erzählt er. „Die Leute schauten uns an, und ich hatte starken Muskelkater. Man muss sich vorher dehnen!“ Nach einer Woche hatten sich alle daran gewöhnt. Die Kinder waren voller Begeisterung. Der Ausstoß von Kohlendioxid war in dieser Zeit viel kleiner. Ein Elektroauto wäre auch eine Möglichkeit, aber es ist der Familie zu teuer. Das Lastenrad wollen sie jetzt kaufen.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.compounds,
              statement:
                  'Die Familie fuhr zwei Wochen lang nicht mit dem Auto.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.obwohl,
              statement: 'Der Vater hatte am Anfang keine Schmerzen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.infinitive,
              statement: 'Die Kinder gehen schon in die Grundschule.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B1Lesson.adjectivesPrep,
              statement: 'Den Kindern gefiel das Lastenrad sehr.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: B1Lesson.unrealConditions,
              statement: 'Die Familie möchte ein Elektroauto kaufen.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Neu in einem fremden Land',
              body: 'Als Reisende sieht man nur die schönen Seiten eines Landes. Wer bleibt, erlebt mehr. Die Autorin Nora Haddad beschreibt in ihrem Blog, wie sie in eine Stadt im Norden zog. Vieles war ihr am Anfang befremdlich: Warum grüßte sie niemand im Treppenhaus? „Ich dachte, die Leute sind misstrauisch. Das war ein Irrtum. Sie waren nur schüchtern.“ Sie lernte, sich anzupassen, ohne sich selbst zu verlieren. Ihre Empfehlung: Man soll Nachbarn einfach ansprechen. Heute mag sie die Atmosphäre in ihrer Straße. Der Platz vor ihrem Haus ist belebt, und jeder kennt sie. Nächstes Jahr muss sie wegen ihrer Arbeit leider Abschied nehmen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.timeClauses,
              question: 'Was war für Nora am Anfang schwer zu verstehen?',
              options: [
                'der Weg zur Arbeit',
                'dass niemand sie grüßte',
                'die Sprache der Kinder',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Wie waren die Nachbarn wirklich?',
              options: ['misstrauisch', 'böse', 'schüchtern'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: B1Lesson.advice,
              question: 'Was empfiehlt Nora?',
              options: [
                'schnell umzuziehen',
                'mit den Nachbarn zu sprechen',
                'zu Hause zu bleiben',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Wie ist der Platz vor ihrem Haus?',
              options: [
                'Dort stehen nur Autos.',
                'Dort ist es immer leer.',
                'Dort sind viele Menschen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: B1Lesson.nounVerb,
              question: 'Warum geht Nora nächstes Jahr weg?',
              options: [
                'wegen des Wetters',
                'wegen der Arbeit',
                'wegen der Nachbarn',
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
              heading: 'Regeln für unser Haus',
              body: 'Liebe Mieterinnen und Mieter,\nbitte beachten Sie die folgenden Regeln. Nach 20 Uhr darf nicht mehr gebohrt werden. Farbe, Farbrollen und anderer Müll aus der Werkstatt gehören nicht in die Tonne vor dem Haus. Auf dem Hof dürfen Kinder bis 19 Uhr spielen. Zu Ihrer Sicherheit muss die Haustür nachts abgeschlossen sein. Fremde lassen Sie bitte nicht ins Haus. Letzte Woche wurde im Keller ein Fenster zerbrochen; der Sachschaden liegt bei 300 Euro. Wenn Sie etwas gesehen haben, freuen wir uns über eine Rückmeldung. Wir sind auch außerhalb der Bürozeiten erreichbar.\nIhre Hausverwaltung',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.statePassive,
              statement: 'Um 21 Uhr darf man noch bohren.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: B1Lesson.passiveModal,
              statement: 'In diesem Haus gibt es Regeln für die Kinder.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: B1Lesson.nounFormation,
              statement: 'In der Nacht soll die Haustür offen bleiben.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: B1Lesson.pastPerfect,
              statement: 'Im Keller ist etwas kaputtgegangen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: B1Lesson.textConnectors,
              statement: 'Die Verwaltung möchte nicht angerufen werden.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Soll man von zu Hause arbeiten?',
              body: 'Anton: Ich arbeite seit zwei Jahren im Homeoffice. Zwar fehlen mir manchmal die Kollegen, aber ich spare jeden Tag zwei Stunden Fahrt.\nBeate: In meiner Firma gibt es Gleitzeit. Das reicht mir. Zu Hause kann ich nicht arbeiten, weil meine Kinder laut sind.\nCem: Ich leide darunter, immer allein zu sein. Anerkennung bekommt man nur, wenn der Chef sieht, was man macht. Mein Standpunkt ist klar: Büro!\nDoris: Cem argumentiert zu einfach. Man kann auch am Telefon loben. Außerdem verbraucht man zu Hause weniger Papier.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.adjectiveFormation,
              question: 'Was gefällt Anton am Homeoffice?',
              options: [
                'Er spart Zeit.',
                'Er verdient mehr.',
                'Er sieht die Kollegen oft.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.arguments,
              question: 'Wer ist gegen die Arbeit zu Hause?',
              options: ['Doris', 'Anton', 'Cem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.relativeDative,
              question: 'Was ist Cem wichtig?',
              options: [
                'dass sein Chef seine Arbeit sieht',
                'dass er wenig Papier braucht',
                'dass er lange schlafen kann',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Was ist für Anton ein Nachteil?',
              options: [
                'Er muss viel fahren.',
                'Er sieht seine Kollegen selten.',
                'Seine Kinder sind laut.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Warum möchte Cem nicht zu Hause arbeiten?',
              options: [
                'Er hat eine kleine Wohnung.',
                'Er hat kein Internet.',
                'Er ist nicht gern allein.',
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
              heading: 'Der Mann hinter dem Lautsprecher',
              body: 'Wer war der Erfinder dieses kleinen Lautsprechers, den heute jeder kennt? Es ist Emil Vogt, 1931 geboren. Er lernte als Lehrling in einer Radiowerkstatt und machte schnell Fortschritte. Später studierte er Physik; seine Firma baute er in der Garage seiner Eltern auf. Seine Lebenspartnerin Ruth, selbst Schriftstellerin, schrieb alle Texte für die Werbung. Reich wurden sie nicht: In einer Villa wollten beide nie wohnen, luxuriöse Dinge waren ihnen egal. „Wir hatten Glück“, sagte Emil. Seine Tochter wird einmal die Firma erben. Sie arbeitet dort schon seit zehn Jahren.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r21',
              lessonId: B1Lesson.pastMixed,
              question: 'Was machte Emil Vogt?',
              options: [
                'Er erfand einen Lautsprecher.',
                'Er schrieb Romane.',
                'Er verkaufte Häuser.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r22',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Wo lernte Emil als junger Mann?',
              options: [
                'in einer Schule für Musik',
                'in einer Radiowerkstatt',
                'in einem Hotel',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r23',
              lessonId: B1Lesson.verbsPrepAcc,
              question: 'Was machte Ruth für die Firma?',
              options: [
                'Sie leitete die Werkstatt.',
                'Sie baute die Geräte.',
                'Sie schrieb Texte.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r24',
              lessonId: B1Lesson.wishes,
              question: 'Was war Emil und Ruth nicht wichtig?',
              options: ['Luxus', 'Arbeit', 'Familie'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r25',
              lessonId: B1Lesson.genitive,
              question: 'Wer bekommt später die Firma?',
              options: ['der Bruder', 'die Tochter', 'die Stadt'],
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
                ListeningLine('Warst du als Kind brav?'),
                ListeningLine(
                  'Nein, ziemlich ungezogen. Aber meine Mutter wollte mich nie bestrafen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastRegular,
                question: 'Wie war die Person als Kind?',
                options: ['ängstlich', 'brav', 'ungezogen'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich möchte die Prinzessin spielen!'),
                ListeningLine('Gut, dann bin ich die Hexe.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.pastIrregular,
                question: 'Was machen die Kinder?',
                options: [
                  'Sie lesen Zeitung.',
                  'Sie spielen Theater.',
                  'Sie kochen.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Seit ich Kollegen habe, die mir alles zeigen, fällt mir die Arbeit leichter.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.timeClauses,
                question: 'Was hat der Person geholfen?',
                options: ['die Kollegen', 'ein Kurs', 'ein Buch'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Außerhalb der Stadt darf man hier hundert fahren.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.genitivePrepositions,
                question: 'Wo darf man hundert fahren?',
                options: [
                  'in der ganzen Stadt',
                  'nicht in der Stadt',
                  'nur vor der Schule',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wen wählen Sie?'),
                ListeningLine(
                  'Die Kandidatin aus Köln. Sie spricht am klarsten.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.nDeclension,
                question: 'Warum wählt die Person diese Kandidatin?',
                options: [
                  'Sie spricht klar.',
                  'Sie ist jung.',
                  'Sie ist bekannt.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Burg ist heute wegen Bauarbeiten geschlossen. Die Kirche können Sie besichtigen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.genitiveOrVon,
                question: 'Was kann man heute besichtigen?',
                options: ['die Burg', 'gar nichts', 'die Kirche'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Opfer liegt noch im Krankenhaus, aber es geht ihm besser. Der Täter wurde nicht gefunden.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.passivePast,
                question: 'Wie geht es dem Opfer?',
                options: ['besser', 'schlechter', 'unverändert'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Auf diese Mehrwegflasche gibt es 15 Cent Pfand.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.passiveProcesses,
                question: 'Was bekommt man für die Flasche zurück?',
                options: ['50 Cent', '15 Cent', 'nichts'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Welchen Studiengang hast du gewählt?'),
                ListeningLine(
                  'Chemie. Die Seminare sind klein, das gefällt mir.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.purpose,
                question: 'Was studiert die Person?',
                options: ['Chemie', 'Musik', 'Medizin'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Widerruf ist innerhalb von 14 Tagen möglich. Danach nehmen wir nichts zurück.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: B1Lesson.ohneStatt,
                question: 'Wie lange kann man die Ware zurückgeben?',
                options: ['ein Jahr', 'zwei Wochen', 'einen Monat'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Interview mit dem Trainer hören Sie nach den Nachrichten.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                lessonId: B1Lesson.daWoCompounds,
                question: 'Wann kommt das Interview?',
                options: [
                  'vor den Nachrichten',
                  'morgen',
                  'nach den Nachrichten',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was ist dein Vater von Beruf?'),
                ListeningLine(
                  'Schriftsteller. Er hat schon zwölf Krimis geschrieben.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h12',
                lessonId: B1Lesson.relativeGenitive,
                question: 'Was macht der Vater?',
                options: [
                  'Er verkauft Bücher.',
                  'Er schreibt Bücher.',
                  'Er ist Polizist.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Soße zehn Minuten kochen und immer wieder umrühren!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h13',
                lessonId: B1Lesson.participles,
                question: 'Was soll man tun?',
                options: [
                  'die Soße rühren',
                  'die Soße wegschütten',
                  'die Soße kalt stellen',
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
                ListeningLine('Nach dem Sport solltest du dich dehnen.'),
                ListeningLine(
                  'Mache ich immer, trotzdem habe ich Muskelkater.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.obwohl,
                statement: 'Die zweite Person dehnt sich nie.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie lange dauert es noch?'),
                ListeningLine(
                  'Ich muss die Ware nur noch verpacken.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.passivePresent,
                statement: 'Die Ware ist schon verpackt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Alte Kühlschränke verbrauchen oft doppelt so viel Strom wie neue.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.consequence,
                statement: 'Neue Kühlschränke brauchen weniger Strom.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Suppe ist kalorienarm, denn sie wird ohne Sahne gekocht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.jeDesto,
                statement: 'In der Suppe ist keine Sahne.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Von meinem Chef bekomme ich selten Anerkennung.',
                ),
                ListeningLine('Bei uns ist das zum Glück anders.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.relativeDative,
                statement: 'Der Chef der ersten Person lobt sie oft.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wenn die Festplatte voll ist, kannst du die Fotos auf meinen Computer kopieren.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: B1Lesson.relativePrepositions,
                statement:
                    'Die zwei können die Fotos an einem anderen Ort speichern.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich hätte den Zug nehmen sollen. Auf der Autobahn war ein langer Stau.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: B1Lesson.pastSubjunctive,
                statement: 'Die Person ist mit dem Zug gefahren.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Es ist mir rätselhaft, wie er ohne Schlüssel in die Wohnung gekommen ist.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h21',
                lessonId: B1Lesson.assumptions,
                statement: 'Die Person versteht nicht, wie er hineinkam.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Reisende nach Salzburg müssen heute in München umsteigen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h22',
                lessonId: B1Lesson.adjectivalNouns,
                statement: 'Der Zug fährt direkt nach Salzburg.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In einer Demokratie kann jeder eine Partei gründen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h23',
                lessonId: B1Lesson.reportedSpeech,
                statement: 'In einer Demokratie darf man eine Partei gründen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Partei ist klein, aber wir hatten letztes Jahr viele neue Mitglieder.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h24',
                lessonId: B1Lesson.reportedSpeech,
                statement:
                    'Die Partei hat letztes Jahr viele Mitglieder verloren.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Standpunkt ist: Hausaufgaben helfen nicht.',
                ),
                ListeningLine('Da bin ich anderer Meinung.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h25',
                lessonId: B1Lesson.arguments,
                statement: 'Die beiden haben die gleiche Meinung.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
