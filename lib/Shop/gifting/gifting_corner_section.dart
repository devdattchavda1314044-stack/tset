import 'package:flutter/material.dart';

import 'chocolates_hampers_card.dart';
import 'dry_fruits_card.dart';
import 'indian_sweets_card.dart';
import '../product_list/navigation_helper.dart';

/// Gifting Corner section with heading ornaments and three gift category cards.
///
/// Source of truth: Figma file `sub-part`, page `Page 1`, frame `2:3`
/// ("02 · Gifting corner — editable").
///
/// Layout in Figma frame `2:3` (400 × 192, background #FDF3DB):
/// - Heading ornaments and text at y: 9-25
/// - Three gift cards section at y: 47-182.5
///   - Reference width: 400.0, reference height: 192.0
///
/// Three cards arrangement:
/// - Chocolates & Hampers (`2:58`): left=13, top=47, w=116, h=135.5
/// - Dry Fruits (`2:69`): left=142, top=47, w=116, h=135.5
/// - Indian Sweets (`2:80`): left=271, top=47, w=116.5, h=135.5
class GiftingCornerSection extends StatelessWidget {
  const GiftingCornerSection({
    super.key,
    this.backgroundColor = const Color(0xFFFDF3DB),
    this.chocolatesHampersCard,
    this.dryFruitsCard,
    this.indianSweetsCard,
  });

  static const double referenceWidth = 400.0;
  static const double referenceHeight = 192.0;

  final Color backgroundColor;
  final Widget? chocolatesHampersCard;
  final Widget? dryFruitsCard;
  final Widget? indianSweetsCard;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double scale = width / referenceWidth;
        final double height = referenceHeight * scale;

        return Container(
          width: width,
          height: height,
          color: backgroundColor,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Left ornament
              Positioned(
                left: 17 * scale,
                top: 13 * scale,
                width: 115 * scale,
                height: 12 * scale,
                child: Image.asset(
                  'assets/shop/gifting/heading/left_ornament_2x.png',
                  fit: BoxFit.contain,
                ),
              ),
              // Right ornament
              Positioned(
                left: 265 * scale,
                top: 13 * scale,
                width: 108 * scale,
                height: 12 * scale,
                child: Image.asset(
                  'assets/shop/gifting/heading/right_ornament_2x.png',
                  fit: BoxFit.contain,
                ),
              ),
              // Heading text
              Positioned(
                left: 132 * scale,
                top: 9 * scale,
                width: 132 * scale,
                height: 21 * scale,
                child: Center(
                  child: Text(
                    'Gifting Corner',
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 17.5 * scale,
                      height: 21 / 17.5,
                      color: const Color(0xFFB4073D),
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              // Chocolates & Hampers card
              Positioned(
                left: 13 * scale,
                top: 47 * scale,
                child: GestureDetector(
                  onTap: () => openProductListScreen(context),
                  behavior: HitTestBehavior.opaque,
                  child:
                      chocolatesHampersCard ??
                      ChocolatesHampersCard(scale: scale),
                ),
              ),
              // Dry Fruits card
              Positioned(
                left: 142 * scale,
                top: 47 * scale,
                child: GestureDetector(
                  onTap: () => openProductListScreen(context),
                  behavior: HitTestBehavior.opaque,
                  child: dryFruitsCard ?? DryFruitsCard(scale: scale),
                ),
              ),
              // Indian Sweets card
              Positioned(
                left: 271 * scale,
                top: 47 * scale,
                child: GestureDetector(
                  onTap: () => openProductListScreen(context),
                  behavior: HitTestBehavior.opaque,
                  child: indianSweetsCard ?? IndianSweetsCard(scale: scale),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
