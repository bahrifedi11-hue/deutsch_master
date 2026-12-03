import '../../models/exam.dart';
import 'a0_lesson_ids.dart';

/// الامتحان الشامل 4 لمستوى A0. محتوى أصلي، والأسماء والأماكن خيالية.
const a0LevelExam4 = LevelExam(
  id: 'a0-level-exam-4',
  levelCode: 'A0',
  number: 4,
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
              question: 'Ich ___ keine Zeit.',
              options: ['bin', 'habe', 'hat'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A0Lesson.seinHaben,
              question: 'Die Kinder ___ im Garten.',
              options: ['ist', 'seid', 'sind'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A0Lesson.pronouns,
              question: 'Er ___ ein Buch.',
              options: ['liest', 'lese', 'lesen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A0Lesson.family,
              question: 'Wie heißt ___ Schwester?',
              options: ['dein', 'deine', 'deinen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A0Lesson.wQuestions,
              question: '___ gehst du? – Zum Supermarkt.',
              options: ['Woher', 'Wo', 'Wohin'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A0Lesson.introductions,
              question: 'Wo ___ ihr? – Wir wohnen in Linz.',
              options: ['wohnt', 'wohnen', 'wohnst'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A0Lesson.days,
              question: 'Wir fahren ___ Juli nach Tunesien.',
              options: ['am', 'im', 'um'],
              answer: 1,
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
              question: '11 = …',
              options: ['eins', 'zwölf', 'elf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A0Lesson.colors,
              question: 'Tomaten sind …',
              options: ['rot', 'blau', 'lila'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A0Lesson.alphabet,
              question: 'M – I – L – C – H = …',
              options: ['mich', 'Mühle', 'Milch'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A0Lesson.greetings,
              question: 'Es ist 22 Uhr. Sie gehen schlafen. Sie sagen: …',
              options: ['Gute Nacht!', 'Guten Morgen!', 'Guten Tag!'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A0Lesson.alphabet,
              question: 'Was kann man essen?',
              options: ['Stuhl', 'Brot', 'Zug'],
              answer: 1,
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
                  'Heute ist Samstag. Familie Okafor kauft im Supermarkt '
                  '„Grünblatt“ ein. Die Mutter kauft Brot, Käse und Milch. '
                  'Der Sohn Leo ist acht. Er isst gern Bananen. Die Tochter '
                  'trinkt gern Wasser. Alles kostet neunzehn Euro.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A0Lesson.days,
              statement: 'Die Familie kauft am Sonntag ein.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A0Lesson.numbers,
              statement: 'Leo ist acht Jahre alt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A0Lesson.family,
              statement: 'Leo ist der Sohn.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A0Lesson.alphabet,
              statement: 'Die Mutter kauft Fisch.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Supermarkt Grünblatt',
              body:
                  'Heute frisch: Äpfel – 1 Kilo 2 Euro\nTomaten – 1 Kilo 3 '
                  'Euro\nMontag bis Samstag: 8 bis 20 Uhr',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: A0Lesson.colors,
              question: 'Was ist heute frisch?',
              options: ['Äpfel und Tomaten', 'Brot und Käse', 'Fisch'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: A0Lesson.numbers,
              question: 'Was kosten die Tomaten?',
              options: ['2 Euro', '3 Euro', '13 Euro'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A0Lesson.days,
              question: 'Wann ist der Supermarkt geschlossen?',
              options: ['am Montag', 'am Samstag', 'am Sonntag'],
              answer: 2,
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
                  'Hi Sara!\nIch bin im Supermarkt. Was brauchen wir? '
                  'Milch? Brot? Ich habe nicht viel Geld.\nTom',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: A0Lesson.wQuestions,
              statement: 'Tom fragt: Was brauchen wir?',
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
                ListeningLine('Entschuldigung! Wo ist die Milch?'),
                ListeningLine('Dort links.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A0Lesson.greetings,
                question: 'Was sagt der Mann zuerst?',
                options: ['Entschuldigung!', 'Danke!', 'Tschüss!'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was kostet das Brot?'),
                ListeningLine('Drei Euro.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A0Lesson.numbers,
                question: 'Was kostet das Brot?',
                options: ['13 Euro', '3 Euro', '30 Euro'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Kauft ihr auch Käse?'),
                ListeningLine('Ja, wir kaufen Käse und Milch.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A0Lesson.pronouns,
                question: 'Was kaufen die Personen?',
                options: ['Brot und Wasser', 'Äpfel', 'Käse und Milch'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo ist die Apotheke?'),
                ListeningLine('Geradeaus und dann rechts.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A0Lesson.wQuestions,
                question: 'Wo ist die Apotheke?',
                options: [
                  'geradeaus und rechts',
                  'geradeaus und links',
                  'hier links',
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
                ListeningLine(
                  'Ich bin Paula. Ich bin Studentin und studiere in Graz.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                lessonId: A0Lesson.introductions,
                statement: 'Paula ist Studentin.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Wir haben einen Hund und zwei Katzen.')],
              question: TrueFalseQuestion(
                id: 'h6',
                lessonId: A0Lesson.seinHaben,
                statement: 'Sie haben zwei Hunde.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Meine Großeltern wohnen in einem Dorf.')],
              question: TrueFalseQuestion(
                id: 'h7',
                lessonId: A0Lesson.family,
                statement: 'Die Großeltern wohnen in der Stadt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich kaufe ein Kleid. Es ist schwarz und weiß.'),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                lessonId: A0Lesson.colors,
                statement: 'Das Kleid ist rot.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
