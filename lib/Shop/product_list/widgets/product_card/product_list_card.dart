import 'package:flutter/material.dart';

import '../../models/product_list_item.dart';
import 'product_card_details.dart';
import 'product_card_media.dart';
import 'product_card_pricing.dart';

class ProductListCard extends StatelessWidget {
  final ProductListItem product;
  final double scale;
  final VoidCallback? onTap;
  final VoidCallback? onWishlistTap;
  final VoidCallback? onAddTap;

  const ProductListCard({
    super.key,
    required this.product,
    required this.scale,
    this.onTap,
    this.onWishlistTap,
    this.onAddTap,
  });

  static const double _cardWidth = 171.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: _cardWidth * scale,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ProductCardMedia(
              product: product,
              scale: scale,
              onWishlistTap: onWishlistTap,
              onAddTap: onAddTap,
            ),
            SizedBox(height: 8 * scale),
            ProductCardPricing(
              product: product,
              scale: scale,
            ),
            SizedBox(height: 6 * scale),
            ProductCardDetails(
              product: product,
              scale: scale,
            ),
          ],
        ),
      ),
    );
  }
}
