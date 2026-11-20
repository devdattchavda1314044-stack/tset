import 'package:flutter/material.dart';

import 'category_icon.dart';
import 'category_label.dart';
import 'category_selection_indicator.dart';
import 'shopping_category.dart';

/// Single category column matching Figma Category frames under 98:42.
///
/// Layout: vertical, gap 3 px, counter-axis center.
/// Size: 46 x 48 px (fixed). clipsContent: false (label may overflow).
/// Icon 23x23, label Inter 10px white, optional selection indicator 37x3 at y:41.
class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.category,
    this.width = referenceWidth,
    this.height = referenceHeight,
    this.scale = 1.0,
    this.onTap,
  });

  final ShoppingCategory category;
  final double width;
  final double height;
  final double scale;
  final VoidCallback? onTap;

  static const double referenceWidth = 46.0;
  static const double referenceHeight = 48.0;
  static const double itemSpacing = 3.0;

  @override
  Widget build(BuildContext context) {
    final iconSize = CategoryIcon.referenceSize * scale;
    final fontSize = CategoryLabel.referenceFontSize * scale;
    final gap = itemSpacing * scale;
    final indicatorWidth = CategorySelectionIndicator.referenceWidth * scale;
    final indicatorHeight = CategorySelectionIndicator.referenceHeight * scale;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: width,
        height: height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CategoryIcon(assetPath: category.iconAsset, size: iconSize),
            SizedBox(height: gap),
            CategoryLabel(
              text: category.label,
              isSelected: category.isSelected,
              fontSize: fontSize,
            ),
            if (category.isSelected) ...[
              SizedBox(height: gap),
              CategorySelectionIndicator(
                width: indicatorWidth,
                height: indicatorHeight,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
