import 'package:flutter/material.dart';

import 'skeleton_box.dart';
import 'skeleton_tokens.dart';

/// Circular placeholder for avatars, story rings and round icons.
class SkeletonCircle extends StatelessWidget {
  const SkeletonCircle({
    super.key,
    required this.size,
    this.color,
    this.highlightColor,
  });

  final double size;
  final Color? color;
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    return SkeletonBox(
      width: size,
      height: size,
      color: color,
      highlightColor: highlightColor,
      borderRadius: const BorderRadius.all(
        Radius.circular(SkeletonTokens.radiusCircle),
      ),
    );
  }
}
