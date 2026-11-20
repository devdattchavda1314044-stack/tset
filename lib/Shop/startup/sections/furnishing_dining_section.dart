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

  static const String steamerCard =
      'assets/startup/furnishing_dining/steamer_pot_full_card.png';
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
          _card(steamerCard, 34, 642, 316, 676),
          _card(furnishingCard, 384, 642, 316, 320),
          _card(cookwareCard, 734, 642, 316, 320),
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
