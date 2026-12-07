import 'package:flutter/material.dart';

/// Content of one Services promotional slide.
class ServicesSliderSlideData {
  const ServicesSliderSlideData({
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

/// The three Services promotional slides.
///
/// The slider loops over this list in both directions, so the order is also
/// the forward/backward navigation order. Images reuse existing Services
/// provider photography from the Christmas Services assets.
abstract final class ServicesSlides {
  static const List<ServicesSliderSlideData> items = <ServicesSliderSlideData>[
    ServicesSliderSlideData(
      eyebrow: 'HOME CLEANING',
      title: 'Deep clean\nfrom ₹199',
      subtitle: 'Trusted pros for a spotless home',
      ctaLabel: 'Book now',
      imageAsset: 'assets/services/draggable_section/christmas_services/providers/cleaning_2.jpg',
      gradientStart: Color(0xFF0E3B2E),
      gradientEnd: Color(0xFF1F6B4A),
      imageAlignment: Alignment.center,
    ),
    ServicesSliderSlideData(
      eyebrow: 'BEAUTY & SALON',
      title: 'Salon care\nfrom ₹299',
      subtitle: 'At-home beauty and grooming',
      ctaLabel: 'Book now',
      imageAsset: 'assets/services/draggable_section/christmas_services/providers/event_2.jpg',
      gradientStart: Color(0xFF3A1230),
      gradientEnd: Color(0xFF7A2A5A),
      imageAlignment: Alignment.center,
    ),
    ServicesSliderSlideData(
      eyebrow: 'QUICK REPAIRS',
      title: 'Electricians\nfrom ₹99',
      subtitle: 'Safe fixes, same-day service',
      ctaLabel: 'Book now',
      imageAsset: 'assets/services/draggable_section/christmas_services/providers/electrician_2.jpg',
      gradientStart: Color(0xFF1B2A4A),
      gradientEnd: Color(0xFF3E4C87),
      imageAlignment: Alignment.center,
    ),
  ];
}
