import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../state/progress_controller.dart';

/// أصوات قصيرة للمكافآت، يولّدها الهاتف (بلا ملفات). مطفية من الأصل، وتتشعل
/// من «حسابي».
enum Sfx { reward, win }

const _channel = MethodChannel('deutsch_master/sfx');

/// ما يستنّى حتى حاجة، وكان الهاتف ما يعرفش يعمل الصوت، يسكت.
void playSfx(BuildContext context, Sfx sfx) {
  if (!ProgressScope.of(context).soundsEnabled) return;
  unawaited(
    _channel
        .invokeMethod<void>('play', sfx.name)
        .catchError((Object _) {}, test: (e) => e is Exception),
  );
}
