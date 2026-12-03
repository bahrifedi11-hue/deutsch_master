import '../../models/exam.dart';
import 'a0_lesson_ids.dart';

/// الامتحان الشامل 6 لمستوى A0. محتوى أصلي، والأسماء والأماكن خيالية.
const a0LevelExam6 = LevelExam(
  id: 'a0-level-exam-6',
  levelCode: 'A0',
  number: 6,
  sections: [
    GrammarSection(
      timeLimit: Duration(minutes: 15),
      parts: [
        QuestionPart(
          title: 'Teil 1 · Grammatik',
          instruction: 'اختر الكلمة المناسبة للفراغ.',
          questions: [
            ChoiceQuestion(
              id: 'g1',
              lessonId: A0Lesson.seinHaben,
              question: 'Wo ___ mein Schlüssel?',
              options: ['ist', 'hat', 'bist'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A0Lesson.seinHaben,
              question: 'Hast du Durst? – Ja, ich ___ Durst.',
              options: ['bin', 'habe', 'hat'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A0Lesson.pronouns,
              question: 'Ihr ___ heute Pizza.',
              options: ['essen', 'isst', 'esst'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A0Lesson.family,
              question: 'Das ist ___ Großmutter.',
              options: ['meine', 'mein', 'meinem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A0Lesson.wQuestions,
              question: '___ heißt dein Hund? – Bello.',
              options: ['Was', 'Wie', 'Wer'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A0Lesson.introductions,
              question: 'Er ___ in Berlin. Er hat dort eine Wohnung.',
              options: ['wohnst', 'wohne', 'wohnt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A0Lesson.days,
              question: '___ Wochenende spielen wir Fußball.',
              options: ['Am', 'Im', 'Um'],
              answer: 0,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g8',
              lessonId: A0Lesson.numbers,
              question: 'sieben + acht = …',
              options: ['fünfzig', 'fünfzehn', 'sechzehn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A0Lesson.colors,
              question: 'Rot und Weiß zusammen: das ist …',
              options: ['lila', 'grau', 'rosa'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A0Lesson.alphabet,
              question: 'Man schläft im …',
              options: ['Bett', 'Fenster', 'Ball'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A0Lesson.greetings,
              question: 'Sie sehen Ihren Freund morgen wieder. Sie sagen: …',
              options: ['Guten Morgen!', 'Bis morgen!', 'Willkommen!'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A0Lesson.days,
              question: 'Juni, Juli, …',
              options: ['April', 'Januar', 'August'],
              answer: 2,
            ),
          ],
        ),
      ],
    ),
    ReadingSection(
      timeLimit: Duration(minutes: 15),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              body:
                  'Am Wochenende fahre ich mit dem Fahrrad zum Meer. Der '
                  'Himmel ist blau und die Sonne scheint. Meine Freundin '
                  'Ella kommt auch. Wir schwimmen, lesen und machen Sport. '
                  'Am Sonntag sind wir müde, aber glücklich.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A0Lesson.colors,
              statement: 'Der Himmel ist grau.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A0Lesson.greetings,
              statement: 'Ella ist eine Freundin.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A0Lesson.pronouns,
              statement: 'Sie lesen am Meer.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A0Lesson.seinHaben,
              statement: 'Am Sonntag sind sie wütend.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Kino Sternenhof',
              body:
                  'Freitag: „Der rote Ball“, 18 Uhr\nSamstag: „Blaue '
                  'Wolken“, 20 Uhr\nKinder bis 12 Jahre: 5 '
                  'Euro\nErwachsene: 9 Euro',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: A0Lesson.days,
              question: 'Wann läuft der Film „Blaue Wolken“?',
              options: ['am Freitag', 'am Sonntag', 'am Samstag'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: A0Lesson.numbers,
              question: 'Was kostet die Karte für ein Kind?',
              options: ['5 Euro', '9 Euro', '12 Euro'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A0Lesson.wQuestions,
              question: 'Um wie viel Uhr beginnt „Der rote Ball“?',
              options: ['um 20 Uhr', 'um 18 Uhr', 'um 8 Uhr'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجملة صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Nachricht',
              body:
                  'Liebe Ella,\nalles Gute zum Geburtstag! Wie alt bist du '
                  'jetzt? Achtzehn?\nDein Max',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: A0Lesson.wQuestions,
              statement: 'Max fragt: Wie alt bist du?',
              answer: true,
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      timeLimit: Duration(minutes: 15),
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'استمع إلى الحوار القصير، ثم اختر الإجابة الصحيحة.',
          items: [
            ListeningItem(
              lines: [
                ListeningLine('Sprichst du Französisch?'),
                ListeningLine('Nein, aber ich spreche Englisch.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A0Lesson.introductions,
                question: 'Welche Sprache spricht die Person?',
                options: ['Französisch', 'Arabisch', 'Englisch'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was machst du am Samstag?'),
                ListeningLine(
                  'Ich koche mit meiner Mutter. Das ist eine gute Idee!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A0Lesson.pronouns,
                question: 'Was macht die Person am Samstag?',
                options: ['Sie kocht.', 'Sie schläft.', 'Sie fährt Fahrrad.'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie viele Kinder haben Sie?'),
                ListeningLine('Wir haben vier Kinder.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A0Lesson.numbers,
                question: 'Wie viele Kinder hat die Familie?',
                options: ['14', '4', '40'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist dein Auto weiß?'),
                ListeningLine('Nein, es ist schwarz.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A0Lesson.colors,
                question: 'Welche Farbe hat das Auto?',
                options: ['weiß', 'grau', 'schwarz'],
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
                  'Am Sonntag besuche ich meine Tante und meinen Cousin.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                lessonId: A0Lesson.family,
                statement: 'Die Person besucht den Onkel.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Der Zug nach Hamburg kommt um acht Uhr.')],
              question: TrueFalseQuestion(
                id: 'h6',
                lessonId: A0Lesson.alphabet,
                statement: 'Der Bus kommt um acht Uhr.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Nachbarin heißt Frau Kaya. Sie kommt aus Ägypten. '
                  'Ihr Mann ist auch mein Nachbar.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                lessonId: A0Lesson.introductions,
                statement: 'Frau Kaya ist die Nachbarin.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Baby von meiner Schwester ist mein Neffe. Er heißt '
                  'Adam.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                lessonId: A0Lesson.family,
                statement: 'Adam ist ein Junge, kein Mädchen.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
