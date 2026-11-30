import 'package:flutter/material.dart';

import '../product_list/data/gift_pack_products.dart';
import '../product_screen/similar_product.dart';
import 'seller_dropdown_section.dart';

class SellerOffersSection extends StatelessWidget {
  const SellerOffersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final offerProducts = giftPackProducts
        .where((product) => product.mrp != null && product.discount != null)
        .map(SimilarProductData.fromProductListItem)
        .toList(growable: false);

    return SellerDropdownSection(
      title: 'Offers',
      subtitle: 'Special deals & discounts',
      icon: Icons.local_offer_outlined,
      products: offerProducts,
    );
  }
}
