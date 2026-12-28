import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// مواضيع A1 متاع كل نهار (وحدة A1 برك): مع الـ12 الأوائل، موضوع لكل نهار
/// من الـ56 متاع المستوى (`docs/daily_content_plan.md`).
const a1DailyConversations = [
  ConversationTopic(
    id: 'conv-a1-classroom',
    titleGerman: 'Im Deutschkurs',
    title: 'في دورة الألمانية',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Lehrerin',
            'Guten Morgen! Öffnen Sie bitte das Buch auf Seite zwölf.',
            'صباح الخير! افتحوا الكتاب على الصفحة الثانية عشرة من فضلكم.',
          ),
          DialogueLine(
            'Bilal',
            'Entschuldigung, was bedeutet „Haltestelle“?',
            'عفواً، ما معنى «هالتشتيله»؟',
          ),
          DialogueLine(
            'Lehrerin',
            'Dort hält der Bus. Verstehen Sie das?',
            'هناك تقف الحافلة. هل تفهم ذلك؟',
          ),
          DialogueLine(
            'Bilal',
            'Ja, danke. Und wie ist der Artikel?',
            'نعم، شكراً. وما أداة التعريف؟',
          ),
          DialogueLine(
            'Lehrerin',
            'Es ist feminin. Schreiben Sie das Wort bitte ins Heft.',
            'الكلمة مؤنّثة. اكتبها في الدفتر من فضلك.',
          ),
          DialogueLine(
            'Bilal',
            'Gut. Haben wir heute Hausaufgaben?',
            'حسناً. هل لدينا واجب اليوم؟',
          ),
        ],
        phrases: [
          Phrase('Ich habe eine Frage.', 'عندي سؤال.'),
          Phrase(
            'Können Sie das bitte wiederholen?',
            'هل يمكنك أن تعيد ذلك من فضلك؟',
          ),
          Phrase('Ich verstehe das Wort nicht.', 'لا أفهم هذه الكلمة.'),
          Phrase('Wie heißt das auf Deutsch?', 'ما اسم هذا بالألمانية؟'),
          Phrase('Ich habe mein Heft vergessen.', 'نسيت دفتري.'),
          Phrase('Hast du einen Kugelschreiber für mich?', 'هل عندك قلم لي؟'),
          Phrase('Ich bin mit der Übung fertig.', 'انتهيت من التمرين.'),
          Phrase('Wir arbeiten zu zweit.', 'نعمل اثنين اثنين.'),
          Phrase('Der Kurs beginnt um neun.', 'تبدأ الدورة في التاسعة.'),
          Phrase('Die Prüfung ist im Juni.', 'الامتحان في يونيو.'),
        ],
        questions: [
          Phrase(
            'Wie heißt deine Lehrerin oder dein Lehrer?',
            'ما اسم معلّمتك أو معلّمك؟',
          ),
          Phrase('Wann lernst du am liebsten?', 'متى تفضّل أن تتعلّم؟'),
          Phrase(
            'Welches deutsche Wort findest du schön?',
            'أيّ كلمة ألمانية تجدها جميلة؟',
          ),
          Phrase(
            'Was ist schwer für dich: Lesen oder Sprechen?',
            'ما الصعب عليك: القراءة أم الكلام؟',
          ),
          Phrase('Mit wem übst du Deutsch?', 'مع من تتدرّب على الألمانية؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-bakery',
    titleGerman: 'In der Bäckerei',
    title: 'في المخبز',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Verkäufer',
            'Guten Morgen! Wer ist der Nächste?',
            'صباح الخير! من التالي؟',
          ),
          DialogueLine(
            'Nour',
            'Ich, bitte. Ich möchte vier Brötchen.',
            'أنا من فضلك. أريد أربعة خبزات صغيرة.',
          ),
          DialogueLine(
            'Verkäufer',
            'Die normalen oder die mit Käse?',
            'العادية أم التي بالجبن؟',
          ),
          DialogueLine(
            'Nour',
            'Zwei normale und zwei mit Käse. Ist das Brot frisch?',
            'اثنان عاديان واثنان بالجبن. هل الخبز طازج؟',
          ),
          DialogueLine(
            'Verkäufer',
            'Ja, es ist noch warm. Möchten Sie eins?',
            'نعم، ما زال ساخناً. هل تريدين واحداً؟',
          ),
          DialogueLine(
            'Nour',
            'Gern, ein halbes. Das ist dann alles.',
            'بكل سرور، نصف خبزة. هذا كل شيء.',
          ),
        ],
        phrases: [
          Phrase('Ich hätte gern ein Stück Kuchen.', 'أريد قطعة كعك من فضلك.'),
          Phrase('Zwei Brötchen, bitte.', 'خبزتان صغيرتان من فضلك.'),
          Phrase('Schneiden Sie das Brot bitte.', 'قطّع الخبز من فضلك.'),
          Phrase('Was kostet die Torte?', 'كم ثمن الكعكة الكبيرة؟'),
          Phrase('Ich brauche keine Tüte.', 'لا أحتاج إلى كيس.'),
          Phrase('Das riecht gut!', 'رائحته طيّبة!'),
          Phrase('Ist da Fleisch drin?', 'هل فيه لحم؟'),
          Phrase('Ich bin an der Reihe.', 'جاء دوري.'),
          Phrase('Das macht sechs Euro zehn.', 'المجموع ستة يورو وعشرة سنتات.'),
          Phrase(
            'Haben Sie auch Kaffee zum Mitnehmen?',
            'هل لديكم قهوة نأخذها معنا؟',
          ),
        ],
        questions: [
          Phrase('Wo kaufst du dein Brot?', 'من أين تشتري خبزك؟'),
          Phrase('Isst du lieber Brot oder Reis?', 'هل تفضّل الخبز أم الأرز؟'),
          Phrase('Magst du süße Sachen?', 'هل تحبّ الحلويات؟'),
          Phrase('Backst du manchmal selbst?', 'هل تخبز بنفسك أحياناً؟'),
          Phrase(
            'Wann macht die Bäckerei bei dir auf?',
            'متى يفتح المخبز عندك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-market',
    titleGerman: 'Auf dem Markt',
    title: 'في السوق',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Verkäuferin',
            'Heute sind die Erdbeeren sehr süß! Möchten Sie probieren?',
            'الفراولة حلوة جداً اليوم! هل تريد أن تتذوّقها؟',
          ),
          DialogueLine(
            'Hamza',
            'Oh, lecker! Was kostet ein Kilo?',
            'آه، لذيذة! كم ثمن الكيلو؟',
          ),
          DialogueLine(
            'Verkäuferin',
            'Fünf Euro. Zwei Kilo kosten nur acht.',
            'خمسة يورو. والكيلوان بثمانية فقط.',
          ),
          DialogueLine(
            'Hamza',
            'Dann nehme ich zwei. Und ein Pfund Karotten.',
            'إذن آخذ كيلوين. ونصف كيلو جزر.',
          ),
          DialogueLine(
            'Verkäuferin',
            'Brauchen Sie noch Zwiebeln?',
            'هل تحتاج أيضاً إلى بصل؟',
          ),
          DialogueLine(
            'Hamza',
            'Nein, ich habe noch genug zu Hause.',
            'لا، عندي ما يكفي في البيت.',
          ),
        ],
        phrases: [
          Phrase('Die Äpfel kommen aus der Region.', 'التفاح من هذه المنطقة.'),
          Phrase('Ein Kilo Orangen, bitte.', 'كيلو برتقال من فضلك.'),
          Phrase('Sind die Bananen reif?', 'هل الموز ناضج؟'),
          Phrase('Das Gemüse ist ganz frisch.', 'الخضار طازجة تماماً.'),
          Phrase('Geben Sie mir bitte einen Salat.', 'أعطني خسّة من فضلك.'),
          Phrase('Ein bisschen weniger, bitte.', 'أقلّ قليلاً من فضلك.'),
          Phrase(
            'Der Markt ist am Mittwoch und am Samstag.',
            'السوق يومي الأربعاء والسبت.',
          ),
          Phrase('Hier ist das Obst billiger.', 'الفواكه هنا أرخص.'),
          Phrase('Ich habe meine Tasche dabei.', 'معي حقيبتي.'),
          Phrase('Stimmt so, danke!', 'احتفظ بالباقي، شكراً!'),
        ],
        questions: [
          Phrase(
            'Welches Obst isst du am liebsten?',
            'ما الفاكهة المفضّلة لديك؟',
          ),
          Phrase(
            'Gibt es in deiner Stadt einen Markt?',
            'هل يوجد سوق في مدينتك؟',
          ),
          Phrase('Welches Gemüse magst du nicht?', 'ما الخضار التي لا تحبّها؟'),
          Phrase(
            'Kaufst du lieber auf dem Markt oder im Supermarkt?',
            'هل تفضّل الشراء من السوق أم من السوبرماركت؟',
          ),
          Phrase(
            'Was kostet ein Kilo Tomaten bei dir?',
            'كم ثمن كيلو الطماطم عندك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-pharmacy',
    titleGerman: 'In der Apotheke',
    title: 'في الصيدلية',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Apothekerin',
            'Guten Tag, wie kann ich Ihnen helfen?',
            'مرحباً، كيف يمكنني مساعدتك؟',
          ),
          DialogueLine(
            'Rami',
            'Ich habe ein Rezept vom Arzt.',
            'معي وصفة من الطبيب.',
          ),
          DialogueLine(
            'Apothekerin',
            'Einen Moment. Das Medikament ist heute Nachmittag da.',
            'لحظة. يصل الدواء بعد ظهر اليوم.',
          ),
          DialogueLine(
            'Rami',
            'Wann kann ich es abholen?',
            'متى أستطيع أن آخذه؟',
          ),
          DialogueLine(
            'Apothekerin',
            'Ab fünfzehn Uhr. Brauchen Sie noch etwas?',
            'ابتداءً من الثالثة بعد الظهر. هل تحتاج إلى شيء آخر؟',
          ),
          DialogueLine(
            'Rami',
            'Ja, etwas gegen Husten, bitte.',
            'نعم، شيئاً ضدّ السعال من فضلك.',
          ),
        ],
        phrases: [
          Phrase(
            'Haben Sie etwas gegen Kopfschmerzen?',
            'هل لديكم شيء ضدّ الصداع؟',
          ),
          Phrase('Brauche ich dafür ein Rezept?', 'هل أحتاج إلى وصفة لذلك؟'),
          Phrase('Wie oft nehme ich die Tabletten?', 'كم مرّة آخذ الأقراص؟'),
          Phrase(
            'Dreimal am Tag nach dem Essen.',
            'ثلاث مرّات في اليوم بعد الأكل.',
          ),
          Phrase('Das ist für meinen Sohn.', 'هذا لابني.'),
          Phrase('Er ist vier Jahre alt.', 'عمره أربع سنوات.'),
          Phrase('Ich hole das Medikament später ab.', 'سآخذ الدواء لاحقاً.'),
          Phrase(
            'Die Apotheke schließt um halb sieben.',
            'تغلق الصيدلية في السادسة والنصف.',
          ),
          Phrase(
            'Ich brauche auch ein Pflaster.',
            'أحتاج أيضاً إلى لاصق جروح.',
          ),
          Phrase('Der Saft schmeckt nicht gut.', 'طعم الشراب ليس طيّباً.'),
        ],
        questions: [
          Phrase(
            'Ist eine Apotheke in deiner Nähe?',
            'هل توجد صيدلية بالقرب منك؟',
          ),
          Phrase(
            'Was hast du immer zu Hause: Tabletten, Pflaster, Tee?',
            'ماذا لديك دائماً في البيت: أقراص، لاصق جروح، شاي؟',
          ),
          Phrase(
            'Was trinkst du bei einer Erkältung?',
            'ماذا تشرب عند الزكام؟',
          ),
          Phrase('Bist du oft krank?', 'هل تمرض كثيراً؟'),
          Phrase(
            'Wer hilft dir, wenn es dir nicht gut geht?',
            'من يساعدك عندما لا تكون بخير؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-post-office',
    titleGerman: 'Auf der Post',
    title: 'في البريد',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Angestellter',
            'Der Nächste, bitte!',
            'التالي من فضلك!',
          ),
          DialogueLine(
            'Salma',
            'Hallo, ich möchte dieses Paket nach Kairo schicken.',
            'مرحباً، أريد أن أرسل هذا الطرد إلى القاهرة.',
          ),
          DialogueLine(
            'Angestellter',
            'Stellen Sie es bitte auf die Waage. Vier Kilo.',
            'ضعيه على الميزان من فضلك. أربعة كيلوغرامات.',
          ),
          DialogueLine('Salma', 'Wie lange dauert das?', 'كم يستغرق ذلك؟'),
          DialogueLine(
            'Angestellter',
            'Ungefähr zwei Wochen. Füllen Sie bitte dieses Formular aus.',
            'حوالي أسبوعين. املئي هذه الاستمارة من فضلك.',
          ),
          DialogueLine(
            'Salma',
            'Schreibe ich hier den Absender?',
            'هل أكتب المرسل هنا؟',
          ),
        ],
        phrases: [
          Phrase('Ich brauche fünf Briefmarken.', 'أحتاج إلى خمسة طوابع.'),
          Phrase('Der Brief geht nach Österreich.', 'الرسالة إلى النمسا.'),
          Phrase('Ich möchte ein Paket abholen.', 'أريد أن أستلم طرداً.'),
          Phrase('Hier ist mein Ausweis.', 'هذه بطاقة هويتي.'),
          Phrase('Wo muss ich unterschreiben?', 'أين يجب أن أوقّع؟'),
          Phrase('Die Adresse ist falsch.', 'العنوان خاطئ.'),
          Phrase('Das Paket ist zu groß.', 'الطرد كبير جداً.'),
          Phrase(
            'Der Briefkasten ist vor der Tür.',
            'صندوق البريد أمام الباب.',
          ),
          Phrase('Kommt der Brief morgen an?', 'هل تصل الرسالة غداً؟'),
          Phrase(
            'Bitte schreiben Sie die Postleitzahl.',
            'اكتب الرمز البريدي من فضلك.',
          ),
        ],
        questions: [
          Phrase('Bekommst du gern Post?', 'هل تحبّ أن تصلك رسائل؟'),
          Phrase(
            'Wem schreibst du Briefe oder Karten?',
            'لمن تكتب رسائل أو بطاقات؟',
          ),
          Phrase(
            'Bestellst du oft im Internet?',
            'هل تطلب كثيراً من الإنترنت؟',
          ),
          Phrase(
            'Wie weit ist die Post von deiner Wohnung?',
            'كم يبعد البريد عن شقّتك؟',
          ),
          Phrase('Wie ist deine Adresse?', 'ما عنوانك؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-bank',
    titleGerman: 'In der Bank',
    title: 'في المصرف',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Berater',
            'Guten Tag, Sie möchten ein Konto eröffnen?',
            'مرحباً، هل تريدين فتح حساب؟',
          ),
          DialogueLine(
            'Aya',
            'Ja, genau. Welche Papiere brauchen Sie?',
            'نعم، بالضبط. ما الأوراق التي تحتاجون إليها؟',
          ),
          DialogueLine(
            'Berater',
            'Ihren Pass und die Anmeldung, bitte.',
            'جواز سفرك وشهادة تسجيل السكن من فضلك.',
          ),
          DialogueLine(
            'Aya',
            'Die Anmeldung habe ich leider nicht dabei.',
            'للأسف ليست معي شهادة تسجيل السكن.',
          ),
          DialogueLine(
            'Berater',
            'Kein Problem. Kommen Sie morgen wieder.',
            'لا مشكلة. عودي غداً.',
          ),
          DialogueLine(
            'Aya',
            'Gut, dann komme ich um zehn.',
            'حسناً، سآتي في العاشرة إذن.',
          ),
        ],
        phrases: [
          Phrase('Ich möchte ein Konto eröffnen.', 'أريد أن أفتح حساباً.'),
          Phrase('Was kostet das Konto im Monat?', 'كم يكلّف الحساب في الشهر؟'),
          Phrase('Wo ist der Geldautomat?', 'أين الصرّاف الآلي؟'),
          Phrase('Meine Karte funktioniert nicht.', 'بطاقتي لا تعمل.'),
          Phrase('Ich habe meine Karte verloren.', 'أضعت بطاقتي.'),
          Phrase('Ich möchte Geld überweisen.', 'أريد أن أحوّل مالاً.'),
          Phrase(
            'Bitte geben Sie mir kleine Scheine.',
            'أعطني أوراقاً صغيرة من فضلك.',
          ),
          Phrase(
            'Unterschreiben Sie bitte hier unten.',
            'وقّع هنا في الأسفل من فضلك.',
          ),
          Phrase(
            'Die neue Karte kommt mit der Post.',
            'تأتي البطاقة الجديدة بالبريد.',
          ),
          Phrase(
            'Die Bank ist am Samstag geschlossen.',
            'المصرف مغلق يوم السبت.',
          ),
        ],
        questions: [
          Phrase('Bezahlst du oft mit dem Handy?', 'هل تدفع كثيراً بالهاتف؟'),
          Phrase(
            'Wofür brauchst du im Monat viel Geld?',
            'فيمَ تنفق كثيراً من المال في الشهر؟',
          ),
          Phrase(
            'Was ist in deiner Stadt sehr teuer?',
            'ما الغالي جداً في مدينتك؟',
          ),
          Phrase('Sparst du für etwas?', 'هل تدّخر المال لشيء ما؟'),
          Phrase('Wann hat deine Bank geöffnet?', 'متى يفتح مصرفك؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-hairdresser',
    titleGerman: 'Beim Friseur',
    title: 'عند الحلّاق',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Friseurin',
            'Hallo! Haben Sie einen Termin?',
            'مرحباً! هل لديك موعد؟',
          ),
          DialogueLine(
            'Samir',
            'Nein. Muss ich lange warten?',
            'لا. هل يجب أن أنتظر طويلاً؟',
          ),
          DialogueLine(
            'Friseurin',
            'Nur zehn Minuten. Was machen wir heute?',
            'عشر دقائق فقط. ماذا نفعل اليوم؟',
          ),
          DialogueLine(
            'Samir',
            'Schneiden, bitte. Nicht zu kurz.',
            'قصّ من فضلك. ليس قصيراً جداً.',
          ),
          DialogueLine('Friseurin', 'Ist es so gut?', 'هل هذا جيّد هكذا؟'),
          DialogueLine(
            'Samir',
            'Hier vorne noch ein bisschen, bitte.',
            'هنا في الأمام قليلاً بعد من فضلك.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich möchte einen Termin für Freitag.',
            'أريد موعداً ليوم الجمعة.',
          ),
          Phrase('Waschen und schneiden, bitte.', 'غسل وقصّ من فضلك.'),
          Phrase('Meine Haare sind zu lang.', 'شعري طويل جداً.'),
          Phrase('An den Seiten ganz kurz.', 'قصير جداً على الجانبين.'),
          Phrase('Das Wasser ist zu heiß.', 'الماء ساخن جداً.'),
          Phrase('Das sieht toll aus!', 'يبدو هذا رائعاً!'),
          Phrase('Was kostet ein Haarschnitt?', 'كم ثمن قصّة الشعر؟'),
          Phrase('Ich habe braune Haare.', 'شعري بنّي.'),
          Phrase('Der Friseur hat am Montag zu.', 'الحلّاق مغلق يوم الاثنين.'),
          Phrase(
            'Kann ich mal in den Spiegel sehen?',
            'هل أستطيع أن أنظر في المرآة؟',
          ),
        ],
        questions: [
          Phrase('Wie oft gehst du zum Friseur?', 'كم مرّة تذهب إلى الحلّاق؟'),
          Phrase(
            'Magst du lieber kurze oder lange Haare?',
            'هل تفضّل الشعر القصير أم الطويل؟',
          ),
          Phrase('Welche Farbe haben deine Haare?', 'ما لون شعرك؟'),
          Phrase(
            'Wer in deiner Familie hat lange Haare?',
            'من في عائلتك شعره طويل؟',
          ),
          Phrase(
            'Was kostet der Friseur in deiner Stadt?',
            'كم يكلّف الحلّاق في مدينتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-bus',
    titleGerman: 'Im Bus',
    title: 'في الحافلة',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Fahrer',
            'Guten Morgen, wohin möchten Sie?',
            'صباح الخير، إلى أين تريدين الذهاب؟',
          ),
          DialogueLine(
            'Farah',
            'Zum Krankenhaus, bitte. Fährt der Bus dorthin?',
            'إلى المستشفى من فضلك. هل تذهب الحافلة إلى هناك؟',
          ),
          DialogueLine(
            'Fahrer',
            'Ja, das ist die sechste Haltestelle.',
            'نعم، إنها المحطّة السادسة.',
          ),
          DialogueLine(
            'Farah',
            'Ein Ticket, bitte. Kann ich hier bezahlen?',
            'تذكرة من فضلك. هل أستطيع أن أدفع هنا؟',
          ),
          DialogueLine(
            'Fahrer',
            'Ja. Zwei Euro achtzig.',
            'نعم. يوروان وثمانون سنتاً.',
          ),
          DialogueLine(
            'Farah',
            'Danke. Sagen Sie mir bitte Bescheid?',
            'شكراً. هل تخبرني حين نصل من فضلك؟',
          ),
        ],
        phrases: [
          Phrase('Hält der Bus am Rathaus?', 'هل تقف الحافلة عند دار البلدية؟'),
          Phrase(
            'Welche Linie fährt zum Zoo?',
            'أيّ خطّ يذهب إلى حديقة الحيوان؟',
          ),
          Phrase('Ist dieser Platz frei?', 'هل هذا المكان خالٍ؟'),
          Phrase('Ich steige hier aus.', 'أنزل هنا.'),
          Phrase('Der Bus ist sehr voll.', 'الحافلة مزدحمة جداً.'),
          Phrase(
            'Der nächste Bus kommt in acht Minuten.',
            'تأتي الحافلة التالية بعد ثماني دقائق.',
          ),
          Phrase('Ich habe eine Monatskarte.', 'عندي بطاقة شهرية.'),
          Phrase('Setzen Sie sich bitte!', 'اجلس من فضلك!'),
          Phrase('Wir sind gleich da.', 'سنصل بعد قليل.'),
          Phrase(
            'Halt, meine Tasche ist noch im Bus!',
            'توقّف، ما زالت حقيبتي في الحافلة!',
          ),
        ],
        questions: [
          Phrase(
            'Wie kommst du zur Arbeit oder zur Schule?',
            'كيف تذهب إلى العمل أو المدرسة؟',
          ),
          Phrase('Wie lange fährst du?', 'كم تستغرق رحلتك؟'),
          Phrase(
            'Was machst du im Bus: lesen, Musik hören, schlafen?',
            'ماذا تفعل في الحافلة: تقرأ، تسمع الموسيقى، تنام؟',
          ),
          Phrase(
            'Was kostet ein Ticket in deiner Stadt?',
            'كم ثمن التذكرة في مدينتك؟',
          ),
          Phrase(
            'Fährst du lieber Bus oder Auto?',
            'هل تفضّل الحافلة أم السيارة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-taxi',
    titleGerman: 'Im Taxi',
    title: 'في سيارة الأجرة',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Taxifahrerin',
            'Steigen Sie ein! Wohin geht es?',
            'اركب! إلى أين؟',
          ),
          DialogueLine(
            'Tarek',
            'Zur Mozartstraße 15, bitte. Ich habe es eilig.',
            'إلى شارع موتسارت رقم 15 من فضلك. أنا مستعجل.',
          ),
          DialogueLine(
            'Taxifahrerin',
            'Das sind nur zwölf Minuten.',
            'إنها اثنتا عشرة دقيقة فقط.',
          ),
          DialogueLine(
            'Tarek',
            'Gut. Was kostet das ungefähr?',
            'جيّد. كم يكلّف ذلك تقريباً؟',
          ),
          DialogueLine(
            'Taxifahrerin',
            'Ungefähr achtzehn Euro.',
            'حوالي ثمانية عشر يورو.',
          ),
          DialogueLine(
            'Tarek',
            'In Ordnung. Halten Sie bitte vor dem Hotel.',
            'حسناً. قف أمام الفندق من فضلك.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich brauche ein Taxi für sechs Uhr.',
            'أحتاج إلى سيارة أجرة في السادسة.',
          ),
          Phrase('Zum Flughafen, bitte!', 'إلى المطار من فضلك!'),
          Phrase(
            'Können Sie hier kurz warten?',
            'هل يمكنك أن تنتظر هنا قليلاً؟',
          ),
          Phrase('Fahren Sie bitte langsamer.', 'قُد ببطء أكثر من فضلك.'),
          Phrase(
            'Hier links und dann geradeaus.',
            'هنا إلى اليسار ثم إلى الأمام.',
          ),
          Phrase('Ich habe zwei Koffer.', 'معي حقيبتان كبيرتان.'),
          Phrase(
            'Kann ich eine Quittung haben?',
            'هل يمكنني الحصول على إيصال؟',
          ),
          Phrase('Wir sind zu viert.', 'نحن أربعة.'),
          Phrase('Hier können Sie halten.', 'يمكنك أن تقف هنا.'),
          Phrase('Heute ist viel Verkehr.', 'حركة المرور كثيفة اليوم.'),
        ],
        questions: [
          Phrase('Wann fährst du mit dem Taxi?', 'متى تركب سيارة أجرة؟'),
          Phrase(
            'Sind Taxis in deiner Stadt teuer?',
            'هل سيارات الأجرة غالية في مدينتك؟',
          ),
          Phrase('Hast du einen Führerschein?', 'هل عندك رخصة قيادة؟'),
          Phrase(
            'Sprichst du gern mit dem Fahrer?',
            'هل تحبّ أن تتحدّث مع السائق؟',
          ),
          Phrase('Wie weit ist der Flughafen von dir?', 'كم يبعد المطار عنك؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-directions',
    titleGerman: 'Nach dem Weg fragen',
    title: 'السؤال عن الطريق',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Touristin',
            'Entschuldigen Sie, wo ist das Stadtmuseum?',
            'عفواً، أين متحف المدينة؟',
          ),
          DialogueLine(
            'Herr Kaya',
            'Gehen Sie hier geradeaus bis zur Ampel.',
            'سيري من هنا إلى الأمام حتى إشارة المرور.',
          ),
          DialogueLine(
            'Touristin',
            'Und dann rechts oder links?',
            'ثم يميناً أم يساراً؟',
          ),
          DialogueLine(
            'Herr Kaya',
            'Links. Das Museum ist neben der Kirche.',
            'يساراً. المتحف بجانب الكنيسة.',
          ),
          DialogueLine('Touristin', 'Ist es weit zu Fuß?', 'هل هو بعيد مشياً؟'),
          DialogueLine(
            'Herr Kaya',
            'Nein, nur fünf Minuten. Viel Spaß!',
            'لا، خمس دقائق فقط. وقتاً ممتعاً!',
          ),
        ],
        phrases: [
          Phrase('Ich suche die Schillerstraße.', 'أبحث عن شارع شيلر.'),
          Phrase('Gibt es hier einen Supermarkt?', 'هل يوجد سوبرماركت هنا؟'),
          Phrase(
            'Gehen Sie die zweite Straße rechts.',
            'خذ الشارع الثاني إلى اليمين.',
          ),
          Phrase('Das ist gleich um die Ecke.', 'إنه خلف الزاوية مباشرة.'),
          Phrase('Die Bank ist gegenüber vom Park.', 'المصرف مقابل الحديقة.'),
          Phrase('Ich bin nicht von hier.', 'لست من هنا.'),
          Phrase(
            'Können Sie mir das auf der Karte zeigen?',
            'هل يمكنك أن تريني ذلك على الخريطة؟',
          ),
          Phrase('Gehen Sie über die Brücke.', 'اعبر الجسر.'),
          Phrase('Nehmen Sie lieber den Bus.', 'من الأفضل أن تأخذ الحافلة.'),
          Phrase('Ich finde den Eingang nicht.', 'لا أجد المدخل.'),
        ],
        questions: [
          Phrase('Was ist gegenüber von deinem Haus?', 'ماذا يوجد مقابل بيتك؟'),
          Phrase(
            'Wie kommt man von dir zum Bahnhof?',
            'كيف نصل من بيتك إلى محطّة القطار؟',
          ),
          Phrase('Gehst du gern zu Fuß?', 'هل تحبّ المشي؟'),
          Phrase(
            'Was gibt es im Zentrum von deiner Stadt?',
            'ماذا يوجد في وسط مدينتك؟',
          ),
          Phrase(
            'Benutzt du eine Karte oder dein Handy?',
            'هل تستخدم خريطة أم هاتفك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-hotel',
    titleGerman: 'Im Hotel',
    title: 'في الفندق',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Rezeption',
            'Herzlich willkommen! Wie ist Ihr Name?',
            'أهلاً وسهلاً! ما اسمك؟',
          ),
          DialogueLine(
            'Frau Amri',
            'Amri. Ich habe ein Einzelzimmer reserviert.',
            'عمري. حجزت غرفة لشخص واحد.',
          ),
          DialogueLine(
            'Rezeption',
            'Ja, für drei Nächte. Hier ist Ihr Schlüssel, Zimmer 214.',
            'نعم، لثلاث ليالٍ. هذا مفتاحك، الغرفة 214.',
          ),
          DialogueLine(
            'Frau Amri',
            'Danke. Wann gibt es Frühstück?',
            'شكراً. متى يكون الفطور؟',
          ),
          DialogueLine(
            'Rezeption',
            'Von halb sieben bis zehn, im Erdgeschoss.',
            'من السادسة والنصف إلى العاشرة، في الطابق الأرضي.',
          ),
          DialogueLine(
            'Frau Amri',
            'Prima. Und wie ist das Passwort für das Internet?',
            'ممتاز. وما كلمة سرّ الإنترنت؟',
          ),
        ],
        phrases: [
          Phrase(
            'Haben Sie noch ein Zimmer frei?',
            'هل ما زالت لديكم غرفة خالية؟',
          ),
          Phrase('Ich bleibe eine Woche.', 'أبقى أسبوعاً.'),
          Phrase('Kostet das Frühstück extra?', 'هل للفطور ثمن إضافي؟'),
          Phrase(
            'Die Heizung im Zimmer ist kaputt.',
            'التدفئة في الغرفة معطّلة.',
          ),
          Phrase(
            'Kann ich mein Gepäck hier lassen?',
            'هل يمكنني أن أترك أمتعتي هنا؟',
          ),
          Phrase(
            'Wecken Sie mich bitte um sechs.',
            'أيقظوني في السادسة من فضلكم.',
          ),
          Phrase('Das Zimmer ist sehr laut.', 'الغرفة صاخبة جداً.'),
          Phrase('Wir brauchen noch ein Handtuch.', 'نحتاج إلى منشفة أخرى.'),
          Phrase('Ich reise morgen früh ab.', 'أغادر غداً صباحاً.'),
          Phrase('Der Schlüssel passt nicht.', 'المفتاح لا يناسب.'),
        ],
        questions: [
          Phrase('Schläfst du gern im Hotel?', 'هل تحبّ النوم في الفندق؟'),
          Phrase('Was ist dir im Hotel wichtig?', 'ما المهمّ لك في الفندق؟'),
          Phrase(
            'In welcher Stadt möchtest du ein Hotel buchen?',
            'في أيّ مدينة تريد أن تحجز فندقاً؟',
          ),
          Phrase('Mit wem fährst du in den Urlaub?', 'مع من تسافر في العطلة؟'),
          Phrase(
            'Was isst du im Hotel zum Frühstück?',
            'ماذا تأكل على الفطور في الفندق؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-cafe',
    titleGerman: 'Im Café',
    title: 'في المقهى',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine('Lea', 'Was nimmst du?', 'ماذا تأخذين؟'),
          DialogueLine(
            'Yasmin',
            'Einen Tee mit Zitrone. Und du?',
            'شاياً بالليمون. وأنتِ؟',
          ),
          DialogueLine(
            'Lea',
            'Einen Kaffee mit Milch. Möchtest du auch Kuchen?',
            'قهوة بالحليب. هل تريدين كعكاً أيضاً؟',
          ),
          DialogueLine(
            'Yasmin',
            'Ja, der Apfelkuchen sieht gut aus.',
            'نعم، كعكة التفاح تبدو طيّبة.',
          ),
          DialogueLine(
            'Lea',
            'Dann nehmen wir zwei Stück. Ich bezahle heute.',
            'إذن نأخذ قطعتين. أنا أدفع اليوم.',
          ),
          DialogueLine(
            'Yasmin',
            'Das ist nett von dir. Danke!',
            'هذا لطف منك. شكراً!',
          ),
        ],
        phrases: [
          Phrase('Einen Espresso, bitte.', 'قهوة إسبريسو من فضلك.'),
          Phrase('Mit Milch und ohne Zucker.', 'بالحليب وبلا سكّر.'),
          Phrase('Wir möchten draußen sitzen.', 'نريد أن نجلس في الخارج.'),
          Phrase('Der Kaffee ist kalt.', 'القهوة باردة.'),
          Phrase('Das war sehr lecker.', 'كان ذلك لذيذاً جداً.'),
          Phrase('Wir zahlen getrennt.', 'ندفع كلٌّ على حدة.'),
          Phrase('Haben Sie auch Eis?', 'هل لديكم مثلّجات أيضاً؟'),
          Phrase('Hier ist es gemütlich.', 'المكان هنا مريح.'),
          Phrase('Ist hier noch frei?', 'هل هذا المكان خالٍ؟'),
          Phrase('Ich trinke lieber Tee.', 'أفضّل الشاي.'),
        ],
        questions: [
          Phrase(
            'Trinkst du lieber Kaffee oder Tee?',
            'هل تفضّل القهوة أم الشاي؟',
          ),
          Phrase('Wie oft gehst du ins Café?', 'كم مرّة تذهب إلى المقهى؟'),
          Phrase('Mit wem triffst du dich dort?', 'مع من تلتقي هناك؟'),
          Phrase('Was kostet ein Kaffee bei dir?', 'كم ثمن القهوة عندك؟'),
          Phrase('Nimmst du Zucker?', 'هل تأخذ سكّراً؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-birthday',
    titleGerman: 'Zum Geburtstag',
    title: 'عيد الميلاد',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Karim',
            'Alles Gute zum Geburtstag, Sophie!',
            'عيد ميلاد سعيد يا صوفي!',
          ),
          DialogueLine(
            'Sophie',
            'Danke, Karim! Komm rein!',
            'شكراً يا كريم! ادخل!',
          ),
          DialogueLine('Karim', 'Hier, das ist für dich.', 'تفضّلي، هذا لكِ.'),
          DialogueLine(
            'Sophie',
            'Oh, ein Buch! Das ist ja toll!',
            'آه، كتاب! هذا رائع!',
          ),
          DialogueLine(
            'Karim',
            'Wie alt wirst du heute?',
            'كم يصبح عمركِ اليوم؟',
          ),
          DialogueLine(
            'Sophie',
            'Dreiundzwanzig. Möchtest du ein Stück Torte?',
            'ثلاثة وعشرين. هل تريد قطعة كعك؟',
          ),
        ],
        phrases: [
          Phrase('Wann hast du Geburtstag?', 'متى عيد ميلادك؟'),
          Phrase('Mein Geburtstag ist im April.', 'عيد ميلادي في أبريل.'),
          Phrase('Ich werde dreißig.', 'سأبلغ الثلاثين.'),
          Phrase('Wir feiern bei mir zu Hause.', 'نحتفل عندي في البيت.'),
          Phrase('Bring bitte Getränke mit!', 'أحضر معك مشروبات من فضلك!'),
          Phrase('Ich schenke ihr Blumen.', 'أهديها أزهاراً.'),
          Phrase('Vielen Dank für das Geschenk!', 'شكراً جزيلاً على الهدية!'),
          Phrase('Alle singen zusammen ein Lied.', 'الجميع يغنّون أغنية معاً.'),
          Phrase('Die Party beginnt um sieben.', 'تبدأ الحفلة في السابعة.'),
          Phrase('Der Kuchen ist mit Schokolade.', 'الكعكة بالشوكولاتة.'),
        ],
        questions: [
          Phrase(
            'In welchem Monat hast du Geburtstag?',
            'في أيّ شهر عيد ميلادك؟',
          ),
          Phrase('Wie feierst du deinen Geburtstag?', 'كيف تحتفل بعيد ميلادك؟'),
          Phrase('Was wünschst du dir?', 'ماذا تتمنّى؟'),
          Phrase('Was schenkst du deinen Freunden?', 'ماذا تهدي أصدقاءك؟'),
          Phrase('Wer kommt zu deiner Feier?', 'من يأتي إلى حفلتك؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-invitation',
    titleGerman: 'Eine Einladung',
    title: 'دعوة',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Nina',
            'Khaled, möchtest du am Freitag zu uns kommen?',
            'خالد، هل تريد أن تأتي إلينا يوم الجمعة؟',
          ),
          DialogueLine(
            'Khaled',
            'Gern! Gibt es etwas zu feiern?',
            'بكل سرور! هل هناك مناسبة؟',
          ),
          DialogueLine(
            'Nina',
            'Nein, wir kochen nur zusammen.',
            'لا، نطبخ معاً فقط.',
          ),
          DialogueLine(
            'Khaled',
            'Schön. Was soll ich mitbringen?',
            'جميل. ماذا أُحضر معي؟',
          ),
          DialogueLine(
            'Nina',
            'Vielleicht einen Nachtisch. Isst du alles?',
            'ربّما حلوى. هل تأكل كل شيء؟',
          ),
          DialogueLine(
            'Khaled',
            'Fast alles, nur kein Schweinefleisch.',
            'كل شيء تقريباً، إلا لحم الخنزير.',
          ),
        ],
        phrases: [
          Phrase('Kommst du am Samstag zu mir?', 'هل تأتي إليّ يوم السبت؟'),
          Phrase('Danke für die Einladung!', 'شكراً على الدعوة!'),
          Phrase('Ja, ich komme sehr gern.', 'نعم، آتي بكل سرور.'),
          Phrase('Leider kann ich nicht kommen.', 'للأسف لا أستطيع أن آتي.'),
          Phrase('Vielleicht ein anderes Mal.', 'ربّما في مرّة أخرى.'),
          Phrase(
            'Darf ich meinen Bruder mitbringen?',
            'هل يمكنني أن أُحضر أخي معي؟',
          ),
          Phrase('Wir sind ungefähr acht Personen.', 'نحن حوالي ثمانية أشخاص.'),
          Phrase(
            'Bei uns zieht man die Schuhe aus.',
            'عندنا يخلع الناس أحذيتهم.',
          ),
          Phrase('Fühl dich wie zu Hause!', 'البيت بيتك!'),
          Phrase('Es war ein schöner Abend.', 'كانت أمسية جميلة.'),
        ],
        questions: [
          Phrase('Wen lädst du gern ein?', 'من تحبّ أن تدعو؟'),
          Phrase('Was kochst du für Gäste?', 'ماذا تطبخ للضيوف؟'),
          Phrase(
            'Was bringst du mit, wenn du Freunde besuchst?',
            'ماذا تُحضر معك عندما تزور أصدقاءك؟',
          ),
          Phrase('Wann hattest du zuletzt Besuch?', 'متى زارك ضيوف آخر مرّة؟'),
          Phrase(
            'Wie viele Leute passen in deine Wohnung?',
            'كم شخصاً تسع شقّتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-phone-call',
    titleGerman: 'Am Telefon',
    title: 'على الهاتف',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Herr Lang',
            'Firma Lang, guten Tag.',
            'شركة لانغ، مرحباً.',
          ),
          DialogueLine(
            'Dina',
            'Guten Tag, hier ist Dina Saleh. Ist Frau Weber da?',
            'مرحباً، معك دينا صالح. هل السيدة فيبر موجودة؟',
          ),
          DialogueLine(
            'Herr Lang',
            'Nein, sie ist gerade in einer Besprechung.',
            'لا، هي الآن في اجتماع.',
          ),
          DialogueLine(
            'Dina',
            'Kann ich eine Nachricht hinterlassen?',
            'هل يمكنني أن أترك رسالة؟',
          ),
          DialogueLine(
            'Herr Lang',
            'Natürlich. Wie ist Ihre Nummer?',
            'طبعاً. ما رقمك؟',
          ),
          DialogueLine(
            'Dina',
            'Null eins sieben sechs, drei zwei acht vier fünf.',
            'صفر واحد سبعة ستة، ثلاثة اثنان ثمانية أربعة خمسة.',
          ),
        ],
        phrases: [
          Phrase('Hallo, wer ist da?', 'مرحباً، من معي؟'),
          Phrase(
            'Ich möchte mit Herrn Schulz sprechen.',
            'أريد أن أتحدّث مع السيد شولتس.',
          ),
          Phrase('Einen Augenblick, bitte.', 'لحظة من فضلك.'),
          Phrase('Es ist besetzt.', 'الخطّ مشغول.'),
          Phrase('Ich rufe später noch einmal an.', 'سأتّصل مرّة أخرى لاحقاً.'),
          Phrase(
            'Können Sie bitte lauter sprechen?',
            'هل يمكنك أن ترفع صوتك من فضلك؟',
          ),
          Phrase('Ich höre Sie schlecht.', 'لا أسمعك جيّداً.'),
          Phrase('Bitte rufen Sie mich zurück.', 'عاود الاتصال بي من فضلك.'),
          Phrase('Sie haben die falsche Nummer.', 'الرقم الذي طلبته خاطئ.'),
          Phrase(
            'Danke für Ihren Anruf. Auf Wiederhören!',
            'شكراً على اتصالك. مع السلامة!',
          ),
        ],
        questions: [
          Phrase(
            'Mit wem telefonierst du oft?',
            'مع من تتحدّث كثيراً بالهاتف؟',
          ),
          Phrase(
            'Telefonierst du lieber oder schreibst du Nachrichten?',
            'هل تفضّل الاتصال أم كتابة الرسائل؟',
          ),
          Phrase(
            'Wie lange telefonierst du am Tag?',
            'كم تتحدّث بالهاتف في اليوم؟',
          ),
          Phrase(
            'Ist Telefonieren auf Deutsch schwer für dich?',
            'هل الاتصال بالألمانية صعب عليك؟',
          ),
          Phrase(
            'Wen rufst du am Wochenende an?',
            'بمن تتّصل في نهاية الأسبوع؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-daily-routine',
    titleGerman: 'Mein Tag',
    title: 'يومي',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Eva',
            'Wann beginnt dein Tag, Nabil?',
            'متى يبدأ يومك يا نبيل؟',
          ),
          DialogueLine(
            'Nabil',
            'Sehr früh. Ich stehe um halb sechs auf.',
            'مبكّراً جداً. أستيقظ في الخامسة والنصف.',
          ),
          DialogueLine(
            'Eva',
            'Oh! Und wann gehst du ins Bett?',
            'أوه! ومتى تذهب إلى السرير؟',
          ),
          DialogueLine(
            'Nabil',
            'Um zehn. Dann bin ich immer müde.',
            'في العاشرة. أكون متعباً دائماً حينها.',
          ),
          DialogueLine(
            'Eva',
            'Hast du am Nachmittag Zeit für dich?',
            'هل لديك وقت لنفسك بعد الظهر؟',
          ),
          DialogueLine(
            'Nabil',
            'Ja, dann gehe ich spazieren oder lese.',
            'نعم، حينها أتنزّه أو أقرأ.',
          ),
        ],
        phrases: [
          Phrase('Ich stehe um sieben Uhr auf.', 'أستيقظ في السابعة.'),
          Phrase('Zuerst dusche ich.', 'أوّلاً أستحمّ.'),
          Phrase('Dann mache ich Frühstück.', 'ثم أُعدّ الفطور.'),
          Phrase('Um acht gehe ich aus dem Haus.', 'أخرج من البيت في الثامنة.'),
          Phrase(
            'Mittags esse ich in der Kantine.',
            'آكل ظهراً في مطعم العمل.',
          ),
          Phrase('Am Nachmittag kaufe ich ein.', 'أتسوّق بعد الظهر.'),
          Phrase('Abends koche ich für alle.', 'أطبخ للجميع مساءً.'),
          Phrase('Nach dem Essen sehe ich fern.', 'أشاهد التلفاز بعد الأكل.'),
          Phrase('Ich schlafe sieben Stunden.', 'أنام سبع ساعات.'),
          Phrase('Am Sonntag schlafe ich lange.', 'أنام طويلاً يوم الأحد.'),
        ],
        questions: [
          Phrase('Wann gehst du ins Bett?', 'متى تذهب إلى السرير؟'),
          Phrase(
            'Was machst du nach dem Aufstehen zuerst?',
            'ما أوّل شيء تفعله بعد الاستيقاظ؟',
          ),
          Phrase('Wo isst du zu Mittag?', 'أين تتغدّى؟'),
          Phrase(
            'Welcher Tag in der Woche ist dein Lieblingstag?',
            'ما يومك المفضّل في الأسبوع؟',
          ),
          Phrase(
            'Bist du morgens oder abends fit?',
            'هل تكون نشيطاً صباحاً أم مساءً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-breakfast',
    titleGerman: 'Beim Frühstück',
    title: 'على الفطور',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Mama',
            'Ilias, das Frühstück ist fertig!',
            'إلياس، الفطور جاهز!',
          ),
          DialogueLine(
            'Ilias',
            'Ich komme! Gibt es noch Honig?',
            'أنا قادم! هل بقي عسل؟',
          ),
          DialogueLine(
            'Mama',
            'Ja, neben der Butter. Möchtest du ein Ei?',
            'نعم، بجانب الزبدة. هل تريد بيضة؟',
          ),
          DialogueLine(
            'Ilias',
            'Nein, danke. Nur Brot und ein Glas Milch.',
            'لا شكراً. خبزاً وكأس حليب فقط.',
          ),
          DialogueLine(
            'Mama',
            'Iss langsam! Du hast noch Zeit.',
            'كُل ببطء! ما زال لديك وقت.',
          ),
          DialogueLine(
            'Ilias',
            'Aber der Bus kommt in zehn Minuten!',
            'لكن الحافلة تأتي بعد عشر دقائق!',
          ),
        ],
        phrases: [
          Phrase(
            'Zum Frühstück esse ich Müsli.',
            'آكل الحبوب بالحليب على الفطور.',
          ),
          Phrase('Gib mir bitte die Marmelade.', 'أعطني المربّى من فضلك.'),
          Phrase('Der Tee ist noch zu heiß.', 'الشاي ما زال ساخناً جداً.'),
          Phrase('Es gibt kein Brot mehr.', 'لم يبقَ خبز.'),
          Phrase('Ich trinke morgens nur Wasser.', 'أشرب الماء فقط صباحاً.'),
          Phrase('Möchtest du noch etwas?', 'هل تريد شيئاً آخر؟'),
          Phrase('Nein, ich bin schon satt.', 'لا، لقد شبعت.'),
          Phrase(
            'Am Wochenende frühstücken wir lange.',
            'نفطر طويلاً في نهاية الأسبوع.',
          ),
          Phrase('Der Tisch ist schon gedeckt.', 'الطاولة جاهزة.'),
          Phrase('Heute habe ich keinen Hunger.', 'لا أشعر بالجوع اليوم.'),
        ],
        questions: [
          Phrase('Was isst du zum Frühstück?', 'ماذا تأكل على الفطور؟'),
          Phrase('Mit wem frühstückst du?', 'مع من تفطر؟'),
          Phrase(
            'Was isst man in deinem Land am Morgen?',
            'ماذا يأكل الناس في بلدك صباحاً؟',
          ),
          Phrase(
            'Frühstückst du zu Hause oder unterwegs?',
            'هل تفطر في البيت أم في الطريق؟',
          ),
          Phrase('Wer macht bei dir das Frühstück?', 'من يُعدّ الفطور عندك؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-cooking',
    titleGerman: 'Zusammen kochen',
    title: 'الطبخ معاً',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine('Jan', 'Was kochen wir heute?', 'ماذا نطبخ اليوم؟'),
          DialogueLine(
            'Mariam',
            'Couscous mit Gemüse. Das geht schnell.',
            'كسكسي بالخضار. إنه سريع.',
          ),
          DialogueLine(
            'Jan',
            'Super! Was brauchen wir dafür?',
            'رائع! ماذا نحتاج لذلك؟',
          ),
          DialogueLine(
            'Mariam',
            'Karotten, Kartoffeln, Zwiebeln und Öl.',
            'جزر وبطاطس وبصل وزيت.',
          ),
          DialogueLine(
            'Jan',
            'Ich schneide die Karotten. Wo ist ein Messer?',
            'أنا أقطّع الجزر. أين السكّين؟',
          ),
          DialogueLine(
            'Mariam',
            'Hier. Und ich wasche die Kartoffeln.',
            'هنا. وأنا أغسل البطاطس.',
          ),
        ],
        phrases: [
          Phrase('Wo ist das Salz?', 'أين الملح؟'),
          Phrase('Der Topf ist zu klein.', 'القدر صغير جداً.'),
          Phrase('Das Wasser kocht schon.', 'الماء يغلي.'),
          Phrase('Wir brauchen zwei Eier und Mehl.', 'نحتاج إلى بيضتين ودقيق.'),
          Phrase('Probier mal!', 'ذُق!'),
          Phrase(
            'Es fehlt noch ein bisschen Pfeffer.',
            'ينقصه قليل من الفلفل.',
          ),
          Phrase(
            'In zwanzig Minuten ist alles fertig.',
            'كل شيء جاهز بعد عشرين دقيقة.',
          ),
          Phrase('Deckst du bitte den Tisch?', 'هل تجهّز الطاولة من فضلك؟'),
          Phrase('Das Rezept ist von meiner Mutter.', 'الوصفة من أمّي.'),
          Phrase(
            'Vorsicht, der Herd ist noch an!',
            'انتبه، الموقد ما زال يعمل!',
          ),
        ],
        questions: [
          Phrase('Was kannst du gut kochen?', 'ماذا تجيد أن تطبخ؟'),
          Phrase('Wer kocht in deiner Familie?', 'من يطبخ في عائلتك؟'),
          Phrase(
            'Welches Essen aus deinem Land magst du am liebsten?',
            'أيّ طعام من بلدك تفضّل؟',
          ),
          Phrase('Isst du gern scharf?', 'هل تحبّ الأكل الحارّ؟'),
          Phrase('Wie lange kochst du am Abend?', 'كم من الوقت تطبخ مساءً؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-clothes',
    titleGerman: 'Kleidung kaufen',
    title: 'شراء الملابس',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Verkäufer',
            'Guten Tag, was suchen Sie denn?',
            'مرحباً، عمّ تبحثين؟',
          ),
          DialogueLine(
            'Ines',
            'Ja, ich suche ein Kleid für eine Hochzeit.',
            'نعم، أبحث عن فستان لحفل زفاف.',
          ),
          DialogueLine('Verkäufer', 'Welche Größe haben Sie?', 'ما مقاسك؟'),
          DialogueLine(
            'Ines',
            'Achtunddreißig. Haben Sie es auch in Grün?',
            'ثمانية وثلاثون. هل عندكم منه بالأخضر؟',
          ),
          DialogueLine(
            'Verkäufer',
            'Ja, hier. Die Umkleide ist hinten links.',
            'نعم، هنا. غرفة القياس في الخلف إلى اليسار.',
          ),
          DialogueLine(
            'Ines',
            'Es passt genau! Ich nehme es.',
            'إنه مناسب تماماً! سآخذه.',
          ),
        ],
        phrases: [
          Phrase('Die Hose ist mir zu lang.', 'البنطال طويل عليّ.'),
          Phrase('Haben Sie das Hemd in Weiß?', 'هل عندكم القميص بالأبيض؟'),
          Phrase(
            'Kann ich die Bluse anprobieren?',
            'هل يمكنني أن أجرّب البلوزة؟',
          ),
          Phrase('Dieser Pullover ist sehr warm.', 'هذه الكنزة دافئة جداً.'),
          Phrase('Der Mantel steht dir gut.', 'المعطف يليق بك.'),
          Phrase('Eine Nummer größer, bitte.', 'مقاساً أكبر من فضلك.'),
          Phrase(
            'Das T-Shirt kostet nur zehn Euro.',
            'القميص القطني بعشرة يورو فقط.',
          ),
          Phrase('Ich trage gern Schwarz.', 'أحبّ أن ألبس الأسود.'),
          Phrase('Heute ist alles im Angebot.', 'كل شيء مخفّض اليوم.'),
          Phrase('Ich schaue nur, danke.', 'أنا أتفرّج فقط، شكراً.'),
        ],
        questions: [
          Phrase('Was trägst du heute?', 'ماذا تلبس اليوم؟'),
          Phrase(
            'Welche Kleidung brauchst du im Winter?',
            'ما الملابس التي تحتاج إليها في الشتاء؟',
          ),
          Phrase(
            'Kaufst du Kleidung lieber online oder im Geschäft?',
            'هل تفضّل شراء الملابس من الإنترنت أم من المتجر؟',
          ),
          Phrase(
            'Was ziehst du zu einer Hochzeit an?',
            'ماذا تلبس في حفل زفاف؟',
          ),
          Phrase('Welche Farbe trägst du oft?', 'أيّ لون تلبس كثيراً؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-shoes',
    titleGerman: 'Im Schuhgeschäft',
    title: 'في متجر الأحذية',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Verkäuferin',
            'Guten Tag, was für Schuhe suchen Sie?',
            'مرحباً، أيّ نوع من الأحذية تبحث عنه؟',
          ),
          DialogueLine(
            'Walid',
            'Bequeme Schuhe für die Arbeit. Ich stehe viel.',
            'أحذية مريحة للعمل. أقف كثيراً.',
          ),
          DialogueLine(
            'Verkäuferin',
            'Probieren Sie mal diese hier.',
            'جرّب هذه.',
          ),
          DialogueLine(
            'Walid',
            'Der linke Schuh ist gut, aber der rechte drückt.',
            'الحذاء الأيسر جيّد، لكن الأيمن يضغط.',
          ),
          DialogueLine(
            'Verkäuferin',
            'Dann bringe ich Größe vierundvierzig.',
            'سأُحضر إذن المقاس أربعة وأربعين.',
          ),
          DialogueLine(
            'Walid',
            'Ja, so ist es viel besser.',
            'نعم، هكذا أفضل بكثير.',
          ),
        ],
        phrases: [
          Phrase('Ich brauche Winterstiefel.', 'أحتاج إلى حذاء شتوي طويل.'),
          Phrase('Die Schuhe sind mir zu eng.', 'الحذاء ضيّق عليّ.'),
          Phrase(
            'Haben Sie Sportschuhe für Kinder?',
            'هل عندكم أحذية رياضية للأطفال؟',
          ),
          Phrase('Ich habe Größe neununddreißig.', 'مقاسي تسعة وثلاثون.'),
          Phrase('Sind die Schuhe aus Leder?', 'هل الحذاء من الجلد؟'),
          Phrase('Diese Farbe gefällt mir nicht.', 'لا يعجبني هذا اللون.'),
          Phrase('Ich gehe ein paar Schritte.', 'سأمشي بضع خطوات.'),
          Phrase(
            'Das Paar kostet fünfundsechzig Euro.',
            'ثمن الزوج خمسة وستون يورو.',
          ),
          Phrase('Meine alten Schuhe sind kaputt.', 'حذائي القديم ممزّق.'),
          Phrase('Brauchen Sie auch Socken?', 'هل تحتاج إلى جوارب أيضاً؟'),
        ],
        questions: [
          Phrase('Wie viele Paar Schuhe hast du?', 'كم زوجاً من الأحذية عندك؟'),
          Phrase(
            'Welche Schuhe trägst du bei Regen?',
            'أيّ حذاء تلبس عندما تمطر؟',
          ),
          Phrase(
            'Sind deine Schuhe eher bequem oder elegant?',
            'هل أحذيتك مريحة أم أنيقة؟',
          ),
          Phrase('Welche Schuhgröße hast du?', 'ما مقاس حذائك؟'),
          Phrase(
            'Ziehst du zu Hause Hausschuhe an?',
            'هل تلبس نعالاً في البيت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-return',
    titleGerman: 'Etwas umtauschen',
    title: 'تبديل سلعة',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Verkäuferin',
            'Guten Abend, was kann ich für Sie tun?',
            'مساء الخير، ماذا يمكنني أن أفعل لك؟',
          ),
          DialogueLine(
            'Omar',
            'Ich möchte diese Lampe umtauschen. Sie geht nicht an.',
            'أريد أن أبدّل هذا المصباح. إنه لا يشتعل.',
          ),
          DialogueLine(
            'Verkäuferin',
            'Haben Sie noch den Kassenbon?',
            'هل ما زال معك إيصال الشراء؟',
          ),
          DialogueLine(
            'Omar',
            'Ja, hier. Ich habe sie gestern gekauft.',
            'نعم، هنا. اشتريته أمس.',
          ),
          DialogueLine(
            'Verkäuferin',
            'Möchten Sie eine neue Lampe oder Ihr Geld zurück?',
            'هل تريد مصباحاً جديداً أم استرجاع مالك؟',
          ),
          DialogueLine(
            'Omar',
            'Eine neue, bitte. Können wir sie testen?',
            'مصباحاً جديداً من فضلك. هل يمكننا أن نجرّبه؟',
          ),
        ],
        phrases: [
          Phrase('Das Radio ist kaputt.', 'المذياع معطّل.'),
          Phrase(
            'Ich habe es letzte Woche gekauft.',
            'اشتريته الأسبوع الماضي.',
          ),
          Phrase('Hier ist die Rechnung dazu.', 'هذه فاتورته.'),
          Phrase('Ich möchte mein Geld zurück.', 'أريد أن أسترجع مالي.'),
          Phrase('Die Farbe ist falsch.', 'اللون خاطئ.'),
          Phrase('Es fehlt ein Teil.', 'هناك جزء ناقص.'),
          Phrase(
            'Bis wann kann ich das umtauschen?',
            'حتى متى يمكنني تبديل هذا؟',
          ),
          Phrase('Haben Sie das noch einmal da?', 'هل عندكم واحد آخر منه؟'),
          Phrase('Wir geben Ihnen einen Gutschein.', 'نعطيك قسيمة شراء.'),
          Phrase('Tut mir leid, das geht nicht.', 'آسف، هذا غير ممكن.'),
        ],
        questions: [
          Phrase(
            'Hast du schon einmal etwas umgetauscht?',
            'هل سبق أن بدّلت شيئاً؟',
          ),
          Phrase(
            'Was machst du mit alten Kassenbons?',
            'ماذا تفعل بإيصالات الشراء القديمة؟',
          ),
          Phrase(
            'Was ist bei dir zu Hause gerade kaputt?',
            'ما المعطّل في بيتك الآن؟',
          ),
          Phrase('Reparierst du Dinge selbst?', 'هل تصلح الأشياء بنفسك؟'),
          Phrase(
            'Kaufst du manchmal gebrauchte Sachen?',
            'هل تشتري أشياء مستعملة أحياناً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-neighbours',
    titleGerman: 'Neue Nachbarn',
    title: 'جيران جدد',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Frau Busch',
            'Guten Tag! Sind Sie neu hier im Haus?',
            'مرحباً! هل أنت جديد في هذا المبنى؟',
          ),
          DialogueLine(
            'Adel',
            'Ja, ich wohne seit Montag im zweiten Stock.',
            'نعم، أسكن منذ الاثنين في الطابق الثاني.',
          ),
          DialogueLine(
            'Frau Busch',
            'Herzlich willkommen! Ich bin Frau Busch von unten.',
            'أهلاً وسهلاً! أنا السيدة بوش من الأسفل.',
          ),
          DialogueLine(
            'Adel',
            'Freut mich! Wohin kommt hier der Müll?',
            'تشرّفنا! أين نضع القمامة هنا؟',
          ),
          DialogueLine(
            'Frau Busch',
            'In den Hof. Papier in die blaue Tonne.',
            'في الفناء. الورق في الحاوية الزرقاء.',
          ),
          DialogueLine(
            'Adel',
            'Danke. Kommen Sie doch mal auf einen Tee!',
            'شكراً. تعالي يوماً لشرب الشاي!',
          ),
        ],
        phrases: [
          Phrase('Ich bin Ihr neuer Nachbar.', 'أنا جاركم الجديد.'),
          Phrase('Wir wohnen gegenüber.', 'نسكن في الجهة المقابلة.'),
          Phrase('Können Sie mir ein Ei leihen?', 'هل يمكنك أن تعيرني بيضة؟'),
          Phrase('Ihr Paket ist bei mir.', 'طردك عندي.'),
          Phrase('Ist die Musik zu laut?', 'هل الموسيقى عالية جداً؟'),
          Phrase(
            'Bitte seien Sie nach zehn Uhr leise.',
            'كونوا هادئين بعد العاشرة من فضلكم.',
          ),
          Phrase('Können Sie meine Blumen gießen?', 'هل يمكنك أن تسقي أزهاري؟'),
          Phrase(
            'Der Aufzug funktioniert heute nicht.',
            'المصعد لا يعمل اليوم.',
          ),
          Phrase(
            'Wer putzt diese Woche die Treppe?',
            'من ينظّف السلّم هذا الأسبوع؟',
          ),
          Phrase('Die Nachbarn sind sehr freundlich.', 'الجيران لطفاء جداً.'),
        ],
        questions: [
          Phrase('Kennst du deine Nachbarn?', 'هل تعرف جيرانك؟'),
          Phrase(
            'Hilfst du manchmal deinen Nachbarn?',
            'هل تساعد جيرانك أحياناً؟',
          ),
          Phrase(
            'Ist es in deinem Haus laut oder ruhig?',
            'هل المبنى الذي تسكنه صاخب أم هادئ؟',
          ),
          Phrase('Seit wann wohnst du dort?', 'منذ متى تسكن هناك؟'),
          Phrase('In welchem Stock wohnst du?', 'في أيّ طابق تسكن؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-furniture',
    titleGerman: 'Möbel für die Wohnung',
    title: 'أثاث للشقّة',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Tim',
            'Die Wohnung ist schön, aber noch ganz leer!',
            'الشقّة جميلة، لكنها ما زالت فارغة تماماً!',
          ),
          DialogueLine(
            'Hanan',
            'Ja, ich habe nur ein Bett und einen Stuhl.',
            'نعم، عندي سرير وكرسي فقط.',
          ),
          DialogueLine(
            'Tim',
            'Was brauchst du zuerst?',
            'ماذا تحتاجين أوّلاً؟',
          ),
          DialogueLine(
            'Hanan',
            'Einen Tisch für die Küche und einen Schrank.',
            'طاولة للمطبخ وخزانة.',
          ),
          DialogueLine(
            'Tim',
            'Mein Cousin verkauft einen Schrank für dreißig Euro.',
            'ابن عمّي يبيع خزانة بثلاثين يورو.',
          ),
          DialogueLine(
            'Hanan',
            'Wirklich? Kann ich ihn mal sehen?',
            'حقاً؟ هل يمكنني أن أراها؟',
          ),
        ],
        phrases: [
          Phrase(
            'Das Sofa kommt ins Wohnzimmer.',
            'الأريكة توضع في غرفة الجلوس.',
          ),
          Phrase('Die Lampe steht auf dem Tisch.', 'المصباح على الطاولة.'),
          Phrase('Der Schrank ist zu breit.', 'الخزانة عريضة جداً.'),
          Phrase('Hilfst du mir beim Tragen?', 'هل تساعدني في الحمل؟'),
          Phrase('Ich habe noch keinen Kühlschrank.', 'ليست عندي ثلاجة بعد.'),
          Phrase('Das Bild hängt über dem Bett.', 'اللوحة معلّقة فوق السرير.'),
          Phrase('Der Teppich ist sehr weich.', 'السجادة ناعمة جداً.'),
          Phrase('Wir bringen die Möbel nach Hause.', 'نوصل الأثاث إلى البيت.'),
          Phrase('Der Stuhl ist nicht bequem.', 'الكرسي غير مريح.'),
          Phrase('Alles steht am richtigen Platz.', 'كل شيء في مكانه الصحيح.'),
        ],
        questions: [
          Phrase(
            'Welche Möbel hast du in deinem Zimmer?',
            'ما الأثاث الموجود في غرفتك؟',
          ),
          Phrase('Was fehlt noch in deiner Wohnung?', 'ماذا ينقص شقّتك بعد؟'),
          Phrase(
            'Was hängt bei dir an der Wand?',
            'ماذا يوجد على الجدار عندك؟',
          ),
          Phrase(
            'Wo sitzt du zu Hause am liebsten?',
            'أين تفضّل أن تجلس في البيت؟',
          ),
          Phrase(
            'Kaufst du neue oder alte Möbel?',
            'هل تشتري أثاثاً جديداً أم قديماً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-airport',
    titleGerman: 'Am Flughafen',
    title: 'في المطار',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Mitarbeiterin',
            'Guten Morgen. Wohin fliegen Sie?',
            'صباح الخير. إلى أين تسافرين؟',
          ),
          DialogueLine(
            'Reem',
            'Nach Wien. Hier ist mein Ticket.',
            'إلى فيينا. هذه تذكرتي.',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Danke. Haben Sie Gepäck?',
            'شكراً. هل معك أمتعة؟',
          ),
          DialogueLine(
            'Reem',
            'Ja, einen Koffer und diese Tasche.',
            'نعم، حقيبة كبيرة وهذه الحقيبة الصغيرة.',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Die Tasche können Sie mitnehmen. Fenster oder Gang?',
            'يمكنك أن تأخذي الحقيبة الصغيرة معك. بجانب النافذة أم الممرّ؟',
          ),
          DialogueLine(
            'Reem',
            'Am Fenster, bitte. Wo muss ich hin?',
            'بجانب النافذة من فضلك. إلى أين أذهب؟',
          ),
        ],
        phrases: [
          Phrase('Mein Flug geht um elf Uhr.', 'رحلتي في الحادية عشرة.'),
          Phrase(
            'Der Flug hat eine Stunde Verspätung.',
            'الرحلة متأخّرة ساعة.',
          ),
          Phrase('Wo ist Ausgang B12?', 'أين البوّابة ب 12؟'),
          Phrase('Mein Gepäck ist nicht da.', 'أمتعتي لم تصل.'),
          Phrase('Ich möchte am Gang sitzen.', 'أريد أن أجلس بجانب الممرّ.'),
          Phrase('Ich fliege zum ersten Mal.', 'أسافر بالطائرة لأوّل مرّة.'),
          Phrase(
            'Darf ich die Wasserflasche mitnehmen?',
            'هل يُسمح لي أن آخذ زجاجة الماء معي؟',
          ),
          Phrase('Wir landen in zehn Minuten.', 'نهبط بعد عشر دقائق.'),
          Phrase('Meine Freundin holt mich ab.', 'صديقتي تستقبلني.'),
          Phrase('Gute Reise!', 'رحلة سعيدة!'),
        ],
        questions: [
          Phrase('Bist du schon einmal geflogen?', 'هل سافرت بالطائرة من قبل؟'),
          Phrase('Hast du Angst im Flugzeug?', 'هل تخاف في الطائرة؟'),
          Phrase(
            'Wohin möchtest du gern fliegen?',
            'إلى أين تحبّ أن تسافر بالطائرة؟',
          ),
          Phrase(
            'Was nimmst du immer auf eine Reise mit?',
            'ماذا تأخذ معك دائماً في السفر؟',
          ),
          Phrase(
            'Sitzt du lieber am Fenster?',
            'هل تفضّل الجلوس بجانب النافذة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-beach',
    titleGerman: 'Am Meer',
    title: 'على البحر',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Paul',
            'Schau mal, wie schön das Meer ist!',
            'انظري كم البحر جميل!',
          ),
          DialogueLine(
            'Selma',
            'Ja! Ist das Wasser warm?',
            'نعم! هل الماء دافئ؟',
          ),
          DialogueLine(
            'Paul',
            'Nicht sehr, nur achtzehn Grad.',
            'ليس كثيراً، ثماني عشرة درجة فقط.',
          ),
          DialogueLine(
            'Selma',
            'Dann bleibe ich lieber in der Sonne.',
            'إذن أفضّل البقاء في الشمس.',
          ),
          DialogueLine(
            'Paul',
            'Hast du Sonnencreme dabei?',
            'هل معك كريم واقٍ من الشمس؟',
          ),
          DialogueLine(
            'Selma',
            'Ja, in der blauen Tasche. Nimm sie dir!',
            'نعم، في الحقيبة الزرقاء. خذه!',
          ),
        ],
        phrases: [
          Phrase('Wir fahren ans Meer.', 'نسافر إلى البحر.'),
          Phrase('Der Strand ist sehr sauber.', 'الشاطئ نظيف جداً.'),
          Phrase('Ich liege gern in der Sonne.', 'أحبّ أن أستلقي في الشمس.'),
          Phrase('Die Kinder spielen im Sand.', 'يلعب الأطفال في الرمل.'),
          Phrase('Das Wasser ist mir zu kalt.', 'الماء بارد عليّ.'),
          Phrase('Ich kann nicht schwimmen.', 'لا أعرف السباحة.'),
          Phrase(
            'Wo kann man hier Eis kaufen?',
            'أين يمكن شراء المثلّجات هنا؟',
          ),
          Phrase('Vergiss dein Handtuch nicht!', 'لا تنسَ منشفتك!'),
          Phrase('Heute gibt es hohe Wellen.', 'الأمواج عالية اليوم.'),
          Phrase('Am Abend gehen wir Fisch essen.', 'نذهب مساءً لنأكل السمك.'),
        ],
        questions: [
          Phrase(
            'Magst du lieber das Meer oder die Berge?',
            'هل تفضّل البحر أم الجبال؟',
          ),
          Phrase('Kannst du gut schwimmen?', 'هل تجيد السباحة؟'),
          Phrase(
            'Wie weit ist das Meer von deiner Stadt?',
            'كم يبعد البحر عن مدينتك؟',
          ),
          Phrase(
            'Was machst du gern am Strand?',
            'ماذا تحبّ أن تفعل على الشاطئ؟',
          ),
          Phrase(
            'Mit wem warst du zuletzt am Meer?',
            'مع من كنت على البحر آخر مرّة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-gym',
    titleGerman: 'Im Fitnessstudio',
    title: 'في النادي الرياضي',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Trainer',
            'Hallo, möchtest du bei uns trainieren?',
            'مرحباً، هل تريدين التدرّب عندنا؟',
          ),
          DialogueLine(
            'Marwa',
            'Vielleicht. Was kostet das im Monat?',
            'ربّما. كم يكلّف ذلك في الشهر؟',
          ),
          DialogueLine(
            'Trainer',
            'Fünfundzwanzig Euro. Alle Kurse sind dabei.',
            'خمسة وعشرون يورو. وتشمل كل الحصص.',
          ),
          DialogueLine(
            'Marwa',
            'Gibt es auch einen Kurs nur für Frauen?',
            'هل توجد أيضاً حصّة للنساء فقط؟',
          ),
          DialogueLine(
            'Trainer',
            'Ja, am Dienstag und am Donnerstag um neunzehn Uhr.',
            'نعم، يومي الثلاثاء والخميس في السابعة مساءً.',
          ),
          DialogueLine(
            'Marwa',
            'Toll! Kann ich das zuerst probieren?',
            'رائع! هل يمكنني أن أجرّب أوّلاً؟',
          ),
        ],
        phrases: [
          Phrase(
            'Ich mache zweimal pro Woche Sport.',
            'أمارس الرياضة مرّتين في الأسبوع.',
          ),
          Phrase('Ich möchte mich anmelden.', 'أريد أن أسجّل.'),
          Phrase('Wo sind die Umkleiden?', 'أين غرف تبديل الملابس؟'),
          Phrase('Ich laufe gern im Park.', 'أحبّ الجري في الحديقة.'),
          Phrase('Das ist sehr anstrengend!', 'هذا متعب جداً!'),
          Phrase('Mach langsam!', 'على مهلك!'),
          Phrase('Trink genug Wasser!', 'اشرب ماءً كافياً!'),
          Phrase('Der Kurs dauert eine Stunde.', 'تستغرق الحصّة ساعة.'),
          Phrase('Ich spiele am liebsten Fußball.', 'أفضّل كرة القدم.'),
          Phrase('Nach dem Sport bin ich müde.', 'أكون متعباً بعد الرياضة.'),
        ],
        questions: [
          Phrase('Machst du gern Sport?', 'هل تحبّ الرياضة؟'),
          Phrase(
            'Wie oft in der Woche trainierst du?',
            'كم مرّة تتدرّب في الأسبوع؟',
          ),
          Phrase(
            'Siehst du gern Sport im Fernsehen?',
            'هل تحبّ مشاهدة الرياضة في التلفاز؟',
          ),
          Phrase(
            'Trainierst du lieber allein oder in der Gruppe?',
            'هل تفضّل التدرّب وحدك أم مع مجموعة؟',
          ),
          Phrase(
            'Welcher Sport ist in deinem Land beliebt?',
            'أيّ رياضة محبوبة في بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-library',
    titleGerman: 'In der Bibliothek',
    title: 'في المكتبة',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Bibliothekarin',
            'Hallo, suchen Sie etwas Bestimmtes?',
            'مرحباً، هل تبحث عن شيء معيّن؟',
          ),
          DialogueLine(
            'Anis',
            'Ja, leichte Bücher auf Deutsch.',
            'نعم، كتباً سهلة بالألمانية.',
          ),
          DialogueLine(
            'Bibliothekarin',
            'Die stehen im ersten Stock, Regal vier.',
            'إنها في الطابق الأوّل، الرفّ الرابع.',
          ),
          DialogueLine(
            'Anis',
            'Wie viele Bücher darf ich mitnehmen?',
            'كم كتاباً يُسمح لي أن آخذ؟',
          ),
          DialogueLine(
            'Bibliothekarin',
            'Zehn Stück, für vier Wochen. Haben Sie einen Ausweis?',
            'عشرة، لمدّة أربعة أسابيع. هل لديك بطاقة المكتبة؟',
          ),
          DialogueLine(
            'Anis',
            'Noch nicht. Kann ich hier einen bekommen?',
            'ليس بعد. هل يمكنني الحصول على واحدة هنا؟',
          ),
        ],
        phrases: [
          Phrase(
            'Ich möchte dieses Buch ausleihen.',
            'أريد أن أستعير هذا الكتاب.',
          ),
          Phrase('Wo stehen die Wörterbücher?', 'أين القواميس؟'),
          Phrase(
            'Ich gebe das Buch am Freitag zurück.',
            'سأعيد الكتاب يوم الجمعة.',
          ),
          Phrase('Hier muss man leise sein.', 'يجب الهدوء هنا.'),
          Phrase('Kann ich hier lernen?', 'هل يمكنني أن أدرس هنا؟'),
          Phrase('Der Ausweis ist kostenlos.', 'البطاقة مجّانية.'),
          Phrase('Ich lese gern Krimis.', 'أحبّ قراءة القصص البوليسية.'),
          Phrase('Gibt es auch Filme?', 'هل توجد أفلام أيضاً؟'),
          Phrase('Das Buch ist sehr spannend.', 'الكتاب مشوّق جداً.'),
          Phrase(
            'Haben Sie auch Bücher auf Arabisch?',
            'هل عندكم أيضاً كتب بالعربية؟',
          ),
        ],
        questions: [
          Phrase('Liest du gern?', 'هل تحبّ القراءة؟'),
          Phrase('Was liest du gerade?', 'ماذا تقرأ الآن؟'),
          Phrase(
            'Lernst du lieber zu Hause oder in der Bibliothek?',
            'هل تفضّل الدراسة في البيت أم في المكتبة؟',
          ),
          Phrase('Kennst du ein gutes Buch?', 'هل تعرف كتاباً جيّداً؟'),
          Phrase(
            'Liest du Bücher oder nur auf dem Handy?',
            'هل تقرأ كتباً أم على الهاتف فقط؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-cinema',
    titleGerman: 'Ins Kino gehen',
    title: 'الذهاب إلى السينما',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Clara',
            'Was läuft heute im Kino?',
            'ماذا يُعرض اليوم في السينما؟',
          ),
          DialogueLine(
            'Bassem',
            'Eine Komödie um sechs und ein Krimi um neun.',
            'فيلم كوميدي في السادسة وفيلم بوليسي في التاسعة.',
          ),
          DialogueLine(
            'Clara',
            'Neun ist mir zu spät. Nehmen wir die Komödie?',
            'التاسعة متأخّرة عليّ. هل نأخذ الفيلم الكوميدي؟',
          ),
          DialogueLine(
            'Bassem',
            'Einverstanden. Ist der Film auf Deutsch?',
            'موافق. هل الفيلم بالألمانية؟',
          ),
          DialogueLine(
            'Clara',
            'Ja, das ist eine gute Übung für dich!',
            'نعم، هذا تمرين جيّد لك!',
          ),
          DialogueLine(
            'Bassem',
            'Dann kaufe ich jetzt zwei Karten online.',
            'إذن أشتري الآن تذكرتين عبر الإنترنت.',
          ),
        ],
        phrases: [
          Phrase('Zwei Karten für den Film, bitte.', 'تذكرتان للفيلم من فضلك.'),
          Phrase('Wann fängt der Film an?', 'متى يبدأ الفيلم؟'),
          Phrase('Wir sitzen in Reihe sieben.', 'نجلس في الصفّ السابع.'),
          Phrase('Der Film dauert zwei Stunden.', 'يستغرق الفيلم ساعتين.'),
          Phrase('Der Film hat mir gefallen.', 'أعجبني الفيلم.'),
          Phrase('Das Ende war traurig.', 'كانت النهاية حزينة.'),
          Phrase('Ich habe nicht alles verstanden.', 'لم أفهم كل شيء.'),
          Phrase('Möchtest du Popcorn?', 'هل تريد فشاراً؟'),
          Phrase('Mach bitte dein Handy aus!', 'أطفئ هاتفك من فضلك!'),
          Phrase('Es gibt keine Karten mehr.', 'لم تبقَ تذاكر.'),
        ],
        questions: [
          Phrase('Welche Filme siehst du gern?', 'أيّ أفلام تحبّ أن تشاهد؟'),
          Phrase(
            'Gehst du lieber ins Kino oder schaust du zu Hause?',
            'هل تفضّل السينما أم المشاهدة في البيت؟',
          ),
          Phrase('Wie heißt dein Lieblingsfilm?', 'ما فيلمك المفضّل؟'),
          Phrase(
            'Schaust du Filme auf Deutsch?',
            'هل تشاهد أفلاماً بالألمانية؟',
          ),
          Phrase('Was isst du im Kino?', 'ماذا تأكل في السينما؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-museum',
    titleGerman: 'Im Museum',
    title: 'في المتحف',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Mitarbeiter',
            'Willkommen im Museum! Wie viele Karten brauchen Sie?',
            'أهلاً بكم في المتحف! كم تذكرة تحتاجين؟',
          ),
          DialogueLine(
            'Lamia',
            'Drei, bitte. Zwei Erwachsene und ein Kind.',
            'ثلاثاً من فضلك. شخصان بالغان وطفل.',
          ),
          DialogueLine(
            'Mitarbeiter',
            'Das Kind bezahlt nichts. Das macht sechzehn Euro.',
            'الطفل لا يدفع شيئاً. المجموع ستة عشر يورو.',
          ),
          DialogueLine(
            'Lamia',
            'Dürfen wir hier fotografieren?',
            'هل يُسمح لنا بالتصوير هنا؟',
          ),
          DialogueLine(
            'Mitarbeiter',
            'Ja, aber bitte ohne Blitz.',
            'نعم، لكن بلا ضوء الكاميرا من فضلكم.',
          ),
          DialogueLine(
            'Lamia',
            'Gut. Wann beginnt die nächste Führung?',
            'حسناً. متى تبدأ الجولة القادمة مع المرشد؟',
          ),
        ],
        phrases: [
          Phrase('Was kostet der Eintritt?', 'كم ثمن الدخول؟'),
          Phrase(
            'Gibt es einen Preis für Studenten?',
            'هل يوجد سعر خاصّ بالطلبة؟',
          ),
          Phrase(
            'Das Museum hat bis achtzehn Uhr geöffnet.',
            'المتحف مفتوح حتى السادسة مساءً.',
          ),
          Phrase('Dieses Bild ist sehr alt.', 'هذه اللوحة قديمة جداً.'),
          Phrase('Bitte nichts anfassen!', 'لا تلمسوا شيئاً من فضلكم!'),
          Phrase(
            'Wo kann ich meine Jacke lassen?',
            'أين يمكنني أن أترك سترتي؟',
          ),
          Phrase(
            'Am ersten Sonntag im Monat ist es kostenlos.',
            'الدخول مجّاني في أوّل أحد من الشهر.',
          ),
          Phrase('Die Ausstellung ist interessant.', 'المعرض ممتع.'),
          Phrase(
            'Ich möchte eine Postkarte kaufen.',
            'أريد أن أشتري بطاقة بريدية.',
          ),
          Phrase(
            'Hier sieht man die Geschichte der Stadt.',
            'هنا نرى تاريخ المدينة.',
          ),
        ],
        questions: [
          Phrase('Gehst du gern ins Museum?', 'هل تحبّ الذهاب إلى المتحف؟'),
          Phrase(
            'Welches Museum gibt es in deiner Stadt?',
            'أيّ متحف يوجد في مدينتك؟',
          ),
          Phrase(
            'Was findest du interessanter: Kunst oder Technik?',
            'ما الأكثر إثارة لاهتمامك: الفنّ أم التقنية؟',
          ),
          Phrase('Warst du als Kind im Museum?', 'هل زرت المتحف وأنت طفل؟'),
          Phrase('Fotografierst du gern?', 'هل تحبّ التصوير؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-zoo',
    titleGerman: 'Im Zoo',
    title: 'في حديقة الحيوان',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Emma',
            'Welche Tiere möchtest du zuerst sehen?',
            'أيّ حيوانات تريد أن ترى أوّلاً؟',
          ),
          DialogueLine(
            'Yassin',
            'Die Elefanten! Sie sind so groß.',
            'الفيلة! إنها كبيرة جداً.',
          ),
          DialogueLine(
            'Emma',
            'Mein Sohn mag lieber die Affen.',
            'ابني يفضّل القرود.',
          ),
          DialogueLine(
            'Yassin',
            'Dann gehen wir erst zu den Affen.',
            'إذن نذهب أوّلاً إلى القرود.',
          ),
          DialogueLine(
            'Emma',
            'Um zwei Uhr bekommen die Löwen ihr Fleisch.',
            'تحصل الأسود على لحمها في الثانية.',
          ),
          DialogueLine(
            'Yassin',
            'Super, das will ich auch sehen!',
            'رائع، أريد أن أرى ذلك أيضاً!',
          ),
        ],
        phrases: [
          Phrase('Der Löwe schläft gerade.', 'الأسد نائم الآن.'),
          Phrase('Das Baby ist erst zwei Monate alt.', 'عمر الصغير شهران فقط.'),
          Phrase(
            'Man darf die Tiere nicht füttern.',
            'لا يُسمح بإطعام الحيوانات.',
          ),
          Phrase('Ich habe Angst vor Schlangen.', 'أخاف من الأفاعي.'),
          Phrase('Die Vögel sind sehr bunt.', 'الطيور ملوّنة جداً.'),
          Phrase('Wo sind die Pinguine?', 'أين البطاريق؟'),
          Phrase('Der Zoo ist riesig.', 'حديقة الحيوان ضخمة.'),
          Phrase('Mach schnell ein Foto!', 'التقط صورة بسرعة!'),
          Phrase(
            'Wir machen auf der Bank eine Pause.',
            'نأخذ استراحة على المقعد.',
          ),
          Phrase(
            'Die Kinder wollen noch bleiben.',
            'يريد الأطفال أن يبقوا أكثر.',
          ),
        ],
        questions: [
          Phrase('Was ist dein Lieblingstier?', 'ما حيوانك المفضّل؟'),
          Phrase('Vor welchem Tier hast du Angst?', 'من أيّ حيوان تخاف؟'),
          Phrase('Gibt es bei euch einen Zoo?', 'هل توجد عندكم حديقة حيوان؟'),
          Phrase(
            'Welche Tiere leben in deinem Land?',
            'أيّ حيوانات تعيش في بلدك؟',
          ),
          Phrase('Findest du Zoos gut?', 'هل تجد حدائق الحيوان شيئاً جيّداً؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-pets',
    titleGerman: 'Haustiere',
    title: 'الحيوانات الأليفة',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Lisa',
            'Ist das deine Katze? Sie ist süß!',
            'هل هذه قطّتك؟ إنها لطيفة!',
          ),
          DialogueLine(
            'Fares',
            'Ja, sie heißt Minka und ist drei Jahre alt.',
            'نعم، اسمها مينكا وعمرها ثلاث سنوات.',
          ),
          DialogueLine(
            'Lisa',
            'Was frisst sie am liebsten?',
            'ماذا تفضّل أن تأكل؟',
          ),
          DialogueLine(
            'Fares',
            'Fisch! Und in der Nacht will sie spielen.',
            'السمك! وفي الليل تريد أن تلعب.',
          ),
          DialogueLine(
            'Lisa',
            'Ich hätte gern einen Hund.',
            'أتمنّى أن يكون عندي كلب.',
          ),
          DialogueLine(
            'Fares',
            'Ein Hund braucht aber viel Zeit.',
            'لكن الكلب يحتاج إلى وقت كثير.',
          ),
        ],
        phrases: [
          Phrase('Unser Hund heißt Bello.', 'اسم كلبنا بيلو.'),
          Phrase(
            'Meine Katze schläft den ganzen Tag.',
            'قطّتي تنام طوال اليوم.',
          ),
          Phrase(
            'Ich gehe dreimal am Tag mit dem Hund raus.',
            'أخرج مع الكلب ثلاث مرّات في اليوم.',
          ),
          Phrase('Der Hund ist ganz lieb.', 'الكلب وديع جداً.'),
          Phrase('Beißt er?', 'هل يعضّ؟'),
          Phrase(
            'Wir haben zwei Fische und einen Vogel.',
            'عندنا سمكتان وطائر.',
          ),
          Phrase(
            'In unserem Haus sind Tiere verboten.',
            'الحيوانات ممنوعة في عمارتنا.',
          ),
          Phrase(
            'Wer füttert die Katze im Urlaub?',
            'من يطعم القطّة أثناء العطلة؟',
          ),
          Phrase('Der Tierarzt ist sehr nett.', 'الطبيب البيطري لطيف جداً.'),
          Phrase(
            'Sie trinkt nur Wasser, keine Milch.',
            'تشرب الماء فقط، لا الحليب.',
          ),
        ],
        questions: [
          Phrase('Hast du ein Haustier?', 'هل عندك حيوان أليف؟'),
          Phrase(
            'Magst du lieber Hunde oder Katzen?',
            'هل تفضّل الكلاب أم القطط؟',
          ),
          Phrase(
            'Welches Tier hättest du gern?',
            'أيّ حيوان تتمنّى أن يكون عندك؟',
          ),
          Phrase(
            'Haben viele Leute in deinem Land Haustiere?',
            'هل عند كثير من الناس في بلدك حيوانات أليفة؟',
          ),
          Phrase('Was braucht ein Hund jeden Tag?', 'ماذا يحتاج الكلب كل يوم؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-town-hall',
    titleGerman: 'Im Bürgeramt',
    title: 'في مكتب خدمات المواطنين',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Beamter',
            'Nummer 47, bitte! Was möchten Sie machen?',
            'الرقم 47 من فضلكم! ماذا تريدين أن تفعلي؟',
          ),
          DialogueLine(
            'Sana',
            'Ich habe eine neue Wohnung und möchte mich anmelden.',
            'عندي شقّة جديدة وأريد أن أسجّل عنواني.',
          ),
          DialogueLine(
            'Beamter',
            'Haben Sie das Formular schon ausgefüllt?',
            'هل ملأتِ الاستمارة؟',
          ),
          DialogueLine(
            'Sana',
            'Ja, aber diese Frage verstehe ich nicht.',
            'نعم، لكنني لا أفهم هذا السؤال.',
          ),
          DialogueLine(
            'Beamter',
            'Hier schreiben Sie Ihren Familienstand: ledig oder verheiratet.',
            'هنا تكتبين حالتك العائلية: عزباء أم متزوّجة.',
          ),
          DialogueLine(
            'Sana',
            'Ach so! Ich bin ledig.',
            'آه، فهمت! أنا عزباء.',
          ),
        ],
        phrases: [
          Phrase('Ich habe eine Nummer gezogen.', 'أخذت رقماً.'),
          Phrase('Ich warte schon eine Stunde.', 'أنتظر منذ ساعة.'),
          Phrase('Welches Formular brauche ich?', 'أيّ استمارة أحتاج؟'),
          Phrase(
            'In welches Zimmer muss ich gehen?',
            'إلى أيّ غرفة يجب أن أذهب؟',
          ),
          Phrase(
            'Meine neue Adresse ist Parkstraße 9.',
            'عنواني الجديد شارع الحديقة رقم 9.',
          ),
          Phrase('Das Amt öffnet um acht.', 'يفتح المكتب في الثامنة.'),
          Phrase('Brauchen Sie eine Kopie?', 'هل تحتاجون إلى نسخة؟'),
          Phrase(
            'Ich spreche noch nicht so gut Deutsch.',
            'لا أتكلّم الألمانية جيّداً بعد.',
          ),
          Phrase(
            'Kann mir jemand beim Ausfüllen helfen?',
            'هل يمكن لأحد أن يساعدني في ملء الاستمارة؟',
          ),
          Phrase('Vielen Dank für Ihre Hilfe!', 'شكراً جزيلاً على مساعدتكم!'),
        ],
        questions: [
          Phrase(
            'Musst du oft zu Ämtern gehen?',
            'هل تضطرّ كثيراً إلى الذهاب إلى الدوائر الرسمية؟',
          ),
          Phrase('Wer hilft dir mit Formularen?', 'من يساعدك في الاستمارات؟'),
          Phrase(
            'Wie lange wartet man bei euch auf dem Amt?',
            'كم ينتظر الناس عندكم في الدوائر؟',
          ),
          Phrase('Was machst du beim Warten?', 'ماذا تفعل وأنت تنتظر؟'),
          Phrase(
            'Kannst du ein Formular auf Deutsch ausfüllen?',
            'هل تستطيع أن تملأ استمارة بالألمانية؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-language-school',
    titleGerman: 'Einen Kurs suchen',
    title: 'البحث عن دورة',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Sekretärin',
            'Sprachschule am Park, guten Tag!',
            'مدرسة اللغات عند الحديقة، مرحباً!',
          ),
          DialogueLine(
            'Mehdi',
            'Guten Tag! Haben Sie noch Plätze im A1-Kurs?',
            'مرحباً! هل ما زالت لديكم أماكن في دورة المستوى الأوّل؟',
          ),
          DialogueLine(
            'Sekretärin',
            'Ja. Möchten Sie am Vormittag oder am Abend lernen?',
            'نعم. هل تريد أن تدرس قبل الظهر أم مساءً؟',
          ),
          DialogueLine(
            'Mehdi',
            'Am Abend, denn ich arbeite bis siebzehn Uhr.',
            'مساءً، لأنني أعمل حتى الخامسة.',
          ),
          DialogueLine(
            'Sekretärin',
            'Der Abendkurs beginnt am 3. Februar.',
            'تبدأ الدورة المسائية في الثالث من فبراير.',
          ),
          DialogueLine(
            'Mehdi',
            'Perfekt! Wie viele Leute sind im Kurs?',
            'ممتاز! كم شخصاً في الدورة؟',
          ),
        ],
        phrases: [
          Phrase('Wie lange dauert der Kurs?', 'كم تستغرق الدورة؟'),
          Phrase('Ich lerne allein mit einer App.', 'أتعلّم وحدي بتطبيق.'),
          Phrase('Muss ich einen Test machen?', 'هل يجب أن أجري اختباراً؟'),
          Phrase('Ist das Buch im Preis dabei?', 'هل الكتاب ضمن السعر؟'),
          Phrase(
            'Der Unterricht ist dreimal pro Woche.',
            'الدرس ثلاث مرّات في الأسبوع.',
          ),
          Phrase(
            'Kann ich am Computer mitmachen?',
            'هل يمكنني المشاركة عبر الحاسوب؟',
          ),
          Phrase('Ich bin Anfänger.', 'أنا مبتدئ.'),
          Phrase(
            'Ich möchte im Sommer die Prüfung machen.',
            'أريد أن أجتاز الامتحان في الصيف.',
          ),
          Phrase('Kann ich in Raten bezahlen?', 'هل يمكنني الدفع بالتقسيط؟'),
          Phrase('Wo finde ich den Kursraum?', 'أين أجد قاعة الدرس؟'),
        ],
        questions: [
          Phrase(
            'Wie lange lernst du schon Deutsch?',
            'منذ متى تتعلّم الألمانية؟',
          ),
          Phrase(
            'Lernst du lieber mit einem Buch oder mit dem Handy?',
            'هل تفضّل التعلّم بكتاب أم بالهاتف؟',
          ),
          Phrase(
            'Was möchtest du nach A1 machen?',
            'ماذا تريد أن تفعل بعد المستوى الأوّل؟',
          ),
          Phrase(
            'Wie viele Minuten lernst du am Tag?',
            'كم دقيقة تتعلّم في اليوم؟',
          ),
          Phrase(
            'Welche Sprache möchtest du noch lernen?',
            'أيّ لغة أخرى تريد أن تتعلّم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-school',
    titleGerman: 'Die Kinder und die Schule',
    title: 'الأطفال والمدرسة',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Lehrer',
            'Guten Tag, Frau Nasri. Schön, dass Sie da sind.',
            'مرحباً سيدة ناصري. يسرّني حضورك.',
          ),
          DialogueLine(
            'Frau Nasri',
            'Guten Tag! Wie ist Amir in der Schule?',
            'مرحباً! كيف حال أمير في المدرسة؟',
          ),
          DialogueLine(
            'Lehrer',
            'Er ist fleißig und rechnet sehr gut.',
            'إنه مجتهد ويحسب جيّداً جداً.',
          ),
          DialogueLine(
            'Frau Nasri',
            'Und in Deutsch? Zu Hause sprechen wir Arabisch.',
            'وفي الألمانية؟ نتكلّم العربية في البيت.',
          ),
          DialogueLine(
            'Lehrer',
            'Jeden Tag ein bisschen besser. Lesen Sie zusammen!',
            'يتحسّن قليلاً كل يوم. اقرآ معاً!',
          ),
          DialogueLine(
            'Frau Nasri',
            'Das machen wir gern. Danke für den Tipp!',
            'سنفعل ذلك بكل سرور. شكراً على النصيحة!',
          ),
        ],
        phrases: [
          Phrase(
            'Meine Tochter geht in die zweite Klasse.',
            'ابنتي في الصفّ الثاني.',
          ),
          Phrase(
            'Er kann heute nicht zur Schule kommen.',
            'لا يستطيع أن يأتي إلى المدرسة اليوم.',
          ),
          Phrase('Wann ist die Schule zu Ende?', 'متى ينتهي الدوام المدرسي؟'),
          Phrase(
            'Ich hole meinen Sohn um drei ab.',
            'آخذ ابني من المدرسة في الثالثة.',
          ),
          Phrase(
            'Sie macht ihre Hausaufgaben am Nachmittag.',
            'تنجز واجباتها بعد الظهر.',
          ),
          Phrase(
            'Morgen hat die Klasse einen Ausflug.',
            'عند الصفّ رحلة غداً.',
          ),
          Phrase(
            'Sein Lieblingsfach ist Sport.',
            'مادّته المفضّلة هي الرياضة.',
          ),
          Phrase('Die Kinder essen in der Schule.', 'يأكل الأطفال في المدرسة.'),
          Phrase(
            'Der Elternabend ist am Dienstag.',
            'اجتماع الأهل يوم الثلاثاء.',
          ),
          Phrase('Sie hat schon viele Freunde.', 'عندها أصدقاء كثيرون.'),
        ],
        questions: [
          Phrase(
            'Was war dein Lieblingsfach?',
            'ما مادّتك المفضّلة في المدرسة؟',
          ),
          Phrase(
            'Wie viele Kinder waren in deiner Klasse?',
            'كم طفلاً كان في صفّك؟',
          ),
          Phrase(
            'Wann beginnt die Schule in deinem Land?',
            'متى تبدأ المدرسة في بلدك؟',
          ),
          Phrase(
            'Lernen Kinder bei euch früh eine Fremdsprache?',
            'هل يتعلّم الأطفال عندكم لغة أجنبية مبكّراً؟',
          ),
          Phrase(
            'Welchen Lehrer hast du nie vergessen?',
            'أيّ معلّم لم تنسَه أبداً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-dentist',
    titleGerman: 'Beim Zahnarzt',
    title: 'عند طبيب الأسنان',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Praxis Dr. Stein',
            'Praxis Doktor Stein, guten Morgen.',
            'عيادة الدكتور شتاين، صباح الخير.',
          ),
          DialogueLine(
            'Hedi',
            'Guten Morgen, ich habe starke Zahnschmerzen.',
            'صباح الخير، عندي ألم شديد في أسناني.',
          ),
          DialogueLine(
            'Praxis Dr. Stein',
            'Oh je! Können Sie heute um elf kommen?',
            'يا إلهي! هل تستطيع أن تأتي اليوم في الحادية عشرة؟',
          ),
          DialogueLine(
            'Hedi',
            'Ja, das geht. Was muss ich mitbringen?',
            'نعم، هذا ممكن. ماذا يجب أن أُحضر معي؟',
          ),
          DialogueLine(
            'Praxis Dr. Stein',
            'Nur Ihre Versicherungskarte.',
            'بطاقة التأمين فقط.',
          ),
          DialogueLine(
            'Hedi',
            'Alles klar, dann bis gleich!',
            'واضح، إلى اللقاء بعد قليل!',
          ),
        ],
        phrases: [
          Phrase('Ein Zahn tut mir weh.', 'أحد أسناني يؤلمني.'),
          Phrase('Es ist hier oben rechts.', 'إنه هنا في الأعلى إلى اليمين.'),
          Phrase(
            'Machen Sie den Mund bitte weit auf.',
            'افتح فمك جيّداً من فضلك.',
          ),
          Phrase('Bekomme ich eine Spritze?', 'هل سأُعطى حقنة؟'),
          Phrase('Ich habe ein bisschen Angst.', 'أنا خائف قليلاً.'),
          Phrase(
            'Essen Sie bitte zwei Stunden nichts.',
            'لا تأكل شيئاً لمدّة ساعتين من فضلك.',
          ),
          Phrase(
            'Ich putze meine Zähne zweimal am Tag.',
            'أنظّف أسناني مرّتين في اليوم.',
          ),
          Phrase(
            'Ich brauche eine neue Zahnbürste.',
            'أحتاج إلى فرشاة أسنان جديدة.',
          ),
          Phrase(
            'Der nächste Termin ist in sechs Monaten.',
            'الموعد القادم بعد ستة أشهر.',
          ),
          Phrase('Jetzt tut es nicht mehr weh.', 'لم يعد يؤلمني الآن.'),
        ],
        questions: [
          Phrase(
            'Gehst du regelmäßig zum Zahnarzt?',
            'هل تذهب بانتظام إلى طبيب الأسنان؟',
          ),
          Phrase('Hast du Angst vor dem Zahnarzt?', 'هل تخاف من طبيب الأسنان؟'),
          Phrase('Isst du viel Zucker?', 'هل تأكل كثيراً من السكّر؟'),
          Phrase(
            'Wer bezahlt in deinem Land den Zahnarzt?',
            'من يدفع لطبيب الأسنان في بلدك؟',
          ),
          Phrase(
            'Wann warst du das letzte Mal beim Zahnarzt?',
            'متى كنت آخر مرّة عند طبيب الأسنان؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-lost-and-found',
    titleGerman: 'Im Fundbüro',
    title: 'في مكتب المفقودات',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Angestellte',
            'Guten Tag, haben Sie etwas verloren?',
            'مرحباً، هل أضعت شيئاً؟',
          ),
          DialogueLine(
            'Zied',
            'Ja, meinen Rucksack. Er war gestern in der U-Bahn.',
            'نعم، حقيبة ظهري. كانت أمس في المترو.',
          ),
          DialogueLine('Angestellte', 'Wie sieht er aus?', 'كيف شكلها؟'),
          DialogueLine(
            'Zied',
            'Er ist schwarz und hat eine rote Tasche vorne.',
            'إنها سوداء وفي أمامها جيب أحمر.',
          ),
          DialogueLine(
            'Angestellte',
            'Was war im Rucksack?',
            'ماذا كان في الحقيبة؟',
          ),
          DialogueLine(
            'Zied',
            'Meine Schlüssel, ein Buch und eine Brille.',
            'مفاتيحي وكتاب ونظّارة.',
          ),
        ],
        phrases: [
          Phrase('Ich habe mein Handy verloren.', 'أضعت هاتفي.'),
          Phrase('Haben Sie einen Regenschirm gefunden?', 'هل وجدتم مظلّة؟'),
          Phrase('Mein Geldbeutel ist weg!', 'اختفت محفظتي!'),
          Phrase(
            'Das war gestern Abend im Bus.',
            'كان ذلك مساء أمس في الحافلة.',
          ),
          Phrase('Meine Tasche ist klein und braun.', 'حقيبتي صغيرة وبنّية.'),
          Phrase('Mein Name steht im Buch.', 'اسمي مكتوب في الكتاب.'),
          Phrase('Ja, das ist meine!', 'نعم، إنها لي!'),
          Phrase(
            'Kommen Sie nächste Woche noch einmal.',
            'تعال مرّة أخرى الأسبوع القادم.',
          ),
          Phrase(
            'Zum Glück ist alles noch da.',
            'لحسن الحظّ كل شيء ما زال موجوداً.',
          ),
          Phrase('Wo haben Sie ihn zuletzt gesehen?', 'أين رأيته آخر مرّة؟'),
        ],
        questions: [
          Phrase('Verlierst du oft Sachen?', 'هل تضيع أشياءك كثيراً؟'),
          Phrase('Was hast du schon einmal verloren?', 'ماذا أضعت من قبل؟'),
          Phrase(
            'Was ist immer in deiner Tasche?',
            'ماذا يوجد دائماً في حقيبتك؟',
          ),
          Phrase(
            'Wo suchst du deine Schlüssel zuerst?',
            'أين تبحث أوّلاً عن مفاتيحك؟',
          ),
          Phrase(
            'Was machst du, wenn du Geld auf der Straße findest?',
            'ماذا تفعل إذا وجدت مالاً في الشارع؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-repair',
    titleGerman: 'Etwas ist kaputt',
    title: 'شيء معطّل',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Hausmeister',
            'Schröder, Hausmeister. Was gibt es?',
            'شرودر، مسؤول العمارة. ما الأمر؟',
          ),
          DialogueLine(
            'Frau Jaziri',
            'Hallo, im Bad kommt kein warmes Wasser.',
            'مرحباً، لا يصل ماء ساخن إلى الحمّام.',
          ),
          DialogueLine(
            'Hausmeister',
            'Seit wann ist das so?',
            'منذ متى هذا الحال؟',
          ),
          DialogueLine(
            'Frau Jaziri',
            'Seit heute früh. In der Küche funktioniert es.',
            'منذ صباح اليوم. في المطبخ يعمل.',
          ),
          DialogueLine(
            'Hausmeister',
            'Ich komme zwischen zwei und drei. Sind Sie da?',
            'سآتي بين الثانية والثالثة. هل تكونين في البيت؟',
          ),
          DialogueLine(
            'Frau Jaziri',
            'Ja, ich bin den ganzen Tag zu Hause. Danke!',
            'نعم، أنا في البيت طوال اليوم. شكراً!',
          ),
        ],
        phrases: [
          Phrase('Die Waschmaschine geht nicht mehr.', 'لم تعد الغسّالة تعمل.'),
          Phrase('Das Licht im Flur ist aus.', 'الضوء في الممرّ مطفأ.'),
          Phrase(
            'Das Fenster schließt nicht richtig.',
            'النافذة لا تغلق جيّداً.',
          ),
          Phrase('Können Sie das reparieren?', 'هل يمكنك إصلاح هذا؟'),
          Phrase('Wann haben Sie Zeit?', 'متى لديك وقت؟'),
          Phrase('Wir haben keinen Strom.', 'ليست عندنا كهرباء.'),
          Phrase('Der Kühlschrank ist sehr laut.', 'الثلاجة صوتها عالٍ جداً.'),
          Phrase('Ich brauche eine neue Lampe.', 'أحتاج إلى مصباح جديد.'),
          Phrase('Wer bezahlt die Reparatur?', 'من يدفع ثمن الإصلاح؟'),
          Phrase('Jetzt läuft alles wieder!', 'كل شيء يعمل الآن من جديد!'),
        ],
        questions: [
          Phrase(
            'Wen rufst du an, wenn etwas kaputt ist?',
            'بمن تتّصل عندما يتعطّل شيء؟',
          ),
          Phrase(
            'Was kannst du selbst reparieren?',
            'ماذا تستطيع أن تصلح بنفسك؟',
          ),
          Phrase('Hast du Werkzeug zu Hause?', 'هل عندك أدوات إصلاح في البيت؟'),
          Phrase(
            'Welches Gerät benutzt du jeden Tag?',
            'أيّ جهاز تستخدم كل يوم؟',
          ),
          Phrase(
            'Was ist in deiner Wohnung sehr alt?',
            'ما الشيء القديم جداً في شقّتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-phone-shop',
    titleGerman: 'Ein neues Handy',
    title: 'هاتف جديد',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Verkäufer',
            'Hallo, kann ich dir etwas zeigen?',
            'مرحباً، هل أريكِ شيئاً؟',
          ),
          DialogueLine(
            'Hiba',
            'Ja, ich brauche ein einfaches Handy mit guter Kamera.',
            'نعم، أحتاج إلى هاتف بسيط بكاميرا جيّدة.',
          ),
          DialogueLine(
            'Verkäufer',
            'Dieses hier ist neu. Es kostet 199 Euro.',
            'هذا جديد. ثمنه 199 يورو.',
          ),
          DialogueLine(
            'Hiba',
            'Hm, hast du auch etwas Billigeres?',
            'هل عندك شيء أرخص؟',
          ),
          DialogueLine(
            'Verkäufer',
            'Dieses kleine kostet 120 Euro. Der Akku ist sehr gut.',
            'هذا الصغير بـ120 يورو. بطّاريته جيّدة جداً.',
          ),
          DialogueLine(
            'Hiba',
            'Das klingt gut. Gibt es das auch in Blau?',
            'يبدو هذا جيّداً. هل يوجد بالأزرق أيضاً؟',
          ),
        ],
        phrases: [
          Phrase('Mein Akku ist leer.', 'بطّاريتي فارغة.'),
          Phrase('Ich brauche ein Ladegerät.', 'أحتاج إلى شاحن.'),
          Phrase('Ich möchte eine deutsche Nummer.', 'أريد رقماً ألمانياً.'),
          Phrase(
            'Wie viel Internet habe ich im Monat?',
            'كم من الإنترنت لديّ في الشهر؟',
          ),
          Phrase('Der Vertrag läuft ein Jahr.', 'مدّة العقد سنة.'),
          Phrase('Hier habe ich kein Netz.', 'لا توجد تغطية هنا.'),
          Phrase('Schick mir bitte das Foto.', 'أرسل لي الصورة من فضلك.'),
          Phrase('Ich habe mein Passwort vergessen.', 'نسيت كلمة السرّ.'),
          Phrase('Die App ist kostenlos.', 'التطبيق مجّاني.'),
          Phrase(
            'Das Handy ist mir auf den Boden gefallen.',
            'سقط الهاتف منّي على الأرض.',
          ),
        ],
        questions: [
          Phrase('Wie alt ist dein Handy?', 'كم عمر هاتفك؟'),
          Phrase('Welche App benutzt du am meisten?', 'أيّ تطبيق تستخدم أكثر؟'),
          Phrase('Machst du viele Fotos?', 'هل تلتقط صوراً كثيرة؟'),
          Phrase(
            'Wie viele Stunden am Tag bist du am Handy?',
            'كم ساعة في اليوم تقضي على الهاتف؟',
          ),
          Phrase(
            'Kannst du einen Tag ohne Handy leben?',
            'هل تستطيع أن تعيش يوماً بلا هاتف؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-weekend',
    titleGerman: 'Das Wochenende',
    title: 'نهاية الأسبوع',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Felix',
            'Na, wie war dein Wochenende?',
            'كيف كانت نهاية أسبوعك؟',
          ),
          DialogueLine(
            'Rania',
            'Sehr schön! Am Samstag habe ich lange geschlafen.',
            'جميلة جداً! نمت طويلاً يوم السبت.',
          ),
          DialogueLine(
            'Felix',
            'Und am Sonntag? Warst du auch zu Hause?',
            'ويوم الأحد؟ هل كنتِ في البيت أيضاً؟',
          ),
          DialogueLine(
            'Rania',
            'Nein, wir haben ein Picknick am See gemacht.',
            'لا، ذهبنا في نزهة وأكلنا عند البحيرة.',
          ),
          DialogueLine(
            'Felix',
            'Toll! Ich habe leider nur geputzt und gewaschen.',
            'رائع! أمّا أنا فقد نظّفت وغسلت فقط.',
          ),
          DialogueLine(
            'Rania',
            'Dann komm nächsten Sonntag mit uns mit!',
            'إذن تعال معنا يوم الأحد القادم!',
          ),
        ],
        phrases: [
          Phrase(
            'Am Samstag habe ich Freunde getroffen.',
            'التقيت بأصدقاء يوم السبت.',
          ),
          Phrase('Wir haben viel gelacht.', 'ضحكنا كثيراً.'),
          Phrase('Ich habe die ganze Wohnung geputzt.', 'نظّفت الشقّة كلّها.'),
          Phrase(
            'Am Sonntag bin ich zu Hause geblieben.',
            'بقيت في البيت يوم الأحد.',
          ),
          Phrase('Ich habe ein Buch gelesen.', 'قرأت كتاباً.'),
          Phrase('Wir sind nach Köln gefahren.', 'سافرنا إلى كولونيا.'),
          Phrase('Das Wetter war leider schlecht.', 'كان الطقس سيّئاً للأسف.'),
          Phrase(
            'Ich habe nichts Besonderes gemacht.',
            'لم أفعل شيئاً مميّزاً.',
          ),
          Phrase('Endlich ist Freitag!', 'أخيراً جاء يوم الجمعة!'),
          Phrase('Schönes Wochenende!', 'عطلة نهاية أسبوع سعيدة!'),
        ],
        questions: [
          Phrase(
            'Was hast du letzten Samstag gemacht?',
            'ماذا فعلت يوم السبت الماضي؟',
          ),
          Phrase('Hast du am Sonntag gearbeitet?', 'هل عملت يوم الأحد؟'),
          Phrase(
            'Was hast du am Wochenende gegessen?',
            'ماذا أكلت في نهاية الأسبوع؟',
          ),
          Phrase(
            'Wen hast du am Wochenende gesehen?',
            'من رأيت في نهاية الأسبوع؟',
          ),
          Phrase(
            'Was sind deine Pläne für das nächste Wochenende?',
            'ما خططك لنهاية الأسبوع القادمة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-household',
    titleGerman: 'Arbeit im Haushalt',
    title: 'أعمال البيت',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Ole',
            'Malek, wer hat heute gespült?',
            'مالك، من غسل الصحون اليوم؟',
          ),
          DialogueLine(
            'Malek',
            'Ich! Und du musst noch den Müll wegbringen.',
            'أنا! وعليك أنت أن تخرج القمامة.',
          ),
          DialogueLine(
            'Ole',
            'Stimmt, das mache ich sofort.',
            'صحيح، سأفعل ذلك حالاً.',
          ),
          DialogueLine(
            'Malek',
            'Haben wir noch Waschmittel?',
            'هل بقي عندنا مسحوق غسيل؟',
          ),
          DialogueLine(
            'Ole',
            'Nein. Ich kaufe morgen welches.',
            'لا. سأشتري غداً.',
          ),
          DialogueLine(
            'Malek',
            'Danke! Dann wasche ich am Mittwoch.',
            'شكراً! إذن أغسل الملابس يوم الأربعاء.',
          ),
        ],
        phrases: [
          Phrase('Ich räume mein Zimmer auf.', 'أرتّب غرفتي.'),
          Phrase('Die Küche ist wieder sauber.', 'المطبخ نظيف من جديد.'),
          Phrase(
            'Kannst du bitte das Bad putzen?',
            'هل يمكنك أن تنظّف الحمّام من فضلك؟',
          ),
          Phrase('Die Wäsche ist noch nass.', 'الغسيل ما زال مبلّلاً.'),
          Phrase('Ich bügle nicht gern.', 'لا أحبّ الكيّ.'),
          Phrase('Mach bitte das Licht aus!', 'أطفئ الضوء من فضلك!'),
          Phrase('Hier ist es zu dunkel.', 'المكان هنا مظلم جداً.'),
          Phrase(
            'Ich staubsauge jeden Samstag.',
            'أنظّف بالمكنسة الكهربائية كل سبت.',
          ),
          Phrase('Zusammen geht es schneller.', 'معاً يكون العمل أسرع.'),
          Phrase('Heute bist du dran!', 'اليوم دورك!'),
        ],
        questions: [
          Phrase(
            'Welche Hausarbeit machst du nicht gern?',
            'أيّ عمل منزلي لا تحبّه؟',
          ),
          Phrase(
            'Wer macht bei dir den Haushalt?',
            'من يقوم بأعمال البيت عندك؟',
          ),
          Phrase('Wann putzt du deine Wohnung?', 'متى تنظّف شقّتك؟'),
          Phrase('Hörst du beim Putzen Musik?', 'هل تسمع الموسيقى وأنت تنظّف؟'),
          Phrase('Ist dein Zimmer gerade ordentlich?', 'هل غرفتك مرتّبة الآن؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-childhood',
    titleGerman: 'Als Kind',
    title: 'عندما كنت طفلاً',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Greta',
            'Bist du das auf dem Foto? Wie klein du warst!',
            'هل هذا أنت في الصورة؟ كم كنت صغيراً!',
          ),
          DialogueLine(
            'Moncef',
            'Ja, da war ich fünf Jahre alt.',
            'نعم، كان عمري خمس سنوات.',
          ),
          DialogueLine('Greta', 'Wo war das?', 'أين كان ذلك؟'),
          DialogueLine(
            'Moncef',
            'Bei meinen Großeltern. Sie hatten einen großen Garten.',
            'عند أجدادي. كانت عندهم حديقة كبيرة.',
          ),
          DialogueLine(
            'Greta',
            'Hattet ihr auch Tiere?',
            'هل كانت عندكم حيوانات أيضاً؟',
          ),
          DialogueLine(
            'Moncef',
            'Ja, zwei Kühe und viele Hühner. Das war toll!',
            'نعم، بقرتان ودجاج كثير. كان ذلك رائعاً!',
          ),
        ],
        phrases: [
          Phrase('Ich bin in Sfax geboren.', 'وُلدت في صفاقس.'),
          Phrase(
            'Früher haben wir auf dem Dorf gewohnt.',
            'كنّا نسكن قديماً في القرية.',
          ),
          Phrase('Ich war ein ruhiges Kind.', 'كنت طفلاً هادئاً.'),
          Phrase(
            'Wir haben jeden Tag draußen gespielt.',
            'لعبنا في الخارج كل يوم.',
          ),
          Phrase(
            'Damals hatten wir kein Internet.',
            'لم يكن عندنا إنترنت آنذاك.',
          ),
          Phrase('Meine Schule war sehr klein.', 'كانت مدرستي صغيرة جداً.'),
          Phrase(
            'Mein bester Freund hieß Sami.',
            'كان اسم صديقي المفضّل سامي.',
          ),
          Phrase(
            'Oma hat uns Geschichten erzählt.',
            'كانت جدّتي تحكي لنا قصصاً.',
          ),
          Phrase(
            'Mit sechs bin ich in die Schule gekommen.',
            'دخلت المدرسة في السادسة.',
          ),
          Phrase('Das ist eine schöne Erinnerung.', 'هذه ذكرى جميلة.'),
        ],
        questions: [
          Phrase('Wo bist du geboren?', 'أين وُلدت؟'),
          Phrase(
            'Was hast du als Kind gern gespielt?',
            'ماذا كنت تحبّ أن تلعب وأنت طفل؟',
          ),
          Phrase('Wie war deine erste Schule?', 'كيف كانت مدرستك الأولى؟'),
          Phrase(
            'Was hast du als Kind nicht gern gegessen?',
            'ماذا كنت لا تحبّ أن تأكل وأنت طفل؟',
          ),
          Phrase(
            'Was wolltest du als Kind werden?',
            'ماذا كنت تريد أن تصبح وأنت طفل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-first-day',
    titleGerman: 'Der erste Arbeitstag',
    title: 'أوّل يوم عمل',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Chefin',
            'Guten Morgen, Skander! Bist du schon aufgeregt?',
            'صباح الخير يا سكندر! هل أنت متحمّس؟',
          ),
          DialogueLine(
            'Skander',
            'Ja, ein bisschen. Wo ist mein Platz?',
            'نعم، قليلاً. أين مكاني؟',
          ),
          DialogueLine(
            'Chefin',
            'Hier am Fenster. Das ist deine Kollegin Birgit.',
            'هنا بجانب النافذة. هذه زميلتك بيرغيت.',
          ),
          DialogueLine(
            'Skander',
            'Hallo Birgit! Wann machen wir Pause?',
            'مرحباً بيرغيت! متى نأخذ استراحة؟',
          ),
          DialogueLine(
            'Chefin',
            'Um halb eins, alle zusammen. Hast du noch Fragen?',
            'في الثانية عشرة والنصف، كلّنا معاً. هل عندك أسئلة أخرى؟',
          ),
          DialogueLine(
            'Skander',
            'Im Moment nicht. Ich fange gleich an!',
            'ليس الآن. سأبدأ فوراً!',
          ),
        ],
        phrases: [
          Phrase('Heute ist mein erster Tag.', 'اليوم هو يومي الأوّل.'),
          Phrase('Ich bin der neue Kollege.', 'أنا الزميل الجديد.'),
          Phrase('Wer zeigt mir die Küche?', 'من يريني المطبخ؟'),
          Phrase(
            'Können Sie mir das noch einmal erklären?',
            'هل يمكنك أن تشرح لي ذلك مرّة أخرى؟',
          ),
          Phrase('Wo soll ich das hinlegen?', 'أين أضع هذا؟'),
          Phrase(
            'Ich arbeite von acht bis sechzehn Uhr.',
            'أعمل من الثامنة إلى الرابعة.',
          ),
          Phrase('Der Drucker hat kein Papier.', 'لا يوجد ورق في الطابعة.'),
          Phrase('Darf ich du sagen?', 'هل يمكنني أن أخاطبك بلا رسميّات؟'),
          Phrase('Alle haben mir geholfen.', 'ساعدني الجميع.'),
          Phrase(
            'Feierabend! Bis morgen früh!',
            'انتهى الدوام! إلى الغد صباحاً!',
          ),
        ],
        questions: [
          Phrase(
            'Wie war dein erster Arbeitstag oder Schultag?',
            'كيف كان يومك الأوّل في العمل أو المدرسة؟',
          ),
          Phrase('Was machst du in der Pause?', 'ماذا تفعل في الاستراحة؟'),
          Phrase(
            'Mit wem isst du in der Mittagspause?',
            'مع من تأكل في استراحة الظهر؟',
          ),
          Phrase(
            'Was ist für dich bei der Arbeit wichtig?',
            'ما المهمّ لك في العمل؟',
          ),
          Phrase(
            'Wen fragst du, wenn du etwas nicht weißt?',
            'من تسأل عندما لا تعرف شيئاً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-late',
    titleGerman: 'Zu spät kommen',
    title: 'التأخّر',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Hanna',
            'Hallo Aziz, wo bist du? Ich warte schon.',
            'مرحباً عزيز، أين أنت؟ أنا أنتظر.',
          ),
          DialogueLine(
            'Aziz',
            'Es tut mir leid! Ich habe den Bus verpasst.',
            'أنا آسف! فاتتني الحافلة.',
          ),
          DialogueLine(
            'Hanna',
            'Schon gut. Wann bist du hier?',
            'لا بأس. متى تصل؟',
          ),
          DialogueLine(
            'Aziz',
            'In einer Viertelstunde. Ich laufe jetzt.',
            'بعد ربع ساعة. أنا أمشي الآن.',
          ),
          DialogueLine(
            'Hanna',
            'Mach keinen Stress. Ich setze mich ins Café.',
            'لا تقلق. سأجلس في المقهى.',
          ),
          DialogueLine(
            'Aziz',
            'Danke! Der Kaffee geht heute auf mich.',
            'شكراً! القهوة اليوم على حسابي.',
          ),
        ],
        phrases: [
          Phrase('Entschuldigung, ich bin zu spät.', 'عفواً، لقد تأخّرت.'),
          Phrase('Mein Wecker hat nicht geklingelt.', 'لم يرنّ منبّهي.'),
          Phrase('Der Zug hatte Verspätung.', 'كان القطار متأخّراً.'),
          Phrase('Ich komme zehn Minuten später.', 'سأتأخّر عشر دقائق.'),
          Phrase('Fangt schon ohne mich an!', 'ابدأوا من دوني!'),
          Phrase('Kein Problem, wir haben Zeit.', 'لا مشكلة، لدينا وقت.'),
          Phrase('Warte bitte auf mich!', 'انتظرني من فضلك!'),
          Phrase('Ich bin schon unterwegs.', 'أنا في الطريق.'),
          Phrase('Sei bitte pünktlich!', 'احضر في الموعد من فضلك!'),
          Phrase('Das passiert nicht wieder.', 'لن يحدث هذا مرّة أخرى.'),
        ],
        questions: [
          Phrase('Kommst du oft zu spät?', 'هل تتأخّر كثيراً؟'),
          Phrase('Wie lange wartest du auf einen Freund?', 'كم تنتظر صديقاً؟'),
          Phrase('Warum kommst du manchmal zu spät?', 'لماذا تتأخّر أحياناً؟'),
          Phrase(
            'Ist Pünktlichkeit in deinem Land wichtig?',
            'هل الالتزام بالمواعيد مهمّ في بلدك؟',
          ),
          Phrase(
            'Was schreibst du, wenn du später kommst?',
            'ماذا تكتب عندما تتأخّر؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a1-festivals',
    titleGerman: 'Feste im Jahr',
    title: 'الأعياد في السنة',
    units: [
      ConversationUnit(
        levelCode: 'A1',
        dialogue: [
          DialogueLine(
            'Maria',
            'Fatma, feiert ihr heute? Du bist so schick!',
            'فاطمة، هل تحتفلون اليوم؟ أنتِ أنيقة جداً!',
          ),
          DialogueLine(
            'Fatma',
            'Ja, heute ist das Zuckerfest. Der Ramadan ist zu Ende.',
            'نعم، اليوم عيد الفطر. انتهى رمضان.',
          ),
          DialogueLine(
            'Maria',
            'Ach, wie schön! Was macht ihr da?',
            'آه، ما أجمل ذلك! ماذا تفعلون فيه؟',
          ),
          DialogueLine(
            'Fatma',
            'Wir besuchen die Familie, und die Kinder bekommen Geld.',
            'نزور العائلة، ويحصل الأطفال على مال.',
          ),
          DialogueLine(
            'Maria',
            'Bei uns bekommen die Kinder an Weihnachten Geschenke.',
            'عندنا يحصل الأطفال على هدايا في عيد الميلاد.',
          ),
          DialogueLine(
            'Fatma',
            'Hier, probier mal! Das sind Kekse von meiner Mutter.',
            'تفضّلي، ذوقي! هذا كعك من أمّي.',
          ),
        ],
        phrases: [
          Phrase('Frohes Fest!', 'عيد سعيد!'),
          Phrase('Ein gutes neues Jahr!', 'سنة جديدة سعيدة!'),
          Phrase('Wir essen etwas Süßes.', 'نأكل شيئاً حلواً.'),
          Phrase('Alle ziehen neue Kleidung an.', 'يلبس الجميع ملابس جديدة.'),
          Phrase('Das Fest dauert drei Tage.', 'يستمرّ العيد ثلاثة أيام.'),
          Phrase(
            'Im Dezember ist die Stadt voller Lichter.',
            'تمتلئ المدينة بالأضواء في ديسمبر.',
          ),
          Phrase(
            'Um Mitternacht gibt es ein Feuerwerk.',
            'هناك ألعاب نارية عند منتصف الليل.',
          ),
          Phrase('Wir laden auch die Nachbarn ein.', 'ندعو الجيران أيضاً.'),
          Phrase(
            'An diesem Tag arbeitet niemand.',
            'لا يعمل أحد في هذا اليوم.',
          ),
          Phrase('Ich rufe meine Verwandten an.', 'أتّصل بأقاربي.'),
        ],
        questions: [
          Phrase('Welches Fest magst du am liebsten?', 'أيّ عيد تفضّل؟'),
          Phrase(
            'Was isst man bei euch an Festtagen?',
            'ماذا يأكل الناس عندكم في الأعياد؟',
          ),
          Phrase(
            'Bekommen Kinder in deinem Land Geschenke?',
            'هل يحصل الأطفال في بلدك على هدايا؟',
          ),
          Phrase('Wo warst du an Silvester?', 'أين كنت في ليلة رأس السنة؟'),
          Phrase('Mit wem feierst du am liebsten?', 'مع من تفضّل أن تحتفل؟'),
        ],
      ),
    ],
  ),
];
