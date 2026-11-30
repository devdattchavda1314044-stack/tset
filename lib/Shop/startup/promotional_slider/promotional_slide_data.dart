import 'package:flutter/material.dart';

/// Content of one Startup promotional slide.
class PromotionalSlideData {
  const PromotionalSlideData({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    required this.imageAsset,
    required this.gradientStart,
    required this.gradientEnd,
    this.imageAlignment = Alignment.center,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final String ctaLabel;
  final String imageAsset;
  final Color gradientStart;
  final Color gradientEnd;
  final Alignment imageAlignment;
}

/// The three Startup promotional slides.
///
/// The slider loops over this list in both directions, so the order is also
/// the forward/backward navigation order.
abstract final class PromotionalSlides {
  static const List<PromotionalSlideData> items = <PromotionalSlideData>[
    PromotionalSlideData(
      eyebrow: 'FESTIVE SALE',
      title: 'Up to 80% off\nhome makeover',
      subtitle: 'Furnishing & decor picks from ₹199',
      ctaLabel: 'Shop now',
      imageAsset:
          'assets/startup/furnishing_dining/furnishing_decor.png',
      gradientStart: Color(0xFF500021),
      gradientEnd: Color(0xFF850C30),
      imageAlignment: Alignment.center,
    ),
    PromotionalSlideData(
      eyebrow: 'CRAZY DEALS',
      title: 'Steamer pots\nfrom ₹549',
      subtitle: 'Steam, serve and save every day',
      ctaLabel: 'Shop now',
      imageAsset: 'assets/startup/furnishing_dining/steamer_pot.png',
      gradientStart: Color(0xFF0E3B2E),
      gradientEnd: Color(0xFF1F6B4A),
      imageAlignment: Alignment.center,
    ),
    PromotionalSlideData(
      eyebrow: 'DINING EDIT',
      title: 'Serveware sets\nfrom ₹199',
      subtitle: 'Dinner-ready picks for every table',
      ctaLabel: 'Shop now',
      imageAsset:
          'assets/startup/furnishing_dining/dining_serveware.png',
      gradientStart: Color(0xFF1B2A4A),
      gradientEnd: Color(0xFF3E4C87),
      imageAlignment: Alignment.center,
    ),
  ];
}
