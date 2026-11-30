import 'package:flutter/material.dart';

/// Startup "Deal of Day" banner.
///
/// Mirrors the Home Screen Weekend Party Deals banner exactly (same artwork,
/// geometry, colors and typography) with the section heading changed to
/// "Deal of Day".
class DealOfDayBanner extends StatelessWidget {
  const DealOfDayBanner({
    super.key,
    this.backgroundColor = const Color(0xFFFFEDC2),
    this.upperBorderAsset = kUpperBorderAsset,
    this.lowerSurfaceAsset = kLowerSurfaceAsset,
    this.leftIllustrationAsset = kLeftIllustrationAsset,
    this.rightIllustrationAsset = kRightIllustrationAsset,
  });

  static const String kUpperBorderAsset =
      'assets/shop/weekend_party_deals/background_upper_ornamental_border.png';
  static const String kLowerSurfaceAsset =
      'assets/shop/weekend_party_deals/background_lower_cream_gold_surface.png';
  static const String kLeftIllustrationAsset =
      'assets/shop/weekend_party_deals/illustration_playing_cards_champagne.png';
  static const String kRightIllustrationAsset =
      'assets/shop/weekend_party_deals/illustration_glowing_candle_halloween_pumpkin.png';
  static const double referenceWidth = 400.0;
  static const double referenceHeight = 98.0;

  final Color backgroundColor;
  final String upperBorderAsset;
  final String lowerSurfaceAsset;
  final String leftIllustrationAsset;
  final String rightIllustrationAsset;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double scale = width / referenceWidth;

        return SizedBox(
          width: width,
          height: referenceHeight * scale,
          child: DecoratedBox(
            decoration: BoxDecoration(color: backgroundColor),
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: <Widget>[
                Positioned(
                  left: 0,
                  top: 0,
                  width: 400 * scale,
                  height: 44 * scale,
                  child: Image.asset(upperBorderAsset, fit: BoxFit.fill),
                ),
                Positioned(
                  left: 78 * scale,
                  top: 44 * scale,
                  width: 246 * scale,
                  height: 38 * scale,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[Color(0xFFF7E2A7), Color(0xFFFFEDC2)],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 78 * scale,
                  top: 82 * scale,
                  width: 246 * scale,
                  height: 16 * scale,
                  child: Image.asset(lowerSurfaceAsset, fit: BoxFit.fill),
                ),
                Positioned(
                  left: 0,
                  top: 44 * scale,
                  width: 78 * scale,
                  height: 54 * scale,
                  child: Image.asset(leftIllustrationAsset, fit: BoxFit.fill),
                ),
                Positioned(
                  left: 324 * scale,
                  top: 44 * scale,
                  width: 76 * scale,
                  height: 54 * scale,
                  child: Image.asset(rightIllustrationAsset, fit: BoxFit.fill),
                ),
                Positioned(
                  left: 94 * scale,
                  top: 44 * scale,
                  width: 95 * scale,
                  height: 36 * scale,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    alignment: Alignment.center,
                    child: Text(
                      'Deal',
                      style: TextStyle(
                        color: const Color(0xFF900A35),
                        fontFamily: 'serif',
                        fontSize: 31 * scale,
                        fontWeight: FontWeight.w700,
                        height: 36 / 31,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 189 * scale,
                  top: 44 * scale,
                  width: 119 * scale,
                  height: 36 * scale,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    alignment: Alignment.center,
                    child: Text(
                      'of Day',
                      style: TextStyle(
                        color: const Color(0xFF900A35),
                        fontFamily: 'serif',
                        fontSize: 31 * scale,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w700,
                        height: 36 / 31,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
