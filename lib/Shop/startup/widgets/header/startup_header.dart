import 'package:flutter/material.dart';

import 'startup_header_foreground.dart';

/// Maroon festive header for Startup Phase 1.
///
/// Decorative artwork (maroon fill, bulbs, garland, diamonds, dotted border)
/// is a single Figma-exported image. Foreground controls/text/sponsors are
/// independent overlays.
class StartupHeader extends StatelessWidget {
  const StartupHeader({
    super.key,
    required this.scale,
    this.onBack,
  });

  final double scale;
  final VoidCallback? onBack;

  static const String backgroundAsset =
      'assets/startup/header/header_background.png';

  /// Exported crop height in Figma px (maroon 560 + small cream buffer).
  static const double backgroundFigmaHeight = 600;

  /// Visual header stack height covering sponsors at y=517+70.
  static const double headerStackHeight = 587;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 1080 * scale,
      height: headerStackHeight * scale,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned(
            left: 0,
            top: 0,
            width: 1080 * scale,
            height: backgroundFigmaHeight * scale,
            child: Image.asset(
              backgroundAsset,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
              alignment: Alignment.topCenter,
            ),
          ),
          Positioned.fill(
            child: StartupHeaderForeground(
              scale: scale,
              onBack: onBack,
            ),
          ),
        ],
      ),
    );
  }
}
