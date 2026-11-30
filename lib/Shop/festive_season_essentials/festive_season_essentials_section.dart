import 'package:flutter/material.dart';

import 'festive_category_card.dart';
import 'festive_category_data.dart';
import '../product_list/navigation_helper.dart';

/// "Festive Season Essentials" campaign section — Figma frame `60:2`
/// (file `sub-part`, page `Page 2` / `58:2`, 400 × 206).
///
/// Layout (auto-layout column, gap 5.4, bottom padding 15.6, clipped):
///   • Campaign heading (60:3): 400 × 62, Y=0. Free-positioned children:
///       - Campaign tagline (60:6): 200 × 11, X=100, Y=13.5.
///         "YOUR GO-TO ESSENTIALS FOR THE", Montserrat Medium 9.4px,
///         #3F659C, centered.
///       - Festive Season title (60:7): 183 × 39, X=108.5, Y=21.6.
///         "Festive Season", DM Serif Display Regular 28.4px,
///         letter-spacing 0.05px, #153687, centered.
///       - Left festive ornament (60:8): 58.52 × 24.07, X=33.33, Y=28.89.
///       - Right festive ornament (60:9): 58.52 × 24.07, X=307.04, Y=28.89.
///         Both use the exact Figma image fills (cropped) exported as PNGs.
///   • Essentials categories (60:4): 400 × 123, Y=67.4.
///     Horizontal row, centered, gap 12.222, horizontal padding 12.593.
///     Four gradient category cards (84.444 × 122.963, radius 12.593) in
///     Figma order: Get Ready, Home Cleaning, Cooking Essentials, House Party.
///
/// Rendered size: 400 × 206 at the reference width, scaled linearly.
class FestiveSeasonEssentialsSection extends StatelessWidget {
  const FestiveSeasonEssentialsSection({super.key});

  static const double referenceWidth = 400.0;
  static const double referenceHeight = 206.0;

  // Root auto-layout constants (60:2)
  static const double _rootGap = 5.4;
  static const double _rootBottomPadding = 15.6;

  static const List<Color> _rootGradientColors = [
    Color(0xFFFFFFFF), // #FFFFFF @ 0%
    Color(0xFFFEF4DB), // #FEF4DB @ 25%
    Color(0xFFFEF4DB), // #FEF4DB @ 100%
  ];
  static const List<double> _rootGradientStops = [0.0, 0.25, 1.0];

  // Campaign heading constants (60:3)
  static const double _headingH = 62.0;

  // Tagline constants (60:6)
  static const String _taglineText = 'YOUR GO-TO ESSENTIALS FOR THE';
  static const double _taglineX = 100.0;
  static const double _taglineY = 13.5;
  static const double _taglineW = 200.0;
  static const double _taglineH = 11.0;
  static const double _taglineFontSize = 9.4;
  static const Color _taglineColor = Color(0xFF3F659C);

  // Title constants (60:7)
  static const String _titleText = 'Festive Season';
  static const double _titleX = 108.5;
  static const double _titleY = 21.6;
  static const double _titleW = 183.0;
  static const double _titleH = 39.0;
  static const double _titleFontSize = 28.4;
  static const double _titleLetterSpacing = 0.05;
  static const Color _titleColor = Color(0xFF153687);

  // Ornament constants (60:8 / 60:9)
  static const double _ornamentW = 58.52;
  static const double _ornamentH = 24.07;
  static const double _leftOrnamentX = 33.33;
  static const double _rightOrnamentX = 307.04;
  static const double _ornamentY = 28.89;
  static const String _leftOrnamentAsset =
      'assets/shop/festive_season_essentials/left_ornament_2x.png';
  static const String _rightOrnamentAsset =
      'assets/shop/festive_season_essentials/right_ornament_2x.png';

  // Categories constants (60:4)
  static const double _categoriesH = 123.0;
  static const double _categoriesGap = 12.222;
  static const double _categoriesPaddingH = 12.593;

  @override
  Widget build(BuildContext context) => RepaintBoundary(child: _build(context));

  Widget _build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : referenceWidth;
        final double scale = width / referenceWidth;

        return Container(
          width: width,
          height: referenceHeight * scale,
          clipBehavior: Clip.hardEdge,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: _rootGradientColors,
              stops: _rootGradientStops,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Campaign heading (60:3): 400 × 62 ────────────────────────
              SizedBox(
                height: _headingH * scale,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // ── Campaign tagline (60:6) ───────────────────────────
                    Positioned(
                      left: _taglineX * scale,
                      top: _taglineY * scale,
                      width: _taglineW * scale,
                      height: _taglineH * scale,
                      child: Text(
                        _taglineText,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: _taglineFontSize * scale,
                          fontWeight: FontWeight.w500, // Montserrat Medium
                          height: _taglineH / _taglineFontSize, // 11 / 9.4
                          color: _taglineColor,
                        ),
                      ),
                    ),
                    // ── Festive Season title (60:7) ───────────────────────
                    Positioned(
                      left: _titleX * scale,
                      top: _titleY * scale,
                      width: _titleW * scale,
                      height: _titleH * scale,
                      child: Text(
                        _titleText,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: 'DM Serif Display',
                          fontSize: _titleFontSize * scale,
                          fontWeight: FontWeight.w400, // Regular
                          height: _titleH / _titleFontSize, // 39 / 28.4
                          letterSpacing: _titleLetterSpacing * scale,
                          color: _titleColor,
                        ),
                      ),
                    ),
                    // ── Left festive ornament (60:8) ──────────────────────
                    Positioned(
                      left: _leftOrnamentX * scale,
                      top: _ornamentY * scale,
                      width: _ornamentW * scale,
                      height: _ornamentH * scale,
                      child: Image.asset(
                        _leftOrnamentAsset,
                        fit: BoxFit.fill,
                        semanticLabel: 'Left festive ornament',
                      ),
                    ),
                    // ── Right festive ornament (60:9) ─────────────────────
                    Positioned(
                      left: _rightOrnamentX * scale,
                      top: _ornamentY * scale,
                      width: _ornamentW * scale,
                      height: _ornamentH * scale,
                      child: Image.asset(
                        _rightOrnamentAsset,
                        fit: BoxFit.fill,
                        semanticLabel: 'Right festive ornament',
                      ),
                    ),
                  ],
                ),
              ),
              // ── Root auto-layout gap (5.4) ───────────────────────────────
              SizedBox(height: _rootGap * scale),
              // ── Essentials categories (60:4): 400 × 123 ──────────────────
              SizedBox(
                height: _categoriesH * scale,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: _categoriesPaddingH * scale,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (
                        int i = 0;
                        i < kFestiveSeasonCategories.length;
                        i++
                      ) ...[
                        if (i > 0) SizedBox(width: _categoriesGap * scale),
                        GestureDetector(
                          onTap: () => openProductListScreen(context),
                          behavior: HitTestBehavior.opaque,
                          child: FestiveCategoryCard(
                            data: kFestiveSeasonCategories[i],
                            scale: scale,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              // ── Root bottom padding (15.6) ───────────────────────────────
              SizedBox(height: _rootBottomPadding * scale),
            ],
          ),
        );
      },
    );
  }
}
