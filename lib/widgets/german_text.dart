import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'whole_words.dart';

const _germanLocale = Locale('de');

// Unicode isolates: تعزل مقطع LTR داخل فقرة RTL باش الترقيم يقعد في بلاصتو.
final _lri = String.fromCharCode(0x2066); // LEFT-TO-RIGHT ISOLATE
final _pdi = String.fromCharCode(0x2069); // POP DIRECTIONAL ISOLATE

/// نص ألماني مستقل (كلمة ولا جملة). يتعرض ديما LTR، باش «Wie heißt du?»
/// ما تولّيش «?Wie heißt du» في واجهة عربية.
///
/// استعملو لأي نص ألماني بوحدو. للنص العربي اللي فيه كلمات ألمانية استعمل
/// [MixedText].
class GermanText extends StatelessWidget {
  const GermanText(
    String this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : span = null;

  const GermanText.rich(
    InlineSpan this.span, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : text = null;

  final String? text;
  final InlineSpan? span;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  /// يلفّ نص ألماني باش يتحطّ وسط جملة عربية في [Text] عادي.
  static String isolate(String german) => '$_lri$german$_pdi';

  @override
  Widget build(BuildContext context) {
    final text = span != null
        ? Text.rich(
            span!,
            style: style,
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: overflow,
            textDirection: TextDirection.ltr,
            locale: _germanLocale,
          )
        : Text(
            this.text!,
            style: style,
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: overflow,
            textDirection: TextDirection.ltr,
            locale: _germanLocale,
          );
    // سطر واحد برك: موش للكلمات اللي تتقسم.
    return maxLines == 1 ? text : WholeWords(child: text);
  }
}

/// اسم ألماني قصير (اسم قسم مثلاً) يقعد ديما في سطر واحد: كي ما يدخلش،
/// يصغر شوية عوض ما يتقسم («Grammatik &» في سطر و«Wortschatz» في سطر).
class OneLineGermanText extends StatelessWidget {
  const OneLineGermanText(
    this.text, {
    super.key,
    this.style,
    this.alignment = AlignmentDirectional.centerStart,
  });

  final String text;
  final TextStyle? style;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: alignment,
      child: GermanText(text, style: style, maxLines: 1),
    );
  }
}

/// نص عربي فيه كلمات ألمانية بين [[ و ]]، مثلاً:
/// `'لتسأل عن الاسم تقول [[Wie heißt du?]]'`.
///
/// المقاطع الألمانية تتعزل LTR وتتعرض بخط عريض وبلون مميّز.
class MixedText extends StatelessWidget {
  const MixedText(
    this.text, {
    super.key,
    this.style,
    this.germanStyle,
    this.textAlign,
  });

  final String text;
  final TextStyle? style;

  /// ستايل المقاطع الألمانية، يتزاد فوق [style].
  final TextStyle? germanStyle;
  final TextAlign? textAlign;

  static final _pattern = RegExp(r'\[\[(.+?)\]\]');

  /// النص بلا علامات [[ ]]، للمقارنة والـ semantics.
  static String plain(String text) =>
      text.replaceAllMapped(_pattern, (m) => m[1]!);

  @override
  Widget build(BuildContext context) {
    final spans = <InlineSpan>[];
    var last = 0;
    for (final m in _pattern.allMatches(text)) {
      if (m.start > last) {
        spans.add(TextSpan(text: text.substring(last, m.start)));
      }
      spans.add(
        TextSpan(
          text: GermanText.isolate(m[1]!),
          locale: _germanLocale,
          style:
              germanStyle ??
              const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
        ),
      );
      last = m.end;
    }
    if (last < text.length) spans.add(TextSpan(text: text.substring(last)));

    return WholeWords(
      child: Text.rich(
        TextSpan(children: spans),
        style: style,
        textAlign: textAlign,
        semanticsLabel: plain(text),
      ),
    );
  }
}
