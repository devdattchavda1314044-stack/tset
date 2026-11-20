import 'shop_category.dart';

/// Data model for one Shop "category section" — a heading plus the category
/// cards rendered beneath it.
///
/// Source of truth: Figma file `bottom_data`, page `Page 1`, root frame
/// `2:2` ("Category sections", 1080 × 2064) with its three section frames
/// `2:3` (Grocery & Kitchen, 1080 × 833), `2:4` (Snacks & Drinks,
/// 1080 × 833) and `2:5` (Beauty & Personal Care, 1080 × 398).
///
/// Like [ShopCategory] this model is transport-agnostic: today it is
/// produced by `LocalCategorySectionRepository`, tomorrow by the Laravel
/// REST API repository, without any change to the rendering widgets.
class CategorySection {
  /// Stable section identifier (Figma section node id locally, database id
  /// via the API). Section widgets look their content up by this id.
  final String id;

  /// Section heading text exactly as rendered (e.g. "Grocery & Kitchen").
  final String title;

  /// Categories in display order. The rendering widget shows them in list
  /// order, so re-ordering is purely a data change.
  final List<ShopCategory> categories;

  /// Whitespace below the last card row, in Figma design units at the
  /// 1080px reference width. 58px for the two full two-row sections
  /// (`2:3`, `2:4`); 7px for the viewport-cropped Beauty & Personal Care
  /// section (`2:5`), which is cut off at the bottom of the reference
  /// screenshot.
  final double bottomPadding;

  const CategorySection({
    required this.id,
    required this.title,
    required this.categories,
    this.bottomPadding = 58.0,
  });

  /// Categories the section must render, in order — hidden ones excluded.
  List<ShopCategory> get visibleCategories {
    return <ShopCategory>[for (final category in categories) if (category.visible) category];
  }

  CategorySection copyWith({
    String? id,
    String? title,
    List<ShopCategory>? categories,
    double? bottomPadding,
  }) {
    return CategorySection(
      id: id ?? this.id,
      title: title ?? this.title,
      categories: categories ?? this.categories,
      bottomPadding: bottomPadding ?? this.bottomPadding,
    );
  }

  factory CategorySection.fromJson(Map<String, dynamic> json) {
    final rawCategories = json['categories'];
    return CategorySection(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      categories: rawCategories is List
          ? <ShopCategory>[
              for (final item in rawCategories)
                if (item is Map<String, dynamic>) ShopCategory.fromJson(item),
            ]
          : const <ShopCategory>[],
      bottomPadding:
          json['bottom_padding'] is num ? (json['bottom_padding'] as num).toDouble() : 58.0,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'categories': <Map<String, dynamic>>[for (final category in categories) category.toJson()],
      'bottom_padding': bottomPadding,
    };
  }

  @override
  String toString() => 'CategorySection($id, "$title", ${categories.length} categories)';
}
