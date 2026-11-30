import 'package:flutter/material.dart';

import '../product_list/models/product_list_item.dart';
import '../product_screen/product_detail.dart';
import '../recommendations/data/recommendation_product.dart';
import '../recommendations/widgets/recommendation_product_card.dart';
import 'seller_profile_common.dart';

class SellerProductGridSection extends StatefulWidget {
  const SellerProductGridSection({super.key, required this.products});
  final List<ProductListItem> products;

  @override
  State<SellerProductGridSection> createState() =>
      _SellerProductGridSectionState();
}

class _SellerProductGridSectionState extends State<SellerProductGridSection> {
  late List<ProductListItem> products;

  @override
  void initState() {
    super.initState();
    products = List<ProductListItem>.from(widget.products);
  }

  RecommendationProduct _recommendationProduct(ProductListItem product) =>
      RecommendationProduct(
        id: product.id,
        name: product.name,
        image: product.imageAsset,
        imageAssets: product.imageAssets,
        photoBox: const Rect.fromLTWH(26, 99, 267, 175),
        quantity: product.packQuantity,
        price: product.salePrice,
        mrp: product.mrp,
        discount: product.discount,
        optionsCount: product.optionsText == null
            ? null
            : int.tryParse(product.optionsText!.split(' ').first),
        badge: product.productBadgeText,
        priceDrop: product.discount == 'Price Drop',
        lowStock: product.stockLeft,
        delivery: product.deliveryTime,
        isVeg: product.isVegetarian,
        cardHeight: 780,
      );

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.sizeOf(context).width / 1080;
    return Container(
      color: sellerSurface,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 18,
          childAspectRatio: 326 / 780,
        ),
        itemBuilder: (context, index) => RecommendationProductCard(
          product: _recommendationProduct(products[index]),
          scale: scale,
          onTap: () =>
              openProductDetailScreen(context, product: products[index]),
          onWishlistTap: () => setState(
            () => products[index] = products[index].copyWith(
              isWishlisted: !products[index].isWishlisted,
            ),
          ),
        ),
      ),
    );
  }
}
