import '../../models/exam.dart';
import 'b2_lesson_ids.dart';

/// الامتحان الشامل 4 لمستوى B2. محتوى أصلي، والأسماء والأماكن خيالية.
const b2LevelExam4 = LevelExam(
  id: 'b2-level-exam-4',
  levelCode: 'B2',
  number: 4,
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
              lessonId: B2Lesson.concessiveConnectors,
              question: 'Der Laptop ist gut. Er ist ___ ziemlich schwer.',
              options: ['allerdings', 'nämlich', 'deshalb'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B2Lesson.adversativeClauses,
              question:
                  'Mein Bruder liebt das Land, ich ___ brauche die Großstadt.',
              options: ['während', 'hingegen', 'sondern'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B2Lesson.passiveAllTenses,
              question: 'Vor hundert Jahren ___ diese Krankheit noch nicht geheilt werden.',
              options: ['hatte', 'war', 'konnte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B2Lesson.impersonalPassive,
              question: 'In der Bibliothek ___ nicht laut gesprochen werden.',
              options: ['muss', 'ist', 'darf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B2Lesson.konjunktivOnePresent,
              question: 'Die Redakteurin sagte, sie ___ nichts von der Sache.',
              options: ['wissen', 'gewusst', 'wisse'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B2Lesson.subjectivePast,
              question: 'Das Licht ist aus und die Tür ist zu. Sie ___ schon gegangen sein.',
              options: ['will', 'muss', 'darf'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B2Lesson.nominalCausal,
              question: '___ des Rückgangs der Preise freuten sich die Kunden.',
              options: ['Wegen', 'Weil', 'Obwohl'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B2Lesson.genitivePrepositionsTwo,
              question: '___ der hohen Kosten wird das Projekt verschoben.',
              options: ['Anhand', 'Zugunsten', 'Angesichts'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B2Lesson.extendedParticipleTwo,
              question: 'Die von der Galerie ___ Vernissage war gut besucht.',
              options: ['organisierte', 'organisierende', 'organisiert'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B2Lesson.apposition,
              question: 'Wir sprachen mit Frau Ott, ___ Gründerin des Vereins.',
              options: ['der', 'die', 'den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B2Lesson.verbsPrepTwo,
              question: 'Jeder kann etwas zum Umweltschutz ___.',
              options: ['betragen', 'beitragen', 'vertragen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B2Lesson.middleField,
              question: 'Wo ist das Buch? – Ich habe ___ gestern gegeben.',
              options: ['ihr es', 'es sie', 'es ihr'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B2Lesson.modalParticles,
              question: 'Das ist ___ so. Da kann man nichts machen.',
              options: ['halt', 'denn', 'etwa'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B2Lesson.habenZuBrauchen,
              question: 'Wer sich melden will, ___ das bis Ende Mai zu tun. Dann beginnt der Freiwilligendienst.',
              options: ['ist', 'hat', 'muss'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B2Lesson.comparisons,
              question: 'Ihr kommt alle? ___ besser! Das Fest wird mit keinem anderen vergleichbar sein.',
              options: ['Je', 'Umso', 'Als'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B2Lesson.concessiveConditional,
              question: '___ du recht hast, solltest du dich entschuldigen.',
              options: ['Selbst wenn', 'Damit', 'Bevor'],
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
              lessonId: B2Lesson.temporalClauses,
              question: 'Eine Aufgabe erst morgen oder später machen: Das heißt, sie zu …',
              options: ['anpreisen', 'missbrauchen', 'aufschieben'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B2Lesson.konjunktivOnePast,
              question: 'Man wollte ihn anklagen, aber das Gericht sagt, dass er unschuldig ist. Das nennt man …',
              options: ['Rückgang', 'Freispruch', 'Neid'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B2Lesson.reportedQuestions,
              question: 'Die neue Kollegin ist aufgeschlossen und arbeitet gern mit anderen zusammen. Sie ist …',
              options: ['teamfähig', 'vergesslich', 'bürokratisch'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B2Lesson.prefixesBeEntEr,
              question:
                  'Etwas kaufen oder durch Lernen bekommen: Das heißt, es zu …',
              options: ['verschweigen', 'erwerben', 'bemängeln'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B2Lesson.nounsFromAdjectives,
              question: 'Der Mond, die Sonne und die Sterne sind im …',
              options: ['Reich', 'Bündnis', 'Weltall'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B2Lesson.foreignSuffixes,
              question: 'Wer immer nur an sich selbst denkt, zeigt …',
              options: ['Rührung', 'Egoismus', 'Lebenserfahrung'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B2Lesson.afterField,
              question: 'Unsere Gegner waren stärker. Sie waren uns …',
              options: ['vernetzt', 'zumutbar', 'überlegen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B2Lesson.idioms,
              question: 'Man kann mitten im Satz „den Faden verlieren“. Das bedeutet: Man …',
              options: [
                'weiß nicht mehr, was man sagen wollte.',
                'hat eine kaputte Jacke.',
                'spricht zu laut.',
              ],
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
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Über die Schlucht',
              body: 'Seit März führt eine neue Brücke über die Schlucht bei Hohenried: 300 Meter lang, 90 Meter hoch und nur einen Meter breit. Wer den Weg wagen will, braucht gute Nerven. „Bei Wind schwankt sie ein bisschen“, sagt die Planerin Vera Holl, „aber sie ist sicher.“ Fast wäre das Projekt am Budget gescheitert. Das größte Hindernis aber war die Angst der Leute im Tal vor zu vielen Touristen. Dagegen konnte man wenig einwenden. Deshalb dürfen heute nur 200 Menschen am Tag hinüber. Holl selbst geht jeden Sonntag über die Brücke, allein und mit geschlossenen Augen. „Das ist aber kein Tipp für Gäste“, sagt sie.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B2Lesson.unrealConsequence,
              statement: 'Bei Wind bewegt sich die Brücke.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B2Lesson.futureTwo,
              statement: 'Für die Brücke war immer genug Geld da.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B2Lesson.opinionEssay,
              statement:
                  'Die Leute im Tal hatten Angst vor zu vielen Besuchern.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B2Lesson.modalClauses,
              statement: 'Man darf die Brücke besuchen, ohne dass es eine Grenze gibt.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Zwei Leben, eine Ärztin',
              body: 'Ihre erste Laufbahn endete mit 35: Bis dahin war Dina Asadi Übersetzerin, und ihr Mann war Übersetzer. Dann wurde ihr Sohn krank. Den Krankheitsverlauf schrieb sie jeden Tag sorgfältig in ein Heft. „Irgendwann verstand ich mehr als mancher Arzt“, sagt sie. Als der Junge gesund war, ging sie an die medizinische Fakultät. Mit 44 war sie Ärztin. Der Beruf ist verantwortungsvoll. Ihr Wortschatz ist groß, aber bei Patienten bleibt sie bei der Umgangssprache. Alle schätzen, dass sie nicht um den heißen Brei reden will. „Lebenserfahrung ist auch Medizin“, meint sie. „Wer mir Vertrauen schenken soll, der muss mich verstehen.“ Ihr Sohn hingegen kann kein Blut sehen. Er ist Koch geworden.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B2Lesson.nominalTemporal,
              question: 'Was war Dina Asadi zuerst von Beruf?',
              options: ['Übersetzerin', 'Köchin', 'Lehrerin'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B2Lesson.generalizingRelative,
              question: 'Warum begann sie, sich für Medizin zu interessieren?',
              options: [
                'Sie war selbst krank.',
                'Ihr Mann war Arzt.',
                'Ihr Kind war krank.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B2Lesson.nounVerbTwo,
              question: 'Was mögen ihre Patienten an ihr?',
              options: [
                'Sie hat immer Zeit.',
                'Sie spricht klar und direkt.',
                'Sie schreibt alles auf.',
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
              heading: 'Wer pflegt, wer kocht?',
              body: 'Das Rollenbild von Mann und Frau hat sich verändert, aber nicht überall. Das Kreisdiagramm auf dieser Seite soll es veranschaulichen: In zwei von drei Familien kocht noch immer meistens die Frau. Die Erkenntnis ist nicht neu. Neu ist, dass sich viele Männer etwas anderes wünschen. „Meine Wertvorstellung ist anders als die meines Vaters“, sagt Jan, 32. „Aber wenn ich früher nach Hause will, um zu kochen, lachen die Kollegen.“ Man sollte das nicht tabuisieren, meint die Forscherin Ida Funk. Firmen könnten dazu beitragen, dass Väter Zeit für ihre Familie haben. Eine Fortbildung für Chefs wäre ein guter Anfang.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B2Lesson.describingGraphs,
              statement: 'In den meisten Familien kocht der Mann.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B2Lesson.negation,
              statement: 'Jans Kollegen finden es normal, dass er kochen will.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B2Lesson.citingSources,
              statement: 'Viele Männer hätten es gern anders.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B2Lesson.registerSummary,
              statement:
                  'Frau Funk wünscht sich, dass auch Chefs etwas lernen.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Ihr Paket ist unterwegs',
              body: 'So einfach geht es: Geben Sie auf unserer Seite Ihre Sendungsnummer ein, und Sie sehen, wo Ihr Paket gerade ist. Sie sind nicht zu Hause? Wählen Sie eine Abholstation in Ihrer Nähe. Dort liegt das Paket sieben Tage. Danach geht es zurück an den Absender. Für zerbrechliche Dinge übernehmen wir eine Haftung bis 500 Euro, wenn sie gut verpackt sind. Bitte überfliegen Sie die Regeln zur Verpackung nicht nur, sondern lesen Sie sie genau.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B2Lesson.receivePassive,
              question: 'Was passiert nach sieben Tagen?',
              options: [
                'Das Paket geht zurück.',
                'Das Paket kommt nach Hause.',
                'Man muss Geld bezahlen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B2Lesson.conditionalClauses,
              question: 'Wann zahlt die Firma bei einem Schaden?',
              options: [
                'wenn das Paket über 500 Euro wert war',
                'immer',
                'wenn das Paket gut verpackt war',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B2Lesson.prefixesVariable,
              question: 'Was soll man mit den Regeln tun?',
              options: [
                'sie unterschreiben',
                'sie genau lesen',
                'sie an den Absender schicken',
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
              heading: 'Junge Leute gehen, alte bleiben',
              body: 'Die Abwanderung aus dem Osten des Landes geht zurück. Ein Grund ist die gute Stadtplanung in Orten wie Falkenau: Arzt, Schule und Laden liegen dicht beieinander. „Die Grundversorgung muss stimmen, sonst zieht niemand her“, sagt die Bürgermeisterin. Ein Bündnis aus zwölf Gemeinden teilt sich nun sogar einen Kinderarzt. Auch ein Unternehmer aus dem Ort hilft. Er ist Gesellschafter einer Holzfirma und vermietet leere Büros für einen Euro im Monat. Das macht der Konkurrenz im Westen langsam Sorgen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r15',
              lessonId: B2Lesson.causalClauses,
              question: 'Was sagt der Text über Falkenau?',
              options: [
                'Es gibt dort keinen Laden.',
                'Alles Wichtige ist nah.',
                'Alle Büros sind sehr teuer.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r16',
              lessonId: B2Lesson.shorteningCompounds,
              question: 'Was machen die zwölf Gemeinden zusammen?',
              options: [
                'Sie bauen eine Holzfirma.',
                'Sie haben gemeinsam einen Arzt.',
                'Sie schließen ihre Schulen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B2Lesson.extendedParticipleOne,
              question: 'Wie hilft der Unternehmer?',
              options: [
                'mit Holz für neue Häuser',
                'mit einem neuen Laden',
                'mit sehr billigen Büros',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B2Lesson.adjectivesCases,
              question: 'Wie reagiert der Westen?',
              options: [
                'Er macht sich ein bisschen Sorgen.',
                'Er schickt Kinderärzte.',
                'Er freut sich sehr.',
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
                ListeningLine('Stimmt es, dass Frau Beck geht?'),
                ListeningLine(
                  'Das ist nur ein Gerücht. Sie hat gestern erst neue Möbel für ihr Büro bestellt.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B2Lesson.reportedSubstitutes,
                question: 'Was stimmt wahrscheinlich?',
                options: [
                  'Frau Beck hat gekündigt.',
                  'Frau Beck bleibt.',
                  'Frau Beck zieht um.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Der Mann am Telefon klang so nett.'),
                ListeningLine(
                  'Sei nicht so gutgläubig! Niemand verschenkt ein Auto.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B2Lesson.subjectiveSollenWollen,
                question: 'Was rät die Freundin?',
                options: [
                  'vorsichtig zu sein',
                  'das Auto zu nehmen',
                  'den Mann einzuladen',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Achten Sie im Gespräch auf Ihre Körpersprache: Sitzen Sie gerade, und sehen Sie Ihr Gegenüber an!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B2Lesson.asIf,
                question: 'Worum geht es?',
                options: [
                  'was man anziehen soll',
                  'wo man am besten sitzt',
                  'wie man im Gespräch wirkt',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Alle lachen noch. Was war denn los?'),
                ListeningLine(
                  'Der Pfarrer wollte „Liebe Gäste“ sagen und hat „Liebe Reste“ gesagt. Jeder kann sich versprechen!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B2Lesson.prefixesVerZerMiss,
                question: 'Warum lachen die Leute?',
                options: [
                  'Jemand hat ein falsches Wort gesagt.',
                  'Jemand ist gefallen.',
                  'Jemand hat einen Witz erzählt.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo ist meine Brille?'),
                ListeningLine('Auf deiner Nase, Opa!', voice: 1),
                ListeningLine('Ach, ich werde vergesslich.'),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B2Lesson.reflexiveDative,
                question: 'Wo ist die Brille?',
                options: [
                  'Opa trägt sie.',
                  'Sie liegt im Bad.',
                  'Sie ist kaputt.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach dem Ausbruch des Vulkans mussten alle Flugzeuge am Boden bleiben. Die Luft war voller Asche.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B2Lesson.functionsOfEs,
                question: 'Warum flogen keine Flugzeuge?',
                options: [
                  'wegen eines Streiks',
                  'wegen Nebel',
                  'wegen der Asche',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Gebrauchsanweisung ist fehlerhaft: Nach Schritt drei kommt Schritt fünf.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B2Lesson.adjectiveSuffixesTwo,
                question: 'Was stimmt nicht?',
                options: [
                  'Das Gerät fehlt.',
                  'Ein Schritt fehlt.',
                  'Die Schrift ist zu klein.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zwei Stunden Weg zur Arbeit sind nicht zumutbar, sagt das Amt. Sie müssen die Stelle nicht nehmen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B2Lesson.formalComplaintTwo,
                question: 'Warum muss man die Stelle nicht nehmen?',
                options: [
                  'Der Weg ist zu weit.',
                  'Der Lohn ist zu niedrig.',
                  'Die Arbeit ist zu schwer.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du das über die Königin gelesen?'),
                ListeningLine(
                  'In einem Boulevardblatt, ja. Gestern war sie krank, heute heiratet sie. Ich glaube kein Wort. Auch eine Königin braucht Privatsphäre!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B2Lesson.konjunktivOnePresent,
                question: 'Was denkt die Person über die Zeitung?',
                options: [
                  'Sie ist sehr seriös.',
                  'Man kann ihr nicht glauben.',
                  'Sie ist zu teuer.',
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
                  'In der Hektik am Morgen habe ich zwei verschiedene Schuhe angezogen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B2Lesson.temporalClauses,
                statement: 'Die Person hatte am Morgen viel Zeit.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei uns zu Hause ist alles vernetzt. Wenn das Internet ausfällt, geht nicht einmal das Licht an.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B2Lesson.lassenSich,
                statement: 'Ohne Internet hat die Familie ein Problem.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach dem Vortrag kam eine Zuhörerin zu mir und sagte, sie sei zum ersten Mal nicht eingeschlafen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B2Lesson.presentations,
                statement: 'Die Frau fand den Vortrag langweilig.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er hat um Verzeihung gebeten, und ich glaube, es war aufrichtig.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B2Lesson.infinitivePerfectPassive,
                statement: 'Die Person glaubt, dass er es ernst meint.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bitte lesen Sie die Sicherheitsregeln und unterschreiben Sie auf der letzten Seite. Ohne Unterschrift ist der Zutritt nicht erlaubt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B2Lesson.seinZu,
                statement: 'Man darf ohne Unterschrift hinein.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zwecks Anmeldung gehen Sie bitte ins Sekretariat, Zimmer 12. Die Begründung für Ihren Wechsel brauchen wir schriftlich.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B2Lesson.nominalConditional,
                statement: 'Man muss den Grund für den Wechsel aufschreiben.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zwei Stunden hat sie geredet und wollte doch nur sagen, dass sie Geld braucht!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B2Lesson.idioms,
                statement: 'Die Frau hat ihre Bitte sofort genannt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Umzugswagen vor uns war aus zehntausend Papierblumen gebaut. Die Kinder haben gestaunt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B2Lesson.impersonalPassive,
                statement: 'Der Wagen war mit Blumen aus Papier geschmückt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mit der Haltbarkeit unserer Straßen ist es nicht weit her. Die Straßen im alten Reich hielten zweitausend Jahre!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B2Lesson.subjectivePast,
                statement: 'Die alten Straßen hielten länger als die neuen.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
