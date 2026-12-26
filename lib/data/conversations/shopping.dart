import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Einkaufen.
const shoppingConversation = ConversationTopic(
  id: 'conv-shopping',
  titleGerman: 'Einkaufen',
  title: 'التسوّق',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine(
          'Verkäuferin',
          'Guten Tag! Was möchten Sie?',
          'مرحباً! ماذا تريد؟',
        ),
        DialogueLine(
          'Kunde',
          'Ich möchte ein Kilo Äpfel, bitte.',
          'أريد كيلوغراماً من التفاح من فضلك.',
        ),
        DialogueLine(
          'Verkäuferin',
          'Gern. Noch etwas?',
          'بكل سرور. هل تريد شيئاً آخر؟',
        ),
        DialogueLine(
          'Kunde',
          'Ja, sechs Eier. Was kostet das?',
          'نعم، ست بيضات. كم الثمن؟',
        ),
        DialogueLine(
          'Verkäuferin',
          'Das macht fünf Euro zwanzig.',
          'الثمن خمسة يوروهات وعشرون سنتاً.',
        ),
        DialogueLine(
          'Kunde',
          'Hier, bitte. Auf Wiedersehen!',
          'تفضّلي. إلى اللقاء!',
        ),
      ],
      phrases: [
        Phrase('Wie viel kostet das?', 'بكم هذا؟'),
        Phrase('Ich brauche Brot und Milch.', 'أحتاج خبزاً وحليباً.'),
        Phrase('Haben Sie auch Tomaten?', 'هل عندك طماطم أيضاً؟'),
        Phrase('Das ist zu teuer.', 'هذا غالٍ جداً.'),
        Phrase('Ich nehme das.', 'سآخذ هذا.'),
        Phrase('Wo ist die Kasse?', 'أين صندوق الدفع؟'),
        Phrase('Kann ich mit Karte bezahlen?', 'هل يمكنني الدفع بالبطاقة؟'),
        Phrase('Ich suche eine Jacke.', 'أبحث عن سترة.'),
        Phrase('Eine Tüte, bitte.', 'كيساً من فضلك.'),
        Phrase(
          'Der Laden schließt um acht Uhr.',
          'يُغلق المحلّ في الساعة الثامنة.',
        ),
      ],
      questions: [
        Phrase('Was kaufst du heute?', 'ماذا تشتري اليوم؟'),
        Phrase('Wo kaufst du Obst und Gemüse?', 'أين تشتري الخضر والفواكه؟'),
        Phrase(
          'Was kostet ein Brot in deiner Stadt?',
          'كم ثمن الخبز في مدينتك؟',
        ),
        Phrase('Bezahlst du mit Karte oder bar?', 'هل تدفع بالبطاقة أم نقداً؟'),
        Phrase('Kaufst du gern ein?', 'هل تحبّ التسوّق؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine(
          'Verkäufer',
          'Kann ich Ihnen helfen?',
          'هل يمكنني مساعدتك؟',
        ),
        DialogueLine(
          'Kundin',
          'Ja, ich suche einen warmen Mantel für den Winter.',
          'نعم، أبحث عن معطف دافئ للشتاء.',
        ),
        DialogueLine('Verkäufer', 'Welche Größe tragen Sie?', 'ما مقاسك؟'),
        DialogueLine(
          'Kundin',
          'Größe 38. Kann ich den blauen Mantel anprobieren?',
          'مقاس 38. هل يمكنني تجربة المعطف الأزرق؟',
        ),
        DialogueLine(
          'Verkäufer',
          'Natürlich. Die Umkleidekabine ist dort hinten. Passt er Ihnen?',
          'طبعاً. غرفة القياس هناك في الخلف. هل يناسبك؟',
        ),
        DialogueLine(
          'Kundin',
          'Er ist ein bisschen zu eng. Haben Sie ihn eine Nummer größer?',
          'إنّه ضيّق قليلاً. هل عندك مقاس أكبر؟',
        ),
      ],
      phrases: [
        Phrase('Die Hose steht dir gut.', 'السروال يليق بك.'),
        Phrase('Gibt es das auch in Schwarz?', 'هل يوجد هذا بالأسود أيضاً؟'),
        Phrase('Das Hemd ist im Angebot.', 'القميص عليه تخفيض.'),
        Phrase('Ich möchte das gern umtauschen.', 'أودّ أن أبدّل هذا.'),
        Phrase('Hier ist der Kassenbon.', 'هذه قسيمة الشراء.'),
        Phrase(
          'Dieser Pullover ist billiger als der andere.',
          'هذه الكنزة أرخص من الأخرى.',
        ),
        Phrase(
          'Ich habe die Schuhe im Internet bestellt.',
          'طلبت الحذاء عبر الإنترنت.',
        ),
        Phrase('Das Paket ist noch nicht angekommen.', 'لم يصل الطرد بعد.'),
        Phrase('Mir gefällt die Farbe nicht.', 'لا يعجبني اللون.'),
        Phrase('Ich schaue mich nur um, danke.', 'أتفرّج فقط، شكراً.'),
      ],
      questions: [
        Phrase('Was hast du zuletzt gekauft?', 'ما آخر شيء اشتريته؟'),
        Phrase(
          'Kaufst du lieber im Geschäft oder im Internet?',
          'هل تفضّل الشراء من المحلّ أم من الإنترنت؟',
        ),
        Phrase(
          'Welche Kleidung trägst du am liebsten?',
          'ما الملابس التي تفضّل ارتداءها؟',
        ),
        Phrase(
          'Hast du schon einmal etwas umgetauscht? Warum?',
          'هل سبق أن بدّلت شيئاً؟ ولماذا؟',
        ),
        Phrase('Wem kaufst du gern Geschenke?', 'لمن تحبّ أن تشتري الهدايا؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Kundin',
          'Guten Tag, ich möchte diese Kaffeemaschine zurückgeben. Sie ist nach einer Woche kaputtgegangen.',
          'مرحباً، أريد إرجاع آلة القهوة هذه. تعطّلت بعد أسبوع.',
        ),
        DialogueLine(
          'Verkäufer',
          'Das tut mir leid. Was genau funktioniert denn nicht?',
          'آسف لذلك. ما الذي لا يعمل بالضبط؟',
        ),
        DialogueLine(
          'Kundin',
          'Sie wird nicht mehr heiß, obwohl die Lampe leuchtet.',
          'لم تعد تسخن مع أنّ الضوء يعمل.',
        ),
        DialogueLine(
          'Verkäufer',
          'Haben Sie den Kassenbon noch?',
          'هل ما زالت لديك قسيمة الشراء؟',
        ),
        DialogueLine(
          'Kundin',
          'Ja, hier. Ich habe außerdem zwei Jahre Garantie.',
          'نعم، ها هي. ولديّ أيضاً ضمان لمدّة سنتين.',
        ),
        DialogueLine(
          'Verkäufer',
          'Wir können das Gerät reparieren oder Ihnen ein neues geben.',
          'يمكننا إصلاح الجهاز أو إعطاؤك جهازاً جديداً.',
        ),
        DialogueLine(
          'Kundin',
          'Ehrlich gesagt hätte ich lieber mein Geld zurück.',
          'بصراحة، أفضّل استرجاع مالي.',
        ),
        DialogueLine(
          'Verkäufer',
          'In Ordnung. Der Betrag wird auf Ihr Konto überwiesen.',
          'حسناً. سيُحوَّل المبلغ إلى حسابك.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich möchte mich über dieses Produkt beschweren.',
          'أريد أن أشتكي من هذا المنتج.',
        ),
        Phrase(
          'Die Qualität entspricht nicht dem Preis.',
          'الجودة لا تناسب الثمن.',
        ),
        Phrase(
          'Man sollte die Preise vorher vergleichen.',
          'ينبغي مقارنة الأسعار مسبقاً.',
        ),
        Phrase('Die Lieferung ist kostenlos.', 'التوصيل مجاني.'),
        Phrase(
          'Ich gebe zu viel Geld für Kleidung aus.',
          'أنفق مالاً كثيراً على الملابس.',
        ),
        Phrase(
          'Ich achte darauf, regionale Produkte zu kaufen.',
          'أحرص على شراء المنتجات المحلّية.',
        ),
        Phrase(
          'Können Sie mir ein anderes Modell empfehlen?',
          'هل يمكنك أن تنصحني بنوع آخر؟',
        ),
        Phrase(
          'Ich lasse mich nicht gern von Werbung beeinflussen.',
          'لا أحبّ أن تؤثّر فيّ الإعلانات.',
        ),
        Phrase(
          'Das Gerät wird innerhalb von drei Tagen geliefert.',
          'يُسلَّم الجهاز في غضون ثلاثة أيام.',
        ),
        Phrase(
          'Wenn ich mehr Geld hätte, würde ich nur Bio-Produkte kaufen.',
          'لو كان لديّ مال أكثر لاشتريت المنتجات العضوية فقط.',
        ),
      ],
      questions: [
        Phrase(
          'Hast du dich schon einmal über ein Produkt beschwert? Erzähl.',
          'هل سبق أن اشتكيت من منتج؟ احكِ لنا.',
        ),
        Phrase(
          'Worauf achtest du beim Einkaufen?',
          'على ماذا تنتبه عند التسوّق؟',
        ),
        Phrase(
          'Welche Vor- und Nachteile hat das Einkaufen im Internet?',
          'ما إيجابيات التسوّق عبر الإنترنت وسلبياته؟',
        ),
        Phrase(
          'Beeinflusst dich Werbung? Wie?',
          'هل تؤثّر فيك الإعلانات؟ وكيف؟',
        ),
        Phrase(
          'Wofür würdest du nie viel Geld ausgeben?',
          'على ماذا لن تنفق مالاً كثيراً أبداً؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Clara',
          'Schau mal, das Kleid kostet nur acht Euro!',
          'انظر، هذا الفستان ثمنه ثمانية يوروهات فقط!',
        ),
        DialogueLine(
          'Malik',
          'Bei dem Preis frage ich mich, unter welchen Bedingungen es hergestellt wurde.',
          'بهذا الثمن أتساءل في أيّ ظروف صُنع.',
        ),
        DialogueLine(
          'Clara',
          'Da hast du recht, aber nicht jeder kann sich teure Mode leisten.',
          'معك حق، لكن ليس بوسع الجميع شراء الأزياء الغالية.',
        ),
        DialogueLine(
          'Malik',
          'Das stimmt. Trotzdem kaufen wir insgesamt viel mehr, als wir brauchen.',
          'صحيح. ومع ذلك نشتري في المجمل أكثر بكثير ممّا نحتاج.',
        ),
        DialogueLine(
          'Clara',
          'Ich habe angefangen, gebrauchte Kleidung zu tragen. Das schont auch den Geldbeutel.',
          'بدأت أرتدي ملابس مستعملة. هذا يوفّر المال أيضاً.',
        ),
        DialogueLine(
          'Malik',
          'Eine gute Alternative, zumal die Qualität oft besser ist.',
          'بديل جيّد، خاصة أنّ الجودة تكون أفضل في كثير من الأحيان.',
        ),
        DialogueLine(
          'Clara',
          'Dann lege ich das Kleid lieber wieder zurück.',
          'إذن من الأفضل أن أعيد الفستان إلى مكانه.',
        ),
        DialogueLine(
          'Malik',
          'Komm, ich zeige dir einen Laden, der ausschließlich faire Mode anbietet.',
          'تعالي، سأريك محلاً لا يبيع إلا أزياء منصفة.',
        ),
      ],
      phrases: [
        Phrase(
          'Billige Produkte haben oft versteckte Kosten für die Umwelt.',
          'كثيراً ما تكون للمنتجات الرخيصة تكلفة خفية على البيئة.',
        ),
        Phrase(
          'Verbraucher haben mehr Macht, als sie glauben.',
          'يملك المستهلكون قوّة أكبر ممّا يظنّون.',
        ),
        Phrase(
          'Ich lasse mich ungern zu Spontankäufen verleiten.',
          'لا أحبّ أن أنجرّ إلى الشراء العشوائي.',
        ),
        Phrase(
          'Das Preis-Leistungs-Verhältnis überzeugt mich nicht.',
          'نسبة الجودة إلى الثمن لا تقنعني.',
        ),
        Phrase(
          'Der kleine Einzelhandel leidet unter dem Onlinehandel.',
          'تعاني المحلّات الصغيرة من التجارة الإلكترونية.',
        ),
        Phrase(
          'Bevor ich etwas Neues kaufe, prüfe ich, ob sich eine Reparatur lohnt.',
          'قبل أن أشتري شيئاً جديداً أتحقّق إن كان الإصلاح مجدياً.',
        ),
        Phrase(
          'Laut Etikett besteht der Stoff aus recyceltem Material.',
          'حسب الملصق، القماش مصنوع من مواد معاد تدويرها.',
        ),
        Phrase(
          'Ich mache von meinem Widerrufsrecht Gebrauch.',
          'أستعمل حقّي في التراجع عن الشراء.',
        ),
        Phrase(
          'Konsum macht auf Dauer nicht glücklich.',
          'الاستهلاك لا يجلب السعادة على المدى الطويل.',
        ),
        Phrase(
          'Es kommt nicht auf die Marke, sondern auf die Verarbeitung an.',
          'المهمّ ليس العلامة التجارية بل جودة الصنع.',
        ),
      ],
      questions: [
        Phrase(
          'Inwiefern fühlst du dich als Verbraucher verantwortlich?',
          'إلى أيّ مدى تشعر بالمسؤولية كمستهلك؟',
        ),
        Phrase(
          'Sollten sehr billige Kleidungsstücke höher besteuert werden?',
          'هل ينبغي رفع الضريبة على الملابس الرخيصة جداً؟',
        ),
        Phrase(
          'Wie verändert der Onlinehandel unsere Innenstädte?',
          'كيف تغيّر التجارة الإلكترونية مراكز مدننا؟',
        ),
        Phrase(
          'Auf welche Dinge könntest du problemlos verzichten?',
          'ما الأشياء التي يمكنك الاستغناء عنها بسهولة؟',
        ),
        Phrase(
          'Warum kaufen Menschen mehr, als sie brauchen?',
          'لماذا يشتري الناس أكثر ممّا يحتاجون؟',
        ),
      ],
    ),
  ],
);
