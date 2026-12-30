import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/conversation.dart';
import '../../state/progress_controller.dart';
import '../../widgets/daily_section.dart';
import '../../widgets/german_text.dart';
import '../../widgets/skill_page.dart';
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
    final progress = ProgressScope.of(context);
    final topics = progress.conversationsFor(levelCode);
    final tasks = progress.dailyConversations(levelCode);
    final done = progress.conversationsDone(levelCode);

    return SkillListPage(
      title: context.l10n.conversationTitle(GermanText.isolate(levelCode)),
      levelCode: levelCode,
      icon: Icons.forum_outlined,
      summary: context.l10n.conversationDoneOf(
        done,
        context.l10n.countTopicsOblique(topics.length),
      ),
      summaryKey: const ValueKey('conversations-done'),
      value: topics.isEmpty ? 0 : done / topics.length,
      tasks: tasks,
      note: context.l10n.conversationIntro,
      children: dailySections(
        context,
        tasks: tasks,
        tile: (topic, locked) => _TopicTile(
          topic: topic,
          levelCode: levelCode,
          progress: progress,
          locked: locked,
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

    return SkillTile(
      key: ValueKey('topic-${topic.id}'),
      icon: conversationIcon(topic.id),
      titleGerman: topic.titleGerman,
      title: translated ? topic.title : null,
      status: status,
      open: open,
      locked: locked != null,
      done: done,
      onTap: locked != null
          ? null
          : () => ConversationScreen.open(context, topic, levelCode),
    );
  }
}
