import 'package:flutter/material.dart';

import '../category_sections/data/category_section_repository.dart';
import '../category_sections/data/shop_category.dart';
import '../category_sections/widgets/category_section_view.dart';
import 'data/local_duplicate_category_section_repository.dart';

/// Duplicated "Grocery & Kitchen" category section — an exact visual copy of
/// `GroceryKitchenSection` (Figma file `bottom_data`, page `Page 1`, section
/// frame `2:3`, 1080 × 833), rendered on the Shop screen directly after the
/// "Ice-cream product recommendations" section.
///
/// It reuses the very same shared building blocks as the original — the
/// [CategorySectionView] renderer, the [CategorySection] model and the same
/// image asset crops — so cards, dimensions, typography, colors, spacing,
/// borders and corner radii are pixel-identical by construction. The only
/// difference is configuration: it loads its content under the distinct
/// section id `grocery-kitchen-duplicate` through the injectable
/// [CategorySectionRepository] — by default
/// [LocalDuplicateCategorySectionRepository], which serves the identical
/// bundled Figma data; a future Laravel REST API repository can replace it
/// without touching this file:
///
/// ```dart
/// DuplicateGroceryKitchenSection(repository: remoteRepository)
/// ```
class DuplicateGroceryKitchenSection extends StatelessWidget {
  const DuplicateGroceryKitchenSection({
    super.key,
    this.repository = const LocalDuplicateCategorySectionRepository(),
    this.onCategoryTap,
  });

  static const double referenceWidth = 1080.0;
  static const String sectionId =
      LocalDuplicateCategorySectionRepository.groceryKitchenId;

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
