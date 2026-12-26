import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Beim Arzt.
const doctorConversation = ConversationTopic(
  id: 'conv-doctor',
  titleGerman: 'Beim Arzt',
  title: 'الطبيب',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine(
          'Ärztin',
          'Guten Tag! Was fehlt Ihnen?',
          'مرحباً! ممّ تشكو؟',
        ),
        DialogueLine(
          'Patient',
          'Ich habe Kopfschmerzen und Fieber.',
          'عندي صداع وحمّى.',
        ),
        DialogueLine(
          'Ärztin',
          'Seit wann haben Sie Schmerzen?',
          'منذ متى تشعر بالألم؟',
        ),
        DialogueLine(
          'Patient',
          'Seit gestern. Ich bin auch sehr müde.',
          'منذ أمس. وأنا متعب جداً أيضاً.',
        ),
        DialogueLine(
          'Ärztin',
          'Nehmen Sie diese Tabletten und trinken Sie viel Wasser.',
          'خذ هذه الأقراص واشرب ماءً كثيراً.',
        ),
        DialogueLine(
          'Patient',
          'Vielen Dank, Frau Doktor.',
          'شكراً جزيلاً يا دكتورة.',
        ),
      ],
      phrases: [
        Phrase('Ich bin krank.', 'أنا مريض.'),
        Phrase('Mein Bauch tut weh.', 'بطني يؤلمني.'),
        Phrase('Ich habe Husten.', 'عندي سعال.'),
        Phrase('Ich brauche einen Arzt.', 'أحتاج إلى طبيب.'),
        Phrase(
          'Ich habe einen Termin um zehn Uhr.',
          'عندي موعد في الساعة العاشرة.',
        ),
        Phrase('Hier ist meine Versicherungskarte.', 'هذه بطاقة التأمين.'),
        Phrase('Wo ist die Apotheke?', 'أين الصيدلية؟'),
        Phrase('Ich nehme keine Medikamente.', 'لا أتناول أدوية.'),
        Phrase('Mir ist kalt.', 'أشعر بالبرد.'),
        Phrase('Gute Besserung!', 'بالشفاء العاجل!'),
      ],
      questions: [
        Phrase('Wie geht es dir heute?', 'كيف حالك اليوم؟'),
        Phrase('Was tut dir weh?', 'ما الذي يؤلمك؟'),
        Phrase(
          'Was machst du, wenn du krank bist?',
          'ماذا تفعل عندما تكون مريضاً؟',
        ),
        Phrase('Hast du einen Hausarzt?', 'هل لديك طبيب عائلة؟'),
        Phrase('Trinkst du genug Wasser?', 'هل تشرب ماءً كافياً؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine(
          'Praxis',
          'Praxis Doktor Lang, guten Morgen.',
          'عيادة الدكتور لانغ، صباح الخير.',
        ),
        DialogueLine(
          'Yasmin',
          'Guten Morgen, ich brauche einen Termin. Ich habe mich am Fuß verletzt.',
          'صباح الخير، أحتاج إلى موعد. جرحت قدمي.',
        ),
        DialogueLine('Praxis', 'Wie ist das passiert?', 'كيف حدث ذلك؟'),
        DialogueLine(
          'Yasmin',
          'Ich bin gestern auf der Treppe gefallen. Jetzt ist der Fuß dick.',
          'سقطت أمس على الدرج. والآن القدم متورّمة.',
        ),
        DialogueLine(
          'Praxis',
          'Dann kommen Sie am besten sofort. Können Sie laufen?',
          'من الأفضل أن تأتي حالاً. هل تستطيعين المشي؟',
        ),
        DialogueLine(
          'Yasmin',
          'Nur langsam. Mein Bruder fährt mich zu Ihnen.',
          'ببطء فقط. سيوصلني أخي إليكم.',
        ),
      ],
      phrases: [
        Phrase('Ich fühle mich nicht wohl.', 'لا أشعر أنّني بخير.'),
        Phrase('Ich habe mich erkältet.', 'أصبت بالزكام.'),
        Phrase(
          'Ich konnte letzte Nacht nicht schlafen.',
          'لم أستطع النوم الليلة الماضية.',
        ),
        Phrase(
          'Wie oft muss ich die Tabletten nehmen?',
          'كم مرّة يجب أن آخذ الأقراص؟',
        ),
        Phrase(
          'Nehmen Sie das Medikament vor dem Essen.',
          'خذ الدواء قبل الأكل.',
        ),
        Phrase(
          'Ich brauche eine Krankschreibung für die Arbeit.',
          'أحتاج إلى شهادة مرضية للعمل.',
        ),
        Phrase(
          'Sie sollten sich ein paar Tage ausruhen.',
          'ينبغي أن ترتاح بضعة أيام.',
        ),
        Phrase(
          'Ich bin gegen dieses Medikament allergisch.',
          'عندي حساسية من هذا الدواء.',
        ),
        Phrase('Der Arzt hat mir ein Rezept gegeben.', 'أعطاني الطبيب وصفة.'),
        Phrase('Seit heute geht es mir besser.', 'أنا أحسن منذ اليوم.'),
      ],
      questions: [
        Phrase('Wann warst du zuletzt beim Arzt?', 'متى زرت الطبيب آخر مرّة؟'),
        Phrase(
          'Hast du dich schon einmal verletzt? Wie?',
          'هل سبق أن أُصبت؟ وكيف؟',
        ),
        Phrase(
          'Was sollte man bei einer Erkältung tun?',
          'ماذا ينبغي أن نفعل عند الإصابة بالزكام؟',
        ),
        Phrase(
          'Was machst du für deine Gesundheit?',
          'ماذا تفعل من أجل صحّتك؟',
        ),
        Phrase(
          'Hattest du als Kind Angst vor dem Arzt?',
          'هل كنت تخاف من الطبيب وأنت طفل؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Arzt',
          'Sie klagen über Rückenschmerzen. Wie lange haben Sie die schon?',
          'تشكو من آلام في الظهر. منذ متى تعاني منها؟',
        ),
        DialogueLine(
          'Patient',
          'Seit etwa drei Wochen. Es wird schlimmer, wenn ich lange sitze.',
          'منذ ثلاثة أسابيع تقريباً. يزداد الألم عندما أجلس طويلاً.',
        ),
        DialogueLine('Arzt', 'Was machen Sie beruflich?', 'ما عملك؟'),
        DialogueLine(
          'Patient',
          'Ich arbeite acht Stunden am Tag am Computer.',
          'أعمل ثماني ساعات في اليوم أمام الحاسوب.',
        ),
        DialogueLine(
          'Arzt',
          'Das erklärt einiges. Treiben Sie regelmäßig Sport?',
          'هذا يفسّر الكثير. هل تمارس الرياضة بانتظام؟',
        ),
        DialogueLine(
          'Patient',
          'Leider nicht mehr, seitdem ich die neue Stelle habe.',
          'للأسف لم أعد أمارسها منذ حصلت على الوظيفة الجديدة.',
        ),
        DialogueLine(
          'Arzt',
          'Ich verschreibe Ihnen Krankengymnastik. Außerdem sollten Sie jede Stunde kurz aufstehen.',
          'سأصف لك علاجاً طبيعياً. وينبغي أيضاً أن تقف قليلاً كل ساعة.',
        ),
        DialogueLine(
          'Patient',
          'Gut, das werde ich versuchen.',
          'حسناً، سأحاول ذلك.',
        ),
      ],
      phrases: [
        Phrase(
          'Mir ist schon seit Tagen schwindlig.',
          'أشعر بالدوار منذ أيام.',
        ),
        Phrase(
          'Die Schmerzen treten vor allem nachts auf.',
          'يظهر الألم خاصة في الليل.',
        ),
        Phrase(
          'Ich wurde vor zwei Jahren operiert.',
          'أُجريت لي عملية قبل سنتين.',
        ),
        Phrase(
          'Hat das Medikament Nebenwirkungen?',
          'هل لهذا الدواء أعراض جانبية؟',
        ),
        Phrase(
          'Bitte machen Sie den Oberkörper frei.',
          'اكشف الجزء العلوي من جسمك من فضلك.',
        ),
        Phrase('Ich lasse mich jedes Jahr untersuchen.', 'أُجري فحصاً كل سنة.'),
        Phrase(
          'Wir müssen noch Ihr Blut untersuchen.',
          'علينا أن نفحص دمك أيضاً.',
        ),
        Phrase(
          'Wenn es nicht besser wird, kommen Sie bitte wieder.',
          'إذا لم تتحسّن فعد إلينا من فضلك.',
        ),
        Phrase(
          'Ich versuche, mit dem Rauchen aufzuhören.',
          'أحاول الإقلاع عن التدخين.',
        ),
        Phrase(
          'Die Krankenkasse übernimmt die Kosten.',
          'يتحمّل صندوق التأمين الصحّي التكاليف.',
        ),
      ],
      questions: [
        Phrase('Was tust du gegen Stress?', 'ماذا تفعل ضدّ التوتّر؟'),
        Phrase(
          'Wie kann man bei der Arbeit am Computer gesund bleiben?',
          'كيف نحافظ على صحّتنا عند العمل أمام الحاسوب؟',
        ),
        Phrase(
          'Welche Erfahrungen hast du mit Ärzten gemacht?',
          'ما تجاربك مع الأطباء؟',
        ),
        Phrase(
          'Glaubst du an Hausmittel wie Tee oder Honig?',
          'هل تؤمن بالعلاجات المنزلية كالشاي أو العسل؟',
        ),
        Phrase(
          'Was würdest du ändern, um gesünder zu leben?',
          'ما الذي كنت ستغيّره لتعيش حياة أكثر صحّة؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Ärztin',
          'Die Ergebnisse liegen vor. Ihre Blutwerte sind leicht erhöht, aber kein Grund zur Panik.',
          'وصلت النتائج. قيم الدم مرتفعة قليلاً، لكن لا داعي للهلع.',
        ),
        DialogueLine(
          'Patientin',
          'Womit hängt das zusammen?',
          'بماذا يرتبط ذلك؟',
        ),
        DialogueLine(
          'Ärztin',
          'Vermutlich mit der Ernährung und dem Bewegungsmangel. Haben Sie Vorerkrankungen in der Familie?',
          'على الأرجح بالتغذية وقلّة الحركة. هل توجد أمراض سابقة في العائلة؟',
        ),
        DialogueLine(
          'Patientin',
          'Mein Vater hatte einen Herzinfarkt. Muss ich nun dauerhaft Medikamente nehmen?',
          'أصيب أبي بنوبة قلبية. هل عليّ الآن أن أتناول الأدوية بصفة دائمة؟',
        ),
        DialogueLine(
          'Ärztin',
          'Vorerst nicht. Ich rate Ihnen, zunächst Ihre Gewohnheiten umzustellen.',
          'ليس في الوقت الحالي. أنصحك أولاً بتغيير عاداتك.',
        ),
        DialogueLine(
          'Patientin',
          'Und falls sich die Werte dadurch nicht bessern?',
          'وإذا لم تتحسّن القيم بذلك؟',
        ),
        DialogueLine(
          'Ärztin',
          'Dann besprechen wir in drei Monaten, welche Behandlung sinnvoll wäre.',
          'نناقش عندها بعد ثلاثة أشهر أيّ علاج يكون مناسباً.',
        ),
        DialogueLine(
          'Patientin',
          'Damit bin ich einverstanden. Danke für die ausführliche Erklärung.',
          'أوافق على ذلك. شكراً على الشرح المفصّل.',
        ),
      ],
      phrases: [
        Phrase('Vorbeugen ist besser als heilen.', 'الوقاية خير من العلاج.'),
        Phrase(
          'Ich möchte eine zweite Meinung einholen.',
          'أودّ الحصول على رأي طبيب ثانٍ.',
        ),
        Phrase(
          'Die Beschwerden haben allmählich nachgelassen.',
          'خفّت الأعراض تدريجياً.',
        ),
        Phrase(
          'Über die Risiken wurde ich ausreichend aufgeklärt.',
          'شُرحت لي المخاطر بما يكفي.',
        ),
        Phrase(
          'Psychische Erkrankungen werden häufig unterschätzt.',
          'كثيراً ما يُستهان بالأمراض النفسية.',
        ),
        Phrase(
          'Auf dem Land mangelt es an Ärzten.',
          'ينقص الأطباء في الأرياف.',
        ),
        Phrase(
          'Der Körper braucht ausreichend Schlaf, um sich zu erholen.',
          'يحتاج الجسم إلى نوم كافٍ ليستعيد نشاطه.',
        ),
        Phrase(
          'Setzen Sie das Medikament nicht eigenmächtig ab.',
          'لا توقف الدواء من تلقاء نفسك.',
        ),
        Phrase('Die Behandlung schlägt gut an.', 'العلاج يعطي نتائج جيّدة.'),
        Phrase(
          'Ärztliche Schweigepflicht gilt auch gegenüber Angehörigen.',
          'السرّ الطبّي يسري أيضاً تجاه الأقارب.',
        ),
      ],
      questions: [
        Phrase(
          'Sollte die medizinische Versorgung für alle kostenlos sein?',
          'هل ينبغي أن يكون العلاج الطبّي مجانياً للجميع؟',
        ),
        Phrase(
          'Warum gehen manche Menschen erst zum Arzt, wenn es zu spät ist?',
          'لماذا لا يذهب بعض الناس إلى الطبيب إلا بعد فوات الأوان؟',
        ),
        Phrase(
          'Welche Chancen und Risiken siehst du in der digitalen Medizin?',
          'ما الفرص والمخاطر التي تراها في الطبّ الرقمي؟',
        ),
        Phrase(
          'Wie ließe sich der Ärztemangel auf dem Land beheben?',
          'كيف يمكن معالجة نقص الأطباء في الأرياف؟',
        ),
        Phrase(
          'Wie offen spricht man in deinem Umfeld über psychische Gesundheit?',
          'إلى أيّ مدى يتحدّث الناس في محيطك بصراحة عن الصحّة النفسية؟',
        ),
      ],
    ),
  ],
);
