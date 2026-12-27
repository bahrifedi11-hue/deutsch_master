import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/motivation.dart';
import '../../state/progress_controller.dart';
import '../../state/subscription_controller.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import 'paywall_screen.dart';

/// محتوى المستوى [levelCode] مفتوح للطالب هذا (مجاني، ولا عندو اشتراك، ولا
/// الاشتراك مطفي). وإلا يحلّ شاشة الاشتراك ويرجّع false.
bool ensurePlus(BuildContext context, String levelCode) {
  if (SubscriptionScope.isLevelOpen(context, levelCode)) return true;
  PaywallScreen.open(context).ignore();
  return false;
}

/// المستوى متاع [mistake]، من معرّف الدرس (`b1-04-…`).
String mistakeLevel(Mistake mistake) =>
    mistake.lessonId.split('-').first.toUpperCase();

/// أسئلة دفتر الأخطاء المفتوحة للطالب هذا: تمرين من مستوى مسكّر يقعد محفوظ
/// وما يتعرضش.
List<Mistake> openMistakes(BuildContext context) => [
  for (final m in ProgressScope.of(context).mistakes)
    if (SubscriptionScope.isLevelOpen(context, mistakeLevel(m))) m,
];

/// بلاصة ميزة ولا فوق مستوى يحتاج الاشتراك: جملة وزرّ لشاشة الاشتراك.
class PlusNeededCard extends StatelessWidget {
  const PlusNeededCard.level(String this.levelCode, {super.key});
  const PlusNeededCard.ai({super.key}) : levelCode = null;

  /// null = الذكاء الاصطناعي.
  final String? levelCode;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      tone: CardTone.gold,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(
            icon: Icons.workspace_premium,
            title: switch (levelCode) {
              final code? => l10n.plusLevelNeeded(GermanText.isolate(code)),
              null => l10n.plusAiNeeded,
            },
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => PaywallScreen.open(context),
            child: Text(l10n.plusSee, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
