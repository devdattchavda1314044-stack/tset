import 'package:flutter/material.dart';

import '../product_list/data/gift_pack_products.dart';
import 'seller_product_grid_section.dart';
import 'seller_profile_common.dart';

class SellerProductsSection extends StatelessWidget {
  const SellerProductsSection({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
        child: Row(
          children: [
            sellerText('All products', 22, weight: FontWeight.w700),
            const Spacer(),
            sellerText(
              '${giftPackProducts.length} products',
              12,
              color: sellerMuted,
            ),
          ],
        ),
      ),
      SellerProductGridSection(products: giftPackProducts),
    ],
  );
}
