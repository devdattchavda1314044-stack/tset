import 'package:flutter/material.dart';

import 'services_chocolates_hampers_card.dart';

/// Gift category card for "Dry Fruits".
///
/// Displays Home Cleaning services with an image slider.
class ServicesDryFruitsCard extends StatelessWidget {
  const ServicesDryFruitsCard({
    super.key,
    this.scale = 1.0,
    this.offerText = 'Up to 50% OFF',
    this.categoryLabel = 'Dry Fruits',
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
        'assets/services/gifting_corner/dry_fruits/home_cleaning_service_2x.png',
        'assets/services/gifting_corner/dry_fruits/home_cleaning_slide_2.png',
        'assets/services/gifting_corner/dry_fruits/home_cleaning_slide_3.png',
      ],
      imageSemanticLabel: 'Home cleaning services',
      offerText: offerText,
      title: categoryLabel,
      tagline: 'Deep home cleaning',
    );
  }
}
