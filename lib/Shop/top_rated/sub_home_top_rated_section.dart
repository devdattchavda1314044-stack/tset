import 'package:flutter/material.dart';

import '../curated_gift_boxes/curated_gift_boxes_section.dart';

/// "Top rated" section for the Sub Home Screen — same UI as the existing
/// curated gift boxes section ([CuratedGiftBoxCard]) but with independent
/// section data and a "Top rated" title.
///
/// Rendered directly after [CuratedGiftBoxesSection] on the Sub Home screen
/// (see `lib/Shop/sub_home_screen.dart`).
///
/// Reuses the existing [CuratedGiftBoxCard] widget — no card implementation
/// is duplicated.
class SubHomeTopRatedSection extends StatelessWidget {
  const SubHomeTopRatedSection({
    super.key,
    this.items = kTopRatedGiftBoxes,
  });

  static const double referenceWidth = 400.0;
  static const double referenceHeight = 616.0;

  /// Independent Top rated gift-box data — separate from the curated gift
  /// boxes data in [curated_gift_boxes_section.dart].
  final List<CuratedGiftBox> items;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double scale = width / referenceWidth;

        return SizedBox(
          width: width,
          height: referenceHeight * scale,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: <Widget>[
              const Positioned.fill(
                child: ColoredBox(color: Color(0xFFFFFFFF)),
              ),
              Positioned(
                left: 13 * scale,
                top: 29 * scale,
                child: Text(
                  'Top rated',
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.clip,
                  style: _interStyle(
                    scale: scale,
                    size: 17.5,
                    weight: FontWeight.w800,
                    lineHeight: 21,
                    color: const Color(0xFF303333),
                  ),
                ),
              ),
              Positioned(
                left: 13 * scale,
                top: 60 * scale,
                width: 374 * scale,
                height: 309 * scale,
                child: _TopRatedCardRow(items: items, scale: scale),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// A row of three 116-wide cards with the Figma 13px gap.
class _TopRatedCardRow extends StatelessWidget {
  const _TopRatedCardRow({required this.items, required this.scale});

  final List<CuratedGiftBox> items;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (int i = 0; i < items.length; i++) ...<Widget>[
          if (i > 0) SizedBox(width: 13 * scale),
          CuratedGiftBoxCard(box: items[i], scale: scale),
        ],
      ],
    );
  }
}

/// Shared Inter text style helper — matches [CuratedGiftBoxesSection]'s
/// [_interStyle] so typography is identical.
TextStyle _interStyle({
  required double scale,
  required double size,
  required FontWeight weight,
  required double lineHeight,
  required Color color,
  double letterSpacing = 0,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontWeight: weight,
    fontSize: size * scale,
    height: lineHeight / size,
    letterSpacing: letterSpacing * scale,
    color: color,
  );
}

/// Independent Top rated data — separate from kGiftSelection / kMoreGiftBoxes.
///
/// Uses real assets from `assets/shop/product_screen/similar_product_*.png`
/// and `assets/shop/cart/product_recommendations/` so images render properly
/// in the 116×133 photo area of [CuratedGiftBoxCard].
const List<CuratedGiftBox> kTopRatedGiftBoxes = <CuratedGiftBox>[
  CuratedGiftBox(
    id: 'top-rated-1',
    photo: 'assets/shop/product_screen/similar_product_1.png',
    quantity: '500 ml',
    price: '₹55',
    originalPrice: '₹65',
    name: 'Amul Roasted\nAlmond Ice Cream',
    stars: '★★★★◐',
    reviewCount: '12,450',
    deliveryTime: '25 mins',
    cardHeight: 309,
  ),
  CuratedGiftBox(
    id: 'top-rated-2',
    photo: 'assets/shop/cart/product_recommendations/amul_chocominis.png',
    quantity: '250 g',
    price: '₹299',
    originalPrice: '₹399',
    name: 'Amul Chocominis\nGift Pack',
    stars: '★★★★◐',
    reviewCount: '8,930',
    deliveryTime: '25 mins',
    cardHeight: 309,
  ),
  CuratedGiftBox(
    id: 'top-rated-3',
    photo: 'assets/shop/cart/product_recommendations/denver_hamilton.png',
    quantity: '100 ml',
    price: '₹499',
    originalPrice: '₹699',
    name: 'Denver Hamilton\nPerfume Gift Set',
    stars: '★★★★◐',
    reviewCount: '15,200',
    deliveryTime: '25 mins',
    cardHeight: 309,
  ),
];
