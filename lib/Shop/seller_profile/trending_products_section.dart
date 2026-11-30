import 'package:flutter/material.dart';

import '../recommendations/data/local_product_recommendation_repository.dart';
import '../recommendations/data/recommendation_product.dart';
import '../recommendations/widgets/recommendation_product_card.dart';

/// Trending Products section for Seller Profile screen.
///
/// Matches the layout and styling of the Shop Home product recommendation grid
/// ("Indulgent ice-cream you must try" section):
/// - Three-column grid layout
/// - Product card width and height (326px width, row height from product data)
/// - Row spacing of 29px and column positions at x = 33 / 382 / 731
/// - Reuses [RecommendationProductCard] with image sliders, pagination dots,
///   pricing, discounts, ADD button, and detail navigation.
class TrendingProductsSection extends StatelessWidget {
  const TrendingProductsSection({
    super.key,
    this.title = 'Trending Products',
    this.products =
        LocalProductRecommendationRepository.kRecommendationProducts,
    this.referenceWidth = 1080.0,
    this.onTap,
    this.onWishlistTap,
  });

  final String title;
  final List<RecommendationProduct> products;
  final double referenceWidth;
  final void Function(RecommendationProduct product)? onTap;
  final void Function(RecommendationProduct product)? onWishlistTap;

  // Exact Home Screen Recommendation Grid constants (Figma 1080px reference)
  static const List<double> _kColumnX = <double>[33, 382, 731];
  static const double _headingLeft = 32;
  static const double _titleTop = 19;
  static const double _titleFontSize = 40;
  static const double _titleLineHeight = 52;
  static const double _titleLetterSpacing = -0.4;
  static const Color _headingColor = Color(0xFF363636);
  static const double _rowGap = 29;
  static const double _titleToGridGap = 29;
  static const double _bottomPadding = 20;

  List<List<RecommendationProduct>> _rowsOf(List<RecommendationProduct> list) {
    final List<List<RecommendationProduct>> rows =
        <List<RecommendationProduct>>[];
    final int columns = _kColumnX.length;
    for (int i = 0; i < list.length; i += columns) {
      final int end = i + columns <= list.length ? i + columns : list.length;
      rows.add(list.sublist(i, end));
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
                ? constraints.maxWidth
                : referenceWidth;
        final double scale = width / referenceWidth;

        final List<RecommendationProduct> visible =
            products.where((p) => p.visible).toList(growable: false);
        final List<List<RecommendationProduct>> rows = _rowsOf(visible);

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: _titleTop * scale),
            Padding(
              padding: EdgeInsets.only(left: _headingLeft * scale),
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: _titleFontSize * scale,
                  fontWeight: FontWeight.w700,
                  height: _titleLineHeight / _titleFontSize,
                  letterSpacing: _titleLetterSpacing * scale,
                  color: _headingColor,
                ),
              ),
            ),
            SizedBox(height: _titleToGridGap * scale),
            for (int i = 0; i < rows.length; i++) ...<Widget>[
              if (i > 0) SizedBox(height: _rowGap * scale),
              _TrendingRow(
                products: rows[i],
                scale: scale,
                columnX: _kColumnX,
                onTap: onTap,
                onWishlistTap: onWishlistTap,
              ),
            ],
            SizedBox(height: _bottomPadding * scale),
          ],
        );
      },
    );
  }
}

class _TrendingRow extends StatelessWidget {
  const _TrendingRow({
    required this.products,
    required this.scale,
    required this.columnX,
    this.onTap,
    this.onWishlistTap,
  });

  final List<RecommendationProduct> products;
  final double scale;
  final List<double> columnX;
  final void Function(RecommendationProduct product)? onTap;
  final void Function(RecommendationProduct product)? onWishlistTap;

  @override
  Widget build(BuildContext context) {
    double rowHeight = 0;
    for (final RecommendationProduct product in products) {
      if (product.cardHeight > rowHeight) {
        rowHeight = product.cardHeight;
      }
    }

    return SizedBox(
      height: rowHeight * scale,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          for (int i = 0; i < products.length && i < columnX.length; i++)
            Positioned(
              left: columnX[i] * scale,
              top: 0,
              child: RecommendationProductCard(
                product: products[i],
                scale: scale,
                onTap: onTap != null ? () => onTap!(products[i]) : null,
                onWishlistTap: onWishlistTap != null
                    ? () => onWishlistTap!(products[i])
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}
