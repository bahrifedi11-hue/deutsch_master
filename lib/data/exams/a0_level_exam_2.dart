import '../../models/exam.dart';
import 'a0_lesson_ids.dart';

/// الامتحان الشامل 2 لمستوى A0. محتوى أصلي، والأسماء والأماكن خيالية.
const a0LevelExam2 = LevelExam(
  id: 'a0-level-exam-2',
  levelCode: 'A0',
  number: 2,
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
              question: 'Wir ___ heute sehr müde.',
              options: ['seid', 'ist', 'sind'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A0Lesson.seinHaben,
              question: 'Ihr ___ Hunger.',
              options: ['habt', 'haben', 'hat'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A0Lesson.pronouns,
              question: '___ trinkst Wasser.',
              options: ['Ich', 'Du', 'Er'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A0Lesson.family,
              question: 'Das ist ___ Vater.',
              options: ['meine', 'meinen', 'mein'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A0Lesson.wQuestions,
              question: '___ ist das? – Das ist Herr Klein.',
              options: ['Wer', 'Was', 'Wo'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A0Lesson.introductions,
              question: 'Ich ___ aus Österreich.',
              options: ['kommst', 'komme', 'kommt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A0Lesson.days,
              question: '___ Montag lerne ich Deutsch.',
              options: ['Im', 'Um', 'Am'],
              answer: 2,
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
              question: 'Wir zählen: eins, zwei, …',
              options: ['drei', 'dreizehn', 'zwölf'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A0Lesson.days,
              question: 'Der erste Monat im Jahr ist …',
              options: ['Juni', 'Januar', 'Juli'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A0Lesson.colors,
              question: 'Die Sonne ist …',
              options: ['blau', 'gelb', 'lila'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A0Lesson.greetings,
              question: 'Sie gehen nach Hause. Sie sagen: …',
              options: ['Hallo!', 'Guten Morgen!', 'Tschüss!'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A0Lesson.alphabet,
              question: 'S – C – H – U – L – E = …',
              options: ['Schule', 'Schuhe', 'Schale'],
              answer: 0,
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
                  'Hallo! Mein Name ist Yara. Ich bin zwanzig Jahre alt und '
                  'komme aus Syrien. Jetzt wohne ich in Deutschland, in '
                  'Kassel. Ich lerne Deutsch in der Schule „Lindenhof“. '
                  'Mein Vater ist Arzt, meine Mutter ist Lehrerin. Ich habe '
                  'ein neues Buch. Es ist rot.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A0Lesson.introductions,
              statement: 'Yara kommt aus Syrien.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A0Lesson.numbers,
              statement: 'Yara ist zwölf Jahre alt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A0Lesson.family,
              statement: 'Yaras Mutter ist Lehrerin.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A0Lesson.colors,
              statement: 'Das Buch ist blau.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Café Morgenrot',
              body:
                  'Frühstück: Montag bis Freitag, 7 bis 11 Uhr\nSamstag und '
                  'Sonntag: 9 bis 13 Uhr\nKaffee: 2 Euro\nWasser: 1 Euro',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: A0Lesson.days,
              question: 'Wann gibt es am Samstag Frühstück?',
              options: [
                'von 7 bis 11 Uhr',
                'von 9 bis 13 Uhr',
                'am Samstag gibt es kein Frühstück',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: A0Lesson.numbers,
              question: 'Was kostet ein Wasser?',
              options: ['2 Euro', '11 Euro', '1 Euro'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A0Lesson.wQuestions,
              question: 'Welche Frage passt? „___ kostet der Kaffee?“',
              options: ['Wie viel', 'Wer', 'Wo'],
              answer: 0,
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
                  'Hallo Tom,\nich bin heute krank und müde. Ich komme '
                  'morgen nicht in den Kurs.\nTschüss!\nDein Ali',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: A0Lesson.seinHaben,
              statement: 'Ali ist krank.',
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
                ListeningLine('Guten Morgen, Frau Weber!'),
                ListeningLine('Guten Morgen! Wie geht\'s?', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A0Lesson.greetings,
                question: 'Wann sprechen die Personen?',
                options: ['am Abend', 'am Morgen', 'in der Nacht'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie ist die Nummer von deinem Handy?'),
                ListeningLine('Null, eins, sieben, zwei, drei.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A0Lesson.numbers,
                question: 'Wie ist die Nummer?',
                options: ['01732', '07123', '01723'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was macht ihr?'),
                ListeningLine('Wir lernen Deutsch.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A0Lesson.pronouns,
                question: 'Was machen die Personen?',
                options: [
                  'Sie lernen Deutsch.',
                  'Sie spielen Fußball.',
                  'Sie trinken Tee.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wann kommt der Zug?'),
                ListeningLine('Um zehn Uhr.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A0Lesson.wQuestions,
                question: 'Wann kommt der Zug?',
                options: ['um 2 Uhr', 'um 10 Uhr', 'um 12 Uhr'],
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
                  'Meine Familie ist klein. Ich habe eine Tochter. Sie '
                  'heißt Mia und ist fünf.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                lessonId: A0Lesson.family,
                statement: 'Die Person hat einen Sohn.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich habe Hunger. Hast du auch Hunger?'),
                ListeningLine('Nein, ich habe Durst.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h6',
                lessonId: A0Lesson.seinHaben,
                statement: 'Die zweite Person hat Durst.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Mein Name ist Huber: H – U – B – E – R.')],
              question: TrueFalseQuestion(
                id: 'h7',
                lessonId: A0Lesson.alphabet,
                statement: 'Der Name ist Hubert.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich heiße Karim. Ich wohne in Wien, aber ich komme aus '
                  'Ägypten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                lessonId: A0Lesson.introductions,
                statement: 'Karim kommt aus Österreich.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
