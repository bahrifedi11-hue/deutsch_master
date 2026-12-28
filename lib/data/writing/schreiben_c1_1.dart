import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import 'schreiben_c1_1_daily.dart';

/// الكتابة C1، الجزء 1 (الشكل في `docs/schreiben_plan.md`).
const schreibenC1Part1 = WritingPart(
  id: 'schreiben-c1-1',
  levelCode: 'C1',
  number: 1,
  kind: WritingKind.post,
  minWords: 230,
  maxWords: 230,
  minutes: 50,
  opening: [
    Phrase(
      'Kaum ein Thema wird derzeit so kontrovers diskutiert wie …',
      'قلّما يُناقَش موضوع اليوم بخلاف كبير مثل…',
    ),
    Phrase(
      'Die Frage, ob …, lässt sich nicht pauschal beantworten.',
      'سؤال هل… لا يمكن الجواب عنه جواباً عامّاً واحداً.',
    ),
    Phrase(
      'Bevor ich Stellung nehme, möchte ich zunächst …',
      'قبل أن أبيّن موقفي أودّ أوّلاً أن…',
    ),
  ],
  body: [
    Phrase(
      'Dafür spricht in erster Linie, dass …',
      'الحجّة الأولى المؤيّدة هي أن…',
    ),
    Phrase('Dem ist entgegenzuhalten, dass …', 'يُردّ على ذلك بأن…'),
    Phrase(
      'Dies lässt sich an einem Beispiel verdeutlichen.',
      'يمكن توضيح ذلك بمثال.',
    ),
    Phrase(
      'Nicht zu unterschätzen ist zudem …',
      'ولا ينبغي أيضاً التقليل من شأن…',
    ),
  ],
  closing: [
    Phrase(
      'Vor diesem Hintergrund komme ich zu dem Schluss, dass …',
      'بناءً على هذا أصل إلى نتيجة مفادها أن…',
    ),
    Phrase(
      'Letztlich hängt es davon ab, inwieweit …',
      'في النهاية يتوقّف الأمر على مدى…',
    ),
    Phrase('Es bleibt abzuwarten, ob …', 'يبقى أن ننتظر لنرى هل…'),
  ],
  checklist: [
    'كتبت حوالي 230 كلمة وعالجت النقاط الأربع بالتوازن.',
    'عرضت حججاً وأمثلة، لا آراء فقط.',
    'كل فقرة تتبع منطقياً ما قبلها.',
    'نوّعت التراكيب: [[Nominalstil]] و[[Passiv]] وجمل موصولة.',
    'الأسلوب موضوعي ودقيق، بلا كلام عامّي.',
  ],
  orderRule: 'الترتيب: المقدّمة، ثم النقاط بترتيب المهمّة، كل واحدة في فقرة، ثم الخلاصة والموقف.',
  units: [
    WritingUnit(
      id: 'schreiben-c1-1-01',
      titleGerman: 'Künstliche Intelligenz in der Ausbildung',
      title: 'الذكاء الاصطناعي في التعليم المهني',
      situation: Phrase(
        'Für das Internetforum „Bildung heute“ verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Lernende künstliche Intelligenz für ihre Aufgaben nutzen dürfen?',
        'تكتب لمنتدى التعليم [[Bildung heute]] مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن يُسمح للمتعلّمين باستعمال الذكاء الاصطناعي في واجباتهم؟',
      ),
      points: [
        Phrase(
          'Erklären Sie, wofür Lernende künstliche Intelligenz heute nutzen.',
          'اشرح فيمَ يستعمل المتعلّمون الذكاء الاصطناعي اليوم.',
        ),
        Phrase(
          'Argumentieren Sie anhand eines Beispiels für den Einsatz.',
          'دافع عن استعماله بمثال.',
        ),
        Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
        Phrase(
          'Erläutern Sie, welche Regeln sinnvoll wären.',
          'بيّن أيّ قواعد تكون مفيدة.',
        ),
      ],
      model: [
        'Kaum ein Thema wird derzeit so kontrovers diskutiert wie der Einsatz künstlicher Intelligenz im Unterricht.',
        'Für viele Lernende gehört sie längst zum Alltag. Sie lassen sich schwierige Texte zusammenfassen, Vokabeln abfragen oder mathematische Lösungswege Schritt für Schritt erklären. Manche geben allerdings auch ganze Aufsätze in Auftrag, ohne selbst eine Zeile zu schreiben.',
        'Richtig genutzt, kann die Technik das Lernen erheblich erleichtern. Dies lässt sich an einem Beispiel verdeutlichen: Eine Auszubildende, die abends für ihre Prüfung lernt, hat um diese Zeit niemanden, den sie fragen könnte. Ein Programm hingegen beantwortet ihre Fragen geduldig, so oft sie es wünscht, und passt die Erklärungen ihrem Niveau an.',
        'Dem stehen jedoch ernst zu nehmende Risiken gegenüber. Wer das Denken dauerhaft einer Maschine überlässt, verlernt, eigene Gedanken zu entwickeln. Nicht zu unterschätzen ist zudem, dass die Programme überzeugend klingende, aber falsche Antworten liefern, die Anfänger kaum als solche erkennen.',
        'Ein generelles Verbot halte ich dennoch für unrealistisch. Sinnvoller wären klare Regeln: Der Einsatz müsste stets angegeben werden, und die Ergebnisse sollten im Gespräch verteidigt werden. Ergänzend bräuchte es Prüfungen, die ohne jede technische Hilfe stattfinden, sowie Fortbildungen für die Lehrkräfte.',
        'Vor diesem Hintergrund komme ich zu dem Schluss, dass künstliche Intelligenz ein nützlicher Assistent sein kann, solange die Verantwortung beim Menschen bleibt. Entscheidend ist letztlich nicht das Werkzeug, sondern die Art, wie wir damit umgehen.',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تردّ على حجّة بأسلوب موضوعي؟',
          answer: 'Dem ist entgegenzuhalten, dass die Kosten steigen.',
          distractors: [
            'Das ist doch totaler Unsinn wegen der Kosten.',
            'Dafür spricht in erster Linie der niedrige Preis.',
            'Dies lässt sich an den Kosten verdeutlichen.',
          ],
          optionsAreGerman: true,
          explanation: '[[Dem ist entgegenzuhalten]] = يُردّ على ذلك: [[sein + zu + Infinitiv]] بمعنى يمكن أو يجب.',
        ),
      ],
      message: 'Die Ergebnisse der Studie sind mit Vorsicht zu ___. Es wurden nur wenige Personen befragt, ___ die Aussagekraft einschränkt. ___ liefert die Untersuchung interessante Hinweise.',
      gaps: [
        WritingGap(
          answer: 'genießen',
          distractors: ['genossen', 'werden'],
          explanation: '[[mit Vorsicht zu genießen sein]] = يجب الحذر منه: [[sein + zu + Infinitiv]].',
        ),
        WritingGap(
          answer: 'was',
          distractors: ['das', 'welche'],
          explanation: 'الضمير يعود على الجملة كلها: [[was]].',
        ),
        WritingGap(
          answer: 'Gleichwohl',
          distractors: ['Obgleich', 'Infolgedessen'],
          explanation: '[[gleichwohl]] = مع ذلك، وبعدها الفعل مباشرة. [[obgleich]] تفتح جملة فرعية.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-c1-1-02',
      titleGerman: 'Wohnen in der Stadt oder auf dem Land',
      title: 'السكن في المدينة أو في الريف',
      situation: Phrase(
        'Für das Internetforum „Leben & Wohnen“ verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Ist das Leben auf dem Land heute wieder attraktiver?',
        'تكتب لمنتدى [[Leben & Wohnen]] مساهمة في النقاش عن هذا الموضوع: هل صارت الحياة في الريف جذّابة من جديد؟',
      ),
      points: [
        Phrase(
          'Erklären Sie, warum Menschen aufs Land ziehen.',
          'اشرح لماذا ينتقل الناس إلى الريف.',
        ),
        Phrase(
          'Beschreiben Sie anhand eines Beispiels die Vorteile.',
          'صف المزايا بمثال.',
        ),
        Phrase(
          'Nennen Sie Gründe, die dagegen sprechen.',
          'اذكر أسباباً ضدّ ذلك.',
        ),
        Phrase(
          'Erläutern Sie, was Politik und Gemeinden tun könnten.',
          'بيّن ماذا يمكن للسياسة والبلديات أن تفعل.',
        ),
      ],
      model: [
        'Jahrzehntelang zog es vor allem junge Menschen in die Großstädte. Inzwischen scheint sich dieser Trend zumindest teilweise umzukehren.',
        'Ausschlaggebend dafür sind in erster Linie die Mieten, die in den Zentren für Familien mit mittlerem Einkommen kaum noch bezahlbar sind. Seitdem viele Betriebe das Arbeiten von zu Hause erlauben, spielt außerdem die Entfernung zum Büro eine geringere Rolle als früher.',
        'Eine befreundete Familie hat diesen Schritt vor drei Jahren gewagt. Statt einer engen Dreizimmerwohnung bewohnt sie nun ein altes Bauernhaus mit Garten. Die Kinder spielen draußen, ohne dass ständig jemand auf den Verkehr achten muss, und die Nachbarn helfen einander, wie es in der Stadt selten vorkommt.',
        'Dem ist allerdings entgegenzuhalten, dass das Landleben oft romantisiert wird. Wo der Bus nur zweimal täglich fährt, ist man auf das Auto angewiesen. Hinzu kommt, dass vielerorts Arztpraxen und Schulen geschlossen wurden, was besonders ältere Menschen und Alleinerziehende trifft.',
        'Soll der Zuzug von Dauer sein, müsste die Politik daher zunächst in schnelles Internet und in einen zuverlässigen Nahverkehr investieren. Die Gemeinden wiederum könnten leer stehende Gebäude günstig an junge Familien, Ärztinnen oder Handwerker vergeben.',
        'Ob das Leben auf dem Land attraktiver ist, lässt sich also nicht pauschal beantworten. Letztlich hängt es davon ab, inwieweit die nötige Infrastruktur vorhanden ist. Ohne sie bleibt das Dorf für viele ein schöner Ort für das Wochenende.',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تعرض سبباً رئيسياً بأسلوب رفيع؟',
          answer: 'Ausschlaggebend dafür sind die hohen Mieten.',
          distractors: [
            'Das ist halt so, weil es teuer ist.',
            'Trotz der hohen Mieten ziehen sie weg.',
            'Die Mieten sind dabei nebensächlich.',
          ],
          optionsAreGerman: true,
          explanation: '[[ausschlaggebend für]] = حاسم في الأمر. [[trotz]] للتعارض، و[[nebensächlich]] يعني ثانوي.',
        ),
      ],
      message: 'Die Gemeinde hat beschlossen, den alten Bahnhof wieder in Betrieb zu ___. Davon profitieren vor allem Pendler, ___ Arbeitsplatz in der Stadt liegt. ___ sich genügend Fahrgäste finden, soll die Linie verlängert werden.',
      gaps: [
        WritingGap(
          answer: 'nehmen',
          distractors: ['geben', 'bringen'],
          explanation:
              'التعبير الاسمي الفعلي: [[etwas in Betrieb nehmen]] = تشغيله.',
        ),
        WritingGap(
          answer: 'deren',
          distractors: ['dessen', 'denen'],
          explanation: 'الملكية مع جمع: [[deren Arbeitsplatz]]. أمّا [[dessen]] فللمذكّر والمحايد المفرد.',
        ),
        WritingGap(
          answer: 'Sofern',
          distractors: ['Sodass', 'Wobei'],
          explanation: '[[sofern]] = بشرط أن. [[sodass]] للنتيجة ولا تبدأ بها الجملة هنا.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-c1-1-03',
      titleGerman: 'Nachrichten aus sozialen Medien',
      title: 'الأخبار من وسائل التواصل',
      situation: Phrase(
        'Für das Internetforum „Medien im Gespräch“ verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Kann man sich allein über soziale Medien gut informieren?',
        'تكتب لمنتدى [[Medien im Gespräch]] مساهمة في النقاش عن هذا الموضوع: هل يمكن الاطّلاع على الأخبار جيداً عبر وسائل التواصل وحدها؟',
      ),
      points: [
        Phrase(
          'Erklären Sie, weshalb viele Menschen Nachrichten nur noch dort lesen.',
          'اشرح لماذا يقرأ كثير من الناس الأخبار هناك فقط.',
        ),
        Phrase(
          'Beschreiben Sie anhand eines Beispiels einen Vorteil.',
          'صف ميزة بمثال.',
        ),
        Phrase('Nennen Sie Gefahren.', 'اذكر أخطاراً.'),
        Phrase(
          'Erläutern Sie, wie man lernen kann, Quellen zu prüfen.',
          'بيّن كيف يمكن تعلّم التحقّق من المصادر.',
        ),
      ],
      model: [
        'Morgens noch im Bett schnell durch die neuesten Meldungen wischen: So beginnt für viele Menschen inzwischen der Tag, während die gedruckte Zeitung an Bedeutung verliert.',
        'Der wichtigste Grund dürfte die Bequemlichkeit sein. Die Nachrichten kommen von allein auf den Bildschirm, sie sind kurz und in der Regel kostenlos. Zudem lassen sie sich sofort kommentieren und mit Freunden teilen.',
        'Dass diese Schnelligkeit von Nutzen sein kann, habe ich im vergangenen Sommer erlebt. Als in unserer Region ein Fluss über die Ufer trat, informierten Anwohner über gesperrte Straßen, lange bevor der Rundfunk darüber berichtete. Etliche Familien konnten dadurch rechtzeitig einen anderen Weg wählen.',
        'Demgegenüber stehen erhebliche Gefahren. Da jeder alles veröffentlichen kann, verbreiten sich erfundene Meldungen oft schneller als geprüfte. Hinzu kommt, dass uns vorwiegend Beiträge angezeigt werden, die unsere Meinung bestätigen. Wer sich ausschließlich dort informiert, hält sie irgendwann für die Meinung aller. Außerdem überprüft kaum jemand, ob ein Bild wirklich zu der Meldung gehört, unter der es steht.',
        'Den Umgang mit Quellen sollte man deshalb bereits in der Schule üben. Hilfreich sind einfache Fragen: Wer hat den Text verfasst, wann ist er erschienen, und wird der Inhalt an anderer Stelle bestätigt? Auch Bibliotheken könnten entsprechende Kurse für Erwachsene anbieten.',
        'Soziale Medien allein genügen meines Erachtens also nicht. Als Ergänzung zu sorgfältig arbeitenden Redaktionen haben sie jedoch durchaus ihren Wert, vorausgesetzt, man bleibt kritisch.',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تعبّر عن احتمال قوي لا عن يقين؟',
          answer: 'Der Grund dürfte die Bequemlichkeit sein.',
          distractors: [
            'Der Grund ist zweifellos die Bequemlichkeit.',
            'Der Grund war die Bequemlichkeit.',
            'Der Grund darf die Bequemlichkeit sein.',
          ],
          optionsAreGerman: true,
          explanation: '[[dürfte]] من [[Konjunktiv II]] يعبّر عن احتمال قوي؛ [[darf]] يعني الإذن، و[[zweifellos]] يقين.',
        ),
      ],
      message: 'Der Verlag behauptete, die Meldung ___ vor der Veröffentlichung geprüft worden. ___ stellte sich heraus, dass die Fotos aus einem anderen Land stammten. Die Redaktion hat sich ___ öffentlich entschuldigt.',
      gaps: [
        WritingGap(
          answer: 'sei',
          distractors: ['wäre gewesen', 'werde'],
          explanation:
              'الكلام المنقول بـ[[Konjunktiv I]]: [[sei … geprüft worden]].',
        ),
        WritingGap(
          answer: 'Später',
          distractors: ['Bevor', 'Nachdem'],
          explanation: 'بعدها الفعل مباشرة، إذن ظرف. [[bevor]] و[[nachdem]] تفتحان جملة فرعية.',
        ),
        WritingGap(
          answer: 'daraufhin',
          distractors: ['daran', 'woraufhin'],
          explanation: '[[daraufhin]] = بناءً على ذلك، داخل الجملة الرئيسية. [[woraufhin]] تفتح جملة موصولة.',
        ),
      ],
    ),
    ...schreibenC1Part1Daily,
  ],
);
