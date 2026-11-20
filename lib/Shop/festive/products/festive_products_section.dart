import 'package:flutter/material.dart';

import 'appliances_gadgets_card.dart';
import 'artisanal_gift_boxes_card.dart';
import 'bedsheets_decor_dining_card.dart';
import 'halloween_party_card.dart';
import 'tea_light_candles_card.dart';

/// Merged 2-row × 3-column festive product cards section from Figma frame `2:2`.
///
/// Layout in Figma frame `2:2` (400 × 350, background #FDF3DB):
/// - Advertisement header band occupies y: 0..68 (Task 3.2.1).
/// - Five product cards section occupies y: 68..350 (Task 3.2.2).
///   - Reference width: 400.0, reference height: 282.0 (350 - 68).
///   - Top margin to row 1: 7.0 (75 - 68).
///   - Top margin to row 2: 145.0 (213 - 68).
///
/// Five cards arrangement:
/// - Tea Light Candles (`2:12`): left=12.5, top=7.0 (75), w=116.8, h=263.0 (spans both rows)
/// - Bedsheets, Decor & Dining (`2:14`): left=141.8, top=7.0 (75), w=117.0, h=125.5
/// - Artisanal Gift Boxes (`2:16`): left=270.7, top=7.0 (75), w=116.8, h=125.5
/// - Appliances & Gadgets (`2:18`): left=141.8, top=145.0 (213), w=117.0, h=125.0
/// - Halloween Party (`2:20`): left=270.7, top=145.0 (213), w=116.8, h=125.5
class FestiveProductsSection extends StatelessWidget {
  const FestiveProductsSection({
    super.key,
    this.backgroundColor = const Color(0xFFFDF3DB),
    this.teaLightCandlesCard,
    this.bedsheetsDecorDiningCard,
    this.artisanalGiftBoxesCard,
    this.appliancesGadgetsCard,
    this.halloweenPartyCard,
  });

  static const double referenceWidth = 400.0;
  static const double referenceHeight = 282.0;

  final Color backgroundColor;
  final Widget? teaLightCandlesCard;
  final Widget? bedsheetsDecorDiningCard;
  final Widget? artisanalGiftBoxesCard;
  final Widget? appliancesGadgetsCard;
  final Widget? halloweenPartyCard;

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
              Positioned(
                left: 12.5 * scale,
                top: 7.0 * scale,
                child: teaLightCandlesCard ?? TeaLightCandlesCard(scale: scale),
              ),
              Positioned(
                left: 141.8 * scale,
                top: 7.0 * scale,
                child:
                    bedsheetsDecorDiningCard ??
                    BedsheetsDecorDiningCard(scale: scale),
              ),
              Positioned(
                left: 270.7 * scale,
                top: 7.0 * scale,
                child:
                    artisanalGiftBoxesCard ??
                    ArtisanalGiftBoxesCard(scale: scale),
              ),
              Positioned(
                left: 141.8 * scale,
                top: 145.0 * scale,
                child:
                    appliancesGadgetsCard ??
                    AppliancesGadgetsCard(scale: scale),
              ),
              Positioned(
                left: 270.7 * scale,
                top: 145.0 * scale,
                child: halloweenPartyCard ?? HalloweenPartyCard(scale: scale),
              ),
            ],
          ),
        );
      },
    );
  }
}
