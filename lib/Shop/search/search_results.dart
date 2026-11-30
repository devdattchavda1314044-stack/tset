import 'package:flutter/material.dart';

import '../product_list/models/product_brand_item.dart';
import '../product_list/widgets/shop_by_brands/brand_tile.dart';
import '../shots/filter/models/shots_filter_model.dart';
import 'search_models.dart';
import 'search_products_grid.dart';
import 'search_suggestions.dart';

class SearchResults extends StatelessWidget {
  const SearchResults({
    super.key,
    required this.snapshot,
    required this.onSuggestionTap,
    required this.onShopTap,
  });

  final SearchSnapshot snapshot;
  final ValueChanged<SearchSuggestion> onSuggestionTap;
  final ValueChanged<ProductBrandItem> onShopTap;

  @override
  Widget build(BuildContext context) {
    if (!snapshot.hasResults) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(
              Icons.search_off_rounded,
              size: 50,
              color: Color(0xFF969CA9),
            ),
            const SizedBox(height: 16),
            Text(
              'No results found for "${snapshot.query}"',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Try searching for ice cream, cake, jar, Farmley, Happilo, etc.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                color: Color(0xFF596477),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (snapshot.suggestions.isNotEmpty)
          SearchSuggestions(
            suggestions: snapshot.suggestions,
            onTap: onSuggestionTap,
          ),
        if (snapshot.shops.isNotEmpty)
          _EntityStrip(
            title: 'Shops',
            children: <Widget>[
              for (final ProductBrandItem shop in snapshot.shops)
                BrandTile(
                  brand: shop,
                  scale: 1,
                  onTap: () => onShopTap(shop),
                ),
            ],
          ),
        if (snapshot.sellers.isNotEmpty)
          _SellerList(sellers: snapshot.sellers),
        if (snapshot.products.isNotEmpty)
          SearchProductsGrid(
            products: snapshot.products,
            title: 'Matching Products',
          ),
      ],
    );
  }
}

class _EntityStrip extends StatelessWidget {
  const _EntityStrip({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF363636),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: <Widget>[
                for (int i = 0; i < children.length; i++) ...<Widget>[
                  if (i > 0) const SizedBox(width: 12),
                  children[i],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SellerList extends StatelessWidget {
  const _SellerList({required this.sellers});

  final List<SellerItem> sellers;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Sellers',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF363636),
            ),
          ),
          const SizedBox(height: 8),
          for (final SellerItem seller in sellers)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FD),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFE5E8EF)),
              ),
              child: ListTile(
                dense: true,
                visualDensity: VisualDensity.compact,
                leading: Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8ECF4),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.person_outline,
                    color: Color(0xFF363636),
                    size: 18,
                  ),
                ),
                title: Text(
                  seller.name,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF333333),
                  ),
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEBF3FF),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Seller',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF276FDF),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
