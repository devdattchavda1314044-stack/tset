/// Category entry for the Services header category navigation.
///
/// Mirrors the Shop Category header's category model so the hidden navigation
/// in the Services header has an independent implementation.
class ServicesShoppingCategory {
  const ServicesShoppingCategory({
    required this.label,
    required this.iconAsset,
    this.isSelected = false,
  });

  final String label;
  final String iconAsset;
  final bool isSelected;
}

/// Exact same order as the Shop Category header (Figma node 98:42).
const List<ServicesShoppingCategory> kServicesShoppingCategories = [
  ServicesShoppingCategory(
    label: 'All',
    iconAsset: 'assets/header/category_all.png',
    isSelected: true,
  ),
  ServicesShoppingCategory(
    label: 'Party',
    iconAsset: 'assets/header/category_party.png',
  ),
  ServicesShoppingCategory(
    label: 'Electronics',
    iconAsset: 'assets/header/category_electronics.png',
  ),
  ServicesShoppingCategory(
    label: 'Beauty',
    iconAsset: 'assets/header/category_beauty.png',
  ),
  ServicesShoppingCategory(
    label: 'Gifting',
    iconAsset: 'assets/header/category_gifting.png',
  ),
  ServicesShoppingCategory(
    label: 'Decor',
    iconAsset: 'assets/header/category_decor.png',
  ),
];

bool isServicesCategoryMatching(
  String categoryLabel,
  String selectedCategory,
) {
  if (categoryLabel == selectedCategory) return true;
  if (categoryLabel == 'Beauty' &&
      selectedCategory == 'Beauty & Personal Care') {
    return true;
  }
  if (categoryLabel == 'Beauty & Personal Care' &&
      selectedCategory == 'Beauty') {
    return true;
  }
  return false;
}
