import 'package:flutter/material.dart';

import 'festive_category_data.dart';

/// One blue gradient category card of the "Festive Season Essentials"
/// section (Figma card frames `60:20`, `60:23`, `60:26`, `60:29`).
///
/// Card geometry (at the 400px Figma reference width):
/// - Size: 84.444 × 122.963, radius 12.593, clips content.
/// - Auto layout: column, top padding 11.5, gap 11.315.
/// - Vertical gradient: #375591 (0%) → #4164A5 (45%) → #2A4679 (100%).
/// - Label: Montserrat SemiBold 12px, line-height 15.7px (130.833%),
///   white #FFFFFF, centered, exact line breaks preserved.
/// - Artwork: 84.444 × 68.15, bottom edge flush with the card bottom,
///   cropped image fill exported as PNG (displayed with BoxFit.fill).
class FestiveCategoryCard extends StatelessWidget {
  const FestiveCategoryCard({
    super.key,
    required this.data,
    required this.scale,
  });

  /// Geometry scale factor: rendered width / 400 (Figma reference width).
  final double scale;

  final FestiveCategoryData data;

  // Card constants (60:20 et al.)
  static const double _cardW = 84.444;
  static const double _cardH = 122.963;
  static const double _cardRadius = 12.593;
  static const double _cardTopPadding = 11.5;
  static const double _cardGap = 11.315;

  // Label constants (60:21 et al.)
  static const double _labelFontSize = 12.0;
  static const double _labelLineHeight = 15.7;
  static const double _labelBoxH = 32.0;

  // Artwork constants (60:22 et al.): rendered height is derived from the
  // card layout — 122.963 − (11.5 + 32 + 11.315) = 68.148 — and fills the
  // remaining column space so its bottom edge stays flush with the card.

  static const List<Color> _cardGradientColors = [
    Color(0xFF375591), // #375591 @ 0%
    Color(0xFF4164A5), // #4164A5 @ 45%
    Color(0xFF2A4679), // #2A4679 @ 100%
  ];
  static const List<double> _cardGradientStops = [0.0, 0.45, 1.0];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _cardW * scale,
      height: _cardH * scale,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_cardRadius * scale),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: _cardGradientColors,
          stops: _cardGradientStops,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_cardRadius * scale),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Auto-layout top padding (11.5) ───────────────────────────
            SizedBox(height: _cardTopPadding * scale),
            // ── Card label (60:21 et al.): 84.444 × 32 box ───────────────
            SizedBox(
              height: _labelBoxH * scale,
              child: Text(
                data.label,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: _labelFontSize * scale,
                  fontWeight: FontWeight.w600, // Montserrat SemiBold
                  height: _labelLineHeight / _labelFontSize, // 15.7 / 12
                  color: const Color(0xFFFFFFFF),
                ),
              ),
            ),
            // ── Auto-layout gap (11.315) ─────────────────────────────────
            SizedBox(height: _cardGap * scale),
            // ── Product artwork (60:22 et al.) ───────────────────────────
            Expanded(
              child: Image.asset(
                data.asset,
                width: _cardW * scale,
                fit: BoxFit.fill,
                semanticLabel: data.label.replaceAll('\n', ' '),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
