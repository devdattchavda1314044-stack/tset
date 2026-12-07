import 'package:flutter/material.dart';

import 'services_chocolates_hampers_card.dart';

/// Gift category card for "Indian Sweets".
///
/// Displays Electrician services with an image slider.
class ServicesIndianSweetsCard extends StatelessWidget {
  const ServicesIndianSweetsCard({
    super.key,
    this.scale = 1.0,
    this.offerText = 'Up to 40% OFF',
    this.categoryLabel = 'Indian Sweets',
  });

  static const double referenceWidth = 138.0;
  static const double referenceHeight = ServicesPromotionalCard.referenceHeight;

  final double scale;
  final String offerText;
  final String categoryLabel;

  @override
  Widget build(BuildContext context) {
    return ServicesPromotionalCard(
      scale: scale,
      imageAssets: const <String>[
        'assets/services/gifting_corner/indian_sweets/electrician_service_2x.png',
        'assets/services/gifting_corner/indian_sweets/electrician_slide_2.png',
        'assets/services/gifting_corner/indian_sweets/electrician_slide_3.png',
      ],
      imageSemanticLabel: 'Electrician services',
      offerText: offerText,
      title: categoryLabel,
      tagline: 'Safe electrical fixes',
    );
  }
}
