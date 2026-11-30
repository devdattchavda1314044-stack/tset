import 'package:flutter/material.dart';

import 'data/category_section_repository.dart';
import 'data/local_category_section_repository.dart';
import 'data/shop_category.dart';
import 'widgets/category_section_view.dart';

/// "Grocery & Kitchen" category section — Figma file `bottom_data`, page
/// `Page 1`, section frame `2:3` (1080 × 833, first child of the root
/// frame `2:2` "Category sections").
///
/// Rendered on the Shop screen immediately after the "Festive Season"
/// essentials section. All content (title, 8 category cards, images) is
/// loaded through the injectable [CategorySectionRepository] — by default
/// the bundled Figma data ([LocalCategorySectionRepository]); a future
/// Laravel REST API repository can replace it without touching this file:
///
/// ```dart
/// GroceryKitchenSection(repository: remoteRepository)
/// ```
class GroceryKitchenSection extends StatelessWidget {
  const GroceryKitchenSection({super.key, this.repository = const LocalCategorySectionRepository(), this.onCategoryTap});

  static const double referenceWidth = 1080.0;
  static const String sectionId = 'grocery-kitchen';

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
