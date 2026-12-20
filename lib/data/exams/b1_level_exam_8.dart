import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 8 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam8 = LevelExam(
  id: 'b1-level-exam-8',
  levelCode: 'B1',
  number: 8,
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
              question: 'Wir ___ den ganzen Nachmittag im Garten, bis es dunkel wurde.',
              options: ['toben', 'tobten', 'getobt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.pastMixed,
              question: 'Ihr Durchbruch ___ erst, als sie schon fünfzig war.',
              options: ['kam', 'gekommen', 'kommte'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.pastPerfect,
              question: 'Nachdem er die Beule am Auto gesehen ___, rief er die Polizei.',
              options: ['war', 'hat', 'hatte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.genitive,
              question:
                  'Auf dem Familienfoto sieht man auch die Frau ___ Onkels.',
              options: ['meines', 'meinen', 'meinem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.genitivePrepositions,
              question: '___ eines Zuges fährt heute leider nur ein Ersatzbus.',
              options: ['Während', 'Statt', 'Trotz'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.nDeclension,
              question: 'Der ___ an die Prüfung macht mich nervös.',
              options: ['Gedankens', 'Gedanken', 'Gedanke'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.passivePresent,
              question: 'Die Türen ___ von einem Roboter lackiert.',
              options: ['werden', 'haben', 'wird'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.passivePast,
              question: 'Nach dem Überfall ___ drei Männer verhaftet worden.',
              options: ['ist', 'haben', 'sind'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.passiveModal,
              question: 'Die Koffer müssen am Zoll ___ werden.',
              options: ['kontrolliert', 'kontrollieren', 'kontrollierte'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.obwohl,
              question: 'Sie hat eine Medaille gewonnen, ___ ihr Gegner viel stärker war.',
              options: ['um', 'obwohl', 'trotzdem'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.purpose,
              question: 'Er übt sein Referat dreimal, ___ nichts zu vergessen.',
              options: ['statt', 'damit', 'um'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.ohneStatt,
              question: '___ den Gutscheincode zu benutzen, bezahlte sie den vollen Preis.',
              options: ['Um', 'Statt', 'Damit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.consequence,
              question: 'Zieh den Stecker heraus, ___ das Gerät keinen Strom mehr verbraucht.',
              options: ['sodass', 'ohne', 'indem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Wir gehen heute ___ in die Oper oder ins Kino.',
              options: ['weder', 'entweder', 'sowohl'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.jeDesto,
              question:
                  'Je ___ du naschst, desto mehr Hunger hast du beim Essen.',
              options: ['weniger', 'wenig', 'am wenigsten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.verbsPrepAcc,
              question:
                  'Eine Partnerschaft besteht auch ___ Vertrauen und Treue.',
              options: ['auf', 'aus', 'an'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Er hat eine Phobie und fürchtet sich ___ Spinnen.',
              options: ['vor', 'über', 'für'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Die Hilfsorganisation ist ___ für jede Spende.',
              options: ['interessiert', 'dankbar', 'stolz'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.relativePrepositions,
              question:
                  'Das ist die Einstellung, ___ die ich dich gefragt habe.',
              options: ['nach', 'für', 'mit'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.relativeGenitive,
              question: 'Ich lese Krimis, ___ Ende man nicht sofort errät.',
              options: ['die', 'dessen', 'deren'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Vieles, ___ die Pendler erzählen, kenne ich auch.',
              options: ['was', 'die', 'wo'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.wishes,
              question: 'Wenn ich doch nur berühmt ___!',
              options: ['bin', 'hätte', 'wäre'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.pastSubjunctive,
              question: 'Das war leichtsinnig! Du ___ dich verletzen können.',
              options: ['würdest', 'hättest', 'wärst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.infinitive,
              question: 'Siehst du das Baby ___? Es ist schon ganz schnell!',
              options: ['gekrabbelt', 'zu krabbeln', 'krabbeln'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: B1Lesson.nounFormation,
              question: 'Für die ___ im Team brauchen alle etwas Geduld.',
              options: [
                'Zusammenarbeit',
                'Zusammenarbeitung',
                'Zusammenarbeitheit',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: B1Lesson.adjectiveFormation,
              question: 'Ohne Gewerkschaft wären die Arbeiter ___.',
              options: ['unmacht', 'machtbar', 'machtlos'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: B1Lesson.compounds,
              question: '___ Parken muss man hier eine App benutzen.',
              options: ['Zum', 'Vom', 'Am'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Das Amt hilft ___ bei der Einbürgerung.',
              options: ['Fremdes', 'Fremder', 'Fremden'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: B1Lesson.reportedSpeech,
              question: 'Der Minister ___ gestern in Madrid gewesen sein, sagen die Zeitungen.',
              options: ['soll', 'hat', 'sollst'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: B1Lesson.sentenceStructure,
              question: 'Der Betrieb, bei dem ich mich beworben habe, ___ noch Ausbildungsplätze.',
              options: ['habe', 'hat', 'haben'],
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
              lessonId: B1Lesson.pastIrregular,
              question: 'Jemanden aus dem Gefängnis holen heißt: ihn …',
              options: ['befreien', 'verurteilen', 'verhaften'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g32',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Sie ist sehr erfolgreich, spricht aber nie darüber. Sie ist …',
              options: ['stur', 'bescheiden', 'eitel'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g33',
              lessonId: B1Lesson.statePassive,
              question: 'Kleine Schäden an einer Wand reparieren heißt: sie …',
              options: ['bohren', 'überholen', 'ausbessern'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g34',
              lessonId: B1Lesson.daWoCompounds,
              question: 'Für einen Artikel sucht man viele Informationen. Das ist die …',
              options: ['Recherche', 'Werbung', 'Reichweite'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g35',
              lessonId: B1Lesson.unrealConditions,
              question: 'Wer wenig Müll macht und an die Zukunft der Erde denkt, lebt …',
              options: ['leichtsinnig', 'chaotisch', 'nachhaltig'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g36',
              lessonId: B1Lesson.advice,
              question: 'Auf dem Sofa liegen, Musik hören und an nichts denken: So kann man …',
              options: [
                'sich entspannen',
                'sich weiterbilden',
                'sich bewerben',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g37',
              lessonId: B1Lesson.participles,
              question: 'Womit schlägt man Sahne?',
              options: [
                'mit dem Sieb',
                'mit dem Nudelholz',
                'mit dem Schneebesen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g38',
              lessonId: B1Lesson.relativeDative,
              question:
                  'Alle waren still und hörten begeistert zu. Ihre Rede war …',
              options: ['langweilig', 'beeindruckend', 'mangelhaft'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g39',
              lessonId: B1Lesson.passiveProcesses,
              question: 'Was entsteht im Garten aus Gemüseresten und Blättern?',
              options: ['Kompost', 'Pfand', 'Altglas'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g40',
              lessonId: B1Lesson.textConnectors,
              question: 'Er hat den Termin vergessen. ___ muss er nun lange warten. Welches Wort passt?',
              options: ['Einerseits', 'Folglich', 'Obwohl'],
              answer: 1,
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
              heading: 'Der siebzigste Geburtstag',
              body: 'Unser Vater wurde siebzig, und die ganze Familie kam. Die Kinder sollten ruhig sitzen, aber sie wollten nicht gehorchen. Sie wollten lieber toben. Also spielten wir draußen. Beim Essen hielt mein Onkel, der schon seit der Schulzeit mit meinem Vater befreundet ist, eine Rede. Er konnte alle beeindrucken, denn er sprach ohne Papier. „Du bist damals ein Risiko eingegangen, als du ohne Geld mit deiner Firma angefangen hast“, sagte er. „Und deine Treue zu deinen Freunden ist groß.“ Mein Vater hatte Tränen in den Augen. Danach machten wir ein Familienfoto. Alle, die miteinander verwandt sind, passten kaum ins Bild.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.pastRegular,
              statement: 'Die Kinder blieben brav am Tisch sitzen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.genitive,
              statement: 'Am Ende wurde ein Foto von der Familie gemacht.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.pastSubjunctive,
              statement:
                  'Als der Vater seine Firma gründete, hatte er viel Geld.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B1Lesson.verbsPrepAcc,
              statement:
                  'Der Onkel lobt den Vater, weil er ein guter Freund ist.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: B1Lesson.relativeDative,
              statement: 'Die Rede des Onkels war sehr gut.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Überfall nach zwei Jahren aufgeklärt',
              body: 'Waldheim. Die Polizei konnte einen alten Fall aufklären: Vor zwei Jahren hatten Unbekannte das Café am Brunnen überfallen. Ein Auto, mit dem die Täter geflohen waren, wurde jetzt in einer Garage entdeckt. Es hatte noch dieselbe Beule und denselben Kratzer an der Tür, die eine Zeugin beschrieben hatte. Für die Ermittler war das der wichtigste Beweis. Dem Besitzer des Autos droht nun eine lange Haftstrafe. Der Minister für Sicherheit gratulierte der Polizei. Das Café war nach dem Überfall geschlossen; der Wiederaufbau dauerte ein Jahr. In einer Umfrage sagten damals viele Einwohner, dass sie Angst haben.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.passivePast,
              question: 'Was ist vor zwei Jahren passiert?',
              options: ['ein Überfall', 'ein Verkehrsunfall', 'ein Brand'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.assumptions,
              question: 'Was half der Polizei besonders?',
              options: [
                'ein Foto im Internet',
                'das Auto mit der Beule',
                'ein Brief der Täter',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: B1Lesson.pastPerfect,
              question: 'Wer hatte das Auto genau beschrieben?',
              options: [
                'der Besitzer des Cafés',
                'der Minister',
                'eine Zeugin',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: B1Lesson.reportedSpeech,
              question: 'Was machte der Minister?',
              options: [
                'Er besuchte das Café.',
                'Er gratulierte der Polizei.',
                'Er kaufte das Auto.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Was dauerte ein Jahr?',
              options: [
                'der neue Aufbau des Cafés',
                'die Reise der Täter',
                'die Suche nach der Zeugin',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Wir bilden aus!',
              body: 'Der Handwerksbetrieb Sander sucht für September zwei Lehrlinge. Wir bauen Küchen. Schwere Teile trägt bei uns ein Roboter, aber das Lackieren machen wir noch mit der Hand. Du lernst, wie man misst, sägt und montiert und wie man alte Möbel ausbessert. Deine Noten sind uns nicht so wichtig. Komm lieber für ein paar Tage vorbei und zeig, was du kannst! Du bekommst im ersten Jahr 950 Euro brutto. Wir arbeiten gut mit der Gewerkschaft zusammen. Wer später studieren will, wird von uns unterstützt: Unser Chef ist Professor an der Hochschule für Holztechnik.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.sentenceStructure,
              statement: 'Der Betrieb bietet zwei Ausbildungsplätze an.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: B1Lesson.passivePresent,
              statement: 'Alles wird bei Sander von Robotern gemacht.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: B1Lesson.statePassive,
              statement: 'Die Lehrlinge lernen, alte Möbel zu reparieren.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: B1Lesson.adjectiveFormation,
              statement: 'Im ersten Jahr verdient man nichts.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: B1Lesson.purpose,
              statement: 'Der Chef arbeitet auch an einer Hochschule.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Mein neues Leben',
              body: 'Als Yara vor acht Jahren nach Linz kam, hatte sie große Sehnsucht nach ihrer Familie. Mittlerweile ist Linz ihr Zuhause. Schon früh zeigte sie Talent für Sprachen. Sie lernte in einem Jahr Deutsch und half dann anderen im Amt. „Die Willkommenskultur in unserem Viertel war stark“, erzählt sie. „Ohne diesen Zusammenhalt hätte ich es nicht geschafft.“ Letzte Woche war ihre Einbürgerung. „Ich wollte nie berühmt werden oder in einem Paradies leben“, lacht sie. „Ich wollte einfach nur dazugehören.“ Sie gehört einer Minderheit an, aber sie fühlt sich nicht mehr fremd.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Was war letzte Woche?',
              options: [
                'Yara heiratete.',
                'Yara bekam einen neuen Pass.',
                'Yara zog nach Linz.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.timeClauses,
              question: 'Wie fühlte sich Yara am Anfang?',
              options: [
                'Sie hatte keine Gefühle.',
                'Sie war sofort zu Hause.',
                'Sie vermisste ihre Familie.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.pastMixed,
              question: 'Was konnte Yara besonders gut?',
              options: ['malen', 'Sprachen lernen', 'kochen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: B1Lesson.nounFormation,
              question: 'Was hat Yara sehr geholfen?',
              options: [
                'dass die Menschen zusammenhielten',
                'dass ihre Familie kam',
                'dass sie viel Geld hatte',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: B1Lesson.wishes,
              question: 'Was wünschte sich Yara?',
              options: [
                'eine Insel zu kaufen',
                'zu den Menschen dort zu gehören',
                'bekannt zu sein',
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
              heading: 'Elternabend an der Ganztagsschule',
              body: 'Auf der Tagesordnung des Elternabends standen drei Punkte. Beim ersten Tagesordnungspunkt ging es um das Essen. Es soll frischer werden. Dann sprachen wir über Maßnahmen gegen den vielen Müll: Die Kinder sammeln Essensreste nun für den Kompost, denn auch Lebensmittel sind eine Ressource. Beim dritten Punkt gab es Streit. Einige Eltern wollen die Ganztagsschule nur an drei Tagen. Das Gegenargument der Lehrerin: Viele Eltern arbeiten bis fünf Uhr. Eine Entscheidung gab es noch nicht. Eine Mutter möchte eine Hilfsorganisation unterstützen und sucht dafür alte Schulbücher.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r21',
              lessonId: B1Lesson.nounVerb,
              question: 'Wie viele Themen hatte der Elternabend?',
              options: ['fünf', 'eines', 'drei'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r22',
              lessonId: B1Lesson.passiveProcesses,
              question: 'Was passiert jetzt mit den Essensresten?',
              options: [
                'Die Kinder nehmen sie mit.',
                'Sie kommen auf den Kompost.',
                'Man gibt sie den Tieren.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r23',
              lessonId: B1Lesson.arguments,
              question: 'Worüber waren sich die Eltern nicht einig?',
              options: [
                'über die Noten',
                'über die Farbe der Schule',
                'über die Zahl der langen Schultage',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r24',
              lessonId: B1Lesson.unrealConditions,
              question: 'Was möchte die Schule vermeiden?',
              options: ['Müll', 'Lärm', 'Unfälle'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r25',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Was sucht eine Mutter?',
              options: ['eine Arbeit', 'alte Bücher', 'neue Möbel'],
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
                  'Meine Katze ist weg! Wer sie findet, bekommt eine Belohnung von fünfzig Euro.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastIrregular,
                question: 'Wer bekommt fünfzig Euro?',
                options: [
                  'die Person, die die Katze findet',
                  'der Tierarzt',
                  'die Katze',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Zug nach Passau fällt aus. Der Ersatzbus wartet an Haltestelle vier.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.genitivePrepositions,
                question: 'Wie kommt man heute nach Passau?',
                options: ['mit dem Schiff', 'mit dem Zug', 'mit dem Bus'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was gibt dir Kraft, wenn es dir schlecht geht?'),
                ListeningLine('Mein Glaube und meine Familie.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.nDeclension,
                question: 'Was hilft der Person?',
                options: ['die Arbeit', 'der Glaube', 'der Sport'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Bruder ist leider sehr nachtragend. Er spricht seit drei Jahren nicht mit mir.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.adjectiveEndings,
                question: 'Wie ist der Bruder?',
                options: [
                  'Er kann nicht vergeben.',
                  'Er ist sehr lustig.',
                  'Er ist immer pünktlich.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wer die Regeln nicht befolgt, muss das Schwimmbad verlassen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.passiveModal,
                question: 'Wer muss gehen?',
                options: [
                  'alle Kinder',
                  'wer sich nicht an die Regeln hält',
                  'wer nicht schwimmen kann',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie stark war die Gegnerin?'),
                ListeningLine(
                  'Sehr stark! Aber ich habe trotzdem die Medaille.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.obwohl,
                question: 'Was hat die Person bekommen?',
                options: ['eine Medaille', 'eine Absage', 'einen Ball'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Rücksendung ist kostenlos. Das Formular liegt im Paket.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.ohneStatt,
                question: 'Wo ist das Formular?',
                options: ['bei der Post', 'im Internet', 'im Paket'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unsere Stromrechnung ist dieses Jahr fast doppelt so hoch.',
                ),
                ListeningLine('Dann lass uns sparen!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.consequence,
                question: 'Was ist teurer geworden?',
                options: ['die Miete', 'der Strom', 'das Wasser'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Orchester spielt heute im Park. Bei Regen gehen wir in die Halle.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.twoPartConnectors,
                question: 'Wo ist das Konzert bei Regen?',
                options: ['Es fällt aus.', 'im Park', 'in der Halle'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Abends nasche ich immer.'),
                ListeningLine('Versuch es doch mal mit Obst!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: B1Lesson.jeDesto,
                question: 'Was empfiehlt die zweite Person?',
                options: ['Obst', 'Schokolade', 'Wasser'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Keine Angst, der Hund will dich nicht bedrohen. Er möchte nur spielen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                lessonId: B1Lesson.verbsPrepDat,
                question: 'Was möchte der Hund?',
                options: ['schlafen', 'spielen', 'fressen'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wenn das Programm wieder abstürzen sollte, rufen Sie mich einfach an.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h12',
                lessonId: B1Lesson.relativePrepositions,
                question: 'Wann soll man anrufen?',
                options: [
                  'wenn das Programm nicht mehr läuft',
                  'wenn man fertig ist',
                  'jeden Morgen',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wohnst du in der Stadt?'),
                ListeningLine(
                  'Nein, ich pendle jeden Tag. Eine Stunde hin, eine zurück.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h13',
                lessonId: B1Lesson.relativeWoWas,
                question: 'Wie lange fährt die Person am Tag?',
                options: ['eine Stunde', 'zwei Stunden', 'gar nicht'],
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
                  'Seitdem ich einen Hund habe, gehe ich jeden Tag spazieren.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.timeClauses,
                statement: 'Die Person geht heute öfter spazieren als früher.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der alte Brunnen auf dem Markt ist leider trocken.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.genitiveOrVon,
                statement: 'Im Brunnen ist kein Wasser.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('In welchem Netzwerk bist du?'),
                ListeningLine(
                  'In keinem. Ich treffe meine Freunde lieber.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.daWoCompounds,
                statement: 'Die zweite Person ist oft online.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der letzte Tagesordnungspunkt entfällt, weil Herr Busch krank ist.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.nounVerb,
                statement: 'Alle Punkte werden heute besprochen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für Literatur hatte ich in der Schule kein Interesse, heute lese ich jeden Abend.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.relativeGenitive,
                statement: 'Die Person liest heute gern.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'So wird das Fleisch knusprig: Erst in heißem Öl braten, dann in den Ofen!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: B1Lesson.participles,
                statement: 'Das Fleisch wird nur im Ofen gemacht.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zur Entspannung höre ich Musik. Das hilft mir mehr als Sport.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: B1Lesson.advice,
                statement: 'Musik hilft der Person, ruhig zu werden.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das kann nicht Herr Vogel gewesen sein, er war den ganzen Tag bei uns.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h21',
                lessonId: B1Lesson.assumptions,
                statement: 'Die Person denkt, dass es Herr Vogel war.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wo ist der Schnuller? Ohne ihn schläft Emil nicht ein!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h22',
                lessonId: B1Lesson.infinitive,
                statement: 'Emil braucht zum Schlafen seinen Schnuller.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Auf dieser Autobahn gibt es kein Tempolimit, aber fahr bitte trotzdem langsam!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h23',
                lessonId: B1Lesson.compounds,
                statement: 'Man darf hier nur hundert fahren.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Schulessen sollte kostenlos sein.'),
                ListeningLine(
                  'Dein Gegenargument zum Preis kenne ich, aber ich bin auch dafür.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h24',
                lessonId: B1Lesson.arguments,
                statement: 'Beide sind für kostenloses Essen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach der Bestellung bekommen Sie eine Bestätigung per E-Mail.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h25',
                lessonId: B1Lesson.textConnectors,
                statement: 'Die Bestätigung kommt mit der Post.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
