import 'package:flutter/material.dart';

import '../../sdui/home_config.dart';
import '../../sdui/home_config_defaults.dart';
import '../../header/header_bg.dart';
import '../../header/header_section.dart';
import '../../header/search_field.dart';
import '../../header/shopping_categories.dart';
import '../../header/shopping_category.dart';

/// Pinned "sticky" bar for the Shop screen — the same [SearchField] and
/// [ShoppingCategories] the scrolling [HeaderSection] renders, shown fixed
/// [statusBarGap] logical px below the status bar area's bottom edge while
/// the original pair is scrolled out of the header.
///
/// Option A+ (sticky inspection report): the original widgets stay in the
/// scrolled header and stop painting while this bar is visible
/// (`HeaderSection.hideSearchAndCategories`), so exactly one search field
/// and one category row are visible at any time and the at-rest layout of
/// the Shop screen is untouched. This widget is only built when the outer
/// vertical scroll reaches the activation threshold — the offset where the
/// original [SearchField] top coincides with this bar's top
/// (`searchFieldTop × scale − (status-bar inset + [statusBarGap])`, see
/// `screen.dart`) — never before.
///
/// Geometry is derived from `HeaderSection`'s public constants and scaled
/// exactly like the header does (`HeaderSection.scaleForWidth`: 1.0 in
/// portrait, width / 400 in landscape):
/// - Content height = `categoriesTop + categoriesHeight - searchFieldTop`
///   = 169 + 48 - 103 = 114 design units.
/// - [SearchField]: top 0, height `searchFieldHeight` (50), horizontal
///   inset `searchFieldHorizontalInset` (13) — its original width/height
///   (374 × 50) and styling come from the widget itself.
/// - [ShoppingCategories]: top `categoriesTop - searchFieldTop` (66 — the
///   original 16 px search-to-category gap preserved), height
///   `categoriesHeight` (48), inset `categoriesHorizontalInset` (5).
/// - Top inset: [MediaQuery.padding.top] + [statusBarGap] — the pinned
///   content sits exactly 8 logical px (unscaled, not a design unit) below
///   the status bar area's bottom edge. Measured on the reference device:
///   padding.top = 0 (fullscreen window), so the pinned SearchField top
///   lands at y = 8.
/// - Background: the same `header_bg.png` rendering the scrolling header
///   uses — an identical FittedBox in a box of the original header size
///   (`referenceHeight` scaled), shifted up by `searchFieldTop` so the
///   visible window is exactly the band the header shows behind the pair
///   at the activation offset. The red gradient therefore continues
///   seamlessly into the still-visible rest of the header (its bottom 7 px)
///   at the threshold, and no new color, asset, or decoration is used.
class StickySearchCategoryBar extends StatelessWidget {
  const StickySearchCategoryBar({
    super.key,
    this.config = HomeConfigDefaults.header,
    this.selectedCategory = 'All',
    this.onCategoryTap,
  });

  /// The same config the scrolling [HeaderSection] renders. The pinned bar is
  /// meant to be indistinguishable from it, so it must follow the server too —
  /// otherwise crossing the sticky threshold would change the placeholder or
  /// the category icons mid-gesture.
  final HeaderConfig config;

  final String selectedCategory;
  final void Function(String categoryLabel)? onCategoryTap;

  /// Logical-px gap between the status bar area's bottom edge
  /// ([MediaQuery.padding.top]) and the top of the pinned [SearchField].
  /// Unscaled on purpose: 8 logical pixels on every device, independent of
  /// the header's design-unit scale. `screen.dart` pairs this constant with
  /// the activation threshold so the two can never drift apart.
  static const double statusBarGap = 8.0;

  static double heightForWidth({
    required double width,
    required double topInset,
  }) {
    final double scale = HeaderSection.scaleForWidth(width);
    final double contentHeight =
        (HeaderSection.categoriesTop +
                HeaderSection.categoriesHeight -
                HeaderSection.searchFieldTop) *
            scale;
    return topInset + statusBarGap + contentHeight;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double screenWidth =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : HeaderSection.referenceWidth;
        final bool isLandscape = HeaderSection.isLandscapeWidth(screenWidth);
        final double scale = HeaderSection.scaleForWidth(screenWidth);

        // Content-area heights/positions, derived from the header constants.
        final double searchHeight = HeaderSection.searchFieldHeight * scale;
        final double searchInset =
            HeaderSection.searchFieldHorizontalInset * scale;
        final double catsTop =
            (HeaderSection.categoriesTop - HeaderSection.searchFieldTop) *
                scale; // (169 − 103) = 66 per design unit
        final double catsHeight = HeaderSection.categoriesHeight * scale;
        final double catsInset = HeaderSection.categoriesHorizontalInset * scale;
        final double contentHeight =
            (HeaderSection.categoriesTop +
                    HeaderSection.categoriesHeight -
                    HeaderSection.searchFieldTop) *
                scale; // (169 + 48 − 103) = 114 per design unit

        // Status-bar inset of the viewport (now visible with edgeToEdge mode)
        // plus the status-bar gap. Applied once to position the SearchField
        // below the status bar. `screen.dart` subtracts the same total from
        // the activation threshold, so the pair swaps in seamlessly.
        final double barTop = MediaQuery.paddingOf(context).top + statusBarGap;

        // Total sticky bar height includes barTop + contentHeight, so the
        // Category Row's bottom edge is the exact bottom edge of the sticky
        // header, with no blank gap below it.
        final double totalHeight = barTop + contentHeight;

        return SizedBox(
          width: double.infinity,
          height: totalHeight,
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              // ── Background: shifted up to show the correct gradient band ──
              // Positioned relative to where SearchField will be (at barTop),
              // shifted up by searchFieldTop to align with the scrolling header's
              // gradient at the activation threshold. Height covers exactly from
              // the shifted top to the bottom of the Category Row (totalHeight),
              // preventing the background from extending below and covering
              // scrolling content.
              Positioned(
                left: 0,
                right: 0,
                top: barTop - HeaderSection.searchFieldTop * scale,
                height: HeaderSection.searchFieldTop * scale + contentHeight,
                child: FittedBox(
                  fit: isLandscape ? BoxFit.fitWidth : BoxFit.cover,
                  alignment: Alignment.topCenter,
                  child: HeaderBackground(background: config.background),
                ),
              ),
              // ── SearchField — positioned barTop px from the top ─────────
              Positioned(
                top: barTop,
                left: searchInset,
                right: searchInset,
                height: searchHeight,
                child: SearchField(
                  height: searchHeight,
                  placeholder: config.searchPlaceholder,
                ),
              ),
              // ── ShoppingCategories — positioned below SearchField ──
              Positioned(
                top: barTop + catsTop,
                left: catsInset,
                right: catsInset,
                height: catsHeight,
                child: ShoppingCategories(
                  height: catsHeight,
                  scale: scale,
                  categories: config.categories.map((cat) {
                    return ShoppingCategory(
                      label: cat.label,
                      iconAsset: cat.icon.asset ?? '',
                      icon: cat.icon,
                      categoryKey: cat.key,
                      isSelected:
                          isCategoryMatching(cat.label, selectedCategory),
                    );
                  }).toList(),
                  onCategoryTap: onCategoryTap,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
