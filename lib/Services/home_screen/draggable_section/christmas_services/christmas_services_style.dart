import 'package:flutter/material.dart';

/// Visual constants shared by the Christmas Services section.
///
/// The section is laid out against a 400 unit wide design canvas, matching the
/// Shop section reference, then scaled with the current available width.
abstract final class ChristmasServicesStyle {
  static const double referenceWidth = 400;

  // Surfaces.
  static const Color contentBackground = Color(0xFF10342A);
  static const Color tabBackdrop = Color(0xFF6D0B1A);
  static const Color tabGradientTop = Color(0xFF8D1224);
  static const Color tabGradientBottom = Color(0xFF740B19);
  static const Color whiteSurface = Color(0xFFFFFCF5);

  // Christmas accents.
  static const Color gold = Color(0xFFD8B36C);
  static const Color goldLight = Color(0xFFF4DDA6);
  static const Color cream = Color(0xFFFFF7E6);
  static const Color mutedCream = Color(0xFFE7D6B4);
  static const Color mutedGreen = Color(0xFFB8CFC1);
  static const Color bookingGreen = Color(0xFF28821E);
  static const Color relatedFill = Color(0xFF164735);
  static const Color relatedBorder = Color(0xFF4F8A69);
  static const Color seeAllText = Color(0xFF353B75);
  static const Color badgeDeep = Color(0xFF0A2A21);
  static const Color badgeTop = Color(0xFF17493A);

  // Provider card.
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color cardTitle = Color(0xFF1B1D1C);
  static const Color cardMuted = Color(0xFF6B7280);
  static const Color cardDivider = Color(0xFFE5E7EB);
  static const Color cardDotInactive = Color(0xFFD4D8DE);
  static const Color cardShadow = Color(0x24000000);

  // Optional legal/footnote copy.
  static const Color sampleNote = Color(0xFF9DB7A6);

  // Banner.
  static const String bannerAsset =
      'assets/services/draggable_section/christmas_services/banner/christmas_banner.png';
  static const double bannerAssetWidth = 1080;
  static const double bannerAssetHeight = 240;
  static const double bannerAspectRatio = bannerAssetWidth / bannerAssetHeight;

  // Section spacing.
  static const double sectionTopGap = 16;
  static const double contentTopGap = 0;
  static const double contentBottomGap = 12;

  // Category menu.
  //
  // Tabs sit edge to edge on one shared baseline. Each slot paints a flared
  // foot that meets its neighbour, so the strip reads as one continuous piece
  // rather than a row of separate rounded containers.
  static const double menuHeight = 66;
  static const double tabHeight = 58;
  static const double selectedTabHeight = 62;
  static const double tabWidth = 118;
  static const double tabSideInset = 4.5;
  static const double tabCornerRadius = 15;
  static const double tabFootHeight = 18;
  static const double selectedTabFlare = 12;
  static const double tabBorderWidth = 0.9;

  // Cards.
  static const double horizontalInset = 12;
  static const double cardWidth = 112;
  static const double cardHeight = 260;
  static const double cardGap = 8;
  static const double cardImageHeight = 112;
  static const double cardCornerRadius = 8;
  static const double cardContentInset = 8;
  static const double carouselTopPadding = 6;
  static const double carouselBottomPadding = 8;

  /// Two complete cards plus a small peek of the third.
  ///
  /// At the 400 unit reference width each card uses roughly 43% of the screen.
  static const double visibleCards = 2.15;

  // See all button.
  static const double seeAllHeight = 40;
  static const double seeAllHorizontalInset = 12;
  static const double seeAllBottomGap = 10;

  /// Internal design scale for a provider card.
  ///
  /// Card contents are drawn on a 112 unit-wide canvas, so the card keeps its
  /// proportions at every screen width while all typography grows with it.
  static double cardScaleFor(double viewportWidth, double sectionScale) {
    final double visibleGaps = (visibleCards - 1) * cardGap * sectionScale;
    final double available =
        viewportWidth - 2 * horizontalInset * sectionScale - visibleGaps;
    return available / (visibleCards * cardWidth);
  }

  static double carouselHeightFor(double cardScale, double sectionScale) {
    return cardHeight * cardScale +
        (carouselTopPadding + carouselBottomPadding) * sectionScale;
  }
}
