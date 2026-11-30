import 'package:flutter/foundation.dart';

import '../../../category_sections/data/shop_category.dart';
import '../../models/reel_model.dart';
import '../../models/story_model.dart';
import '../models/shots_filter_model.dart';

class ShotsFilterController extends ChangeNotifier {
  ShotsFilterController({
    ShotsFilterModel initialFilter = const ShotsFilterModel(),
  }) : _filter = initialFilter;

  ShotsFilterModel _filter;
  ShotsFilterModel get filter => _filter;

  static const List<ShopCategory> categories15 = <ShopCategory>[
    ShopCategory(
      id: '2:7',
      name: 'Vegetables & Fruits',
      image: 'assets/shop/category_sections/category_vegetables_fruits.png',
    ),
    ShopCategory(
      id: '2:10',
      name: 'Atta, Rice & Dal',
      image: 'assets/shop/category_sections/category_atta_rice_dal.png',
    ),
    ShopCategory(
      id: '2:13',
      name: 'Oil, Ghee & Masala',
      image: 'assets/shop/category_sections/category_oil_ghee_masala.png',
    ),
    ShopCategory(
      id: '2:16',
      name: 'Dairy, Bread & Eggs',
      image: 'assets/shop/category_sections/category_dairy_bread_eggs.png',
    ),
    ShopCategory(
      id: '2:19',
      name: 'Bakery & Biscuits',
      image: 'assets/shop/category_sections/category_bakery_biscuits.png',
    ),
    ShopCategory(
      id: '2:22',
      name: 'Dry Fruits & Cereals',
      image: 'assets/shop/category_sections/category_dry_fruits_cereals.png',
    ),
    ShopCategory(
      id: '2:25',
      name: 'Chicken, Meat & Fish',
      image: 'assets/shop/category_sections/category_chicken_meat_fish.png',
    ),
    ShopCategory(
      id: '2:28',
      name: 'Kitchenware & Appliances',
      image: 'assets/shop/category_sections/category_kitchenware_appliances.png',
    ),
    ShopCategory(
      id: '2:42',
      name: 'Chips & Namkeen',
      image: 'assets/shop/category_sections/category_chips_namkeen.png',
    ),
    ShopCategory(
      id: '2:45',
      name: 'Sweets & Chocolates',
      image: 'assets/shop/category_sections/category_sweets_chocolates.png',
    ),
    ShopCategory(
      id: '2:48',
      name: 'Drinks & Juices',
      image: 'assets/shop/category_sections/category_drinks_juices.png',
    ),
    ShopCategory(
      id: '2:51',
      name: 'Tea, Coffee & Milk Drinks',
      image: 'assets/shop/category_sections/category_tea_coffee_milk_drinks.png',
    ),
    ShopCategory(
      id: '2:54',
      name: 'Instant Food',
      image: 'assets/shop/category_sections/category_instant_food.png',
    ),
    ShopCategory(
      id: '2:57',
      name: 'Sauces & Spreads',
      image: 'assets/shop/category_sections/category_sauces_spreads.png',
    ),
    ShopCategory(
      id: '2:63',
      name: 'Ice Creams & More',
      image: 'assets/shop/category_sections/category_ice_creams_more.png',
    ),
  ];

  static const List<SellerItem> topSellers = SellerItem.defaultSellers;

  void setFilter(ShotsFilterModel newFilter) {
    _filter = newFilter;
    notifyListeners();
  }

  void selectCategory(String? categoryId) {
    if (_filter.selectedCategoryId == categoryId) {
      _filter = _filter.copyWith(selectedCategoryId: null);
    } else {
      _filter = _filter.copyWith(selectedCategoryId: categoryId);
    }
    notifyListeners();
  }

  void toggleSeller(String sellerId) {
    final Set<String> updated = Set<String>.from(_filter.selectedSellerIds);
    if (updated.contains(sellerId)) {
      updated.remove(sellerId);
    } else {
      updated.add(sellerId);
    }
    _filter = _filter.copyWith(selectedSellerIds: updated);
    notifyListeners();
  }

  void selectViewThreshold(int? minViews) {
    if (_filter.minViews == minViews) {
      _filter = _filter.copyWith(minViews: null);
    } else {
      _filter = _filter.copyWith(minViews: minViews);
    }
    notifyListeners();
  }

  void selectPopularity(ShotsPopularitySort? sort) {
    if (_filter.popularitySort == sort) {
      _filter = _filter.copyWith(popularitySort: null);
    } else {
      _filter = _filter.copyWith(popularitySort: sort);
    }
    notifyListeners();
  }

  void clear() {
    _filter = const ShotsFilterModel();
    notifyListeners();
  }

