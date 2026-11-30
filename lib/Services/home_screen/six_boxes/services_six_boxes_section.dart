import 'package:flutter/material.dart';

import 'widgets/services_six_boxes_divider.dart';
import 'widgets/services_six_boxes_promo_card.dart';

/// Services-specific, independent copy of the six-box campaign section from
/// the Startup screen (Figma frame `3:13140`).
///
/// The original frame places the boxes at y=642 and y=996 because the Startup
/// header occupies y=0..587. The Services home screen already has its own
/// header, so the boxes are re-anchored to y=0 and y=354: every box-to-box
/// distance, size, colour and asset is otherwise unchanged.
class ServicesSixBoxesSection extends StatelessWidget {
  const ServicesSixBoxesSection({super.key});

  static const double figmaWidth = 1080;
  static const double firstRowY = 0;
  static const double rowStep = 354;
  static const double dividerTop = 710;
  static const double sectionHeight = 754;

  static const double firstColumnX = 34;
  static const double secondColumnX = 384;
  static const double thirdColumnX = 734;
  static const double cardWidth = 316;
  static const double cardHeight = 320;
  static const double cardRadius = 62;

  static const Color backgroundColor = Color(0xFFFFFFFF);

  static const String steamerProduct =
      'assets/services/startup/six_boxes/services_startup_steamer_pot.png';
  static const String festiveDecor =
      'assets/services/startup/six_boxes/services_startup_festive_decor.png';
  static const String festiveDecorCard =
      'assets/services/startup/six_boxes/services_startup_festive_decor_full_card.png';
  static const String cookwareCard =
      'assets/services/startup/six_boxes/services_startup_cookware_full_card.png';
  static const String storageCard =
      'assets/services/startup/six_boxes/services_startup_storage_full_card.png';
  static const String diningCard =
      'assets/services/startup/six_boxes/services_startup_dining_full_card.png';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : figmaWidth;
        final double scale = width / figmaWidth;
        final MediaQueryData mq = MediaQuery.of(context);

        return MediaQuery(
          data: mq.copyWith(textScaler: TextScaler.noScaling),
          child: SizedBox(
            width: width,
            height: sectionHeight * scale,
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: <Widget>[
                const Positioned.fill(
                  child: ColoredBox(color: backgroundColor),
                ),
                ServicesSixBoxesPromoCard(
                  scale: scale,
                  x: firstColumnX,
                  y: firstRowY,
                  asset: steamerProduct,
                  badgePrefix: 'Starting at',
                  badgeValue: '₹549',
                  title: 'Steamer\nPots',
                  imageWidthFactor: 0.66,
                  imageHeight: 206,
                ),
                _card(festiveDecorCard, secondColumnX, firstRowY, scale),
                _card(cookwareCard, thirdColumnX, firstRowY, scale),
                ServicesSixBoxesPromoCard(
                  scale: scale,
                  x: firstColumnX,
                  y: rowStep,
                  asset: festiveDecor,
                  badgePrefix: 'Up to',
                  badgeValue: '70% OFF',
                  title: 'Festive\nDecor',
                  imageWidthFactor: 0.9,
                  imageHeight: 163,
                ),
                _card(storageCard, secondColumnX, rowStep, scale),
                _card(diningCard, thirdColumnX, rowStep, scale),
                ServicesSixBoxesDivider(scale: scale, top: dividerTop),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _card(String asset, double x, double y, double scale) {
    return Positioned(
      left: x * scale,
      top: y * scale,
      width: cardWidth * scale,
      height: cardHeight * scale,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(cardRadius * scale),
        child: Image.asset(
          asset,
          fit: BoxFit.fill,
          filterQuality: FilterQuality.high,
        ),
      ),
    );
  }
}
