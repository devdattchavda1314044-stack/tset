import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'skeleton_shimmer.dart';
import 'skeleton_tokens.dart';

/// Lightweight shimmering placeholder.
///
/// Painting happens in a dedicated render object that listens to the shared
/// shimmer animation directly. Animation frames repaint only this leaf (it is
/// its own repaint boundary) and never rebuild the screen.
class SkeletonBox extends LeafRenderObjectWidget {
  const SkeletonBox({
    super.key,
    this.width,
    this.height,
    this.borderRadius = const BorderRadius.all(
      Radius.circular(SkeletonTokens.radiusSmall),
    ),
    this.color,
    this.highlightColor,
  });

  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final Color? color;
  final Color? highlightColor;

  @override
  RenderSkeletonBox createRenderObject(BuildContext context) {
    return RenderSkeletonBox(
      animation: SkeletonShimmer.of(context),
      width: width,
      height: height,
      borderRadius: borderRadius,
      baseColor: color ?? SkeletonTokens.baseOf(context),
      highlightColor: highlightColor ?? SkeletonTokens.highlightOf(context),
    );
  }

  @override
  void updateRenderObject(BuildContext context, RenderSkeletonBox renderObject) {
    renderObject
      ..animation = SkeletonShimmer.of(context)
      ..width = width
      ..height = height
      ..borderRadius = borderRadius
      ..baseColor = color ?? SkeletonTokens.baseOf(context)
      ..highlightColor = highlightColor ?? SkeletonTokens.highlightOf(context);
  }
}

class RenderSkeletonBox extends RenderBox {
  RenderSkeletonBox({
    required this._animation,
    required this._width,
    required this._height,
    required this._borderRadius,
    required this._baseColor,
    required this._highlightColor,
  }) {
    _basePaint.color = _baseColor;
  }

  @override
  bool get isRepaintBoundary => true;

  Animation<double> _animation;
  double? _width;
  double? _height;
  BorderRadius _borderRadius;
  Color _baseColor;
  Color _highlightColor;

  final Paint _basePaint = Paint();
  final Paint _shimmerPaint = Paint();

  Animation<double> get animation => _animation;
  set animation(Animation<double> value) {
    if (identical(_animation, value)) return;
    _animation.removeListener(markNeedsPaint);
    _animation = value;
    _animation.addListener(markNeedsPaint);
    markNeedsPaint();
  }

  double? get width => _width;
  set width(double? value) {
    if (_width == value) return;
    _width = value;
    markNeedsLayout();
  }

  double? get height => _height;
  set height(double? value) {
    if (_height == value) return;
    _height = value;
    markNeedsLayout();
  }

  BorderRadius get borderRadius => _borderRadius;
  set borderRadius(BorderRadius value) {
    if (_borderRadius == value) return;
    _borderRadius = value;
    markNeedsPaint();
  }

  Color get baseColor => _baseColor;
  set baseColor(Color value) {
    if (_baseColor == value) return;
    _baseColor = value;
    markNeedsPaint();
  }

  Color get highlightColor => _highlightColor;
  set highlightColor(Color value) {
    if (_highlightColor == value) return;
    _highlightColor = value;
    markNeedsPaint();
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _animation.addListener(markNeedsPaint);
  }

  @override
  void detach() {
    _animation.removeListener(markNeedsPaint);
    super.detach();
  }

  @override
  void performLayout() {
    final BoxConstraints c = constraints;
    final double w = _width ?? (c.hasBoundedWidth ? c.maxWidth : 0.0);
    final double h = _height ?? (c.hasBoundedHeight ? c.maxHeight : 0.0);
    size = c.constrain(Size(w, h));
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    // Skeletons are visual only — never steal taps from the real UI.
    return false;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final Rect rect = offset & size;
    if (rect.isEmpty) return;

    final RRect rrect = _borderRadius.toRRect(rect);
    final Canvas canvas = context.canvas;
    _basePaint.color = _baseColor;
    canvas.drawRRect(rrect, _basePaint);

    final double left = -1.2 + 3.0 * _animation.value;
    final Gradient gradient = LinearGradient(
      begin: Alignment(left, 0.0),
      end: Alignment(left + 0.9, 0.0),
      colors: <Color>[_baseColor, _highlightColor, _baseColor],
      stops: const <double>[0.0, 0.5, 1.0],
    );
    _shimmerPaint.shader = gradient.createShader(rect);
    canvas.drawRRect(rrect, _shimmerPaint);
  }
}
