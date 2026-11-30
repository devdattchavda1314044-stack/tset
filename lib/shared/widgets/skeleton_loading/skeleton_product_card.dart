import 'package:flutter/material.dart';

import 'skeleton_box.dart';
import 'skeleton_text.dart';
import 'skeleton_tokens.dart';

/// Product-card placeholder matching the shop product grid card geometry.
class SkeletonProductCard extends StatelessWidget {
  const SkeletonProductCard({
    super.key,
    this.scale = 1.0,
    this.width = 171.0,
    this.showRating = true,
    this.showAddButton = true,
  });

  final double scale;
  final double width;
  final bool showRating;
  final bool showAddButton;

  @override
  Widget build(BuildContext context) {
    const double mediaHeight = 242.0;
    final double w = width * scale;

    return SizedBox(
      width: w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SkeletonBox(
            width: w,
            height: mediaHeight * scale,
            borderRadius: BorderRadius.circular(12.0 * scale),
          ),
          SizedBox(height: 8.0 * scale),
          SkeletonText(width: w * 0.62, fontSize: 15.0 * scale),
          SizedBox(height: 6.0 * scale),
          SkeletonText(width: w * 0.92, fontSize: 12.0 * scale),
          SizedBox(height: 4.0 * scale),
          SkeletonText(width: w * 0.74, fontSize: 12.0 * scale),
          if (showRating) ...<Widget>[
            SizedBox(height: 6.0 * scale),
            SkeletonBox(
              width: 46.0 * scale,
              height: 12.0 * scale,
              borderRadius: BorderRadius.circular(SkeletonTokens.radiusSmall),
            ),
          ],
          if (showAddButton) ...<Widget>[
            SizedBox(height: 8.0 * scale),
            SkeletonBox(
              width: 72.0 * scale,
              height: 28.0 * scale,
              borderRadius: BorderRadius.circular(6.0 * scale),
            ),
          ],
        ],
      ),
    );
  }
}
