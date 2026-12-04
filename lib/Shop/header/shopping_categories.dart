import 'package:flutter/material.dart';

import 'category_item.dart';
import 'shopping_category.dart';

/// Horizontal shopping category navigation matching Figma node 98:42.
///
/// Inspected Figma Properties:
/// - Node ID: 98:42 "Shopping categories"
/// - Reference Dimensions: 390 x 48 px (fixed / fixed)
/// - Position in Header (98:4): x: 5 px, y: 169 px (absolute)
/// - Layout: Horizontal Row, SPACE_BETWEEN
/// - Clip: true
/// - No fill, border, radius, or effects
/// - Categories (exact order):
///   1. All (selected, Bold + indicator)
///   2. Party
///   3. Electronics
///   4. Beauty
///   5. Gifting
///   6. Decor
/// - Each Category: 46 x 48, vertical gap 3, icon 23x23
class ShoppingCategories extends StatelessWidget {
  const ShoppingCategories({
    super.key,
    this.categories = kShoppingCategories,
    this.height = referenceHeight,
    this.scale = 1.0,
    this.onCategoryTap,
  });

  final List<ShoppingCategory> categories;
  final double height;
  final double scale;
  /// Reports the tapped category's [ShoppingCategory.key].
  final void Function(String categoryKey)? onCategoryTap;

  static const double referenceWidth = 390.0;
  static const double referenceHeight = 48.0;
  static const double horizontalInset = 5.0;
  static const double top = 169.0;

  @override
  Widget build(BuildContext context) {
    final itemWidth = CategoryItem.referenceWidth * scale;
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
              CategoryItem(
                category: category,
                width: itemWidth,
                height: itemHeight,
                scale: scale,
                onTap: onCategoryTap != null
                    ? () => onCategoryTap!(category.key)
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
    final gap = (gapBetweenStarts - CategoryItem.referenceWidth) * scale;
    final result = <Widget>[items.first];
    for (var i = 1; i < items.length; i++) {
      result.add(SizedBox(width: gap));
      result.add(items[i]);
    }
    return result;
  }
}
