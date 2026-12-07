import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../models/motivation.dart';

/// يجدول التذكيرات على الهاتف.
abstract class ReminderScheduler {
  /// يلغي التذكيرات القديمة ويجدول [reminders].
  Future<void> schedule(List<PlannedReminder> reminders);
}

/// ما يجدول شي (التستات، والمنصّات اللي ما فيهاش إشعارات).
class NoReminders implements ReminderScheduler {
  /// آخر قائمة (للتستات).
  List<PlannedReminder> last = const [];

  @override
  Future<void> schedule(List<PlannedReminder> reminders) async {
    last = reminders;
  }
}

/// إشعارات محلية بـ`flutter_local_notifications`. الأوقات مطلقة (تتعاود
/// الجدولة كي يتعلّم الطالب ولا يحلّ التطبيق)، فما يلزمش التوقيت المحلي.
class LocalReminders implements ReminderScheduler {
  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'daily_reminders',
      'تذكيرات الدراسة',
      channelDescription: 'تذكير في وقت الدراسة وحين تقترب السلسلة من الانقطاع',
      importance: Importance.defaultImportance,
    ),
    iOS: DarwinNotificationDetails(),
  );

  Future<void> _init() async {
    if (_ready) return;
    tzdata.initializeTimeZones();
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    _ready = true;
  }

  @override
  Future<void> schedule(List<PlannedReminder> reminders) async {
    try {
      await _init();
      await _plugin.cancelAll();
      for (final r in reminders) {
        await _plugin.zonedSchedule(
          id: r.id,
          scheduledDate: tz.TZDateTime.from(r.at, tz.UTC),
          notificationDetails: _details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          title: r.title,
          body: r.body,
        );
      }
    } on Object catch (e) {
      // الإشعارات ما خدمتش (إذن مرفوض، منصّة…): التطبيق يكمّل بلاها.
      debugPrint('التذكيرات: $e');
    }
  }
}
