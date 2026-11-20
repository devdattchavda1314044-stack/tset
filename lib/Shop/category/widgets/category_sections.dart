import 'package:flutter/material.dart';

import '../../category_section_duplicates/duplicate_beauty_personal_care_section.dart';
import '../../category_section_duplicates/duplicate_grocery_kitchen_section.dart';
import '../../category_section_duplicates/duplicate_snacks_drinks_section.dart';
import '../../category_sections/beauty_personal_care_section.dart';
import '../../category_sections/data/shop_category.dart';
import '../../category_sections/grocery_kitchen_section.dart';
import '../../category_sections/snacks_drinks_section.dart';

class CategorySections extends StatelessWidget {
  const CategorySections({super.key, this.onCategoryTap});

  final void Function(ShopCategory category)? onCategoryTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GroceryKitchenSection(onCategoryTap: onCategoryTap),
        SnacksDrinksSection(onCategoryTap: onCategoryTap),
        BeautyPersonalCareSection(onCategoryTap: onCategoryTap),
        DuplicateGroceryKitchenSection(onCategoryTap: onCategoryTap),
        DuplicateSnacksDrinksSection(onCategoryTap: onCategoryTap),
        DuplicateBeautyPersonalCareSection(onCategoryTap: onCategoryTap),
      ],
    );
  }
}
