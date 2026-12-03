import '../../models/exam.dart';
import 'a0_lesson_ids.dart';

/// الامتحان الشامل 8 لمستوى A0. محتوى أصلي، والأسماء والأماكن خيالية.
const a0LevelExam8 = LevelExam(
  id: 'a0-level-exam-8',
  levelCode: 'A0',
  number: 8,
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
              question: 'Meine Tante ___ zwei Hunde.',
              options: ['ist', 'haben', 'hat'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A0Lesson.seinHaben,
              question: 'Du ___ krank. Bleib zu Hause!',
              options: ['bist', 'ist', 'bin'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A0Lesson.pronouns,
              question: 'Wir ___ heute für die Familie.',
              options: ['kocht', 'kochen', 'kochst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A0Lesson.family,
              question: 'Ist das ___ Bruder, Lea?',
              options: ['deine', 'deinen', 'dein'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A0Lesson.wQuestions,
              question: '___ Geschwister hast du? – Zwei.',
              options: ['Wie viele', 'Wer', 'Wo'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A0Lesson.introductions,
              question: 'Ihr ___ aus Ägypten, oder?',
              options: ['kommen', 'kommt', 'kommst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A0Lesson.days,
              question: 'Mein Geburtstag ist ___ Freitag.',
              options: ['im', 'um', 'am'],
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
              question: '19 = …',
              options: ['neunzehn', 'neunzig', 'neun'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A0Lesson.colors,
              question: 'Rosen sind oft …',
              options: ['blau', 'rot', 'grau'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A0Lesson.alphabet,
              question: 'Das Gegenteil von „alt“ ist …',
              options: ['lang', 'neu', 'klein'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A0Lesson.greetings,
              question: 'Ein Gast kommt. Sie sagen: Herzlich …',
              options: ['Nacht!', 'später!', 'willkommen!'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A0Lesson.family,
              question: 'Der Vater von meinem Vater ist mein …',
              options: ['Großvater', 'Onkel', 'Neffe'],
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
                  'Heute hat mein Sohn Elias Geburtstag. Er ist jetzt sechs '
                  'Jahre alt. Die ganze Familie ist da: die Großeltern, '
                  'meine Schwester und ihr Mann und die Kinder von meinem '
                  'Bruder. Es sind viele Menschen da. Oma bringt Blumen. '
                  'Wir essen Kuchen und trinken Saft. Elias ist sehr '
                  'glücklich.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A0Lesson.numbers,
              statement: 'Elias ist sechzehn Jahre alt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A0Lesson.family,
              statement: 'Die Großeltern sind auch da.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A0Lesson.seinHaben,
              statement: 'Elias ist traurig.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A0Lesson.pronouns,
              statement: 'Sie trinken Wasser.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Einladung',
              body:
                  'Ich habe Geburtstag!\nWann? Samstag, 14. Juni, 15 '
                  'Uhr\nWo? Gartenstraße 3\nBitte antworten bis '
                  'Donnerstag.\nJana',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: A0Lesson.days,
              question: 'In welchem Monat ist die Party?',
              options: ['im November', 'im Juni', 'im Januar'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: A0Lesson.wQuestions,
              question: 'Wo ist die Party?',
              options: ['in der Schule', 'im Kino', 'in der Gartenstraße 3'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A0Lesson.days,
              question: 'Bis wann soll man antworten?',
              options: ['bis Donnerstag', 'bis Samstag', 'bis Sonntag'],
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
                  'Lieber Opa,\nvielen Dank für das Buch! Es ist sehr '
                  'schön.\nDein Elias',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: A0Lesson.greetings,
              statement: 'Elias sagt danke.',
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
                ListeningLine('Wer ist das auf dem Foto?'),
                ListeningLine('Das ist meine Cousine Rana.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A0Lesson.family,
                question: 'Wer ist Rana?',
                options: ['die Tante', 'die Cousine', 'die Nichte'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie alt ist deine Nichte?'),
                ListeningLine('Sie ist zwei.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A0Lesson.numbers,
                question: 'Wie alt ist die Nichte?',
                options: ['12', '20', '2'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Bist du verheiratet?'),
                ListeningLine('Nein, ich bin ledig.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A0Lesson.family,
                question: 'Was sagt die Person?',
                options: [
                  'Sie ist ledig.',
                  'Sie ist verheiratet.',
                  'Sie hat zwei Kinder.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo wohnen deine Eltern?'),
                ListeningLine(
                  'Sie wohnen in einem Dorf in Österreich.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A0Lesson.introductions,
                question: 'Wo wohnen die Eltern?',
                options: ['in der Schweiz', 'in Österreich', 'in Deutschland'],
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
              lines: [ListeningLine('Ich trage heute ein buntes Kleid.')],
              question: TrueFalseQuestion(
                id: 'h5',
                lessonId: A0Lesson.colors,
                statement: 'Das Kleid ist schwarz.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Guten Abend! Schön, dass ihr da seid!')],
              question: TrueFalseQuestion(
                id: 'h6',
                lessonId: A0Lesson.greetings,
                statement: 'Es ist Abend.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Wir essen frisches Brot mit Käse.')],
              question: TrueFalseQuestion(
                id: 'h7',
                lessonId: A0Lesson.alphabet,
                statement: 'Sie essen Fisch.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Warum bist du traurig?'),
                ListeningLine('Meine Katze ist krank.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                lessonId: A0Lesson.wQuestions,
                statement: 'Die Katze ist krank.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
