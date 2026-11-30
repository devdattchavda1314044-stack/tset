import '../product_list/models/product_brand_item.dart';
import '../recommendations/data/recommendation_product.dart';
import '../shots/filter/models/shots_filter_model.dart';

enum SearchSuggestionKind { shop, seller, product }

class SearchSuggestion {
  const SearchSuggestion({
    required this.id,
    required this.name,
    required this.kind,
    this.image,
  });

  final String id;
  final String name;
  final SearchSuggestionKind kind;
  final String? image;

  String get typeLabel {
    switch (kind) {
      case SearchSuggestionKind.shop:
        return 'Shop';
      case SearchSuggestionKind.seller:
        return 'Seller';
      case SearchSuggestionKind.product:
        return 'Product';
    }
  }
}

class SearchCatalog {
  const SearchCatalog({
    required this.products,
    required this.shops,
    required this.sellers,
  });

  final List<RecommendationProduct> products;
  final List<ProductBrandItem> shops;
  final List<SellerItem> sellers;

  static const SearchCatalog empty = SearchCatalog(
    products: <RecommendationProduct>[],
    shops: <ProductBrandItem>[],
    sellers: <SellerItem>[],
  );
}

class SearchSnapshot {
  const SearchSnapshot({
    required this.query,
    required this.suggestions,
    required this.products,
    required this.shops,
    required this.sellers,
  });

  final String query;
  final List<SearchSuggestion> suggestions;
  final List<RecommendationProduct> products;
  final List<ProductBrandItem> shops;
  final List<SellerItem> sellers;

  bool get isEmptyQuery => query.trim().isEmpty;

  bool get hasResults =>
      suggestions.isNotEmpty ||
      products.isNotEmpty ||
      shops.isNotEmpty ||
      sellers.isNotEmpty;

  static const SearchSnapshot idle = SearchSnapshot(
    query: '',
    suggestions: <SearchSuggestion>[],
    products: <RecommendationProduct>[],
    shops: <ProductBrandItem>[],
    sellers: <SellerItem>[],
  );
}
