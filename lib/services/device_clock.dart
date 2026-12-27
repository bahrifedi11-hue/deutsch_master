import 'package:flutter/services.dart';

/// وقت ما يتبدّلش مع ساعة الهاتف (Android، `MainActivity.kt`).
class DeviceTime {
  const DeviceTime({this.network, required this.elapsed, required this.boot});

  /// وقت الشبكة اللي يعرفو النظام (Android 13+)، ولا null.
  final DateTime? network;

  /// من آخر تشغيل للهاتف، حتى وهو نايم.
  final Duration elapsed;

  /// رقم آخر تشغيل: [elapsed] تبدا من الصفر مع كل واحد.
  final int boot;
}

abstract interface class DeviceClock {
  /// null كان المنصّة ما تعطيهش (iOS توّا، التستات).
  Future<DeviceTime?> read();
}

class PlatformDeviceClock implements DeviceClock {
  const PlatformDeviceClock();

  static const _channel = MethodChannel('deutsch_master/clock');

  @override
  Future<DeviceTime?> read() async {
    try {
      final time = await _channel.invokeMapMethod<String, Object?>('now');
      if (time == null) return null;
      final network = time['network'] as int?;
      return DeviceTime(
        network: network == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(network),
        elapsed: Duration(milliseconds: time['elapsed']! as int),
        boot: time['boot']! as int,
      );
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }
}

/// آخر وقت معروف: ساعة الهاتف و[DeviceTime.elapsed] في نفس اللحظة.
class ClockAnchor {
  const ClockAnchor({
    required this.wall,
    required this.elapsed,
    required this.boot,
  });

  static ClockAnchor? tryParse(String? text) {
    final parts = (text ?? '').split('|').map(int.tryParse).toList();
    if (parts case [final wall?, final elapsed?, final boot?]) {
      return ClockAnchor(
        wall: DateTime.fromMillisecondsSinceEpoch(wall),
        elapsed: Duration(milliseconds: elapsed),
        boot: boot,
      );
    }
    return null;
  }

  final DateTime wall;
  final Duration elapsed;
  final int boot;

  @override
  String toString() =>
      '${wall.millisecondsSinceEpoch}|${elapsed.inMilliseconds}|$boot';
}

/// تصحيح ساعات صغيرة موش غش.
const _tolerance = Duration(minutes: 10);

/// قدّاش الساعة [wall] مقدّمة على الوقت الحقيقي (0 كان ما نعرفوش، ولا هي
/// موخّرة: التوخير ما يفتح شي). الوقت الحقيقي من الشبكة، وإلا من [anchor]
/// كان الهاتف ما تعاودش يشعل من وقتها.
Duration clockAhead(DateTime wall, DeviceTime device, ClockAnchor? anchor) {
  final real =
      device.network ??
      (anchor != null &&
              anchor.boot == device.boot &&
              device.elapsed >= anchor.elapsed
          ? anchor.wall.add(device.elapsed - anchor.elapsed)
          : null);
  if (real == null) return Duration.zero;
  final ahead = wall.difference(real);
  return ahead > _tolerance ? ahead : Duration.zero;
}
