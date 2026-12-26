import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Wohnen.
const housingConversation = ConversationTopic(
  id: 'conv-housing',
  titleGerman: 'Wohnen',
  title: 'السكن',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine(
          'Emma',
          'Hast du eine neue Wohnung?',
          'هل عندك شقّة جديدة؟',
        ),
        DialogueLine(
          'Yusuf',
          'Ja! Sie ist klein, aber schön.',
          'نعم! هي صغيرة لكنّها جميلة.',
        ),
        DialogueLine('Emma', 'Wie viele Zimmer hat sie?', 'كم غرفة فيها؟'),
        DialogueLine(
          'Yusuf',
          'Zwei Zimmer, eine Küche und ein Bad.',
          'غرفتان ومطبخ وحمّام.',
        ),
        DialogueLine(
          'Emma',
          'Und was kostet die Wohnung?',
          'وكم إيجار الشقّة؟',
        ),
        DialogueLine(
          'Yusuf',
          'Sechshundert Euro im Monat.',
          'ستمئة يورو في الشهر.',
        ),
      ],
      phrases: [
        Phrase('Ich wohne in einem Haus mit Garten.', 'أسكن في بيت له حديقة.'),
        Phrase('Meine Wohnung hat einen Balkon.', 'في شقّتي شرفة.'),
        Phrase('Das Zimmer ist hell und groß.', 'الغرفة مضيئة وواسعة.'),
        Phrase('Die Küche ist neu.', 'المطبخ جديد.'),
        Phrase('Ich suche ein Zimmer.', 'أبحث عن غرفة.'),
        Phrase('Die Miete ist billig.', 'الإيجار رخيص.'),
        Phrase('Wir haben keinen Aufzug.', 'ليس عندنا مصعد.'),
        Phrase(
          'Ich brauche einen Tisch und zwei Stühle.',
          'أحتاج طاولة وكرسيين.',
        ),
        Phrase('Die Wohnung ist im dritten Stock.', 'الشقّة في الطابق الثالث.'),
        Phrase('Hier ist es sehr ruhig.', 'المكان هنا هادئ جداً.'),
      ],
      questions: [
        Phrase(
          'Wohnst du in einem Haus oder in einer Wohnung?',
          'هل تسكن في بيت أم في شقّة؟',
        ),
        Phrase('Wie viele Zimmer hat deine Wohnung?', 'كم غرفة في شقّتك؟'),
        Phrase('Was steht in deinem Zimmer?', 'ماذا يوجد في غرفتك؟'),
        Phrase('Mit wem wohnst du?', 'مع من تسكن؟'),
        Phrase(
          'Welches Zimmer magst du am liebsten?',
          'ما الغرفة المفضّلة عندك؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine(
          'Vermieterin',
          'Guten Tag, Sie kommen wegen der Wohnung?',
          'مرحباً، جئت من أجل الشقّة؟',
        ),
        DialogueLine(
          'Herr Trabelsi',
          'Ja, ich habe Ihre Anzeige gelesen. Ist die Wohnung noch frei?',
          'نعم، قرأت إعلانك. هل الشقّة ما زالت شاغرة؟',
        ),
        DialogueLine(
          'Vermieterin',
          'Ja, ab dem ersten März. Hier ist das Wohnzimmer.',
          'نعم، ابتداءً من أول مارس. هذه غرفة الجلوس.',
        ),
        DialogueLine(
          'Herr Trabelsi',
          'Sehr hell! Wie hoch sind die Nebenkosten?',
          'مضيئة جداً! كم تبلغ المصاريف الإضافية؟',
        ),
        DialogueLine(
          'Vermieterin',
          'Ungefähr hundertfünfzig Euro. Heizung und Wasser sind dabei.',
          'مئة وخمسون يورو تقريباً، تشمل التدفئة والماء.',
        ),
        DialogueLine(
          'Herr Trabelsi',
          'Die Wohnung gefällt mir. Darf ich eine Katze haben?',
          'تعجبني الشقّة. هل يُسمح لي بتربية قطّة؟',
        ),
      ],
      phrases: [
        Phrase(
          'Ich ziehe nächsten Monat um.',
          'سأنتقل إلى سكن آخر الشهر القادم.',
        ),
        Phrase('Die Wohnung liegt im Zentrum.', 'تقع الشقّة في وسط المدينة.'),
        Phrase('Wie groß ist die Wohnung?', 'كم تبلغ مساحة الشقّة؟'),
        Phrase(
          'Die Kaution beträgt zwei Monatsmieten.',
          'يبلغ الضمان إيجار شهرين.',
        ),
        Phrase('Die Heizung funktioniert nicht.', 'التدفئة لا تعمل.'),
        Phrase(
          'Meine Nachbarn sind oft zu laut.',
          'كثيراً ما يكون جيراني مزعجين بصوتهم.',
        ),
        Phrase('Das Sofa stellen wir an die Wand.', 'نضع الأريكة قرب الحائط.'),
        Phrase(
          'Nach 22 Uhr muss es im Haus leise sein.',
          'يجب الهدوء في العمارة بعد الساعة 22.',
        ),
        Phrase(
          'Früher habe ich in einer WG gewohnt.',
          'كنت أسكن سابقاً في سكن مشترك.',
        ),
        Phrase(
          'Wann kann ich die Wohnung besichtigen?',
          'متى يمكنني زيارة الشقّة؟',
        ),
      ],
      questions: [
        Phrase('Wie sieht deine Traumwohnung aus?', 'كيف تكون شقّة أحلامك؟'),
        Phrase(
          'Wohnst du lieber in der Stadt oder auf dem Land?',
          'هل تفضّل السكن في المدينة أم في الريف؟',
        ),
        Phrase(
          'Bist du schon einmal umgezogen? Wie war das?',
          'هل سبق أن انتقلت إلى سكن آخر؟ كيف كان ذلك؟',
        ),
        Phrase('Wie sind deine Nachbarn?', 'كيف هم جيرانك؟'),
        Phrase(
          'Was gefällt dir an deiner Wohnung nicht?',
          'ما الذي لا يعجبك في شقّتك؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Mieterin',
          'Guten Tag, Herr Kaiser. Ich rufe an, weil das Bad seit gestern unter Wasser steht.',
          'مرحباً سيد كايزر. أتّصل لأنّ الحمّام غارق في الماء منذ أمس.',
        ),
        DialogueLine(
          'Vermieter',
          'Oh je! Wissen Sie, woher das Wasser kommt?',
          'يا إلهي! هل تعرفين من أين يأتي الماء؟',
        ),
        DialogueLine(
          'Mieterin',
          'Wahrscheinlich ist ein Rohr undicht. Ich habe das Wasser schon abgestellt.',
          'على الأرجح أحد الأنابيب يسرّب. أغلقت الماء.',
        ),
        DialogueLine(
          'Vermieter',
          'Das haben Sie richtig gemacht. Ich schicke Ihnen sofort einen Klempner.',
          'أحسنت التصرّف. سأرسل إليك سبّاكاً حالاً.',
        ),
        DialogueLine(
          'Mieterin',
          'Und wer bezahlt den Schaden an meinen Möbeln?',
          'ومن يدفع ثمن الضرر الذي لحق بأثاثي؟',
        ),
        DialogueLine(
          'Vermieter',
          'Machen Sie bitte Fotos, damit ich sie der Versicherung schicken kann.',
          'التقطي صوراً من فضلك حتى أرسلها إلى التأمين.',
        ),
        DialogueLine(
          'Mieterin',
          'Das mache ich. Kann ich die Miete mindern, solange ich nicht duschen kann?',
          'سأفعل ذلك. هل يمكنني خفض الإيجار ما دمت لا أستطيع الاستحمام؟',
        ),
        DialogueLine(
          'Vermieter',
          'Darüber können wir reden, sobald alles repariert ist.',
          'يمكننا التحدّث عن ذلك حالما يُصلَح كل شيء.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich habe den Mietvertrag gestern unterschrieben.',
          'وقّعت عقد الإيجار أمس.',
        ),
        Phrase(
          'Die Kündigungsfrist beträgt drei Monate.',
          'مدّة الإشعار بالمغادرة ثلاثة أشهر.',
        ),
        Phrase(
          'Seitdem die Straße gebaut wird, ist es sehr laut.',
          'أصبح المكان صاخباً جداً منذ بدأ العمل في الطريق.',
        ),
        Phrase(
          'In Großstädten ist es schwierig, eine bezahlbare Wohnung zu finden.',
          'من الصعب العثور على شقّة بثمن معقول في المدن الكبيرة.',
        ),
        Phrase(
          'Wir haben die Wände selbst gestrichen.',
          'طلينا الجدران بأنفسنا.',
        ),
        Phrase(
          'Die Lage ist mir wichtiger als die Größe.',
          'الموقع أهمّ عندي من المساحة.',
        ),
        Phrase(
          'In der Wohngemeinschaft teilen wir uns die Kosten.',
          'نتقاسم التكاليف في السكن المشترك.',
        ),
        Phrase(
          'Die Wohnung muss dringend renoviert werden.',
          'تحتاج الشقّة إلى ترميم عاجل.',
        ),
        Phrase(
          'Ich habe mich beim Vermieter über den Lärm beschwert.',
          'اشتكيت إلى المؤجّر من الضجيج.',
        ),
        Phrase(
          'Einkaufsmöglichkeiten gibt es ganz in der Nähe.',
          'توجد محلّات للتسوّق على مقربة من هنا.',
        ),
      ],
      questions: [
        Phrase(
          'Was ist dir bei einer Wohnung am wichtigsten?',
          'ما أهمّ شيء عندك في الشقّة؟',
        ),
        Phrase(
          'Könntest du dir vorstellen, in einer Wohngemeinschaft zu leben?',
          'هل تتخيّل نفسك تعيش في سكن مشترك؟',
        ),
        Phrase(
          'Welche Probleme gibt es oft zwischen Mietern und Vermietern?',
          'ما المشاكل التي تحدث كثيراً بين المستأجرين والمؤجّرين؟',
        ),
        Phrase(
          'Wie würdest du auf laute Nachbarn reagieren?',
          'كيف تتصرّف مع جيران مزعجين؟',
        ),
        Phrase(
          'Ist es besser, eine Wohnung zu mieten oder zu kaufen?',
          'هل من الأفضل استئجار شقّة أم شراؤها؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Moderatorin',
          'Die Mieten steigen seit Jahren. Woran liegt das Ihrer Ansicht nach?',
          'ترتفع الإيجارات منذ سنوات. ما السبب في رأيك؟',
        ),
        DialogueLine(
          'Herr Winter',
          'In erster Linie daran, dass zu wenig gebaut wird, während immer mehr Menschen in die Städte ziehen.',
          'السبب الأول أنّ البناء قليل بينما ينتقل عدد متزايد من الناس إلى المدن.',
        ),
        DialogueLine(
          'Moderatorin',
          'Würde eine strengere Begrenzung der Mieten helfen?',
          'هل يساعد تحديد الإيجارات بشكل أكثر صرامة؟',
        ),
        DialogueLine(
          'Herr Winter',
          'Kurzfristig ja. Langfristig könnte sie jedoch Investoren abschrecken.',
          'على المدى القصير نعم. لكنّها قد تُبعد المستثمرين على المدى الطويل.',
        ),
        DialogueLine(
          'Moderatorin',
          'Was schlagen Sie stattdessen vor?',
          'وماذا تقترح بدلاً من ذلك؟',
        ),
        DialogueLine(
          'Herr Winter',
          'Leer stehende Büros könnten in Wohnungen umgewandelt werden.',
          'يمكن تحويل المكاتب الشاغرة إلى شقق.',
        ),
        DialogueLine(
          'Moderatorin',
          'Klingt überzeugend. Warum geschieht das so selten?',
          'يبدو ذلك مقنعاً. لماذا نادراً ما يحدث؟',
        ),
        DialogueLine(
          'Herr Winter',
          'Weil die Vorschriften kompliziert und die Umbauten kostspielig sind.',
          'لأنّ القوانين معقّدة وأعمال التحويل مكلفة.',
        ),
      ],
      phrases: [
        Phrase(
          'Bezahlbarer Wohnraum ist zur Mangelware geworden.',
          'أصبح السكن بثمن معقول نادراً.',
        ),
        Phrase(
          'Ein Großteil meines Einkommens geht für die Miete drauf.',
          'يذهب جزء كبير من دخلي إلى الإيجار.',
        ),
        Phrase(
          'Das Viertel hat sich in den letzten Jahren stark verändert.',
          'تغيّر الحيّ كثيراً في السنوات الأخيرة.',
        ),
        Phrase(
          'Alteingesessene Bewohner werden allmählich verdrängt.',
          'يُدفع السكان القدامى إلى الرحيل تدريجياً.',
        ),
        Phrase(
          'Durch eine bessere Dämmung lässt sich viel Energie sparen.',
          'يمكن توفير طاقة كثيرة بعزل أفضل.',
        ),
        Phrase(
          'Mehrere Generationen leben unter einem Dach.',
          'تعيش عدّة أجيال تحت سقف واحد.',
        ),
        Phrase(
          'Der Vermieter hat Eigenbedarf angemeldet.',
          'طلب المؤجّر استرجاع الشقّة لاستعماله الخاصّ.',
        ),
        Phrase(
          'Auf dem Land sind die Mieten niedriger, dafür fehlt die Infrastruktur.',
          'الإيجارات أقلّ في الريف، لكنّ البنية التحتية ناقصة.',
        ),
        Phrase(
          'Minimalistisch zu wohnen bedeutet, sich auf das Wesentliche zu beschränken.',
          'السكن البسيط يعني الاكتفاء بالأساسيات.',
        ),
        Phrase(
          'Eine Wohnung ist weit mehr als nur ein Dach über dem Kopf.',
          'الشقّة أكثر بكثير من مجرّد سقف فوق الرأس.',
        ),
      ],
      questions: [
        Phrase(
          'Wie könnte man die Wohnungsnot in großen Städten lösen?',
          'كيف يمكن حلّ أزمة السكن في المدن الكبيرة؟',
        ),
        Phrase(
          'Welche Vor- und Nachteile hat das Zusammenleben mehrerer Generationen?',
          'ما إيجابيات عيش عدّة أجيال معاً وسلبياته؟',
        ),
        Phrase(
          'Sollte der Staat die Mieten begrenzen?',
          'هل ينبغي أن تحدّد الدولة الإيجارات؟',
        ),
        Phrase(
          'Wie verändert sich ein Viertel, wenn die Mieten steigen?',
          'كيف يتغيّر الحيّ عندما ترتفع الإيجارات؟',
        ),
        Phrase(
          'Wie werden wir deiner Meinung nach in fünfzig Jahren wohnen?',
          'كيف سنسكن في رأيك بعد خمسين سنة؟',
        ),
      ],
    ),
  ],
);
