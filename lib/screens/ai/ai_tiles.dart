import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/conversation.dart';
import '../../services/ai_backend.dart';
import '../../state/account_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import 'ai_correction_screen.dart';
import 'ai_partner_screen.dart';

/// في «تعلّم»: تصحيح الجمل وشريك المحادثة. مطفي (`AppFeatures.ai`) = ما
/// يظهر شي.
class AiLearnTiles extends StatelessWidget {
  const AiLearnTiles({super.key, required this.levelCode});

  final String levelCode;

  @override
  Widget build(BuildContext context) {
    final ai = AccountScope.maybeOf(context)?.ai;
    if (ai == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    return Column(
      children: [
        if (ai.offers(AiFeature.sentence)) ...[
          _Tile(
            key: const ValueKey('ai-correction'),
            icon: Icons.spellcheck,
            title: l10n.aiCorrectionTitle,
            body: l10n.aiCorrectionBody,
            onTap: () => AiCorrectionScreen.open(context),
          ),
          const SizedBox(height: 12),
        ],
        if (ai.offers(AiFeature.conversation) &&
            conversationLevels.contains(levelCode)) ...[
          _Tile(
            key: const ValueKey('ai-partner'),
            icon: Icons.forum_outlined,
            title: l10n.aiPartnerTitle,
            body: l10n.aiPartnerBody,
            onTap: () => AiPartnerScreen.open(context, levelCode),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String body;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      tone: CardTone.dark,
      onTap: onTap,
      child: Row(
        children: [
          IconBubble(icon: icon),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
                Text(
                  body,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

/// في «حسابي»: الميزات اللي وافق عليها الطالب، وكل وحدة تتطفى.
class AiConsentTile extends StatelessWidget {
  const AiConsentTile({super.key});

  @override
  Widget build(BuildContext context) {
    final ai = AccountScope.maybeOf(context)?.ai;
    if (ai == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return ListenableBuilder(
      listenable: ai,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: AppCard(
          key: const ValueKey('ai-consents'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CardTitle(icon: Icons.auto_awesome, title: l10n.aiSettingsTitle),
              const SizedBox(height: 6),
              if (ai.consents.isEmpty)
                Text(l10n.aiSettingsNone, style: textTheme.bodyMedium)
              else ...[
                Text(l10n.aiSettingsBody, style: textTheme.bodySmall),
                for (final f in ai.consents)
                  MergeSemantics(
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.aiFeature(f),
                            style: textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Switch(
                          key: ValueKey('ai-consent-switch-${f.name}'),
                          value: true,
                          onChanged: (on) => ai.setConsent(f, on),
                        ),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
