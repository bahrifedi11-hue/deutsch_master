import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Sich vorstellen.
const introductionsConversation = ConversationTopic(
  id: 'conv-introductions',
  titleGerman: 'Sich vorstellen',
  title: 'التعارف',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine(
          'Lina',
          'Hallo! Ich heiße Lina. Und wie heißt du?',
          'مرحباً! اسمي لينا. وأنت، ما اسمك؟',
        ),
        DialogueLine(
          'Tom',
          'Ich bin Tom. Woher kommst du?',
          'أنا توم. من أين أنت؟',
        ),
        DialogueLine(
          'Lina',
          'Ich komme aus Tunesien. Und du?',
          'أنا من تونس. وأنت؟',
        ),
        DialogueLine(
          'Tom',
          'Ich komme aus Österreich. Ich wohne jetzt in Berlin.',
          'أنا من النمسا. أسكن الآن في برلين.',
        ),
        DialogueLine(
          'Lina',
          'Ich lerne hier Deutsch.',
          'أنا أتعلّم الألمانية هنا.',
        ),
        DialogueLine(
          'Tom',
          'Super! Freut mich, Lina.',
          'رائع! سعيد بمعرفتك يا لينا.',
        ),
      ],
      phrases: [
        Phrase('Ich heiße …', 'اسمي …'),
        Phrase('Ich komme aus Marokko.', 'أنا من المغرب.'),
        Phrase('Ich wohne in Hamburg.', 'أسكن في هامبورغ.'),
        Phrase('Ich bin 25 Jahre alt.', 'عمري 25 سنة.'),
        Phrase(
          'Ich spreche Arabisch und Französisch.',
          'أتكلّم العربية والفرنسية.',
        ),
        Phrase(
          'Ich lerne seit einem Monat Deutsch.',
          'أتعلّم الألمانية منذ شهر.',
        ),
        Phrase('Freut mich!', 'سعيد بمعرفتك!'),
        Phrase('Wie schreibt man das?', 'كيف يُكتب هذا؟'),
        Phrase('Sprechen Sie bitte langsam.', 'تكلّم ببطء من فضلك.'),
        Phrase('Bis bald!', 'إلى اللقاء قريباً!'),
      ],
      questions: [
        Phrase('Wie heißt du?', 'ما اسمك؟'),
        Phrase('Woher kommst du?', 'من أين أنت؟'),
        Phrase('Wo wohnst du?', 'أين تسكن؟'),
        Phrase('Wie alt bist du?', 'كم عمرك؟'),
        Phrase('Welche Sprachen sprichst du?', 'ما اللغات التي تتكلّمها؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine(
          'Sami',
          'Hallo, ist der Platz noch frei?',
          'مرحباً، هل هذا المكان ما زال شاغراً؟',
        ),
        DialogueLine(
          'Eva',
          'Ja, klar. Bist du neu im Kurs?',
          'نعم، طبعاً. هل أنت جديد في الدورة؟',
        ),
        DialogueLine(
          'Sami',
          'Ja, ich bin letzte Woche nach Leipzig gezogen.',
          'نعم، انتقلت إلى لايبزيغ الأسبوع الماضي.',
        ),
        DialogueLine(
          'Eva',
          'Willkommen! Warum hast du Leipzig gewählt?',
          'أهلاً بك! لماذا اخترت لايبزيغ؟',
        ),
        DialogueLine(
          'Sami',
          'Weil meine Schwester hier arbeitet. Und was machst du?',
          'لأنّ أختي تعمل هنا. وأنت، ماذا تفعلين؟',
        ),
        DialogueLine(
          'Eva',
          'Ich studiere Musik. Nach dem Kurs trinken wir oft Kaffee. Komm doch mit!',
          'أدرس الموسيقى. كثيراً ما نشرب القهوة بعد الدورة. تعال معنا!',
        ),
      ],
      phrases: [
        Phrase(
          'Ich bin vor zwei Monaten hierher gezogen.',
          'انتقلت إلى هنا قبل شهرين.',
        ),
        Phrase('Ich bin in Tunis geboren.', 'وُلدت في تونس العاصمة.'),
        Phrase(
          'Ich bin in einer kleinen Stadt aufgewachsen.',
          'نشأت في مدينة صغيرة.',
        ),
        Phrase(
          'Früher habe ich in einem Hotel gearbeitet.',
          'عملت سابقاً في فندق.',
        ),
        Phrase(
          'Ich lerne Deutsch, weil ich hier arbeiten möchte.',
          'أتعلّم الألمانية لأنّني أريد العمل هنا.',
        ),
        Phrase(
          'Darf ich dir meinen Freund vorstellen?',
          'هل يمكنني أن أقدّم لك صديقي؟',
        ),
        Phrase('Wollen wir uns duzen?', 'هل نرفع الكلفة بيننا؟'),
        Phrase('Wie lange lebst du schon hier?', 'منذ متى تعيش هنا؟'),
        Phrase('Gibst du mir deine Nummer?', 'هل تعطيني رقمك؟'),
        Phrase('Es war schön, dich kennenzulernen.', 'سعدت بالتعرّف عليك.'),
      ],
      questions: [
        Phrase('Wo bist du geboren und aufgewachsen?', 'أين وُلدت ونشأت؟'),
        Phrase('Warum lernst du Deutsch?', 'لماذا تتعلّم الألمانية؟'),
        Phrase('Was hast du früher gemacht?', 'ماذا كنت تفعل سابقاً؟'),
        Phrase(
          'Wie hast du deinen besten Freund kennengelernt?',
          'كيف تعرّفت على أفضل صديق لك؟',
        ),
        Phrase(
          'Was machst du gern am Wochenende?',
          'ماذا تحبّ أن تفعل في نهاية الأسبوع؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Frau Keller',
          'Guten Abend, ich glaube, wir kennen uns noch nicht.',
          'مساء الخير، أظنّ أنّنا لم نتعارف بعد.',
        ),
        DialogueLine(
          'Herr Amri',
          'Guten Abend! Karim Amri, ich bin der neue Nachbar aus dem zweiten Stock.',
          'مساء الخير! كريم العامري، أنا الجار الجديد من الطابق الثاني.',
        ),
        DialogueLine(
          'Frau Keller',
          'Ach, wie schön! Haben Sie sich schon gut eingelebt?',
          'آه، جميل! هل تأقلمت مع المكان؟',
        ),
        DialogueLine(
          'Herr Amri',
          'Ja, danke. Am Anfang war alles fremd, aber inzwischen fühle ich mich wohl.',
          'نعم، شكراً. كان كل شيء غريباً في البداية، لكنّني أشعر بالراحة الآن.',
        ),
        DialogueLine(
          'Frau Keller',
          'Was hat Sie denn in unsere Stadt geführt?',
          'وما الذي جاء بك إلى مدينتنا؟',
        ),
        DialogueLine(
          'Herr Amri',
          'Meine Firma hat mir hier eine Stelle angeboten, die ich nicht ablehnen konnte.',
          'عرضت عليّ شركتي هنا وظيفة لم أستطع رفضها.',
        ),
        DialogueLine(
          'Frau Keller',
          'Falls Sie Fragen haben, klingeln Sie einfach bei mir.',
          'إذا كانت لديك أسئلة، فاطرق بابي بكل بساطة.',
        ),
        DialogueLine(
          'Herr Amri',
          'Das ist sehr freundlich von Ihnen.',
          'هذا لطف كبير منك.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich interessiere mich vor allem für Technik.',
          'أهتمّ بالتقنية قبل كل شيء.',
        ),
        Phrase(
          'Ursprünglich komme ich aus einem kleinen Dorf.',
          'أصلي من قرية صغيرة.',
        ),
        Phrase(
          'Nachdem ich die Schule beendet hatte, bin ich ins Ausland gegangen.',
          'بعد أن أنهيت المدرسة، سافرت إلى الخارج.',
        ),
        Phrase(
          'Ich habe mich schnell an das Leben hier gewöhnt.',
          'تعوّدت بسرعة على الحياة هنا.',
        ),
        Phrase('Was machen Sie beruflich?', 'ما مهنتك؟'),
        Phrase(
          'Ich würde mich als ruhigen Menschen beschreiben.',
          'أصف نفسي بأنّني شخص هادئ.',
        ),
        Phrase(
          'Wir haben uns bei der Arbeit kennengelernt.',
          'تعارفنا في العمل.',
        ),
        Phrase(
          'Es fällt mir leicht, neue Leute anzusprechen.',
          'يسهل عليّ أن أبدأ الحديث مع أشخاص جدد.',
        ),
        Phrase(
          'Mir fehlt manchmal meine Familie.',
          'أشتاق أحياناً إلى عائلتي.',
        ),
        Phrase('Lassen Sie uns in Kontakt bleiben.', 'لنبقَ على تواصل.'),
      ],
      questions: [
        Phrase(
          'Wie würdest du deinen Charakter beschreiben?',
          'كيف تصف شخصيتك؟',
        ),
        Phrase(
          'Was war für dich in einem neuen Land oder einer neuen Stadt schwierig?',
          'ما الذي كان صعباً عليك في بلد جديد أو مدينة جديدة؟',
        ),
        Phrase(
          'Welche Person hat dein Leben beeinflusst?',
          'من الشخص الذي أثّر في حياتك؟',
        ),
        Phrase(
          'Wie findet man deiner Meinung nach am besten neue Freunde?',
          'ما أفضل طريقة في رأيك للعثور على أصدقاء جدد؟',
        ),
        Phrase(
          'Was möchtest du in den nächsten Jahren erreichen?',
          'ماذا تريد أن تحقّق في السنوات القادمة؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Herr Vogt',
          'Darf ich mich kurz vorstellen? Vogt, ich leite die Abteilung für Bildung.',
          'هل تسمحين لي أن أقدّم نفسي؟ فوغت، أدير قسم التعليم.',
        ),
        DialogueLine(
          'Frau Mansour',
          'Angenehm, Mansour. Wir hatten bereits per E-Mail Kontakt.',
          'تشرّفت، منصور. سبق أن تواصلنا عبر البريد الإلكتروني.',
        ),
        DialogueLine(
          'Herr Vogt',
          'Stimmt, jetzt habe ich endlich ein Gesicht zu dem Namen. Sie halten morgen den Vortrag, nicht wahr?',
          'صحيح، أخيراً أربط الاسم بوجه. ستلقين المحاضرة غداً، أليس كذلك؟',
        ),
        DialogueLine(
          'Frau Mansour',
          'Genau. Es geht darum, wie Mehrsprachigkeit den Berufsweg beeinflusst.',
          'بالضبط. موضوعها كيف يؤثّر تعدّد اللغات في المسار المهني.',
        ),
        DialogueLine(
          'Herr Vogt',
          'Spannend! Sprechen Sie da aus eigener Erfahrung?',
          'موضوع شيّق! هل تتحدّثين عن تجربة شخصية؟',
        ),
        DialogueLine(
          'Frau Mansour',
          'Durchaus. Ich bin mit drei Sprachen aufgewachsen, was ich lange für selbstverständlich hielt.',
          'نعم بالتأكيد. نشأت بثلاث لغات، وكنت أعدّ ذلك أمراً بديهياً لفترة طويلة.',
        ),
        DialogueLine(
          'Herr Vogt',
          'Darüber würde ich gern mehr erfahren. Hätten Sie nach dem Vortrag Zeit für ein Gespräch?',
          'أودّ معرفة المزيد عن ذلك. هل لديك وقت للحديث بعد المحاضرة؟',
        ),
        DialogueLine(
          'Frau Mansour',
          'Sehr gern. Ich gebe Ihnen gleich meine Karte.',
          'بكل سرور. سأعطيك بطاقتي حالاً.',
        ),
      ],
      phrases: [
        Phrase('Ich habe schon viel von Ihnen gehört.', 'سمعت عنك الكثير.'),
        Phrase(
          'Ich bin beruflich im Bereich Umweltschutz tätig.',
          'أعمل مهنياً في مجال حماية البيئة.',
        ),
        Phrase(
          'Was mich besonders geprägt hat, ist meine Zeit im Ausland.',
          'أكثر ما ترك أثراً فيّ هو الفترة التي قضيتها في الخارج.',
        ),
        Phrase(
          'Ich lege großen Wert auf Ehrlichkeit.',
          'أولي الصدق أهمية كبيرة.',
        ),
        Phrase(
          'Auf den ersten Blick wirke ich eher zurückhaltend.',
          'أبدو للوهلة الأولى شخصاً متحفّظاً.',
        ),
        Phrase('Wir haben gemeinsame Bekannte.', 'لدينا معارف مشتركون.'),
        Phrase(
          'Ich konnte mir damals nicht vorstellen, hier zu leben.',
          'لم أكن أتخيّل حينها أن أعيش هنا.',
        ),
        Phrase(
          'Mit der Zeit bin ich viel selbstbewusster geworden.',
          'أصبحت مع الوقت أكثر ثقة بنفسي بكثير.',
        ),
        Phrase(
          'Dürfte ich fragen, wie Sie zu diesem Beruf gekommen sind?',
          'هل لي أن أسأل كيف وصلت إلى هذه المهنة؟',
        ),
        Phrase(
          'Es hat mich sehr gefreut, mich mit Ihnen auszutauschen.',
          'سرّني جداً تبادل الحديث معك.',
        ),
      ],
      questions: [
        Phrase(
          'Welche Erfahrungen haben dich am meisten geprägt?',
          'ما التجارب التي أثّرت فيك أكثر من غيرها؟',
        ),
        Phrase(
          'Inwiefern beeinflusst die Sprache, wie andere uns wahrnehmen?',
          'إلى أيّ مدى تؤثّر اللغة في نظرة الآخرين إلينا؟',
        ),
        Phrase(
          'Wie wichtig ist der erste Eindruck, und täuscht er oft?',
          'ما أهمية الانطباع الأول، وهل يخدع كثيراً؟',
        ),
        Phrase(
          'Was unterscheidet Bekannte von echten Freunden?',
          'ما الفرق بين المعارف والأصدقاء الحقيقيين؟',
        ),
        Phrase(
          'Würdest du dich heute noch einmal für denselben Weg entscheiden?',
          'هل كنت ستختار الطريق نفسه مرّة أخرى اليوم؟',
        ),
      ],
    ),
  ],
);
