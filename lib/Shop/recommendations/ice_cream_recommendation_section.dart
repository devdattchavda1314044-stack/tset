import 'package:flutter/material.dart';

import 'data/local_product_recommendation_repository.dart';
import 'data/product_recommendation_repository.dart';
import 'widgets/recommendation_section_view.dart';

/// "Ice-cream product recommendations" section — Figma file `bottom_data`,
/// page `Page 2`, root frame `5:2` (1080 × 1910): the heading
/// ("Indulgent ice-cream you must try" / "Because you bought ice cream
/// tub"), the 3 × 2 grid of the six product cards `5:4`–`5:9` and the
/// "See all products" footer `5:10`.
///
/// Rendered on the Shop screen directly after [BeautyPersonalCareSection].
/// All content (heading, every product field, footer) is loaded through
/// the injectable [ProductRecommendationRepository] — by default the
/// bundled Figma data ([LocalProductRecommendationRepository]); a future
/// Laravel REST API repository can replace it without touching this file:
///
/// ```dart
/// IceCreamRecommendationSection(repository: remoteRepository)
/// ```
class IceCreamRecommendationSection extends StatelessWidget {
  const IceCreamRecommendationSection({
    super.key,
    this.repository = const LocalProductRecommendationRepository(),
  });

  static const double referenceWidth = 1080.0;
  static const String sectionId = 'ice-cream-recommendations';

  final ProductRecommendationRepository repository;

  @override
  Widget build(BuildContext context) => RepaintBoundary(child: _build(context));

  Widget _build(BuildContext context) {
    return ProductRecommendationView(
      sectionId: sectionId,
      repository: repository,
      referenceWidth: referenceWidth,
    );
  }
}
