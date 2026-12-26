import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../models/reminder_plan.dart';

/// يجدول التذكيرات على الهاتف.
abstract class ReminderScheduler {
  /// يلغي التذكيرات القديمة ويجدول [reminders] في [channel] (اسم القناة
  /// في إعدادات Android، بلغة الشرح). ما يطلبش الإذن.
  Future<void> schedule(
    List<PlannedReminder> reminders,
    ReminderChannel channel,
  );

  /// الإشعارات مسموحة على الهاتف؟ ما يطلب شي.
  Future<bool> isAllowed();

  /// يطلب إذن الإشعارات، ويرجّع الجواب. يتنادى كان كي يوافق الطالب في
  /// التطبيق (اقتراح الرئيسية، «حسابي»).
  Future<bool> requestPermission();

  /// يحلّ إشعارات التطبيق في إعدادات الهاتف.
  Future<void> openSettings();
}

/// ما يجدول شي (التستات، والمنصّات اللي ما فيهاش إشعارات).
class NoReminders implements ReminderScheduler {
  /// آخر قائمة (للتستات).
  List<PlannedReminder> last = const [];

  /// الإذن على الهاتف، وجواب الطالب كي يتسأل (للتستات).
  bool allowed = true;
  bool grants = true;

  /// قدّاش مرّة تطلب الإذن، وتحلّت الإعدادات (للتستات).
  int permissionRequests = 0;
  int settingsOpened = 0;

  /// آخر قناة (للتستات).
  ReminderChannel? lastChannel;

  @override
  Future<void> schedule(
    List<PlannedReminder> reminders,
    ReminderChannel channel,
  ) async {
    last = reminders;
    lastChannel = channel;
  }

  @override
  Future<bool> isAllowed() async => allowed;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    return allowed = allowed || grants;
  }

  @override
  Future<void> openSettings() async => settingsOpened++;
}

/// إشعارات محلية بـ`flutter_local_notifications`. الأوقات مطلقة (تتعاود
/// الجدولة كي يتعلّم الطالب ولا يحلّ التطبيق)، فما يلزمش التوقيت المحلي.
class LocalReminders implements ReminderScheduler {
  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  /// معرّف القناة في Android: ما يتبدّلش (الاسم يتبدّل مع اللغة).
  static const _channelId = 'daily_reminders';

  static NotificationDetails _details(ReminderChannel channel) =>
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          channel.name,
          channelDescription: channel.description,
          importance: Importance.defaultImportance,
        ),
        iOS: const DarwinNotificationDetails(),
      );

  Future<void> _init() async {
    if (_ready) return;
    tzdata.initializeTimeZones();
    // الإذن ما يتطلبش وقت التهيئة (حتى في iOS): شوف [requestPermission].
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _ready = true;
  }

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation();

  IOSFlutterLocalNotificationsPlugin? get _ios =>
      _plugin.resolvePlatformSpecificImplementation();

  @override
  Future<bool> isAllowed() async {
    try {
      await _init();
      return await _android?.areNotificationsEnabled() ??
          (await _ios?.checkPermissions())?.isEnabled ??
          false;
    } on Object catch (e) {
      debugPrint('إذن الإشعارات: $e');
      return false;
    }
  }

  @override
  Future<bool> requestPermission() async {
    try {
      await _init();
      return await _android?.requestNotificationsPermission() ??
          await _ios?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          false;
    } on Object catch (e) {
      debugPrint('إذن الإشعارات: $e');
      return false;
    }
  }

  @override
  Future<void> openSettings() async {
    try {
      await _init();
      await _android?.openAppNotificationSettings();
      await _ios?.openAppNotificationSettings();
    } on Object catch (e) {
      debugPrint('إعدادات الإشعارات: $e');
    }
  }

  /// الجدولة وحدة وراء وحدة: زوز في نفس الوقت (تبديل ومن بعدو نشاط) ينجمو
  /// يخلّيو تذكير قديم بعد ما تلغى.
  Future<void> _queue = Future.value();

  @override
  Future<void> schedule(
    List<PlannedReminder> reminders,
    ReminderChannel channel,
  ) => _queue = _queue.then((_) => _schedule(reminders, channel));

  Future<void> _schedule(
    List<PlannedReminder> reminders,
    ReminderChannel channel,
  ) async {
    try {
      await _init();
      await _plugin.cancelAll();
      for (final r in reminders) {
        await _plugin.zonedSchedule(
          id: r.id,
          scheduledDate: tz.TZDateTime.from(r.at, tz.UTC),
          notificationDetails: _details(channel),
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
