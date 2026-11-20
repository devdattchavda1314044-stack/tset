import 'package:flutter/material.dart';

import '../models/product_list_item.dart';
import 'product_card/product_list_card.dart';

class GiftPackProductGrid extends StatelessWidget {
  final List<ProductListItem> products;
  final double scale;
  final void Function(int index)? onCardTap;
  final void Function(int index)? onWishlistTap;
  final void Function(int index)? onAddTap;

  const GiftPackProductGrid({
    super.key,
    required this.products,
    required this.scale,
    this.onCardTap,
    this.onWishlistTap,
    this.onAddTap,
  });

  static const double _figmaLeftPadding = 18.0;
  static const double _figmaRightPadding = 11.0;
  static const double _figmaColumnGap = 12.0;
  static const double _figmaRowGap = 8.0;

  @override
  Widget build(BuildContext context) {
    final int rowCount = (products.length / 3).ceil();

    return Padding(
      padding: EdgeInsets.only(
        left: _figmaLeftPadding * scale,
        right: _figmaRightPadding * scale,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int row = 0; row < rowCount; row++) ...[
            if (row > 0) SizedBox(height: _figmaRowGap * scale),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int col = 0; col < 3; col++) ...[
                  if (col > 0) SizedBox(width: _figmaColumnGap * scale),
                  if (row * 3 + col < products.length)
                    ProductListCard(
                      product: products[row * 3 + col],
                      scale: scale,
                      onTap: () => onCardTap?.call(row * 3 + col),
                      onWishlistTap: () => onWishlistTap?.call(row * 3 + col),
                      onAddTap: () => onAddTap?.call(row * 3 + col),
                    ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}
