import 'package:flutter/material.dart';

import 'data/duplicate_product_recommendation_repository.dart';
import 'data/local_duplicate_product_recommendation_repository.dart';
import 'widgets/duplicate_recommendation_section_view.dart';

/// Duplicated "Ice-cream product recommendations" section — the independent
/// second occurrence of the Figma file `bottom_data`, page `Page 2`, root
/// frame `5:2` (1080 × 1910): the heading ("Indulgent ice-cream you must
/// try" / "Because you bought ice cream tub"), the 3 × 2 grid of the six
/// product cards `5:4`–`5:9` and the "See all products" footer `5:10`.
///
/// Rendered on the Shop screen as the **absolute last** section, after the
/// duplicated category sections. This is deliberately a separate
/// implementation from `IceCreamRecommendationSection`
/// (`lib/Shop/recommendations/`): it owns its data models, repository and
/// widgets end-to-end (`lib/Shop/recommendation_duplicates/`), so the two
/// occurrences of the same Figma UI stay independently configurable and
/// evolvable. Only the identical PNG image crops are reused as assets.
///
/// All content (heading, every product field, footer) is loaded through the
/// injectable [DuplicateProductRecommendationRepository] — by default the
/// bundled Figma data ([LocalDuplicateProductRecommendationRepository]); a
/// future Laravel REST API repository can replace it without touching this
/// file:
///
/// ```dart
/// DuplicateIceCreamRecommendationSection(repository: remoteRepository)
/// ```
class DuplicateIceCreamRecommendationSection extends StatelessWidget {
  const DuplicateIceCreamRecommendationSection({
    super.key,
    this.repository = const LocalDuplicateProductRecommendationRepository(),
  });

  static const double referenceWidth = 1080.0;
  static const String sectionId = 'ice-cream-recommendations-duplicate';

  final DuplicateProductRecommendationRepository repository;

  @override
  Widget build(BuildContext context) => RepaintBoundary(child: _build(context));

  Widget _build(BuildContext context) {
    return DuplicateProductRecommendationView(
      sectionId: sectionId,
      repository: repository,
      referenceWidth: referenceWidth,
    );
  }
}