  static int parseCount(String raw) {
    final String clean = raw.replaceAll(',', '').trim().toLowerCase();
    if (clean.isEmpty) return 0;
    if (clean.endsWith('k')) {
      final double? val = double.tryParse(clean.substring(0, clean.length - 1));
      return ((val ?? 0) * 1000).round();
    }
    if (clean.endsWith('m')) {
      final double? val = double.tryParse(clean.substring(0, clean.length - 1));
      return ((val ?? 0) * 1000000).round();
    }
    return int.tryParse(clean) ?? 0;
  }

  static List<ReelModel> filterReels(
    List<ReelModel> source,
    ShotsFilterModel filter,
  ) {
    if (!filter.isActive) {
      return List<ReelModel>.from(source);
    }

    final List<ReelModel> filtered = source.where((ReelModel reel) {
      if (filter.selectedCategoryId != null &&
          reel.categoryId != filter.selectedCategoryId) {
        return false;
      }

      if (filter.selectedSellerIds.isNotEmpty) {
        final String effectiveSeller = reel.sellerId ?? reel.creatorName;
        if (!filter.selectedSellerIds.contains(effectiveSeller)) {
          return false;
        }
      }

      if (filter.minViews != null) {
        final int views = reel.viewCount ?? 0;
        if (views < filter.minViews!) {
          return false;
        }
      }

      return true;
    }).toList();

    if (filter.popularitySort != null) {
      final Map<ReelModel, int> originalIndices = <ReelModel, int>{
        for (int i = 0; i < filtered.length; i++) filtered[i]: i,
      };

      filtered.sort((ReelModel a, ReelModel b) {
        int comparison = 0;
        switch (filter.popularitySort!) {
          case ShotsPopularitySort.mostViewed:
            final int viewsA = a.viewCount ?? 0;
            final int viewsB = b.viewCount ?? 0;
            comparison = viewsB.compareTo(viewsA);
            break;
          case ShotsPopularitySort.mostLiked:
            final int likesA = parseCount(a.likesCount);
            final int likesB = parseCount(b.likesCount);
            comparison = likesB.compareTo(likesA);
            break;
          case ShotsPopularitySort.trending:
            final int scoreA = parseCount(a.likesCount) +
                (parseCount(a.commentsCount) * 2) +
                (parseCount(a.sharesCount) * 3);
            final int scoreB = parseCount(b.likesCount) +
                (parseCount(b.commentsCount) * 2) +
                (parseCount(b.sharesCount) * 3);
            comparison = scoreB.compareTo(scoreA);
            break;
        }

        if (comparison == 0) {
          final int indexA = originalIndices[a] ?? 0;
          final int indexB = originalIndices[b] ?? 0;
          return indexA.compareTo(indexB);
        }
        return comparison;
      });
    }

    return filtered;
  }

  static List<StoryModel> filterStories(
    List<StoryModel> source,
    ShotsFilterModel filter,
  ) {
    if (!filter.isActive) {
      return List<StoryModel>.from(source);
    }

    final List<StoryModel> filtered = source.where((StoryModel story) {
      if (filter.selectedCategoryId != null &&
          story.categoryId != filter.selectedCategoryId) {
        return false;
      }

      if (filter.selectedSellerIds.isNotEmpty) {
        final String effectiveSeller = story.sellerId ?? story.username;
        if (!filter.selectedSellerIds.contains(effectiveSeller)) {
          return false;
        }
      }

      if (filter.minViews != null) {
        final int views = story.viewCount ?? 0;
        if (views < filter.minViews!) {
          return false;
        }
      }

      return true;
    }).toList();

    if (filter.popularitySort != null) {
      final Map<StoryModel, int> originalIndices = <StoryModel, int>{
        for (int i = 0; i < filtered.length; i++) filtered[i]: i,
      };

      filtered.sort((StoryModel a, StoryModel b) {
        int comparison = 0;
        switch (filter.popularitySort!) {
          case ShotsPopularitySort.mostViewed:
            final int viewsA = a.viewCount ?? 0;
            final int viewsB = b.viewCount ?? 0;
            comparison = viewsB.compareTo(viewsA);
            break;
          case ShotsPopularitySort.mostLiked:
            final int likesA = parseCount(a.likesCount ?? '0');
            final int likesB = parseCount(b.likesCount ?? '0');
            comparison = likesB.compareTo(likesA);
            break;
          case ShotsPopularitySort.trending:
            final int scoreA = (a.viewCount ?? 0) +
                (parseCount(a.likesCount ?? '0') * 2);
            final int scoreB = (b.viewCount ?? 0) +
                (parseCount(b.likesCount ?? '0') * 2);
            comparison = scoreB.compareTo(scoreA);
            break;
        }

        if (comparison == 0) {
          final int indexA = originalIndices[a] ?? 0;
          final int indexB = originalIndices[b] ?? 0;
          return indexA.compareTo(indexB);
        }
        return comparison;
      });
    }

    return filtered;
  }
}
