import 'dart:ui' show Locale, TextDirection;

import 'package:flutter/foundation.dart' show visibleForTesting;

/// اللغات المفتوحة للطلبة. **فتح لغة = زيادتها هنا برك** (`french`،
/// `english`)؛ شنوّة يلزم قبل: `docs/translation_coverage.md`.
const openLanguages = {AppLanguage.arabic};

/// لغة الشرح: الواجهة والشرح بيها. الألماني (اللغة اللي يتعلّمها) ما
/// يتبدّلش. الاتجاه (RTL/LTR) يجي وحدو من [locale].
///
/// [code] يتحفظ (`settings.explanationLanguage`): ما يتبدّلش.
enum AppLanguage {
  arabic('ar', nativeName: 'العربية', comingSoon: 'قريباً', rtl: true),
  french('fr', nativeName: 'Français', comingSoon: 'Bientôt disponible'),
  english('en', nativeName: 'English', comingSoon: 'Coming soon');

  const AppLanguage(
    this.code, {
    required this.nativeName,
    required this.comingSoon,
    this.rtl = false,
  });

  /// رمز اللغة (ISO 639-1)، هو نفسو اسم ملف ARB (`app_<code>.arb`).
  final String code;

  /// اسم اللغة بلغتها («Français»)، باش الطالب يلقاها قبل ما يفهم الواجهة.
  final String nativeName;

  /// «قريباً» بلغتها، للغة اللي ترجمتها مازالت ما كملتش.
  final String comingSoon;

  /// مفتوحة: الطالب ينجم يختارها ([openLanguages]).
  bool get available => (openForTesting ?? openLanguages).contains(this);

  /// يعوّض [openLanguages] في تست واحد، باش التستات تتثبّت من الحالتين
  /// (مفتوحة ومقفولة) مهما كان القرار.
  @visibleForTesting
  static Set<AppLanguage>? openForTesting;

  /// تتكتب من اليمين لليسار.
  final bool rtl;

  /// اتجاه النص بها (للاسم بلغتو في قائمة اللغات). اتجاه الواجهة يجي من
  /// [locale] وحدو.
  TextDirection get direction => rtl ? TextDirection.rtl : TextDirection.ltr;

  Locale get locale => Locale(code);

  /// اللغات اللي ينجم يختارها الطالب.
  static List<AppLanguage> get selectable => [
    for (final l in values)
      if (l.available) l,
  ];

  /// اللغة المحفوظة [code]، ولا null كان موش معروفة.
  static AppLanguage? fromCode(String? code) {
    for (final l in values) {
      if (l.code == code) return l;
    }
    return null;
  }

  /// الاختيار الأوّل من لغات الهاتف: أوّل لغة متاحة منهم، وإلا العربية.
  static AppLanguage fromDevice(Iterable<Locale> locales) {
    for (final locale in locales) {
      final l = fromCode(locale.languageCode);
      if (l != null && l.available) return l;
    }
    return arabic;
  }
}
