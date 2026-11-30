import 'package:flutter/material.dart';

import 'data/category_section_repository.dart';
import 'data/local_category_section_repository.dart';
import 'data/shop_category.dart';
import 'widgets/category_section_view.dart';

/// "Beauty & Personal Care" category section — Figma file `bottom_data`,
/// page `Page 1`, section frame `2:5` (1080 × 398, third child of the root
/// frame `2:2` "Category sections"; the reference screenshot is cropped at
/// the viewport bottom, hence the 7px bottom padding).
///
/// Rendered on the Shop screen directly after [SnacksDrinksSection]. All
/// content (title, 4 category cards, images — including the verbatim
/// Figma label `Beauty &` of card `2:76`) is loaded through the
/// injectable [CategorySectionRepository] — by default the bundled Figma
/// data ([LocalCategorySectionRepository]); a future Laravel REST API
/// repository can replace it without touching this file:
///
/// ```dart
/// BeautyPersonalCareSection(repository: remoteRepository)
/// ```
class BeautyPersonalCareSection extends StatelessWidget {
  const BeautyPersonalCareSection({
    super.key,
    this.repository = const LocalCategorySectionRepository(),
    this.onCategoryTap,
  });

  static const double referenceWidth = 1080.0;
  static const String sectionId = 'beauty-personal-care';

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
