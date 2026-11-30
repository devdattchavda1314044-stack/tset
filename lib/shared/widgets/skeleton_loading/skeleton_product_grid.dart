import 'package:flutter/material.dart';

import 'skeleton_product_card.dart';

/// Placeholder grid matching the product listing grids used across the app.
class SkeletonProductGrid extends StatelessWidget {
  const SkeletonProductGrid({
    super.key,
    this.count = 6,
    this.crossAxisCount = 2,
    this.scale = 1.0,
    this.cardWidth = 171.0,
    this.spacing = 12.0,
    this.childAspectRatio = 0.485,
    this.showRating = true,
    this.showAddButton = true,
  });

  final int count;
  final int crossAxisCount;
  final double scale;
  final double cardWidth;
  final double spacing;
  final double childAspectRatio;
  final bool showRating;
  final bool showAddButton;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: crossAxisCount,
      childAspectRatio: childAspectRatio,
      shrinkWrap: true,
      primary: false,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: spacing * scale,
      mainAxisSpacing: spacing * scale,
      children: List<Widget>.generate(
        count,
        (int index) => SkeletonProductCard(
          scale: scale,
          width: cardWidth,
          showRating: showRating,
          showAddButton: showAddButton,
        ),
      ),
    );
  }
}
