import 'package:flutter/material.dart';

import '../../product_list/navigation_helper.dart';

/// Small product card for "Bedsheets, Decor & Dining".
///
/// Source of truth: Figma file `sub-part`, page `Page 1`, frame `2:2`,
/// card frame `2:14` (117 × 125.5 at x=141.8, y=75, radius 13, clipped).
///
/// Implemented as a responsive widget scaling from the exact Figma design size
/// by [scale]. Text, offer pills and photos stay separate editable widgets.
class BedsheetsDecorDiningCard extends StatelessWidget {
  const BedsheetsDecorDiningCard({
    super.key,
    this.scale = 1.0,
    this.backgroundAsset = kBackgroundAsset,
    this.dinnerPlatesAsset = kDinnerPlatesAsset,
    this.votiveCandleAsset = kVotiveCandleAsset,
    this.beddingAsset = kBeddingAsset,
    this.offerPrefix = 'Starting at',
    this.offerValue = '₹69',
    this.title = 'Bedsheets,\nDecor & Dining',
  });

  static const String kBackgroundAsset =
      'assets/shop/festive/products/bedsheets_decor_dining/card_background.png';
  static const String kDinnerPlatesAsset =
      'assets/shop/festive/products/bedsheets_decor_dining/product_dinner_plates_2x.png';
  static const String kVotiveCandleAsset =
      'assets/shop/festive/products/bedsheets_decor_dining/product_gold_votive_candle_2x.png';
  static const String kBeddingAsset =
      'assets/shop/festive/products/bedsheets_decor_dining/product_folded_green_bedding_2x.png';

  static const double referenceWidth = 117.0;
  static const double referenceHeight = 125.5;
  static const double referenceRadius = 13.0;

  final double scale;
  final String backgroundAsset;
  final String dinnerPlatesAsset;
  final String votiveCandleAsset;
  final String beddingAsset;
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
              width: 81 * scale,
              height: 19.5 * scale,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE4A7),
                  borderRadius: BorderRadius.circular(6 * scale),
                ),
              ),
            ),
            Positioned(
              left: 72 * scale,
              top: 0,
              width: 27 * scale,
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
              width: 50 * scale,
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
              left: 73 * scale,
              top: 5.4 * scale,
              width: 25 * scale,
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
              left: 5 * scale,
              top: 25 * scale,
              width: 107 * scale,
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
              width: 117 * scale,
              height: 32 * scale,
              child: Image.asset(dinnerPlatesAsset, fit: BoxFit.cover),
            ),
            Positioned(
              left: 0,
              top: 91 * scale,
              width: 60 * scale,
              height: 34.5 * scale,
              child: Image.asset(votiveCandleAsset, fit: BoxFit.cover),
            ),
            Positioned(
              left: 60 * scale,
              top: 91 * scale,
              width: 57 * scale,
              height: 34.5 * scale,
              child: Image.asset(beddingAsset, fit: BoxFit.cover),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
