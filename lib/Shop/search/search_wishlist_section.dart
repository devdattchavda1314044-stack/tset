import 'package:flutter/material.dart';

import '../recommendations/data/recommendation_product.dart';
import 'search_products_grid.dart';

/// Horizontal preview of catalog products.
///
/// The cart wishlist (`YourWishlistSection`) uses a different card and is
/// not the ice-cream card required here. These records are catalog products
/// used for layout, not saved wishlist items.
class SearchWishlistSection extends StatelessWidget {
  const SearchWishlistSection({super.key, required this.products});

  final List<RecommendationProduct> products;

  @override
  Widget build(BuildContext context) {
    final List<RecommendationProduct> preview =
        products.take(4).toList(growable: false);
    return SearchProductsGrid(products: preview, title: 'Wishlist');
  }
}
