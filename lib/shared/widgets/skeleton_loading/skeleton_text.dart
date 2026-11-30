import 'package:flutter/material.dart';

import 'skeleton_box.dart';
import 'skeleton_tokens.dart';

/// A text-line placeholder whose height tracks the real font size.
class SkeletonText extends StatelessWidget {
  const SkeletonText({
    super.key,
    required this.width,
    this.fontSize = 14.0,
    this.height,
    this.borderRadius = const BorderRadius.all(
      Radius.circular(SkeletonTokens.radiusSmall),
    ),
    this.color,
    this.highlightColor,
  });

  final double width;
  final double fontSize;
  final double? height;
  final BorderRadius borderRadius;
  final Color? color;
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    return SkeletonBox(
      width: width,
      height: height ?? fontSize * 0.82,
      borderRadius: borderRadius,
      color: color,
      highlightColor: highlightColor,
    );
  }
}
