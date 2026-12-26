import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Hobbys und Freizeit.
const hobbiesConversation = ConversationTopic(
  id: 'conv-hobbies',
  titleGerman: 'Hobbys und Freizeit',
  title: 'الهوايات',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine(
          'Alex',
          'Was machst du in deiner Freizeit?',
          'ماذا تفعل في وقت فراغك؟',
        ),
        DialogueLine(
          'Mehdi',
          'Ich spiele gern Fußball. Und du?',
          'أحبّ لعب كرة القدم. وأنت؟',
        ),
        DialogueLine(
          'Alex',
          'Ich lese gern und höre Musik.',
          'أحبّ القراءة وأستمع إلى الموسيقى.',
        ),
        DialogueLine(
          'Mehdi',
          'Spielst du auch Gitarre?',
          'هل تعزف على الغيتار أيضاً؟',
        ),
        DialogueLine(
          'Alex',
          'Ja, aber nicht so gut!',
          'نعم، لكن ليس بشكل جيّد!',
        ),
        DialogueLine(
          'Mehdi',
          'Am Freitag spielen wir im Park. Kommst du mit?',
          'نلعب يوم الجمعة في الحديقة. هل تأتي معنا؟',
        ),
      ],
      phrases: [
        Phrase('Mein Hobby ist Kochen.', 'هوايتي الطبخ.'),
        Phrase('Ich schwimme gern.', 'أحبّ السباحة.'),
        Phrase(
          'Am Wochenende sehe ich Filme.',
          'أشاهد الأفلام في نهاية الأسبوع.',
        ),
        Phrase('Ich kann gut tanzen.', 'أجيد الرقص.'),
        Phrase('Wir gehen oft ins Kino.', 'نذهب كثيراً إلى السينما.'),
        Phrase('Sie malt gern Bilder.', 'تحبّ رسم اللوحات.'),
        Phrase('Ich fahre jeden Tag Fahrrad.', 'أركب الدرّاجة كل يوم.'),
        Phrase('Das macht Spaß!', 'هذا ممتع!'),
        Phrase('Ich habe wenig Freizeit.', 'وقت فراغي قليل.'),
        Phrase('Spielst du ein Instrument?', 'هل تعزف على آلة موسيقية؟'),
      ],
      questions: [
        Phrase('Was sind deine Hobbys?', 'ما هواياتك؟'),
        Phrase('Welchen Sport magst du?', 'ما الرياضة التي تحبّها؟'),
        Phrase(
          'Welche Musik hörst du gern?',
          'ما الموسيقى التي تحبّ الاستماع إليها؟',
        ),
        Phrase('Was kannst du gut?', 'ما الذي تجيده؟'),
        Phrase('Was machst du am Abend?', 'ماذا تفعل في المساء؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine(
          'Lea',
          'Du bist ja ganz nass! Warst du schwimmen?',
          'أنت مبلّل تماماً! هل كنت تسبح؟',
        ),
        DialogueLine(
          'Nabil',
          'Nein, ich bin im Regen gelaufen. Ich trainiere für einen Lauf.',
          'لا، ركضت تحت المطر. أتدرّب من أجل سباق.',
        ),
        DialogueLine(
          'Lea',
          'Wirklich? Seit wann läufst du?',
          'حقاً؟ منذ متى تمارس الركض؟',
        ),
        DialogueLine(
          'Nabil',
          'Seit dem Frühling. Am Anfang konnte ich nur zehn Minuten laufen.',
          'منذ الربيع. في البداية لم أستطع الركض إلا عشر دقائق.',
        ),
        DialogueLine(
          'Lea',
          'Toll! Ich möchte auch mehr Sport machen, aber allein ist es langweilig.',
          'رائع! أريد أن أمارس الرياضة أكثر أيضاً، لكنّها مملّة وحدي.',
        ),
        DialogueLine(
          'Nabil',
          'Dann komm doch in unsere Gruppe. Wir treffen uns jeden Mittwoch.',
          'انضمّي إذن إلى مجموعتنا. نلتقي كل يوم أربعاء.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich interessiere mich für Fotografie.',
          'أهتمّ بالتصوير الفوتوغرافي.',
        ),
        Phrase(
          'Als Kind habe ich Briefmarken gesammelt.',
          'كنت أجمع الطوابع البريدية وأنا طفل.',
        ),
        Phrase('Ich treffe mich gern mit Freunden.', 'أحبّ لقاء الأصدقاء.'),
        Phrase(
          'Meine Schwester lernt seit einem Jahr Klavier.',
          'تتعلّم أختي البيانو منذ سنة.',
        ),
        Phrase(
          'Wandern gefällt mir besser als Schwimmen.',
          'يعجبني التنزّه في الطبيعة أكثر من السباحة.',
        ),
        Phrase(
          'Ich bin Mitglied in einem Sportverein.',
          'أنا عضو في نادٍ رياضي.',
        ),
        Phrase('Wir haben zwei zu eins gewonnen.', 'فزنا اثنين مقابل واحد.'),
        Phrase(
          'Ich entspanne mich am besten bei einem Buch.',
          'أكثر ما يريحني هو الكتاب.',
        ),
        Phrase('Hast du Lust, mitzumachen?', 'هل ترغب في المشاركة؟'),
        Phrase(
          'Früher hatte ich mehr Zeit für meine Hobbys.',
          'كان عندي في الماضي وقت أكثر لهواياتي.',
        ),
      ],
      questions: [
        Phrase('Seit wann hast du dein Hobby?', 'منذ متى تمارس هوايتك؟'),
        Phrase(
          'Was hast du am letzten Wochenende gemacht?',
          'ماذا فعلت في نهاية الأسبوع الماضي؟',
        ),
        Phrase(
          'Welches Hobby möchtest du gern lernen?',
          'ما الهواية التي تودّ تعلّمها؟',
        ),
        Phrase(
          'Womit hast du als Kind gern gespielt?',
          'بماذا كنت تحبّ اللعب وأنت طفل؟',
        ),
        Phrase(
          'Machst du lieber Sport drinnen oder draußen?',
          'هل تفضّل الرياضة في الداخل أم في الخارج؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Sophie',
          'Du wirkst in letzter Zeit so entspannt. Was ist dein Geheimnis?',
          'تبدو مرتاحاً جداً في الفترة الأخيرة. ما سرّك؟',
        ),
        DialogueLine(
          'Tarek',
          'Ich habe angefangen, im Garten zu arbeiten. Es beruhigt mich nach dem Büro.',
          'بدأت أعمل في الحديقة. هذا يهدّئني بعد المكتب.',
        ),
        DialogueLine(
          'Sophie',
          'Aber du wohnst doch in einer Wohnung im fünften Stock!',
          'لكنّك تسكن في شقّة في الطابق الخامس!',
        ),
        DialogueLine(
          'Tarek',
          'Stimmt. Es ist ein Gemeinschaftsgarten, den sich zwanzig Leute teilen.',
          'صحيح. هي حديقة مشتركة يتقاسمها عشرون شخصاً.',
        ),
        DialogueLine(
          'Sophie',
          'Und was baut ihr dort an?',
          'وماذا تزرعون هناك؟',
        ),
        DialogueLine(
          'Tarek',
          'Tomaten, Kräuter und Bohnen. Man muss sich nur regelmäßig darum kümmern.',
          'طماطم وأعشاباً وفاصولياء. يجب فقط الاعتناء بها بانتظام.',
        ),
        DialogueLine(
          'Sophie',
          'Das würde mich auch reizen, obwohl ich keine Ahnung von Pflanzen habe.',
          'هذا يغريني أيضاً، مع أنّني لا أفهم شيئاً في النباتات.',
        ),
        DialogueLine(
          'Tarek',
          'Das macht nichts. Komm am Samstag vorbei, dann zeige ich dir alles.',
          'لا بأس. تعالي يوم السبت وسأريك كل شيء.',
        ),
      ],
      phrases: [
        Phrase(
          'Durch mein Hobby habe ich viele Leute kennengelernt.',
          'تعرّفت على كثير من الناس بفضل هوايتي.',
        ),
        Phrase(
          'Ich verbringe zu viel Zeit am Handy.',
          'أقضي وقتاً طويلاً أمام الهاتف.',
        ),
        Phrase(
          'Beim Malen vergesse ich alles um mich herum.',
          'أنسى كل ما حولي عندما أرسم.',
        ),
        Phrase('Ich habe mich zu einem Kurs angemeldet.', 'سجّلت في دورة.'),
        Phrase(
          'Man sollte etwas finden, das einem wirklich Freude macht.',
          'ينبغي أن نجد شيئاً يسعدنا حقاً.',
        ),
        Phrase(
          'Es hat eine Weile gedauert, bis ich die Regeln verstanden habe.',
          'استغرق الأمر وقتاً حتى فهمت القواعد.',
        ),
        Phrase(
          'Statt fernzusehen, gehe ich lieber raus.',
          'أفضّل الخروج على مشاهدة التلفاز.',
        ),
        Phrase(
          'Das Hobby ist teurer, als ich gedacht hatte.',
          'هذه الهواية أغلى ممّا كنت أظنّ.',
        ),
        Phrase(
          'Ich engagiere mich ehrenamtlich im Tierheim.',
          'أتطوّع في ملجأ للحيوانات.',
        ),
        Phrase(
          'Sobald ich Zeit habe, fange ich wieder mit Yoga an.',
          'حالما أجد وقتاً سأعود إلى ممارسة اليوغا.',
        ),
      ],
      questions: [
        Phrase(
          'Warum sind Hobbys wichtig für die Gesundheit?',
          'لماذا الهوايات مهمّة للصحّة؟',
        ),
        Phrase(
          'Welches Hobby hast du aufgegeben und warum?',
          'ما الهواية التي تركتها، ولماذا؟',
        ),
        Phrase(
          'Wie viel Zeit verbringst du täglich am Handy?',
          'كم من الوقت تقضي يومياً أمام الهاتف؟',
        ),
        Phrase(
          'Was würdest du tun, wenn du einen Monat frei hättest?',
          'ماذا ستفعل لو كان عندك شهر عطلة؟',
        ),
        Phrase(
          'Kann man sein Hobby zum Beruf machen?',
          'هل يمكن أن تتحوّل الهواية إلى مهنة؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Pia',
          'Hast du gestern wieder bis Mitternacht am Computer gespielt?',
          'هل لعبت أمس مرّة أخرى على الحاسوب حتى منتصف الليل؟',
        ),
        DialogueLine(
          'Rayan',
          'Ja, aber mit Freunden aus fünf Ländern. Für mich ist das ein sozialer Treffpunkt.',
          'نعم، لكن مع أصدقاء من خمسة بلدان. هذا مكان لقاء اجتماعي بالنسبة إليّ.',
        ),
        DialogueLine(
          'Pia',
          'Mag sein, trotzdem ersetzt das keine echten Begegnungen.',
          'ربما، ومع ذلك لا يعوّض ذلك اللقاءات الحقيقية.',
        ),
        DialogueLine(
          'Rayan',
          'Du unterschätzt, wie viel Teamarbeit und Strategie dahinterstecken.',
          'أنت تستهينين بحجم العمل الجماعي والتخطيط وراء ذلك.',
        ),
        DialogueLine(
          'Pia',
          'Das bestreite ich nicht. Mich stört eher, dass du kaum noch schläfst.',
          'لا أنكر ذلك. ما يزعجني هو أنّك بالكاد تنام.',
        ),
        DialogueLine(
          'Rayan',
          'Da ist etwas dran. Ich könnte mir feste Grenzen setzen.',
          'في كلامك شيء من الصحّة. يمكنني أن أضع لنفسي حدوداً ثابتة.',
        ),
        DialogueLine(
          'Pia',
          'Oder du kommst sonntags mit zum Klettern, als Ausgleich.',
          'أو تأتي معي يوم الأحد لتسلّق الصخور كنوع من التوازن.',
        ),
        DialogueLine(
          'Rayan',
          'Abgemacht, sofern du im Gegenzug einmal mitspielst!',
          'اتّفقنا، بشرط أن تلعبي معي مرّة في المقابل!',
        ),
      ],
      phrases: [
        Phrase(
          'Freizeit wird immer stärker durchgeplant.',
          'أصبح وقت الفراغ مخطّطاً له أكثر فأكثر.',
        ),
        Phrase(
          'Ich finde darin einen Ausgleich zum stressigen Alltag.',
          'أجد فيه توازناً مع ضغوط الحياة اليومية.',
        ),
        Phrase(
          'Es erfordert viel Übung und Ausdauer.',
          'يتطلّب ذلك كثيراً من التدريب والمثابرة.',
        ),
        Phrase(
          'Langeweile kann durchaus kreativ machen.',
          'قد يجعل الملل الإنسان مبدعاً فعلاً.',
        ),
        Phrase(
          'Ohne ehrenamtliches Engagement gäbe es viele Vereine nicht.',
          'لولا العمل التطوّعي لما وُجدت جمعيات كثيرة.',
        ),
        Phrase(
          'Extremsportler nehmen hohe Risiken in Kauf.',
          'يقبل ممارسو الرياضات الخطرة مخاطر كبيرة.',
        ),
        Phrase(
          'Kultur sollte nicht vom Geldbeutel abhängen.',
          'لا ينبغي أن ترتبط الثقافة بالقدرة المالية.',
        ),
        Phrase(
          'In dieser Sportart kommt es weniger auf Kraft als auf Technik an.',
          'تعتمد هذه الرياضة على التقنية أكثر من القوّة.',
        ),
        Phrase(
          'Ich habe meine Leidenschaft für Musik erst spät entdeckt.',
          'لم أكتشف شغفي بالموسيقى إلا متأخّراً.',
        ),
        Phrase(
          'Digitale Medien prägen unser Freizeitverhalten.',
          'تؤثّر الوسائط الرقمية في طريقة قضاء وقت فراغنا.',
        ),
      ],
      questions: [
        Phrase(
          'Sind Computerspiele eine sinnvolle Freizeitbeschäftigung?',
          'هل ألعاب الحاسوب طريقة مفيدة لقضاء وقت الفراغ؟',
        ),
        Phrase(
          'Warum fällt es vielen schwer, einfach nichts zu tun?',
          'لماذا يصعب على كثيرين ألا يفعلوا شيئاً؟',
        ),
        Phrase(
          'Sollte ehrenamtliche Arbeit stärker belohnt werden?',
          'هل ينبغي مكافأة العمل التطوّعي أكثر؟',
        ),
        Phrase(
          'Was verliert man, wenn das Hobby zum Beruf wird?',
          'ماذا نخسر عندما تصبح الهواية مهنة؟',
        ),
        Phrase(
          'Was reizt Menschen an gefährlichen Sportarten?',
          'ما الذي يجذب الناس إلى الرياضات الخطرة؟',
        ),
      ],
    ),
  ],
);
