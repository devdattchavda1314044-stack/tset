import 'package:flutter/material.dart';

import 'skeleton_box.dart';
import 'skeleton_tokens.dart';

/// Asset image whose placeholder is an independent skeleton, swapped out the
/// moment the first decoded frame is available.
class SkeletonImage extends StatelessWidget {
  const SkeletonImage({
    super.key,
    required this.asset,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = const BorderRadius.all(
      Radius.circular(SkeletonTokens.radiusSmall),
    ),
    this.package,
  });

  final String asset;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius borderRadius;
  final String? package;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      width: width,
      height: height,
      fit: fit,
      package: package,
      frameBuilder: (
        BuildContext context,
        Widget child,
        int? frame,
        bool wasSynchronouslyLoaded,
      ) {
        if (wasSynchronouslyLoaded || frame != null) return child;
        return SkeletonBox(
          width: width,
          height: height,
          borderRadius: borderRadius,
        );
      },
    );
  }
}
