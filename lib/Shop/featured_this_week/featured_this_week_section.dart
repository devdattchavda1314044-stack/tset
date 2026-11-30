import 'package:flutter/material.dart';

/// Featured This Week section — Figma frame 3:2603 (400 × 210).
///
/// Layout (column, gap 16, clip):
///   • Section heading (3:2604): 376 × 20, X=12, Y=0.
///     "Featured this week", Inter Bold 15px, #36363D.
///   • Featured brand carousel (3:2605): 392 × 138, X=8, Y=36.
///     Horizontal row, gap 8, clip, horizontally scrollable.
///     Four brand cards, each 116 × 138, border 2.5px #3478FF, radius 13px.
class FeaturedThisWeekSection extends StatelessWidget {
  const FeaturedThisWeekSection({super.key});

  static const double referenceWidth = 400.0;
  static const double referenceHeight = 210.0;

  // Heading constants (3:2604)
  static const String _headingText = 'Featured this week';
  static const Color _headingColor = Color(0xFF36363D);

  // Carousel constants (3:2605)
  static const double _carouselX = 8.0;
  static const double _carouselY = 36.0;
  static const double _carouselW = 392.0;
  static const double _carouselH = 138.0;
  static const double _carouselGap = 8.0;

  // Card constants
  static const double _cardW = 116.0;
  static const double _cardH = 138.0;
  static const double _cardBorderWidth = 0.5;
  static const Color _cardBorderColor = Color(0xFF3478FF);
  static const double _cardRadius = 13.0;
  /// The exported Figma assets have a ~5px thick blue border baked into
  /// the PNG raster. We inset the image by this amount on every edge so
  /// the baked-in border is cropped away, and then draw a thin 0.5px
  /// code-level border for a crisp result.
  static const double _assetBorderInset = 5.0;

  // Card image assets (exported from Figma card frame nodes at 2× scale:
  //   3:2606, 3:2609, 3:2612, 3:2615 — each 116 × 138 at 1× logical pixels)
  static const List<_CardData> _cards = [
    _CardData(
      figmaNodeId: '3:2606',
      label: 'Lifelong brand in focus',
      asset: 'assets/shop/featured_this_week/lifelong_brand_in_focus.png',
    ),
    _CardData(
      figmaNodeId: '3:2609',
      label: 'Google Play E-Card',
      asset: 'assets/shop/featured_this_week/google_play_ecard.png',
    ),
    _CardData(
      figmaNodeId: '3:2612',
      label: 'Portronics brand in focus',
      asset: 'assets/shop/featured_this_week/portronics_brand_in_focus.png',
    ),
    _CardData(
      figmaNodeId: '3:2615',
      label: 'Featured promotion',
      asset: 'assets/shop/featured_this_week/featured_promotion.png',
    ),
  ];

  @override
  Widget build(BuildContext context) => RepaintBoundary(child: _build(context));

  Widget _build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : referenceWidth;
        final double scale = width / referenceWidth;

        return SizedBox(
          width: width,
          height: referenceHeight * scale,
          child: ClipRect(
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                // ── Section heading ──────────────────────────────────────
                Positioned(
                  left: 12.0 * scale,
                  top: 0.0 * scale,
                  width: 376.0 * scale,
                  height: 20.0 * scale,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      _headingText,
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 15.0 * scale,
                        fontWeight: FontWeight.w700,
                        color: _headingColor,
                        height: 20 / 15,
                      ),
                    ),
                  ),
                ),

                // ── Featured brand carousel ───────────────────────────────
                Positioned(
                  left: _carouselX * scale,
                  top: _carouselY * scale,
                  width: _carouselW * scale,
                  height: _carouselH * scale,
                  child: ClipRect(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (int i = 0; i < _cards.length; i++) ...[
                            if (i > 0) SizedBox(width: _carouselGap * scale),
                            _BrandCard(
                              data: _cards[i],
                              width: _cardW * scale,
                              height: _cardH * scale,
                              borderWidth: _cardBorderWidth * scale,
                              borderColor: _cardBorderColor,
                              borderRadius: _cardRadius * scale,
                              assetBorderInset: _assetBorderInset * scale,
                            ),
                          ],
                        ],
                      ),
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

// ── Internal data model ────────────────────────────────────────────────────────

class _CardData {
  final String figmaNodeId;
  final String label;
  final String asset;

  const _CardData({
    required this.figmaNodeId,
    required this.label,
    required this.asset,
  });
}

// ── Brand card widget ──────────────────────────────────────────────────────────

/// A single featured brand card.
///
/// The exported asset already contains the correct Figma image crop
/// (the full card frame node was exported at 2× scale). The PNG raster
/// includes a ~5px thick blue border that is part of the bitmap data.
/// We clip past that baked-in border using a negative inset so the
/// visible border comes exclusively from the thin [BoxDecoration] border
/// drawn by the code (~0.5 logical px).
class _BrandCard extends StatelessWidget {
  const _BrandCard({
    required this.data,
    required this.width,
    required this.height,
    required this.borderWidth,
    required this.borderColor,
    required this.borderRadius,
    required this.assetBorderInset,
  });

  final _CardData data;
  final double width;
  final double height;
  final double borderWidth;
  final Color borderColor;
  final double borderRadius;
  /// Logical pixels to crop from each edge of the PNG to remove the
  /// baked-in thick border.
  final double assetBorderInset;

  @override
  Widget build(BuildContext context) {
    final double innerRadius =
        (borderRadius - borderWidth).clamp(0.0, double.infinity);

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(innerRadius),
        child: OverflowBox(
          maxWidth: width + assetBorderInset * 2,
          maxHeight: height + assetBorderInset * 2,
          child: Image.asset(
            data.asset,
            width: width + assetBorderInset * 2,
            height: height + assetBorderInset * 2,
            fit: BoxFit.fill,
            semanticLabel: data.label,
          ),
        ),
      ),
    );
  }
}
