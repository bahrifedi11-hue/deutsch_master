import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Reisen.
const travelConversation = ConversationTopic(
  id: 'conv-travel',
  titleGerman: 'Reisen',
  title: 'السفر',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine(
          'Reisender',
          'Guten Tag! Eine Fahrkarte nach München, bitte.',
          'مرحباً! تذكرة إلى ميونخ من فضلك.',
        ),
        DialogueLine(
          'Mitarbeiterin',
          'Einfach oder hin und zurück?',
          'ذهاب فقط أم ذهاب وإياب؟',
        ),
        DialogueLine(
          'Reisender',
          'Hin und zurück. Wann fährt der Zug?',
          'ذهاب وإياب. متى يغادر القطار؟',
        ),
        DialogueLine(
          'Mitarbeiterin',
          'Um zehn Uhr fünfzehn von Gleis drei.',
          'في العاشرة والربع من الرصيف الثالث.',
        ),
        DialogueLine(
          'Reisender',
          'Muss ich umsteigen?',
          'هل يجب أن أغيّر القطار؟',
        ),
        DialogueLine(
          'Mitarbeiterin',
          'Nein, der Zug fährt direkt. Gute Reise!',
          'لا، القطار مباشر. رحلة سعيدة!',
        ),
      ],
      phrases: [
        Phrase('Wo ist der Bahnhof?', 'أين المحطة؟'),
        Phrase('Ich fahre mit dem Bus.', 'أسافر بالحافلة.'),
        Phrase('Wann kommt der Zug an?', 'متى يصل القطار؟'),
        Phrase('Mein Koffer ist schwer.', 'حقيبتي ثقيلة.'),
        Phrase('Ich möchte ein Zimmer für zwei Nächte.', 'أريد غرفة لليلتين.'),
        Phrase(
          'Wir fliegen im Sommer nach Spanien.',
          'نسافر بالطائرة إلى إسبانيا في الصيف.',
        ),
        Phrase('Wie komme ich zum Flughafen?', 'كيف أصل إلى المطار؟'),
        Phrase('Hier ist mein Pass.', 'هذا جواز سفري.'),
        Phrase('Ist das Frühstück inklusive?', 'هل الفطور مشمول؟'),
        Phrase(
          'Der Zug hat zehn Minuten Verspätung.',
          'القطار متأخّر عشر دقائق.',
        ),
      ],
      questions: [
        Phrase('Reist du gern?', 'هل تحبّ السفر؟'),
        Phrase('Wohin möchtest du fahren?', 'إلى أين تريد أن تسافر؟'),
        Phrase(
          'Fährst du lieber mit dem Zug oder mit dem Auto?',
          'هل تفضّل السفر بالقطار أم بالسيارة؟',
        ),
        Phrase('Was ist in deinem Koffer?', 'ماذا يوجد في حقيبتك؟'),
        Phrase('Wann hast du Ferien?', 'متى تكون عطلتك؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine('Paul', 'Na, wie war euer Urlaub?', 'كيف كانت عطلتكم؟'),
        DialogueLine(
          'Rania',
          'Wunderbar! Wir sind mit dem Zug nach Italien gefahren.',
          'رائعة! سافرنا بالقطار إلى إيطاليا.',
        ),
        DialogueLine('Paul', 'Und wie war das Wetter?', 'وكيف كان الطقس؟'),
        DialogueLine(
          'Rania',
          'Meistens sonnig. Nur am letzten Tag hat es geregnet.',
          'مشمساً في أغلب الأوقات. أمطرت في اليوم الأخير فقط.',
        ),
        DialogueLine('Paul', 'Habt ihr im Hotel gewohnt?', 'هل أقمتم في فندق؟'),
        DialogueLine(
          'Rania',
          'Nein, in einer Ferienwohnung direkt am Meer. Das war billiger als ein Hotel.',
          'لا، في شقّة عطلات على البحر مباشرة. كان ذلك أرخص من الفندق.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich habe den Flug online gebucht.',
          'حجزت الرحلة عبر الإنترنت.',
        ),
        Phrase('Wir haben den Anschlusszug verpasst.', 'فاتنا القطار الموالي.'),
        Phrase('Mein Gepäck ist nicht angekommen.', 'لم تصل أمتعتي.'),
        Phrase(
          'Ich möchte ein Doppelzimmer mit Blick auf das Meer.',
          'أريد غرفة مزدوجة تطلّ على البحر.',
        ),
        Phrase('Vergiss deinen Reisepass nicht!', 'لا تنسَ جواز سفرك!'),
        Phrase(
          'Wir haben viele Sehenswürdigkeiten besichtigt.',
          'زرنا معالم كثيرة.',
        ),
        Phrase('Am Strand war es am schönsten.', 'كان الشاطئ أجمل مكان.'),
        Phrase('Wie lange dauert die Fahrt?', 'كم تستغرق الرحلة؟'),
        Phrase(
          'Wenn das Wetter gut ist, machen wir einen Ausflug.',
          'إذا كان الطقس جيّداً نقوم بنزهة.',
        ),
        Phrase('Die Dusche im Zimmer ist kaputt.', 'الدشّ في الغرفة معطّل.'),
      ],
      questions: [
        Phrase('Wohin bist du zuletzt gereist?', 'إلى أين سافرت آخر مرّة؟'),
        Phrase(
          'Was hast du dort gesehen und gemacht?',
          'ماذا رأيت وفعلت هناك؟',
        ),
        Phrase('Was nimmst du immer mit?', 'ما الذي تأخذه معك دائماً؟'),
        Phrase(
          'Fährst du lieber ans Meer oder in die Berge?',
          'هل تفضّل الذهاب إلى البحر أم إلى الجبال؟',
        ),
        Phrase(
          'Welche Stadt gefällt dir am besten und warum?',
          'ما المدينة التي تعجبك أكثر، ولماذا؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Mitarbeiter',
          'Guten Tag, was kann ich für Sie tun?',
          'مرحباً، كيف يمكنني مساعدتك؟',
        ),
        DialogueLine(
          'Frau Ben Ali',
          'Mein Flug nach Wien wurde gestrichen. Wie komme ich jetzt dorthin?',
          'أُلغيت رحلتي إلى فيينا. كيف أصل إلى هناك الآن؟',
        ),
        DialogueLine(
          'Mitarbeiter',
          'Einen Moment, ich schaue nach. Der nächste freie Flug geht erst morgen früh.',
          'لحظة، سأتحقّق. الرحلة الشاغرة القادمة صباح الغد فقط.',
        ),
        DialogueLine(
          'Frau Ben Ali',
          'Das geht nicht. Ich muss heute Abend dort sein, weil meine Schwester heiratet.',
          'هذا غير ممكن. يجب أن أكون هناك هذا المساء لأنّ أختي ستتزوّج.',
        ),
        DialogueLine(
          'Mitarbeiter',
          'Dann könnten wir Sie auf den Zug umbuchen. Er kommt um 19 Uhr an.',
          'يمكننا إذن تحويل حجزك إلى القطار. يصل في الساعة 19.',
        ),
        DialogueLine(
          'Frau Ben Ali',
          'Das wäre toll. Entstehen dadurch zusätzliche Kosten?',
          'سيكون ذلك رائعاً. هل هناك تكاليف إضافية؟',
        ),
        DialogueLine(
          'Mitarbeiter',
          'Nein, die Fluggesellschaft übernimmt alles.',
          'لا، تتحمّل شركة الطيران كل شيء.',
        ),
        DialogueLine(
          'Frau Ben Ali',
          'Sie haben mir sehr geholfen, vielen Dank!',
          'ساعدتني كثيراً، شكراً جزيلاً!',
        ),
      ],
      phrases: [
        Phrase('Ich möchte meine Buchung stornieren.', 'أريد إلغاء حجزي.'),
        Phrase(
          'Wegen des Streiks fallen viele Züge aus.',
          'أُلغيت قطارات كثيرة بسبب الإضراب.',
        ),
        Phrase(
          'Das Zimmer entspricht nicht der Beschreibung.',
          'الغرفة لا تطابق الوصف.',
        ),
        Phrase(
          'Wir haben spontan beschlossen, ans Meer zu fahren.',
          'قرّرنا بشكل عفوي الذهاب إلى البحر.',
        ),
        Phrase(
          'Ich reise am liebsten allein, weil ich dann flexibler bin.',
          'أفضّل السفر وحدي لأنّني أكون أكثر مرونة.',
        ),
        Phrase(
          'Bevor wir losgefahren sind, haben wir das Auto kontrolliert.',
          'فحصنا السيارة قبل أن ننطلق.',
        ),
        Phrase(
          'Man lernt ein Land am besten kennen, indem man mit den Leuten spricht.',
          'أفضل طريقة للتعرّف على بلد هي الحديث مع أهله.',
        ),
        Phrase('Es lohnt sich, früh zu buchen.', 'الحجز المبكّر مفيد.'),
        Phrase(
          'Gibt es eine Ermäßigung für Studenten?',
          'هل يوجد تخفيض للطلبة؟',
        ),
        Phrase('Unterwegs hatten wir eine Panne.', 'تعطّلت سيارتنا في الطريق.'),
      ],
      questions: [
        Phrase(
          'Erzähl von einer Reise, auf der etwas schiefgegangen ist.',
          'احكِ عن رحلة لم تسر كما ينبغي.',
        ),
        Phrase(
          'Reist du lieber allein, mit Freunden oder mit der Familie?',
          'هل تفضّل السفر وحدك أم مع الأصدقاء أم مع العائلة؟',
        ),
        Phrase(
          'Wie bereitest du dich auf eine Reise vor?',
          'كيف تستعدّ للسفر؟',
        ),
        Phrase(
          'Welche Reise würdest du machen, wenn Geld keine Rolle spielen würde?',
          'ما الرحلة التي ستقوم بها لو لم يكن المال مهمّاً؟',
        ),
        Phrase(
          'Was kann man auf Reisen lernen?',
          'ماذا يمكن أن نتعلّم من السفر؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Simon',
          'Fliegst du diesen Sommer wieder in die Ferne?',
          'هل ستسافر هذا الصيف إلى مكان بعيد مرّة أخرى؟',
        ),
        DialogueLine(
          'Khaled',
          'Nein, diesmal verzichte ich bewusst aufs Fliegen. Ich fahre mit dem Rad an der Donau entlang.',
          'لا، أتخلّى هذه المرّة عن الطائرة عن قصد. سأسير بالدرّاجة على طول نهر الدانوب.',
        ),
        DialogueLine(
          'Simon',
          'Respekt! Aus Umweltgründen oder eher, um Geld zu sparen?',
          'أحسنت! لأسباب بيئية أم لتوفير المال؟',
        ),
        DialogueLine(
          'Khaled',
          'Sowohl als auch. Vor allem aber will ich dem Massentourismus entgehen.',
          'للسببين معاً. لكنّني أريد قبل كل شيء أن أبتعد عن السياحة الجماعية.',
        ),
        DialogueLine(
          'Simon',
          'Das kann ich nachvollziehen. In Venedig bin ich letztes Jahr kaum durch die Gassen gekommen.',
          'أتفهّم ذلك. في البندقية السنة الماضية بالكاد استطعت المرور في الأزقّة.',
        ),
        DialogueLine(
          'Khaled',
          'Genau das meine ich. Die Einheimischen leiden darunter, obwohl sie davon leben.',
          'هذا ما أقصده بالضبط. يعاني السكان المحلّيون من ذلك مع أنّهم يعيشون منه.',
        ),
        DialogueLine(
          'Simon',
          'Ein Verbot wäre aber auch keine Lösung.',
          'لكنّ المنع ليس حلاً أيضاً.',
        ),
        DialogueLine(
          'Khaled',
          'Nein, aber man könnte die Besucherzahlen begrenzen und die Nebensaison attraktiver machen.',
          'لا، لكن يمكن تحديد عدد الزوار وجعل الموسم المنخفض أكثر جاذبية.',
        ),
      ],
      phrases: [
        Phrase(
          'Sanfter Tourismus nimmt Rücksicht auf Natur und Menschen.',
          'السياحة المستدامة تراعي الطبيعة والناس.',
        ),
        Phrase('Reisen erweitert den Horizont.', 'السفر يوسّع الآفاق.'),
        Phrase(
          'Abseits der bekannten Wege entdeckt man oft das Schönste.',
          'كثيراً ما نكتشف الأجمل بعيداً عن الطرق المعروفة.',
        ),
        Phrase(
          'Viele Regionen sind wirtschaftlich vom Tourismus abhängig.',
          'تعتمد مناطق كثيرة على السياحة اقتصادياً.',
        ),
        Phrase(
          'Für die Verspätung steht Ihnen eine Entschädigung zu.',
          'يحقّ لك الحصول على تعويض عن التأخير.',
        ),
        Phrase(
          'Ich habe mich auf die fremde Kultur eingelassen.',
          'انفتحت على الثقافة الأخرى.',
        ),
        Phrase(
          'Die Reise verlief anders als geplant.',
          'سارت الرحلة على غير ما خُطّط لها.',
        ),
        Phrase(
          'Rückblickend war es eine wertvolle Erfahrung.',
          'عندما أنظر إلى الوراء أجدها تجربة ثمينة.',
        ),
        Phrase(
          'Kurzstreckenflüge ließen sich leicht durch Züge ersetzen.',
          'يمكن تعويض الرحلات الجوية القصيرة بالقطارات بسهولة.',
        ),
        Phrase(
          'Man sollte sich vorab über die Sitten des Landes informieren.',
          'ينبغي الاطّلاع مسبقاً على عادات البلد.',
        ),
      ],
      questions: [
        Phrase(
          'Welche Folgen hat der Massentourismus für beliebte Städte?',
          'ما عواقب السياحة الجماعية على المدن المشهورة؟',
        ),
        Phrase(
          'Wärst du bereit, aus Umweltgründen auf Flugreisen zu verzichten?',
          'هل أنت مستعدّ للتخلّي عن السفر بالطائرة لأسباب بيئية؟',
        ),
        Phrase(
          'Was unterscheidet einen Touristen von einem Reisenden?',
          'ما الفرق بين السائح والرحّالة؟',
        ),
        Phrase(
          'Hat eine Reise schon einmal deine Sicht auf die Welt verändert?',
          'هل سبق أن غيّرت رحلة نظرتك إلى العالم؟',
        ),
        Phrase(
          'Welche Regeln sollten Touristen in deinem Land beachten?',
          'ما القواعد التي ينبغي أن يراعيها السيّاح في بلدك؟',
        ),
      ],
    ),
  ],
);
