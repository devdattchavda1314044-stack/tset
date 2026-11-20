import 'package:flutter/material.dart';

/// Figma `Sponsor brands` frame `3:13273` (685×70 @198,517).
///
/// Rendered as the original exported composition so brand order, sizes,
/// and spacing stay pixel-accurate without inventing logos.
class StartupSponsorBrands extends StatelessWidget {
  const StartupSponsorBrands({super.key, required this.scale});

  final double scale;

  static const String asset =
      'assets/startup/sponsors/sponsor_brands_bar.png';

  static const double figmaX = 198;
  static const double figmaY = 517;
  static const double figmaW = 685;
  static const double figmaH = 70;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: figmaX * scale,
      top: figmaY * scale,
      width: figmaW * scale,
      height: figmaH * scale,
      child: Image.asset(
        asset,
        fit: BoxFit.fill,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
