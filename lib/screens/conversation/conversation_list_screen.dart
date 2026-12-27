import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/conversation.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../subscription/plus_gate.dart';
import 'conversation_screen.dart';

/// أيقونة كل موضوع، حسب المعرّف.
IconData conversationIcon(String topicId) => switch (topicId) {
  'conv-introductions' => Icons.waving_hand_outlined,
  'conv-family' => Icons.family_restroom,
  'conv-work' => Icons.work_outline,
  'conv-shopping' => Icons.shopping_bag_outlined,
  'conv-restaurant' => Icons.restaurant,
  'conv-doctor' => Icons.medical_services_outlined,
  'conv-travel' => Icons.flight_takeoff,
  'conv-housing' => Icons.home_outlined,
  'conv-appointments' => Icons.event_outlined,
  'conv-weather' => Icons.wb_sunny_outlined,
  'conv-hobbies' => Icons.sports_soccer,
  'conv-job-interview' => Icons.handshake_outlined,
  _ => Icons.forum_outlined,
};

/// مواضيع المحادثة في مستوى: الكل مفتوحة، بأيّ ترتيب.
class ConversationListScreen extends StatelessWidget {
  const ConversationListScreen({super.key, required this.levelCode});

  final String levelCode;

  static Future<void> open(BuildContext context, String levelCode) async {
    if (!ensurePlus(context, levelCode)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ConversationListScreen(levelCode: levelCode),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final topics = progress.conversations;
    final done = progress.conversationsDone(levelCode);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.l10n.conversationTitle(GermanText.isolate(levelCode)),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          8,
          20,
          24 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          AppCard(
            tone: CardTone.dark,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  context.l10n.conversationDoneOf(
                    done,
                    context.l10n.countTopicsOblique(topics.length),
                  ),
                  key: const ValueKey('conversations-done'),
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.rewardOnDark,
                  ),
                ),
                const SizedBox(height: 10),
                AppProgressBar(
                  value: topics.isEmpty ? 0 : done / topics.length,
                  onDark: true,
                ),
                const SizedBox(height: 10),
                Text(
                  context.l10n.conversationIntro,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.onDarkMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final topic in topics) ...[
            _TopicTile(topic: topic, levelCode: levelCode, progress: progress),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _TopicTile extends StatelessWidget {
  const _TopicTile({
    required this.topic,
    required this.levelCode,
    required this.progress,
  });

  final ConversationTopic topic;
  final String levelCode;
  final ProgressController progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final translated = progress.isTranslated(topic.id);
    final done = progress.isConversationDone(topic, levelCode);
    final status = !translated
        ? context.l10n.inTranslation
        : done
        ? context.l10n.conversationDone
        : null;

    return AppCard(
      key: ValueKey('topic-${topic.id}'),
      tone: translated ? CardTone.white : CardTone.locked,
      onTap: () => ConversationScreen.open(context, topic, levelCode),
      child: Row(
        children: [
          // المكتمل ✓ أحمر، والباقي أيقونة الموضوع.
          IconBubble(
            icon: done ? Icons.check : conversationIcon(topic.id),
            background: !translated
                ? AppColors.neutralGray
                : done
                ? AppColors.doneSoft
                : AppColors.red,
            foreground: !translated
                ? AppColors.locked
                : done
                ? AppColors.done
                : AppColors.white,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GermanText(topic.titleGerman, style: textTheme.titleMedium),
                if (translated) Text(topic.title, style: textTheme.bodyMedium),
                if (status != null)
                  Text(
                    status,
                    style: textTheme.bodySmall?.copyWith(
                      color: translated ? AppColors.done : null,
                      fontWeight: FontWeight.w700,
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
