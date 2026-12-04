import '../sdui/media_ref.dart';

/// Category entry for Figma Shopping categories (98:42).
class ShoppingCategory {
  const ShoppingCategory({
    required this.label,
    required this.iconAsset,
    this.isSelected = false,
    this.icon,
    this.categoryKey,
  });

  final String label;

  /// The bundled icon. Still required, so the Figma default set below stays
  /// valid and the app always has something to draw.
  final String iconAsset;

  final bool isSelected;

  /// Server-driven icon (Step 3). Null falls back to [iconAsset].
  final MediaRef? icon;

  /// Stable identity from the payload.
  final String? categoryKey;

  /// What selection matches on, never [label], so a renamed tab keeps its
  /// content (11-home-sdui-build.md §4.1). The built-in set has no payload key
  /// and takes its lower-cased label.
  String get key => categoryKey ?? label.toLowerCase();

  /// What [CategoryIcon] draws: the server's icon when there is one,
  /// otherwise the bundled asset.
  MediaRef get iconMedia => icon ?? MediaRef.bundled(iconAsset);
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
