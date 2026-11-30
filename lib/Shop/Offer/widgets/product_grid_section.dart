import 'package:flutter/material.dart';

import '../models/offer_product.dart';
import 'offer_product_card.dart';

class ProductGridSection extends StatelessWidget {
  const ProductGridSection({
    super.key,
    this.products = OfferProduct.catalog,
    this.onProductTap,
    this.onAddTap,
    this.onWishlistTap,
  });

  final List<OfferProduct> products;
  final void Function(OfferProduct product)? onProductTap;
  final void Function(OfferProduct product)? onAddTap;
  final void Function(OfferProduct product)? onWishlistTap;

  static const double referenceWidth = 1080.0;

  @override
  Widget build(BuildContext context) {
    final double scale = MediaQuery.sizeOf(context).width / referenceWidth;
    final double gridWidth = 843.6299 * scale;
    final List<OfferProduct> firstRow = products.take(2).toList();
    final List<OfferProduct> secondRow = products.skip(2).take(2).toList();
    return SizedBox(
      width: gridWidth,
      child: Padding(
        padding: EdgeInsets.only(
          left: 32.669 * scale,
          right: 19.22 * scale,
          top: 44.2 * scale,
          bottom: 34.59 * scale,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _buildRow(firstRow, scale, 951.2455),
            SizedBox(height: 44.2 * scale),
            _buildRow(secondRow, scale, 864.7687),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(List<OfferProduct> row, double scale, double rowHeight) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (int index = 0; index < row.length; index++) ...<Widget>[
          SizedBox(
            width: 384.3416 * scale,
            child: OfferProductCard(
              scaleOverride: scale,
              product: row[index],
              onProductTap: () => onProductTap?.call(row[index]),
              onAddTap: () => onAddTap?.call(row[index]),
              onWishlistTap: () => onWishlistTap?.call(row[index]),
            ),
          ),
          if (index < row.length - 1) SizedBox(width: 21.1388 * scale),
        ],
      ],
    );
  }
}
