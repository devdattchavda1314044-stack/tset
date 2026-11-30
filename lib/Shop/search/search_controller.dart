import 'dart:async';

import 'package:flutter/widgets.dart';

import '../product_list/data/product_brands.dart';
import '../product_list/models/product_brand_item.dart';
import '../recommendations/data/local_product_recommendation_repository.dart';
import '../recommendations/data/recommendation_product.dart';
import '../shots/filter/models/shots_filter_model.dart';
import 'recent_searches_repository.dart';
import 'search_models.dart';

class ShopSearchController extends ChangeNotifier {
  ShopSearchController({SearchCatalog? catalog})
      : catalog = catalog ??
            SearchCatalog(
              products: LocalProductRecommendationRepository
                  .kRecommendationProducts
                  .where((RecommendationProduct product) => product.visible)
                  .toList(growable: false),
              shops: productBrands,
              sellers: SellerItem.defaultSellers,
            ) {
    loadRecentSearches();
  }

  final SearchCatalog catalog;
  final TextEditingController textController = TextEditingController();

  SearchSnapshot snapshot = SearchSnapshot.idle;
  Timer? _debounce;

  static const Duration debounce = Duration(milliseconds: 180);

  List<String> get recentSearches =>
      RecentSearchesRepository.instance.searches;

  bool _disposed = false;

  Future<void> loadRecentSearches() async {
    await RecentSearchesRepository.instance.load();
    if (!_disposed) {
      notifyListeners();
    }
  }

  void onQueryChanged(String raw) {
    final String query = raw.trim();
    _debounce?.cancel();
    if (query.isEmpty) {
      snapshot = SearchSnapshot.idle;
      notifyListeners();
      return;
    }
    _debounce = Timer(debounce, () {
      if (!_disposed) {
        snapshot = _search(query);
        notifyListeners();
      }
    });
  }

  void executeImmediateSearch(String rawQuery) {
    _debounce?.cancel();
    final String query = rawQuery.trim();
    if (query.isEmpty) {
      clear();
      return;
    }
    textController.text = query;
    textController.selection = TextSelection.collapsed(offset: query.length);
    snapshot = _search(query);
    notifyListeners();
    recordSearch(query);
  }

  void submitSearch(String rawQuery) {
    final String query = rawQuery.trim();
    if (query.isEmpty) return;
    executeImmediateSearch(query);
  }

  Future<void> recordSearch(String query) async {
    final String trimmed = query.trim();
    if (trimmed.isEmpty) return;
    await RecentSearchesRepository.instance.addSearch(trimmed);
    if (!_disposed) {
      notifyListeners();
    }
  }

  Future<void> removeRecentSearch(String query) async {
    await RecentSearchesRepository.instance.removeSearch(query);
    if (!_disposed) {
      notifyListeners();
    }
  }

  Future<void> clearAllRecentSearches() async {
    await RecentSearchesRepository.instance.clearAll();
    if (!_disposed) {
      notifyListeners();
    }
  }

  void clear() {
    _debounce?.cancel();
    textController.clear();
    snapshot = SearchSnapshot.idle;
    notifyListeners();
  }

  SearchSnapshot _search(String query) {
    final String needle = query.toLowerCase();
    final List<RecommendationProduct> products = _rank(
      catalog.products,
      (RecommendationProduct product) => product.name,
      needle,
    );
    final List<ProductBrandItem> shops = _rank(
      catalog.shops,
      (ProductBrandItem shop) => shop.name,
      needle,
    );
    final List<SellerItem> sellers = _rank(
      catalog.sellers,
      (SellerItem seller) => seller.name,
      needle,
    );

    final List<SearchSuggestion> suggestions = <SearchSuggestion>[
      for (final ProductBrandItem shop in shops)
        SearchSuggestion(
          id: shop.id,
          name: shop.name,
          kind: SearchSuggestionKind.shop,
          image: shop.imageAsset,
        ),
      for (final SellerItem seller in sellers)
        SearchSuggestion(
          id: seller.id,
          name: seller.name,
          kind: SearchSuggestionKind.seller,
        ),
      for (final RecommendationProduct product in products)
        SearchSuggestion(
          id: product.id,
          name: product.name.replaceAll('\n', ' '),
          kind: SearchSuggestionKind.product,
          image: product.image,
        ),
    ];

    return SearchSnapshot(
      query: query,
      suggestions: suggestions,
      products: products,
      shops: shops,
      sellers: sellers,
    );
  }

  List<T> _rank<T>(
    List<T> source,
    String Function(T item) labelOf,
    String needle,
  ) {
    final List<_Ranked<T>> ranked = <_Ranked<T>>[];
    final Set<String> seen = <String>{};
    for (final T item in source) {
      final String label = labelOf(item).replaceAll('\n', ' ').trim();
      final String key = label.toLowerCase();
      if (!seen.add(key)) continue;
      final int score = _score(key, needle);
      if (score == 0) continue;
      ranked.add(_Ranked<T>(item, score));
    }
    ranked.sort((a, b) => b.score.compareTo(a.score));
    return ranked.map((entry) => entry.item).toList(growable: false);
  }

  int _score(String label, String needle) {
    if (label == needle) return 3;
    if (label.startsWith(needle)) return 2;
    if (label.contains(needle)) return 1;
    return 0;
  }

  @override
  void dispose() {
    _disposed = true;
    _debounce?.cancel();
    textController.dispose();
    super.dispose();
  }
}

class _Ranked<T> {
  const _Ranked(this.item, this.score);

  final T item;
  final int score;
}
