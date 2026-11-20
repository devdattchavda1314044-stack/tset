import 'package:flutter/material.dart';

import '../../product_list/navigation_helper.dart';

/// Small product card for "Artisanal Gift Boxes".
///
/// Source of truth: Figma file `sub-part`, page `Page 1`, frame `2:2`,
/// card frame `2:16` (116.8 × 125.5 at x=270.7, y=75, radius 13, clipped).
///
/// Implemented as a responsive widget scaling from the exact Figma design size
/// by [scale]. Text, offer pills and photos stay separate editable widgets.
class ArtisanalGiftBoxesCard extends StatelessWidget {
  const ArtisanalGiftBoxesCard({
    super.key,
    this.scale = 1.0,
    this.backgroundAsset = kBackgroundAsset,
    this.perfumeAsset = kPerfumeAsset,
    this.happyBoxAsset = kHappyBoxAsset,
    this.incenseAsset = kIncenseAsset,
    this.offerPrefix = 'Up to',
    this.offerValue = '70% OFF',
    this.title = 'Artisanal\nGift Boxes',
  });

  static const String kBackgroundAsset =
      'assets/shop/festive/products/artisanal_gift_boxes/card_background.png';
  static const String kPerfumeAsset =
      'assets/shop/festive/products/artisanal_gift_boxes/product_perfume_candle_gifts_2x.png';
  static const String kHappyBoxAsset =
      'assets/shop/festive/products/artisanal_gift_boxes/product_happy_diwali_gift_box_2x.png';
  static const String kIncenseAsset =
      'assets/shop/festive/products/artisanal_gift_boxes/product_incense_festive_sweets_2x.png';

  static const double referenceWidth = 116.8;
  static const double referenceHeight = 125.5;
  static const double referenceRadius = 13.0;

  final double scale;
  final String backgroundAsset;
  final String perfumeAsset;
  final String happyBoxAsset;
  final String incenseAsset;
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
              width: 40 * scale,
              height: 66.5 * scale,
              child: Image.asset(perfumeAsset, fit: BoxFit.cover),
            ),
            Positioned(
              left: 40 * scale,
              top: 59 * scale,
              width: 46 * scale,
              height: 66.5 * scale,
              child: Image.asset(happyBoxAsset, fit: BoxFit.cover),
            ),
            Positioned(
              left: 86 * scale,
              top: 59 * scale,
              width: 30.8 * scale,
              height: 66.5 * scale,
              child: Image.asset(incenseAsset, fit: BoxFit.cover),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
