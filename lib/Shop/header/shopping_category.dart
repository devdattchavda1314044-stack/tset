/// Category entry for Figma Shopping categories (98:42).
class ShoppingCategory {
  const ShoppingCategory({
    required this.label,
    required this.iconAsset,
    this.isSelected = false,
  });

  final String label;
  final String iconAsset;
  final bool isSelected;
}

/// Exact Figma order from node 98:42.
const List<ShoppingCategory> kShoppingCategories = [
  ShoppingCategory(
    label: 'All',
    iconAsset: 'assets/header/category_all.png',
    isSelected: true,
  ),
  ShoppingCategory(
    label: 'Party',
    iconAsset: 'assets/header/category_party.png',
  ),
  ShoppingCategory(
    label: 'Electronics',
    iconAsset: 'assets/header/category_electronics.png',
  ),
  ShoppingCategory(
    label: 'Beauty',
    iconAsset: 'assets/header/category_beauty.png',
  ),
  ShoppingCategory(
    label: 'Gifting',
    iconAsset: 'assets/header/category_gifting.png',
  ),
  ShoppingCategory(
    label: 'Decor',
    iconAsset: 'assets/header/category_decor.png',
  ),
];

bool isCategoryMatching(String categoryLabel, String selectedCategory) {
  if (categoryLabel == selectedCategory) return true;
  if (categoryLabel == 'Beauty' && selectedCategory == 'Beauty & Personal Care') {
    return true;
  }
  if (categoryLabel == 'Beauty & Personal Care' && selectedCategory == 'Beauty') {
    return true;
  }
  return false;
}
