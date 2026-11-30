import 'package:flutter/material.dart';

import '../category_sections/data/category_section_repository.dart';
import '../category_sections/data/shop_category.dart';
import '../category_sections/widgets/category_section_view.dart';
import 'data/local_duplicate_category_section_repository.dart';

/// Duplicated "Beauty & Personal Care" category section — an exact visual
/// copy of `BeautyPersonalCareSection` (Figma file `bottom_data`, page
/// `Page 1`, section frame `2:5`, 1080 × 398), rendered on the Shop screen
/// directly after [DuplicateSnacksDrinksSection].
///
/// It reuses the very same shared building blocks as the original — the
/// [CategorySectionView] renderer, the [CategorySection] model and the same
/// image asset crops — so cards, dimensions, typography, colors, spacing,
/// borders and corner radii are pixel-identical by construction. The only
/// difference is configuration: it loads its content under the distinct
/// section id `beauty-personal-care-duplicate` through the injectable
/// [CategorySectionRepository] — by default
/// [LocalDuplicateCategorySectionRepository], which serves the identical
/// bundled Figma data (including the verbatim Figma label "Beauty &" of
/// card `2:76`); a future Laravel REST API repository can replace it
/// without touching this file:
///
/// ```dart
/// DuplicateBeautyPersonalCareSection(repository: remoteRepository)
/// ```
class DuplicateBeautyPersonalCareSection extends StatelessWidget {
  const DuplicateBeautyPersonalCareSection({
    super.key,
    this.repository = const LocalDuplicateCategorySectionRepository(),
    this.onCategoryTap,
  });

  static const double referenceWidth = 1080.0;
  static const String sectionId =
      LocalDuplicateCategorySectionRepository.beautyPersonalCareId;

  final CategorySectionRepository repository;
  final void Function(ShopCategory category)? onCategoryTap;

  @override
  Widget build(BuildContext context) => RepaintBoundary(child: _build(context));

  Widget _build(BuildContext context) {
    return CategorySectionView(
      sectionId: sectionId,
      repository: repository,
      referenceWidth: referenceWidth,
      onCategoryTap: onCategoryTap,
    );
  }
}
