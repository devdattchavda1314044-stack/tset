import 'package:flutter/material.dart';

import '../recommendations/data/product_recommendation_repository.dart';
import '../recommendations/widgets/recommendation_section_view.dart';
import 'top_rated_local_data.dart';

/// "Top rated" section for the Home Screen — same UI as the existing
/// ice-cream recommendation section ([ProductRecommendationView]) but with
/// independent section data ([TopRatedLocalRepository]).
///
/// Rendered directly after [IceCreamRecommendationSection] on the Shop home
/// screen (see `lib/Shop/screen.dart`).
class TopRatedSection extends StatelessWidget {
  const TopRatedSection({
    super.key,
    this.repository = const TopRatedLocalRepository(),
  });

  static const double referenceWidth = 1080.0;
  static const String sectionId = 'top-rated-recommendations';

  final ProductRecommendationRepository repository;

  @override
  Widget build(BuildContext context) {
    return ProductRecommendationView(
      sectionId: sectionId,
      repository: repository,
      referenceWidth: referenceWidth,
    );
  }
}
