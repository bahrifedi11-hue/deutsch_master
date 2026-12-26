import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/reminder_plan.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../onboarding/onboarding_screen.dart';

/// في «حسابي»: تشغيل الإشعارات وإطفاؤها، نوع التذكيرات، والوقت. الإذن
/// يتطلب كي يشغّلها الطالب بيدو.
class NotificationsTile extends StatefulWidget {
  const NotificationsTile({super.key});

  @override
  State<NotificationsTile> createState() => _NotificationsTileState();
}

class _NotificationsTileState extends State<NotificationsTile> {
  /// طلبنا الإذن وما جاش (Android ما يعاودش يسأل بعد رفضين): الحلّ في
  /// إعدادات الهاتف.
  bool _refused = false;

  Future<void> _allow(ProgressController progress) async {
    final allowed = await progress.requestReminderPermission();
    if (mounted) setState(() => _refused = !allowed);
  }

  Future<void> _setEnabled(ProgressController progress, bool on) async {
    await progress.setReminderSettings(
      progress.reminderSettings.copyWith(enabled: on),
    );
    if (on && !progress.remindersAllowed) await _allow(progress);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final settings = progress.reminderSettings;
    final plan = progress.studyPlan;
    final allowed = progress.remindersAllowed;
    final on = settings.enabled && allowed;
    String isolate(String time) => '\u2066$time\u2069';

    Widget toggle(
      String key,
      String label,
      bool value,
      ValueChanged<bool>? onChanged, {
      TextStyle? style,
    }) => MergeSemantics(
      child: Row(
        children: [
          Expanded(child: Text(label, style: style ?? textTheme.bodyMedium)),
          const SizedBox(width: 8),
          Switch(key: ValueKey(key), value: value, onChanged: onChanged),
        ],
      ),
    );

    return AppCard(
      key: const ValueKey('notifications-tile'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(
            icon: Icons.notifications_outlined,
            title: l10n.notificationsTitle,
          ),
          const SizedBox(height: 6),
          if (plan == null)
            Text(l10n.notificationsNoPlan, style: textTheme.bodyMedium)
          else ...[
            toggle(
              'notifications-enabled',
              l10n.notificationsEnable,
              on,
              (v) => unawaited(_setEnabled(progress, v)),
              style: textTheme.titleSmall,
            ),
            if (settings.enabled && !allowed) ...[
              Text(
                l10n.notificationsBlocked,
                key: const ValueKey('notifications-blocked'),
                style: textTheme.bodySmall?.copyWith(color: AppColors.wrong),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                key: const ValueKey('notifications-allow'),
                onPressed: _refused
                    ? progress.reminders.openSettings
                    : () => _allow(progress),
                child: Text(
                  _refused
                      ? l10n.notificationsOpenSettings
                      : l10n.notificationsAllow,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
            if (on) ...[
              toggle(
                'notifications-study',
                l10n.notificationsStudy,
                settings.study,
                (v) =>
                    progress.setReminderSettings(settings.copyWith(study: v)),
              ),
              toggle(
                'notifications-streak',
                l10n.notificationsStreak,
                settings.streak,
                (v) =>
                    progress.setReminderSettings(settings.copyWith(streak: v)),
              ),
              if (settings.study && reminderTimeLabel(plan) != plan.timeLabel)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    l10n.notificationsShifted(
                      isolate(plan.timeLabel),
                      isolate(reminderTimeLabel(plan)),
                    ),
                    key: const ValueKey('notifications-shifted'),
                    style: textTheme.bodySmall,
                  ),
                ),
              Text(l10n.notificationsLimits, style: textTheme.bodySmall),
            ],
          ],
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              key: const ValueKey('notifications-time'),
              onPressed: () =>
                  OnboardingScreen.edit(context, scheduleOnly: plan != null),
              icon: const Icon(Icons.schedule),
              label: Text(l10n.notificationsChangeTime),
            ),
          ),
        ],
      ),
    );
  }
}
