import 'package:flutter/material.dart';

import '../../product_list/navigation_helper.dart';

/// Featured (tall) product card for "Tea Light Candles".
///
/// Source of truth: Figma file `sub-part`, page `Page 1`, frame `2:2`,
/// card frame `2:12` (116.8 × 263 at x=12.5, y=75, radius 13, clipped).
///
/// This tall card spans both rows of the product grid. It is implemented as a
/// responsive widget: [referenceWidth] and [referenceHeight] are the exact
/// Figma design size; the card scales by [scale] while preserving the original
/// absolute positions, cropping, colours and typography.
///
/// Text, price badges and the product image remain separate editable widgets;
/// the card is never flattened into a single bitmap.
class TeaLightCandlesCard extends StatelessWidget {
  const TeaLightCandlesCard({
    super.key,
    this.scale = 1.0,
    this.backgroundAsset = kBackgroundAsset,
    this.productAsset = kProductAsset,
    this.title = 'Diwali Decor',
    this.subtitle = 'Pixel lights at',
    this.subtitlePrice = '₹69',
    this.originalPrice = '₹599',
    this.salePrice = '₹149',
    this.productLabel = 'Tea Light\nCandles',
  });

  static const String kBackgroundAsset =
      'assets/shop/festive/products/tea_light_candles/card_background.png';
  static const String kProductAsset =
      'assets/shop/festive/products/tea_light_candles/product_tea_light_box.png';

  static const double referenceWidth = 116.8;
  static const double referenceHeight = 263.0;
  static const double referenceRadius = 13.0;

  final double scale;
  final String backgroundAsset;
  final String productAsset;
  final String title;
  final String subtitle;
  final String subtitlePrice;
  final String originalPrice;
  final String salePrice;
  final String productLabel;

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
                left: 5 * scale,
                top: 19 * scale,
                width: 107 * scale,
                height: 16 * scale,
                child: _RowText(
                  text: title,
                  fontSize: 13.5 * scale,
                  lineHeight: 15.525 * scale,
                  color: const Color(0xFF292C28),
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                ),
              ),
              Positioned(
                left: 15 * scale,
                top: 35 * scale,
                width: 64 * scale,
                height: 13 * scale,
                child: _RowText(
                  text: subtitle,
                  fontSize: 10.5 * scale,
                  lineHeight: 12.075 * scale,
                  color: const Color(0xFF9C1350),
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                ),
              ),
              Positioned(
                left: 82 * scale,
                top: 36 * scale,
                width: 20 * scale,
                height: 13 * scale,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    subtitlePrice,
                    textAlign: TextAlign.left,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 10.5 * scale,
                      height: 1,
                      color: const Color(0xFF9C1350),
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 41 * scale,
                top: 58 * scale,
                width: 35 * scale,
                height: 29 * scale,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE6AD),
                    borderRadius: BorderRadius.circular(6 * scale),
                  ),
                ),
              ),
              Positioned(
                left: 43 * scale,
                top: 62 * scale,
                width: 31 * scale,
                height: 13 * scale,
                child: Center(
                  child: Text(
                    originalPrice,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 10.5 * scale,
                      height: 12.075 / 10.5,
                      color: const Color(0xFF292C28),
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: const Color(0xFF292C28),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 31 * scale,
                top: 77.8 * scale,
                width: 55 * scale,
                height: 26 * scale,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFB20B43),
                    borderRadius: BorderRadius.circular(6 * scale),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    salePrice,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 15.5 * scale,
                      height: 17.825 / 15.5,
                      color: const Color(0xFFFFFFFF),
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 10 * scale,
                top: 109 * scale,
                width: 97 * scale,
                height: 30 * scale,
                child: _RowText(
                  text: productLabel,
                  fontSize: 12.3 * scale,
                  lineHeight: 14.8 * scale,
                  color: const Color(0xFF292C28),
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                ),
              ),
              Positioned(
                left: 8.5 * scale,
                top: 153.5 * scale,
                width: 100 * scale,
                height: 103.5 * scale,
                child: Image.asset(productAsset, fit: BoxFit.cover),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Small helper that renders centred text, honouring Figma line-height.
class _RowText extends StatelessWidget {
  const _RowText({
    required this.text,
    required this.fontSize,
    required this.lineHeight,
    required this.color,
    required this.fontFamily,
    required this.fontWeight,
  });

  final String text;
  final double fontSize;
  final double lineHeight;
  final Color color;
  final String fontFamily;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        text,
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: fontSize,
          height: lineHeight / fontSize,
          color: color,
          fontFamily: fontFamily,
          fontWeight: fontWeight,
        ),
      ),
    );
  }
}
