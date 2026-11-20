import 'package:flutter/material.dart';

/// Gift category card for "Chocolates & Hampers".
///
/// Source of truth: Figma file `sub-part`, page `Page 1`, frame `2:3`,
/// card frame `2:58` (116 × 135.5 at x=13, y=47).
///
/// This card displays product images at the top (80px height) and a golden
/// label section at the bottom (58.5px) with an offer badge and category label.
class ChocolatesHampersCard extends StatelessWidget {
  const ChocolatesHampersCard({
    super.key,
    this.scale = 1.0,
    this.offerText = 'Up to 40% OFF',
    this.categoryLabel = 'Chocolates &\nHampers',
  });

  static const double referenceWidth = 116.0;
  static const double referenceHeight = 135.5;

  final double scale;
  final String offerText;
  final String categoryLabel;

  @override
  Widget build(BuildContext context) {
    final double w = referenceWidth * scale;
    final double h = referenceHeight * scale;

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Product imagery section (80px height, clipped)
          Positioned(
            left: 0,
            top: 0,
            width: 116 * scale,
            height: 80 * scale,
            child: ClipRect(
              child: Stack(
                children: [
                  // Cadbury Silk miniature gift box
                  Positioned(
                    left: 3.5 * scale,
                    top: 0,
                    width: 40 * scale,
                    height: 79 * scale,
                    child: Image.asset(
                      'assets/shop/gifting/chocolates_hampers/cadbury_silk_box_2x.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Cadbury box upper right edge
                  Positioned(
                    left: 43.5 * scale,
                    top: 0,
                    width: 44.5 * scale,
                    height: 20 * scale,
                    child: Image.asset(
                      'assets/shop/gifting/chocolates_hampers/cadbury_box_edge_2x.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Ferrero Rocher chocolate box
                  Positioned(
                    left: 43.5 * scale,
                    top: 20 * scale,
                    width: 65.5 * scale,
                    height: 59 * scale,
                    child: Image.asset(
                      'assets/shop/gifting/chocolates_hampers/ferrero_rocher_box_2x.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Presentation base
                  Positioned(
                    left: 0,
                    top: 77 * scale,
                    width: 116 * scale,
                    height: 3 * scale,
                    child: Image.asset(
                      'assets/shop/gifting/chocolates_hampers/presentation_base_2x.png',
                      fit: BoxFit.fill,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Golden label background
          Positioned(
            left: 0,
            top: 77 * scale,
            width: 116 * scale,
            height: 58.5 * scale,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFBD594),
                borderRadius: BorderRadius.circular(12 * scale),
              ),
            ),
          ),
          // Offer badge (pink background)
          Positioned(
            left: 0,
            top: 79 * scale,
            width: 116 * scale,
            height: 22.5 * scale,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFDD3D74),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(4 * scale),
                  bottomRight: Radius.circular(4 * scale),
                ),
              ),
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 2 * scale),
              child: Text(
                offerText,
                textAlign: TextAlign.center,
                maxLines: 1,
                style: TextStyle(
                  fontSize: 10.6 * scale,
                  height: 12.72 / 10.6,
                  color: const Color(0xFFFFFFFF),
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          // Category label
          Positioned(
            left: 4 * scale,
            top: 108 * scale,
            width: 108 * scale,
            height: 25 * scale,
            child: Center(
              child: Text(
                categoryLabel,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: TextStyle(
                  fontSize: 10.5 * scale,
                  height: 12.2 / 10.5,
                  color: const Color(0xFF292C28),
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
