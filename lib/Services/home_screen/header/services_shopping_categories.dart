import 'package:flutter/material.dart';

import 'services_category_item.dart';
import 'services_shopping_category.dart';

/// Horizontal category navigation matching the Shop Category header.
///
/// Mirrors Figma node 98:42: 390 x 48 px reference area, 46 px item width,
/// 68.8 px item starts, horizontal scrolling when the width is insufficient.
/// The Services home header hides this navigation exactly like the Shop
/// Category screen, but the implementation remains available and independent.
class ServicesShoppingCategories extends StatelessWidget {
  const ServicesShoppingCategories({
    super.key,
    this.categories = kServicesShoppingCategories,
    this.height = referenceHeight,
    this.scale = 1.0,
    this.onCategoryTap,
  });

  final List<ServicesShoppingCategory> categories;
  final double height;
  final double scale;
  final void Function(String categoryLabel)? onCategoryTap;

  static const double referenceWidth = 390.0;
  static const double referenceHeight = 48.0;
  static const double horizontalInset = 5.0;
  static const double top = 169.0;

  @override
  Widget build(BuildContext context) {
    final itemWidth = ServicesCategoryItem.referenceWidth * scale;
    final itemHeight = height;

    return SizedBox(
      height: height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final availableWidth = constraints.maxWidth;
          final totalItemsWidth = itemWidth * categories.length;
          final needsScroll = availableWidth < totalItemsWidth;

          final children = [
            for (final category in categories)
              ServicesCategoryItem(
                category: category,
                width: itemWidth,
                height: itemHeight,
                scale: scale,
                onTap: onCategoryTap != null
                    ? () => onCategoryTap!(category.label)
                    : null,
              ),
          ];

          if (needsScroll) {
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _withGaps(children, scale),
              ),
            );
          }

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          );
        },
      ),
    );
  }

  List<Widget> _withGaps(List<Widget> items, double scale) {
    if (items.isEmpty) return items;
    const gapBetweenStarts = 68.8;
    final gap = (gapBetweenStarts - ServicesCategoryItem.referenceWidth) * scale;
    final result = <Widget>[items.first];
    for (var i = 1; i < items.length; i++) {
      result.add(SizedBox(width: gap));
      result.add(items[i]);
    }
    return result;
  }
}
