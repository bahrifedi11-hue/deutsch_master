import '../../models/exam.dart';
import 'a0_lesson_ids.dart';

/// الامتحان الشامل 9 لمستوى A0. محتوى أصلي، والأسماء والأماكن خيالية.
const a0LevelExam9 = LevelExam(
  id: 'a0-level-exam-9',
  levelCode: 'A0',
  number: 9,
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
              question: 'Ich ___ Lehrerin.',
              options: ['bin', 'habe', 'ist'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A0Lesson.seinHaben,
              question: 'Habt ihr ein Auto? – Nein, wir ___ ein Fahrrad.',
              options: ['habt', 'haben', 'hat'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A0Lesson.pronouns,
              question: 'Mein Vater ___ in einer Bank.',
              options: ['arbeite', 'arbeiten', 'arbeitet'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A0Lesson.family,
              question: '___ Familie ist groß.',
              options: ['Meine', 'Mein', 'Meinen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A0Lesson.wQuestions,
              question: '___ machst du heute? – Ich arbeite.',
              options: ['Wer', 'Was', 'Wohin'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A0Lesson.introductions,
              question: 'Was ___ du? – Ich studiere Informatik.',
              options: ['studiere', 'studiert', 'studierst'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A0Lesson.days,
              question: 'Die Woche hat sieben …',
              options: ['Tage', 'Monate', 'Jahre'],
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
              question: 'Die Zahl 18 heißt …',
              options: ['achtzig', 'achtzehn', 'acht'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A0Lesson.colors,
              question: 'Kaffee ist …',
              options: ['orange', 'rosa', 'braun'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A0Lesson.alphabet,
              question: 'Man trinkt …',
              options: ['Milch', 'Brot', 'Käse'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A0Lesson.greetings,
              question: 'Sie kommen zu spät. Sie sagen: …',
              options: ['Willkommen!', 'Entschuldigung!', 'Gute Nacht!'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A0Lesson.wQuestions,
              question: 'Es ist 23 Uhr. Es ist …',
              options: ['früh', 'falsch', 'spät'],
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
                  'Mein Name ist Dalia Nasser. Ich bin Ärztin im '
                  'Krankenhaus „Am Park“. Ich arbeite von Montag bis '
                  'Freitag. Ich beginne früh, um sieben Uhr. Mein Mann ist '
                  'Lehrer. Wir haben eine Tochter. Sie heißt Lina und ist '
                  'zehn.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A0Lesson.seinHaben,
              statement: 'Dalia ist Ärztin.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A0Lesson.days,
              statement: 'Dalia arbeitet am Samstag.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A0Lesson.numbers,
              statement: 'Lina ist zehn Jahre alt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A0Lesson.wQuestions,
              statement: 'Dalia beginnt spät.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Restaurant Olivenbaum sucht',
              body:
                  'einen Koch oder eine Köchin\nArbeitszeit: Dienstag bis '
                  'Sonntag, 16 – 23 Uhr\nMontag frei',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: A0Lesson.pronouns,
              question: 'Wen sucht das Restaurant?',
              options: ['einen Lehrer', 'einen Arzt', 'einen Koch'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: A0Lesson.days,
              question: 'Welcher Tag ist frei?',
              options: ['Montag', 'Dienstag', 'Sonntag'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A0Lesson.numbers,
              question: 'Bis wann ist die Arbeit?',
              options: ['bis 16 Uhr', 'bis 23 Uhr', 'bis 20 Uhr'],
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
                  'Hallo Frau Lehmann,\nmein Kind ist krank. Ich komme '
                  'heute nicht zur Arbeit. Morgen ist es wieder gesund, und '
                  'ich bin wieder da.\nKarim',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: A0Lesson.family,
              statement: 'Karims Kind ist krank.',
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
                ListeningLine('Guten Morgen, Herr Berger! Wie geht es Ihnen?'),
                ListeningLine('Es geht. Ich bin müde.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A0Lesson.greetings,
                question: 'Wie geht es Herrn Berger?',
                options: ['Sehr gut.', 'Schlecht.', 'Es geht.'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo arbeiten Sie?'),
                ListeningLine('Ich arbeite in Deutschland, in Köln.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A0Lesson.introductions,
                question: 'Wo arbeitet die Person?',
                options: ['in Köln', 'in Kiel', 'in Wien'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wann ist die Pause?'),
                ListeningLine('Um zwölf Uhr.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A0Lesson.numbers,
                question: 'Wann ist die Pause?',
                options: ['um 2 Uhr', 'um 12 Uhr', 'um 20 Uhr'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Liest du die Zeitung?'),
                ListeningLine('Nein, ich höre Radio.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A0Lesson.pronouns,
                question: 'Was macht die Person?',
                options: ['Sie liest.', 'Sie schläft.', 'Sie hört Radio.'],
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
                  'Mein Büro hat eine gelbe Wand und einen grauen Tisch.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                lessonId: A0Lesson.colors,
                statement: 'Der Tisch ist grau.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Die Uhr ist alt, aber sehr schön.')],
              question: TrueFalseQuestion(
                id: 'h6',
                lessonId: A0Lesson.alphabet,
                statement: 'Die Uhr ist neu.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Mein Mann und ich arbeiten zusammen.')],
              question: TrueFalseQuestion(
                id: 'h7',
                lessonId: A0Lesson.family,
                statement: 'Die Ehefrau arbeitet mit ihrem Ehemann.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Im Winter arbeite ich viel, im Sommer wenig.'),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                lessonId: A0Lesson.days,
                statement: 'Im Sommer arbeitet die Person viel.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
