import 'package:flutter/material.dart';

import 'services_category_icon.dart';
import 'services_category_label.dart';
import 'services_category_selection_indicator.dart';
import 'services_shopping_category.dart';

/// Single category column matching the Shop Category header.
///
/// Layout: vertical, 3 px gap, counter-axis centre.
/// Size: 46 x 48 px (fixed). Icon 23 x 23, label Inter 10 px white, optional
/// selection indicator 37 x 3 at y:41.
class ServicesCategoryItem extends StatelessWidget {
  const ServicesCategoryItem({
    super.key,
    required this.category,
    this.width = referenceWidth,
    this.height = referenceHeight,
    this.scale = 1.0,
    this.onTap,
  });

  final ServicesShoppingCategory category;
  final double width;
  final double height;
  final double scale;
  final VoidCallback? onTap;

  static const double referenceWidth = 46.0;
  static const double referenceHeight = 48.0;
  static const double itemSpacing = 3.0;

  @override
  Widget build(BuildContext context) {
    final iconSize = ServicesCategoryIcon.referenceSize * scale;
    final fontSize = ServicesCategoryLabel.referenceFontSize * scale;
    final gap = itemSpacing * scale;
    final indicatorWidth =
        ServicesCategorySelectionIndicator.referenceWidth * scale;
    final indicatorHeight =
        ServicesCategorySelectionIndicator.referenceHeight * scale;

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
            ServicesCategoryIcon(assetPath: category.iconAsset, size: iconSize),
            SizedBox(height: gap),
            ServicesCategoryLabel(
              text: category.label,
              isSelected: category.isSelected,
              fontSize: fontSize,
            ),
            if (category.isSelected) ...[
              SizedBox(height: gap),
              ServicesCategorySelectionIndicator(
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
