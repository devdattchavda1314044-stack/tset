import 'package:flutter/material.dart';

import '../../models/product_list_item.dart';

class ProductCardPricing extends StatelessWidget {
  final ProductListItem product;
  final double scale;

  const ProductCardPricing({
    super.key,
    required this.product,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Unit price (if present, e.g. "₹160/100 g")
        if (product.unitPrice != null) ...[
          Text(
            product.unitPrice!,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 13 * scale,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF566176),
              height: 1.2,
            ),
          ),
          SizedBox(height: 2 * scale),
        ],

        // Sale price and MRP row
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8 * scale,
          children: [
            Text(
              product.salePrice,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 25 * scale,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF343434),
                height: 1.1,
              ),
            ),
            if (product.mrp != null)
              Text(
                product.mrp!,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12 * scale,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF566176),
                  decoration: TextDecoration.lineThrough,
                  decorationColor: const Color(0xFF566176),
                ),
              ),
          ],
        ),

        // Discount label (if present)
        if (product.discount != null) ...[
          SizedBox(height: 2 * scale),
          product.discount == 'Price Drop'
              ? Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 4 * scale,
                    vertical: 1 * scale,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3C4), // soft yellow background for price drop
                    borderRadius: BorderRadius.circular(3 * scale),
                  ),
                  child: Text(
                    'Price Drop',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12 * scale,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1465F6),
                    ),
                  ),
                )
              : Text(
                  product.discount!,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13 * scale,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1465F6),
                    height: 1.3,
                  ),
                ),
        ],
      ],
    );
  }
}
