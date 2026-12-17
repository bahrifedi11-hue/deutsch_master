/// نصوص الواجهة بلغة الشرح المختارة (gen-l10n، ملفات ARB في `lib/l10n/arb`).
///
/// - في الـwidgets: `context.l10n.someText`.
/// - من غير `BuildContext` (التذكيرات مثلاً): `lookupAppLocalizations(locale)`.
///
/// **ما تستعملش `AppLocalizations.localizationsDelegates`** ولا
/// `package:flutter_localizations` مباشرة: فيهم `GlobalMaterialLocalizations`
/// متاع الـSDK (المبني على `package:flutter/material.dart`)، وwidgets متاع
/// `material_ui` يلزمهم النسخة متاع `material_ui`. القائمة الصحيحة هي
/// [appLocalizationsDelegates].
library;

import 'package:material_ui/material_ui.dart';

import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';
export 'labels.dart';

/// الـdelegates متاع `MaterialApp`: نصوص التطبيق، ومن بعد Material وCupertino
/// والـWidgets (الاتجاه RTL/LTR يجي من هذي) من `material_ui`.
const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];

extension AppLocalizationsContext on BuildContext {
  /// نصوص الواجهة باللغة الحالية.
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// جملة من ARB فيها كلمة بخطّ عريض في بلاصة الـplaceholder: [message] ياخو
/// الكلمة ويرجّع الجملة (`l10n.readingPaused`). الجملة تقعد كاملة للمترجم.
TextSpan spanWithBold(String Function(String) message, String bold) {
  const marker = '\u{E000}';
  final [before, ...after] = message(marker).split(marker);
  return TextSpan(
    children: [
      TextSpan(text: before),
      TextSpan(
        text: bold,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      if (after.isNotEmpty) TextSpan(text: after.join(bold)),
    ],
  );
}
