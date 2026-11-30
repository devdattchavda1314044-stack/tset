import 'package:flutter/foundation.dart';

enum ShotsPopularitySort {
  mostViewed('Most viewed'),
  mostLiked('Most liked'),
  trending('Trending');

  const ShotsPopularitySort(this.label);
  final String label;
}

enum ShotsViewThreshold {
  views1K('1K+ views', 1000),
  views10K('10K+ views', 10000),
  views50K('50K+ views', 50000),
  views100K('100K+ views', 100000);

  const ShotsViewThreshold(this.label, this.minViews);
  final String label;
  final int minViews;
}

class SellerItem {
  const SellerItem({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;

  static const List<SellerItem> defaultSellers = <SellerItem>[
    SellerItem(id: 'ella.roams', name: 'ella.roams'),
    SellerItem(id: 'yuki.frames', name: 'yuki.frames'),
    SellerItem(id: 'leo.brews', name: 'leo.brews'),
    SellerItem(id: 'nia.waves', name: 'nia.waves'),
  ];
}

@immutable
class ShotsFilterModel {
  const ShotsFilterModel({
    this.selectedCategoryId,
    this.selectedSellerIds = const <String>{},
    this.minViews,
    this.popularitySort,
  });

  final String? selectedCategoryId;
  final Set<String> selectedSellerIds;
  final int? minViews;
  final ShotsPopularitySort? popularitySort;

  bool get isActive =>
      selectedCategoryId != null ||
      selectedSellerIds.isNotEmpty ||
      minViews != null ||
      popularitySort != null;

  int get activeFilterCount =>
      (selectedCategoryId != null ? 1 : 0) +
      selectedSellerIds.length +
      (minViews != null ? 1 : 0) +
      (popularitySort != null ? 1 : 0);

  ShotsFilterModel copyWith({
    Object? selectedCategoryId = _sentinel,
    Set<String>? selectedSellerIds,
    Object? minViews = _sentinel,
    Object? popularitySort = _sentinel,
  }) {
    return ShotsFilterModel(
      selectedCategoryId: selectedCategoryId == _sentinel
          ? this.selectedCategoryId
          : selectedCategoryId as String?,
      selectedSellerIds: selectedSellerIds ?? this.selectedSellerIds,
      minViews: minViews == _sentinel ? this.minViews : minViews as int?,
      popularitySort: popularitySort == _sentinel
          ? this.popularitySort
          : popularitySort as ShotsPopularitySort?,
    );
  }

  ShotsFilterModel clear() {
    return const ShotsFilterModel();
  }

  static const Object _sentinel = Object();

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ShotsFilterModel &&
        other.selectedCategoryId == selectedCategoryId &&
        setEquals(other.selectedSellerIds, selectedSellerIds) &&
        other.minViews == minViews &&
        other.popularitySort == popularitySort;
  }

  @override
  int get hashCode => Object.hash(
        selectedCategoryId,
        Object.hashAll(selectedSellerIds),
        minViews,
        popularitySort,
      );
}
