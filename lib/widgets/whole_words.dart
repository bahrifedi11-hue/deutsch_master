import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// الكلمة ما تتقسمش على سطرين: كي أطول كلمة ما تكفيهاش البلاصة (شاشة
/// صغيرة، خط كبير، كلمة ألمانية طويلة)، النص يصغر حتى تدخل. وكي تكفي،
/// ما يتبدّل شي.
class WholeWords extends SingleChildRenderObjectWidget {
  const WholeWords({super.key, required Widget super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderWholeWords();
}

class _RenderWholeWords extends RenderProxyBox {
  double _scale = 1;

  /// قيود الطفل، وقدّاش يصغر.
  (BoxConstraints, double) _fit(BoxConstraints c) {
    final word = child!.getMinIntrinsicWidth(double.infinity);
    if (!c.hasBoundedWidth || c.maxWidth <= 0 || word <= c.maxWidth) {
      return (c, 1);
    }
    final scale = c.maxWidth / word;
    return (c / scale, scale);
  }

  @override
  double computeMinIntrinsicHeight(double width) => _heightAt(width);

  @override
  double computeMaxIntrinsicHeight(double width) => _heightAt(width);

  double _heightAt(double width) {
    if (child == null) return 0;
    final (inner, scale) = _fit(BoxConstraints(maxWidth: width));
    return child!.getMaxIntrinsicHeight(inner.maxWidth) * scale;
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    if (child == null) return constraints.smallest;
    final (inner, scale) = _fit(constraints);
    return constraints.constrain(child!.getDryLayout(inner) * scale);
  }

  @override
  double? computeDryBaseline(BoxConstraints constraints, TextBaseline b) {
    if (child == null) return null;
    final (inner, scale) = _fit(constraints);
    final line = child!.getDryBaseline(inner, b);
    return line == null ? null : line * scale;
  }

  @override
  double? computeDistanceToActualBaseline(TextBaseline baseline) {
    final line = child?.getDistanceToActualBaseline(baseline);
    return line == null ? null : line * _scale;
  }

  @override
  void performLayout() {
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    final (inner, scale) = _fit(constraints);
    _scale = scale;
    child!.layout(inner, parentUsesSize: true);
    size = constraints.constrain(child!.size * scale);
  }

  Matrix4 get _transform => Matrix4.diagonal3Values(_scale, _scale, 1);

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_scale == 1) {
      layer = null;
      super.paint(context, offset);
    } else {
      layer = context.pushTransform(
        needsCompositing,
        offset,
        _transform,
        super.paint,
        oldLayer: layer as TransformLayer?,
      );
    }
  }

  @override
  void applyPaintTransform(RenderObject child, Matrix4 transform) {
    if (_scale != 1) transform.multiply(_transform);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      result.addWithPaintTransform(
        transform: _transform,
        position: position,
        hitTest: (result, position) =>
            super.hitTestChildren(result, position: position),
      );
}
