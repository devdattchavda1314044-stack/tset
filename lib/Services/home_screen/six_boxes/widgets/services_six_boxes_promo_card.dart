import 'package:flutter/material.dart';

/// Services-specific copy of the two constructed promo boxes from the Startup
/// six-box campaign. Geometry, colours, typography and artwork placement are
/// kept identical to the original section, scaled by [scale].
class ServicesSixBoxesPromoCard extends StatelessWidget {
  const ServicesSixBoxesPromoCard({
    super.key,
    required this.scale,
    required this.x,
    required this.y,
    required this.asset,
    required this.badgePrefix,
    required this.badgeValue,
    required this.title,
    required this.imageWidthFactor,
    required this.imageHeight,
  });

  final double scale;
  final double x;
  final double y;
  final String asset;
  final String badgePrefix;
  final String badgeValue;
  final String title;
  final double imageWidthFactor;
  final double imageHeight;

  static const double cardWidth = 316;
  static const double cardHeight = 320;
  static const double cardRadius = 62;
  static const double badgeTop = 10;
  static const double titleTop = 50;
  static const double badgePaddingHorizontal = 14;
  static const double badgePaddingVertical = 6;
  static const double badgeRadius = 30;
  static const double badgeFontSize = 18;
  static const double titleFontSize = 30;

  @override
  Widget build(BuildContext context) {
    final double inset = cardWidth * (1 - imageWidthFactor) / 2;

    return Positioned(
      left: x * scale,
      top: y * scale,
      width: cardWidth * scale,
      height: cardHeight * scale,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(cardRadius * scale),
        child: ColoredBox(
          color: const Color(0xFFF7D687),
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: <Widget>[
              Positioned(
                left: 0,
                right: 0,
                top: badgeTop * scale,
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        _badge(
                          text: badgePrefix,
                          background: const Color(0xFF3B3B3B),
                          foreground: Colors.white,
                        ),
                        _badge(
                          text: badgeValue,
                          background: const Color(0xFFF7CE44),
                          foreground: const Color(0xFF333333),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: titleTop * scale,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontWeight: FontWeight.w800,
                    fontSize: titleFontSize * scale,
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

  Widget _badge({
    required String text,
    required Color background,
    required Color foreground,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: badgePaddingHorizontal * scale,
        vertical: badgePaddingVertical * scale,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(badgeRadius * scale),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Nunito Sans',
          fontWeight: FontWeight.w800,
          fontSize: badgeFontSize * scale,
          height: 1.0,
          color: foreground,
        ),
      ),
    );
  }
}
