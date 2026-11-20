import 'package:flutter/material.dart';

import '../../product_list/navigation_helper.dart';

/// Small product card for "Halloween Party".
///
/// Source of truth: Figma file `sub-part`, page `Page 1`, frame `2:2`,
/// card frame `2:20` (116.8 × 125 at x=270.7, y=213, radius 13, clipped).
///
/// Implemented as a responsive widget scaling from the exact Figma design size
/// by [scale]. Text, offer pills and photos stay separate editable widgets.
class HalloweenPartyCard extends StatelessWidget {
  const HalloweenPartyCard({
    super.key,
    this.scale = 1.0,
    this.backgroundAsset = kBackgroundAsset,
    this.candyAsset = kCandyAsset,
    this.skeletonAsset = kSkeletonAsset,
    this.offerPrefix = 'Up to',
    this.offerValue = '85% OFF',
    this.title = 'Halloween\nParty',
  });

  static const String kBackgroundAsset =
      'assets/shop/festive/products/halloween_party/card_background.png';
  static const String kCandyAsset =
      'assets/shop/festive/products/halloween_party/product_halloween_candy_pumpkin_2x.png';
  static const String kSkeletonAsset =
      'assets/shop/festive/products/halloween_party/product_skeleton_costume_2x.png';

  static const double referenceWidth = 116.8;
  static const double referenceHeight = 125.0;
  static const double referenceRadius = 13.0;

  final double scale;
  final String backgroundAsset;
  final String candyAsset;
  final String skeletonAsset;
  final String offerPrefix;
  final String offerValue;
  final String title;

  @override
  Widget build(BuildContext context) {
    final double w = referenceWidth * scale;
    final double h = referenceHeight * scale;
    return GestureDetector(
      onTap: () => openProductListScreen(context),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
      width: w,
      height: h,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(referenceRadius * scale),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(backgroundAsset, fit: BoxFit.cover),
            Positioned(
              left: 18 * scale,
              top: 0,
              width: 80.8 * scale,
              height: 19.5 * scale,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE4A7),
                  borderRadius: BorderRadius.circular(6 * scale),
                ),
              ),
            ),
            Positioned(
              left: 52 * scale,
              top: 0,
              width: 46.8 * scale,
              height: 19.5 * scale,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFB30740),
                  borderRadius: BorderRadius.circular(5 * scale),
                ),
              ),
            ),
            Positioned(
              left: 20 * scale,
              top: 5.4 * scale,
              width: 30 * scale,
              height: 10 * scale,
              child: Center(
                child: Text(
                  offerPrefix,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 8.3 * scale,
                    height: 9.545 / 8.3,
                    color: const Color(0xFF292C28),
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 53 * scale,
              top: 5.4 * scale,
              width: 44.8 * scale,
              height: 10 * scale,
              child: Center(
                child: Text(
                  offerValue,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 8.3 * scale,
                    height: 9.545 / 8.3,
                    color: const Color(0xFFFFFFFF),
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 4 * scale,
              top: 25 * scale,
              width: 109 * scale,
              height: 29 * scale,
              child: Center(
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.7 * scale,
                    height: 14.3 / 12.7,
                    color: const Color(0xFF292C28),
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 59 * scale,
              width: 65 * scale,
              height: 66 * scale,
              child: Image.asset(candyAsset, fit: BoxFit.cover),
            ),
            Positioned(
              left: 65 * scale,
              top: 59 * scale,
              width: 51.8 * scale,
              height: 66 * scale,
              child: Image.asset(skeletonAsset, fit: BoxFit.cover),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
