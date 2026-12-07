import 'package:flutter/material.dart';

import 'services_chocolates_hampers_card.dart';
import 'services_dry_fruits_card.dart';
import 'services_indian_sweets_card.dart';
import '../../../Shop/product_list/navigation_helper.dart';

/// Services Gifting Corner with the existing heading and offer copy, presented
/// as three premium promotional service cards in a single responsive row.
///
/// The section sits directly below the Winter Sale banner on an icy-blue
/// gradient ([gradientTop] `#EDF6FF` -> [gradientBottom] `#D6E9FF`), so the
/// banner's white edge flows into a pale blue surface without competing with
/// its deep-blue artwork. The heading and both decorative arrows use the
/// deep-blue [accentColor] (`#00439C`).
///
/// The heading begins 14px below the Winter Sale banner, and the card row
/// begins 12px below the heading for a calmer vertical rhythm.
///
/// The cards use a fixed 138px reference width inside a horizontal viewport:
/// two complete cards remain visible at the reference width, with part of the
/// third card inviting a horizontal swipe. Each card keeps its own image
/// PageView, so image swipes and row scrolling remain separate interactions.
class ServicesGiftingCornerSection extends StatelessWidget {
  const ServicesGiftingCornerSection({
    super.key,
    this.chocolatesHampersCard,
    this.dryFruitsCard,
    this.indianSweetsCard,
  });

  static const double referenceWidth = 400.0;
  static const double referenceHeight = 304.0;

  /// Vertical spacing between the banner and the section heading.
  static const double headingTop = 14.0;

  /// Vertical spacing between the heading and the card viewport.
  static const double cardsTop = 12.0;

  /// Side inset inside the horizontal card viewport.
  static const double horizontalInset = 9.0;

  /// Fixed card width, increased from the previous three-column width.
  static const double cardWidth = 138.0;

  /// Gap between adjacent cards.
  static const double gutter = 8.0;

  /// Slightly darker blue directly below the Winter Sale banner.
  static const Color gradientTop = Color(0xFFB8D8F5);

  /// Soft midpoint that keeps the section airy behind the cards.
  static const Color gradientMiddle = Color(0xFFE1EFFF);

  /// White lower edge for a clean transition into the following content.
  static const Color gradientBottom = Color(0xFFFFFFFF);

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[gradientTop, gradientMiddle, gradientBottom],
    stops: <double>[0.0, 0.5, 1.0],
  );

  /// Deep blue used by the title and the decorative arrows.
  static const Color accentColor = Color(0xFF00439C);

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
        final double cardHeight =
            ServicesPromotionalCard.referenceHeight * scale;
        final double gap = gutter * scale;
        final double cardWidth = ServicesGiftingCornerSection.cardWidth * scale;

        return Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(gradient: backgroundGradient),
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              // Left ornament
              Positioned(
                left: 17 * scale,
                top: (headingTop + 4) * scale,
                width: 115 * scale,
                height: 12 * scale,
                child: ColorFiltered(
                  colorFilter: const ColorFilter.mode(
                    accentColor,
                    BlendMode.srcIn,
                  ),
                  child: Image.asset(
                    'assets/services/gifting_corner/heading/left_ornament_2x.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              // Right ornament
              Positioned(
                left: 265 * scale,
                top: (headingTop + 4) * scale,
                width: 108 * scale,
                height: 12 * scale,
                child: ColorFiltered(
                  colorFilter: const ColorFilter.mode(
                    accentColor,
                    BlendMode.srcIn,
                  ),
                  child: Image.asset(
                    'assets/services/gifting_corner/heading/right_ornament_2x.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              // Heading text
              Positioned(
                left: 132 * scale,
                top: headingTop * scale,
                width: 132 * scale,
                height: 21 * scale,
                child: Center(
                  child: MediaQuery.withClampedTextScaling(
                    maxScaleFactor: 1.0,
                    child: Text(
                      'Trending Services',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: 17.5 * scale,
                        height: 21 / 17.5,
                        color: accentColor,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              // Horizontally scrollable promotional cards. The viewport keeps
              // the first two cards complete and reveals the next card edge.
              Positioned(
                left: 0,
                right: 0,
                top: (headingTop + 21 + cardsTop) * scale,
                height: cardHeight,
                child: ClipRect(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalInset * scale,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        SizedBox(
                          width: cardWidth,
                          child: GestureDetector(
                            onTap: () => openProductListScreen(context),
                            behavior: HitTestBehavior.opaque,
                            child:
                                chocolatesHampersCard ??
                                ServicesChocolatesHampersCard(scale: scale),
                          ),
                        ),
                        SizedBox(width: gap),
                        SizedBox(
                          width: cardWidth,
                          child: GestureDetector(
                            onTap: () => openProductListScreen(context),
                            behavior: HitTestBehavior.opaque,
                            child:
                                dryFruitsCard ??
                                ServicesDryFruitsCard(scale: scale),
                          ),
                        ),
                        SizedBox(width: gap),
                        SizedBox(
                          width: cardWidth,
                          child: GestureDetector(
                            onTap: () => openProductListScreen(context),
                            behavior: HitTestBehavior.opaque,
                            child:
                                indianSweetsCard ??
                                ServicesIndianSweetsCard(scale: scale),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
