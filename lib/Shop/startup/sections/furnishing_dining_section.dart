import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../widgets/header/startup_header.dart';

/// Figma frame `3:13140` — Furnishing and dining campaign (1080×1396).
class FurnishingDiningSection extends StatelessWidget {
  const FurnishingDiningSection({
    super.key,
    required this.scale,
    this.onBack,
  });

  final double scale;
  final VoidCallback? onBack;

  static const double figmaWidth = 1080;
  static const double figmaHeight = 1396;

  static const String steamerProduct =
      'assets/startup/furnishing_dining/steamer_pot.png';
  static const String furnishingProduct =
      'assets/startup/furnishing_dining/furnishing_decor.png';
  static const String furnishingCard =
      'assets/startup/furnishing_dining/furnishing_decor_full_card.png';
  static const String cookwareCard =
      'assets/startup/furnishing_dining/cookware_tools_full_card.png';
  static const String storageCard =
      'assets/startup/furnishing_dining/storage_utilities_full_card.png';
  static const String diningCard =
      'assets/startup/furnishing_dining/dining_serveware_full_card.png';
  static const String dividerOrnament =
      'assets/startup/furnishing_dining/divider_ornament.svg';

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: figmaWidth * scale,
      height: figmaHeight * scale,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: <Widget>[
          const Positioned.fill(
            child: ColoredBox(color: Color(0xFFFEF5E4)),
          ),
          Positioned(
            left: 0,
            top: 0,
            child: StartupHeader(
              scale: scale,
              onBack: onBack,
            ),
          ),
          _promoCard(
            asset: steamerProduct,
            x: 34,
            y: 642,
            badgePrefix: 'Starting at',
            badgeValue: '₹549',
            title: 'Steamer\nPots',
            imageWidthFactor: 0.66,
            imageHeight: 206,
          ),
          _card(furnishingCard, 384, 642, 316, 320),
          _card(cookwareCard, 734, 642, 316, 320),
          _promoCard(
            asset: furnishingProduct,
            x: 34,
            y: 996,
            badgePrefix: 'Up to',
            badgeValue: '70% OFF',
            title: 'Festive\nDecor',
            imageWidthFactor: 0.9,
            imageHeight: 163,
          ),
          _card(storageCard, 384, 996, 316, 320),
          _card(diningCard, 734, 996, 316, 320),
          _buildDivider(),
        ],
      ),
    );
  }

  Widget _card(
    String asset,
    double x,
    double y,
    double w,
    double h,
  ) {
    return Positioned(
      left: x * scale,
      top: y * scale,
      width: w * scale,
      height: h * scale,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(62 * scale),
        child: Image.asset(
          asset,
          fit: BoxFit.fill,
          filterQuality: FilterQuality.high,
        ),
      ),
    );
  }

  /// Builds a 316×320 promo card with the same yellow card language,
  /// typography, border radius and artwork placement as the exported
  /// full-card assets, so all six grid boxes stay visually consistent.
  Widget _promoCard({
    required String asset,
    required double x,
    required double y,
    required String badgePrefix,
    required String badgeValue,
    required String title,
    required double imageWidthFactor,
    required double imageHeight,
  }) {
    const double cardWidth = 316;
    const double cardHeight = 320;
    final double inset = cardWidth * (1 - imageWidthFactor) / 2;

    return Positioned(
      left: x * scale,
      top: y * scale,
      width: cardWidth * scale,
      height: cardHeight * scale,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(62 * scale),
        child: ColoredBox(
          color: const Color(0xFFF7D687),
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: <Widget>[
              Positioned(
                left: 0,
                right: 0,
                top: 10 * scale,
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14 * scale,
                          vertical: 6 * scale,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3B3B3B),
                          borderRadius: BorderRadius.circular(30 * scale),
                        ),
                        child: Text(
                          badgePrefix,
                          style: TextStyle(
                            fontFamily: 'Nunito Sans',
                            fontWeight: FontWeight.w800,
                            fontSize: 18 * scale,
                            height: 1.0,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14 * scale,
                          vertical: 6 * scale,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7CE44),
                          borderRadius: BorderRadius.circular(30 * scale),
                        ),
                        child: Text(
                          badgeValue,
                          style: TextStyle(
                            fontFamily: 'Nunito Sans',
                            fontWeight: FontWeight.w800,
                            fontSize: 18 * scale,
                            height: 1.0,
                            color: const Color(0xFF333333),
                          ),
                        ),
                      ),
                    ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: 50 * scale,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontWeight: FontWeight.w800,
                    fontSize: 30 * scale,
                    height: 1.05,
                    color: const Color(0xFF333333),
                  ),
                ),
              ),
              Positioned(
                left: inset * scale,
                right: inset * scale,
                bottom: 0,
                height: imageHeight * scale,
                child: Image.asset(
                  asset,
                  fit: BoxFit.fill,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Decorative divider background `3:13406` + diamond ornaments.
  Widget _buildDivider() {
    final List<Widget> ornaments = <Widget>[];
    for (double x = -5; x <= 1068; x += 29) {
      ornaments.add(
        Positioned(
          left: x * scale,
          top: 1366 * scale,
          width: 17 * scale,
          height: 17 * scale,
          child: SvgPicture.asset(
            dividerOrnament,
            fit: BoxFit.contain,
          ),
        ),
      );
    }

    return Stack(
      children: <Widget>[
        Positioned(
          left: 0,
          top: 1352 * scale,
          width: 1080 * scale,
          height: 44 * scale,
          child: const ColoredBox(color: Color(0xFFFFE8AF)),
        ),
        ...ornaments,
      ],
    );
  }
}
