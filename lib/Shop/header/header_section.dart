import 'package:flutter/material.dart';

import 'delivery_summary.dart';
import 'header_bg.dart';
import 'search_field.dart';
import 'shopping_categories.dart';
import 'shopping_category.dart';

/// Top header section combining the existing [HeaderBackground], the
/// live Figma-inspected [DeliverySummary] (Delivery information + Profile icon),
/// the [SearchField] (Search bar), and [ShoppingCategories] (Category Navigation).
///
/// Figma Specifications (Frame 98:4 "Delivery and navigation"):
/// - Reference Dimensions: 400 x 224 px
/// - Background: header_bg.png (Figma frame 98:4 raster asset)
/// - Delivery summary position: Y = 26 px (Frame 98:27, height 70 px)
/// - Search field position: X = 13 px, Y = 103 px (Frame 98:35, width 374 px, height 50 px)
/// - Shopping categories: X = 5 px, Y = 169 px (Frame 98:42, width 390 px, height 48 px)
/// - Preserves HeaderBackground, DeliverySummary, and SearchField without redesign.
class HeaderSection extends StatelessWidget {
  const HeaderSection({
    super.key,
    this.brand = 'Blinkit in',
    this.deliveryTime = '8 minutes',
    this.address = 'HOME - B/h nature park, 130 manas ⌄',
    this.onProfileTap,
    this.searchPlaceholder = 'Search "healthy snacks"',
    this.onSearchTap,
    this.onMicTap,
    this.hideSearchAndCategories = false,
    this.hideCategoryNavigation = false,
    this.selectedCategory = 'All',
    this.onCategoryTap,
  });

  final String brand;
  final String deliveryTime;
  final String address;
  final VoidCallback? onProfileTap;
  final String searchPlaceholder;
  final VoidCallback? onSearchTap;
  final VoidCallback? onMicTap;
  final String selectedCategory;
  final void Function(String categoryLabel)? onCategoryTap;

  /// Sticky-scroll flag (Shop screen): when true, the original [SearchField]
  /// and [ShoppingCategories] stop painting ([Offstage]) because the pinned
  /// [StickySearchCategoryBar]
  /// (`lib/Shop/widgets/sticky_search_bar/sticky_search_category_bar.dart`)
  /// renders them fixed at the viewport top while the header scrolls away.
  ///
  /// Only painting and hit-testing are suppressed — every `Positioned` slot
  /// keeps its exact geometry, so the header box (224 px reference height)
  /// and the scroll content length never change. [DeliverySummary] and the
  /// background are never hidden. Standalone usage (tests, other screens)
  /// defaults to `false` and renders exactly as before.
  final bool hideSearchAndCategories;

  final bool hideCategoryNavigation;

  static const double referenceWidth = 400.0;
  static const double referenceHeight = 224.0;
  static const double referenceHeightWithoutCategories = 160.0;
  static const double _aspectRatio = referenceWidth / referenceHeight;
  static const double deliverySummaryTop = 26.0;
  static const double deliverySummaryHeight = 70.0;
  static const double searchFieldTop = 103.0;
  static const double searchFieldHeight = 50.0;
  static const double searchFieldHorizontalInset = 13.0;
  static const double categoriesTop = ShoppingCategories.top;
  static const double categoriesHeight = ShoppingCategories.referenceHeight;
  static const double categoriesHorizontalInset =
      ShoppingCategories.horizontalInset;

  /// Widths above this threshold render the scaled landscape layout (the
  /// landscape branch of [build]).
  static bool isLandscapeWidth(double width) => width > referenceWidth * 1.25;

  /// Geometry scale of [width]: `1.0` in portrait, `width / referenceWidth`
  /// in landscape — the same factor the landscape branch applies to every
  /// position and size. Shared with the sticky bar and the Shop screen so
  /// the pinned geometry always matches the scrolling header exactly.
  static double scaleForWidth(double width) =>
      isLandscapeWidth(width) ? width / referenceWidth : 1.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : referenceWidth;
        final isLandscape = isLandscapeWidth(screenWidth);

        final double headerHeight;
        final double summaryTop;
        final double summaryHeight;
        final double searchTop;
        final double searchHeight;
        final double searchInset;
        final double catsTop;
        final double catsHeight;
        final double catsInset;
        final double catsScale;
        final BoxFit bgFit;

        final bool reduceHeaderHeight = hideCategoryNavigation;

        if (isLandscape) {
          final fullHeight = screenWidth / _aspectRatio;
          final scale = fullHeight / referenceHeight;
          headerHeight = reduceHeaderHeight
              ? referenceHeightWithoutCategories * scale
              : fullHeight;
          summaryTop = deliverySummaryTop * scale;
          summaryHeight = deliverySummaryHeight * scale;
          searchTop = searchFieldTop * scale;
          searchHeight = searchFieldHeight * scale;
          searchInset = searchFieldHorizontalInset * scale;
          catsTop = categoriesTop * scale;
          catsHeight = categoriesHeight * scale;
          catsInset = categoriesHorizontalInset * scale;
          catsScale = scale;
          bgFit = BoxFit.fitWidth;
        } else {
          headerHeight = reduceHeaderHeight
              ? referenceHeightWithoutCategories
              : referenceHeight;
          summaryTop = deliverySummaryTop;
          summaryHeight = deliverySummaryHeight;
          searchTop = searchFieldTop;
          searchHeight = searchFieldHeight;
          searchInset = searchFieldHorizontalInset;
          catsTop = categoriesTop;
          catsHeight = categoriesHeight;
          catsInset = categoriesHorizontalInset;
          catsScale = 1.0;
          bgFit = BoxFit.cover;
        }

        return SizedBox(
          width: screenWidth,
          height: headerHeight,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned.fill(
                child: FittedBox(
                  fit: bgFit,
                  alignment: Alignment.topCenter,
                  child: const HeaderBackground(),
                ),
              ),
              Positioned(
                top: summaryTop,
                left: 0,
                right: 0,
                height: summaryHeight,
                child: DeliverySummary(
                  brand: brand,
                  deliveryTime: deliveryTime,
                  address: address,
                  onProfileTap: onProfileTap,
                ),
              ),
              Positioned(
                top: searchTop,
                left: searchInset,
                right: searchInset,
                height: searchHeight,
                child: Offstage(
                  offstage: hideSearchAndCategories,
                  child: SearchField(
                    placeholder: searchPlaceholder,
                    onTap: onSearchTap,
                    onMicTap: onMicTap,
                    height: searchHeight,
                    // The sticky bar owns the visible clock while this copy
                    // is scrolled out of view.
                    animatePlaceholder: !hideSearchAndCategories,
                  ),
                ),
              ),
              Positioned(
                top: catsTop,
                left: catsInset,
                right: catsInset,
                height: catsHeight,
                child: Offstage(
                  offstage: hideSearchAndCategories || hideCategoryNavigation,
                  child: ShoppingCategories(
                    height: catsHeight,
                    scale: catsScale,
                    categories: kShoppingCategories.map((cat) {
                      return ShoppingCategory(
                        label: cat.label,
                        iconAsset: cat.iconAsset,
                        isSelected: isCategoryMatching(
                          cat.label,
                          selectedCategory,
                        ),
                      );
                    }).toList(),
                    onCategoryTap: onCategoryTap,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
