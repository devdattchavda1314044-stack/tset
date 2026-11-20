import 'package:flutter/material.dart';

import '../data/shop_category.dart';
import 'category_card_image.dart';

/// One category card of the Shop "category sections" — Figma card frames
/// `2:7`–`2:28` (Grocery & Kitchen), `2:42`–`2:63` (Snacks & Drinks) and
/// `2:67`–`2:76` (Beauty & Personal Care), file `bottom_data`, page
/// `Page 1`.
///
/// Card geometry at the 1080px Figma reference width (all values scaled by
/// `renderedWidth / 1080`, Figma units multiplied by [scale]):
/// - Artwork: 238 × 243 at (0, 0), corner radius 34, `BoxFit.fill` — the
///   exact per-card crop exported from the Figma artwork rectangles.
/// - Label box: 250 wide at x = −6, y = 250 (its center coincides with the
///   card center), Poppins Medium 30px / 38px line height, #363636,
///   horizontally centered.
/// - Card height: 290 for one-line labels (`2:67`–`2:76`), 324 for two-line
///   labels (`2:7`–`2:28`); each extra label line adds 34px. Card frames
///   are invisible in Figma (no fill); the row height is the tallest card
///   in the row, which reproduces the Figma row heights (324 / 324 / 290).
class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category, required this.scale, this.onTap});

  /// Data for this card — name, image source and visibility come from the
  /// repository; nothing is hardcoded in this widget.
  final ShopCategory category;

  /// Geometry scale factor: rendered width / 1080 (Figma reference width).
  final double scale;

  final VoidCallback? onTap;

  // Card constants (2:7 et al.)
  static const double cardWidth = 238;
  static const double imageHeight = 243;
  static const double imageRadius = 34;

  // Label constants (2:9 et al.)
  static const double labelOffsetX = -6;
  static const double labelTop = 250;
  static const double labelWidth = 250;
  static const double labelFontSize = 30;
  static const double labelLineHeight = 38;

  // Card heights measured in Figma: one-line cards (2:67–2:76) are 290
  // tall, two-line cards (2:7–2:28) are 324 tall.
  static const double _oneLineCardHeight = 290;
  static const double _extraLineCardHeight = 34;

  static const Color _labelColor = Color(0xFF363636);

  /// Card height in design units for a label with [lines] lines.
  static double heightForLines(int lines) {
    return _oneLineCardHeight + _extraLineCardHeight * (lines - 1);
  }

  /// Number of lines the label occupies in the 250px-wide label box at the
  /// Figma reference scale.
  ///
  /// Labels with explicit line breaks (the Figma data) use them directly;
  /// plain-text labels (future API data) are measured against the design
  /// box width so wrapped text still gets a correct card height.
  static int labelLineCount(String label) {
    if (label.contains('\n')) {
      return label.split('\n').length;
    }
    final TextPainter painter = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w500, // Poppins Medium
          fontSize: labelFontSize,
          height: labelLineHeight / labelFontSize,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: labelWidth);
    final int lines = painter.computeLineMetrics().length;
    painter.dispose();
    return lines;
  }

  @override
  Widget build(BuildContext context) {
    final int lines = labelLineCount(category.name);
    final double height = heightForLines(lines);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: cardWidth * scale,
        height: height * scale,
        // The Figma card frames do not clip, and the label box (−6, 250,
        // 250×76) extends past the card bounds exactly as designed.
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // ── Artwork (2:8 et al.): 238 × 243, radius 34 ───────────────
            Positioned(
              left: 0,
              top: 0,
              width: cardWidth * scale,
              height: imageHeight * scale,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(imageRadius * scale),
                child: CategoryCardImage(
                  source: category.image,
                  fit: BoxFit.fill,
                  semanticLabel: category.name.replaceAll('\n', ' '),
                ),
              ),
            ),
            // ── Category label (2:9 et al.): 250 × lines·38 at (−6, 250) ──
            Positioned(
              left: labelOffsetX * scale,
              top: labelTop * scale,
              width: labelWidth * scale,
              height: lines * labelLineHeight * scale,
              child: Text(
                category.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: labelFontSize * scale,
                  fontWeight: FontWeight.w500, // Poppins Medium
                  height: labelLineHeight / labelFontSize, // 38 / 30
                  color: _labelColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
