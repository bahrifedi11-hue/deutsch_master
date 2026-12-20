import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 8 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam8 = LevelExam(
  id: 'b1-level-exam-8',
  levelCode: 'B1',
  number: 8,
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
              lessonId: B1Lesson.pastMixed,
              question: 'Ihr Durchbruch ___ erst, als sie schon fünfzig war.',
              options: ['kommte', 'kam', 'gekommen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.pastPerfect,
              question: 'Nachdem er die Beule am Auto gesehen ___, rief er die Polizei.',
              options: ['hatte', 'hat', 'war'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.genitive,
              question:
                  'Auf dem Familienfoto sieht man auch die Frau ___ Onkels.',
              options: ['meinem', 'meinen', 'meines'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.genitivePrepositions,
              question: '___ eines Zuges fährt heute leider nur ein Ersatzbus.',
              options: ['Statt', 'Während', 'Trotz'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.nDeclension,
              question: 'Der ___ an die Prüfung macht mich nervös.',
              options: ['Gedankens', 'Gedanke', 'Gedanken'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.purpose,
              question: 'Er übt sein Referat dreimal, ___ nichts zu vergessen.',
              options: ['statt', 'damit', 'um'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.ohneStatt,
              question: '___ den Gutscheincode zu benutzen, bezahlte sie den vollen Preis.',
              options: ['Statt', 'Damit', 'Um'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.consequence,
              question: 'Zieh den Stecker heraus, ___ das Gerät keinen Strom mehr verbraucht.',
              options: ['ohne', 'indem', 'sodass'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.jeDesto,
              question:
                  'Je ___ du naschst, desto mehr Hunger hast du beim Essen.',
              options: ['weniger', 'wenig', 'am wenigsten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.verbsPrepAcc,
              question:
                  'Eine Partnerschaft besteht auch ___ Vertrauen und Treue.',
              options: ['an', 'aus', 'auf'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.verbsPrepDat,
              question: 'Er hat eine Phobie und fürchtet sich ___ Spinnen.',
              options: ['für', 'über', 'vor'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.relativePrepositions,
              question:
                  'Das ist die Einstellung, ___ die ich dich gefragt habe.',
              options: ['für', 'nach', 'mit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.relativeGenitive,
              question: 'Ich lese Krimis, ___ Ende man nicht sofort errät.',
              options: ['deren', 'die', 'dessen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Vieles, ___ die Pendler erzählen, kenne ich auch.',
              options: ['wo', 'was', 'die'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.infinitive,
              question: 'Siehst du das Baby ___? Es ist schon ganz schnell!',
              options: ['krabbeln', 'zu krabbeln', 'gekrabbelt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Das Amt hilft ___ bei der Einbürgerung.',
              options: ['Fremder', 'Fremden', 'Fremdes'],
              answer: 1,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g17',
              lessonId: B1Lesson.pastIrregular,
              question: 'Jemanden aus dem Gefängnis holen heißt: ihn …',
              options: ['befreien', 'verurteilen', 'verhaften'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.statePassive,
              question: 'Kleine Schäden an einer Wand reparieren heißt: sie …',
              options: ['überholen', 'ausbessern', 'bohren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.daWoCompounds,
              question: 'Für einen Artikel sucht man viele Informationen. Das ist die …',
              options: ['Recherche', 'Reichweite', 'Werbung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.unrealConditions,
              question: 'Wer wenig Müll macht und an die Zukunft der Erde denkt, lebt …',
              options: ['chaotisch', 'leichtsinnig', 'nachhaltig'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.advice,
              question: 'Auf dem Sofa liegen, Musik hören und an nichts denken: So kann man …',
              options: [
                'sich entspannen',
                'sich bewerben',
                'sich weiterbilden',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.participles,
              question: 'Womit schlägt man Sahne?',
              options: [
                'mit dem Nudelholz',
                'mit dem Sieb',
                'mit dem Schneebesen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.relativeDative,
              question:
                  'Alle waren still und hörten begeistert zu. Ihre Rede war …',
              options: ['mangelhaft', 'beeindruckend', 'langweilig'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.textConnectors,
              question: 'Er hat den Termin vergessen. ___ muss er nun lange warten. Welches Wort passt?',
              options: ['Einerseits', 'Obwohl', 'Folglich'],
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
              lessonId: B1Lesson.pastSubjunctive,
              statement:
                  'Als der Vater seine Firma gründete, hatte er viel Geld.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.verbsPrepAcc,
              statement:
                  'Der Onkel lobt den Vater, weil er ein guter Freund ist.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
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
              id: 'r5',
              lessonId: B1Lesson.passivePast,
              question: 'Was ist vor zwei Jahren passiert?',
              options: ['ein Überfall', 'ein Brand', 'ein Verkehrsunfall'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r6',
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
              id: 'r7',
              lessonId: B1Lesson.reportedSpeech,
              question: 'Was machte der Minister?',
              options: [
                'Er gratulierte der Polizei.',
                'Er kaufte das Auto.',
                'Er besuchte das Café.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Was dauerte ein Jahr?',
              options: [
                'die Suche nach der Zeugin',
                'die Reise der Täter',
                'der neue Aufbau des Cafés',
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
              heading: 'Wir bilden aus!',
              body: 'Der Handwerksbetrieb Sander sucht für September zwei Lehrlinge. Wir bauen Küchen. Schwere Teile trägt bei uns ein Roboter, aber das Lackieren machen wir noch mit der Hand. Du lernst, wie man misst, sägt und montiert und wie man alte Möbel ausbessert. Deine Noten sind uns nicht so wichtig. Komm lieber für ein paar Tage vorbei und zeig, was du kannst! Du bekommst im ersten Jahr 950 Euro brutto. Wir arbeiten gut mit der Gewerkschaft zusammen. Wer später studieren will, wird von uns unterstützt: Unser Chef ist Professor an der Hochschule für Holztechnik.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B1Lesson.sentenceStructure,
              statement: 'Der Betrieb bietet zwei Ausbildungsplätze an.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B1Lesson.passivePresent,
              statement: 'Alles wird bei Sander von Robotern gemacht.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.adjectiveFormation,
              statement: 'Im ersten Jahr verdient man nichts.',
              answer: false,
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
              id: 'r12',
              lessonId: B1Lesson.timeClauses,
              question: 'Wie fühlte sich Yara am Anfang?',
              options: [
                'Sie vermisste ihre Familie.',
                'Sie hatte keine Gefühle.',
                'Sie war sofort zu Hause.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B1Lesson.pastMixed,
              question: 'Was konnte Yara besonders gut?',
              options: ['malen', 'Sprachen lernen', 'kochen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B1Lesson.nounFormation,
              question: 'Was hat Yara sehr geholfen?',
              options: [
                'dass die Menschen zusammenhielten',
                'dass sie viel Geld hatte',
                'dass ihre Familie kam',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r15',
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
              id: 'r16',
              lessonId: B1Lesson.passiveProcesses,
              question: 'Was passiert jetzt mit den Essensresten?',
              options: [
                'Man gibt sie den Tieren.',
                'Die Kinder nehmen sie mit.',
                'Sie kommen auf den Kompost.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.arguments,
              question: 'Worüber waren sich die Eltern nicht einig?',
              options: [
                'über die Zahl der langen Schultage',
                'über die Noten',
                'über die Farbe der Schule',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.adjectivesPrep,
              question: 'Was sucht eine Mutter?',
              options: ['neue Möbel', 'eine Arbeit', 'alte Bücher'],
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
                ListeningLine('Was gibt dir Kraft, wenn es dir schlecht geht?'),
                ListeningLine('Mein Glaube und meine Familie.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.nDeclension,
                question: 'Was hilft der Person?',
                options: ['die Arbeit', 'der Sport', 'der Glaube'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Bruder ist leider sehr nachtragend. Er spricht seit drei Jahren nicht mit mir.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.adjectiveEndings,
                question: 'Wie ist der Bruder?',
                options: [
                  'Er ist sehr lustig.',
                  'Er kann nicht vergeben.',
                  'Er ist immer pünktlich.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wer die Regeln nicht befolgt, muss das Schwimmbad verlassen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.passiveModal,
                question: 'Wer muss gehen?',
                options: [
                  'wer sich nicht an die Regeln hält',
                  'wer nicht schwimmen kann',
                  'alle Kinder',
                ],
                answer: 0,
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
                id: 'h5',
                lessonId: B1Lesson.obwohl,
                question: 'Was hat die Person bekommen?',
                options: ['eine Absage', 'eine Medaille', 'einen Ball'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Rücksendung ist kostenlos. Das Formular liegt im Paket.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.ohneStatt,
                question: 'Wo ist das Formular?',
                options: ['im Paket', 'bei der Post', 'im Internet'],
                answer: 0,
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
                id: 'h7',
                lessonId: B1Lesson.consequence,
                question: 'Was ist teurer geworden?',
                options: ['das Wasser', 'der Strom', 'die Miete'],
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
                id: 'h8',
                lessonId: B1Lesson.twoPartConnectors,
                question: 'Wo ist das Konzert bei Regen?',
                options: ['Es fällt aus.', 'im Park', 'in der Halle'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wenn das Programm wieder abstürzen sollte, rufen Sie mich einfach an.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.relativePrepositions,
                question: 'Wann soll man anrufen?',
                options: [
                  'jeden Morgen',
                  'wenn das Programm nicht mehr läuft',
                  'wenn man fertig ist',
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
                ListeningLine('In welchem Netzwerk bist du?'),
                ListeningLine(
                  'In keinem. Ich treffe meine Freunde lieber.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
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
                id: 'h11',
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
                id: 'h12',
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
                id: 'h13',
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
                id: 'h14',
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
                id: 'h15',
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
                id: 'h16',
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
                id: 'h17',
                lessonId: B1Lesson.compounds,
                statement: 'Man darf hier nur hundert fahren.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach der Bestellung bekommen Sie eine Bestätigung per E-Mail.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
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
