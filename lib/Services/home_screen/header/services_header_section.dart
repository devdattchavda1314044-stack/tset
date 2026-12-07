import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'services_delivery_summary.dart';
import 'services_header_bg.dart';
import 'services_search_field.dart';
import 'services_shopping_categories.dart';
import 'services_shopping_category.dart';

/// Services top header section mirroring the Shop Category screen header.
///
/// The Shop Category screen renders the shared `HeaderSection` with
/// `hideCategoryNavigation: true`, which produces a 160 px tall header made of
/// the background, the delivery summary and the search field. This Services
/// implementation keeps every position, size, typography value, animation and
/// safe-area behaviour identical; only the background is a flat `#00439C`
/// surface, with the Winter Sale banner retained immediately below the header.
///
/// Figma Specifications (Frame 98:4 "Delivery and navigation"):
/// - Reference Dimensions: 400 x 224 px
/// - Delivery summary position: Y = 26 px (Frame 98:27, height 70 px)
/// - Search field position: X = 13 px, Y = 103 px (Frame 98:35, 374 x 50 px)
/// - Shopping categories: X = 5 px, Y = 169 px (Frame 98:42, 390 x 48 px)
class ServicesHeaderSection extends StatelessWidget {
  const ServicesHeaderSection({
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

  /// Sticky-scroll flag reserved for a future Services sticky host: when true,
  /// the search field and category navigation stop painting because a pinned
  /// bar would render them fixed at the viewport top while the header scrolls
  /// away.
  ///
  /// Only painting and hit-testing are suppressed — every `Positioned` slot
  /// keeps its exact geometry, so the header box (224 px reference height)
  /// and the scroll content length never change. The delivery summary and the
  /// background are never hidden. The Services home screen uses the same
  /// non-sticky behaviour as the Shop Category screen and leaves this false.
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
  static const double categoriesTop = ServicesShoppingCategories.top;
  static const double categoriesHeight =
      ServicesShoppingCategories.referenceHeight;
  static const double categoriesHorizontalInset =
      ServicesShoppingCategories.horizontalInset;

  /// Widths above this threshold render the scaled landscape layout (the
  /// landscape branch of [build]).
  static bool isLandscapeWidth(double width) => width > referenceWidth * 1.25;

  /// Geometry scale of [width]: `1.0` in portrait, `width / referenceWidth`
  /// in landscape — the same factor the landscape branch applies to every
  /// position and size.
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
        }

        return AnnotatedRegion<SystemUiOverlayStyle>(
          // The header is deep blue, so light glyphs stay legible.
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
          ),
          child: SizedBox(
            width: screenWidth,
            height: headerHeight,
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                Positioned.fill(
                  child: ServicesHeaderBackground(
                    width: screenWidth,
                    height: headerHeight,
                  ),
                ),
                Positioned(
                  top: summaryTop,
                  left: 0,
                  right: 0,
                  height: summaryHeight,
                  child: ServicesDeliverySummary(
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
                    child: ServicesSearchField(
                      placeholder: searchPlaceholder,
                      onTap: onSearchTap,
                      onMicTap: onMicTap,
                      height: searchHeight,
                      // A sticky bar would own the visible clock while this copy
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
                    child: ServicesShoppingCategories(
                      height: catsHeight,
                      scale: catsScale,
                      categories: kServicesShoppingCategories.map((cat) {
                        return ServicesShoppingCategory(
                          label: cat.label,
                          iconAsset: cat.iconAsset,
                          isSelected: isServicesCategoryMatching(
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
          ),
        );
      },
    );
  }
}
