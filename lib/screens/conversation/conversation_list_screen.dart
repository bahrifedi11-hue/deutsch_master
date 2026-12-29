import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/conversation.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/daily_section.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';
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

/// مواضيع المحادثة في مستوى: موضوع جديد كل نهار، واللي كمل يتعاود.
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
    final topics = progress.conversationsFor(levelCode);
    final tasks = progress.dailyConversations(levelCode);
    final done = progress.conversationsDone(levelCode);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.l10n.conversationTitle(GermanText.isolate(levelCode)),
        ),
      ),
      body: JourneyBackdrop(
        levelCode: levelCode,
        child: ListView(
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
                  DailyRemaining(tasks, color: AppColors.onDark),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.conversationIntro,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.onDarkMuted,
                    ),
                  ),
                ],
              ),
            ),
            ...dailySections(
              context,
              tasks: tasks,
              tile: (topic, locked) => _TopicTile(
                topic: topic,
                levelCode: levelCode,
                progress: progress,
                locked: locked,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopicTile extends StatelessWidget {
  const _TopicTile({
    required this.topic,
    required this.levelCode,
    required this.progress,
    this.locked,
  });

  final ConversationTopic topic;
  final String levelCode;
  final ProgressController progress;

  /// علاش الموضوع مقفول، ولا null كان مفتوح.
  final String? locked;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final translated = progress.isTranslated(topic.id);
    final done = progress.isConversationDone(topic, levelCode);
    final open = translated && locked == null;
    final status =
        locked ??
        (!translated
            ? context.l10n.inTranslation
            : done
            ? context.l10n.conversationDone
            : null);

    return AppCard(
      key: ValueKey('topic-${topic.id}'),
      tone: open ? CardTone.white : CardTone.locked,
      onTap: locked != null
          ? null
          : () => ConversationScreen.open(context, topic, levelCode),
      child: Row(
        children: [
          // المكتمل ✓ أحمر، والباقي أيقونة الموضوع.
          IconBubble(
            icon: locked != null
                ? Icons.lock_outline
                : done
                ? Icons.check
                : conversationIcon(topic.id),
            background: !open
                ? AppColors.neutralGray
                : done
                ? AppColors.doneSoft
                : AppColors.red,
            foreground: !open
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
                      color: open ? AppColors.done : null,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),
          if (locked == null) const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
