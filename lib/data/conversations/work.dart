import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Arbeit und Beruf.
const workConversation = ConversationTopic(
  id: 'conv-work',
  titleGerman: 'Arbeit und Beruf',
  title: 'العمل',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine('Sara', 'Was bist du von Beruf?', 'ما مهنتك؟'),
        DialogueLine(
          'Ben',
          'Ich bin Koch. Ich arbeite in einem Hotel.',
          'أنا طبّاخ. أعمل في فندق.',
        ),
        DialogueLine('Sara', 'Wann beginnt deine Arbeit?', 'متى يبدأ عملك؟'),
        DialogueLine(
          'Ben',
          'Um sechs Uhr. Ich stehe sehr früh auf.',
          'في الساعة السادسة. أستيقظ باكراً جداً.',
        ),
        DialogueLine('Sara', 'Ist die Arbeit schwer?', 'هل العمل صعب؟'),
        DialogueLine(
          'Ben',
          'Ja, aber die Kollegen sind nett.',
          'نعم، لكنّ الزملاء لطفاء.',
        ),
      ],
      phrases: [
        Phrase('Ich bin Lehrer von Beruf.', 'أنا معلّم.'),
        Phrase('Ich arbeite bei einer Bank.', 'أعمل في بنك.'),
        Phrase(
          'Ich arbeite von acht bis fünf Uhr.',
          'أعمل من الثامنة إلى الخامسة.',
        ),
        Phrase('Am Freitag habe ich frei.', 'عندي عطلة يوم الجمعة.'),
        Phrase('Meine Chefin ist sehr nett.', 'مديرتي لطيفة جداً.'),
        Phrase('Ich suche Arbeit.', 'أبحث عن عمل.'),
        Phrase(
          'Die Pause ist um zwölf Uhr.',
          'الاستراحة في الساعة الثانية عشرة.',
        ),
        Phrase('Ich schreibe viele E-Mails.', 'أكتب رسائل إلكترونية كثيرة.'),
        Phrase('Können Sie mir helfen?', 'هل يمكنك مساعدتي؟'),
        Phrase('Ich bin noch Student.', 'ما زلت طالباً في الجامعة.'),
      ],
      questions: [
        Phrase('Was bist du von Beruf?', 'ما مهنتك؟'),
        Phrase('Wo arbeitest du?', 'أين تعمل؟'),
        Phrase(
          'Wann beginnt deine Arbeit oder dein Unterricht?',
          'متى يبدأ عملك أو درسك؟',
        ),
        Phrase('Wann hast du frei?', 'متى تكون في عطلة؟'),
        Phrase('Wie sind deine Kollegen?', 'كيف هم زملاؤك؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine(
          'Chef',
          'Frau Haddad, haben Sie die Rechnungen schon ausgedruckt?',
          'سيدة حدّاد، هل طبعت الفواتير؟',
        ),
        DialogueLine(
          'Frau Haddad',
          'Noch nicht, der Drucker funktioniert seit heute Morgen nicht.',
          'ليس بعد، الطابعة معطّلة منذ هذا الصباح.',
        ),
        DialogueLine(
          'Chef',
          'Haben Sie den Techniker angerufen?',
          'هل اتّصلت بالتقني؟',
        ),
        DialogueLine(
          'Frau Haddad',
          'Ja, er kommt um elf. Bis dahin beantworte ich die E-Mails.',
          'نعم، سيأتي في الحادية عشرة. وإلى ذلك الحين أجيب عن الرسائل.',
        ),
        DialogueLine(
          'Chef',
          'Sehr gut. Denken Sie bitte an die Besprechung um zwei Uhr.',
          'ممتاز. تذكّري من فضلك الاجتماع في الثانية.',
        ),
        DialogueLine(
          'Frau Haddad',
          'Natürlich, ich habe den Raum schon reserviert.',
          'طبعاً، حجزت القاعة.',
        ),
      ],
      phrases: [
        Phrase('Ich arbeite in Teilzeit.', 'أعمل بدوام جزئي.'),
        Phrase(
          'Ich habe eine Ausbildung zum Elektriker gemacht.',
          'تلقّيت تكويناً مهنياً ككهربائي.',
        ),
        Phrase(
          'Heute muss ich länger arbeiten.',
          'عليّ أن أعمل وقتاً أطول اليوم.',
        ),
        Phrase('Können wir den Termin verschieben?', 'هل يمكننا تأجيل الموعد؟'),
        Phrase('Ich bin für die Kunden zuständig.', 'أنا مسؤول عن الزبائن.'),
        Phrase('Mein Kollege ist heute krank.', 'زميلي مريض اليوم.'),
        Phrase(
          'Ich möchte nächste Woche Urlaub nehmen.',
          'أريد أن آخذ إجازة الأسبوع القادم.',
        ),
        Phrase(
          'Mir gefällt meine Arbeit, weil sie interessant ist.',
          'يعجبني عملي لأنّه ممتع.',
        ),
        Phrase('Ich verdiene mehr als früher.', 'أكسب أكثر من قبل.'),
        Phrase(
          'Ich schicke Ihnen die Unterlagen per E-Mail.',
          'سأرسل لك الوثائق بالبريد الإلكتروني.',
        ),
      ],
      questions: [
        Phrase('Was gefällt dir an deiner Arbeit?', 'ما الذي يعجبك في عملك؟'),
        Phrase(
          'Welche Ausbildung hast du gemacht?',
          'ما التكوين الذي تلقّيته؟',
        ),
        Phrase(
          'Was hast du gestern bei der Arbeit gemacht?',
          'ماذا فعلت أمس في العمل؟',
        ),
        Phrase(
          'Arbeitest du lieber allein oder im Team?',
          'هل تفضّل العمل وحدك أم ضمن فريق؟',
        ),
        Phrase(
          'Welchen Beruf wolltest du als Kind haben?',
          'ما المهنة التي كنت تريدها وأنت طفل؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Oliver',
          'Hast du gehört? Ab Mai dürfen wir zwei Tage von zu Hause arbeiten.',
          'هل سمعت؟ ابتداءً من مايو يمكننا العمل يومين من البيت.',
        ),
        DialogueLine(
          'Amina',
          'Endlich! Dadurch spare ich jeden Tag zwei Stunden Fahrt.',
          'أخيراً! سأوفّر بذلك ساعتين من التنقّل كل يوم.',
        ),
        DialogueLine(
          'Oliver',
          'Ich bin mir nicht sicher, ob ich mich zu Hause konzentrieren kann.',
          'لست متأكّداً من أنّني أستطيع التركيز في البيت.',
        ),
        DialogueLine(
          'Amina',
          'Mir hilft es, wenn ich einen festen Arbeitsplatz und feste Zeiten habe.',
          'يساعدني أن يكون لي مكان عمل ثابت وأوقات ثابتة.',
        ),
        DialogueLine(
          'Oliver',
          'Und wie sprechen wir uns im Team ab?',
          'وكيف ننسّق فيما بيننا داخل الفريق؟',
        ),
        DialogueLine(
          'Amina',
          'Wir könnten uns jeden Morgen kurz online treffen.',
          'يمكننا أن نلتقي كل صباح عبر الإنترنت لوقت قصير.',
        ),
        DialogueLine(
          'Oliver',
          'Guter Vorschlag. Dann weiß jeder, wer woran arbeitet.',
          'اقتراح جيّد. هكذا يعرف كل واحد من يعمل على ماذا.',
        ),
        DialogueLine(
          'Amina',
          'Ich schreibe der Chefin gleich eine Nachricht.',
          'سأكتب رسالة إلى المديرة حالاً.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich bin seit drei Jahren in dieser Firma angestellt.',
          'أنا موظّف في هذه الشركة منذ ثلاث سنوات.',
        ),
        Phrase('Zu meinen Aufgaben gehört die Planung.', 'التخطيط من مهامّي.'),
        Phrase('Ich mache oft Überstunden.', 'أعمل كثيراً ساعات إضافية.'),
        Phrase('Mein Vertrag wurde verlängert.', 'جُدّد عقدي.'),
        Phrase('Ich habe letzten Monat gekündigt.', 'استقلت الشهر الماضي.'),
        Phrase('Das Betriebsklima ist angenehm.', 'أجواء العمل لطيفة.'),
        Phrase(
          'Ich möchte mich beruflich weiterbilden.',
          'أريد أن أطوّر نفسي مهنياً.',
        ),
        Phrase(
          'Es wäre schön, wenn wir flexiblere Arbeitszeiten hätten.',
          'سيكون جميلاً لو كانت أوقات عملنا أكثر مرونة.',
        ),
        Phrase(
          'Ich habe eine Gehaltserhöhung bekommen.',
          'حصلت على زيادة في الراتب.',
        ),
        Phrase(
          'Darüber sollten wir im Team sprechen.',
          'ينبغي أن نتحدّث عن هذا في الفريق.',
        ),
      ],
      questions: [
        Phrase(
          'Was ist dir im Beruf wichtiger: Geld oder Zeit?',
          'ما الأهمّ لك في العمل: المال أم الوقت؟',
        ),
        Phrase(
          'Welche Vor- und Nachteile hat die Arbeit zu Hause?',
          'ما إيجابيات العمل من البيت وسلبياته؟',
        ),
        Phrase(
          'Wie löst du Probleme mit Kollegen?',
          'كيف تحلّ المشاكل مع الزملاء؟',
        ),
        Phrase(
          'Warum würdest du deine Stelle wechseln?',
          'ما الذي يدفعك إلى تغيير وظيفتك؟',
        ),
        Phrase(
          'Wie sieht dein idealer Arbeitstag aus?',
          'كيف يكون يوم العمل المثالي لك؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Frau Berger',
          'Wir sind mit dem Projekt deutlich im Verzug. Woran liegt das?',
          'تأخّرنا كثيراً في المشروع. ما سبب ذلك؟',
        ),
        DialogueLine(
          'Herr Saidi',
          'Zum einen fehlen uns zwei Fachkräfte, zum anderen wurden die Anforderungen mehrfach geändert.',
          'من جهة ينقصنا مختصّان، ومن جهة أخرى تغيّرت المتطلّبات عدّة مرّات.',
        ),
        DialogueLine(
          'Frau Berger',
          'Warum wurde ich nicht früher darüber informiert?',
          'لماذا لم أُبلَّغ بذلك في وقت أبكر؟',
        ),
        DialogueLine(
          'Herr Saidi',
          'Das war mein Fehler. Ich ging davon aus, dass wir den Rückstand aufholen würden.',
          'كان ذلك خطئي. افترضت أنّنا سنتدارك التأخير.',
        ),
        DialogueLine(
          'Frau Berger',
          'Gut, dass Sie es offen ansprechen. Was schlagen Sie vor?',
          'جيّد أنّك تتحدّث عن الأمر بصراحة. ماذا تقترح؟',
        ),
        DialogueLine(
          'Herr Saidi',
          'Wir sollten Prioritäten setzen und den Kunden um zwei Wochen Aufschub bitten.',
          'ينبغي أن نحدّد الأولويات ونطلب من الزبون مهلة أسبوعين.',
        ),
        DialogueLine(
          'Frau Berger',
          'Einverstanden, vorausgesetzt, der neue Zeitplan ist realistisch.',
          'موافقة، بشرط أن يكون الجدول الزمني الجديد واقعياً.',
        ),
        DialogueLine(
          'Herr Saidi',
          'Bis morgen Mittag lege ich Ihnen einen Entwurf vor.',
          'سأقدّم لك مسوّدة قبل ظهر الغد.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich trage die Verantwortung für ein Team von zehn Personen.',
          'أتحمّل مسؤولية فريق من عشرة أشخاص.',
        ),
        Phrase('Die Aufgaben sind klar verteilt.', 'المهامّ موزّعة بوضوح.'),
        Phrase(
          'Wir müssen die Frist unbedingt einhalten.',
          'يجب أن نلتزم بالأجل حتماً.',
        ),
        Phrase(
          'Ich möchte einen Punkt ansprechen, der mir am Herzen liegt.',
          'أودّ أن أتطرّق إلى نقطة تهمّني كثيراً.',
        ),
        Phrase(
          'Aufgrund des Fachkräftemangels ist die Arbeitsbelastung gestiegen.',
          'ارتفع عبء العمل بسبب نقص الكفاءات.',
        ),
        Phrase(
          'Er setzt sich für bessere Arbeitsbedingungen ein.',
          'يدافع عن ظروف عمل أفضل.',
        ),
        Phrase(
          'Kritik sollte sachlich und konstruktiv sein.',
          'ينبغي أن يكون النقد موضوعياً وبنّاءً.',
        ),
        Phrase(
          'Ich habe mich gegen die Beförderung entschieden.',
          'قرّرت عدم قبول الترقية.',
        ),
        Phrase(
          'Viele Tätigkeiten werden künftig automatisiert.',
          'ستصبح أعمال كثيرة آلية في المستقبل.',
        ),
        Phrase(
          'Eine ausgewogene Work-Life-Balance senkt das Risiko eines Burn-outs.',
          'التوازن بين العمل والحياة يقلّل خطر الإرهاق الوظيفي.',
        ),
      ],
      questions: [
        Phrase(
          'Was macht eine gute Führungskraft aus?',
          'ما صفات المدير الجيّد؟',
        ),
        Phrase(
          'Wie gehst du mit Kritik am Arbeitsplatz um?',
          'كيف تتعامل مع النقد في مكان العمل؟',
        ),
        Phrase(
          'Welche Berufe werden deiner Ansicht nach verschwinden?',
          'ما المهن التي ستختفي في رأيك؟',
        ),
        Phrase(
          'Sollte die Vier-Tage-Woche eingeführt werden?',
          'هل ينبغي اعتماد أسبوع عمل من أربعة أيام؟',
        ),
        Phrase(
          'Wie lässt sich Stress im Beruf vermeiden?',
          'كيف يمكن تجنّب التوتّر في العمل؟',
        ),
      ],
    ),
  ],
);
